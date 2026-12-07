
-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M01 · Mathematical Foundations of Statistical Inference
-- Scholarly Teaching Pack v1
--
-- 5 lessons
-- 100 scholarly sections
-- 50 teaching-intelligence records
--
-- Proof-heavy mathematical statistical inference.
-- Lifecycle remains draft.
-- No delivery enablement.
-- No review/approval/publication transitions.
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
    and m.module_key='M01'
    and l.lifecycle_status='draft';

  if v_lessons<>5 then
    raise exception 'STAT-UG-102 M01 expected 5 draft lesson shells, found %.',v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  where s.lesson_id in (
    'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
    '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
    'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
    '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
    'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid
  );

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  where ti.lesson_id in (
    'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
    '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
    'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
    '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
    'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid
  );

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'STAT-UG-102 M01 requires empty content shell. sections=%, teaching_intelligence=%',
      v_sections,v_ti;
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s01-orientation',
  'theory',
  'Why statistical inference begins with a probability model',
  $stat102_m01_l1_s_1$
Statistical inference starts before any estimator, confidence interval or test is calculated. We first specify a family of probability laws that could plausibly have generated the observable data.

A statistical model is written

$$
\mathcal P=\{P_\theta:\theta\in\Theta\},
$$

where $\mathcal X$ is the sample space, $\Theta$ is the parameter space and $P_\theta$ describes the distribution of the observable random object when the true parameter is $\theta$.

Inference then asks which features of $\theta$ are supported by an observation $X=x$.

The distinction between the **random object** $X$ and the **observed value** $x$ will be maintained throughout the course.
$stat102_m01_l1_s_1$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s02-experiment',
  'theory',
  'The mathematical structure of a statistical experiment',
  $stat102_m01_l1_s_2$
A statistical experiment can be represented as

$$
(\mathcal X,\mathcal A,\{P_\theta:\theta\in\Theta\}),
$$

where $(\mathcal X,\mathcal A)$ is a measurable sample space.

For each $\theta\in\Theta$,

$$
P_\theta:\mathcal A\to[0,1]
$$

is a probability measure.

The sigma-algebra $\mathcal A$ determines which subsets of $\mathcal X$ are measurable events. In elementary examples $\mathcal A$ is usually implicit, but the notation matters because statistics must be measurable functions of the observations.

This structure separates the **observable space** from the **unknown parameter space**.
$stat102_m01_l1_s_2$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s03-sample-space',
  'theory',
  'Sample spaces and observable outcomes',
  $stat102_m01_l1_s_3$
The sample space contains possible observable outcomes, not possible parameter values.

For one Bernoulli observation,

$$
\mathcal X=\{0,1\},
$$

whereas for $n$ Bernoulli observations,

$$
\mathcal X=\{0,1\}^n.
$$

For a continuous measurement,

$$
\mathcal X=\mathbb R
$$

or an appropriate subset such as $(0,\infty)$.

Confusing $\mathcal X$ with $\Theta$ causes serious conceptual errors. The data $x$ live in $\mathcal X$; the parameter $\theta$ lives in $\Theta$.
$stat102_m01_l1_s_3$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s04-parameter-space',
  'theory',
  'Parameter spaces and model restrictions',
  $stat102_m01_l1_s_4$
The parameter space $\Theta$ contains all parameter values allowed by the model.

Examples include

$$
\Theta=(0,1)
$$

for a Bernoulli probability,

$$
\Theta=(0,\infty)
$$

for a Poisson rate, and

$$
\Theta=\mathbb R\times(0,\infty)
$$

for $(\mu,\sigma^2)$ in a normal model.

Restrictions on $\Theta$ are mathematical assumptions. They affect optimisation, identifiability, boundary behaviour and asymptotic arguments. An estimator cannot be evaluated properly without knowing which values are admissible.
$stat102_m01_l1_s_4$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s05-family',
  'theory',
  'A family of distributions indexed by a parameter',
  $stat102_m01_l1_s_5$
The notation

$$
X\sim P_\theta
$$

means that the distribution of $X$ depends on the unknown parameter $\theta$.

For a Bernoulli model,

$$
P_\theta(X=x)
=
\theta^x(1-\theta)^{1-x},
\qquad x\in\{0,1\}.
$$

The same observable outcome can therefore have different probabilities under different parameter values.

Statistical inference exploits how the distribution of the observable data changes as $\theta$ changes.
$stat102_m01_l1_s_5$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s06-density',
  'derivation',
  'Density and mass-function representations',
  $stat102_m01_l1_s_6$
If every $P_\theta$ admits a density or probability mass function relative to a common dominating measure, write

$$
f_\theta(x).
$$

For discrete models the dominating measure is commonly counting measure; for ordinary continuous models it is Lebesgue measure.

Then

$$
P_\theta(X\in A)
=
\int_A f_\theta(x)\,d\mu(x).
$$

This common-density representation later permits likelihoods to be written as functions of $\theta$ for fixed observed $x$.
$stat102_m01_l1_s_6$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s07-dominated',
  'theory',
  'Dominated statistical models',
  $stat102_m01_l1_s_7$
A model is dominated if there exists a measure $\mu$ such that

$$
P_\theta\ll\mu
\qquad
\text{for every }\theta\in\Theta.
$$

Then every $P_\theta$ possesses a Radon–Nikodym derivative

$$
f_\theta=\frac{dP_\theta}{d\mu}.
$$

Most elementary parametric models used in this course are dominated.

The condition is mathematically useful because likelihood ratios, scores and Fisher information can then be developed through densities with respect to a common measure.
$stat102_m01_l1_s_7$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s08-identifiability',
  'theory',
  'Identifiability',
  $stat102_m01_l1_s_8$
A model is identifiable if

$$
P_{\theta_1}=P_{\theta_2}
\quad\Longrightarrow\quad
\theta_1=\theta_2.
$$

If two distinct parameter values generate exactly the same observable distribution, no statistical procedure can distinguish them from data alone.

For example, if a model were parameterised so that the distribution depended only on $\theta^2$, then $\theta$ and $-\theta$ would be observationally equivalent unless the parameter space imposed an additional restriction.

Identifiability is therefore logically prior to estimation.
$stat102_m01_l1_s_8$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s09-nonidentifiable',
  'worked_example',
  'Worked example: a non-identifiable parameterisation',
  $stat102_m01_l1_s_9$
Suppose

$$
X\sim N(\theta^2,1),
\qquad
\theta\in\mathbb R.
$$

Then

$$
P_\theta=P_{-\theta}.
$$

For instance,

$$
P_2=P_{-2}.
$$

No amount of data from this model can determine the sign of $\theta$.

The model can be made identifiable by redefining the parameter as

$$
\eta=\theta^2\in[0,\infty).
$$

This example shows that identifiability is a property of the parameterisation of the probability family, not merely of the density formula.
$stat102_m01_l1_s_9$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s10-nuisance',
  'theory',
  'Parameters of interest and nuisance parameters',
  $stat102_m01_l1_s_10$
Often the complete parameter is

$$
\theta=(\psi,\lambda),
$$

where $\psi$ is the target of inference and $\lambda$ is a nuisance parameter.

For

$$
X_1,\ldots,X_n\sim N(\mu,\sigma^2),
$$

an analysis may target $\mu$ while $\sigma^2$ remains unknown.

Calling $\sigma^2$ a nuisance parameter does not mean it is irrelevant. Its uncertainty changes the sampling distribution of procedures for $\mu$, producing the Student $t$ theory developed later.
$stat102_m01_l1_s_10$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s11-vector',
  'theory',
  'Scalar and vector parameters',
  $stat102_m01_l1_s_11$
Parameters need not be one-dimensional.

A multivariate parameter may be written

$$
\theta=(\theta_1,\ldots,\theta_p)^\top\in\Theta\subseteq\mathbb R^p.
$$

For a normal model with unknown mean and variance,

$$
\theta=(\mu,\sigma^2).
$$

Later the score becomes a vector

$$
U(\theta)
=
\nabla_\theta\ell(\theta),
$$

and Fisher information becomes a matrix.

The scalar theory is therefore a special case of a broader geometric framework.
$stat102_m01_l1_s_11$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s12-bernoulli',
  'worked_example',
  'Model example: Bernoulli sampling',
  $stat102_m01_l1_s_12$
Let

$$
X\sim\operatorname{Bernoulli}(p),
\qquad
p\in(0,1).
$$

Then

$$
P_p(X=x)=p^x(1-p)^{1-x},
\qquad x\in\{0,1\}.
$$

Here

$$
\mathcal X=\{0,1\},
\qquad
\Theta=(0,1).
$$

The data space and parameter space are completely different mathematical objects.

Later, with repeated observations, the number of successes will carry substantial information about $p$.
$stat102_m01_l1_s_12$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s13-poisson',
  'worked_example',
  'Model example: Poisson counts',
  $stat102_m01_l1_s_13$
Suppose

$$
X\sim\operatorname{Poisson}(\lambda),
\qquad
\lambda>0.
$$

The model is

$$
P_\lambda(X=x)
=
e^{-\lambda}\frac{\lambda^x}{x!},
\qquad
x=0,1,2,\ldots.
$$

Thus

$$
\mathcal X=\{0,1,2,\ldots\},
\qquad
\Theta=(0,\infty).
$$

The same symbol $\lambda$ controls both

$$
E_\lambda[X]=\lambda
$$

and

$$
\operatorname{Var}_\lambda(X)=\lambda.
$$

This structural relationship will later influence estimation and information.
$stat102_m01_l1_s_13$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s14-normal',
  'worked_example',
  'Model example: the normal location-scale family',
  $stat102_m01_l1_s_14$
For

$$
X\sim N(\mu,\sigma^2),
$$

the density is

$$
f_{\mu,\sigma^2}(x)
=
\frac{1}{\sqrt{2\pi\sigma^2}}
\exp\left\{
-\frac{(x-\mu)^2}{2\sigma^2}
\right\}.
$$

The parameter space is

$$
\Theta=\mathbb R\times(0,\infty).
$$

This two-parameter model illustrates target versus nuisance parameters, vector scores, exact finite-sample distributions and likelihood geometry.
$stat102_m01_l1_s_14$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s15-support',
  'theory',
  'Parameter-dependent support',
  $stat102_m01_l1_s_15$
A regular model often has support that does not depend on $\theta$, but this need not hold.

For

$$
X\sim U(0,\theta),
\qquad
\theta>0,
$$

the density is

$$
f_\theta(x)
=
\frac1\theta
\mathbf 1(0<x<\theta).
$$

The support changes with $\theta$.

This apparently small detail breaks several standard regularity arguments involving differentiation under the integral sign. The uniform model will therefore be a recurring counterexample to overly automatic likelihood theory.
$stat102_m01_l1_s_15$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s16-reparam',
  'theory',
  'Equivalent reparameterisations',
  $stat102_m01_l1_s_16$
A one-to-one transformation

$$
\eta=g(\theta)
$$

can describe the same family of probability distributions using a different coordinate system.

For the exponential distribution one may parameterise by rate

$$
\lambda>0
$$

or mean

$$
\mu=\frac1\lambda.
$$

The scientific interpretation and numerical geometry change, but the underlying family of probability laws does not.

Good inferential reasoning distinguishes properties of the model from artefacts of the chosen coordinate system.
$stat102_m01_l1_s_16$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s17-boundary',
  'theory',
  'Interior and boundary parameter values',
  $stat102_m01_l1_s_17$
The distinction between interior and boundary points matters in optimisation and asymptotics.

For

$$
\Theta=[0,\infty),
$$

the value $\theta=0$ is a boundary point.

A maximum-likelihood estimator may occur on the boundary, and standard Taylor expansions around an interior true value may fail.

Whenever an argument requires differentiability in a neighbourhood of $\theta$, the location of $\theta$ inside the parameter space must be checked rather than assumed.
$stat102_m01_l1_s_17$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s18-misspec',
  'application',
  'Model misspecification',
  $stat102_m01_l1_s_18$
Inference is conditional on a model.

If the true data-generating mechanism is not represented adequately by

$$
\{P_\theta:\theta\in\Theta\},
$$

then an estimator may be mathematically optimal inside the assumed family yet scientifically misleading.

Model specification therefore involves both mathematics and subject-matter reasoning: support, independence, distributional shape, structural constraints and measurement mechanisms all matter.

Formal inference cannot repair a fundamentally inappropriate probability model.
$stat102_m01_l1_s_18$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s19-misconception',
  'misconception',
  'Common foundational misconceptions',
  $stat102_m01_l1_s_19$
Frequent errors include:

- treating $\theta$ as random in ordinary frequentist modelling;
- confusing $\mathcal X$ with $\Theta$;
- assuming every density family is identifiable;
- ignoring parameter-space constraints during optimisation;
- forgetting that support may depend on the parameter;
- treating a nuisance parameter as if it were known;
- believing a statistical model is the same thing as the observed dataset.

These mistakes propagate into every later topic if they are not corrected early.
$stat102_m01_l1_s_19$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'stat-ug-102-l01-s20-mastery',
  'mastery_check',
  'Lesson 1 mastery synthesis',
  $stat102_m01_l1_s_20$
A learner has mastered this lesson when they can take a verbal statistical problem and specify

$$
(\mathcal X,\mathcal A,\{P_\theta:\theta\in\Theta\}),
$$

identify the target and nuisance components of $\theta$, determine whether the parameterisation is identifiable, recognise parameter-dependent support and explain which assumptions belong to the probability model.

The central habit is:

> define the probability model before performing inference.
$stat102_m01_l1_s_20$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s01-random-sample',
  'theory',
  'Random samples',
  $stat102_m01_l2_s_1$
A random sample of size $n$ from $P_\theta$ is usually written

$$
X_1,\ldots,X_n
\overset{\mathrm{iid}}{\sim}
P_\theta.
$$

The notation contains two assumptions:

1. the variables share the same distribution;
2. they are mutually independent.

The observed data are

$$
x_1,\ldots,x_n.
$$

Inference is performed using the probability distribution of the random sample before observation, even though calculations eventually use its realised values.
$stat102_m01_l2_s_1$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s02-joint',
  'derivation',
  'Joint distribution of an iid sample',
  $stat102_m01_l2_s_2$
If each observation has density or mass function $f_\theta$, independence gives

$$
f_\theta(x_1,\ldots,x_n)
=
\prod_{i=1}^n f_\theta(x_i).
$$

This factorisation is fundamental.

It produces the sample likelihood, allows sums of log-densities,

$$
\ell_n(\theta)
=
\sum_{i=1}^n\log f_\theta(X_i),
$$

and explains why information often grows approximately linearly with sample size.
$stat102_m01_l2_s_2$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s03-statistic',
  'theory',
  'Statistics as measurable transformations',
  $stat102_m01_l2_s_3$
A statistic is a measurable function of the sample that contains no unknown parameter:

$$
T=T(X_1,\ldots,X_n).
$$

Examples include

$$
\bar X=\frac1n\sum_{i=1}^n X_i,
$$

$$
S^2=\frac1{n-1}\sum_{i=1}^n(X_i-\bar X)^2,
$$

and

$$
X_{(n)}=\max_i X_i.
$$

A statistic is random before data are observed because it is a function of random variables.
$stat102_m01_l2_s_3$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s04-sampling-dist',
  'theory',
  'The sampling distribution',
  $stat102_m01_l2_s_4$
The sampling distribution of $T$ is the distribution induced by the model through the transformation

$$
T:\mathcal X^n\to\mathcal T.
$$

Formally, for a measurable set $B$,

$$
P_\theta(T\in B)
=
P_\theta\left(
(X_1,\ldots,X_n)\in T^{-1}(B)
\right).
$$

This is the mathematical object behind standard errors, confidence intervals and hypothesis tests.
$stat102_m01_l2_s_4$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s05-bernoulli-sum',
  'derivation',
  'Exact distribution of a Bernoulli sample sum',
  $stat102_m01_l2_s_5$
If

$$
X_i\overset{\mathrm{iid}}{\sim}\operatorname{Bernoulli}(p),
$$

then

$$
S_n=\sum_{i=1}^nX_i
$$

counts successes.

Using probability generating functions or direct combinatorial reasoning,

$$
S_n\sim\operatorname{Binomial}(n,p).
$$

Because

$$
\bar X=\frac{S_n}{n},
$$

the sample proportion has a discrete exact sampling distribution inherited from the binomial count.
$stat102_m01_l2_s_5$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s06-mean-moments',
  'derivation',
  'Mean and variance of the sample mean',
  $stat102_m01_l2_s_6$
For iid observations with

$$
E_\theta[X_i]=\mu,
\qquad
\operatorname{Var}_\theta(X_i)=\sigma^2,
$$

linearity gives

$$
E_\theta[\bar X]=\mu.
$$

Independence gives

$$
\operatorname{Var}_\theta(\bar X)
=
\frac1{n^2}\sum_{i=1}^n\sigma^2
=
\frac{\sigma^2}{n}.
$$

Thus averaging reduces variance at rate $1/n$, while standard deviation decreases at rate $1/\sqrt n$.
$stat102_m01_l2_s_6$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s07-normal-mean',
  'proof',
  'Exact distribution of a normal sample mean',
  $stat102_m01_l2_s_7$
If

$$
X_i\overset{\mathrm{iid}}{\sim}N(\mu,\sigma^2),
$$

then any linear combination of the sample is normal.

Therefore

$$
\bar X
=
\frac1n\sum_{i=1}^nX_i
$$

is normal with

$$
E[\bar X]=\mu,
\qquad
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n}.
$$

Hence exactly,

$$
\bar X\sim
N\left(\mu,\frac{\sigma^2}{n}\right).
$$

No central-limit approximation is needed.
$stat102_m01_l2_s_7$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s08-transformation',
  'derivation',
  'Distribution by transformation',
  $stat102_m01_l2_s_8$
Suppose $T=g(X)$ and $g$ is monotone.

For increasing $g$,

$$
F_T(t)
=
P(g(X)\le t)
=
P(X\le g^{-1}(t))
=
F_X(g^{-1}(t)).
$$

Differentiating gives

$$
f_T(t)
=
f_X(g^{-1}(t))
\left|
\frac{d}{dt}g^{-1}(t)
\right|.
$$

Sampling distributions are frequently obtained by applying exactly this transformation principle to statistics.
$stat102_m01_l2_s_8$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s09-order',
  'theory',
  'Order statistics',
  $stat102_m01_l2_s_9$
Sort the sample as

$$
X_{(1)}\le\cdots\le X_{(n)}.
$$

The variables $X_{(j)}$ are order statistics.

They are important because quantiles, ranges and extremes are functions of order statistics.

Although the original observations are iid, the order statistics are not independent in general. Their distributions arise from combinatorial probability and the parent CDF.
$stat102_m01_l2_s_9$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s10-maximum-cdf',
  'derivation',
  'Distribution of the sample maximum',
  $stat102_m01_l2_s_10$
For iid observations with CDF $F$,

$$
P(X_{(n)}\le x)
=
P(X_1\le x,\ldots,X_n\le x).
$$

By independence,

$$
F_{X_{(n)}}(x)
=
[F(x)]^n.
$$

If a density exists,

$$
f_{X_{(n)}}(x)
=
n[F(x)]^{n-1}f(x).
$$

This derivation is a model example of obtaining a nontrivial sampling distribution directly from probability principles.
$stat102_m01_l2_s_10$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s11-uniform-max',
  'worked_example',
  'Worked example: maximum of a uniform sample',
  $stat102_m01_l2_s_11$
Let

$$
X_1,\ldots,X_n
\overset{\mathrm{iid}}{\sim}
U(0,\theta).
$$

For $0<x<\theta$,

$$
P(X_{(n)}\le x)
=
\left(\frac{x}{\theta}\right)^n.
$$

Therefore

$$
f_{X_{(n)}}(x)
=
\frac{nx^{n-1}}{\theta^n}.
$$

The maximum is strongly informative about the upper boundary $\theta$, which explains why boundary models often produce estimators based on extremes.
$stat102_m01_l2_s_11$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s12-mgf',
  'derivation',
  'MGFs and sample sums',
  $stat102_m01_l2_s_12$
When moment-generating functions exist, independence gives

$$
M_{\sum X_i}(t)
=
\prod_{i=1}^nM_{X_i}(t)
=
[M_X(t)]^n.
$$

This can identify the exact distribution of a sample sum.

For Poisson observations,

$$
M_X(t)
=
\exp\{\lambda(e^t-1)\},
$$

hence

$$
\sum_{i=1}^nX_i
\sim
\operatorname{Poisson}(n\lambda).
$$

The method turns convolution into multiplication.
$stat102_m01_l2_s_12$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s13-standardisation',
  'derivation',
  'Standardising a statistic',
  $stat102_m01_l2_s_13$
If a statistic has mean $m_\theta$ and standard deviation $s_\theta>0$, define

$$
Z=\frac{T-m_\theta}{s_\theta}.
$$

A useful inferential statistic often has a distribution that is simpler than that of $T$ itself.

For a normal sample with known $\sigma$,

$$
Z
=
\frac{\bar X-\mu}{\sigma/\sqrt n}
\sim N(0,1).
$$

This is an exact pivotal structure and will later produce confidence intervals and tests.
$stat102_m01_l2_s_13$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s14-independence-stats',
  'theory',
  'Independence between statistics',
  $stat102_m01_l2_s_14$
Statistics derived from the same sample are generally dependent.

An important exception occurs under normal sampling:

$$
\bar X
\quad\text{and}\quad
S^2
$$

are independent.

That result is highly special and is responsible for exact Student $t$ theory.

Whenever a derivation multiplies distributions or conditions on one statistic while treating another as independent, the independence claim must be justified rather than assumed.
$stat102_m01_l2_s_14$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s15-finite-asymptotic',
  'theory',
  'Exact versus asymptotic sampling distributions',
  $stat102_m01_l2_s_15$
An **exact** sampling distribution is valid for the stated finite sample size.

An **asymptotic** distribution describes a limiting approximation such as

$$
\sqrt n(\bar X-\mu)
\xrightarrow{d}
N(0,\sigma^2).
$$

Normal sampling gives an exact normal law for $\bar X$; non-normal sampling may give only an approximate normal law for large $n$.

Confusing exact and asymptotic statements is one of the most common sources of unjustified inference.
$stat102_m01_l2_s_15$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s16-simulation',
  'application',
  'Simulation as a check on sampling theory',
  $stat102_m01_l2_s_16$
Sampling distributions can be investigated computationally.

For each Monte Carlo replicate:

1. generate a sample from $P_\theta$;
2. compute $T$;
3. store the realised statistic;
4. repeat many times.

The empirical distribution of the stored values approximates the sampling distribution of $T$.

Simulation does not replace mathematical derivation when an exact result is available, but it is valuable for checking algebra and studying cases where closed forms are difficult.
$stat102_m01_l2_s_16$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s17-worked',
  'worked_example',
  'Worked example: sampling variance of a mean',
  $stat102_m01_l2_s_17$
Suppose

$$
E[X_i]=10,
\qquad
\operatorname{Var}(X_i)=16,
$$

and $n=64$.

Then

$$
E[\bar X]=10
$$

and

$$
\operatorname{Var}(\bar X)
=
\frac{16}{64}
=
\frac14.
$$

Hence

$$
\operatorname{SE}(\bar X)=\frac12.
$$

The reduction in variability comes from repeated independent information, not from any assumption that individual observations become less variable.
$stat102_m01_l2_s_17$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s18-dependence',
  'application',
  'What changes when observations are dependent?',
  $stat102_m01_l2_s_18$
For identically distributed observations with common variance $\sigma^2$,

$$
\operatorname{Var}(\bar X)
=
\frac1{n^2}
\left[
n\sigma^2+
2\sum_{i<j}\operatorname{Cov}(X_i,X_j)
\right].
$$

The familiar formula

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n}
$$

therefore depends critically on independence or sufficient cancellation of covariance terms.

Clustered, longitudinal and time-series data require modified sampling theory.
$stat102_m01_l2_s_18$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s19-misconception',
  'misconception',
  'Sampling-distribution misconceptions',
  $stat102_m01_l2_s_19$
Common errors include:

- treating the observed statistic as still random after conditioning on the observed dataset;
- confusing the distribution of $X_i$ with the distribution of $\bar X$;
- assuming all statistics from the same sample are independent;
- using CLT approximations where an exact distribution is available;
- assuming iid sampling when the design creates dependence;
- forgetting that the sampling distribution depends on the unknown parameter.

These distinctions become central in inference.
$stat102_m01_l2_s_19$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'stat-ug-102-l02-s20-mastery',
  'mastery_check',
  'Lesson 2 mastery synthesis',
  $stat102_m01_l2_s_20$
A learner has mastered this lesson when they can begin with an iid probability model and derive the distribution, mean or variance of statistics such as

$$
\sum X_i,\qquad
\bar X,\qquad
X_{(n)},
$$

distinguish exact from asymptotic results, identify where independence is used and interpret a sampling distribution as repeated-sample behaviour of a statistic.
$stat102_m01_l2_s_20$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s01-orientation',
  'theory',
  'The hierarchy from scientific question to numerical estimate',
  $stat102_m01_l3_s_1$
Statistical inference should begin by specifying what quantity is being learned.

A useful hierarchy is

$$
\text{scientific question}
\longrightarrow
\text{estimand}
\longrightarrow
\text{estimator}
\longrightarrow
\text{estimate}.
$$

Failing to distinguish these stages can produce technically correct calculations that answer the wrong scientific question.

The estimand belongs to the model; the estimator is a random function of the data; the estimate is the realised numerical value after observing the sample.
$stat102_m01_l3_s_1$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s02-parameter-functional',
  'theory',
  'Estimands as parameter functionals',
  $stat102_m01_l3_s_2$
If the full model parameter is $\theta$, the inferential target may be

$$
\tau(\theta)
$$

rather than $\theta$ itself.

Examples include

$$
\tau(\mu,\sigma^2)=\mu,
$$

$$
\tau(p)=p(1-p),
$$

or a contrast

$$
\tau(\theta_1,\theta_2)=\theta_1-\theta_2.
$$

Thinking in terms of parameter functionals allows the full model to contain nuisance structure while inference focuses on the scientifically relevant quantity.
$stat102_m01_l3_s_2$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s03-estimator',
  'theory',
  'An estimator is a statistic',
  $stat102_m01_l3_s_3$
An estimator of $\tau(\theta)$ is a statistic

$$
\widehat\tau
=
T(X_1,\ldots,X_n).
$$

Because it is a statistic, $T$ cannot depend on an unknown parameter.

Before observation,

$$
\widehat\tau
$$

has a sampling distribution.

After observing $X=x$, the realised estimate is

$$
\widehat\tau(x).
$$

The same symbol is often used informally for estimator and estimate, so mathematical writing must make the context clear.
$stat102_m01_l3_s_3$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s04-notation',
  'theory',
  'Random uppercase and observed lowercase notation',
  $stat102_m01_l3_s_4$
A disciplined notation is

$$
X=(X_1,\ldots,X_n)
$$

for the random sample and

$$
x=(x_1,\ldots,x_n)
$$

for the observed sample.

Then

$$
T(X)
$$

is the estimator and

$$
T(x)
$$

is its observed value.

This distinction becomes especially important in likelihood theory, where the likelihood

$$
L(\theta;x)
$$

treats $x$ as fixed while varying $\theta$.
$stat102_m01_l3_s_4$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s05-mean',
  'worked_example',
  'Estimating a population mean',
  $stat102_m01_l3_s_5$
Suppose

$$
E_\theta[X_i]=\mu.
$$

A natural estimator is

$$
\widehat\mu=\bar X.
$$

Before observation,

$$
\bar X
$$

is random.

If the observed sample is

$$
x=(4,7,8,9),
$$

then the realised estimate is

$$
\bar x=7.
$$

The number $7$ is not a random variable; it is the realised value of the random estimator.
$stat102_m01_l3_s_5$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s06-variance',
  'worked_example',
  'Estimating a population variance',
  $stat102_m01_l3_s_6$
For iid observations with variance $\sigma^2$, two related statistics are

$$
\frac1n\sum_{i=1}^n(X_i-\bar X)^2
$$

and

$$
S^2
=
\frac1{n-1}
\sum_{i=1}^n(X_i-\bar X)^2.
$$

Both are estimators of a variance-related quantity, but they have different finite-sample properties.

The denominator $n-1$ is not a definition forced by algebra; it is motivated by inferential properties studied in M02.
$stat102_m01_l3_s_6$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s07-proportion',
  'worked_example',
  'Estimating a Bernoulli probability',
  $stat102_m01_l3_s_7$
For

$$
X_i\sim\operatorname{Bernoulli}(p),
$$

the sample mean is

$$
\widehat p
=
\bar X
=
\frac1n\sum_{i=1}^nX_i.
$$

Because each $X_i$ is $0$ or $1$, the sample mean is the sample proportion of successes.

The same statistic therefore has both an algebraic interpretation and a direct empirical interpretation.
$stat102_m01_l3_s_7$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s08-quantile',
  'theory',
  'Quantiles as estimands',
  $stat102_m01_l3_s_8$
Not every estimand is a moment.

For a continuous CDF $F_\theta$, the $q$th population quantile is

$$
\xi_q
=
F_\theta^{-1}(q).
$$

The median corresponds to $q=1/2$.

A sample quantile or order statistic can estimate $\xi_q$.

This example is important because it shows that statistical inference is not restricted to means and variances.
$stat102_m01_l3_s_8$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s09-contrast',
  'theory',
  'Contrasts, differences and ratios',
  $stat102_m01_l3_s_9$
Scientific questions often concern comparisons.

Two-group estimands include

$$
\mu_1-\mu_2,
$$

$$
\frac{\mu_1}{\mu_2},
$$

$$
p_1-p_2,
$$

and

$$
\log\left(\frac{p_1}{p_2}\right).
$$

The estimand must be chosen before interpreting an estimate.

Different contrasts can encode different scientific questions even when calculated from the same data.
$stat102_m01_l3_s_9$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s10-vector-target',
  'theory',
  'Vector-valued estimands',
  $stat102_m01_l3_s_10$
An estimand may itself be vector-valued.

For example,

$$
\tau(\theta)
=
(\mu,\sigma^2)^\top.
$$

An estimator is then

$$
\widehat\tau
=
(\widehat\mu,\widehat{\sigma^2})^\top.
$$

Its uncertainty is described not only through componentwise variances but through a covariance matrix.

This prepares the way for multiparameter likelihood and information theory.
$stat102_m01_l3_s_10$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s11-plug-in',
  'theory',
  'The plug-in principle',
  $stat102_m01_l3_s_11$
If $\widehat\theta$ estimates $\theta$, a natural estimator of

$$
g(\theta)
$$

is often

$$
g(\widehat\theta).
$$

For example, if $p$ is estimated by $\widehat p$, then

$$
p(1-p)
$$

may be estimated by

$$
\widehat p(1-\widehat p).
$$

The plug-in principle is simple and widely used, but its bias and uncertainty require analysis rather than assumption.
$stat102_m01_l3_s_11$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s12-empirical',
  'theory',
  'The empirical distribution as an estimator',
  $stat102_m01_l3_s_12$
The empirical CDF is

$$
F_n(x)
=
\frac1n
\sum_{i=1}^n
\mathbf 1(X_i\le x).
$$

For each fixed $x$, $F_n(x)$ is an estimator of

$$
F(x)=P(X\le x).
$$

Many estimators can be viewed as functionals of the empirical distribution.

This perspective connects elementary estimation to nonparametric statistics.
$stat102_m01_l3_s_12$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s13-identifiability',
  'theory',
  'Identifiability of an estimand',
  $stat102_m01_l3_s_13$
Even if the full parameter $\theta$ is not identifiable, a functional $\tau(\theta)$ may still be identifiable.

An estimand is identifiable if

$$
P_{\theta_1}=P_{\theta_2}
\quad\Longrightarrow\quad
\tau(\theta_1)=\tau(\theta_2).
$$

If observationally equivalent parameter values imply different values of the target, then the target cannot be learned from the model and data alone.

Identifiability must therefore be checked at the level of the actual inferential target.
$stat102_m01_l3_s_13$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s14-reparam',
  'theory',
  'Estimands under reparameterisation',
  $stat102_m01_l3_s_14$
Suppose

$$
\eta=g(\theta)
$$

is a one-to-one reparameterisation.

A scientific target should represent the same underlying property regardless of notation.

For example, an exponential model may use rate $\lambda$ or mean

$$
\mu=1/\lambda.
$$

Inference for one can be transformed into inference for the other, but numerical uncertainty is altered by the nonlinear transformation.

This foreshadows invariance and the delta method.
$stat102_m01_l3_s_14$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s15-nuisance',
  'theory',
  'Targets and nuisance structure',
  $stat102_m01_l3_s_15$
Suppose

$$
\theta=(\psi,\lambda),
$$

but the estimand is

$$
\tau(\theta)=\psi.
$$

The nuisance parameter $\lambda$ may still affect the distribution of estimators for $\psi$.

In the normal model, estimating $\mu$ when $\sigma^2$ is unknown requires accounting for uncertainty in $\sigma^2$.

The phrase “parameter of interest” therefore does not permit nuisance uncertainty to be ignored.
$stat102_m01_l3_s_15$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s16-design',
  'application',
  'Estimands depend on the inferential framework',
  $stat102_m01_l3_s_16$
The same dataset can support different estimands depending on the model and design.

A mean difference in a randomised experiment may target a treatment effect under design-based assumptions.

A regression coefficient in an observational model may target a conditional association.

A predictive risk may target a function of the joint distribution without causal interpretation.

The estimand must therefore be stated with enough mathematical and scientific detail to determine what is actually being learned.
$stat102_m01_l3_s_16$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s17-wrong-target',
  'worked_example',
  'Worked example: correct calculation, wrong estimand',
  $stat102_m01_l3_s_17$
Suppose a study asks for the difference in population means,

$$
\Delta=\mu_1-\mu_2.
$$

A learner instead reports

$$
\frac{\bar X_1}{\bar X_2}.
$$

The arithmetic may be flawless, but the estimator targets a ratio rather than a difference.

This is not a minor reporting issue: it is a mismatch between the statistical procedure and the defined estimand.
$stat102_m01_l3_s_17$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s18-uncertainty',
  'theory',
  'An estimate without sampling uncertainty is incomplete',
  $stat102_m01_l3_s_18$
A point estimate alone does not describe how strongly the data determine the target.

If

$$
\widehat\tau=T(X),
$$

its sampling distribution determines quantities such as

$$
E_\theta[\widehat\tau],
\qquad
\operatorname{Var}_\theta(\widehat\tau),
$$

and later confidence coverage.

Two estimators can produce similar numerical estimates in one dataset while having very different repeated-sampling properties.
$stat102_m01_l3_s_18$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s19-misconception',
  'misconception',
  'Estimand-estimator misconceptions',
  $stat102_m01_l3_s_19$
Common errors include:

- calling an observed numerical value a parameter;
- allowing an estimator formula to contain the unknown parameter;
- confusing an estimator with its expectation;
- failing to state the target functional;
- changing from a difference to a ratio without recognising a change of estimand;
- ignoring nuisance parameters because they are not the scientific target;
- assuming every meaningful target is identifiable.

Precise notation prevents many of these mistakes.
$stat102_m01_l3_s_19$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'stat-ug-102-l03-s20-mastery',
  'mastery_check',
  'Lesson 3 mastery synthesis',
  $stat102_m01_l3_s_20$
A learner has mastered this lesson when they can write

$$
\tau(\theta)
$$

for the target, construct a statistic

$$
\widehat\tau=T(X)
$$

as an estimator, distinguish it from the realised value $T(x)$, identify nuisance structure and verify that the target is identifiable under the model.

The essential question is:

> exactly what population quantity does this procedure estimate?
$stat102_m01_l3_s_20$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s01-orientation',
  'theory',
  'Why exact sampling theory matters',
  $stat102_m01_l4_s_1$
Exact inference begins with finite-sample probability results rather than large-sample approximation.

For normal samples and binomial counts, several important statistics have distributions known exactly for every admissible sample size.

These results generate the classical normal, chi-square and Student $t$ procedures.

The objective is not to memorise named distributions but to understand why they arise from transformations and decompositions of the sample.
$stat102_m01_l4_s_1$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s02-normal-sample',
  'theory',
  'The normal random-sample model',
  $stat102_m01_l4_s_2$
Assume

$$
X_1,\ldots,X_n
\overset{\mathrm{iid}}{\sim}
N(\mu,\sigma^2).
$$

The joint density is

$$
(2\pi\sigma^2)^{-n/2}
\exp\left\{
-\frac{1}{2\sigma^2}
\sum_{i=1}^n(X_i-\mu)^2
\right\}.
$$

This model has exceptional algebraic structure: linear combinations remain normal, quadratic forms produce chi-square variables, and mean and residual variation separate cleanly.
$stat102_m01_l4_s_2$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s03-sum-normal',
  'proof',
  'Linear combinations of independent normal variables',
  $stat102_m01_l4_s_3$
If

$$
X_i\sim N(\mu_i,\sigma_i^2)
$$

independently, then

$$
Y=\sum_{i=1}^na_iX_i
$$

is normal with

$$
E[Y]=\sum a_i\mu_i
$$

and

$$
\operatorname{Var}(Y)=\sum a_i^2\sigma_i^2.
$$

One proof multiplies moment-generating functions.

This closure property immediately yields the exact distribution of the sample mean.
$stat102_m01_l4_s_3$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s04-mean-normal',
  'derivation',
  'Exact sampling distribution of the normal sample mean',
  $stat102_m01_l4_s_4$
Taking $a_i=1/n$,

$$
\bar X
=
\frac1n\sum X_i.
$$

Therefore

$$
E[\bar X]=\mu,
$$

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n},
$$

and exactly,

$$
\bar X
\sim
N\left(
\mu,\frac{\sigma^2}{n}
\right).
$$

Hence

$$
Z=
\frac{\bar X-\mu}{\sigma/\sqrt n}
\sim N(0,1)
$$

when $\sigma$ is known.
$stat102_m01_l4_s_4$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s05-decomposition',
  'proof',
  'The fundamental sum-of-squares decomposition',
  $stat102_m01_l4_s_5$
For any observations,

$$
X_i-\mu
=
(X_i-\bar X)+(\bar X-\mu).
$$

Squaring and summing gives

$$
\sum_{i=1}^n(X_i-\mu)^2
=
\sum_{i=1}^n(X_i-\bar X)^2
+
n(\bar X-\mu)^2,
$$

because

$$
\sum_{i=1}^n(X_i-\bar X)=0.
$$

This orthogonal decomposition separates total variation around $\mu$ into residual variation and variation of the sample mean.
$stat102_m01_l4_s_5$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s06-chi-total',
  'derivation',
  'Standardised total sum of squares',
  $stat102_m01_l4_s_6$
Under normal sampling,

$$
Z_i=\frac{X_i-\mu}{\sigma}
\sim N(0,1)
$$

independently.

Therefore

$$
\sum_{i=1}^n
\frac{(X_i-\mu)^2}{\sigma^2}
=
\sum_{i=1}^nZ_i^2
\sim
\chi_n^2.
$$

The chi-square distribution is therefore a distribution of squared Gaussian length.
$stat102_m01_l4_s_6$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s07-sample-var',
  'theory',
  'Sample variance',
  $stat102_m01_l4_s_7$
Define

$$
S^2
=
\frac1{n-1}
\sum_{i=1}^n
(X_i-\bar X)^2.
$$

Then

$$
(n-1)S^2
=
\sum_{i=1}^n(X_i-\bar X)^2.
$$

The divisor $n-1$ reflects the fact that residuals satisfy one linear constraint,

$$
\sum_{i=1}^n(X_i-\bar X)=0,
$$

leaving $n-1$ independent residual directions.
$stat102_m01_l4_s_7$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s08-chi-var',
  'proof',
  'Exact chi-square law for the sample variance',
  $stat102_m01_l4_s_8$
For a normal sample,

$$
\frac{(n-1)S^2}{\sigma^2}
\sim
\chi^2_{n-1}.
$$

Geometrically, after removing the one-dimensional direction corresponding to the sample mean, the residual vector lies in an $(n-1)$-dimensional subspace.

Its squared standardised Euclidean length is chi-square with $n-1$ degrees of freedom.

This result depends strongly on normality.
$stat102_m01_l4_s_8$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s09-mean-var-ind',
  'proof',
  'Independence of sample mean and sample variance',
  $stat102_m01_l4_s_9$
For iid normal data,

$$
\bar X
\perp S^2.
$$

One geometric argument decomposes the Gaussian sample vector into orthogonal projections:

- one projection onto the span of $(1,\ldots,1)$;
- one projection onto its orthogonal complement.

For a multivariate normal vector, uncorrelated orthogonal projections are independent.

The first determines $\bar X$; the second determines $S^2$.
$stat102_m01_l4_s_9$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s10-t-derive',
  'derivation',
  'Derivation of Student''s t statistic',
  $stat102_m01_l4_s_10$
Under normal sampling,

$$
Z
=
\frac{\bar X-\mu}{\sigma/\sqrt n}
\sim N(0,1),
$$

and independently,

$$
V
=
\frac{(n-1)S^2}{\sigma^2}
\sim\chi^2_{n-1}.
$$

Therefore

$$
T
=
\frac{Z}{\sqrt{V/(n-1)}}
=
\frac{\bar X-\mu}{S/\sqrt n}
\sim
t_{n-1}.
$$

The $t$ distribution arises because the unknown $\sigma$ is replaced by an independent random estimate.
$stat102_m01_l4_s_10$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s11-t-tail',
  'theory',
  'Why Student t has heavier tails',
  $stat102_m01_l4_s_11$
The denominator of

$$
T=\frac{Z}{\sqrt{V/\nu}}
$$

is random.

Occasionally $V/\nu$ is smaller than one, magnifying the standard normal numerator.

This produces more probability in the tails than a standard normal distribution.

As

$$
\nu\to\infty,
$$

the law of large numbers gives

$$
V/\nu\to1,
$$

so

$$
t_\nu
$$

approaches $N(0,1)$.
$stat102_m01_l4_s_11$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s12-bernoulli',
  'theory',
  'Exact Bernoulli sampling theory',
  $stat102_m01_l4_s_12$
Let

$$
X_i\overset{\mathrm{iid}}{\sim}\operatorname{Bernoulli}(p).
$$

Then

$$
Y=\sum_{i=1}^nX_i
\sim
\operatorname{Binomial}(n,p).
$$

The sample proportion is

$$
\widehat p=\bar X=\frac Yn.
$$

Hence its exact distribution is discrete:

$$
P\left(
\widehat p=\frac kn
\right)
=
{n\choose k}
p^k(1-p)^{n-k}.
$$
$stat102_m01_l4_s_12$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s13-prop-moments',
  'derivation',
  'Mean and variance of the sample proportion',
  $stat102_m01_l4_s_13$
Because

$$
\widehat p=\bar X,
$$

we obtain

$$
E[\widehat p]=p
$$

and

$$
\operatorname{Var}(\widehat p)
=
\frac{p(1-p)}{n}.
$$

Thus

$$
\operatorname{SE}(\widehat p)
=
\sqrt{
\frac{p(1-p)}n
}.
$$

The exact distribution remains binomially induced even though later large-sample methods approximate it by a normal distribution.
$stat102_m01_l4_s_13$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s14-poisson',
  'derivation',
  'Exact sampling theory for Poisson rates',
  $stat102_m01_l4_s_14$
If

$$
X_i\overset{\mathrm{iid}}{\sim}
\operatorname{Poisson}(\lambda),
$$

then

$$
Y=\sum_{i=1}^nX_i
\sim
\operatorname{Poisson}(n\lambda).
$$

Therefore

$$
\bar X=\frac Yn
$$

satisfies

$$
E[\bar X]=\lambda,
\qquad
\operatorname{Var}(\bar X)=\frac{\lambda}{n}.
$$

The sufficient count $Y$ will later reappear in likelihood and exponential-family theory.
$stat102_m01_l4_s_14$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s15-two-normal',
  'theory',
  'Difference between two independent normal means',
  $stat102_m01_l4_s_15$
Suppose independently,

$$
\bar X_1
\sim
N\left(\mu_1,\frac{\sigma_1^2}{n_1}\right)
$$

and

$$
\bar X_2
\sim
N\left(\mu_2,\frac{\sigma_2^2}{n_2}\right).
$$

Then

$$
\bar X_1-\bar X_2
\sim
N\left(
\mu_1-\mu_2,
\frac{\sigma_1^2}{n_1}
+
\frac{\sigma_2^2}{n_2}
\right).
$$

This follows directly from independence and normal closure.
$stat102_m01_l4_s_15$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s16-paired',
  'application',
  'Paired data as one-sample inference on differences',
  $stat102_m01_l4_s_16$
For paired observations $(X_i,Y_i)$ define

$$
D_i=X_i-Y_i.
$$

Inference about a paired mean difference is then based on

$$
\bar D.
$$

The relevant independence assumption concerns the pairs $D_1,\ldots,D_n$, not the two measurements within a pair.

Treating paired measurements as independent discards the covariance structure that motivated pairing.
$stat102_m01_l4_s_16$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s17-cochran',
  'theory',
  'Cochran''s theorem perspective',
  $stat102_m01_l4_s_17$
Cochran's theorem formalises the decomposition of independent Gaussian quadratic forms.

In the normal sample,

$$
\frac1{\sigma^2}
\sum(X_i-\mu)^2
$$

decomposes into independent quadratic forms associated with

$$
\frac{n(\bar X-\mu)^2}{\sigma^2}
$$

and

$$
\frac{(n-1)S^2}{\sigma^2}.
$$

Their degrees of freedom add:

$$
1+(n-1)=n.
$$

This gives a deeper structural explanation of the normal, chi-square and $t$ results.
$stat102_m01_l4_s_17$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s18-exact-v-approx',
  'theory',
  'Exact results versus normal approximations',
  $stat102_m01_l4_s_18$
For Bernoulli data,

$$
n\widehat p
$$

has an exact binomial distribution.

For large $n$, one often uses

$$
\frac{\widehat p-p}
{\sqrt{p(1-p)/n}}
\approx N(0,1).
$$

The first statement is finite-sample exact; the second is asymptotic.

Approximation quality depends on the parameter and sample size, particularly when $p$ is near $0$ or $1$.
$stat102_m01_l4_s_18$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s19-misconception',
  'misconception',
  'Exact-sampling misconceptions',
  $stat102_m01_l4_s_19$
Common errors include:

- using $N(0,1)$ instead of $t_{n-1}$ when $\sigma$ is estimated under the normal model;
- forgetting the independence requirement in the $t$ derivation;
- assuming the chi-square law for $S^2$ without normality;
- treating the sample proportion as continuously normal in small samples;
- confusing paired and independent samples;
- quoting $n-1$ degrees of freedom without understanding the lost mean direction.

Exact theory is assumption-sensitive.
$stat102_m01_l4_s_19$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'stat-ug-102-l04-s20-mastery',
  'mastery_check',
  'Lesson 4 mastery synthesis',
  $stat102_m01_l4_s_20$
A learner has mastered this lesson when they can derive and connect

$$
\bar X\sim N\left(\mu,\frac{\sigma^2}{n}\right),
$$

$$
\frac{(n-1)S^2}{\sigma^2}
\sim\chi^2_{n-1},
$$

$$
\frac{\bar X-\mu}{S/\sqrt n}
\sim t_{n-1},
$$

and

$$
n\widehat p\sim\operatorname{Binomial}(n,p),
$$

while stating exactly which assumptions make each result valid.
$stat102_m01_l4_s_20$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s01-orientation',
  'theory',
  'From estimators to statistical procedures',
  $stat102_m01_l5_s_1$
A statistical procedure is a rule that maps data to an action.

Write

$$
\delta:\mathcal X\to\mathcal A,
$$

where $\mathcal A$ is an action space.

For point estimation, an action may be a numerical estimate.

For hypothesis testing, an action may be “reject” or “do not reject”.

This language creates a common mathematical framework for comparing apparently different inferential tasks.
$stat102_m01_l5_s_1$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s02-action',
  'theory',
  'Action spaces',
  $stat102_m01_l5_s_2$
The action space $\mathcal A$ depends on the statistical problem.

For estimating a real-valued parameter,

$$
\mathcal A=\mathbb R.
$$

For estimating a probability,

$$
\mathcal A=[0,1].
$$

For a binary test,

$$
\mathcal A=\{0,1\}.
$$

Specifying $\mathcal A$ is part of defining the decision problem. A procedure cannot be judged without knowing what actions are admissible.
$stat102_m01_l5_s_2$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s03-loss',
  'theory',
  'Loss functions',
  $stat102_m01_l5_s_3$
A loss function

$$
L:\Theta\times\mathcal A\to[0,\infty)
$$

quantifies the cost of taking action $a$ when the true parameter is $\theta$.

Loss is not itself a probability.

It encodes how severely different inferential errors are penalised.

Two procedures can therefore be ranked differently under different loss functions even when based on the same data.
$stat102_m01_l5_s_3$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s04-squared',
  'theory',
  'Squared-error loss',
  $stat102_m01_l5_s_4$
For point estimation, the most common loss is

$$
L(\theta,a)
=
(a-\theta)^2.
$$

Large estimation errors are penalised quadratically.

If the procedure is an estimator $\delta(X)=\widehat\theta$, then the expected squared loss is

$$
E_\theta[
(\widehat\theta-\theta)^2
].
$$

This is exactly the mean squared error of the estimator.
$stat102_m01_l5_s_4$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s05-risk',
  'theory',
  'The risk function',
  $stat102_m01_l5_s_5$
The risk of a procedure $\delta$ is

$$
R(\theta,\delta)
=
E_\theta[
L(\theta,\delta(X))
].
$$

Risk is a function of the unknown true parameter.

A single numerical value of risk at one $\theta$ is therefore usually insufficient to describe procedure quality over the whole parameter space.

Comparing procedures often means comparing entire risk curves.
$stat102_m01_l5_s_5$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s06-mse',
  'derivation',
  'Squared-error risk and MSE',
  $stat102_m01_l5_s_6$
Under squared-error loss,

$$
R(\theta,\widehat\theta)
=
E_\theta[
(\widehat\theta-\theta)^2
]
=
\operatorname{MSE}_\theta(\widehat\theta).
$$

Write

$$
\widehat\theta-\theta
=
(\widehat\theta-E\widehat\theta)
+
(E\widehat\theta-\theta).
$$

Squaring and taking expectations gives

$$
\operatorname{MSE}
=
\operatorname{Var}(\widehat\theta)
+
\operatorname{Bias}(\widehat\theta)^2.
$$

M02 will analyse this decomposition in detail.
$stat102_m01_l5_s_6$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s07-absolute',
  'theory',
  'Absolute-error loss',
  $stat102_m01_l5_s_7$
Another loss is

$$
L(\theta,a)=|a-\theta|.
$$

Absolute loss penalises large errors less aggressively than squared loss.

The optimal action under an expected absolute-loss criterion is associated with a median rather than a mean.

This illustrates a general principle: the mathematically preferred estimator depends partly on how inferential error is valued.
$stat102_m01_l5_s_7$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s08-zero-one',
  'theory',
  'Zero-one loss and testing',
  $stat102_m01_l5_s_8$
For a simple decision between two states, zero-one loss may be written

$$
L(\theta,a)
=
\mathbf 1(a\ne \theta).
$$

The risk is then a probability of an incorrect decision.

Classical hypothesis testing refines this idea by distinguishing Type I and Type II errors rather than assigning them necessarily equal cost.

Thus estimation and testing can both be viewed as decision problems.
$stat102_m01_l5_s_8$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s09-dominance',
  'theory',
  'Dominance',
  $stat102_m01_l5_s_9$
Procedure $\delta_1$ dominates $\delta_2$ if

$$
R(\theta,\delta_1)
\le
R(\theta,\delta_2)
$$

for every $\theta\in\Theta$, with strict inequality for at least one parameter value.

A dominated procedure is difficult to justify under the specified loss because another procedure performs at least as well everywhere and better somewhere.

Dominance is a **uniform** comparison across the parameter space.
$stat102_m01_l5_s_9$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s10-admissible',
  'theory',
  'Admissibility',
  $stat102_m01_l5_s_10$
A procedure is admissible if no other procedure dominates it.

Admissibility is a relatively weak optimality concept.

It does not mean that the procedure has minimum risk at every parameter value.

Instead, it means that there is no uniformly superior alternative under the chosen loss.

Many advanced decision-theoretic results revolve around identifying admissible classes of procedures.
$stat102_m01_l5_s_10$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s11-pointwise',
  'theory',
  'Pointwise versus uniform optimality',
  $stat102_m01_l5_s_11$
Suppose $\delta_1$ has lower risk than $\delta_2$ at one parameter value but higher risk elsewhere.

Neither procedure uniformly dominates the other.

This is common in statistical inference.

A procedure that is excellent near one region of $\Theta$ may perform poorly elsewhere.

Any claim of “best estimator” must therefore specify the criterion and the range of parameter values over which the comparison is being made.
$stat102_m01_l5_s_11$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s12-minimax',
  'theory',
  'Minimax reasoning',
  $stat102_m01_l5_s_12$
A minimax procedure seeks to control worst-case risk:

$$
\delta^*
\in
\arg\min_\delta
\sup_{\theta\in\Theta}
R(\theta,\delta).
$$

This criterion protects against the parameter value at which a procedure performs worst.

Minimax reasoning is useful when no probability distribution over $\theta$ is introduced and robust worst-case performance is desired.

A fuller treatment appears later in the course.
$stat102_m01_l5_s_12$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s13-bayes-risk',
  'theory',
  'Bayes risk as an integrated criterion',
  $stat102_m01_l5_s_13$
If a probability distribution $\pi$ is placed on the parameter space, the integrated risk is

$$
r(\pi,\delta)
=
\int_\Theta
R(\theta,\delta)\,
\pi(d\theta).
$$

A Bayes rule minimises this quantity.

The present course introduces this as a decision-theoretic concept rather than developing full Bayesian inference.

The contrast with minimax reasoning illustrates two different methods of converting a risk function into a scalar optimisation criterion.
$stat102_m01_l5_s_13$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s14-equivariance',
  'theory',
  'Equivariance as a structural criterion',
  $stat102_m01_l5_s_14$
Suppose the statistical problem is unchanged under a transformation group.

A procedure is equivariant if transforming the data causes the action to transform consistently.

For a location model, a location-equivariant estimator satisfies

$$
T(x_1+c,\ldots,x_n+c)
=
T(x_1,\ldots,x_n)+c.
$$

Structural criteria such as equivariance can restrict attention to procedures that respect symmetries of the model.
$stat102_m01_l5_s_14$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s15-randomised',
  'theory',
  'Randomised procedures',
  $stat102_m01_l5_s_15$
A decision rule need not always map data deterministically to one action.

A randomised procedure can assign probabilities to possible actions conditional on the observed sample.

Randomisation is particularly useful in discrete hypothesis testing, where a non-randomised rejection region may be unable to achieve an exact significance level.

Although uncommon in routine applications, randomisation clarifies the mathematical structure of optimal testing theory.
$stat102_m01_l5_s_15$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s16-estimator-example',
  'worked_example',
  'Worked comparison under squared-error loss',
  $stat102_m01_l5_s_16$
Suppose

$$
\widehat\theta_1
$$

is unbiased with variance $4$, while

$$
\widehat\theta_2
$$

has bias $1$ and variance $1$.

Then

$$
\operatorname{MSE}(\widehat\theta_1)=4,
$$

whereas

$$
\operatorname{MSE}(\widehat\theta_2)
=
1+1^2
=
2.
$$

Under squared-error loss, the biased estimator has smaller risk.

Unbiasedness alone therefore does not determine optimality.
$stat102_m01_l5_s_16$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s17-risk-curves',
  'application',
  'Risk curves',
  $stat102_m01_l5_s_17$
For each candidate procedure, plot

$$
\theta\mapsto R(\theta,\delta).
$$

Risk curves reveal whether superiority is local or uniform.

Two curves may cross, showing a trade-off:

- one procedure performs better for small $\theta$;
- another performs better for large $\theta$.

Graphical inspection does not replace proof of dominance, but it is an effective diagnostic for understanding the shape of a decision problem.
$stat102_m01_l5_s_17$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s18-criteria',
  'theory',
  'Multiple criteria can conflict',
  $stat102_m01_l5_s_18$
Statistical procedures may be judged by:

- bias;
- variance;
- MSE;
- consistency;
- efficiency;
- confidence coverage;
- interval length;
- Type I error;
- power;
- robustness;
- computational stability;
- interpretability.

No single procedure automatically optimises all criteria simultaneously.

Statistical methodology is therefore largely the study of structured trade-offs under explicit assumptions and objectives.
$stat102_m01_l5_s_18$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s19-misconception',
  'misconception',
  'Procedure-comparison misconceptions',
  $stat102_m01_l5_s_19$
Common errors include:

- declaring an unbiased estimator automatically best;
- comparing variances when estimators have different biases;
- evaluating risk at only one convenient parameter value;
- treating the loss function as if it were uniquely determined by probability theory;
- confusing admissibility with universal optimality;
- assuming asymptotic efficiency guarantees excellent small-sample performance;
- forgetting that changing the loss changes the decision problem.

Every optimality statement must include its criterion.
$stat102_m01_l5_s_19$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'stat-ug-102-l05-s20-mastery',
  'mastery_check',
  'Lesson 5 mastery synthesis',
  $stat102_m01_l5_s_20$
A learner has mastered this lesson when they can define

$$
\delta:\mathcal X\to\mathcal A,
$$

specify a loss

$$
L(\theta,a),
$$

derive the risk

$$
R(\theta,\delta)
=
E_\theta[L(\theta,\delta(X))],
$$

connect squared-error risk to MSE, distinguish dominance from admissibility and explain why statistical procedures cannot be labelled “best” without a stated comparison criterion.
$stat102_m01_l5_s_20$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'teaching_strategy',
  'M01 · L1 · Teaching progression',
  $stat102_m01_l1_ti_1$
Begin with sample space versus parameter space, then probability families, identifiability, nuisance parameters and non-regular support.
$stat102_m01_l1_ti_1$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'explanation_variant',
  'M01 · L1 · Alternative explanation',
  $stat102_m01_l1_ti_2$
Use the analogy of a catalogue of possible probability worlds indexed by theta, while keeping the formal measure-theoretic notation visible.
$stat102_m01_l1_ti_2$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'misconception',
  'M01 · L1 · Misconception diagnostic',
  $stat102_m01_l1_ti_3$
Ask whether theta belongs to the sample space and whether two different theta values can ever generate the same distribution.
$stat102_m01_l1_ti_3$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'diagnostic_question',
  'M01 · L1 · Mathematical diagnostic',
  $stat102_m01_l1_ti_4$
Given X ~ N(theta^2,1), test identifiability and propose an identifiable reparameterisation.
$stat102_m01_l1_ti_4$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'intervention_strategy',
  'M01 · L1 · Intervention strategy',
  $stat102_m01_l1_ti_5$
When students confuse data and parameters, force every symbol into either X-space or Theta-space before continuing.
$stat102_m01_l1_ti_5$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'socratic_sequence',
  'M01 · L1 · Socratic sequence',
  $stat102_m01_l1_ti_6$
What is observed? What is unknown? Which probability law corresponds to each candidate parameter value?
$stat102_m01_l1_ti_6$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'diagnostic_question',
  'M01 · L1 · Model-construction diagnostic',
  $stat102_m01_l1_ti_7$
Construct sample space, parameter space and density for Bernoulli, Poisson, normal and Uniform(0,theta) models.
$stat102_m01_l1_ti_7$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'explanation_variant',
  'M01 · L1 · Visual protocol',
  $stat102_m01_l1_ti_8$
Use a parameter-to-distribution map to show one theta selecting one probability law from a model family.
$stat102_m01_l1_ti_8$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'teaching_strategy',
  'M01 · L1 · Proof emphasis',
  $stat102_m01_l1_ti_9$
Require explicit counterexamples for non-identifiability and parameter-dependent support.
$stat102_m01_l1_ti_9$,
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
  'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
  'mastery_criterion',
  'M01 · L1 · Mastery criterion',
  $stat102_m01_l1_ti_10$
Learner independently specifies a model, checks identifiability and distinguishes target from nuisance parameters.
$stat102_m01_l1_ti_10$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'teaching_strategy',
  'M01 · L2 · Teaching progression',
  $stat102_m01_l2_ti_1$
Move from iid samples to joint densities, statistics, induced distributions, sums, means and order statistics.
$stat102_m01_l2_ti_1$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'explanation_variant',
  'M01 · L2 · Alternative explanation',
  $stat102_m01_l2_ti_2$
Treat a statistic as a compression map from the full data vector into a lower-dimensional random quantity.
$stat102_m01_l2_ti_2$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'misconception',
  'M01 · L2 · Misconception diagnostic',
  $stat102_m01_l2_ti_3$
Ask whether the sample mean and an individual observation have the same distribution.
$stat102_m01_l2_ti_3$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'diagnostic_question',
  'M01 · L2 · Mathematical diagnostic',
  $stat102_m01_l2_ti_4$
Derive the exact distribution of a Bernoulli sample sum and the CDF of a sample maximum.
$stat102_m01_l2_ti_4$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'intervention_strategy',
  'M01 · L2 · Intervention strategy',
  $stat102_m01_l2_ti_5$
Whenever a variance derivation fails, write every covariance term before invoking independence.
$stat102_m01_l2_ti_5$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'socratic_sequence',
  'M01 · L2 · Socratic sequence',
  $stat102_m01_l2_ti_6$
What random object is transformed? What is the preimage event defining the statistic's CDF?
$stat102_m01_l2_ti_6$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'diagnostic_question',
  'M01 · L2 · Order-statistic diagnostic',
  $stat102_m01_l2_ti_7$
Derive F_max(x)=F(x)^n and differentiate to obtain its density.
$stat102_m01_l2_ti_7$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'explanation_variant',
  'M01 · L2 · Computation protocol',
  $stat102_m01_l2_ti_8$
Use Monte Carlo only after stating the exact theoretical target to be checked.
$stat102_m01_l2_ti_8$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'teaching_strategy',
  'M01 · L2 · Exact-versus-asymptotic emphasis',
  $stat102_m01_l2_ti_9$
Label every distributional statement explicitly as exact or approximate.
$stat102_m01_l2_ti_9$,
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
  '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
  'mastery_criterion',
  'M01 · L2 · Mastery criterion',
  $stat102_m01_l2_ti_10$
Learner derives elementary sampling distributions without treating them as memorised formulas.
$stat102_m01_l2_ti_10$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'teaching_strategy',
  'M01 · L3 · Teaching progression',
  $stat102_m01_l3_ti_1$
Move from scientific question to estimand, estimator and realised estimate before introducing estimator quality.
$stat102_m01_l3_ti_1$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'explanation_variant',
  'M01 · L3 · Alternative explanation',
  $stat102_m01_l3_ti_2$
Use tau(theta), T(X) and T(x) side by side throughout the lesson.
$stat102_m01_l3_ti_2$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'misconception',
  'M01 · L3 · Misconception diagnostic',
  $stat102_m01_l3_ti_3$
Ask whether an estimator formula is allowed to contain the unknown parameter.
$stat102_m01_l3_ti_3$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'diagnostic_question',
  'M01 · L3 · Mathematical diagnostic',
  $stat102_m01_l3_ti_4$
For a two-group problem, identify estimands for a difference, ratio and log-ratio and propose corresponding estimators.
$stat102_m01_l3_ti_4$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'intervention_strategy',
  'M01 · L3 · Intervention strategy',
  $stat102_m01_l3_ti_5$
When notation becomes ambiguous, force uppercase random data and lowercase observed data.
$stat102_m01_l3_ti_5$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'socratic_sequence',
  'M01 · L3 · Socratic sequence',
  $stat102_m01_l3_ti_6$
What population quantity is the scientific question asking for? Which statistic targets exactly that quantity?
$stat102_m01_l3_ti_6$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'diagnostic_question',
  'M01 · L3 · Identifiability diagnostic',
  $stat102_m01_l3_ti_7$
Construct an example where theta is not identifiable but a functional tau(theta) is identifiable.
$stat102_m01_l3_ti_7$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'explanation_variant',
  'M01 · L3 · Functional viewpoint',
  $stat102_m01_l3_ti_8$
Use the empirical CDF to show that an estimand can be a function of an entire distribution, not only a scalar parameter.
$stat102_m01_l3_ti_8$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'teaching_strategy',
  'M01 · L3 · Interpretation emphasis',
  $stat102_m01_l3_ti_9$
Require every numerical estimate to be accompanied by a sentence naming its estimand.
$stat102_m01_l3_ti_9$,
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
  'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
  'mastery_criterion',
  'M01 · L3 · Mastery criterion',
  $stat102_m01_l3_ti_10$
Learner distinguishes parameter, estimand, estimator and estimate without notation errors.
$stat102_m01_l3_ti_10$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'teaching_strategy',
  'M01 · L4 · Teaching progression',
  $stat102_m01_l4_ti_1$
Derive normal mean theory first, then residual decomposition, chi-square, independence and Student t.
$stat102_m01_l4_ti_1$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'explanation_variant',
  'M01 · L4 · Geometric explanation',
  $stat102_m01_l4_ti_2$
Interpret mean and residual components as orthogonal projections of a Gaussian vector.
$stat102_m01_l4_ti_2$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'misconception',
  'M01 · L4 · Misconception diagnostic',
  $stat102_m01_l4_ti_3$
Ask why replacing sigma by S changes a normal pivot into a t pivot.
$stat102_m01_l4_ti_3$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'diagnostic_question',
  'M01 · L4 · Mathematical diagnostic',
  $stat102_m01_l4_ti_4$
Derive the sum-of-squares decomposition and identify the degrees of freedom of each component.
$stat102_m01_l4_ti_4$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'intervention_strategy',
  'M01 · L4 · Intervention strategy',
  $stat102_m01_l4_ti_5$
When students quote n-1 mechanically, return to the residual constraint sum(X_i-Xbar)=0.
$stat102_m01_l4_ti_5$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'socratic_sequence',
  'M01 · L4 · Socratic sequence',
  $stat102_m01_l4_ti_6$
Which part of the Gaussian sample controls the mean direction and which part controls residual length?
$stat102_m01_l4_ti_6$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'diagnostic_question',
  'M01 · L4 · Proportion diagnostic',
  $stat102_m01_l4_ti_7$
Derive the exact mean and variance of p-hat from the binomial representation.
$stat102_m01_l4_ti_7$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'explanation_variant',
  'M01 · L4 · Exact-versus-approximation protocol',
  $stat102_m01_l4_ti_8$
Place the exact binomial law and asymptotic normal approximation next to each other.
$stat102_m01_l4_ti_8$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'teaching_strategy',
  'M01 · L4 · Assumption discipline',
  $stat102_m01_l4_ti_9$
Require normality, independence and finite-sample versus asymptotic labels on every theorem.
$stat102_m01_l4_ti_9$,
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
  '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
  'mastery_criterion',
  'M01 · L4 · Mastery criterion',
  $stat102_m01_l4_ti_10$
Learner reconstructs normal, chi-square, t and binomial sampling results from probability principles.
$stat102_m01_l4_ti_10$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'teaching_strategy',
  'M01 · L5 · Teaching progression',
  $stat102_m01_l5_ti_1$
Move from action spaces to loss, risk, squared-error risk, dominance, admissibility and minimax ideas.
$stat102_m01_l5_ti_1$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'explanation_variant',
  'M01 · L5 · Alternative explanation',
  $stat102_m01_l5_ti_2$
Treat statistical procedures as competing algorithms whose performance varies across the unknown parameter space.
$stat102_m01_l5_ti_2$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'misconception',
  'M01 · L5 · Misconception diagnostic',
  $stat102_m01_l5_ti_3$
Present a biased low-MSE estimator and ask whether unbiasedness alone makes its competitor preferable.
$stat102_m01_l5_ti_3$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'diagnostic_question',
  'M01 · L5 · Mathematical diagnostic',
  $stat102_m01_l5_ti_4$
Calculate and compare two MSE risk functions and determine whether either procedure dominates.
$stat102_m01_l5_ti_4$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'intervention_strategy',
  'M01 · L5 · Intervention strategy',
  $stat102_m01_l5_ti_5$
Whenever someone says 'best', require the loss function and optimisation criterion to be stated.
$stat102_m01_l5_ti_5$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'socratic_sequence',
  'M01 · L5 · Socratic sequence',
  $stat102_m01_l5_ti_6$
What is the action? What counts as error? How is that error converted to expected loss?
$stat102_m01_l5_ti_6$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'diagnostic_question',
  'M01 · L5 · Decision-theory diagnostic',
  $stat102_m01_l5_ti_7$
Distinguish pointwise superiority, uniform dominance, admissibility and minimaxity.
$stat102_m01_l5_ti_7$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'explanation_variant',
  'M01 · L5 · Risk-curve protocol',
  $stat102_m01_l5_ti_8$
Plot risk as a function of theta and inspect crossings before making any optimality claim.
$stat102_m01_l5_ti_8$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'teaching_strategy',
  'M01 · L5 · Connection protocol',
  $stat102_m01_l5_ti_9$
Connect MSE estimation, testing error probabilities and later Bayes/minimax theory through the common risk framework.
$stat102_m01_l5_ti_9$,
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
  'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid,
  'mastery_criterion',
  'M01 · L5 · Mastery criterion',
  $stat102_m01_l5_ti_10$
Learner can define a decision problem and compare procedures only after specifying action, loss and risk.
$stat102_m01_l5_ti_10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

do $verify$
declare
  v_lessons integer;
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
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M01';

  select
    count(*),
    count(*) filter(where lifecycle_status<>'draft')
  into
    v_sections,
    v_non_draft_sections
  from public.academic_lesson_sections
  where lesson_id in (
    'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
    '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
    'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
    '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
    'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid
  );

  select
    min(section_count),
    max(section_count)
  into
    v_min_sections,
    v_max_sections
  from (
    select
      l.id,
      count(s.id) section_count
    from public.academic_lessons l
    left join public.academic_lesson_sections s
      on s.lesson_id=l.id
    join public.academic_course_modules m
      on m.id=l.module_id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M01'
    group by l.id
  ) q;

  select
    count(*),
    count(*) filter(where lifecycle_status<>'draft')
  into
    v_ti,
    v_non_draft_ti
  from public.academic_teaching_intelligence
  where lesson_id in (
    'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
    '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
    'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
    '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
    'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid
  );

  select
    min(ti_count),
    max(ti_count)
  into
    v_min_ti,
    v_max_ti
  from (
    select
      l.id,
      count(ti.id) ti_count
    from public.academic_lessons l
    left join public.academic_teaching_intelligence ti
      on ti.lesson_id=l.id
    join public.academic_course_modules m
      on m.id=l.module_id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M01'
    group by l.id
  ) q;

  if v_lessons<>5
     or v_sections<>100
     or v_ti<>50
     or v_min_sections<>20
     or v_max_sections<>20
     or v_min_ti<>10
     or v_max_ti<>10
     or v_non_draft_sections<>0
     or v_non_draft_ti<>0
  then
    raise exception
      'STAT-UG-102 M01 verification failed. lessons=%, sections=%, min_sections=%, max_sections=%, TI=%, min_TI=%, max_TI=%, non_draft_sections=%, non_draft_TI=%',
      v_lessons,
      v_sections,
      v_min_sections,
      v_max_sections,
      v_ti,
      v_min_ti,
      v_max_ti,
      v_non_draft_sections,
      v_non_draft_ti;
  end if;

end;
$verify$;

commit;
