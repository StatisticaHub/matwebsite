-- MAT STAT-UG-101 M09 · Simulation, Modelling & Synthesis
-- 105 scholarly sections · 40 teaching-intelligence records · 6 visuals
begin;

do $identity$
declare v_count integer;
begin
  with expected(id,lesson_number,title) as (
    values

      ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,45,'Random Sampling & Monte Carlo Simulation'),
      ('64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,46,'Probability Simulation in R & Python'),
      ('6766f737-b08b-4535-b895-c88c432c8981'::uuid,47,'Probability Modelling Case Studies'),
      ('cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,48,'Course Synthesis, Proof Defence & Oral Viva')
  )
  select count(*) into v_count
  from expected e
  join public.academic_lessons l on l.id=e.id and l.lesson_number=e.lesson_number and l.title=e.title
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101' and m.module_key='M09';
  if v_count <> 4 then
    raise exception 'M09 identity gate failed: expected 4 exact lesson identities, found %.',v_count;
  end if;
end;
$identity$;

with lesson_updates(id,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,215,5,'Develop random sampling and Monte Carlo as probability tools, connecting pseudo-random generation, estimators, Monte Carlo error and reproducibility.','Generate random samples, estimate probabilities and expectations by Monte Carlo, quantify simulation error and design reproducible simulation studies.'),
('64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,225,5,'Teach parallel R and Python simulation workflows with vectorisation, empirical validation, reproducibility, diagnostic plots and theory-based unit checks.','Implement probability simulations in R and Python, compare empirical results with theory, debug simulation logic and report reproducible computational evidence.'),
('6766f737-b08b-4535-b895-c88c432c8981'::uuid,240,5,'Integrate probability models with assumptions, parameterisation, simulation, sensitivity analysis and validation through realistic case studies.','Translate contextual problems into probability models, justify assumptions, compute or simulate consequences, validate results and communicate limitations.'),
('cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,260,5,'Consolidate the full course through proof defence, counterexamples, modelling justification, computational explanation and structured oral-viva practice.','Defend definitions, proofs, derivations, modelling choices and computational evidence orally, while connecting ideas across the complete probability course.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT Tutor Academy material. Use for AI teaching only after academic review and explicit ai_tutor delivery approval.',
    updated_at=now()
from lesson_updates u
where l.id=u.id;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'orientation','orientation','Simulation as a second route to probability',
$m09_L45_orientation$
Probability theory gives exact statements when a model is tractable. Simulation gives a computational route when exact algebra is difficult, when a result needs checking, or when we want to understand finite-sample behaviour.

A Monte Carlo estimate is not “just running code”. It has four ingredients: a probability model, a random-sampling mechanism, a statistic computed from the simulated sample, and a quantified simulation error.

![Monte Carlo convergence and error decay](/academic/stat-ug-101/m09/monte-carlo-convergence.svg)

The central question throughout this lesson is: **what quantity is the simulation estimating, and how accurately?**
$m09_L45_orientation$,
10,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m09_L45_prerequisite$
The learner should be comfortable with random variables, expectation, variance, independence, the Law of Large Numbers and the Central Limit Theorem.

Diagnostic prompts:

- If $I_A$ is an indicator, what is $E[I_A]$?
- Why does an average of iid simulation outputs stabilise?
- If the variance of one simulation output is $	au^2$, what is the variance of the mean of $M$ independent outputs?

These three facts power most introductory Monte Carlo arguments.
$m09_L45_prerequisite$,
20,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'pseudo-random','theory','Pseudo-random numbers and idealised randomness',
$m09_L45_pseudo_random$
Computers normally use deterministic algorithms that produce long sequences designed to behave like independent $U(0,1)$ draws for practical purposes. These are **pseudo-random numbers**.

Probability calculations usually analyse an ideal model $U_1,U_2,\ldots\stackrel{iid}{\sim}U(0,1)$. Software implements an approximation to that ideal using a pseudo-random number generator (PRNG).

A seed selects the initial state of the generator. Reusing the same algorithm and seed is intended to reproduce the same pseudo-random sequence within a given software environment.
$m09_L45_pseudo_random$,
30,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'uniform-engine','theory','Uniform random numbers as a sampling engine',
$m09_L45_uniform_engine$
The continuous uniform distribution on $(0,1)$ is the basic computational building block. If $U\sim U(0,1)$, transformations of $U$ can generate many other distributions.

For an event $A$, simulation can represent $P(A)$ by repeatedly generating the underlying random variables and recording whether $A$ occurred. For an expectation $E[g(X)]$, simulation repeatedly generates $X$ and averages $g(X)$.

The theoretical target must be written down before any code is run.
$m09_L45_uniform_engine$,
40,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'inverse-transform','derivation','Inverse-transform sampling',
$m09_L45_inverse_transform$
Suppose $F$ is a continuous strictly increasing CDF and $U\sim U(0,1)$. Define

$$
X=F^{-1}(U).
$$

Then

$$
P(X\le x)=P(F^{-1}(U)\le x)=P(U\le F(x))=F(x).
$$

Therefore $X$ has CDF $F$.

![Inverse-transform sampling from uniform randomness](/academic/stat-ug-101/m09/inverse-transform-sampling.svg)

This argument turns a uniform draw into a draw from a target distribution and connects simulation directly to the transformation methods developed earlier in the course.
$m09_L45_inverse_transform$,
50,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'exponential-sampling','worked_example','Worked example: sampling an exponential variable',
$m09_L45_exponential_sampling$
For $X\sim\operatorname{Exp}(\lambda)$,

$$
F(x)=1-e^{-\lambda x},\qquad x\ge0.
$$

Set $U=F(X)$ and solve for $X$:

$$
X=-\frac{1}{\lambda}\log(1-U).
$$

Because $1-U\sim U(0,1)$ as well, software often uses

$$
X=-\frac{\log U}{\lambda}.
$$

A useful validation check is that a large simulated sample should have mean near $1/\lambda$ and variance near $1/\lambda^2$.
$m09_L45_exponential_sampling$,
60,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'discrete-inversion','application','Sampling from a discrete distribution',
$m09_L45_discrete_inversion$
For a discrete distribution with probabilities $p_1,\ldots,p_k$, construct cumulative probabilities

$$
c_j=\sum_{i=1}^j p_i.
$$

Generate $U\sim U(0,1)$ and return outcome $j$ when

$$
c_{j-1}<U\le c_j.
$$

This is the discrete inverse-CDF method. It makes clear why probabilities must be non-negative and sum to one: they partition the unit interval into regions whose lengths equal the desired masses.
$m09_L45_discrete_inversion$,
70,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'monte-carlo-estimator','theory','The basic Monte Carlo estimator',
$m09_L45_monte_carlo_estimator$
Suppose the target is

$$
\theta=E[h(X)].
$$

Generate independent replicates $X^{(1)},\ldots,X^{(M)}$ and compute

$$
\widehat\theta_M=\frac1M\sum_{m=1}^M h(X^{(m)}).
$$

By the Law of Large Numbers,

$$
\widehat\theta_M\xrightarrow{P}\theta
$$

under standard integrability conditions. Monte Carlo therefore converts an expectation problem into a sample-average problem.
$m09_L45_monte_carlo_estimator$,
80,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'probability-as-mean','derivation','Probabilities are expectations of indicators',
$m09_L45_probability_as_mean$
For an event $A$,

$$
P(A)=E[I_A].
$$

The Monte Carlo estimator is therefore

$$
\widehat p_M=\frac1M\sum_{m=1}^M I(A_m),
$$

which is simply the fraction of simulated replications in which the event occurred.

Because $I_A$ is Bernoulli with success probability $p$,

$$
\operatorname{Var}(\widehat p_M)=\frac{p(1-p)}{M}.
$$

This gives a direct formula for Monte Carlo uncertainty in estimated probabilities.
$m09_L45_probability_as_mean$,
90,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'mc-unbiasedness','proof','Unbiasedness and variance of a Monte Carlo mean',
$m09_L45_mc_unbiasedness$
Let $Y_m=h(X^{(m)})$ be iid with $E[Y_m]=\theta$ and $\operatorname{Var}(Y_m)=\tau^2<\infty$. Then

$$
E[\widehat\theta_M]
=
E\left[\frac1M\sum_{m=1}^M Y_m\right]
=\theta.
$$

Independence gives

$$
\operatorname{Var}(\widehat\theta_M)
=
\frac{\tau^2}{M}.
$$

The estimator is unbiased and its standard deviation shrinks at rate $M^{-1/2}$.
$m09_L45_mc_unbiasedness$,
100,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'mcse','theory','Monte Carlo standard error',
$m09_L45_mcse$
The unknown variance $\tau^2$ can be estimated from the simulated outputs $Y_1,\ldots,Y_M$. If $s_Y$ is their sample standard deviation, the estimated Monte Carlo standard error is

$$
\widehat{\operatorname{MCSE}}
=
\frac{s_Y}{\sqrt M}.
$$

The MCSE measures **simulation uncertainty**, not statistical uncertainty about a population parameter from observed data. These two sources of uncertainty must not be conflated.
$m09_L45_mcse$,
110,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'mc-clt','theory','A CLT for Monte Carlo error',
$m09_L45_mc_clt$
Under finite variance conditions,

$$
\sqrt{M}(\widehat\theta_M-\theta)
\xrightarrow{d}N(0,\tau^2).
$$

This motivates the approximate Monte Carlo interval

$$
\widehat\theta_M\pm1.96\,\widehat{\operatorname{MCSE}}.
$$

The interval describes uncertainty caused by using a finite number of Monte Carlo replications. Increasing $M$ reduces this error without changing the underlying probability model.
$m09_L45_mc_clt$,
120,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'error-rate','application','Why ten times more simulation is not ten times more accurate',
$m09_L45_error_rate$
Because MCSE decays like $1/\sqrt M$, reducing error by a factor of $c$ requires increasing the number of replications by a factor of $c^2$.

Examples:

- halve MCSE → use roughly $4M$ replications;
- reduce MCSE by a factor of 10 → use roughly $100M$ replications.

This square-root law is one of the most important planning rules in simulation.
$m09_L45_error_rate$,
130,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'convergence-visual','application','Reading a Monte Carlo convergence trace',
$m09_L45_convergence_visual$
A running estimate

$$
\widehat\theta_m=\frac1m\sum_{j=1}^mY_j
$$

often fluctuates substantially at small $m$ and then settles as $m$ grows. The apparent visual stabilisation should not replace an MCSE calculation.

The convergence visual shows two simultaneous facts: the running mean becomes more stable and the expected width of Monte Carlo error contracts at the square-root rate.
$m09_L45_convergence_visual$,
140,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'integral-example','worked_example','Worked example: numerical integration by simulation',
$m09_L45_integral_example$
To estimate

$$
\int_0^1 x^2\,dx,
$$

let $U\sim U(0,1)$. Then

$$
E[U^2]=\int_0^1x^2\,dx=\frac13.
$$

Simulate $U_1,\ldots,U_M$ and compute

$$
\frac1M\sum_{m=1}^M U_m^2.
$$

The exact answer $1/3$ gives a benchmark for checking the simulation, but the same method applies when the integral is not available analytically.
$m09_L45_integral_example$,
150,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'rare-event','misconception','Rare-event probabilities can defeat naive simulation',
$m09_L45_rare_event$
If $p=P(A)$ is extremely small, a simulation with $M$ replications may contain few or zero occurrences of $A$.

For the crude estimator $\widehat p$, the relative Monte Carlo error behaves roughly like

$$
\frac{\sqrt{p(1-p)/M}}{p}
\approx\frac1{\sqrt{Mp}}
$$

when $p$ is small. Thus $Mp$ must be large enough to observe the event repeatedly. “One million simulations” is not automatically sufficient for a one-in-a-billion event.
$m09_L45_rare_event$,
160,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'variance-reduction','theory','Variance reduction: the governing principle',
$m09_L45_variance_reduction$
For a fixed computational budget, Monte Carlo becomes more efficient if we reduce the variance of each simulated contribution while keeping the same target expectation.

The goal is not to make the simulated data look less random. The goal is to construct another unbiased or controlled estimator with smaller variance.

Two important ideas are antithetic variables and control variates.
$m09_L45_variance_reduction$,
170,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'antithetic','application','Antithetic variables',
$m09_L45_antithetic$
If $U\sim U(0,1)$, then $1-U\sim U(0,1)$ as well. For suitable monotone functions $h$, pairing $h(U)$ with $h(1-U)$ can induce negative correlation.

An estimator based on

$$
\frac{h(U)+h(1-U)}{2}
$$

may have lower variance than averaging two independent evaluations. The benefit depends on the structure of $h$; antithetic sampling is not universally superior.
$m09_L45_antithetic$,
180,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'control-variate','application','Control variates',
$m09_L45_control_variate$
Suppose $Y$ estimates the target and $C$ is correlated with $Y$ but has known mean $E[C]=\mu_C$. Consider

$$
Y^*=Y-b(C-\mu_C).
$$

Then $E[Y^*]=E[Y]$ for any fixed $b$. Choosing $b$ well can substantially reduce variance.

The technique demonstrates a general principle: known theoretical information can be used to make simulation more efficient.
$m09_L45_control_variate$,
190,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'seed-reproducibility','application','Seeds, reproducibility and independent runs',
$m09_L45_seed_reproducibility$
A reproducible simulation report should record the software environment, pseudo-random generator when relevant, seed, number of replications and algorithm.

A seed should support auditability, not encourage repeatedly changing the seed until a desirable result appears. For sensitivity work, use several deliberately chosen independent streams or seeds and report whether substantive conclusions change.
$m09_L45_seed_reproducibility$,
200,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'design-study','application','Designing a simulation study before coding',
$m09_L45_design_study$
Write a simulation protocol with six items:

1. target quantity;
2. probability model and parameter values;
3. data-generating algorithm;
4. statistic recorded per replication;
5. number of replications and precision target;
6. validation checks against theory or limiting cases.

This separates scientific or mathematical design from software implementation and makes debugging much easier.
$m09_L45_design_study$,
210,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'worked-probability','worked_example','Worked example: estimating a tail probability',
$m09_L45_worked_probability$
Suppose $X\sim\operatorname{Gamma}(3,1)$ and the target is $P(X>6)$. Simulate $X_1,\ldots,X_M$ and define

$$
Y_m=I(X_m>6).
$$

Then

$$
\widehat p=\bar Y,
\qquad
\widehat{\operatorname{MCSE}}
=
\sqrt{\frac{\widehat p(1-\widehat p)}{M}}.
$$

A complete answer reports both $\widehat p$ and its MCSE, not only the simulated proportion.
$m09_L45_worked_probability$,
220,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'mastery','mastery_check','Mastery check: Monte Carlo reasoning',
$m09_L45_mastery$
A learner is ready to move on when they can:

- express a probability as an expectation of an indicator;
- construct a Monte Carlo estimator for $E[h(X)]$;
- derive or estimate its Monte Carlo standard error;
- explain the $M^{-1/2}$ accuracy rate;
- distinguish simulation error from model or sampling uncertainty;
- specify a reproducible simulation protocol before writing code.
$m09_L45_mastery$,
230,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'orientation','orientation','From probability model to executable experiment',
$m09_L46_orientation$
This lesson turns mathematical probability models into reproducible computational experiments in both R and Python.

![Parallel simulation workflow in R and Python](/academic/stat-ug-101/m09/r-python-simulation-pipeline.svg)

The objective is not syntax memorisation. It is to preserve the same mathematical experiment across languages: define parameters, generate random variables, compute a statistic, validate against theory, quantify Monte Carlo error and record enough information to reproduce the result.
$m09_L46_orientation$,
10,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'prerequisite','prerequisite_check','Computational prerequisite diagnostic',
$m09_L46_prerequisite$
The learner should be able to create vectors or arrays, compute means and variances, write simple functions, use conditional expressions and produce basic plots.

Before simulation, ask the learner to state the distribution and parameterisation in words. Many coding mistakes are actually parameterisation mistakes—for example, confusing exponential rate with scale or normal variance with standard deviation.
$m09_L46_prerequisite$,
20,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'rng-r','application','Random generation in R',
$m09_L46_rng_r$
R uses consistent distribution prefixes:

```r
set.seed(2026)
x_norm <- rnorm(10000, mean = 5, sd = 2)
x_bin  <- rbinom(10000, size = 20, prob = 0.3)
x_exp  <- rexp(10000, rate = 2)
```

The corresponding `d*`, `p*` and `q*` functions evaluate densities/masses, CDFs and quantiles. Always verify the argument convention in the function documentation when parameterisations differ across textbooks.
$m09_L46_rng_r$,
30,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'rng-python','application','Random generation in Python with NumPy',
$m09_L46_rng_python$
A modern NumPy workflow uses an explicit generator object:

```python
import numpy as np
rng = np.random.default_rng(2026)
x_norm = rng.normal(loc=5, scale=2, size=10_000)
x_bin  = rng.binomial(n=20, p=0.3, size=10_000)
x_exp  = rng.exponential(scale=1/2, size=10_000)
```

Notice the exponential parameterisation: NumPy requests `scale = 1/rate`. This is a mathematical issue, not merely a software detail.
$m09_L46_rng_python$,
40,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'reproducibility','theory','Reproducibility without confusing seeds with randomness',
$m09_L46_reproducibility$
A fixed seed makes a pseudo-random experiment repeatable. It does not make the simulation more accurate.

Good practice is to create the random generator once near the top of a script or notebook and pass it deliberately through the workflow. Avoid resetting the seed inside every loop iteration, because that can repeatedly regenerate the same pseudo-random sequence and destroy the intended independence structure.
$m09_L46_reproducibility$,
50,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'vectorisation','application','Vectorised simulation',
$m09_L46_vectorisation$
Probability simulations often require many independent draws. Vectorised code expresses the mathematical operation directly and is usually faster than interpreted loops.

R:

```r
u <- runif(1e6)
est <- mean(u^2)
```

Python:

```python
u = rng.uniform(size=1_000_000)
est = np.mean(u**2)
```

Vectorisation improves performance, but correctness still depends on using the right model, dimensions and statistic.
$m09_L46_vectorisation$,
60,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'bernoulli-binomial','worked_example','Simulating Bernoulli and Binomial models',
$m09_L46_bernoulli_binomial$
For $X\sim\operatorname{Bin}(n,p)$, theory gives

$$
E[X]=np,\qquad \operatorname{Var}(X)=np(1-p).
$$

A simulation check should compare the empirical mean and variance to these values.

R:
```r
x <- rbinom(200000, size = 12, prob = 0.4)
c(mean(x), var(x))
```

Python:
```python
x = rng.binomial(12, 0.4, size=200_000)
np.mean(x), np.var(x, ddof=1)
```

The comparison is a unit test of the simulation logic.
$m09_L46_bernoulli_binomial$,
70,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'continuous-models','application','Simulating continuous distributions',
$m09_L46_continuous_models$
When simulating a continuous model, validate more than one feature. A large sample should approximately reproduce theoretical moments, quantiles and probabilities.

For $X\sim N(\mu,\sigma^2)$, useful checks include

$$
\bar X\approx\mu,
\quad
s^2\approx\sigma^2,
\quad
P(|X-\mu|\le1.96\sigma)\approx0.95.
$$

Agreement on several independent summaries is more informative than a histogram that merely “looks right”.
$m09_L46_continuous_models$,
80,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'empirical-cdf','theory','The empirical distribution function',
$m09_L46_empirical_cdf$
For simulated values $X_1,\ldots,X_M$, the empirical CDF is

$$
\widehat F_M(x)=\frac1M\sum_{m=1}^M I(X_m\le x).
$$

For a known target CDF $F$, comparing $\widehat F_M(x)$ with $F(x)$ across a grid gives a direct distributional validation.

The same indicator logic used in Monte Carlo probability estimation therefore builds the entire empirical CDF.
$m09_L46_empirical_cdf$,
90,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'histogram-density','misconception','Histograms are not probability densities by default',
$m09_L46_histogram_density$
A histogram with raw counts depends on sample size and bin width. To compare it with a theoretical density, use density normalisation.

R:
```r
hist(x, probability = TRUE)
```

Python:
```python
plt.hist(x, bins=40, density=True)
```

Even then, bin choices can hide discrepancies. Pair a histogram with moment checks, CDF comparisons or quantile diagnostics.
$m09_L46_histogram_density$,
100,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'theory-validation','application','Triangulating empirical and theoretical results',
$m09_L46_theory_validation$
A strong simulation check uses several independent comparisons:

- theoretical versus empirical mean;
- theoretical versus empirical variance;
- selected theoretical versus empirical probabilities;
- quantiles or CDF values;
- distributional shape.

![Empirical-versus-theoretical validation](/academic/stat-ug-101/m09/empirical-theory-validation.svg)

If all checks disagree in the same direction, suspect parameterisation or data-generation logic before blaming Monte Carlo noise.
$m09_L46_theory_validation$,
110,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'probability-estimation','worked_example','Estimating a probability in both languages',
$m09_L46_probability_estimation$
Suppose $X\sim N(10,3^2)$ and we want $P(X>14)$.

R:
```r
set.seed(2026)
x <- rnorm(500000, 10, 3)
p_hat <- mean(x > 14)
mcse <- sqrt(p_hat * (1 - p_hat) / length(x))
```

Python:
```python
x = rng.normal(10, 3, size=500_000)
p_hat = np.mean(x > 14)
mcse = np.sqrt(p_hat * (1-p_hat) / x.size)
```

The same mathematical estimator appears in both languages.
$m09_L46_probability_estimation$,
120,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'sample-moments','application','Empirical moments as theory checks',
$m09_L46_sample_moments$
For integer $k\ge1$, the empirical raw moment is

$$
\widehat m_k=\frac1M\sum_{m=1}^M X_m^k.
$$

If theoretical moments exist, compare them with simulation. For example, if $X\sim\operatorname{Exp}(\lambda)$,

$$
E[X]=\frac1\lambda,
\qquad
E[X^2]=\frac{2}{\lambda^2}.
$$

Large discrepancies can reveal a rate/scale error immediately.
$m09_L46_sample_moments$,
130,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'lln-simulation','application','Simulating the Law of Large Numbers',
$m09_L46_lln_simulation$
Generate one long iid sequence and compute cumulative averages

$$
\bar X_n=\frac1n\sum_{i=1}^n X_i.
$$

Plotting $\bar X_n$ against $n$ illustrates stabilisation around $E[X]$. To study probability rather than one realised path, repeat the whole experiment many times and estimate

$$
P(|\bar X_n-\mu|>\varepsilon)
$$

for several $n$. This directly mirrors the WLLN statement.
$m09_L46_lln_simulation$,
140,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'clt-simulation','application','Simulating the Central Limit Theorem',
$m09_L46_clt_simulation$
To inspect the CLT, repeatedly generate samples of size $n$ and record

$$
Z=\frac{\sqrt n(\bar X_n-\mu)}{\sigma}.
$$

Repeat for several $n$. Compare the empirical distribution of $Z$ with $N(0,1)$.

For skewed parent distributions, the exercise is particularly useful: the standardised sample mean can become approximately normal even though individual observations are far from normal.
$m09_L46_clt_simulation$,
150,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'conditional-probability','worked_example','Simulation of conditional probability',
$m09_L46_conditional_probability$
To estimate $P(A\mid B)$, simulate the joint experiment and compute

$$
\widehat P(A\mid B)
=
\frac{\#(A\cap B)}{\#(B)}.
$$

This estimator is meaningful only if the denominator is sufficiently large. If $B$ is rare, Monte Carlo error can be severe even when the total simulation size is large.

This is the computational analogue of

$$
P(A\mid B)=\frac{P(A\cap B)}{P(B)}.
$$
$m09_L46_conditional_probability$,
160,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'joint-simulation','application','Joint simulation, covariance and dependence',
$m09_L46_joint_simulation$
For paired simulated observations $(X_m,Y_m)$, estimate covariance using the usual sample covariance.

A critical modelling issue is how the pair is generated. Calling two marginal random generators independently creates independence; it does not reproduce a desired dependence structure automatically.

Simulation of joint distributions must therefore encode both the marginals **and** the dependence mechanism.
$m09_L46_joint_simulation$,
170,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'transformations','application','Validating transformations and sums',
$m09_L46_transformations$
Earlier analytical results can be checked by simulation. Examples include:

- generate $X$ and compare the empirical distribution of $g(X)$ with a derived transformed density;
- generate independent $X$ and $Y$ and compare $X+Y$ with a convolution result;
- simulate a Jacobian transformation and check transformed support.

Simulation is especially valuable for catching support errors that may be hard to notice algebraically.
$m09_L46_transformations$,
180,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'loops-vs-vector','misconception','Loops are not wrong, but hidden state can be',
$m09_L46_loops_vs_vector$
A loop is often necessary when one replication contains several dependent steps. The danger is not the loop itself; it is accidental state reuse, incorrect indexing, or re-seeding.

Prefer a clear simulation function for one replication, test it carefully, then repeat it. Vectorise only when the vectorised expression preserves the intended dependence structure.
$m09_L46_loops_vs_vector$,
190,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'replicated-mc','theory','Replicating the entire Monte Carlo experiment',
$m09_L46_replicated_mc$
One way to study the reliability of a Monte Carlo estimator is to repeat the **whole** simulation experiment $R$ times. This produces estimates

$$
\widehat\theta^{(1)},\ldots,\widehat\theta^{(R)}.
$$

Their empirical spread can be compared with the predicted MCSE. This is a powerful teaching device because it separates randomness within one Monte Carlo run from variability across independent Monte Carlo runs.
$m09_L46_replicated_mc$,
200,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'unit-tests','application','Theory-based unit tests for probability code',
$m09_L46_unit_tests$
Useful tests include:

- simulated probabilities lie in $[0,1]$;
- categorical probabilities sum to one;
- sample means approach known expectations;
- support restrictions are never violated;
- transformations produce the expected range;
- empirical covariance is near zero when independence was intentionally generated;
- increasing Monte Carlo size usually reduces error at the expected scale.

Mathematical invariants make excellent software tests.
$m09_L46_unit_tests$,
210,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'debugging','misconception','Common simulation bugs',
$m09_L46_debugging$
Frequent failures include:

- using `sd` where a variance is required or vice versa;
- rate/scale confusion;
- using `<` instead of `<=` in a discrete boundary when exact inclusion matters;
- dividing by total simulations instead of simulations satisfying a conditioning event;
- resetting the seed inside a loop;
- comparing counts with a density curve;
- mistaking Monte Carlo variability for evidence that theory is wrong.

Debug from the mathematical specification outward.
$m09_L46_debugging$,
220,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'reporting','application','A reproducible simulation report',
$m09_L46_reporting$
A concise report should state:

1. model and parameterisation;
2. target quantity;
3. simulation algorithm;
4. random seed and software environment;
5. number of replications;
6. estimate and MCSE;
7. theoretical or diagnostic validation;
8. limitations.

A code listing alone is not a probability argument. The mathematics and interpretation must remain visible.
$m09_L46_reporting$,
230,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'parallel-code','worked_example','One experiment, parallel R and Python implementations',
$m09_L46_parallel_code$
Target: estimate $E[X^2]$ for $X\sim U(0,1)$.

R:
```r
set.seed(2026)
x <- runif(200000)
y <- x^2
c(est = mean(y), mcse = sd(y)/sqrt(length(y)))
```

Python:
```python
rng = np.random.default_rng(2026)
x = rng.uniform(size=200_000)
y = x**2
est = np.mean(y)
mcse = np.std(y, ddof=1) / np.sqrt(y.size)
```

Both should approach the theoretical value $1/3$. Exact simulated numbers need not match across languages because their random-number algorithms differ.
$m09_L46_parallel_code$,
240,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'mastery','mastery_check','Mastery check: computational probability',
$m09_L46_mastery$
Mastery requires more than obtaining plausible output. The learner should be able to implement the same probability experiment in R and Python, validate results against theory, calculate MCSE, diagnose parameterisation and seeding errors, and explain why the simulation estimates the stated mathematical target.
$m09_L46_mastery$,
250,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'orientation','orientation','Probability modelling is a chain of defensible choices',
$m09_L47_orientation$
A probability model is not selected because a named distribution resembles the context. It is built from assumptions about the data-generating mechanism, dependence, support and relevant time or exposure scale.

![Probability modelling and validation workflow](/academic/stat-ug-101/m09/modelling-synthesis-workflow.svg)

Each case study will follow the same discipline: define the target, state assumptions, choose a model, derive or simulate consequences, validate against theory or data summaries, test sensitivity and communicate limitations.
$m09_L47_orientation$,
10,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'prerequisite','prerequisite_check','Modelling prerequisite diagnostic',
$m09_L47_prerequisite$
The learner should recognise Bernoulli/Binomial, Poisson, Exponential, Normal, Gamma and basic joint models, and should understand conditional probability, expectation, variance and independence.

Diagnostic: for each proposed model, ask what physical or logical assumption creates it. If the answer is only “because the histogram looks like that”, the modelling justification is incomplete.
$m09_L47_prerequisite$,
20,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case1-context','application','Case study 1: service arrivals',
$m09_L47_case1_context$
Suppose requests arrive to a support desk over time. A basic model assumes events occur independently over disjoint short intervals at an approximately constant rate $\lambda$.

Then the count in an interval of length $t$ can be modelled as

$$
N(t)\sim\operatorname{Poisson}(\lambda t).
$$

Under the corresponding Poisson-process model, inter-arrival times are exponential with rate $\lambda$.
$m09_L47_case1_context$,
30,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case1-assumptions','theory','What the Poisson assumptions really say',
$m09_L47_case1_assumptions$
A Poisson count model encodes more than non-negative integer support. It implies

$$
E[N(t)]=\operatorname{Var}(N(t))=\lambda t.
$$

It also rests on a stable rate and an independence structure. Strong daily cycles, bursts, self-excitation or capacity effects can violate these assumptions.

Checking mean–variance behaviour and rate stability is therefore part of model validation.
$m09_L47_case1_assumptions$,
40,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case1-probability','worked_example','Service-arrival probability calculation',
$m09_L47_case1_probability$
If the desk receives an average of $6$ requests per hour and the Poisson model is accepted, then for a 30-minute interval

$$
N\sim\operatorname{Poisson}(3).
$$

The probability of at least five requests is

$$
P(N\ge5)=1-\sum_{k=0}^{4}e^{-3}\frac{3^k}{k!}.
$$

A simulation can estimate the same quantity and provide a check on the analytic calculation.
$m09_L47_case1_probability$,
50,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case1-waiting','application','Inter-arrival times and memorylessness',
$m09_L47_case1_waiting$
If arrivals follow a homogeneous Poisson process, the waiting time $T$ to the next arrival satisfies

$$
T\sim\operatorname{Exp}(\lambda).
$$

The memoryless property gives

$$
P(T>s+t\mid T>s)=P(T>t).
$$

This is a strong structural assumption. In a real service process, elapsed time may contain information if the arrival rate changes over time.
$m09_L47_case1_waiting$,
60,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case1-simulation','application','Simulating the arrival model',
$m09_L47_case1_simulation$
Two equivalent simulation routes can be compared:

- generate Poisson counts directly for fixed intervals;
- generate exponential inter-arrival times and accumulate them.

Agreement between these routes is a useful model-internal validation. Disagreement usually indicates inconsistent units or parameterisation rather than a failure of probability theory.
$m09_L47_case1_simulation$,
70,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case2-context','application','Case study 2: component reliability',
$m09_L47_case2_context$
Suppose each component functions for a mission with probability $p$. Under independent and identical component behaviour, the number functioning among $n$ components is

$$
X\sim\operatorname{Bin}(n,p).
$$

Reliability questions often concern the probability that a system functions, which may depend on whether components are arranged in series, parallel or a more complex network.
$m09_L47_case2_context$,
80,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'series-system','derivation','Series-system reliability',
$m09_L47_series_system$
A series system works only if all $n$ components work. Under independence,

$$
P(\text{system works})=p^n.
$$

If component reliabilities differ,

$$
P(\text{system works})=\prod_{i=1}^n p_i.
$$

The multiplication is justified by independence. Without it, multiplying marginal probabilities is generally invalid.
$m09_L47_series_system$,
90,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'parallel-system','derivation','Parallel-system reliability',
$m09_L47_parallel_system$
A parallel system works if at least one component works. With independent identical components,

$$
P(\text{system works})
=1-P(\text{all fail})
=1-(1-p)^n.
$$

Working through the complement often produces a much simpler calculation than enumerating every successful configuration.
$m09_L47_parallel_system$,
100,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'dependence-reliability','misconception','Common-cause failure breaks naive independence',
$m09_L47_dependence_reliability$
Components exposed to the same temperature, power source or manufacturing defect can fail together. Then independence can be unrealistic.

A model that assumes independence may substantially overstate the reliability benefit of redundancy. Sensitivity analysis should therefore compare the independence model with plausible dependent scenarios when common causes matter.
$m09_L47_dependence_reliability$,
110,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case3-context','application','Case study 3: diagnostic testing and Bayes',
$m09_L47_case3_context$
Let $D$ denote disease, $+$ a positive test, sensitivity $P(+\mid D)$ and specificity $P(-\mid D^c)$.

The probability a person actually has the disease after a positive result is

$$
P(D\mid +)
=
\frac{P(+\mid D)P(D)}{P(+\mid D)P(D)+P(+\mid D^c)P(D^c)}.
$$

The prevalence $P(D)$ is essential. Sensitivity and specificity alone do not determine the positive predictive value.
$m09_L47_case3_context$,
120,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'base-rate','worked_example','Base-rate effect in a screening programme',
$m09_L47_base_rate$
Suppose prevalence is $1\%$, sensitivity is $95\%$ and specificity is $90\%$. Then

$$
P(D\mid +)
=
\frac{0.95(0.01)}{0.95(0.01)+0.10(0.99)}
\approx0.0876.
$$

Despite high sensitivity, most positive tests are false positives because disease is rare and the non-diseased group is much larger.
$m09_L47_base_rate$,
130,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'screening-simulation','application','Simulating a screening cohort',
$m09_L47_screening_simulation$
A simulation can make the Bayes calculation tangible:

1. generate disease status using the prevalence;
2. generate test results conditionally using sensitivity and specificity;
3. count true positives, false positives, true negatives and false negatives;
4. compute empirical predictive values.

The simulated two-by-two table should approach the theoretical Bayes probabilities as cohort size grows.
$m09_L47_screening_simulation$,
140,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case4-context','application','Case study 4: aggregate insurance loss',
$m09_L47_case4_context$
Let $N$ be the number of claims and $Y_1,Y_2,\ldots$ claim severities. Aggregate loss is

$$
S=\sum_{i=1}^{N}Y_i,
$$

with $S=0$ when $N=0$.

This is a random sum: both the number of terms and their values are random. It combines count distributions, continuous severity distributions, conditional expectation and simulation.
$m09_L47_case4_context$,
150,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'compound-expectation','derivation','Expectation of a random sum',
$m09_L47_compound_expectation$
Assume $N$ is independent of iid severities with $E[Y_i]=\mu_Y$ and suitable integrability. Conditional on $N$,

$$
E[S\mid N]=N\mu_Y.
$$

Therefore the law of total expectation gives

$$
E[S]=E[N]\mu_Y.
$$

This is an elegant example of conditional expectation turning a complicated random sum into a simple calculation.
$m09_L47_compound_expectation$,
160,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'compound-variance','derivation','Variance of a random sum',
$m09_L47_compound_variance$
If $\operatorname{Var}(Y_i)=\sigma_Y^2$, then

$$
\operatorname{Var}(S\mid N)=N\sigma_Y^2.
$$

Using total variance,

$$
\operatorname{Var}(S)
=E[N]\sigma_Y^2+\operatorname{Var}(N)\mu_Y^2.
$$

The first term is severity variability within a fixed claim count; the second is variability caused by the random claim count.
$m09_L47_compound_variance$,
170,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'aggregate-simulation','application','Simulating aggregate loss',
$m09_L47_aggregate_simulation$
For each replication:

1. generate a claim count $N$;
2. if $N>0$, generate $N$ severities;
3. sum the severities to obtain $S$;
4. record whether $S$ exceeds risk thresholds.

This nested simulation structure is a good example where a loop or a carefully designed vectorised strategy may be clearer than forcing a single-line implementation.
$m09_L47_aggregate_simulation$,
180,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case5-context','application','Case study 5: conversion experiments',
$m09_L47_case5_context$
Suppose each visitor converts independently with probability $p$. For $n$ visitors,

$$
X\sim\operatorname{Bin}(n,p),
\qquad
\widehat p=X/n.
$$

Probability questions may concern the chance of exceeding a target number of conversions, the variability of the observed conversion rate, or how large $n$ must be for a desired stability.
$m09_L47_case5_context$,
190,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'case5-normal','application','Normal approximation for large conversion counts',
$m09_L47_case5_normal$
When $np$ and $n(1-p)$ are sufficiently large, the Binomial distribution can often be approximated by a normal distribution with mean $np$ and variance $np(1-p)$.

For count probabilities, use continuity correction. For the sample proportion, the CLT motivates approximately

$$
\widehat p\approx N\left(p,\frac{p(1-p)}{n}\right).
$$

The approximation should be checked against exact computation when feasible.
$m09_L47_case5_normal$,
200,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'validation-triangulation','theory','Validation by analytic, simulated and limiting checks',
$m09_L47_validation_triangulation$
A defensible model should survive more than one kind of check.

![Triangulating model validation](/academic/stat-ug-101/m09/empirical-theory-validation.svg)

Use three complementary sources of evidence:

- **analytic:** moments, exact probabilities or identities;
- **simulation:** empirical probabilities and distributions;
- **limiting/special cases:** behaviour when parameters approach simple boundaries.

Agreement across these checks greatly reduces the chance of a hidden derivation or coding error.
$m09_L47_validation_triangulation$,
210,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'sensitivity','application','Sensitivity analysis',
$m09_L47_sensitivity$
A probability model rarely has perfectly known parameters. Recompute the main target over a plausible range of assumptions.

Examples:

- arrival rate $\lambda$ varies by time of day;
- component reliability $p$ is uncertain;
- screening prevalence changes between populations;
- severity distribution has a heavier tail.

A conclusion that changes dramatically under small plausible perturbations should be reported as fragile.
$m09_L47_sensitivity$,
220,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'misspecification','misconception','A precise answer can come from a poor model',
$m09_L47_misspecification$
Large Monte Carlo size can make simulation error tiny while leaving model error untouched. A result such as

$$
0.17342\pm0.00018
$$

may be computationally precise but substantively misleading if the independence or distributional assumptions are wrong.

Precision is not the same as validity.
$m09_L47_misspecification$,
230,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'communication','application','Label the epistemic status of an answer',
$m09_L47_communication$
Probability solutions should distinguish among:

- exact analytic result;
- inequality bound;
- asymptotic approximation;
- numerical integration;
- Monte Carlo estimate.

Each has a different type of uncertainty or limitation. Clear labelling is part of mathematical communication, not optional presentation polish.
$m09_L47_communication$,
240,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'integrated-case','worked_example','Integrated case: staffing under uncertain demand',
$m09_L47_integrated_case$
A service receives requests according to a Poisson model with rate $\lambda=8$ per hour. A one-hour staffing plan can handle at most 12 requests without delay.

Analytic route:

$$
P(N>12)=1-P(N\le12),\qquad N\sim\operatorname{Poisson}(8).
$$

Simulation route: generate many Poisson(8) counts and estimate the exceedance proportion with MCSE.

Sensitivity route: repeat for $\lambda\in\{7,8,9,10\}$. The modelling conclusion should report how exceedance risk changes with demand rate.
$m09_L47_integrated_case$,
250,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'model-audit','application','Model audit checklist',
$m09_L47_model_audit$
Before accepting a case-study solution, ask:

1. What is random?
2. What is conditioned on or treated as fixed?
3. What support is possible?
4. Where is independence used?
5. Which parameterisation is used?
6. Is the result exact, approximate or simulated?
7. What assumptions are most vulnerable?
8. What check could falsify the implementation?

This checklist should become automatic by the end of the module.
$m09_L47_model_audit$,
260,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'mastery','mastery_check','Mastery check: probability modelling',
$m09_L47_mastery$
Mastery means the learner can move from context to random variables, justify a distributional model, derive key quantities, simulate when useful, validate the implementation, conduct sensitivity analysis and explain the model’s limitations without hiding behind computational output.
$m09_L47_mastery$,
270,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'orientation','orientation','The final task: defend the mathematics',
$m09_L48_orientation$
The final lesson is not another topic. It is a structured synthesis of the whole course.

![Course synthesis and viva defence map](/academic/stat-ug-101/m09/viva-defence-map.svg)

In a viva, a correct final formula is not enough. The learner must be able to define objects precisely, state assumptions, explain why a step is valid, produce counterexamples when an implication fails, and connect analytic and computational evidence.
$m09_L48_orientation$,
10,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'course-map','application','The course as one connected system',
$m09_L48_course_map$
The course can be viewed as a chain:

1. probability axioms define coherent uncertainty;
2. conditioning updates information;
3. random variables encode outcomes numerically;
4. distributions describe their laws;
5. expectation and variance summarise them;
6. joint laws encode dependence;
7. transformations derive new laws;
8. inequalities and convergence control limiting behaviour;
9. LLN and CLT explain stability and fluctuation;
10. simulation validates, approximates and explores models.

A strong viva answer moves between these levels fluently.
$m09_L48_course_map$,
20,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'definition-defence','theory','Definition defence protocol',
$m09_L48_definition_defence$
For any definition, answer four questions:

- What are the mathematical objects involved?
- What conditions must hold?
- What does the definition assert?
- What is a nearby statement that is **not** equivalent?

Example: independence of $X$ and $Y$ is a property of their joint distribution, not merely the statement $\operatorname{Cov}(X,Y)=0$.
$m09_L48_definition_defence$,
30,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'axioms-defence','application','Defending the probability axioms',
$m09_L48_axioms_defence$
Be prepared to state the three Kolmogorov axioms and derive consequences such as

$$
P(\varnothing)=0,
\qquad
P(A^c)=1-P(A),
\qquad
A\subseteq B\Rightarrow P(A)\le P(B).
$$

A viva examiner may ask which steps use countable additivity and which only use finite consequences. The goal is to explain structure, not recite slogans.
$m09_L48_axioms_defence$,
40,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'conditioning-defence','application','Defending conditional probability and Bayes',
$m09_L48_conditioning_defence$
Starting from

$$
P(A\mid B)=\frac{P(A\cap B)}{P(B)},\qquad P(B)>0,
$$

be able to derive the multiplication rule, law of total probability and Bayes theorem.

Then explain conceptually why $P(A\mid B)$ and $P(B\mid A)$ are generally different. A numerical base-rate example is often the clearest defence.
$m09_L48_conditioning_defence$,
50,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'rv-defence','application','Defending random variables and distributions',
$m09_L48_rv_defence$
A random variable is a measurable numerical function of the underlying outcome, while its distribution describes probabilities assigned to numerical sets.

At undergraduate level, the practical distinction is:

- the random variable is the mapping;
- the PMF/PDF/CDF describes its law;
- the same distribution can arise from different underlying experiments.

Be ready to explain why a PDF value is not itself a probability for a continuous variable.
$m09_L48_rv_defence$,
60,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'expectation-defence','application','Defending expectation',
$m09_L48_expectation_defence$
Expectation is a probability-weighted average, but a strong answer goes beyond that phrase.

For discrete $X$,

$$
E[g(X)]=\sum_x g(x)p_X(x),
$$

and for continuous $X$,

$$
E[g(X)]=\int g(x)f_X(x)\,dx,
$$

when the relevant expectation exists.

Linearity does **not** require independence. Independence becomes relevant when factorising expectations such as $E[XY]=E[X]E[Y]$.
$m09_L48_expectation_defence$,
70,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'variance-defence','derivation','Defending the variance identity',
$m09_L48_variance_defence$
Start with

$$
\operatorname{Var}(X)=E[(X-\mu)^2],\qquad \mu=E[X].
$$

Expand:

$$
E[X^2-2\mu X+\mu^2]
=E[X^2]-2\mu E[X]+\mu^2
=E[X^2]-\mu^2.
$$

Therefore

$$
\operatorname{Var}(X)=E[X^2]-E[X]^2.
$$

Be able to state why this identity can be numerically convenient but conceptually variance is still squared deviation from the mean.
$m09_L48_variance_defence$,
80,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'joint-defence','application','Defending dependence claims',
$m09_L48_joint_defence$
For discrete variables, independence requires

$$
p_{X,Y}(x,y)=p_X(x)p_Y(y)
$$

for all relevant pairs. For continuous variables, factorisation of the joint density on an appropriate product support provides the analogous criterion.

A common viva trap is to infer independence from zero covariance. Prepare a counterexample such as $X\sim U(-1,1)$ and $Y=X^2$: covariance is zero by symmetry, but $Y$ is completely determined by $X$.
$m09_L48_joint_defence$,
90,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'transformation-defence','application','Defending transformation methods',
$m09_L48_transformation_defence$
For a one-to-one continuous transformation $Y=g(X)$, the transformed density can be written using the inverse map:

$$
f_Y(y)=f_X(g^{-1}(y))\left|\frac{d}{dy}g^{-1}(y)\right|.
$$

For non-monotone transformations, sum contributions from all valid inverse branches. In several dimensions, the absolute Jacobian determinant accounts for local volume scaling.

A viva answer should always mention transformed support.
$m09_L48_transformation_defence$,
100,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'inequality-defence','application','Defending Markov, Chebyshev and Jensen',
$m09_L48_inequality_defence$
Know the logical roles:

- Markov converts a non-negative expectation into a tail bound;
- Chebyshev applies Markov to squared deviation and uses variance;
- Jensen compares a convex function of an expectation with the expectation of the convex function.

A good defence includes assumptions. For example, Markov requires a non-negative random variable; Jensen requires convexity and relevant integrability.
$m09_L48_inequality_defence$,
110,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'convergence-defence','application','Defending modes of convergence',
$m09_L48_convergence_defence$
Be able to state the hierarchy without inventing converses:

$$
X_n\xrightarrow{a.s.}X
\Rightarrow
X_n\xrightarrow{P}X
\Rightarrow
X_n\xrightarrow{d}X.
$$

Mean-square convergence also implies convergence in probability.

The reverse implications generally fail. A strong viva answer gives at least one counterexample or explains why a stronger mode contains more pathwise or metric information.
$m09_L48_convergence_defence$,
120,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'lln-clt-defence','application','Defending the difference between LLN and CLT',
$m09_L48_lln_clt_defence$
The LLN addresses **where** the sample mean goes:

$$
\bar X_n\to\mu.
$$

The CLT addresses the **shape and scale of fluctuations** around that limit:

$$
\frac{\sqrt n(\bar X_n-\mu)}{\sigma}
\xrightarrow{d}N(0,1).
$$

The CLT does not say the raw observations become normal, and the LLN does not describe the finite-sample distribution of the error.
$m09_L48_lln_clt_defence$,
130,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'simulation-defence','application','Defending simulation as mathematics',
$m09_L48_simulation_defence$
A simulation answer should identify the theoretical estimand. If

$$
\theta=E[h(X)],
$$

then the Monte Carlo estimator is an average of iid copies of $h(X)$. LLN explains consistency and CLT explains approximate Monte Carlo error.

This turns simulation from “computer experimentation” into a probability argument with an estimand, estimator and uncertainty calculation.
$m09_L48_simulation_defence$,
140,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'proof-framework','theory','A five-step proof-defence framework',
$m09_L48_proof_framework$
When asked to prove or defend a result:

1. state assumptions explicitly;
2. state the target statement;
3. identify the key theorem or algebraic identity;
4. justify each transformation;
5. state exactly what has been established.

If a proof uses independence, positivity, finite variance or differentiability, say where that assumption enters. Examiners often probe the assumptions rather than the algebra.
$m09_L48_proof_framework$,
150,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'proof-total-expectation','proof','Proof defence: law of total expectation',
$m09_L48_proof_total_expectation$
For a discrete conditioning variable $Y$,

$$
E[X]
=
\sum_y E[X\mid Y=y]P(Y=y).
$$

To defend it, expand the conditional expectation:

$$
\sum_y\left(\sum_x xP(X=x\mid Y=y)\right)P(Y=y)
=
\sum_x x\sum_yP(X=x,Y=y)
=
\sum_xxP(X=x).
$$

The proof is essentially marginalisation written inside an expectation.
$m09_L48_proof_total_expectation$,
160,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'proof-total-variance','proof','Proof defence: law of total variance',
$m09_L48_proof_total_variance$
Write

$$
X-E[X]
=
\{X-E[X\mid Y]\}+\{E[X\mid Y]-E[X]\}.
$$

Square and take expectations. The cross term vanishes because

$$
E[X-E[X\mid Y]\mid Y]=0.
$$

Hence

$$
\operatorname{Var}(X)
=
E[\operatorname{Var}(X\mid Y)]
+
\operatorname{Var}(E[X\mid Y]).
$$

In a viva, explain the two terms as within-group and between-group variability.
$m09_L48_proof_total_variance$,
170,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'proof-wlln','proof','Proof defence: finite-variance WLLN',
$m09_L48_proof_wlln$
For iid variables with mean $\mu$ and variance $\sigma^2<\infty$,

$$
E[\bar X_n]=\mu,
\qquad
\operatorname{Var}(\bar X_n)=\frac{\sigma^2}{n}.
$$

Chebyshev gives

$$
P(|\bar X_n-\mu|\ge\varepsilon)
\le
\frac{\sigma^2}{n\varepsilon^2}
\to0.
$$

Therefore $\bar X_n\xrightarrow{P}\mu$. State clearly that this is one standard finite-variance version of the WLLN, not the most general theorem possible.
$m09_L48_proof_wlln$,
180,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'proof-change-variable','proof','Proof defence: why a Jacobian appears',
$m09_L48_proof_change_variable$
A change of variables must preserve probability. For a small region, the transformation scales area or volume approximately by the absolute determinant of its derivative matrix.

Thus if $(U,V)=T(X,Y)$ and the inverse transformation is smooth and one-to-one locally,

$$
f_{U,V}(u,v)
=
f_{X,Y}(x(u,v),y(u,v))
\left|\det\frac{\partial(x,y)}{\partial(u,v)}\right|.
$$

The determinant is a local volume-scaling factor, not a decorative formula.
$m09_L48_proof_change_variable$,
190,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'counterexample-bank','application','Counterexample bank for common false implications',
$m09_L48_counterexample_bank$
Prepare a small bank of examples:

- zero covariance does not imply independence: $Y=X^2$ with symmetric $X$;
- convergence in distribution does not imply convergence in probability on the same probability space;
- a PDF can exceed 1 while still integrating to 1;
- pairwise independence does not always imply mutual independence;
- equal means and variances do not imply equal distributions.

Counterexamples demonstrate conceptual control more effectively than memorised warnings.
$m09_L48_counterexample_bank$,
200,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'oral-levels','application','Four levels of oral questioning',
$m09_L48_oral_levels$
Viva questions often progress through four levels:

1. **definition:** “What is covariance?”
2. **derivation:** “Why is $\operatorname{Cov}(aX+b,cY+d)=ac\operatorname{Cov}(X,Y)$?”
3. **interpretation:** “What does zero covariance tell you?”
4. **challenge:** “Give a dependent pair with zero covariance.”

Practice moving through all four levels without changing notation or assumptions mid-answer.
$m09_L48_oral_levels$,
210,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'modelling-defence','application','Defending a model choice',
$m09_L48_modelling_defence$
A modelling defence should answer:

- Why is this distribution plausible mechanistically?
- What assumptions create the model?
- What quantities does the model imply?
- How would you check those implications?
- Which assumption is most vulnerable?
- What alternative model would you consider if it fails?

“Because the data look approximately normal” is rarely a complete defence.
$m09_L48_modelling_defence$,
220,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'computational-defence','application','Defending computational evidence',
$m09_L48_computational_defence$
When showing simulation output, be ready to explain:

- the exact target quantity;
- how one replication is generated;
- why averaging replications estimates the target;
- the number of replications;
- Monte Carlo standard error;
- seed and reproducibility;
- theoretical validation checks.

If the result changes materially across reasonable seeds, the simulation size may be inadequate or the estimator may have high variance.
$m09_L48_computational_defence$,
230,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'whiteboard-protocol','application','Whiteboard protocol for an unseen problem',
$m09_L48_whiteboard_protocol$
Use a disciplined layout:

1. define random variables;
2. write support;
3. state assumptions;
4. identify target probability/expectation/distribution;
5. choose exact, bound, asymptotic or simulation route;
6. calculate;
7. perform a range/unit/limiting check;
8. interpret.

This protocol reduces formula hunting and makes reasoning visible to an examiner.
$m09_L48_whiteboard_protocol$,
240,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'rapid-viva','application','Ten rapid-fire viva prompts',
$m09_L48_rapid_viva$
Answer each in under 60 seconds:

1. Why is a CDF always non-decreasing?
2. When can a density exceed 1?
3. Why does independence imply zero covariance when moments exist?
4. What does the Jacobian determinant measure?
5. Why does linearity of expectation not need independence?
6. What does Chebyshev control?
7. WLLN versus SLLN?
8. LLN versus CLT?
9. Why use continuity correction?
10. What does Monte Carlo standard error measure?

After each answer, add one assumption or counterexample.
$m09_L48_rapid_viva$,
250,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'deep-viva','application','Ten deeper viva prompts',
$m09_L48_deep_viva$
1. Derive total variance and interpret its terms.
2. Construct dependent variables with zero covariance.
3. Explain why a non-monotone transformation needs multiple inverse branches.
4. Derive convolution limits from support geometry.
5. Explain when an MGF argument is invalid.
6. Give an implication between convergence modes and discuss the converse.
7. Prove a finite-variance WLLN.
8. Explain why normal approximation can fail in a skewed tail.
9. Design a simulation to validate a derived density.
10. Defend or reject a Poisson model for bursty arrivals.

These prompts test integration rather than recall.
$m09_L48_deep_viva$,
260,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'synthesis-problem-1','worked_example','Synthesis problem 1: random sum and approximation',
$m09_L48_synthesis_problem_1$
Let $N\sim\operatorname{Poisson}(\lambda)$ and, independently, $Y_i$ be iid claim severities with mean $\mu$ and variance $\sigma^2$. Define

$$
S=\sum_{i=1}^{N}Y_i.
$$

Defend the following chain:

$$
E[S]=\lambda\mu,
$$

and because $\operatorname{Var}(N)=\lambda$,

$$
\operatorname{Var}(S)=\lambda\sigma^2+\lambda\mu^2
=\lambda E[Y^2].
$$

Then explain how simulation could estimate $P(S>c)$ and when a normal approximation to $S$ might be investigated.
$m09_L48_synthesis_problem_1$,
270,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'synthesis-problem-2','worked_example','Synthesis problem 2: transformed sample mean',
$m09_L48_synthesis_problem_2$
Let $X_1,\ldots,X_n$ be iid positive variables with mean $\mu>0$ and variance $\sigma^2<\infty$. The WLLN gives

$$
\bar X_n\xrightarrow{P}\mu.
$$

By continuity of $g(x)=\log x$ at $\mu$,

$$
\log\bar X_n\xrightarrow{P}\log\mu.
$$

A deeper extension uses the CLT and a local linear approximation to motivate

$$
\sqrt n(\log\bar X_n-\log\mu)
\approx
N\left(0,\frac{\sigma^2}{\mu^2}\right).
$$

The learner should identify which parts are established earlier in the course and which step introduces a new asymptotic approximation idea.
$m09_L48_synthesis_problem_2$,
280,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'readiness-rubric','application','Final readiness rubric',
$m09_L48_readiness_rubric$
Rate each area from 0–3:

- definitions and notation;
- exact probability calculation;
- expectation/variance derivations;
- joint distributions and dependence;
- transformations and convolution;
- inequalities and convergence;
- LLN/CLT/approximations;
- simulation and reproducibility;
- modelling assumptions;
- oral proof defence.

A score of 3 means the learner can explain, derive, apply and challenge the concept without prompts. Use low-scoring areas to plan targeted revision rather than repeating the whole course.
$m09_L48_readiness_rubric$,
290,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'mastery','mastery_check','Final mastery standard for STAT-UG-101',
$m09_L48_mastery$
Course mastery means the learner can do three things simultaneously:

1. **calculate correctly** using probability theory;
2. **justify why the calculation is valid**, including assumptions and support;
3. **defend the conclusion**, including limitations, approximations, counterexamples and computational checks.

The final viva should therefore sample the whole reasoning chain rather than reward formula recall. A learner who can define, derive, model, simulate, validate and explain has completed the intended intellectual progression of STAT-UG-101.
$m09_L48_mastery$,
300,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

delete from public.academic_teaching_intelligence
where lesson_id in (
      '55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,
      '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,
      '6766f737-b08b-4535-b895-c88c432c8981'::uuid,
      'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid
)
and title like 'M09 ·%';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'teaching_strategy','M09 · L45 · Teaching progression',
$m09_L45_ti_1$
Begin with probability as an expectation, then build Monte Carlo estimator, MCSE, convergence rate, reproducibility and variance-reduction ideas.
$m09_L45_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'explanation_variant','M09 · L45 · Explanation variants',
$m09_L45_ti_2$
Use indicator, sample-average, geometric, running-trace and inverse-transform explanations for the same simulation concepts.
$m09_L45_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'misconception','M09 · L45 · Misconception diagnostic',
$m09_L45_ti_3$
Diagnose the beliefs that more simulations fix model error, a seed improves accuracy, or a simulated proportion needs no uncertainty statement.
$m09_L45_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'diagnostic_question','M09 · L45 · Mathematical diagnostic',
$m09_L45_ti_4$
Require the learner to derive unbiasedness and variance of a Monte Carlo mean and the Bernoulli MCSE formula for a probability estimate.
$m09_L45_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'intervention_strategy','M09 · L45 · Intervention strategy',
$m09_L45_ti_5$
If simulation is treated as a black box, make the learner write the estimand and one-replication random variable before touching code.
$m09_L45_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'socratic_sequence','M09 · L45 · Socratic sequence',
$m09_L45_ti_6$
Ask: what is random, what is averaged, why does the average converge, and what determines the error scale?
$m09_L45_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'diagnostic_question','M09 · L45 · Computation diagnostic',
$m09_L45_ti_7$
Have the learner compare observed error over repeated runs with the predicted 1/sqrt(M) rate and estimate MCSE from raw simulation outputs.
$m09_L45_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'explanation_variant','M09 · L45 · Visual teaching protocol',
$m09_L45_ti_8$
Use inverse-transform and convergence visuals to connect generation mechanics with estimator behaviour.
$m09_L45_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'teaching_strategy','M09 · L45 · Workshop protocol',
$m09_L45_ti_9$
Workshop: inverse transform → probability-as-indicator → Monte Carlo mean → MCSE → precision planning → variance reduction → reproducibility.
$m09_L45_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,'mastery_criterion','M09 · L45 · Mastery criterion',
$m09_L45_ti_10$
Mastery: learner designs and defends a Monte Carlo estimator, quantifies its simulation error and distinguishes computational precision from model validity.
$m09_L45_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'teaching_strategy','M09 · L46 · Teaching progression',
$m09_L46_ti_1$
Teach R and Python in parallel around the same mathematical experiment, emphasising invariants rather than language-specific syntax.
$m09_L46_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'explanation_variant','M09 · L46 · Explanation variants',
$m09_L46_ti_2$
Offer vectorised, function-based, empirical-CDF, moment-check and replicated-experiment views of simulation validation.
$m09_L46_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'misconception','M09 · L46 · Misconception diagnostic',
$m09_L46_ti_3$
Diagnose rate/scale confusion, reseeding inside loops, raw-count histograms versus densities and accidental independence in joint simulation.
$m09_L46_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'diagnostic_question','M09 · L46 · Mathematical diagnostic',
$m09_L46_ti_4$
Ask for theoretical mean, variance and one probability before code; then require the simulated results to reproduce them within Monte Carlo tolerance.
$m09_L46_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'intervention_strategy','M09 · L46 · Intervention strategy',
$m09_L46_ti_5$
When code appears wrong, debug model specification, dimensions and parameterisation before optimising or rewriting syntax.
$m09_L46_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'socratic_sequence','M09 · L46 · Socratic sequence',
$m09_L46_ti_6$
Ask what one row or one replication represents, then how repeating it constructs the estimator.
$m09_L46_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'diagnostic_question','M09 · L46 · Computation diagnostic',
$m09_L46_ti_7$
Require one R and one Python implementation of the same experiment plus an MCSE and at least two independent theory checks.
$m09_L46_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'explanation_variant','M09 · L46 · Visual teaching protocol',
$m09_L46_ti_8$
Use the R/Python pipeline and empirical-versus-theoretical validation visuals as recurring audit maps.
$m09_L46_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'teaching_strategy','M09 · L46 · Workshop protocol',
$m09_L46_ti_9$
Workshop: RNG setup → vectorised sampling → probability estimate → moment checks → CDF/plot checks → CLT/LLN simulation → reproducible report.
$m09_L46_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,'mastery_criterion','M09 · L46 · Mastery criterion',
$m09_L46_ti_10$
Mastery: learner writes reproducible R/Python probability simulations whose mathematical target, validation and uncertainty are explicit.
$m09_L46_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'teaching_strategy','M09 · L47 · Teaching progression',
$m09_L47_ti_1$
Use a fixed modelling workflow across all case studies: mechanism → assumptions → distribution → target → calculation/simulation → validation → sensitivity → limitations.
$m09_L47_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'explanation_variant','M09 · L47 · Explanation variants',
$m09_L47_ti_2$
Explain each case mechanistically, algebraically, computationally and through a failure-of-assumptions scenario.
$m09_L47_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'misconception','M09 · L47 · Misconception diagnostic',
$m09_L47_ti_3$
Diagnose distribution matching by appearance, unjustified independence and the belief that precise simulation output guarantees a valid model.
$m09_L47_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'diagnostic_question','M09 · L47 · Mathematical diagnostic',
$m09_L47_ti_4$
Require derivations for series/parallel reliability, Bayes predictive values and mean/variance of a random sum.
$m09_L47_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'intervention_strategy','M09 · L47 · Intervention strategy',
$m09_L47_ti_5$
When a learner jumps to a named distribution, ask which mechanism and assumptions produce that distribution before allowing calculation.
$m09_L47_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'socratic_sequence','M09 · L47 · Socratic sequence',
$m09_L47_ti_6$
Ask what would make the model fail and what observable consequence that failure would create.
$m09_L47_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'diagnostic_question','M09 · L47 · Computation diagnostic',
$m09_L47_ti_7$
Have the learner simulate at least one case and compare analytic moments/probabilities with empirical results and limiting cases.
$m09_L47_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'explanation_variant','M09 · L47 · Visual teaching protocol',
$m09_L47_ti_8$
Use the modelling-synthesis and validation-triangulation visuals to separate model choice from model checking.
$m09_L47_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'teaching_strategy','M09 · L47 · Workshop protocol',
$m09_L47_ti_9$
Workshop: arrivals → reliability → diagnostic Bayes → aggregate loss → conversion counts → sensitivity → model audit.
$m09_L47_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6766f737-b08b-4535-b895-c88c432c8981'::uuid,'mastery_criterion','M09 · L47 · Mastery criterion',
$m09_L47_ti_10$
Mastery: learner can build, calculate, simulate, validate and challenge a contextual probability model without confusing precision with validity.
$m09_L47_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'teaching_strategy','M09 · L48 · Teaching progression',
$m09_L48_ti_1$
Run the lesson as a sequence of short oral defences: definition, derivation, interpretation, counterexample and synthesis.
$m09_L48_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'explanation_variant','M09 · L48 · Explanation variants',
$m09_L48_ti_2$
Use course-map, proof-tree, whiteboard, counterexample and computational-defence variants to test flexible understanding.
$m09_L48_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'misconception','M09 · L48 · Misconception diagnostic',
$m09_L48_ti_3$
Diagnose formula recall without assumptions, false converses, support omissions, and inability to distinguish exact, asymptotic and simulated answers.
$m09_L48_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'diagnostic_question','M09 · L48 · Mathematical diagnostic',
$m09_L48_ti_4$
Require live derivations of variance identity, total expectation/variance, finite-variance WLLN and a change-of-variable/Jacobian argument.
$m09_L48_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'intervention_strategy','M09 · L48 · Intervention strategy',
$m09_L48_ti_5$
When an answer is memorised, perturb an assumption or parameter and ask whether the argument still works.
$m09_L48_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'socratic_sequence','M09 · L48 · Socratic sequence',
$m09_L48_ti_6$
Ask: what are you assuming, where is that assumption used, what would fail without it, and can you give a counterexample?
$m09_L48_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'diagnostic_question','M09 · L48 · Computation diagnostic',
$m09_L48_ti_7$
Require the learner to explain a simulation estimand, MCSE, reproducibility choice and theory check without reading code.
$m09_L48_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'explanation_variant','M09 · L48 · Visual teaching protocol',
$m09_L48_ti_8$
Use the viva-defence map as the capstone visual linking definitions, proofs, models, computation and challenge questions.
$m09_L48_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'teaching_strategy','M09 · L48 · Workshop protocol',
$m09_L48_ti_9$
Workshop: rapid definitions → proof defence → counterexample bank → modelling defence → computational defence → two integrated synthesis problems.
$m09_L48_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,'mastery_criterion','M09 · L48 · Mastery criterion',
$m09_L48_ti_10$
Mastery: learner can defend the full probability reasoning chain orally and adapt when assumptions, notation or context are changed.
$m09_L48_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

do $verify$
declare
  v_lessons integer; v_sections integer; v_ti integer;
  v_min_ti integer; v_max_ti integer;
  v_bad_sections integer; v_bad_ti integer; v_delivery integer;
  v_bad_section_counts integer; v_bad_rigor integer; v_bad_types integer;
begin
  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101' and m.module_key='M09' and l.lesson_number between 45 and 48;
  if v_lessons <> 4 then raise exception 'M09 expected 4 lessons, found %.',v_lessons; end if;

  select count(*) into v_sections
  from public.academic_lesson_sections
  where lesson_id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid);
  if v_sections <> 105 then raise exception 'M09 expected 105 sections, found %.',v_sections; end if;

  with expected_counts(lesson_id,n) as (values ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid,23), ('64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid,25), ('6766f737-b08b-4535-b895-c88c432c8981'::uuid,27), ('cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid,30)),
  actual_counts as (
    select lesson_id,count(*)::integer n
    from public.academic_lesson_sections
    where lesson_id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid)
    group by lesson_id
  )
  select count(*) into v_bad_section_counts
  from expected_counts e
  left join actual_counts a on a.lesson_id=e.lesson_id
  where coalesce(a.n,-1)<>e.n;
  if v_bad_section_counts <> 0 then raise exception 'M09 per-lesson section-count verification failed for % lesson(s).',v_bad_section_counts; end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid) and title like 'M09 ·%';
  if v_ti <> 40 then raise exception 'M09 expected 40 TI records, found %.',v_ti; end if;

  select min(n),max(n) into v_min_ti,v_max_ti from(
    select lesson_id,count(*) n from public.academic_teaching_intelligence
    where lesson_id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid) and title like 'M09 ·%' group by lesson_id
  )x;
  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'M09 expected 10 TI items per lesson, found range %–%.',v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_rigor from public.academic_lessons
  where id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid) and rigor_level not between 1 and 5;
  if v_bad_rigor<>0 then raise exception 'M09 contains rigor levels outside schema range 1–5.'; end if;

  select count(*) into v_bad_types
  from public.academic_lesson_sections
  where lesson_id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid)
    and section_type not in ('orientation','prerequisite_check','theory','derivation','proof','worked_example','application','misconception','mastery_check');
  if v_bad_types<>0 then raise exception 'M09 contains % section type(s) outside the validated academic_lesson_sections vocabulary.',v_bad_types; end if;

  select count(*) into v_bad_sections from public.academic_lesson_sections
  where lesson_id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid) and lifecycle_status<>'draft';
  select count(*) into v_bad_ti from public.academic_teaching_intelligence
  where lesson_id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid) and title like 'M09 ·%' and lifecycle_status<>'draft';
  select count(*) into v_delivery from public.academic_delivery_bindings
  where lesson_id in ('55282c62-f4c1-4259-bafd-3f54a129c69e'::uuid, '64eb444f-5d4e-4039-aede-a359e8bc61e1'::uuid, '6766f737-b08b-4535-b895-c88c432c8981'::uuid, 'cf713fc5-23fb-4a99-9cae-3cd42b66e815'::uuid) and enabled=true;

  if v_bad_sections<>0 or v_bad_ti<>0 then raise exception 'M09 contains non-draft authored records.'; end if;
  if v_delivery<>0 then raise exception 'M09 delivery is unexpectedly enabled.'; end if;
end;
$verify$;

commit;
