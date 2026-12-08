-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M09 · Decision Theory, Multiplicity & Inferential Synthesis
-- Scholarly Teaching Pack v1
--
-- L46-L48
-- Target: 60 scholarly sections
-- Target: 30 teaching-intelligence records
-- Rigor level: 5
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
    and m.module_key='M09'
    and l.lesson_number between 46 and 48
    and l.lifecycle_status='draft';

  if v_lessons <> 3 then
    raise exception
      'STAT-UG-102 M09 expected 3 draft lessons, found %',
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
    and m.module_key='M09';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'STAT-UG-102 M09 requires empty shells. sections=%, TI=%',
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s01-orientation',
  'orientation',
  'From statistical inference to statistical action',
  $stat102_m09_l46_s1$
Statistical inference describes uncertainty about an unknown state of nature.

Decision theory goes one step further: it asks what action should be taken when consequences differ across possible states.

A statistical decision problem consists of:

- a parameter space $\Theta$;
- an observation $X$ generated according to $P_\theta$;
- an action space $\mathcal A$;
- a decision rule $\delta$;
- a loss function $L(\theta,a)$.

The purpose is not merely to estimate $\theta$, but to choose an action whose consequences are defensible under uncertainty.
$stat102_m09_l46_s1$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s02-decision-rule',
  'theory',
  'Decision rules as functions of the data',
  $stat102_m09_l46_s2$
A non-randomised decision rule is a measurable mapping

$$
\delta:\mathcal X\to\mathcal A.
$$

After observing data $X=x$, the selected action is

$$
a=\delta(x).
$$

Examples include:

- reporting an estimator;
- accepting or rejecting a hypothesis;
- selecting a treatment;
- choosing a classification label;
- deciding whether to collect more data.

The rule is evaluated before observing the realised dataset by considering its behaviour under every possible parameter value.
$stat102_m09_l46_s2$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s03-loss',
  'theory',
  'Loss functions encode consequences',
  $stat102_m09_l46_s3$
A loss function

$$
L:\Theta\times\mathcal A\to[0,\infty)
$$

quantifies the consequence of taking action $a$ when the true parameter is $\theta$.

For estimation, common losses include squared error,

$$
L(\theta,a)=(a-\theta)^2,
$$

absolute error,

$$
L(\theta,a)=|a-\theta|,
$$

and asymmetric losses that penalise overestimation and underestimation differently.

Loss is therefore part of the inferential specification rather than an afterthought.
$stat102_m09_l46_s3$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s04-risk',
  'theory',
  'Frequentist risk function',
  $stat102_m09_l46_s4$
The risk of a decision rule $\delta$ at parameter value $\theta$ is

$$
R(\theta,\delta)
=
E_\theta[
L\{\theta,\delta(X)\}
].
$$

Risk averages the loss over repeated samples generated under $\theta$.

It is therefore a function of the unknown parameter.

Two rules may cross:

$$
R(\theta,\delta_1)
<
R(\theta,\delta_2)
$$

for some values of $\theta$, while the reverse holds elsewhere.

This is why decision theory requires explicit comparison criteria.
$stat102_m09_l46_s4$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s05-risk-estimation',
  'derivation',
  'Squared-error risk and the bias-variance decomposition',
  $stat102_m09_l46_s5$
For an estimator $\delta(X)=\widehat\theta$ under squared-error loss,

$$
R(\theta,\widehat\theta)
=
E_\theta[
(\widehat\theta-\theta)^2
].
$$

Writing

$$
\widehat\theta-\theta
=
(\widehat\theta-E_\theta\widehat\theta)
+
(E_\theta\widehat\theta-\theta),
$$

gives

$$
R(\theta,\widehat\theta)
=
\operatorname{Var}_\theta(\widehat\theta)
+
\operatorname{Bias}_\theta(\widehat\theta)^2.
$$

Thus mean-squared error is precisely a decision-theoretic risk under squared-error loss.
$stat102_m09_l46_s5$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s06-dominance',
  'theory',
  'Dominance and comparison of procedures',
  $stat102_m09_l46_s6$
A rule $\delta_1$ dominates $\delta_2$ if

$$
R(\theta,\delta_1)
\le
R(\theta,\delta_2)
$$

for every $\theta$, with strict inequality for at least one parameter value.

A dominated procedure is unattractive because another available rule performs no worse everywhere and better somewhere.

This criterion is stronger than comparing risk at one chosen parameter value.

Decision theory therefore encourages global comparison across the parameter space.
$stat102_m09_l46_s6$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s07-bayes-risk',
  'theory',
  'Bayes risk',
  $stat102_m09_l46_s7$
Suppose uncertainty about $\theta$ is represented by a prior distribution $\pi$.

The Bayes risk of a rule $\delta$ is

$$
r(\pi,\delta)
=
\int_\Theta
R(\theta,\delta)
\pi(\theta)\,d\theta.
$$

Equivalently,

$$
r(\pi,\delta)
=
E_\pi
E_\theta[
L\{\theta,\delta(X)\}
].
$$

The Bayes criterion converts the entire risk function into a scalar by averaging over the prior distribution.
$stat102_m09_l46_s7$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s08-posterior-loss',
  'derivation',
  'Posterior expected loss',
  $stat102_m09_l46_s8$
After observing $X=x$, the posterior distribution is

$$
\pi(\theta\mid x).
$$

For a candidate action $a$, posterior expected loss is

$$
\rho(a\mid x)
=
E[
L(\theta,a)\mid X=x
].
$$

A Bayes action satisfies

$$
\delta_\pi(x)
\in
\arg\min_{a\in\mathcal A}
\rho(a\mid x).
$$

Pointwise minimisation of posterior expected loss also minimises integrated Bayes risk.
$stat102_m09_l46_s8$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s09-bayes-rule',
  'proof',
  'Why posterior loss minimisation gives a Bayes rule',
  $stat102_m09_l46_s9$
The Bayes risk can be rewritten using iterated expectation:

$$
r(\pi,\delta)
=
E_X
\left[
E\{
L(\theta,\delta(X))
\mid X
\}
\right].
$$

For each observed $x$, the inner expectation is

$$
\rho(\delta(x)\mid x).
$$

Therefore choosing

$$
\delta(x)
\in
\arg\min_a
\rho(a\mid x)
$$

for every $x$ minimises the integrand pointwise and hence minimises the Bayes risk.

This result links Bayesian posterior inference directly to optimal action.
$stat102_m09_l46_s9$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s10-squared-bayes',
  'worked_example',
  'Squared-error loss gives the posterior mean',
  $stat102_m09_l46_s10$
Under

$$
L(\theta,a)=(\theta-a)^2,
$$

posterior expected loss is

$$
E[(\theta-a)^2\mid x].
$$

Using the conditional bias-variance identity,

$$
E[(\theta-a)^2\mid x]
=
\operatorname{Var}(\theta\mid x)
+
\{E(\theta\mid x)-a\}^2.
$$

The first term does not depend on $a$.

Therefore the Bayes action is

$$
a^*
=
E(\theta\mid x).
$$

The posterior mean is optimal specifically because squared-error loss was chosen.
$stat102_m09_l46_s10$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s11-absolute-bayes',
  'worked_example',
  'Absolute-error loss gives a posterior median',
  $stat102_m09_l46_s11$
Under absolute-error loss,

$$
L(\theta,a)=|\theta-a|,
$$

the Bayes action minimises

$$
E[
|\theta-a|
\mid x
].
$$

Any posterior median $m(x)$ satisfies this minimisation.

Thus

$$
\delta_\pi(x)=m(x)
$$

is a Bayes rule.

The contrast with squared-error loss demonstrates that the preferred estimator depends on the consequences encoded by the loss function.
$stat102_m09_l46_s11$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s12-zero-one',
  'worked_example',
  'Zero-one loss and posterior mode',
  $stat102_m09_l46_s12$
For a discrete parameter space, consider

$$
L(\theta,a)
=
1\{\theta\ne a\}.
$$

Posterior expected loss becomes

$$
1-
P(\theta=a\mid x).
$$

Minimising this quantity is equivalent to maximising posterior probability.

Hence a Bayes action is a posterior mode:

$$
a^*
\in
\arg\max_a
P(\theta=a\mid x).
$$

This provides a decision-theoretic interpretation of maximum a posteriori classification.
$stat102_m09_l46_s12$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s13-minimax',
  'theory',
  'Minimax decision rules',
  $stat102_m09_l46_s13$
The minimax criterion protects against the worst parameter value.

A minimax rule satisfies

$$
\delta^*
\in
\arg\min_\delta
\sup_{\theta\in\Theta}
R(\theta,\delta).
$$

Rather than averaging risk with respect to a prior, minimax analysis focuses on

$$
\sup_\theta R(\theta,\delta).
$$

The criterion is attractive when prior information is unavailable or when protection against worst-case performance is scientifically important.
$stat102_m09_l46_s13$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s14-least-favourable',
  'theory',
  'Least-favourable priors and minimaxity',
  $stat102_m09_l46_s14$
A prior $\pi^*$ is called least favourable when its optimal Bayes risk is maximal among candidate priors.

Under suitable conditions, if a Bayes rule $\delta_{\pi^*}$ has constant risk

$$
R(\theta,\delta_{\pi^*})=c
$$

and its Bayes risk is also $c$, then no rule can have maximum risk below $c$.

Consequently,

$$
\delta_{\pi^*}
$$

is minimax.

This creates a deep bridge between Bayes and frequentist optimality.
$stat102_m09_l46_s14$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s15-admissibility',
  'theory',
  'Admissibility',
  $stat102_m09_l46_s15$
A decision rule $\delta$ is inadmissible if there exists another rule $\delta'$ such that

$$
R(\theta,\delta')
\le
R(\theta,\delta)
$$

for all $\theta$, with strict inequality somewhere.

If no such rule exists, $\delta$ is admissible.

Admissibility is a weak but fundamental optimality requirement.

A rule may be admissible without being Bayes or minimax, but many regular Bayes rules are admissible under suitable conditions.
$stat102_m09_l46_s15$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s16-complete-class',
  'theory',
  'Complete-class ideas',
  $stat102_m09_l46_s16$
A class of decision rules is complete if every rule outside the class is dominated by some rule inside it.

A complete-class theorem therefore reduces the search for sensible procedures.

In many classical problems, Bayes rules and limits of Bayes rules form an essentially complete class.

The conceptual message is powerful:

procedures that cannot be justified through risk optimality may often be discarded without examining every conceivable rule.
$stat102_m09_l46_s16$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s17-testing',
  'application',
  'Hypothesis testing as a decision problem',
  $stat102_m09_l46_s17$
Testing

$$
H_0:\theta\in\Theta_0
\qquad\text{versus}\qquad
H_1:\theta\in\Theta_1
$$

can be written as a two-action decision problem:

- $a_0$: do not reject $H_0$;
- $a_1$: reject $H_0$.

A loss matrix may assign consequences to false rejection and false non-rejection.

Type I and Type II errors are therefore special cases of expected decision loss.

When an exact significance level cannot be achieved with a deterministic rejection rule, a randomised decision rule may assign probabilities to the available actions conditional on the data.

Randomisation is therefore a legitimate decision-theoretic device, especially in finite-sample discrete testing problems.

This interpretation clarifies why error rates should reflect scientific consequences rather than convention alone.
$stat102_m09_l46_s17$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s18-asymmetric',
  'application',
  'Asymmetric loss and scientifically unequal consequences',
  $stat102_m09_l46_s18$
In many applications, overestimation and underestimation do not have equal consequences.

An asymmetric absolute loss may be written

$$
L(\theta,a)
=
c_1(\theta-a)_+
+
c_2(a-\theta)_+.
$$

The optimal Bayes action is then a posterior quantile determined by the ratio of $c_1$ and $c_2$.

Decision theory therefore translates substantive asymmetry directly into an inferential target.

This is useful in safety, screening, resource allocation and risk management.
$stat102_m09_l46_s18$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s19-misconception',
  'misconception',
  'Decision-theory misconceptions',
  $stat102_m09_l46_s19$
Common errors include:

- treating loss as the same thing as probability;
- assuming an unbiased estimator must have lower risk;
- believing Bayes rules are determined by the prior alone;
- confusing posterior expected loss with frequentist risk;
- assuming minimax means minimum risk at every parameter value;
- treating admissibility as proof of uniqueness or global optimality;
- selecting a loss function only after seeing which procedure performs best.

A defensible decision analysis specifies consequences before comparing procedures.
$stat102_m09_l46_s19$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'stat-ug-102-l46-s20-mastery',
  'mastery_check',
  'Lesson 46 mastery synthesis',
  $stat102_m09_l46_s20$
A learner has mastered this lesson when they can formulate a statistical problem in terms of states, actions and losses; derive frequentist and Bayes risks; obtain Bayes actions under squared, absolute and zero-one losses; explain minimaxity, least-favourable priors and admissibility; and reinterpret estimation and testing as formal decision problems.
$stat102_m09_l46_s20$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'teaching_strategy',
  'M09 · L46 · Decision-theory progression',
  $stat102_m09_l46_ti1$
Begin with actions and consequences before introducing risk. Only after learners understand loss should Bayes and minimax criteria be compared.
$stat102_m09_l46_ti1$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'explanation_variant',
  'M09 · L46 · Alternative explanation',
  $stat102_m09_l46_ti2$
Describe statistical inference as learning about an unknown state and decision theory as deciding what to do with that uncertainty.
$stat102_m09_l46_ti2$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'misconception',
  'M09 · L46 · Loss versus probability diagnostic',
  $stat102_m09_l46_ti3$
Ask whether an event with small probability must necessarily have small decision-theoretic importance.
$stat102_m09_l46_ti3$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'diagnostic_question',
  'M09 · L46 · Risk derivation diagnostic',
  $stat102_m09_l46_ti4$
Derive squared-error risk and recover the variance plus squared-bias decomposition.
$stat102_m09_l46_ti4$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'intervention_strategy',
  'M09 · L46 · Intervention strategy',
  $stat102_m09_l46_ti5$
Require learners to write the state space, action space and loss function before proposing an optimal rule.
$stat102_m09_l46_ti5$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'socratic_sequence',
  'M09 · L46 · Socratic sequence',
  $stat102_m09_l46_ti6$
If two estimators have crossing risk curves, what additional principle is required to choose between them?
$stat102_m09_l46_ti6$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'diagnostic_question',
  'M09 · L46 · Bayes-action diagnostic',
  $stat102_m09_l46_ti7$
Derive posterior mean, posterior median and posterior mode as Bayes actions under three different losses.
$stat102_m09_l46_ti7$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'explanation_variant',
  'M09 · L46 · Minimax explanation',
  $stat102_m09_l46_ti8$
Contrast averaging risk under a prior with protecting against the largest risk over the parameter space.
$stat102_m09_l46_ti8$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'teaching_strategy',
  'M09 · L46 · Application bridge',
  $stat102_m09_l46_ti9$
Connect asymmetric loss to screening, clinical safety and resource-allocation examples where errors have unequal consequences.
$stat102_m09_l46_ti9$,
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
  and m.module_key='M09'
  and l.lesson_number=46
limit 1
),
  'mastery_criterion',
  'M09 · L46 · Mastery criterion',
  $stat102_m09_l46_ti10$
Learner can move fluently among loss, risk, Bayes risk, posterior expected loss, admissibility and minimaxity without conflating the concepts.
$stat102_m09_l46_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s01-orientation',
  'orientation',
  'Why multiplicity changes inferential error',
  $stat102_m09_l47_s1$
A single hypothesis test controls an error probability for one inferential decision.

When many hypotheses are examined simultaneously, the probability of making at least one false rejection can become much larger than the nominal level used for each individual test.

If $m$ independent true null hypotheses are each tested at level $\alpha$, then

$$
P(\text{at least one false rejection})
=
1-(1-\alpha)^m.
$$

For example, with $\alpha=0.05$ and $m=20$,

$$
1-(0.95)^{20}\approx0.642.
$$

Multiplicity is therefore not a cosmetic adjustment. It changes the error criterion attached to the scientific claim.
$stat102_m09_l47_s1$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s02-families',
  'theory',
  'Defining a family of hypotheses',
  $stat102_m09_l47_s2$
Let

$$
H_1,\ldots,H_m
$$

denote a collection of hypotheses considered jointly.

A central question is what constitutes the relevant family.

The answer depends on the scientific structure of the analysis:

- endpoints in the same confirmatory study;
- treatment comparisons sharing a common objective;
- thousands of genomic features;
- subgroup analyses;
- repeated looks at accumulating data.

Multiplicity control is meaningful only after the inferential family and the claims to be protected have been defined.
$stat102_m09_l47_s2$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s03-fwer',
  'theory',
  'Family-wise error rate',
  $stat102_m09_l47_s3$
Let $V$ denote the number of rejected hypotheses that are actually true.

The family-wise error rate is

$$
\operatorname{FWER}
=
P(V\ge1).
$$

Strong FWER control requires

$$
P_\theta(V\ge1)\le\alpha
$$

for every configuration of true and false null hypotheses.

Weak control requires the bound only under the global null in which all hypotheses are true.

Strong control is generally the more useful guarantee because real problems may contain a mixture of true and false hypotheses.
$stat102_m09_l47_s3$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s04-bonferroni',
  'derivation',
  'Bonferroni correction from the union bound',
  $stat102_m09_l47_s4$
Suppose the true null hypotheses have index set $\mathcal H_0$.

A false rejection occurs if

$$
\bigcup_{j\in\mathcal H_0}
\{p_j\le\alpha/m\}.
$$

By Boole's inequality,

$$
P\left(
\bigcup_{j\in\mathcal H_0}
\{p_j\le\alpha/m\}
\right)
\le
\sum_{j\in\mathcal H_0}
P(p_j\le\alpha/m).
$$

Under valid null p-values,

$$
P(p_j\le u)\le u.
$$

Therefore

$$
\operatorname{FWER}
\le
|\mathcal H_0|\frac{\alpha}{m}
\le
\alpha.
$$

Bonferroni control does not require independence.
$stat102_m09_l47_s4$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s05-bonferroni-p',
  'worked_example',
  'Bonferroni-adjusted p-values',
  $stat102_m09_l47_s5$
The Bonferroni rule rejects hypothesis $H_j$ when

$$
p_j\le\frac{\alpha}{m}.
$$

Equivalently, define the adjusted p-value

$$
p_j^{\mathrm{Bonf}}
=
\min(mp_j,1).
$$

Then reject whenever

$$
p_j^{\mathrm{Bonf}}\le\alpha.
$$

If $m=10$ and an unadjusted p-value is $0.008$, then

$$
p^{\mathrm{Bonf}}
=
\min(10\times0.008,1)
=
0.08.
$$

The result is not significant at family-wise level $0.05$.
$stat102_m09_l47_s5$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s06-holm',
  'theory',
  'Holm''s sequentially rejective procedure',
  $stat102_m09_l47_s6$
Holm's procedure improves on single-step Bonferroni while retaining strong FWER control under arbitrary dependence.

Order the p-values:

$$
p_{(1)}
\le
p_{(2)}
\le
\cdots
\le
p_{(m)}.
$$

Beginning with the smallest, compare

$$
p_{(k)}
$$

with

$$
\frac{\alpha}{m-k+1}.
$$

Reject sequentially until the first comparison fails.

All remaining hypotheses are then retained.

Because the denominator decreases as hypotheses are removed, Holm is never less powerful than ordinary Bonferroni.
$stat102_m09_l47_s6$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s07-holm-proof',
  'proof',
  'Why Holm controls the family-wise error rate',
  $stat102_m09_l47_s7$
Suppose $m_0$ null hypotheses are true and let $p^*_0$ denote the smallest p-value among the true nulls.

A family-wise error occurs only if some true null is rejected.

When the first true null is encountered in the ordered sequence, at least $m_0$ hypotheses remain.

Holm's rejection threshold at that stage is therefore no larger than

$$
\frac{\alpha}{m_0}.
$$

Hence

$$
P(\text{any true null rejected})
\le
P\left(
p^*_0\le\frac{\alpha}{m_0}
\right)
\le
\alpha
$$

by the Bonferroni inequality applied to the $m_0$ true nulls.

Thus Holm provides strong FWER control.
$stat102_m09_l47_s7$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s08-hochberg',
  'theory',
  'Hochberg''s step-up procedure',
  $stat102_m09_l47_s8$
Hochberg's method also uses ordered p-values but operates from the largest p-value downward.

For

$$
p_{(1)}\le\cdots\le p_{(m)},
$$

find the largest index $k$ such that

$$
p_{(k)}
\le
\frac{\alpha}{m-k+1}.
$$

Then reject

$$
H_{(1)},\ldots,H_{(k)}.
$$

Hochberg can be more powerful than Holm, but its classical validity requires stronger assumptions, such as independence or particular forms of positive dependence.

The direction of the stepwise procedure therefore matters mathematically.
$stat102_m09_l47_s8$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s09-sidak',
  'derivation',
  'Šidák correction under independence',
  $stat102_m09_l47_s9$
If $m$ true null tests are independent and each uses per-test significance level $\alpha^*$, then

$$
P(\text{no false rejection})
=
(1-\alpha^*)^m.
$$

To obtain family-wise error $\alpha$, set

$$
1-(1-\alpha^*)^m
=
\alpha.
$$

Therefore

$$
\alpha^*
=
1-(1-\alpha)^{1/m}.
$$

For small $\alpha$, this is close to

$$
\frac{\alpha}{m},
$$

but slightly larger.

Unlike Bonferroni, the exact Šidák calculation relies on independence.
$stat102_m09_l47_s9$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s10-closure',
  'theory',
  'The closure principle',
  $stat102_m09_l47_s10$
The closure principle constructs strong FWER control from tests of intersection hypotheses.

For every non-empty subset $I$ of hypotheses, define

$$
H_I
=
\bigcap_{j\in I} H_j.
$$

An elementary hypothesis $H_j$ is rejected only if every intersection hypothesis containing $H_j$ is rejected at level $\alpha$.

This can require testing up to

$$
2^m-1
$$

intersection hypotheses.

Although computationally demanding in its generic form, the closure principle explains the structure behind many powerful multiple-testing procedures.
$stat102_m09_l47_s10$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s11-simultaneous-ci',
  'application',
  'Simultaneous confidence intervals and testing duality',
  $stat102_m09_l47_s11$
Multiple-testing control has a confidence-set analogue.

For parameters

$$
\theta_1,\ldots,\theta_m,
$$

a family of intervals $C_1,\ldots,C_m$ has simultaneous coverage $1-\alpha$ if

$$
P_\theta(
\theta_j\in C_j
\text{ for every }j
)
\ge
1-\alpha.
$$

Bonferroni intervals can be obtained by constructing each marginal interval at confidence level

$$
1-\frac{\alpha}{m}.
$$

This is the interval-estimation counterpart of Bonferroni testing and allows uncertainty to be expressed in effect-size units rather than only through adjusted p-values.
$stat102_m09_l47_s11$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s12-fdp',
  'theory',
  'False discovery proportion and false discovery rate',
  $stat102_m09_l47_s12$
Let

- $R$ be the total number of rejected hypotheses;
- $V$ be the number of false rejections.

The false discovery proportion is

$$
\operatorname{FDP}
=
\frac{V}{\max(R,1)}.
$$

The false discovery rate is

$$
\operatorname{FDR}
=
E(\operatorname{FDP}).
$$

FWER controls the probability of making even one false rejection.

FDR instead controls the expected proportion of false discoveries among the reported discoveries.

This weaker criterion can provide much greater power in large-scale exploratory problems.
$stat102_m09_l47_s12$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s13-bh',
  'theory',
  'Benjamini-Hochberg step-up procedure',
  $stat102_m09_l47_s13$
Let

$$
p_{(1)}
\le
\cdots
\le
p_{(m)}
$$

be the ordered p-values.

For target FDR level $q$, find

$$
k
=
\max\left\{
i:
p_{(i)}
\le
\frac{i}{m}q
\right\}.
$$

If such a $k$ exists, reject

$$
H_{(1)},\ldots,H_{(k)}.
$$

The threshold grows with rank.

This adaptive feature distinguishes Benjamini-Hochberg from Bonferroni-type family-wise procedures.
$stat102_m09_l47_s13$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s14-bh-proof',
  'derivation',
  'Why Benjamini-Hochberg can control FDR',
  $stat102_m09_l47_s14$
Under independence of the null p-values and suitable independence from false-null p-values, the Benjamini-Hochberg procedure satisfies

$$
\operatorname{FDR}
\le
\frac{m_0}{m}q
\le
q,
$$

where $m_0$ is the number of true null hypotheses.

The proof exploits the uniform null distribution of each valid p-value and the self-consistency of the step-up rejection set.

The factor

$$
\frac{m_0}{m}
$$

shows that the realised guarantee may be conservative when some hypotheses are genuinely false.

The theorem concerns an expectation of the false discovery proportion, not a guarantee for every realised dataset.
$stat102_m09_l47_s14$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s15-adjusted-p',
  'worked_example',
  'Benjamini-Hochberg adjusted p-values',
  $stat102_m09_l47_s15$
For ordered raw p-values $p_{(1)},\ldots,p_{(m)}$, preliminary adjusted values are

$$
\widetilde p_{(i)}
=
\frac{m}{i}p_{(i)}.
$$

To preserve monotonicity, define

$$
p^{\mathrm{BH}}_{(i)}
=
\min_{j\ge i}
\left\{
\frac{m}{j}p_{(j)}
\right\},
$$

truncated at $1$.

The adjusted p-value is the smallest FDR level at which the corresponding hypothesis would enter the Benjamini-Hochberg rejection set.

This interpretation is often more useful than reporting raw p-values alone.
$stat102_m09_l47_s15$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s16-dependence',
  'theory',
  'Dependence among tests and Benjamini-Yekutieli',
  $stat102_m09_l47_s16$
Large families of statistical tests are often dependent.

Gene-expression measurements, repeated outcomes and spatial measurements provide natural examples.

Benjamini-Hochberg remains valid under several forms of positive dependence, but arbitrary dependence requires greater care.

The Benjamini-Yekutieli procedure replaces $q$ by

$$
\frac{q}{c_m},
$$

where

$$
c_m
=
\sum_{j=1}^m\frac{1}{j}.
$$

This provides FDR control under arbitrary dependence but can be substantially more conservative.
$stat102_m09_l47_s16$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s17-power',
  'application',
  'Multiplicity, power and study design',
  $stat102_m09_l47_s17$
Multiplicity correction changes power.

For Bonferroni testing, increasing the number of hypotheses reduces the per-comparison significance threshold:

$$
\alpha^*
=
\frac{\alpha}{m}.
$$

Stronger evidence is therefore required for each rejection.

Consequences include:

- larger required sample sizes;
- wider simultaneous confidence intervals;
- reduced power for weak effects;
- increased value of prespecified primary hypotheses.

Multiplicity must therefore be considered during study design rather than introduced only after data analysis.
$stat102_m09_l47_s17$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s18-selection',
  'application',
  'Selection, researcher degrees of freedom and hidden multiplicity',
  $stat102_m09_l47_s18$
Multiplicity is not limited to a table containing many explicit p-values.

It can also arise through:

- trying many model specifications;
- testing several outcomes and reporting only one;
- data-dependent subgroup selection;
- repeated interim analyses;
- alternative transformations;
- selective reporting of favourable contrasts.

If the reported analysis is selected because it produced an attractive result, the nominal p-value generally does not reflect the full selection process.

Transparent prespecification and sensitivity analysis are therefore central to defensible inference.
$stat102_m09_l47_s18$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s19-misconception',
  'misconception',
  'Multiplicity misconceptions',
  $stat102_m09_l47_s19$
Common misconceptions include:

- believing that every analysis with several p-values automatically requires the same correction;
- interpreting FDR control as a guarantee that exactly $q$ percent of reported discoveries are false;
- believing Bonferroni requires independent tests;
- treating adjusted p-values as effect sizes;
- confusing strong FWER control with control only under the global null;
- assuming Benjamini-Hochberg and Bonferroni answer the same scientific question;
- choosing a multiplicity procedure only after seeing which one gives significance.

The error criterion must follow the scientific objective.
$stat102_m09_l47_s19$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'stat-ug-102-l47-s20-mastery',
  'mastery_check',
  'Lesson 47 mastery synthesis',
  $stat102_m09_l47_s20$
A learner has mastered this lesson when they can define strong and weak FWER control; derive Bonferroni and Šidák thresholds; implement Holm and Benjamini-Hochberg procedures; explain the closure principle; distinguish FWER from FDR; construct simultaneous confidence intervals; discuss dependence assumptions; and choose a multiplicity strategy that matches the intended scientific claims.
$stat102_m09_l47_s20$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'teaching_strategy',
  'M09 · L47 · Multiplicity progression',
  $stat102_m09_l47_ti1$
Start with the probability of at least one false positive across repeated tests, then introduce FWER before comparing Bonferroni, Holm and FDR control.
$stat102_m09_l47_ti1$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'explanation_variant',
  'M09 · L47 · Family-definition explanation',
  $stat102_m09_l47_ti2$
Emphasise that multiplicity correction begins by deciding which claims form a meaningful inferential family, not by mechanically counting every p-value in a document.
$stat102_m09_l47_ti2$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'diagnostic_question',
  'M09 · L47 · Bonferroni derivation diagnostic',
  $stat102_m09_l47_ti3$
Ask the learner to derive Bonferroni control directly from the union bound without invoking independence.
$stat102_m09_l47_ti3$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'misconception',
  'M09 · L47 · FWER versus FDR diagnostic',
  $stat102_m09_l47_ti4$
Ask whether controlling FDR at five percent means that every realised set of discoveries contains at most five percent false discoveries.
$stat102_m09_l47_ti4$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'intervention_strategy',
  'M09 · L47 · Stepwise-procedure intervention',
  $stat102_m09_l47_ti5$
Have learners physically order p-values and annotate the changing threshold at each rank before introducing software output.
$stat102_m09_l47_ti5$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'socratic_sequence',
  'M09 · L47 · Socratic sequence',
  $stat102_m09_l47_ti6$
If Bonferroni protects against any false rejection, why might a genomic discovery study prefer an FDR criterion?
$stat102_m09_l47_ti6$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'diagnostic_question',
  'M09 · L47 · BH algorithm diagnostic',
  $stat102_m09_l47_ti7$
Given a short vector of p-values, require the learner to order them, compute iq/m thresholds, identify k and state the complete rejection set.
$stat102_m09_l47_ti7$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'explanation_variant',
  'M09 · L47 · Dependence explanation',
  $stat102_m09_l47_ti8$
Contrast procedures valid under arbitrary dependence with those requiring independence or positive dependence assumptions.
$stat102_m09_l47_ti8$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'teaching_strategy',
  'M09 · L47 · Design-stage integration',
  $stat102_m09_l47_ti9$
Connect multiplicity correction to sample-size planning, prioritisation of primary outcomes and prespecification before data collection.
$stat102_m09_l47_ti9$,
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
  and m.module_key='M09'
  and l.lesson_number=47
limit 1
),
  'mastery_criterion',
  'M09 · L47 · Mastery criterion',
  $stat102_m09_l47_ti10$
Learner can distinguish error criteria, derive major corrections, execute stepwise algorithms and justify a procedure from the scientific objective rather than from whether significance is achieved.
$stat102_m09_l47_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s01-orientation',
  'orientation',
  'Inference as a chain of defensible reasoning',
  $stat102_m09_l48_s1$
A statistical conclusion is not produced by a p-value, confidence interval or fitted model in isolation.

Defensible inference requires a chain linking

$$
\text{scientific question}
\rightarrow
\text{estimand}
\rightarrow
\text{design}
\rightarrow
\text{model}
\rightarrow
\text{estimator}
\rightarrow
\text{uncertainty}
\rightarrow
\text{conclusion}.
$$

Weakness at any stage can invalidate the interpretation of later calculations.

The aim of statistical synthesis is therefore to make the entire inferential argument explicit, coherent and auditable.
$stat102_m09_l48_s1$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s02-scientific-question',
  'theory',
  'Begin with the scientific question',
  $stat102_m09_l48_s2$
Statistical analysis should begin with a scientific question rather than with an available method.

Examples include:

- What is the mean difference between two populations?
- How strongly is exposure associated with an outcome?
- What treatment effect would occur under a specified intervention?
- Which variables predict future risk?
- Is a parameter compatible with a scientifically relevant null value?

Different questions can require different estimands even when they use the same dataset.

A technically correct analysis can therefore answer the wrong question.
$stat102_m09_l48_s2$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s03-estimand',
  'theory',
  'Define the estimand before choosing the estimator',
  $stat102_m09_l48_s3$
An estimand is the population quantity the analysis seeks to learn.

Examples include

$$
E(Y),
$$

a mean difference

$$
E(Y\mid A=1)-E(Y\mid A=0),
$$

a regression coefficient

$$
\beta_j,
$$

an odds ratio,

$$
\exp(\beta_j),
$$

or a survival probability

$$
S(t).
$$

The estimand should be defined independently of the numerical algorithm used to estimate it.

Confusing an estimator with an estimand obscures the scientific target.
$stat102_m09_l48_s3$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s04-design',
  'theory',
  'Design and the data-generating process',
  $stat102_m09_l48_s4$
Inference depends on how the data came to exist.

Important design features include:

- random sampling;
- randomisation;
- stratification;
- clustering;
- repeated measurement;
- censoring;
- case-control sampling;
- observational exposure assignment.

The sampling or assignment mechanism determines which probability statements are justified.

For example, random treatment assignment can support causal interpretation under conditions that ordinary regression adjustment alone cannot create.

Design is therefore part of the inferential model.
$stat102_m09_l48_s4$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s05-model',
  'theory',
  'Statistical models as structured approximations',
  $stat102_m09_l48_s5$
A statistical model specifies a family

$$
\mathcal P
=
\{P_\theta:\theta\in\Theta\}
$$

of possible probability distributions for the observed data.

A model may encode assumptions about:

- means;
- variances;
- dependence;
- distributional shape;
- link functions;
- censoring;
- missingness;
- covariate relationships.

Models are useful approximations, not literal descriptions of reality.

Inference is conditional on the aspects of the model required for the chosen procedure.
$stat102_m09_l48_s5$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s06-identifiability',
  'theory',
  'Identifiability before estimation',
  $stat102_m09_l48_s6$
A parameter is identifiable if distinct parameter values correspond to distinct observable distributions.

Formally,

$$
P_{\theta_1}=P_{\theta_2}
\quad\Rightarrow\quad
\theta_1=\theta_2.
$$

If identifiability fails, no amount of additional data from the same observational regime can uniquely determine the parameter.

Numerical optimisation may still return a value, but computation cannot repair non-identification.

Before discussing precision, one must establish that the target can in principle be learned from the data and assumptions.
$stat102_m09_l48_s6$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s07-assumptions',
  'application',
  'Map assumptions to inferential consequences',
  $stat102_m09_l48_s7$
Every inferential procedure depends on assumptions, but not every assumption has the same role.

A useful audit asks:

1. Which assumptions identify the estimand?
2. Which assumptions determine unbiasedness or consistency?
3. Which assumptions justify the reported standard error?
4. Which assumptions justify a reference distribution?
5. Which assumptions affect only efficiency?

For example, a regression coefficient may remain consistently estimated under weaker conditions than those required for a classical homoskedastic standard error.

Assumption checking should therefore be linked to the claim being made.
$stat102_m09_l48_s7$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s08-estimation',
  'theory',
  'Choose an estimator for its statistical properties',
  $stat102_m09_l48_s8$
An estimator should be evaluated through properties such as

$$
E_\theta(\widehat\theta),
$$

$$
\operatorname{Var}_\theta(\widehat\theta),
$$

consistency,

$$
\widehat\theta_n
\overset{P}{\longrightarrow}
\theta,
$$

and asymptotic distribution,

$$
\sqrt n(\widehat\theta_n-\theta)
\Rightarrow
N(0,V).
$$

Finite-sample optimality and asymptotic optimality are not the same.

The estimator should be chosen because its properties align with the scientific and statistical problem, not simply because software provides it by default.
$stat102_m09_l48_s8$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s09-uncertainty',
  'derivation',
  'Translate sampling variation into uncertainty',
  $stat102_m09_l48_s9$
Suppose

$$
\sqrt n(\widehat\theta-\theta)
\Rightarrow
N(0,V).
$$

Then approximately,

$$
\widehat\theta
\sim
N\left(
\theta,
\frac{V}{n}
\right).
$$

If $\widehat V$ consistently estimates $V$, an approximate standard error is

$$
\operatorname{SE}(\widehat\theta)
=
\sqrt{\frac{\widehat V}{n}}.
$$

An approximate two-sided confidence interval is

$$
\widehat\theta
\pm
z_{1-\alpha/2}
\operatorname{SE}(\widehat\theta).
$$

The numerical interval is meaningful only if the assumptions supporting the limiting approximation are credible.
$stat102_m09_l48_s9$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s10-testing',
  'theory',
  'Testing as evidence against a specified null model',
  $stat102_m09_l48_s10$
A hypothesis test compares observed data with what would be expected under a null hypothesis.

For

$$
H_0:\theta=\theta_0,
$$

a large-sample statistic may take the form

$$
Z
=
\frac{
\widehat\theta-\theta_0
}{
\operatorname{SE}(\widehat\theta)
}.
$$

A p-value measures the extremeness of the observed statistic under the null reference distribution.

It is not

$$
P(H_0\mid\text{data}).
$$

Nor does rejection automatically establish scientific importance.

Testing must therefore be interpreted together with effect estimates, uncertainty and study design.
$stat102_m09_l48_s10$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s11-effect-size',
  'application',
  'Effect size, precision and practical importance',
  $stat102_m09_l48_s11$
Statistical significance and practical importance answer different questions.

An effect estimate

$$
\widehat\theta
$$

may be statistically distinguishable from zero while being scientifically negligible.

Conversely, an important effect may remain imprecisely estimated in a small study.

A defensible conclusion should therefore report:

- the estimated magnitude;
- the uncertainty interval;
- the scale of measurement;
- scientifically meaningful reference values;
- relevant absolute as well as relative effects where appropriate.

Evidence should not be reduced to whether $p<0.05$.
$stat102_m09_l48_s11$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s12-multiplicity',
  'application',
  'Integrate multiplicity into the inferential claim',
  $stat102_m09_l48_s12$
When several claims are examined, the error criterion must match the scientific objective.

For confirmatory families, one may require

$$
\operatorname{FWER}
\le
\alpha.
$$

For large exploratory discovery problems, one may instead target

$$
\operatorname{FDR}
\le
q.
$$

The appropriate procedure depends on what error is being protected against.

Multiplicity should be planned at the level of claims, endpoints, comparisons and analysis choices rather than mechanically corrected after results are seen.
$stat102_m09_l48_s12$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s13-diagnostics',
  'application',
  'Model criticism and diagnostic evidence',
  $stat102_m09_l48_s13$
Model fitting should be followed by model criticism.

Depending on the analysis, diagnostics may examine:

- residual patterns;
- influential observations;
- non-linearity;
- heteroskedasticity;
- distributional assumptions;
- proportional hazards;
- overdispersion;
- separation;
- dependence structure;
- numerical convergence.

Diagnostics do not prove that a model is true.

Their purpose is to identify discrepancies large enough to threaten the intended interpretation.
$stat102_m09_l48_s13$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s14-sensitivity',
  'application',
  'Sensitivity analysis as an inferential stress test',
  $stat102_m09_l48_s14$
A sensitivity analysis asks whether the substantive conclusion survives reasonable alternative analytical choices.

Examples include:

- alternative covariate specifications;
- robust standard errors;
- different transformations;
- alternative missing-data assumptions;
- exclusion of influential observations;
- different prior distributions;
- alternative multiplicity procedures.

If the conclusion changes materially under plausible alternatives, that instability is itself an important scientific result.

Robustness should be demonstrated rather than asserted.
$stat102_m09_l48_s14$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s15-missing-selection',
  'theory',
  'Missing data, selection and the observed-data problem',
  $stat102_m09_l48_s15$
Observed data may not represent the target population or the complete intended sample.

Let $R$ denote whether an outcome is observed.

Inference based only on

$$
Y\mid R=1
$$

may differ from inference about the target distribution of $Y$.

Missingness assumptions such as MCAR, MAR and MNAR describe different relationships between $R$, observed variables and unobserved outcomes.

Similarly, selection into a study can alter the population to which results generalise.

Missingness and selection must therefore be treated as inferential assumptions, not merely data-cleaning issues.
$stat102_m09_l48_s15$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s16-prediction-causation',
  'theory',
  'Separate description, prediction and causal inference',
  $stat102_m09_l48_s16$
Three statistical goals must not be conflated.

Description asks what patterns occur in observed data.

Prediction asks how accurately future or unobserved outcomes can be forecast.

Causal inference asks what would happen under intervention.

A model can predict extremely well while providing a biased causal effect estimate.

Likewise, a causal estimator need not be the best predictive model.

The required assumptions, validation criteria and interpretation depend on which inferential task is actually being attempted.
$stat102_m09_l48_s16$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s17-case-study',
  'worked_example',
  'Worked synthesis: treatment-effect analysis',
  $stat102_m09_l48_s17$
Suppose a randomised study compares a treatment with control and the primary estimand is

$$
\Delta
=
E(Y\mid A=1)-E(Y\mid A=0).
$$

A defensible analysis proceeds as follows.

First, define the outcome, population, treatment contrast and analysis time point.

Second, use the randomised design to justify the treatment comparison.

Third, estimate

$$
\widehat\Delta
$$

with an appropriate regression or difference-in-means estimator.

Fourth, report

$$
\widehat\Delta
\pm
1.96\,\operatorname{SE}(\widehat\Delta)
$$

for a nominal 95 percent interval when the approximation is justified.

Fifth, inspect missingness, influential observations and model assumptions.

Sixth, account for multiplicity if multiple confirmatory endpoints were prespecified.

Finally, interpret the magnitude and precision of the effect rather than reporting only whether a null hypothesis was rejected.

The conclusion is defensible because each inferential step is connected to design, assumptions and the scientific target.
$stat102_m09_l48_s17$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s18-reproducibility',
  'application',
  'Reproducibility, transparency and communication',
  $stat102_m09_l48_s18$
A statistically defensible conclusion should also be reproducible.

A complete analysis record should make clear:

- the analysis population;
- variable definitions;
- exclusions;
- model specification;
- transformations;
- hypothesis family;
- software and code;
- sensitivity analyses;
- deviations from the prespecified plan.

Communication should distinguish what was prespecified from what was exploratory.

Uncertainty, limitations and assumption dependence should be visible rather than hidden behind a single headline estimate.

Reproducibility is therefore part of statistical quality, not merely software engineering.
$stat102_m09_l48_s18$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s19-misconception',
  'misconception',
  'Inferential-synthesis misconceptions',
  $stat102_m09_l48_s19$
Common failures include:

- choosing a method before defining the estimand;
- treating model fit as evidence that all assumptions are valid;
- interpreting a p-value as the probability that the null is true;
- equating statistical significance with scientific importance;
- ignoring multiplicity because only significant results are reported;
- using prediction performance as evidence of causal validity;
- treating missing data as a purely computational problem;
- presenting one model specification as if no analytical alternatives existed;
- describing robustness without conducting sensitivity analyses.

Defensible inference requires the entire reasoning chain to be inspectable.
$stat102_m09_l48_s19$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'stat-ug-102-l48-s20-mastery',
  'mastery_check',
  'Lesson 48 mastery synthesis',
  $stat102_m09_l48_s20$
A learner has mastered this lesson when they can begin with a scientific question, define an estimand, connect the estimand to study design and identification assumptions, choose an estimator, quantify uncertainty, interpret tests and confidence intervals correctly, address multiplicity and diagnostics, perform sensitivity analysis, distinguish prediction from causal inference, and communicate a conclusion whose assumptions and limitations are explicit.
$stat102_m09_l48_s20$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'teaching_strategy',
  'M09 · L48 · Inferential-chain teaching strategy',
  $stat102_m09_l48_ti1$
Require learners to move through question, estimand, design, assumptions, estimator, uncertainty and conclusion in that order before discussing software.
$stat102_m09_l48_ti1$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'explanation_variant',
  'M09 · L48 · Estimand-first explanation',
  $stat102_m09_l48_ti2$
Describe the estimand as the exact sentence the analysis is trying to quantify mathematically, while the estimator is the rule used to learn it from observed data.
$stat102_m09_l48_ti2$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'diagnostic_question',
  'M09 · L48 · Identification diagnostic',
  $stat102_m09_l48_ti3$
Ask whether collecting an arbitrarily large sample can solve a problem in which two parameter values generate the same observable distribution.
$stat102_m09_l48_ti3$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'misconception',
  'M09 · L48 · P-value interpretation diagnostic',
  $stat102_m09_l48_ti4$
Present several interpretations of a p-value and require the learner to identify which statements are probability statements under the null rather than probabilities of the null.
$stat102_m09_l48_ti4$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'intervention_strategy',
  'M09 · L48 · Assumption-mapping intervention',
  $stat102_m09_l48_ti5$
For every assumption named by a learner, ask which inferential step would fail if that assumption were violated.
$stat102_m09_l48_ti5$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'socratic_sequence',
  'M09 · L48 · Socratic synthesis',
  $stat102_m09_l48_ti6$
If two analyses produce the same point estimate but different standard errors, what assumptions or design features could explain the difference?
$stat102_m09_l48_ti6$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'diagnostic_question',
  'M09 · L48 · Effect-versus-significance diagnostic',
  $stat102_m09_l48_ti7$
Give a very precise but tiny estimated effect and ask whether statistical significance alone establishes scientific importance.
$stat102_m09_l48_ti7$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'explanation_variant',
  'M09 · L48 · Robustness explanation',
  $stat102_m09_l48_ti8$
Explain sensitivity analysis as deliberately changing plausible analytical choices to discover which conclusions are structural and which depend on fragile assumptions.
$stat102_m09_l48_ti8$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'teaching_strategy',
  'M09 · L48 · Defensible-conclusion exercise',
  $stat102_m09_l48_ti9$
Ask learners to write a final results paragraph containing the estimand, estimate, interval, multiplicity context, key assumptions and principal limitation.
$stat102_m09_l48_ti9$,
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
  and m.module_key='M09'
  and l.lesson_number=48
limit 1
),
  'mastery_criterion',
  'M09 · L48 · Course-synthesis mastery criterion',
  $stat102_m09_l48_ti10$
Learner can construct and defend an end-to-end inferential argument rather than merely execute isolated estimation or testing procedures.
$stat102_m09_l48_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);


-- ============================================================
-- FINAL M09 VERIFICATION
-- ============================================================

do $verify$
declare
  v_sections integer;
  v_ti integer;

  v_l46_sections integer;
  v_l47_sections integer;
  v_l48_sections integer;

  v_l46_ti integer;
  v_l47_ti integer;
  v_l48_ti integer;

  v_non_draft_sections integer;
  v_non_draft_ti integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09';

  select count(*)
  into v_l46_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=46;

  select count(*)
  into v_l47_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=47;

  select count(*)
  into v_l48_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=48;

  select count(*)
  into v_l46_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=46;

  select count(*)
  into v_l47_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=47;

  select count(*)
  into v_l48_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=48;

  select count(*)
  into v_non_draft_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and s.lifecycle_status <> 'draft';

  select count(*)
  into v_non_draft_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and ti.lifecycle_status <> 'draft';

  if v_sections <> 60 then
    raise exception
      'M09 expected 60 sections, found %',
      v_sections;
  end if;

  if v_ti <> 30 then
    raise exception
      'M09 expected 30 teaching-intelligence records, found %',
      v_ti;
  end if;

  if v_l46_sections <> 20
     or v_l47_sections <> 20
     or v_l48_sections <> 20
  then
    raise exception
      'M09 section distribution invalid. L46=%, L47=%, L48=%',
      v_l46_sections,
      v_l47_sections,
      v_l48_sections;
  end if;

  if v_l46_ti <> 10
     or v_l47_ti <> 10
     or v_l48_ti <> 10
  then
    raise exception
      'M09 TI distribution invalid. L46=%, L47=%, L48=%',
      v_l46_ti,
      v_l47_ti,
      v_l48_ti;
  end if;

  if v_non_draft_sections <> 0 then
    raise exception
      'M09 expected all sections draft, found % non-draft',
      v_non_draft_sections;
  end if;

  if v_non_draft_ti <> 0 then
    raise exception
      'M09 expected all TI draft, found % non-draft',
      v_non_draft_ti;
  end if;

end;
$verify$;

commit;
