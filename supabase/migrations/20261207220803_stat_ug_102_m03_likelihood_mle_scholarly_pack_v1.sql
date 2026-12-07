
-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M03 · Likelihood, Score & Maximum Likelihood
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
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03'
    and l.lifecycle_status='draft';

  if v_lessons <> 6 then
    raise exception
      'STAT-UG-102 M03 expected 6 draft lesson shells, found %',
      v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'STAT-UG-102 M03 requires empty shells. sections=%, ti=%',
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s01-orientation',
  'orientation',
  'From probability models to likelihood',
  $stat102_m03_l12_s1$
A statistical model specifies a family

$$
\mathcal P=\{P_\theta:\theta\in\Theta\}.
$$

Before observing data, the model describes how random outcomes vary under each possible parameter value.

After observing data $x$, likelihood reverses the viewpoint: the data are fixed and the parameter varies.

For density or mass function $f(x;\theta)$,

$$
L(\theta;x)=f(x;\theta)
$$

viewed as a function of $\theta$.

Likelihood is therefore not a probability distribution over the parameter unless an additional probabilistic model for $\theta$ is introduced.
$stat102_m03_l12_s1$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s02-prob-v-lik',
  'theory',
  'Probability and likelihood are different functions',
  $stat102_m03_l12_s2$
For fixed $\theta$,

$$
x\mapsto f(x;\theta)
$$

is a probability mass function or probability density.

For fixed observed $x$,

$$
\theta\mapsto L(\theta;x)
$$

is a likelihood function.

These may have the same algebraic expression but different mathematical roles.

Probability asks:

> If $\theta$ were known, how would data vary?

Likelihood asks:

> For the observed data, which parameter values make them relatively more compatible with the model?
$stat102_m03_l12_s2$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s03-iid-product',
  'derivation',
  'Likelihood for an iid random sample',
  $stat102_m03_l12_s3$
If

$$
X_1,\ldots,X_n\overset{iid}{\sim}f(\cdot;\theta),
$$

then the joint density or mass is

$$
f(x_1,\ldots,x_n;\theta)
=
\prod_{i=1}^n f(x_i;\theta).
$$

Hence the likelihood is

$$
L(\theta;x_1,\ldots,x_n)
=
\prod_{i=1}^n f(x_i;\theta).
$$

Independence is what permits the product decomposition.
$stat102_m03_l12_s3$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s04-constants',
  'theory',
  'Likelihood is defined up to parameter-free proportionality',
  $stat102_m03_l12_s4$
Suppose

$$
L_1(\theta;x)
=
c(x)L_2(\theta;x)
$$

where

$$
c(x)>0
$$

does not depend on $\theta$.

Then $L_1$ and $L_2$ contain the same relative likelihood information about $\theta$.

We therefore often write

$$
L(\theta;x)\propto g(\theta;x).
$$

Parameter-free constants can be discarded when maximising likelihood or forming likelihood ratios.
$stat102_m03_l12_s4$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s05-bernoulli',
  'derivation',
  'Bernoulli likelihood',
  $stat102_m03_l12_s5$
Let

$$
X_i\sim\operatorname{Bernoulli}(p),
\qquad
0\le p\le1.
$$

For observed $x_i\in\{0,1\}$,

$$
P(X_i=x_i)
=
p^{x_i}(1-p)^{1-x_i}.
$$

Therefore

$$
L(p)
=
\prod_{i=1}^n
p^{x_i}(1-p)^{1-x_i}.
$$

If

$$
S=\sum_{i=1}^n x_i,
$$

then

$$
L(p)
=
p^S(1-p)^{n-S}.
$$

The entire likelihood depends on the sample through $S$.
$stat102_m03_l12_s5$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s06-binomial',
  'worked_example',
  'Binomial likelihood and combinatorial constants',
  $stat102_m03_l12_s6$
If

$$
Y\sim\operatorname{Binomial}(n,p)
$$

and the observation is $Y=y$, then

$$
L(p)
=
\binom ny p^y(1-p)^{n-y}.
$$

Since

$$
\binom ny
$$

does not depend on $p$,

$$
L(p)\propto p^y(1-p)^{n-y}.
$$

This illustrates why parameter-free normalising factors may be removed from likelihood calculations.
$stat102_m03_l12_s6$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s07-poisson',
  'derivation',
  'Poisson likelihood',
  $stat102_m03_l12_s7$
Suppose

$$
X_i\overset{iid}{\sim}\operatorname{Poisson}(\lambda),
\qquad \lambda>0.
$$

Then

$$
L(\lambda)
=
\prod_{i=1}^n
\frac{e^{-\lambda}\lambda^{x_i}}{x_i!}.
$$

Collecting terms,

$$
L(\lambda)
=
e^{-n\lambda}
\lambda^{\sum x_i}
\prod_{i=1}^n\frac1{x_i!}.
$$

Hence

$$
L(\lambda)
\propto
e^{-n\lambda}\lambda^{\sum x_i}.
$$
$stat102_m03_l12_s7$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s08-exponential',
  'derivation',
  'Exponential likelihood',
  $stat102_m03_l12_s8$
For the rate parameterisation

$$
X_i\overset{iid}{\sim}\operatorname{Exp}(\lambda),
\qquad
f(x;\lambda)=\lambda e^{-\lambda x},
\quad x\ge0,
$$

the likelihood is

$$
L(\lambda)
=
\lambda^n
\exp\left(
-\lambda\sum_{i=1}^n x_i
\right).
$$

Thus the likelihood depends on the sample through

$$
\sum_{i=1}^n x_i.
$$
$stat102_m03_l12_s8$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s09-normal-mean',
  'derivation',
  'Normal likelihood for an unknown mean',
  $stat102_m03_l12_s9$
Suppose

$$
X_i\overset{iid}{\sim}N(\mu,\sigma^2)
$$

with $\sigma^2$ known.

Then

$$
L(\mu)
=
(2\pi\sigma^2)^{-n/2}
\exp\left[
-\frac1{2\sigma^2}
\sum_{i=1}^n(x_i-\mu)^2
\right].
$$

As a function of $\mu$,

$$
L(\mu)
\propto
\exp\left[
-\frac1{2\sigma^2}
\sum_{i=1}^n(x_i-\mu)^2
\right].
$$

The likelihood is greatest when the residual sum of squares is smallest.
$stat102_m03_l12_s9$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s10-normal-var',
  'derivation',
  'Normal likelihood for an unknown variance',
  $stat102_m03_l12_s10$
Suppose $\mu$ is known and

$$
X_i\overset{iid}{\sim}N(\mu,\sigma^2).
$$

Then

$$
L(\sigma^2)
=
(2\pi\sigma^2)^{-n/2}
\exp\left[
-\frac{
\sum_{i=1}^n(x_i-\mu)^2
}{
2\sigma^2
}
\right].
$$

Unlike the unknown-mean problem, $\sigma^2$ affects both the normalising factor and exponential term.

Both pieces must be retained when maximising with respect to $\sigma^2$.
$stat102_m03_l12_s10$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s11-uniform',
  'derivation',
  'Likelihood with parameter-dependent support',
  $stat102_m03_l12_s11$
Let

$$
X_i\overset{iid}{\sim}U(0,\theta),
\qquad \theta>0.
$$

For one observation,

$$
f(x;\theta)
=
\frac1\theta
\mathbf 1(0\le x\le\theta).
$$

Therefore

$$
L(\theta)
=
\theta^{-n}
\mathbf 1(\theta\ge X_{(n)}),
$$

where

$$
X_{(n)}=\max_i X_i.
$$

The support restriction is part of the likelihood and cannot be discarded.
$stat102_m03_l12_s11$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s12-lik-ratio',
  'theory',
  'Likelihood ratios carry the natural comparison',
  $stat102_m03_l12_s12$
For two parameter values $\theta_1$ and $\theta_2$, the likelihood ratio is

$$
\frac{L(\theta_1;x)}
{L(\theta_2;x)}.
$$

A ratio larger than one means the observed data are more compatible with $\theta_1$ than with $\theta_2$ under the assumed model.

Likelihood ratios are invariant to multiplication of the likelihood by a positive parameter-free constant.
$stat102_m03_l12_s12$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s13-relative',
  'theory',
  'Likelihood gives relative rather than absolute evidence',
  $stat102_m03_l12_s13$
The numerical height

$$
L(\theta;x)
$$

has no universal absolute interpretation.

A density value may exceed one and likelihood scale depends on measurement units and parameter-free constants.

Meaning comes from comparisons such as

$$
\frac{L(\theta_1)}{L(\theta_2)}
$$

or from differences in log-likelihood.
$stat102_m03_l12_s13$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s14-log-preview',
  'theory',
  'Why logarithms will matter',
  $stat102_m03_l12_s14$
Products of many likelihood contributions can be numerically tiny.

Because logarithm is strictly increasing,

$$
\arg\max_\theta L(\theta)
=
\arg\max_\theta \log L(\theta).
$$

The log-likelihood converts products into sums:

$$
\ell(\theta)
=
\log L(\theta)
=
\sum_{i=1}^n\log f(x_i;\theta).
$$

This becomes the central object in the next lesson.
$stat102_m03_l12_s14$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s15-nuisance',
  'theory',
  'Likelihood with parameters of interest and nuisance parameters',
  $stat102_m03_l12_s15$
Suppose

$$
\theta=(\psi,\lambda)
$$

where $\psi$ is the parameter of scientific interest and $\lambda$ is nuisance.

The full likelihood is

$$
L(\psi,\lambda).
$$

Inference about $\psi$ must account for uncertainty in $\lambda$.

Later, profile likelihood will reduce the full likelihood by maximising over nuisance parameters.
$stat102_m03_l12_s15$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s16-identifiability',
  'theory',
  'Likelihood and identifiability',
  $stat102_m03_l12_s16$
If

$$
P_{\theta_1}=P_{\theta_2}
$$

for distinct parameter values, then

$$
L(\theta_1;x)=L(\theta_2;x)
$$

for every possible dataset $x$.

The likelihood cannot distinguish observationally equivalent parameter values.

Identifiability is therefore fundamental to likelihood-based inference.
$stat102_m03_l12_s16$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s17-density-caveat',
  'theory',
  'Continuous likelihood is built from densities, not point probabilities',
  $stat102_m03_l12_s17$
For a continuous random variable,

$$
P_\theta(X=x)=0.
$$

Nevertheless the density

$$
f(x;\theta)
$$

is well defined and provides the likelihood contribution.

It is incorrect to describe $L(\theta;x)$ as the probability that the exact observed continuous data occurred.

Likelihood uses density values as relative support across parameter values.
$stat102_m03_l12_s17$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s18-support',
  'application',
  'A likelihood construction checklist',
  $stat102_m03_l12_s18$
To construct a likelihood correctly:

1. write the full sampling model;
2. specify the parameter space;
3. write the joint density or mass;
4. include indicator functions or support restrictions;
5. fix the observed data;
6. view the expression as a function of the parameter;
7. remove only factors that are independent of the parameter.

Support errors are among the most serious likelihood mistakes.
$stat102_m03_l12_s18$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s19-misconception',
  'misconception',
  'Likelihood misconceptions',
  $stat102_m03_l12_s19$
Common errors include:

- treating likelihood as a probability distribution over $\theta$;
- allowing the data to vary after defining the likelihood;
- dropping terms that actually depend on the parameter;
- ignoring parameter-dependent support;
- interpreting raw likelihood height absolutely;
- forgetting the parameter space;
- writing $P(X=x)$ for continuous observations as though it were positive.
$stat102_m03_l12_s19$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'stat-ug-102-l12-s20-mastery',
  'mastery_check',
  'Lesson 12 mastery synthesis',
  $stat102_m03_l12_s20$
A learner has mastered this lesson when they can construct likelihoods from joint sampling models, simplify them only by parameter-free proportionality, handle support restrictions and distinguish probability statements from likelihood comparisons.

They should be able to derive likelihoods for Bernoulli, Binomial, Poisson, Exponential, Normal and Uniform models from first principles.
$stat102_m03_l12_s20$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s01-orientation',
  'orientation',
  'The geometry of log-likelihood',
  $stat102_m03_l13_s1$
The likelihood function creates a surface over parameter space.

Its peaks represent parameter values that fit the observed data relatively well.

Taking logarithms produces

$$
\ell(\theta)=\log L(\theta),
$$

which preserves maximisers while making derivatives, curvature and numerical computation much easier.
$stat102_m03_l13_s1$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s02-sum',
  'derivation',
  'Products become sums',
  $stat102_m03_l13_s2$
For iid observations,

$$
L(\theta)
=
\prod_{i=1}^n f(x_i;\theta).
$$

Taking logarithms,

$$
\ell(\theta)
=
\sum_{i=1}^n
\log f(x_i;\theta).
$$

This additive structure is one of the main reasons log-likelihood is mathematically convenient.
$stat102_m03_l13_s2$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s03-same-max',
  'proof',
  'Likelihood and log-likelihood have the same maximiser',
  $stat102_m03_l13_s3$
Because $\log x$ is strictly increasing on $(0,\infty)$,

$$
L(\theta_1)>L(\theta_2)
$$

if and only if

$$
\log L(\theta_1)>
\log L(\theta_2).
$$

Therefore

$$
\arg\max_\theta L(\theta)
=
\arg\max_\theta \ell(\theta).
$$
$stat102_m03_l13_s3$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s04-bernoulli',
  'derivation',
  'Bernoulli log-likelihood',
  $stat102_m03_l13_s4$
If

$$
S=\sum x_i,
$$

the Bernoulli likelihood is

$$
L(p)=p^S(1-p)^{n-S}.
$$

Thus

$$
\ell(p)
=
S\log p
+
(n-S)\log(1-p),
\qquad 0<p<1.
$$

Its first derivative is

$$
\ell'(p)
=
\frac Sp-\frac{n-S}{1-p}.
$$
$stat102_m03_l13_s4$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s05-poisson',
  'derivation',
  'Poisson log-likelihood',
  $stat102_m03_l13_s5$
Ignoring terms independent of $\lambda$,

$$
L(\lambda)
\propto
e^{-n\lambda}\lambda^{\sum x_i}.
$$

Hence

$$
\ell(\lambda)
=
-n\lambda
+
\left(\sum x_i\right)\log\lambda
+
C.
$$

Differentiation gives

$$
\ell'(\lambda)
=
-n+\frac{\sum x_i}{\lambda}.
$$
$stat102_m03_l13_s5$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s06-normal',
  'derivation',
  'Normal log-likelihood geometry',
  $stat102_m03_l13_s6$
For known $\sigma^2$,

$$
\ell(\mu)
=
-\frac n2\log(2\pi\sigma^2)
-
\frac1{2\sigma^2}
\sum_{i=1}^n(x_i-\mu)^2.
$$

As a function of $\mu$, this is a downward-opening quadratic.

Indeed,

$$
\ell''(\mu)
=
-\frac n{\sigma^2}<0.
$$

Hence the log-likelihood is globally concave in $\mu$.
$stat102_m03_l13_s6$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s07-slope',
  'theory',
  'Slope identifies local direction of improvement',
  $stat102_m03_l13_s7$
The derivative

$$
\ell'(\theta)
$$

measures the local slope of the log-likelihood.

If

$$
\ell'(\theta)>0,
$$

a small increase in $\theta$ raises the log-likelihood.

If

$$
\ell'(\theta)<0,
$$

a small increase lowers it.

Interior stationary points satisfy

$$
\ell'(\theta)=0.
$$
$stat102_m03_l13_s7$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s08-curvature',
  'theory',
  'Curvature measures local sharpness',
  $stat102_m03_l13_s8$
The second derivative

$$
\ell''(\theta)
$$

describes local curvature.

Near an interior maximum, typically

$$
\ell''(\widehat\theta)<0.
$$

A sharply curved likelihood implies that nearby parameter values lose support quickly.

A flat likelihood indicates weak local identification or low information.
$stat102_m03_l13_s8$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s09-quadratic',
  'derivation',
  'Local quadratic approximation',
  $stat102_m03_l13_s9$
Taylor-expand $\ell(\theta)$ around an interior maximiser $\widehat\theta$:

$$
\ell(\theta)
\approx
\ell(\widehat\theta)
+
\ell'(\widehat\theta)(\theta-\widehat\theta)
+
\frac12
\ell''(\widehat\theta)
(\theta-\widehat\theta)^2.
$$

Since

$$
\ell'(\widehat\theta)=0,
$$

we obtain

$$
\ell(\theta)
\approx
\ell(\widehat\theta)
-
\frac12
j(\widehat\theta)
(\theta-\widehat\theta)^2,
$$

where

$$
j(\widehat\theta)=-\ell''(\widehat\theta).
$$
$stat102_m03_l13_s9$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s10-multidim',
  'theory',
  'Likelihood surfaces in several dimensions',
  $stat102_m03_l13_s10$
For

$$
\theta=(\theta_1,\ldots,\theta_p),
$$

the log-likelihood becomes a surface over $\mathbb R^p$ or a constrained subset.

Contours

$$
\ell(\theta)=c
$$

show equal-log-likelihood regions.

Near a regular maximum, approximately elliptical contours arise from a quadratic approximation based on the Hessian.
$stat102_m03_l13_s10$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s11-gradient',
  'theory',
  'Gradient and Hessian',
  $stat102_m03_l13_s11$
For vector parameter $\theta$,

$$
\nabla\ell(\theta)
=
\begin{pmatrix}
\partial\ell/\partial\theta_1\\
\vdots\\
\partial\ell/\partial\theta_p
\end{pmatrix}.
$$

The Hessian is

$$
H(\theta)
=
\left[
\frac{\partial^2\ell}
{\partial\theta_j\partial\theta_k}
\right].
$$

At a strict local maximum, a negative-definite Hessian is a sufficient second-order condition.
$stat102_m03_l13_s11$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s12-concavity',
  'theory',
  'Concavity and uniqueness',
  $stat102_m03_l13_s12$
If $\ell(\theta)$ is strictly concave on a convex parameter space, then it has at most one maximiser.

Strict concavity is therefore powerful: any stationary point is automatically the unique global maximum.

Without concavity, multiple local maxima may exist.
$stat102_m03_l13_s12$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s13-boundary',
  'theory',
  'Likelihood maxima need not satisfy derivative-zero equations',
  $stat102_m03_l13_s13$
If the maximiser lies on the boundary of $\Theta$, then

$$
\ell'(\widehat\theta)=0
$$

need not hold.

For example, if Bernoulli observations are all successes,

$$
L(p)=p^n
$$

is maximised at

$$
\widehat p=1.
$$

The maximum occurs at the boundary.
$stat102_m03_l13_s13$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s14-reparam',
  'theory',
  'One-to-one reparameterisation',
  $stat102_m03_l13_s14$
Suppose

$$
\eta=g(\theta)
$$

is one-to-one.

Then

$$
\theta=g^{-1}(\eta).
$$

The likelihood in the new parameter is

$$
L_\eta(\eta)
=
L_\theta(g^{-1}(\eta)).
$$

This is composition, not a probability-density transformation of the parameter.
$stat102_m03_l13_s14$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s15-no-jacobian',
  'proof',
  'Why likelihood reparameterisation needs no Jacobian factor',
  $stat102_m03_l13_s15$
A Jacobian factor arises when transforming a probability density for a random variable.

But in likelihood analysis the parameter is not being assigned a sampling density.

If

$$
\eta=g(\theta),
$$

the reparameterised likelihood is simply

$$
L^*(\eta)
=
L(g^{-1}(\eta)).
$$

Multiplying by

$$
\left|
\frac{d\theta}{d\eta}
\right|
$$

would incorrectly change the relative likelihood.
$stat102_m03_l13_s15$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s16-log-scale',
  'worked_example',
  'Positive parameters on the log scale',
  $stat102_m03_l13_s16$
For $\lambda>0$, define

$$
\eta=\log\lambda.
$$

Then

$$
\lambda=e^\eta,
\qquad
\eta\in\mathbb R.
$$

If the original log-likelihood is

$$
\ell(\lambda),
$$

the reparameterised form is

$$
\ell^*(\eta)
=
\ell(e^\eta).
$$

This often converts constrained optimisation into unconstrained optimisation.
$stat102_m03_l13_s16$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s17-profile',
  'theory',
  'Profile likelihood geometry',
  $stat102_m03_l13_s17$
Suppose

$$
\theta=(\psi,\lambda)
$$

with $\lambda$ nuisance.

For each fixed $\psi$, define

$$
\widehat\lambda_\psi
=
\arg\max_\lambda
L(\psi,\lambda).
$$

The profile likelihood is

$$
L_p(\psi)
=
L(\psi,\widehat\lambda_\psi).
$$

It traces the highest point of the likelihood surface along the nuisance-parameter direction.
$stat102_m03_l13_s17$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s18-scale',
  'theory',
  'Log-likelihood differences are scale-free',
  $stat102_m03_l13_s18$
If

$$
L^*(\theta)=cL(\theta),
\qquad c>0,
$$

then

$$
\ell^*(\theta)
=
\ell(\theta)+\log c.
$$

Therefore differences satisfy

$$
\ell^*(\theta_1)-\ell^*(\theta_2)
=
\ell(\theta_1)-\ell(\theta_2).
$$

The arbitrary likelihood normalisation disappears.
$stat102_m03_l13_s18$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s19-misconception',
  'misconception',
  'Log-likelihood and geometry misconceptions',
  $stat102_m03_l13_s19$
Common errors include:

- believing logarithms change the MLE;
- dropping parameter-dependent terms after taking logs;
- assuming every stationary point is a maximum;
- using derivative-zero equations at boundaries without checking the parameter space;
- inserting Jacobian terms into parameter reparameterisations;
- assuming a locally concave region guarantees global concavity.
$stat102_m03_l13_s19$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'stat-ug-102-l13-s20-mastery',
  'mastery_check',
  'Lesson 13 mastery synthesis',
  $stat102_m03_l13_s20$
A learner has mastered this lesson when they can pass between likelihood and log-likelihood, analyse slope and curvature, use gradients and Hessians, recognise boundary maxima and reparameterise likelihoods correctly.

They should understand likelihood geometry both analytically and geometrically.
$stat102_m03_l13_s20$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s01-orientation',
  'orientation',
  'Maximum likelihood as optimisation',
  $stat102_m03_l14_s1$
A maximum-likelihood estimator selects the parameter value that maximises the likelihood of the observed sample.

Formally,

$$
\widehat\theta_{\mathrm{MLE}}
\in
\arg\max_{\theta\in\Theta}
L(\theta;x).
$$

Equivalently,

$$
\widehat\theta_{\mathrm{MLE}}
\in
\arg\max_{\theta\in\Theta}
\ell(\theta;x).
$$
$stat102_m03_l14_s1$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s02-argmax',
  'theory',
  'Argmax is more precise than derivative equals zero',
  $stat102_m03_l14_s2$
The mathematical definition of an MLE is an optimisation statement:

$$
\widehat\theta
\in
\arg\max_{\theta\in\Theta}L(\theta).
$$

The equation

$$
\ell'(\theta)=0
$$

is merely one method for locating interior candidates.

A complete derivation must also consider boundaries, existence, uniqueness and global comparison.
$stat102_m03_l14_s2$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s03-existence',
  'theory',
  'Existence and uniqueness are separate questions',
  $stat102_m03_l14_s3$
An MLE exists if the likelihood actually attains its supremum on $\Theta$.

It is unique if exactly one parameter value attains that maximum.

Possible situations include:

- unique interior maximum;
- unique boundary maximum;
- several maximisers;
- finite supremum not attained;
- unbounded likelihood.

These cases require different arguments.
$stat102_m03_l14_s3$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s04-bernoulli',
  'proof',
  'MLE for a Bernoulli probability',
  $stat102_m03_l14_s4$
The log-likelihood is

$$
\ell(p)
=
S\log p+(n-S)\log(1-p).
$$

For $0<S<n$,

$$
\ell'(p)
=
\frac Sp-\frac{n-S}{1-p}.
$$

Setting this to zero gives

$$
S(1-p)=(n-S)p,
$$

hence

$$
\widehat p=\frac Sn=\bar X.
$$

Moreover,

$$
\ell''(p)
=
-\frac S{p^2}
-
\frac{n-S}{(1-p)^2}<0.
$$

Thus the stationary point is the unique interior maximum.
$stat102_m03_l14_s4$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s05-bernoulli-boundary',
  'worked_example',
  'Bernoulli boundary cases',
  $stat102_m03_l14_s5$
If

$$
S=0,
$$

then

$$
L(p)=(1-p)^n
$$

is maximised at

$$
\widehat p=0.
$$

If

$$
S=n,
$$

then

$$
L(p)=p^n
$$

is maximised at

$$
\widehat p=1.
$$

The derivative-zero calculation alone misses these valid boundary MLEs.
$stat102_m03_l14_s5$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s06-poisson',
  'proof',
  'MLE for a Poisson mean',
  $stat102_m03_l14_s6$
For iid Poisson observations,

$$
\ell(\lambda)
=
-n\lambda
+
\left(\sum x_i\right)\log\lambda
+
C.
$$

Then

$$
\ell'(\lambda)
=
-n+\frac{\sum x_i}{\lambda}.
$$

Setting the derivative to zero gives

$$
\widehat\lambda
=
\frac1n\sum x_i
=
\bar X.
$$

For positive sample sum,

$$
\ell''(\lambda)
=
-\frac{\sum x_i}{\lambda^2}<0.
$$
$stat102_m03_l14_s6$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s07-exponential',
  'proof',
  'MLE for an exponential rate',
  $stat102_m03_l14_s7$
For iid exponential observations with rate $\lambda$,

$$
\ell(\lambda)
=
n\log\lambda
-
\lambda\sum x_i.
$$

Hence

$$
\ell'(\lambda)
=
\frac n\lambda-\sum x_i.
$$

Setting this to zero gives

$$
\widehat\lambda
=
\frac n{\sum x_i}
=
\frac1{\bar X}.
$$

Also,

$$
\ell''(\lambda)
=
-\frac n{\lambda^2}<0.
$$
$stat102_m03_l14_s7$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s08-normal-mean',
  'proof',
  'MLE of a normal mean with known variance',
  $stat102_m03_l14_s8$
For known $\sigma^2$,

$$
\ell(\mu)
=
C
-
\frac1{2\sigma^2}
\sum(x_i-\mu)^2.
$$

Differentiate:

$$
\ell'(\mu)
=
\frac1{\sigma^2}
\sum(x_i-\mu).
$$

Setting this equal to zero gives

$$
n\bar X-n\mu=0,
$$

so

$$
\widehat\mu=\bar X.
$$
$stat102_m03_l14_s8$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s09-normal-joint',
  'derivation',
  'Joint MLEs of normal mean and variance',
  $stat102_m03_l14_s9$
For iid

$$
X_i\sim N(\mu,\sigma^2),
$$

the log-likelihood is

$$
\ell(\mu,\sigma^2)
=
-\frac n2\log(2\pi)
-\frac n2\log\sigma^2
-\frac1{2\sigma^2}
\sum(x_i-\mu)^2.
$$

Differentiating with respect to $\mu$ gives

$$
\widehat\mu=\bar X.
$$

Substituting this into the variance equation gives

$$
\widehat{\sigma^2}_{\mathrm{MLE}}
=
\frac1n
\sum_{i=1}^n
(x_i-\bar X)^2.
$$
$stat102_m03_l14_s9$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s10-variance-bias',
  'theory',
  'The normal variance MLE is biased',
  $stat102_m03_l14_s10$
The maximum-likelihood estimator is

$$
\widehat{\sigma^2}_{\mathrm{MLE}}
=
\frac1n
\sum(X_i-\bar X)^2.
$$

Its expectation is

$$
E[
\widehat{\sigma^2}_{\mathrm{MLE}}
]
=
\frac{n-1}{n}\sigma^2.
$$

Thus the MLE is biased downward.

Maximum likelihood does not generally guarantee finite-sample unbiasedness.
$stat102_m03_l14_s10$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s11-uniform',
  'proof',
  'Uniform upper-bound MLE',
  $stat102_m03_l14_s11$
For

$$
X_i\sim U(0,\theta),
$$

the likelihood is

$$
L(\theta)
=
\theta^{-n}
\mathbf 1(\theta\ge X_{(n)}).
$$

On the admissible region

$$
\theta\ge X_{(n)},
$$

the factor $\theta^{-n}$ decreases as $\theta$ increases.

Therefore

$$
\widehat\theta_{\mathrm{MLE}}
=
X_{(n)}.
$$

This is a boundary optimisation problem.
$stat102_m03_l14_s11$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s12-geometric',
  'worked_example',
  'Geometric likelihood example',
  $stat102_m03_l14_s12$
Suppose $X_i$ counts trials until first success with

$$
P(X=x)
=
p(1-p)^{x-1},
\qquad x=1,2,\ldots.
$$

Then

$$
\ell(p)
=
n\log p
+
\left(\sum x_i-n\right)\log(1-p).
$$

Solving the likelihood equation gives

$$
\widehat p
=
\frac n{\sum x_i}
=
\frac1{\bar X}.
$$
$stat102_m03_l14_s12$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s13-invariance',
  'theory',
  'Invariance property of maximum likelihood',
  $stat102_m03_l14_s13$
If

$$
\widehat\theta
$$

is an MLE of $\theta$, then under suitable interpretation

$$
g(\widehat\theta)
$$

is an MLE of

$$
g(\theta).
$$

For one-to-one $g$, this follows directly because reparameterisation preserves the likelihood ordering.

This property distinguishes MLEs from many other estimators.
$stat102_m03_l14_s13$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s14-constrained',
  'application',
  'Constrained maximum likelihood',
  $stat102_m03_l14_s14$
Suppose scientific knowledge imposes

$$
\theta\in\Theta_0
\subset\Theta.
$$

The constrained MLE is

$$
\widehat\theta_c
=
\arg\max_{\theta\in\Theta_0}
L(\theta).
$$

The unconstrained stationary point may lie outside $\Theta_0$.

In that case, the constrained optimum often occurs on the boundary.
$stat102_m03_l14_s14$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s15-second-order',
  'theory',
  'Second-order conditions',
  $stat102_m03_l14_s15$
For a scalar interior candidate $\theta_0$ satisfying

$$
\ell'(\theta_0)=0,
$$

the condition

$$
\ell''(\theta_0)<0
$$

establishes a strict local maximum.

For vector parameters, the corresponding sufficient condition is that the Hessian be negative definite.

Second-order conditions establish local behaviour, not necessarily global optimality.
$stat102_m03_l14_s15$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s16-global',
  'theory',
  'Local versus global maxima',
  $stat102_m03_l14_s16$
A numerical or analytic solution can satisfy

$$
\nabla\ell(\theta)=0
$$

without being the global maximiser.

To establish global maximality, one may use:

- strict concavity;
- boundary analysis;
- monotonicity;
- direct likelihood comparison;
- exhaustive search over a compact region.

MLE means global maximum unless explicitly qualified.
$stat102_m03_l14_s16$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s17-consistency-preview',
  'theory',
  'Why MLEs are often consistent',
  $stat102_m03_l14_s17$
Under regularity and identifiability conditions, the normalised log-likelihood

$$
\frac1n\ell_n(\theta)
$$

often converges to a deterministic criterion uniquely maximised at the true parameter.

This provides the basic mechanism behind MLE consistency.

A full asymptotic theory will be developed later in the course.
$stat102_m03_l14_s17$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s18-computation',
  'application',
  'When analytic maximisation is impossible',
  $stat102_m03_l14_s18$
Many likelihoods have no closed-form maximiser.

Then one numerically maximises

$$
\ell(\theta)
$$

subject to parameter constraints.

Reliable numerical likelihood work should inspect:

- convergence status;
- gradients;
- Hessian or curvature;
- sensitivity to starting values;
- boundary behaviour;
- competing local optima.
$stat102_m03_l14_s18$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s19-misconception',
  'misconception',
  'Maximum-likelihood misconceptions',
  $stat102_m03_l14_s19$
Common errors include:

- defining MLE solely by $\ell'(\theta)=0$;
- assuming every stationary point is a maximum;
- ignoring boundaries;
- assuming the MLE is unbiased;
- confusing a local optimum with a global optimum;
- forgetting to check that the candidate lies in $\Theta$;
- assuming an MLE must always exist or be unique.
$stat102_m03_l14_s19$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'stat-ug-102-l14-s20-mastery',
  'mastery_check',
  'Lesson 14 mastery synthesis',
  $stat102_m03_l14_s20$
A learner has mastered this lesson when they can derive MLEs analytically, handle interior and boundary cases, distinguish local from global optimisation and assess existence and uniqueness.

They should be able to derive MLEs for standard Bernoulli, Poisson, Exponential, Normal, Geometric and Uniform models.
$stat102_m03_l14_s20$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s01-orientation',
  'orientation',
  'The score is the gradient of log-likelihood',
  $stat102_m03_l15_s1$
For a scalar parameter,

$$
U(\theta)
=
\frac{\partial}{\partial\theta}
\ell(\theta).
$$

This is the score function.

For vector $\theta$,

$$
U(\theta)
=
\nabla_\theta\ell(\theta).
$$

The score measures the local direction and rate at which log-likelihood changes.
$stat102_m03_l15_s1$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s02-sum',
  'derivation',
  'Score additivity under independent sampling',
  $stat102_m03_l15_s2$
For independent observations,

$$
\ell_n(\theta)
=
\sum_{i=1}^n\ell_i(\theta).
$$

Therefore

$$
U_n(\theta)
=
\frac{\partial}{\partial\theta}
\ell_n(\theta)
=
\sum_{i=1}^n
U_i(\theta).
$$

This additive structure drives the linear growth of Fisher information with sample size.
$stat102_m03_l15_s2$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s03-lik-derivative',
  'derivation',
  'Relationship between likelihood derivative and score',
  $stat102_m03_l15_s3$
Since

$$
\ell(\theta)=\log L(\theta),
$$

the chain rule gives

$$
U(\theta)
=
\ell'(\theta)
=
\frac{L'(\theta)}
{L(\theta)}
$$

whenever $L(\theta)>0$.

Equivalently,

$$
L'(\theta)
=
L(\theta)U(\theta).
$$
$stat102_m03_l15_s3$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s04-equation',
  'theory',
  'The likelihood equation',
  $stat102_m03_l15_s4$
An interior MLE often satisfies

$$
U(\widehat\theta)=0.
$$

This is called the likelihood equation.

However, roots of the score are only candidates.

They may represent:

- maxima;
- minima;
- saddle points;
- non-global local maxima.

Boundary MLEs may not be roots at all.
$stat102_m03_l15_s4$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s05-bernoulli',
  'derivation',
  'Bernoulli score',
  $stat102_m03_l15_s5$
For

$$
\ell(p)
=
S\log p+(n-S)\log(1-p),
$$

the score is

$$
U(p)
=
\frac Sp-\frac{n-S}{1-p}.
$$

Combining fractions,

$$
U(p)
=
\frac{S-np}{p(1-p)}.
$$

The interior score equation

$$
U(p)=0
$$

gives

$$
\widehat p=S/n.
$$
$stat102_m03_l15_s5$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s06-poisson',
  'derivation',
  'Poisson score',
  $stat102_m03_l15_s6$
For iid Poisson data,

$$
\ell(\lambda)
=
-n\lambda
+
S\log\lambda
+
C.
$$

Therefore

$$
U(\lambda)
=
-n+\frac S\lambda.
$$

The score equation yields

$$
\widehat\lambda
=
\frac Sn
=
\bar X.
$$
$stat102_m03_l15_s6$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s07-normal-mean',
  'derivation',
  'Normal mean score',
  $stat102_m03_l15_s7$
For known $\sigma^2$,

$$
\ell(\mu)
=
C
-
\frac1{2\sigma^2}
\sum(x_i-\mu)^2.
$$

Then

$$
U(\mu)
=
\frac1{\sigma^2}
\sum(x_i-\mu)
=
\frac n{\sigma^2}
(\bar X-\mu).
$$

The score points toward $\bar X$.
$stat102_m03_l15_s7$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s08-normal-var',
  'derivation',
  'Normal variance score',
  $stat102_m03_l15_s8$
With $\mu$ known and parameter

$$
v=\sigma^2,
$$

the log-likelihood is

$$
\ell(v)
=
-\frac n2\log v
-
\frac1{2v}
\sum(x_i-\mu)^2
+
C.
$$

Thus

$$
U(v)
=
-\frac n{2v}
+
\frac1{2v^2}
\sum(x_i-\mu)^2.
$$
$stat102_m03_l15_s8$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s09-expected-zero',
  'theory',
  'The score has expectation zero under regularity',
  $stat102_m03_l15_s9$
Under appropriate regularity conditions,

$$
E_\theta[U(\theta)]=0.
$$

This is not an arbitrary algebraic coincidence.

It follows from differentiating the normalisation condition

$$
\int f(x;\theta)\,dx=1
$$

with respect to $\theta$.
$stat102_m03_l15_s9$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s10-expected-zero-proof',
  'proof',
  'Proof that the expected score is zero',
  $stat102_m03_l15_s10$
For one observation,

$$
U(\theta)
=
\frac{\partial}{\partial\theta}
\log f(X;\theta).
$$

Hence

$$
E_\theta[U(\theta)]
=
\int
\frac{\partial\log f(x;\theta)}
{\partial\theta}
f(x;\theta)\,dx.
$$

Using

$$
\frac{\partial\log f}
{\partial\theta}f
=
\frac{\partial f}{\partial\theta},
$$

we obtain

$$
E_\theta[U(\theta)]
=
\int
\frac{\partial f(x;\theta)}
{\partial\theta}
dx.
$$

If differentiation and integration may be interchanged,

$$
E_\theta[U(\theta)]
=
\frac{\partial}{\partial\theta}
\int f(x;\theta)\,dx
=
0.
$$
$stat102_m03_l15_s10$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s11-regularity',
  'theory',
  'Regularity conditions matter',
  $stat102_m03_l15_s11$
The expected-score identity requires conditions such as:

- differentiability with respect to the parameter;
- support that does not change problematically with $\theta$;
- valid interchange of differentiation and integration.

When these fail, standard score identities can fail.

The Uniform$(0,\theta)$ model is a canonical warning example.
$stat102_m03_l15_s11$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s12-uniform-failure',
  'worked_example',
  'Parameter-dependent support breaks the usual score argument',
  $stat102_m03_l15_s12$
For

$$
X\sim U(0,\theta),
$$

the density is

$$
f(x;\theta)
=
\theta^{-1}
\mathbf 1(0\le x\le\theta).
$$

The indicator depends on $\theta$.

Differentiating only the smooth factor $\theta^{-1}$ ignores movement of the support boundary.

Therefore the usual proof that

$$
E_\theta[U(\theta)]=0
$$

cannot be applied naively.
$stat102_m03_l15_s12$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s13-vector',
  'theory',
  'Vector score',
  $stat102_m03_l15_s13$
For parameter

$$
\theta=(\theta_1,\ldots,\theta_p)^T,
$$

define

$$
U(\theta)
=
\nabla\ell(\theta).
$$

Its $j$th component is

$$
U_j(\theta)
=
\frac{\partial\ell(\theta)}
{\partial\theta_j}.
$$

At an interior regular MLE,

$$
U(\widehat\theta)=0.
$$
$stat102_m03_l15_s13$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s14-score-cov',
  'theory',
  'Score covariance foreshadows information',
  $stat102_m03_l15_s14$
Because the score has expectation zero under regularity,

$$
\operatorname{Var}_\theta[U(\theta)]
=
E_\theta[
U(\theta)U(\theta)^T
].
$$

This matrix will become one definition of Fisher information.

Large score variability corresponds to greater sensitivity of the likelihood to changes in the parameter.
$stat102_m03_l15_s14$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s15-roots',
  'theory',
  'Roots of the score need classification',
  $stat102_m03_l15_s15$
Suppose

$$
U(\theta_0)=0.
$$

This does not prove $\theta_0$ is an MLE.

One should examine:

$$
-\ell''(\theta_0)
$$

in one dimension, or the negative Hessian in several dimensions.

One must also compare boundaries and possible competing stationary points.
$stat102_m03_l15_s15$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s16-newton',
  'derivation',
  'Newton–Raphson from score and curvature',
  $stat102_m03_l15_s16$
To solve

$$
U(\theta)=0,
$$

Newton–Raphson updates

$$
\theta^{(k+1)}
=
\theta^{(k)}
-
\frac{U(\theta^{(k)})}
{U'(\theta^{(k)})}.
$$

Since

$$
U'(\theta)=\ell''(\theta),
$$

this can be written

$$
\theta^{(k+1)}
=
\theta^{(k)}
+
\frac{U(\theta^{(k)})}
{j(\theta^{(k)})},
$$

where

$$
j(\theta)=-\ell''(\theta).
$$
$stat102_m03_l15_s16$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s17-estimating',
  'theory',
  'The score is an estimating function',
  $stat102_m03_l15_s17$
The likelihood equation

$$
U_n(\theta)=0
$$

is a special case of an estimating equation.

Under regularity,

$$
E_\theta[U_n(\theta)]=0.
$$

Thus likelihood theory connects naturally with the general estimating-equation framework developed in M02.
$stat102_m03_l15_s17$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s18-simulation',
  'application',
  'Checking score calculations computationally',
  $stat102_m03_l15_s18$
A useful numerical verification workflow is:

1. evaluate $\ell(\theta)$ on a grid;
2. compute the analytic score;
3. approximate the derivative numerically;
4. verify agreement;
5. locate score roots;
6. compare them with likelihood maxima.

Numerical differentiation should validate analytic work, not replace it.
$stat102_m03_l15_s18$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s19-misconception',
  'misconception',
  'Score-function misconceptions',
  $stat102_m03_l15_s19$
Common errors include:

- assuming every score root is an MLE;
- assuming the expected score is always zero without regularity;
- forgetting that vector scores are gradients;
- confusing the score with a test statistic;
- differentiating a likelihood while ignoring support indicators;
- applying Newton–Raphson without checking convergence or parameter constraints.
$stat102_m03_l15_s19$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'stat-ug-102-l15-s20-mastery',
  'mastery_check',
  'Lesson 15 mastery synthesis',
  $stat102_m03_l15_s20$
A learner has mastered this lesson when they can derive scalar and vector score functions, solve likelihood equations, prove the zero-mean score identity under regularity and explain why it can fail.

They should also understand how the score leads naturally to Newton optimisation and Fisher information.
$stat102_m03_l15_s20$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s01-orientation',
  'orientation',
  'Information is curvature and score variability',
  $stat102_m03_l16_s1$
Likelihood information quantifies how strongly the data distinguish nearby parameter values.

Two central quantities are:

$$
j(\theta)
=
-\ell''(\theta),
$$

the observed information, and

$$
I(\theta)
=
E_\theta[j(\theta)],
$$

the Fisher information under regularity.
$stat102_m03_l16_s1$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s02-observed',
  'theory',
  'Observed information',
  $stat102_m03_l16_s2$
For a scalar parameter,

$$
j(\theta)
=
-\frac{\partial^2\ell(\theta)}
{\partial\theta^2}.
$$

At a local maximum, positive observed information corresponds to negative log-likelihood curvature.

A sharply peaked log-likelihood has large observed information.
$stat102_m03_l16_s2$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s03-fisher',
  'theory',
  'Expected Fisher information',
  $stat102_m03_l16_s3$
The expected Fisher information is

$$
I(\theta)
=
E_\theta[
j(\theta)
]
=
-
E_\theta[
\ell''(\theta)
].
$$

It measures expected likelihood curvature under repeated sampling from parameter value $\theta$.
$stat102_m03_l16_s3$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s04-score-var',
  'theory',
  'Fisher information as score variance',
  $stat102_m03_l16_s4$
Under regularity,

$$
I(\theta)
=
E_\theta[
U(\theta)^2
].
$$

Since

$$
E_\theta[U(\theta)]=0,
$$

this is also

$$
I(\theta)
=
\operatorname{Var}_\theta[
U(\theta)
].
$$

Thus curvature and score variability are two views of the same information quantity.
$stat102_m03_l16_s4$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s05-identity-proof',
  'proof',
  'Proof of the information identity',
  $stat102_m03_l16_s5$
Start with

$$
E_\theta[U(\theta)]=0.
$$

Differentiate with respect to $\theta$:

$$
0
=
\frac{d}{d\theta}
E_\theta[U(\theta)].
$$

Under regularity,

$$
0
=
E_\theta[
U'(\theta)
+
U(\theta)^2
].
$$

Since

$$
U'(\theta)=\ell''(\theta),
$$

we obtain

$$
-E_\theta[\ell''(\theta)]
=
E_\theta[U(\theta)^2].
$$
$stat102_m03_l16_s5$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s06-iid-add',
  'proof',
  'Information adds for independent observations',
  $stat102_m03_l16_s6$
For independent observations,

$$
U_n(\theta)
=
\sum_{i=1}^nU_i(\theta).
$$

If each score has mean zero and observations are independent,

$$
\operatorname{Var}[U_n(\theta)]
=
\sum_{i=1}^n
\operatorname{Var}[U_i(\theta)].
$$

Thus for iid data,

$$
I_n(\theta)
=
nI_1(\theta).
$$
$stat102_m03_l16_s6$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s07-bernoulli',
  'derivation',
  'Bernoulli Fisher information',
  $stat102_m03_l16_s7$
For one Bernoulli observation,

$$
U(p)
=
\frac{X-p}{p(1-p)}.
$$

Since

$$
\operatorname{Var}(X)=p(1-p),
$$

we obtain

$$
I_1(p)
=
E[U(p)^2]
=
\frac1{p(1-p)}.
$$

Hence

$$
I_n(p)
=
\frac n{p(1-p)}.
$$
$stat102_m03_l16_s7$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s08-poisson',
  'derivation',
  'Poisson Fisher information',
  $stat102_m03_l16_s8$
For one Poisson observation,

$$
U(\lambda)
=
-1+\frac X\lambda.
$$

Because

$$
\operatorname{Var}(X)=\lambda,
$$

we have

$$
I_1(\lambda)
=
\operatorname{Var}
\left(
\frac X\lambda
\right)
=
\frac1\lambda.
$$

Thus

$$
I_n(\lambda)=\frac n\lambda.
$$
$stat102_m03_l16_s8$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s09-exponential',
  'derivation',
  'Exponential rate information',
  $stat102_m03_l16_s9$
For one exponential observation with rate $\lambda$,

$$
\ell(\lambda)
=
\log\lambda-\lambda X.
$$

Then

$$
\ell''(\lambda)
=
-\frac1{\lambda^2}.
$$

Therefore

$$
I_1(\lambda)
=
\frac1{\lambda^2},
$$

and

$$
I_n(\lambda)
=
\frac n{\lambda^2}.
$$
$stat102_m03_l16_s9$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s10-normal-mean',
  'derivation',
  'Normal mean information',
  $stat102_m03_l16_s10$
For

$$
X\sim N(\mu,\sigma^2)
$$

with known $\sigma^2$,

$$
U(\mu)
=
\frac{X-\mu}{\sigma^2}.
$$

Thus

$$
I_1(\mu)
=
\frac{
\operatorname{Var}(X)
}{
\sigma^4
}
=
\frac1{\sigma^2}.
$$

Hence

$$
I_n(\mu)
=
\frac n{\sigma^2}.
$$
$stat102_m03_l16_s10$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s11-normal-matrix',
  'derivation',
  'Normal information matrix for mean and variance',
  $stat102_m03_l16_s11$
Let

$$
\theta=(\mu,v),
\qquad v=\sigma^2.
$$

For one normal observation,

$$
I(\mu,v)
=
\begin{pmatrix}
1/v & 0\\
0 & 1/(2v^2)
\end{pmatrix}.
$$

For $n$ iid observations,

$$
I_n(\mu,v)
=
nI(\mu,v).
$$
$stat102_m03_l16_s11$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s12-orthogonal',
  'theory',
  'Orthogonal parameters',
  $stat102_m03_l16_s12$
In the normal $(\mu,\sigma^2)$ parameterisation, the expected information has zero off-diagonal entry:

$$
I_{\mu,\sigma^2}=0.
$$

This means the parameters are orthogonal in the Fisher-information sense.

Local first-order uncertainty in one parameter does not couple with the other through expected information.
$stat102_m03_l16_s12$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s13-observed-v-expected',
  'theory',
  'Observed versus expected information',
  $stat102_m03_l16_s13$
Observed information

$$
j(\theta)
$$

depends on the realised sample.

Expected information

$$
I(\theta)
$$

averages curvature over repeated samples.

They often agree asymptotically but can differ substantially in small samples or non-quadratic likelihoods.
$stat102_m03_l16_s13$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s14-precision',
  'theory',
  'Information and approximate precision',
  $stat102_m03_l16_s14$
In regular parametric models,

$$
\operatorname{Var}(
\widehat\theta_{\mathrm{MLE}}
)
\approx
I_n(\theta)^{-1}.
$$

Thus larger information means smaller estimator variance.

Because

$$
I_n(\theta)=nI_1(\theta),
$$

standard errors commonly decrease at order

$$
n^{-1/2}.
$$
$stat102_m03_l16_s14$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s15-se',
  'application',
  'Curvature-based standard errors',
  $stat102_m03_l16_s15$
A common plug-in approximation is

$$
\widehat{\operatorname{SE}}
(\widehat\theta)
=
\frac1{
\sqrt{
j(\widehat\theta)
}
}.
$$

Alternatively one may use

$$
I(\widehat\theta)^{-1/2}.
$$

For vector parameters, the approximate covariance matrix is the inverse information matrix.
$stat102_m03_l16_s15$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s16-reparam',
  'derivation',
  'Transformation of Fisher information',
  $stat102_m03_l16_s16$
Suppose

$$
\eta=g(\theta)
$$

is one-to-one and differentiable.

Then

$$
I_\eta(\eta)
=
I_\theta(\theta)
\left(
\frac{d\theta}{d\eta}
\right)^2.
$$

In vector form, information transforms through the Jacobian of the parameter map.

Unlike likelihood itself, information depends on parameter scale.
$stat102_m03_l16_s16$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s17-cr-preview',
  'theory',
  'Preview of the Cramér–Rao bound',
  $stat102_m03_l16_s17$
For suitable unbiased estimators under regularity,

$$
\operatorname{Var}_\theta(T)
\ge
\frac{
[\tau'(\theta)]^2
}{
I_n(\theta)
}.
$$

Thus Fisher information will provide a lower bound on variance.

The precise theorem and equality conditions are developed in M04.
$stat102_m03_l16_s17$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s18-failure',
  'theory',
  'Information identities can fail in irregular models',
  $stat102_m03_l16_s18$
In models with parameter-dependent support, boundary parameters, nondifferentiability or non-identifiability, the identities

$$
E[U]=0
$$

and

$$
I=-E[\ell'']=E[U^2]
$$

may fail or require modification.

The Uniform$(0,\theta)$ model is again a central example.
$stat102_m03_l16_s18$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s19-misconception',
  'misconception',
  'Information misconceptions',
  $stat102_m03_l16_s19$
Common errors include:

- confusing observed and expected information;
- forgetting the minus sign in $-\ell''$;
- treating information as invariant to reparameterisation;
- using $I^{-1}$ as an exact finite-sample variance without justification;
- applying regular information identities to support-dependent models;
- assuming zero off-diagonal information implies literal independence of estimators.
$stat102_m03_l16_s19$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'stat-ug-102-l16-s20-mastery',
  'mastery_check',
  'Lesson 16 mastery synthesis',
  $stat102_m03_l16_s20$
A learner has mastered this lesson when they can derive observed information, Fisher information and the score-variance identity; prove information additivity; compute information for common parametric models; and interpret inverse information as approximate estimator precision.

They should also know exactly where regularity assumptions enter.
$stat102_m03_l16_s20$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s01-orientation',
  'orientation',
  'When likelihood theory meets computation',
  $stat102_m03_l17_s1$
Simple textbook likelihoods often yield closed-form MLEs.

Real likelihoods may instead involve:

- constraints;
- nuisance parameters;
- multiple local maxima;
- nearly flat directions;
- boundary solutions;
- non-identifiability;
- numerical underflow;
- non-existent finite maximisers.

A defensible likelihood analysis must combine mathematics and numerical diagnostics.
$stat102_m03_l17_s1$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s02-invariance',
  'theory',
  'MLE invariance under transformations',
  $stat102_m03_l17_s2$
Suppose $\widehat\theta$ maximises $L(\theta)$ and define

$$
\eta=g(\theta).
$$

Then the MLE of the transformed target is

$$
\widehat\eta
=
g(\widehat\theta),
$$

with appropriate interpretation when $g$ is not one-to-one.

For one-to-one transformations, this follows immediately from preserved likelihood ordering.
$stat102_m03_l17_s2$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s03-invariance-proof',
  'proof',
  'Proof for a one-to-one reparameterisation',
  $stat102_m03_l17_s3$
Let

$$
\eta=g(\theta)
$$

be one-to-one.

The reparameterised likelihood is

$$
L^*(\eta)
=
L(g^{-1}(\eta)).
$$

If $\widehat\theta$ maximises $L$, then for every $\eta$,

$$
L^*(\eta)
=
L(g^{-1}(\eta))
\le
L(\widehat\theta)
=
L^*(g(\widehat\theta)).
$$

Hence

$$
\widehat\eta=g(\widehat\theta).
$$
$stat102_m03_l17_s3$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s04-many-one',
  'theory',
  'Many-to-one transformations',
  $stat102_m03_l17_s4$
If $g$ is not one-to-one, multiple parameter values may correspond to the same transformed parameter.

The induced likelihood for

$$
\eta=g(\theta)
$$

can be defined through optimisation over the fibre

$$
\{\theta:g(\theta)=\eta\}.
$$

Then

$$
L_\eta(\eta)
=
\sup_{\theta:g(\theta)=\eta}
L(\theta).
$$

This is closely related to profile likelihood.
$stat102_m03_l17_s4$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s05-numeric',
  'application',
  'Numerical maximisation of log-likelihood',
  $stat102_m03_l17_s5$
When analytic solutions are unavailable, maximise

$$
\ell(\theta)
$$

numerically.

A reliable workflow should:

1. choose a stable parameterisation;
2. obtain sensible starting values;
3. enforce constraints;
4. maximise the log-likelihood;
5. inspect convergence;
6. inspect gradients;
7. inspect curvature;
8. repeat from multiple starting points where necessary.
$stat102_m03_l17_s5$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s06-newton',
  'derivation',
  'Newton–Raphson optimisation',
  $stat102_m03_l17_s6$
For a scalar parameter,

$$
\theta^{(k+1)}
=
\theta^{(k)}
-
\frac{
\ell'(\theta^{(k)})
}{
\ell''(\theta^{(k)})
}.
$$

Using score and observed information,

$$
\theta^{(k+1)}
=
\theta^{(k)}
+
\frac{
U(\theta^{(k)})
}{
j(\theta^{(k)})
}.
$$

Near a regular maximum, Newton's method can converge very rapidly.
$stat102_m03_l17_s6$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s07-fisher-scoring',
  'derivation',
  'Fisher scoring',
  $stat102_m03_l17_s7$
Fisher scoring replaces observed curvature by expected information:

$$
\theta^{(k+1)}
=
\theta^{(k)}
+
I(\theta^{(k)})^{-1}
U(\theta^{(k)}).
$$

In vector problems,

$$
\theta^{(k+1)}
=
\theta^{(k)}
+
I(\theta^{(k)})^{-1}
U(\theta^{(k)}).
$$

This is fundamental in many likelihood-based algorithms.
$stat102_m03_l17_s7$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s08-gradient',
  'theory',
  'Gradient-based optimisation',
  $stat102_m03_l17_s8$
For high-dimensional parameters, one may use gradient methods:

$$
\theta^{(k+1)}
=
\theta^{(k)}
+
\alpha_k
\nabla\ell(\theta^{(k)}),
$$

where $\alpha_k$ is a step size.

Modern optimisers improve this basic scheme through adaptive scaling, line searches or quasi-Newton approximations.
$stat102_m03_l17_s8$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s09-constraints',
  'application',
  'Transforming constrained parameters',
  $stat102_m03_l17_s9$
Positive parameters can be represented as

$$
\lambda=e^\eta,
\qquad \eta\in\mathbb R.
$$

Probabilities may be represented by

$$
p
=
\frac{e^\eta}
{1+e^\eta}.
$$

Optimisation then occurs over an unconstrained real parameter while automatically respecting the original parameter space.
$stat102_m03_l17_s9$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s10-starting',
  'theory',
  'Starting values and basin dependence',
  $stat102_m03_l17_s10$
In non-concave likelihoods, different initial values may converge to different local optima.

Therefore one should not interpret a successful optimisation message as proof of global maximality.

Multiple starting values and likelihood-surface exploration are important diagnostics.
$stat102_m03_l17_s10$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s11-flat',
  'theory',
  'Flat likelihoods and weak identification',
  $stat102_m03_l17_s11$
If the likelihood changes very little across a direction in parameter space, the Hessian has a small eigenvalue in that direction.

Consequences include:

- large standard errors;
- unstable optimisation;
- strong parameter correlation;
- sensitivity to numerical tolerances.

Flatness is inferential information, not merely a computational nuisance.
$stat102_m03_l17_s11$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s12-ridge',
  'theory',
  'Likelihood ridges and non-identifiability',
  $stat102_m03_l17_s12$
Suppose the sampling distribution depends on parameters only through

$$
\theta_1+\theta_2.
$$

Then many pairs

$$
(\theta_1,\theta_2)
$$

produce the same distribution.

The likelihood may contain a ridge of equal maxima.

No numerical optimiser can recover uniquely identifiable components from a fundamentally non-identifiable model.
$stat102_m03_l17_s12$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s13-nonexist',
  'worked_example',
  'A finite MLE may fail to exist',
  $stat102_m03_l17_s13$
Suppose

$$
X_1=\cdots=X_n=c
$$

under a normal model with parameter space

$$
\sigma^2>0.
$$

At

$$
\mu=c,
$$

the residual sum of squares is zero.

As

$$
\sigma^2\downarrow0,
$$

the likelihood increases without attaining its supremum inside the parameter space.

Thus a finite admissible variance MLE does not exist.
$stat102_m03_l17_s13$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s14-boundary',
  'worked_example',
  'Boundary MLE pathology',
  $stat102_m03_l17_s14$
For Bernoulli data with all observations equal to one,

$$
L(p)=p^n.
$$

The MLE is

$$
\widehat p=1.
$$

At a boundary point, standard quadratic approximations and symmetric normal standard errors may become unreliable.

Regular asymptotic theory must be reconsidered.
$stat102_m03_l17_s14$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s15-support',
  'theory',
  'Parameter-dependent support creates irregular likelihoods',
  $stat102_m03_l17_s15$
For

$$
X_i\sim U(0,\theta),
$$

the likelihood is

$$
L(\theta)
=
\theta^{-n}
\mathbf 1(\theta\ge X_{(n)}).
$$

The maximum occurs at the moving support boundary

$$
\widehat\theta=X_{(n)}.
$$

Standard score and Fisher-information theory does not apply in its usual regular form.
$stat102_m03_l17_s15$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s16-underflow',
  'application',
  'Why log-likelihood prevents numerical underflow',
  $stat102_m03_l17_s16$
A product such as

$$
\prod_{i=1}^{10000}
f(x_i;\theta)
$$

may underflow to numerical zero even when every contribution is positive.

Instead compute

$$
\ell(\theta)
=
\sum_{i=1}^{10000}
\log f(x_i;\theta).
$$

Log-likelihood preserves maximisers while remaining numerically stable over vastly wider ranges.
$stat102_m03_l17_s16$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s17-hessian',
  'application',
  'Hessian diagnostics after optimisation',
  $stat102_m03_l17_s17$
After obtaining $\widehat\theta$, inspect the Hessian.

For a regular local maximum,

$$
-H(\widehat\theta)
$$

should be positive definite.

Near-zero or negative eigenvalues of the observed information can indicate:

- flatness;
- saddle points;
- poor convergence;
- non-identifiability;
- boundary complications.
$stat102_m03_l17_s17$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s18-workflow',
  'application',
  'A defensible MLE diagnostic workflow',
  $stat102_m03_l17_s18$
After numerical optimisation:

1. verify parameter constraints;
2. verify the log-likelihood value;
3. inspect gradient magnitude;
4. inspect Hessian eigenvalues;
5. repeat from several starting values;
6. compare competing solutions;
7. inspect profiles or contours;
8. check whether the optimum lies near a boundary;
9. report numerical warnings.

Optimisation output is evidence, not proof.
$stat102_m03_l17_s18$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s19-misconception',
  'misconception',
  'Numerical likelihood misconceptions',
  $stat102_m03_l17_s19$
Common errors include:

- trusting a convergence flag without diagnostics;
- assuming one starting value is enough;
- using raw likelihood products instead of log-likelihood;
- interpreting numerical non-convergence as automatically proving model failure;
- treating a ridge as an optimisation bug rather than possible non-identifiability;
- applying regular standard errors at irregular boundaries;
- confusing transformed-parameter optimisation with changing the underlying likelihood.
$stat102_m03_l17_s19$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'stat-ug-102-l17-s20-mastery',
  'mastery_check',
  'M03 mastery synthesis',
  $stat102_m03_l17_s20$
A learner has mastered M03 when they can construct and analyse likelihoods, derive MLEs, score functions and Fisher information, use reparameterisation correctly, perform numerical likelihood optimisation and diagnose irregular cases.

They should understand both the elegant regular theory and the precise conditions under which that theory can fail.
$stat102_m03_l17_s20$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'teaching_strategy',
  'M03 · L12 · Teaching progression',
  $stat102_m03_l12_ti1$
Begin with the fixed-data/varying-parameter distinction before any algebraic likelihood manipulation.
$stat102_m03_l12_ti1$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'explanation_variant',
  'M03 · L12 · Alternative explanation',
  $stat102_m03_l12_ti2$
Use a two-column comparison: probability varies data with theta fixed; likelihood varies theta with data fixed.
$stat102_m03_l12_ti2$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'misconception',
  'M03 · L12 · Misconception diagnostic',
  $stat102_m03_l12_ti3$
Ask whether L(theta;x) integrates to one over theta.
$stat102_m03_l12_ti3$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'diagnostic_question',
  'M03 · L12 · Mathematical diagnostic',
  $stat102_m03_l12_ti4$
Construct Bernoulli, Poisson and Uniform likelihoods from their joint sampling models.
$stat102_m03_l12_ti4$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'intervention_strategy',
  'M03 · L12 · Intervention strategy',
  $stat102_m03_l12_ti5$
Require explicit parameter space and support before simplifying any likelihood.
$stat102_m03_l12_ti5$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'socratic_sequence',
  'M03 · L12 · Socratic sequence',
  $stat102_m03_l12_ti6$
What is random before observation? What becomes fixed after observation? What now varies?
$stat102_m03_l12_ti6$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'diagnostic_question',
  'M03 · L12 · Support diagnostic',
  $stat102_m03_l12_ti7$
Ask which factors may be dropped from a Uniform likelihood and which cannot.
$stat102_m03_l12_ti7$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'explanation_variant',
  'M03 · L12 · Likelihood-ratio explanation',
  $stat102_m03_l12_ti8$
Use relative likelihood comparisons instead of interpreting raw height.
$stat102_m03_l12_ti8$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'teaching_strategy',
  'M03 · L12 · Proof discipline',
  $stat102_m03_l12_ti9$
Make students state why parameter-free constants preserve likelihood ordering.
$stat102_m03_l12_ti9$,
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
  '72447e7c-137a-4ebf-b828-c42e3acceb54'::uuid,
  'mastery_criterion',
  'M03 · L12 · Mastery criterion',
  $stat102_m03_l12_ti10$
Learner builds correct likelihoods including parameter-dependent support and interprets them relatively.
$stat102_m03_l12_ti10$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'teaching_strategy',
  'M03 · L13 · Teaching progression',
  $stat102_m03_l13_ti1$
Move from log transformation to slope, curvature, Hessians, contours and reparameterisation.
$stat102_m03_l13_ti1$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'explanation_variant',
  'M03 · L13 · Alternative explanation',
  $stat102_m03_l13_ti2$
Treat log-likelihood as a terrain map whose gradient gives direction and Hessian gives local shape.
$stat102_m03_l13_ti2$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'misconception',
  'M03 · L13 · Misconception diagnostic',
  $stat102_m03_l13_ti3$
Ask whether taking logs can change the MLE.
$stat102_m03_l13_ti3$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'diagnostic_question',
  'M03 · L13 · Mathematical diagnostic',
  $stat102_m03_l13_ti4$
Derive Bernoulli and normal log-likelihood curvature.
$stat102_m03_l13_ti4$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'intervention_strategy',
  'M03 · L13 · Intervention strategy',
  $stat102_m03_l13_ti5$
When students solve ell'=0, require them to classify the point and inspect boundaries.
$stat102_m03_l13_ti5$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'socratic_sequence',
  'M03 · L13 · Socratic sequence',
  $stat102_m03_l13_ti6$
Where is the surface rising, where is it flat, and is the curvature compatible with a maximum?
$stat102_m03_l13_ti6$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'diagnostic_question',
  'M03 · L13 · Reparameterisation diagnostic',
  $stat102_m03_l13_ti7$
Reparameterise lambda>0 using eta=log(lambda) without introducing a Jacobian factor.
$stat102_m03_l13_ti7$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'explanation_variant',
  'M03 · L13 · Geometry variant',
  $stat102_m03_l13_ti8$
Use contour ellipses and Hessian eigen-directions for multivariate likelihoods.
$stat102_m03_l13_ti8$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'teaching_strategy',
  'M03 · L13 · Profile-likelihood preview',
  $stat102_m03_l13_ti9$
Show nuisance profiling geometrically as following the ridge of conditional maxima.
$stat102_m03_l13_ti9$,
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
  'e2546288-4d4a-4473-8599-df2dd5cfcb59'::uuid,
  'mastery_criterion',
  'M03 · L13 · Mastery criterion',
  $stat102_m03_l13_ti10$
Learner analyses likelihood geometry and reparameterises likelihoods correctly.
$stat102_m03_l13_ti10$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'teaching_strategy',
  'M03 · L14 · Teaching progression',
  $stat102_m03_l14_ti1$
Define MLE by global argmax, then derive interior, boundary and constrained cases.
$stat102_m03_l14_ti1$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'explanation_variant',
  'M03 · L14 · Alternative explanation',
  $stat102_m03_l14_ti2$
Frame differentiation as a candidate-generation tool rather than the definition of MLE.
$stat102_m03_l14_ti2$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'misconception',
  'M03 · L14 · Misconception diagnostic',
  $stat102_m03_l14_ti3$
Ask whether every root of the likelihood equation is an MLE.
$stat102_m03_l14_ti3$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'diagnostic_question',
  'M03 · L14 · Mathematical diagnostic',
  $stat102_m03_l14_ti4$
Derive MLEs for Bernoulli, Poisson, Exponential, Normal and Uniform models.
$stat102_m03_l14_ti4$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'intervention_strategy',
  'M03 · L14 · Intervention strategy',
  $stat102_m03_l14_ti5$
Require existence, uniqueness, parameter-space and global-optimum checks after every derivative calculation.
$stat102_m03_l14_ti5$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'socratic_sequence',
  'M03 · L14 · Socratic sequence',
  $stat102_m03_l14_ti6$
What is the parameter space? Is the candidate interior? Could the boundary give a larger likelihood?
$stat102_m03_l14_ti6$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'diagnostic_question',
  'M03 · L14 · Bias diagnostic',
  $stat102_m03_l14_ti7$
Show that the normal variance MLE uses divisor n and is biased.
$stat102_m03_l14_ti7$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'explanation_variant',
  'M03 · L14 · Invariance explanation',
  $stat102_m03_l14_ti8$
Transform an already-derived MLE to estimate a nonlinear parameter.
$stat102_m03_l14_ti8$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'teaching_strategy',
  'M03 · L14 · Computational bridge',
  $stat102_m03_l14_ti9$
Move from closed-form examples to numerical argmax problems while preserving the same definition.
$stat102_m03_l14_ti9$,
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
  'f82580f8-192f-4afa-bc5f-3ec98c341fb5'::uuid,
  'mastery_criterion',
  'M03 · L14 · Mastery criterion',
  $stat102_m03_l14_ti10$
Learner derives and validates MLEs rather than merely solving derivative equations.
$stat102_m03_l14_ti10$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'teaching_strategy',
  'M03 · L15 · Teaching progression',
  $stat102_m03_l15_ti1$
Introduce score as log-likelihood slope, derive likelihood equations, then prove E[U]=0 under regularity.
$stat102_m03_l15_ti1$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'explanation_variant',
  'M03 · L15 · Alternative explanation',
  $stat102_m03_l15_ti2$
Interpret the score as the local pressure pushing the parameter toward higher likelihood.
$stat102_m03_l15_ti2$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'misconception',
  'M03 · L15 · Misconception diagnostic',
  $stat102_m03_l15_ti3$
Ask whether E[U]=0 remains valid automatically for Uniform(0,theta).
$stat102_m03_l15_ti3$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'diagnostic_question',
  'M03 · L15 · Mathematical diagnostic',
  $stat102_m03_l15_ti4$
Derive Bernoulli, Poisson, normal-mean and normal-variance scores.
$stat102_m03_l15_ti4$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'intervention_strategy',
  'M03 · L15 · Intervention strategy',
  $stat102_m03_l15_ti5$
Require explicit regularity assumptions before using expected-score identities.
$stat102_m03_l15_ti5$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'socratic_sequence',
  'M03 · L15 · Socratic sequence',
  $stat102_m03_l15_ti6$
What does the sign of the score say locally? What does a zero score fail to prove?
$stat102_m03_l15_ti6$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'diagnostic_question',
  'M03 · L15 · Proof diagnostic',
  $stat102_m03_l15_ti7$
Derive E_theta[U(theta)]=0 by differentiating the normalisation condition.
$stat102_m03_l15_ti7$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'explanation_variant',
  'M03 · L15 · Estimating-equation connection',
  $stat102_m03_l15_ti8$
Relate score equations to the unbiased estimating equations from M02.
$stat102_m03_l15_ti8$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'teaching_strategy',
  'M03 · L15 · Numerical bridge',
  $stat102_m03_l15_ti9$
Use Newton-Raphson as score divided by curvature, then inspect convergence.
$stat102_m03_l15_ti9$,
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
  'd9ac2a95-9897-4ae8-87e3-ac29cc5a8b5c'::uuid,
  'mastery_criterion',
  'M03 · L15 · Mastery criterion',
  $stat102_m03_l15_ti10$
Learner derives scores, solves score equations and knows exactly when regular score identities apply.
$stat102_m03_l15_ti10$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'teaching_strategy',
  'M03 · L16 · Teaching progression',
  $stat102_m03_l16_ti1$
Observed curvature first, then expectation, score variance, additivity and approximate precision.
$stat102_m03_l16_ti1$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'explanation_variant',
  'M03 · L16 · Alternative explanation',
  $stat102_m03_l16_ti2$
Interpret information as how rapidly likelihood support falls away from the optimum.
$stat102_m03_l16_ti2$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'misconception',
  'M03 · L16 · Misconception diagnostic',
  $stat102_m03_l16_ti3$
Ask whether observed and expected information are identical for every realised sample.
$stat102_m03_l16_ti3$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'diagnostic_question',
  'M03 · L16 · Mathematical diagnostic',
  $stat102_m03_l16_ti4$
Compute Fisher information for Bernoulli, Poisson, Exponential and Normal models.
$stat102_m03_l16_ti4$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'intervention_strategy',
  'M03 · L16 · Intervention strategy',
  $stat102_m03_l16_ti5$
Require the learner to track whether information is per observation or for n observations.
$stat102_m03_l16_ti5$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'socratic_sequence',
  'M03 · L16 · Socratic sequence',
  $stat102_m03_l16_ti6$
How curved is the likelihood? How variable is the score? Why should these quantities agree?
$stat102_m03_l16_ti6$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'diagnostic_question',
  'M03 · L16 · Proof diagnostic',
  $stat102_m03_l16_ti7$
Prove I(theta)=-E ell''(theta)=E U(theta)^2 under regularity.
$stat102_m03_l16_ti7$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'explanation_variant',
  'M03 · L16 · Precision explanation',
  $stat102_m03_l16_ti8$
Connect inverse information with approximate estimator covariance and root-n precision.
$stat102_m03_l16_ti8$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'teaching_strategy',
  'M03 · L16 · Regularity warning',
  $stat102_m03_l16_ti9$
Contrast the regular calculations with the Uniform support-dependent model.
$stat102_m03_l16_ti9$,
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
  '87b0a810-09a0-45e5-9b32-aea2c41698ca'::uuid,
  'mastery_criterion',
  'M03 · L16 · Mastery criterion',
  $stat102_m03_l16_ti10$
Learner computes and interprets scalar and matrix Fisher information with correct assumptions.
$stat102_m03_l16_ti10$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'teaching_strategy',
  'M03 · L17 · Teaching progression',
  $stat102_m03_l17_ti1$
Start with invariance, then optimisation algorithms, diagnostics and pathological likelihood geometries.
$stat102_m03_l17_ti1$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'explanation_variant',
  'M03 · L17 · Alternative explanation',
  $stat102_m03_l17_ti2$
Treat numerical optimisation as a search through likelihood terrain rather than a black-box software task.
$stat102_m03_l17_ti2$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'misconception',
  'M03 · L17 · Misconception diagnostic',
  $stat102_m03_l17_ti3$
Ask whether a successful optimiser convergence message proves a global MLE.
$stat102_m03_l17_ti3$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'diagnostic_question',
  'M03 · L17 · Mathematical diagnostic',
  $stat102_m03_l17_ti4$
Derive Newton-Raphson and Fisher-scoring updates from score and curvature.
$stat102_m03_l17_ti4$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'intervention_strategy',
  'M03 · L17 · Intervention strategy',
  $stat102_m03_l17_ti5$
Require multiple starting values and gradient/Hessian checks for non-concave likelihoods.
$stat102_m03_l17_ti5$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'socratic_sequence',
  'M03 · L17 · Socratic sequence',
  $stat102_m03_l17_ti6$
Did the algorithm converge, did it converge to a stationary point, and is that point globally maximal?
$stat102_m03_l17_ti6$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'diagnostic_question',
  'M03 · L17 · Pathology diagnostic',
  $stat102_m03_l17_ti7$
Classify boundary maxima, ridges, non-identifiability and non-attained suprema.
$stat102_m03_l17_ti7$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'explanation_variant',
  'M03 · L17 · Constraint explanation',
  $stat102_m03_l17_ti8$
Use log and logistic transforms to make constrained optimisation unconstrained.
$stat102_m03_l17_ti8$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'teaching_strategy',
  'M03 · L17 · Numerical stability',
  $stat102_m03_l17_ti9$
Require log-likelihood rather than raw products for large samples.
$stat102_m03_l17_ti9$,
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
  '4757e7f7-3427-4954-bb08-46f2ba9c4a6d'::uuid,
  'mastery_criterion',
  'M03 · L17 · Mastery criterion',
  $stat102_m03_l17_ti10$
Learner performs defensible numerical MLE analysis and recognises when regular likelihood theory fails.
$stat102_m03_l17_ti10$,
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
  v_non_draft_sections integer;
  v_non_draft_ti integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03';

  select min(n), max(n)
  into v_min_sections, v_max_sections
  from (
    select l.id, count(s.id) as n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M03'
    group by l.id
  ) q;

  select min(n), max(n)
  into v_min_ti, v_max_ti
  from (
    select l.id, count(ti.id) as n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    left join public.academic_teaching_intelligence ti
      on ti.lesson_id=l.id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M03'
    group by l.id
  ) q;

  select count(*)
  into v_non_draft_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03'
    and s.lifecycle_status <> 'draft';

  select count(*)
  into v_non_draft_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03'
    and ti.lifecycle_status <> 'draft';

  if v_sections <> 120 then
    raise exception
      'M03 expected 120 sections, found %',
      v_sections;
  end if;

  if v_ti <> 60 then
    raise exception
      'M03 expected 60 teaching-intelligence records, found %',
      v_ti;
  end if;

  if v_min_sections <> 20 or v_max_sections <> 20 then
    raise exception
      'M03 expected 20 sections per lesson. min=%, max=%',
      v_min_sections,
      v_max_sections;
  end if;

  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception
      'M03 expected 10 TI per lesson. min=%, max=%',
      v_min_ti,
      v_max_ti;
  end if;

  if v_non_draft_sections <> 0 or v_non_draft_ti <> 0 then
    raise exception
      'M03 expected all draft. sections non-draft=%, TI non-draft=%',
      v_non_draft_sections,
      v_non_draft_ti;
  end if;

end;
$verify$;

commit;
