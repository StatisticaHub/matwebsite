-- MAT STAT-UG-101 M08 · Law of Large Numbers, CLT & Approximation
-- 105 scholarly sections · 50 teaching-intelligence records · 6 visuals
begin;

do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101'
    and m.module_key='M08'
    and l.id in (
      '2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,
      '6ec33874-f746-4cc9-8631-249529e01e34'::uuid,
      'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,
      '320d771e-99f9-4e3a-a828-89d133704df9'::uuid,
      '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid
    );
  if v_count <> 5 then
    raise exception 'M08 identity gate failed: expected 5 exact lesson IDs, found %.',v_count;
  end if;
end;
$identity$;

with lesson_updates(id,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,195,5,'Develop the Weak Law from variance contraction and probability bounds, then connect it to sample means, proportions and practical stability.','State and apply the WLLN correctly, prove a standard finite-variance version, and recognise when its assumptions and conclusion are appropriate.'),
('6ec33874-f746-4cc9-8631-249529e01e34'::uuid,200,5,'Build pathwise intuition for almost-sure convergence, contrast it carefully with the WLLN, and explain theorem scope without pretending to prove the full SLLN.','Interpret almost-sure convergence of sample averages, distinguish it from convergence in probability, and identify the scope and limitations of the Strong Law.'),
('cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,220,5,'Develop the CLT as a distributional theorem for scaled sums and means, with standardisation, finite-sample diagnostics and simulation-based intuition.','Use the CLT to approximate probabilities and quantiles for sums and means, distinguish it from the LLN, and assess whether a normal approximation is plausible.'),
('320d771e-99f9-4e3a-a828-89d133704df9'::uuid,210,5,'Turn the CLT into disciplined Binomial and Poisson approximations, emphasising continuity correction, tail accuracy and exact-versus-approximate checking.','Approximate discrete probabilities with normal models using correct centring, scaling and continuity correction, and know when exact computation is preferable.'),
('2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,230,5,'Integrate LLN, CLT and discrete normal approximation into a theorem-selection and approximation workflow under exam-style pressure.','Diagnose the asymptotic tool required, execute standardisation and continuity correction accurately, and communicate assumptions, approximation and interpretation clearly.')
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'orientation','orientation','Why averages stabilise',
$m08_L40_orientation$
Repeated averages often become less variable even though the individual observations remain noisy. The Weak Law of Large Numbers (WLLN) formalises this stability.

For independent identically distributed observations with finite mean $\mu$ and variance $\sigma^2$,

$$
\bar X_n\xrightarrow{P}\mu.
$$

The conclusion is **convergence in probability**: for every fixed $\varepsilon>0$, large samples make deviations larger than $\varepsilon$ increasingly unlikely.

![Weak-law concentration of the sample mean](/academic/stat-ug-101/m08/wlln-concentration.svg)
$m08_L40_orientation$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m08_L40_prerequisite$
The learner should know expectation, variance of independent sums, Chebyshev's inequality and convergence in probability.

Diagnostic: ask the learner to distinguish the statements $\operatorname{Var}(\bar X_n)\to0$ and $\bar X_n\to\mu$ numerically. The bridge between them is a probability inequality, not mere intuition.
$m08_L40_prerequisite$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'sample-mean','theory','The sample mean as a random variable',
$m08_L40_sample_mean$
For observations $X_1,\ldots,X_n$,

$$
\bar X_n=\frac1n\sum_{i=1}^nX_i.
$$

Before data are observed, $\bar X_n$ is itself random. Under iid sampling,

$$
E[\bar X_n]=\mu,
\qquad
\operatorname{Var}(\bar X_n)=\frac{\sigma^2}{n}.
$$

The mean stays fixed while the variance contracts like $1/n$.
$m08_L40_sample_mean$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'statement','theory','A standard finite-variance WLLN',
$m08_L40_statement$
Let $X_1,X_2,\ldots$ be iid with

$$
E[X_i]=\mu,
\qquad
\operatorname{Var}(X_i)=\sigma^2<\infty.
$$

Then for every $\varepsilon>0$,

$$
P(|\bar X_n-\mu|>\varepsilon)\to0.
$$

Equivalently, $\bar X_n\xrightarrow{P}\mu$.
$m08_L40_statement$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'proof','proof','Proof by Chebyshev inequality',
$m08_L40_proof$
Chebyshev gives

$$
P(|\bar X_n-\mu|\ge\varepsilon)
\le
\frac{\operatorname{Var}(\bar X_n)}{\varepsilon^2}.
$$

Under iid sampling,

$$
\operatorname{Var}(\bar X_n)=\frac{\sigma^2}{n},
$$

so

$$
P(|\bar X_n-\mu|\ge\varepsilon)
\le
\frac{\sigma^2}{n\varepsilon^2}\to0.
$$

The proof reveals the mechanism: shrinking variance forces concentration in probability.
$m08_L40_proof$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'variance-condition','theory','A more general variance criterion',
$m08_L40_variance_condition$
Identical distributions are sufficient but not logically necessary for a weak-law argument. If independent variables satisfy

$$
E[X_i]=\mu_i
$$

and

$$
\frac{1}{n^2}\sum_{i=1}^n\operatorname{Var}(X_i)\to0,
$$

then Chebyshev implies

$$
\frac1n\sum_{i=1}^n(X_i-\mu_i)\xrightarrow{P}0.
$$

This separates the variance-contraction idea from the special iid setting.
$m08_L40_variance_condition$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'bernoulli','application','Bernoulli averages become proportions',
$m08_L40_bernoulli$
For iid Bernoulli$(p)$ variables,

$$
\bar X_n=\frac{X_1+\cdots+X_n}{n}
$$

is the sample proportion $\hat p_n$. Since $E[X_i]=p$ and $\operatorname{Var}(X_i)=p(1-p)$,

$$
\hat p_n\xrightarrow{P}p.
$$

This gives a probability-theoretic foundation for relative-frequency interpretation.
$m08_L40_bernoulli$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'frequency','application','Relative frequency and long-run stability',
$m08_L40_frequency$
If an event has probability $p$ and independent repetitions produce indicators $I_1,I_2,\ldots$, then

$$
\frac1n\sum_{i=1}^n I_i
$$

is the observed fraction of occurrences. The WLLN says that for fixed tolerance $\varepsilon$,

$$
P\left(\left|\frac1n\sum I_i-p\right|>\varepsilon\right)\to0.
$$

It does not say that every finite sample proportion is close to $p$.
$m08_L40_frequency$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'noniid','theory','What independence is doing',
$m08_L40_noniid$
For independent observations,

$$
\operatorname{Var}\left(\sum_{i=1}^nX_i\right)=\sum_{i=1}^n\operatorname{Var}(X_i).
$$

Strong positive dependence can prevent variance from shrinking at the usual $1/n$ rate. For example, if $X_i=Z$ for every $i$, then $\bar X_n=Z$ for all $n$ and averaging creates no new stability.

Thus “large $n$” alone is not a theorem.
$m08_L40_noniid$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'markov-route','proof','Markov inequality as an alternative route',
$m08_L40_markov_route$
When the squared error is integrable,

$$
P(|\bar X_n-\mu|>\varepsilon)
= P((\bar X_n-\mu)^2>\varepsilon^2).
$$

Markov applied to $(\bar X_n-\mu)^2$ gives

$$
P(|\bar X_n-\mu|>\varepsilon)
\le
\frac{E[(\bar X_n-\mu)^2]}{\varepsilon^2}.
$$

For an unbiased sample mean, the numerator is its variance, reproducing Chebyshev.
$m08_L40_markov_route$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'interpretation','theory','What convergence in probability does and does not say',
$m08_L40_interpretation$
The WLLN means that for every fixed error tolerance, the probability of exceeding that tolerance vanishes.

It does **not** say:

- $\bar X_n=\mu$ for large finite $n$;
- every realised sequence becomes monotone;
- the error probability becomes exactly zero;
- the distribution of $\bar X_n$ is automatically normal.

Those are different statements.
$m08_L40_interpretation$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'rate-bound','application','Chebyshev gives a conservative sample-size bound',
$m08_L40_rate_bound$
From

$$
P(|\bar X_n-\mu|\ge\varepsilon)
\le\frac{\sigma^2}{n\varepsilon^2},
$$

a sufficient condition for this probability to be at most $\alpha$ is

$$
n\ge\frac{\sigma^2}{\alpha\varepsilon^2}.
$$

This is a universal bound based only on variance and may be much larger than the sample size actually needed for a particular distribution.
$m08_L40_rate_bound$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'worked','worked_example','Worked example: a variance-based guarantee',
$m08_L40_worked$
Suppose iid observations have mean $50$ and variance $100$. For $n=400$,

$$
\operatorname{Var}(\bar X_n)=\frac{100}{400}=0.25.
$$

Chebyshev gives

$$
P(|\bar X_n-50|\ge2)
\le\frac{0.25}{4}=0.0625.
$$

The true probability may be smaller; $0.0625$ is a guaranteed upper bound under the stated assumptions.
$m08_L40_worked$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'finite-n','application','Asymptotic truth versus finite-sample performance',
$m08_L40_finite_n$
A convergence theorem describes what happens as $n\to\infty$. It does not specify a universal threshold at which “large sample” begins.

Finite-sample behaviour depends on skewness, tail weight, dependence, variance and the size of the tolerance being studied. Simulation or exact calculations can complement asymptotic reasoning.
$m08_L40_finite_n$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'heavy-tail','theory','Why assumptions matter: heavy tails',
$m08_L40_heavy_tail$
The finite-variance proof above fails when $\sigma^2=\infty$. Some versions of the WLLN require weaker assumptions than finite variance, but one cannot simply reuse the Chebyshev proof when the variance does not exist.

The lesson is methodological: identify the theorem version and verify its assumptions before invoking its conclusion.
$m08_L40_heavy_tail$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'simulation','application','Simulation: concentration as n grows',
$m08_L40_simulation$
### R
```r
set.seed(40)
for (n in c(5, 25, 100, 500)) {
  means <- replicate(5000, mean(rexp(n, rate = 1)))
  cat(n, sd(means), mean(abs(means - 1) > 0.2), "\n")
}
```

### Python
```python
import numpy as np
rng = np.random.default_rng(40)
for n in [5, 25, 100, 500]:
    means = rng.exponential(1, size=(5000, n)).mean(axis=1)
    print(n, means.std(), np.mean(np.abs(means-1) > .2))
```

The empirical spread and fixed-error probability both contract with $n$.
$m08_L40_simulation$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'misconception','misconception','Common WLLN misconceptions',
$m08_L40_misconception$
Common errors include treating convergence in probability as eventual equality, assuming the WLLN proves normality, ignoring dependence, interpreting Chebyshev's bound as the exact probability, and declaring a sample size “large” without considering the distribution.
$m08_L40_misconception$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'computation','application','Exact, bounded and simulated probabilities',
$m08_L40_computation$
A strong workflow distinguishes three quantities:

1. the **exact** probability when the finite-sample distribution is known;
2. a **bound** such as Chebyshev;
3. an **empirical estimate** from simulation.

These answer related but different questions and should not be reported interchangeably.
$m08_L40_computation$,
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
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'mastery','mastery_check','WLLN mastery challenge',
$m08_L40_mastery$
The learner should be able to state the finite-variance WLLN, prove it using Chebyshev, apply it to Bernoulli proportions, derive a sufficient sample-size bound and explain why dependence or heavy tails can invalidate a naive argument.

The central chain is

$$
\text{variance contraction}\Rightarrow\text{probability concentration}.
$$
$m08_L40_mastery$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'orientation','orientation','From high probability to almost every sample path',
$m08_L41_orientation$
The Strong Law of Large Numbers (SLLN) strengthens the long-run statement from convergence in probability to almost-sure convergence.

Under a standard iid integrable form,

$$
\bar X_n\xrightarrow{a.s.}\mu.
$$

This is a statement about the behaviour of **entire infinite sample paths**, except for a set of paths having probability zero.

![Strong-law pathwise convergence](/academic/stat-ug-101/m08/slln-pathwise.svg)
$m08_L41_orientation$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m08_L41_prerequisite$
The learner should know convergence in probability and almost-sure convergence from M07, plus the WLLN.

Diagnostic: ask whether $X_n\xrightarrow{P}X$ implies $X_n\xrightarrow{a.s.}X$. In general it does not; the SLLN is stronger precisely because its conclusion is stronger.
$m08_L41_prerequisite$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'statement','theory','A standard iid Strong Law',
$m08_L41_statement$
A classical form states: if $X_1,X_2,\ldots$ are iid and

$$
E[|X_1|]<\infty,
$$

then with $\mu=E[X_1]$,

$$
P\left(\lim_{n\to\infty}\bar X_n=\mu\right)=1.
$$

Notice that finite variance is not required in this version; finite absolute first moment is enough.
$m08_L41_statement$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'pathwise','theory','What “almost surely” means operationally',
$m08_L41_pathwise$
Imagine drawing one infinite sequence $X_1(\omega),X_2(\omega),\ldots$. For almost every outcome $\omega$,

$$
\bar X_n(\omega)\to\mu.
$$

The exceptional set of paths may be nonempty, but its probability is zero. Almost-sure convergence is therefore stronger than merely saying fixed-$n$ error probabilities become small.
$m08_L41_pathwise$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'compare-wlln','theory','SLLN versus WLLN',
$m08_L41_compare_wlln$
The WLLN states

$$
P(|\bar X_n-\mu|>\varepsilon)\to0
$$

for each fixed $\varepsilon>0$.

The SLLN states

$$
P\big(\bar X_n\to\mu\big)=1.
$$

Almost-sure convergence implies convergence in probability, so a valid SLLN yields the WLLN conclusion as a consequence.
$m08_L41_compare_wlln$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'eventual','theory','Convergence is not eventual perfect agreement',
$m08_L41_eventual$
Even when $\bar X_n\to\mu$ almost surely, a typical path can cross above and below $\mu$ infinitely many times. Convergence means that for every $\varepsilon>0$, the path eventually remains inside the band

$$
(\mu-\varepsilon,\mu+\varepsilon).
$$

It does not require monotonicity or exact equality.
$m08_L41_eventual$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'bernoulli','application','Strong law for relative frequencies',
$m08_L41_bernoulli$
For iid Bernoulli$(p)$ indicators $I_i$,

$$
\frac1n\sum_{i=1}^nI_i\xrightarrow{a.s.}p.
$$

Thus, with probability one, the long-run relative frequency converges to the event probability under the model assumptions.

This is stronger than saying the relative frequency is probably close to $p$ at a large fixed $n$.
$m08_L41_bernoulli$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'scope','theory','The theorem has hypotheses, not a slogan',
$m08_L41_scope$
The phrase “averages converge” is incomplete. A theorem must specify conditions on dependence, identical distribution or other regularity, and integrability.

There are many strong-law variants beyond the iid case, but the conditions differ. One should cite the appropriate version rather than assume every dependent or heavy-tailed sequence obeys the same statement.
$m08_L41_scope$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'integrability','theory','Why first-moment existence matters',
$m08_L41_integrability$
The iid SLLN stated here assumes

$$
E|X_1|<\infty.
$$

If the mean itself is not well-defined, there may be no finite constant $\mu$ for the sample average to estimate in the ordinary sense. Heavy-tailed examples therefore expose the limits of informal “averaging washes out noise” reasoning.
$m08_L41_integrability$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'variance','theory','Finite variance is sufficient but not necessary here',
$m08_L41_variance$
The Chebyshev proof of the standard WLLN used finite variance. The iid SLLN can hold under the weaker condition $E|X_1|<\infty$ even when $\operatorname{Var}(X_1)=\infty$.

This is a useful reminder that stronger conclusions do not always require stronger-looking moment assumptions when the proof techniques differ.
$m08_L41_variance$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'intuition','application','Block averaging intuition',
$m08_L41_intuition$
A helpful intuition is that as more observations accumulate, atypical local stretches become diluted by the much larger history of the process. The theorem turns this intuition into a pathwise statement.

However, intuition is not proof: dependence can preserve common shocks and integrability can fail.
$m08_L41_intuition$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'borel','theory','Borel–Cantelli preview',
$m08_L41_borel$
Almost-sure convergence is often proved by controlling whether deviation events occur infinitely often. If for suitable events $A_n$ one can show

$$
\sum_{n=1}^{\infty}P(A_n)<\infty,
$$

then the first Borel–Cantelli lemma implies that $A_n$ occurs only finitely often almost surely.

This previews a standard route from probability bounds to pathwise results.
$m08_L41_borel$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'subsequence','theory','Subsequences and pathwise convergence',
$m08_L41_subsequence$
If $\bar X_n\to\mu$ almost surely, then every deterministic subsequence also converges to $\mu$ almost surely.

This simple property is useful when proofs first establish strong control on selected sample sizes and then fill the gaps between them.
$m08_L41_subsequence$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'simulation','application','Simulation: many sample paths',
$m08_L41_simulation$
### R
```r
set.seed(41)
x <- matrix(rnorm(8*1000, mean=2), nrow=8)
paths <- t(apply(x, 1, cumsum)) / rep(1:1000, each=8)
matplot(t(paths), type="l", lty=1)
abline(h=2, lwd=2)
```

### Python
```python
import numpy as np
rng = np.random.default_rng(41)
x = rng.normal(2, 1, size=(8,1000))
paths = np.cumsum(x, axis=1) / np.arange(1,1001)
```

A finite simulation illustrates convergence but cannot prove an almost-sure theorem.
$m08_L41_simulation$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'worked','worked_example','Worked interpretation: repeated coin tossing',
$m08_L41_worked$
Let $I_i$ indicate heads on toss $i$ for iid Bernoulli$(0.6)$ trials. The SLLN gives

$$
\frac{I_1+\cdots+I_n}{n}\xrightarrow{a.s.}0.6.
$$

Correct interpretation: with probability one, an infinite realised sequence has a proportion of heads tending to $0.6$.

Incorrect interpretation: after some deterministic $n$, every possible sequence must stay close to $0.6$.
$m08_L41_worked$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'null-set','theory','Probability-zero exceptional paths are not impossible objects',
$m08_L41_null_set$
An almost-sure statement may fail on a set of probability zero. Such paths can be mathematically describable even though the probability measure assigns them zero mass.

This parallels the continuous-variable fact that a specific point can have probability zero without being logically impossible.
$m08_L41_null_set$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'dependence','application','Dependence can change the law of averages',
$m08_L41_dependence$
If $X_i=Z$ for every $i$, then

$$
\bar X_n=Z
$$

for all $n$, so the average does not converge to $E[Z]$ unless $Z$ itself equals that constant almost surely.

This extreme example shows why a law of large numbers is a theorem with dependence conditions, not a consequence of arithmetic averaging alone.
$m08_L41_dependence$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'misconception','misconception','Common Strong Law misconceptions',
$m08_L41_misconception$
Common errors include treating “almost surely” as “surely for every path,” assuming SLLN means monotone convergence, confusing a probability-one asymptotic event with a high-probability finite-$n$ statement, and invoking the theorem without checking integrability or dependence conditions.
$m08_L41_misconception$,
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
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'mastery','mastery_check','Strong-law mastery challenge',
$m08_L41_mastery$
The learner should state an iid integrable SLLN, interpret it pathwise, explain why it is stronger than the WLLN, use it for Bernoulli relative frequencies, and identify why exceptional probability-zero paths and theorem assumptions matter.
$m08_L41_mastery$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'orientation','orientation','The CLT describes fluctuations, not just stability',
$m08_L42_orientation$
The Law of Large Numbers says the sample mean stabilises. The Central Limit Theorem (CLT) describes the **shape and scale of its remaining fluctuations**.

For iid variables with mean $\mu$ and finite positive variance $\sigma^2$,

$$
\frac{\sqrt n(\bar X_n-\mu)}{\sigma}\xrightarrow{d}N(0,1).
$$

![Central-limit scaling and normal approximation](/academic/stat-ug-101/m08/clt-scaling.svg)
$m08_L42_orientation$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m08_L42_prerequisite$
The learner should know standardisation, sums and means, normal probabilities, convergence in distribution, and the LLN.

Diagnostic: ask why $\bar X_n\to\mu$ is not itself a CLT. The missing ingredients are $\sqrt n$ scaling and a non-degenerate limiting distribution.
$m08_L42_prerequisite$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'statement','theory','Lindeberg–Lévy iid CLT',
$m08_L42_statement$
Let $X_1,X_2,\ldots$ be iid with

$$
E[X_i]=\mu,
\qquad
0<\operatorname{Var}(X_i)=\sigma^2<\infty.
$$

Then

$$
Z_n=\frac{\sum_{i=1}^nX_i-n\mu}{\sigma\sqrt n}
\xrightarrow{d}N(0,1).
$$

This is the standard iid finite-variance CLT.
$m08_L42_statement$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'mean-form','derivation','Equivalent sample-mean form',
$m08_L42_mean_form$
Because

$$
\sum_{i=1}^nX_i-n\mu=n(\bar X_n-\mu),
$$

we obtain

$$
\frac{\sqrt n(\bar X_n-\mu)}{\sigma}\xrightarrow{d}N(0,1).
$$

Equivalently, for large $n$,

$$
\bar X_n\approx N\left(\mu,\frac{\sigma^2}{n}\right).
$$
$m08_L42_mean_form$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'sum-form','theory','Approximate distribution of the sum',
$m08_L42_sum_form$
For $S_n=X_1+\cdots+X_n$,

$$
E[S_n]=n\mu,
\qquad
\operatorname{Var}(S_n)=n\sigma^2.
$$

Thus the CLT motivates

$$
S_n\approx N(n\mu,n\sigma^2)
$$

for sufficiently large $n$ under suitable conditions.
$m08_L42_sum_form$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'standardisation','derivation','The standardisation template',
$m08_L42_standardisation$
For a sample-mean threshold $a$,

$$
P(\bar X_n\le a)
\approx
\Phi\left(\frac{a-\mu}{\sigma/\sqrt n}\right).
$$

The denominator $\sigma/\sqrt n$ is the **standard error** of the sample mean, not the population standard deviation $\sigma$.
$m08_L42_standardisation$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'distributional','theory','Convergence in distribution is the correct mode',
$m08_L42_distributional$
The CLT does not claim the scaled error converges to a particular normal random variable on the same sample path. It says its distribution functions approach the standard-normal CDF at continuity points.

Thus the CLT is a **distributional approximation theorem**.
$m08_L42_distributional$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'lln-contrast','theory','LLN versus CLT',
$m08_L42_lln_contrast$
The LLN studies

$$
\bar X_n-\mu
$$

and says it becomes small.

The CLT magnifies that shrinking error by $\sqrt n$:

$$
\sqrt n(\bar X_n-\mu),
$$

revealing a non-degenerate limiting distribution. Stability and fluctuation are complementary asymptotic questions.
$m08_L42_lln_contrast$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'universality','theory','Why the normal distribution appears',
$m08_L42_universality$
Many different parent distributions produce approximately normal standardised sums because aggregation smooths distributional detail when no single observation dominates and variance is finite.

This does not mean the original data become normal. The theorem concerns the distribution of a **standardised sum or mean**.
$m08_L42_universality$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'shape','application','Parent shape affects convergence speed',
$m08_L42_shape$
A symmetric light-tailed parent distribution may yield a good normal approximation at modest $n$, while a highly skewed or heavy-tailed finite-variance distribution may require much larger samples.

There is no universal “$n\ge30$” theorem.
$m08_L42_shape$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'berry-esseen','theory','Berry–Esseen refinement',
$m08_L42_berry_esseen$
Under iid sampling with finite third absolute central moment $\rho=E|X-\mu|^3$, Berry–Esseen gives a bound of order

$$
\sup_x|P(Z_n\le x)-\Phi(x)|
\le C\frac{\rho}{\sigma^3\sqrt n}
$$

for a universal constant $C$.

This formalises the $1/\sqrt n$ rate under stronger moment conditions.
$m08_L42_berry_esseen$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'bernoulli','application','Bernoulli sums lead to the Binomial normal approximation',
$m08_L42_bernoulli$
If $X_i\sim\operatorname{Bernoulli}(p)$ iid, then

$$
S_n\sim\operatorname{Binomial}(n,p),
$$

with mean $np$ and variance $np(1-p)$. The CLT therefore suggests

$$
\frac{S_n-np}{\sqrt{np(1-p)}}\approx N(0,1).
$$

Because $S_n$ is discrete, continuity correction improves the approximation.
$m08_L42_bernoulli$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'worked-mean','worked_example','Worked example: probability for a sample mean',
$m08_L42_worked_mean$
Suppose iid observations have $\mu=10$, $\sigma=4$ and $n=64$. Approximate

$$
P(\bar X_n>11).
$$

The standard error is $4/8=0.5$, so

$$
z=\frac{11-10}{0.5}=2.
$$

Hence

$$
P(\bar X_n>11)\approx1-\Phi(2)\approx0.0228.
$$
$m08_L42_worked_mean$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'worked-sum','worked_example','Worked example: probability for a total',
$m08_L42_worked_sum$
If each observation has mean $5$ and variance $9$, then for $n=100$,

$$
S_{100}\approx N(500,900).
$$

Thus

$$
P(S_{100}>545)
\approx
1-\Phi\left(\frac{545-500}{30}\right)
=1-\Phi(1.5).
$$
$m08_L42_worked_sum$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'quantiles','application','Approximate quantiles of the sample mean',
$m08_L42_quantiles$
If $z_p$ is the $p$th standard-normal quantile, then the CLT gives

$$
q_p(\bar X_n)\approx\mu+z_p\frac{\sigma}{\sqrt n}.
$$

This is the same geometry later used to construct large-sample confidence intervals.
$m08_L42_quantiles$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'sample-size','application','CLT-based sample-size planning',
$m08_L42_sample_size$
To make

$$
P(|\bar X_n-\mu|\le d)\approx1-\alpha,
$$
use

$$
d\approx z_{1-\alpha/2}\frac{\sigma}{\sqrt n}.
$$

Solving gives

$$
n\approx\left(\frac{z_{1-\alpha/2}\sigma}{d}\right)^2.
$$

This is an approximation-based planning formula, not a universal finite-sample guarantee.
$m08_L42_sample_size$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'failure','theory','When the classical CLT can fail',
$m08_L42_failure$
The standard iid finite-variance CLT cannot be invoked blindly when variance is infinite, observations have problematic dependence, or the summands are dominated by a few extreme terms.

Other CLTs exist for dependent or non-identically distributed sequences, but each requires its own assumptions.
$m08_L42_failure$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'tails','application','Tail probabilities are harder than central probabilities',
$m08_L42_tails$
Normal approximations can look good near the centre while still misrepresenting extreme tails. Rare-event probabilities are especially sensitive to skewness, discreteness and tail weight.

When a tail probability drives a consequential decision, compare with exact computation or simulation when possible.
$m08_L42_tails$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'simulation','application','Simulation: parent distribution versus mean distribution',
$m08_L42_simulation$
### R
```r
set.seed(42)
for (n in c(1, 5, 30, 100)) {
  means <- replicate(10000, mean(rexp(n)))
  cat(n, mean(means), sd(means), "\n")
}
```

### Python
```python
import numpy as np
rng = np.random.default_rng(42)
for n in [1,5,30,100]:
    means = rng.exponential(1, size=(10000,n)).mean(axis=1)
    print(n, means.mean(), means.std())
```

The raw exponential data stay skewed; the distribution of the mean becomes increasingly normal-looking.
$m08_L42_simulation$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'computation','application','R and Python normal calculations',
$m08_L42_computation$
### R
```r
pnorm(11, mean=10, sd=4/sqrt(64), lower.tail=FALSE)
qnorm(0.975)
```

### Python
```python
from scipy.stats import norm
norm.sf(11, loc=10, scale=4/64**0.5)
norm.ppf(.975)
```

Software evaluates the normal approximation; theorem selection and standardisation still require mathematical judgement.
$m08_L42_computation$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'misconception','misconception','Common CLT misconceptions',
$m08_L42_misconception$
Common errors include saying the data become normal, forgetting $\sqrt n$ scaling, using $\sigma$ instead of $\sigma/\sqrt n$ for a mean, confusing CLT with LLN, treating $n=30$ as a theorem, and ignoring continuity correction for discrete sums.
$m08_L42_misconception$,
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
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'mastery','mastery_check','CLT mastery synthesis',
$m08_L42_mastery$
The learner should state the iid finite-variance CLT, move between sum and mean forms, standardise correctly, compute approximate probabilities and quantiles, distinguish LLN from CLT, and explain why approximation quality is distribution- and tail-dependent.
$m08_L42_mastery$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'orientation','orientation','From a discrete lattice to a continuous bell curve',
$m08_L43_orientation$
The CLT can approximate large discrete counts by a normal distribution. The key complication is that discrete probability sits on integer lattice points while a normal model assigns probability through continuous area.

A **continuity correction** aligns those two geometries.

![Continuity correction for a discrete count](/academic/stat-ug-101/m08/continuity-correction.svg)
$m08_L43_orientation$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m08_L43_prerequisite$
The learner should know Binomial and Poisson means/variances, standard normal probabilities and the CLT.

Diagnostic: ask how to approximate $P(X\le20)$ for an integer-valued $X$ with a continuous model. The corrected boundary is $20.5$, not $20$.
$m08_L43_prerequisite$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'binomial','theory','Normal approximation to a Binomial count',
$m08_L43_binomial$
If

$$
X\sim\operatorname{Binomial}(n,p),
$$

then

$$
E[X]=np,
\qquad
\operatorname{Var}(X)=np(1-p).
$$

When the distribution is not too skewed and both $np$ and $n(1-p)$ are sufficiently large, use

$$
X\approx N(np,np(1-p)).
$$
$m08_L43_binomial$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'continuity','derivation','Why continuity correction is ±0.5',
$m08_L43_continuity$
The integer value $k$ corresponds naturally to the interval

$$
[k-0.5,k+0.5)
$$

on the continuous scale. Therefore

$$
P(X=k)
\approx
P(k-0.5<Y<k+0.5)
$$

for a normal approximating variable $Y$.
$m08_L43_continuity$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'lower','application','Lower-tail correction',
$m08_L43_lower$
For integer-valued $X$,

$$
P(X\le k)\approx P(Y\le k+0.5).
$$

Likewise,

$$
P(X<k)=P(X\le k-1)
\approx P(Y\le k-0.5).
$$

Translate the discrete event first; standardise second.
$m08_L43_lower$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'upper','application','Upper-tail correction',
$m08_L43_upper$
For integer-valued $X$,

$$
P(X\ge k)\approx P(Y\ge k-0.5),
$$

while

$$
P(X>k)=P(X\ge k+1)
\approx P(Y\ge k+0.5).
$$

Writing the equivalent integer event prevents sign mistakes.
$m08_L43_upper$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'interval','application','Interval correction',
$m08_L43_interval$
For integers $a\le b$,

$$
P(a\le X\le b)
\approx
P(a-0.5\le Y\le b+0.5).
$$

Both endpoints move outward because both endpoint masses are included.
$m08_L43_interval$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'diagnostics','application','Approximation diagnostics before calculation',
$m08_L43_diagnostics$
Before using a normal approximation, check:

- centre: are the expected counts away from a boundary?
- spread: is the variance large enough to smooth the lattice?
- skewness: is $p$ extremely close to 0 or 1?
- tail: is the requested event very extreme?

![Approximation diagnostics](/academic/stat-ug-101/m08/approximation-diagnostics.svg)
$m08_L43_diagnostics$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'rules','theory','Rules of thumb are diagnostics, not theorems',
$m08_L43_rules$
Common classroom checks require both $np$ and $n(1-p)$ to exceed a small threshold such as 5 or 10. These are heuristics for approximation quality, not mathematical guarantees.

Exact Binomial computation is often easy with software, so approximation should have a reason: insight, hand calculation or asymptotic analysis.
$m08_L43_rules$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'worked-binomial','worked_example','Worked Binomial approximation',
$m08_L43_worked_binomial$
Let $X\sim\operatorname{Binomial}(100,0.4)$. Approximate $P(X\le45)$.

Here

$$
\mu=40,
\qquad
\sigma=\sqrt{24}.
$$

Using continuity correction,

$$
P(X\le45)\approx
\Phi\left(\frac{45.5-40}{\sqrt{24}}\right).
$$
$m08_L43_worked_binomial$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'exact-compare','application','Compare approximate and exact Binomial probabilities',
$m08_L43_exact_compare$
### R
```r
exact <- pbinom(45, 100, .4)
approx <- pnorm(45.5, mean=40, sd=sqrt(24))
c(exact=exact, approx=approx)
```

### Python
```python
from scipy.stats import binom, norm
exact = binom.cdf(45, 100, .4)
approx = norm.cdf(45.5, loc=40, scale=24**0.5)
```

The difference is approximation error, not sampling error.
$m08_L43_exact_compare$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'poisson','theory','Normal approximation to a Poisson count',
$m08_L43_poisson$
If

$$
X\sim\operatorname{Poisson}(\lambda),
$$

then mean and variance are both $\lambda$. For sufficiently large $\lambda$,

$$
X\approx N(\lambda,\lambda).
$$

Continuity correction should again be used because the Poisson distribution is discrete.
$m08_L43_poisson$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'worked-poisson','worked_example','Worked Poisson approximation',
$m08_L43_worked_poisson$
Let $X\sim\operatorname{Poisson}(50)$. Approximate $P(X\ge60)$.

Use $Y\sim N(50,50)$ and correct the boundary:

$$
P(X\ge60)
\approx
P(Y\ge59.5)
=
1-\Phi\left(\frac{59.5-50}{\sqrt{50}}\right).
$$
$m08_L43_worked_poisson$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'skewness','application','Skewness and boundary effects',
$m08_L43_skewness$
A Binomial distribution with $p$ near 0 or 1 can remain visibly skewed even for moderately large $n$. A Poisson distribution with small $\lambda$ is also strongly right-skewed.

Normal approximation is weakest when the discrete support boundary lies close to the region of substantial probability mass.
$m08_L43_skewness$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'tails','application','Extreme-tail caution',
$m08_L43_tails$
A visually good centre approximation can still have materially different tail probabilities. The relative error may be large when the true probability is tiny.

For rare events, exact Binomial/Poisson calculations, saddlepoint methods or simulation may be more appropriate depending on the task.
$m08_L43_tails$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'local','theory','Local normal approximation idea',
$m08_L43_local$
Continuity correction can be understood as approximating one discrete mass by the area of the normal density over a unit-width interval:

$$
P(X=k)
\approx
\int_{k-1/2}^{k+1/2}f_Y(y)\,dy.
$$

This is more faithful than replacing a point mass by a density height alone.
$m08_L43_local$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'complement','application','Use complements strategically',
$m08_L43_complement$
For upper-tail events, it is often numerically and algebraically cleaner to compute a lower-tail normal CDF and subtract from one.

Always apply the continuity correction to the original discrete event before taking the complement or standardising.
$m08_L43_complement$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'software','application','Software does not require approximation unless you choose it',
$m08_L43_software$
Modern statistical software evaluates Binomial and Poisson CDFs directly. Normal approximation remains valuable for theoretical understanding, quick hand calculations and large-sample derivations.

When exact computation is available, comparing it with the approximation is an excellent diagnostic exercise.
$m08_L43_software$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'misconception','misconception','Common normal-approximation errors',
$m08_L43_misconception$
Common errors include forgetting continuity correction, using variance instead of standard deviation in the z-score, correcting in the wrong direction, applying a normal model to a highly skewed small count, and reporting an approximation as exact.
$m08_L43_misconception$,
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
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'mastery','mastery_check','Discrete approximation mastery',
$m08_L43_mastery$
The learner should derive Binomial and Poisson normal approximations, translate $<,\le,>,\ge$ events correctly, apply continuity correction, standardise, compare exact and approximate answers, and judge when the approximation is questionable.
$m08_L43_mastery$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'orientation','orientation','Problem class: theorem selection before algebra',
$m08_L44_orientation$
Asymptotic problems often look similar but require different tools. The first decision is conceptual:

- **LLN:** will an average stabilise?
- **CLT:** what is the approximate distribution of a scaled sum or mean?
- **normal approximation:** how should a discrete count probability be approximated?

![Asymptotic problem-solving workflow](/academic/stat-ug-101/m08/asymptotic-workflow.svg)
$m08_L44_orientation$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'workflow','application','Six-step asymptotic workflow',
$m08_L44_workflow$
Use the sequence:

1. identify the random quantity;
2. identify its exact mean and variance;
3. choose LLN, CLT or discrete approximation;
4. verify assumptions and finite-sample diagnostics;
5. standardise and continuity-correct if needed;
6. interpret the result as exact, bounded or approximate.
$m08_L44_workflow$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'classify','application','Classify the theorem before calculating',
$m08_L44_classify$
Classify each prompt:

- “Show the sample average is unlikely to differ from $\mu$ by more than $0.1$ for large $n$.” → WLLN/probability bound.
- “Approximate $P(\bar X_n>c)$.” → CLT.
- “Approximate $P(X\le k)$ for a large Binomial count.” → normal approximation with continuity correction.

Correct classification removes many downstream errors.
$m08_L44_classify$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'template-mean','application','CLT template for sample means',
$m08_L44_template_mean$
For iid observations with mean $\mu$ and standard deviation $\sigma$,

$$
\bar X_n\approx N\left(\mu,\frac{\sigma^2}{n}\right).
$$

Hence

$$
z=\frac{\bar x-\mu}{\sigma/\sqrt n}.
$$

The standard error is the key scale.
$m08_L44_template_mean$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'template-sum','application','CLT template for sums',
$m08_L44_template_sum$
For

$$
S_n=\sum_{i=1}^nX_i,
$$

use

$$
E[S_n]=n\mu,
\qquad
\operatorname{SD}(S_n)=\sigma\sqrt n.
$$

Then standardise with

$$
z=\frac{s-n\mu}{\sigma\sqrt n}.
$$
$m08_L44_template_sum$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'wlln-bound','worked_example','Problem 1: WLLN via Chebyshev',
$m08_L44_wlln_bound$
Suppose iid observations have mean $20$ and variance $16$. Bound

$$
P(|\bar X_{100}-20|\ge1).
$$

Since $\operatorname{Var}(\bar X_{100})=16/100=0.16$,

$$
P(|\bar X_{100}-20|\ge1)\le0.16.
$$

Label this as a **bound**, not an approximation or exact probability.
$m08_L44_wlln_bound$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'clt-mean','worked_example','Problem 2: CLT for a sample mean',
$m08_L44_clt_mean$
Suppose iid observations have $\mu=12$, $\sigma=6$ and $n=144$. Approximate

$$
P(11<\bar X_n<13).
$$

The standard error is $6/12=0.5$, giving z-limits $-2$ and $2$. Therefore

$$
P(11<\bar X_n<13)\approx\Phi(2)-\Phi(-2).
$$
$m08_L44_clt_mean$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'clt-sum','worked_example','Problem 3: CLT for a total',
$m08_L44_clt_sum$
Daily demand has mean $8$ and standard deviation $3$. For 100 independent days,

$$
S_{100}\approx N(800,900).
$$

To approximate $P(S_{100}>845)$, standardise using standard deviation $30$:

$$
z=\frac{845-800}{30}=1.5.
$$
$m08_L44_clt_sum$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'binomial','worked_example','Problem 4: Binomial with continuity correction',
$m08_L44_binomial$
Let $X\sim\operatorname{Binomial}(200,0.3)$. Approximate $P(X\ge70)$.

Use

$$
\mu=60,
\qquad
\sigma=\sqrt{42},
$$

and the corrected boundary $69.5$:

$$
P(X\ge70)\approx
1-\Phi\left(\frac{69.5-60}{\sqrt{42}}\right).
$$
$m08_L44_binomial$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'poisson','worked_example','Problem 5: Poisson with continuity correction',
$m08_L44_poisson$
Let $X\sim\operatorname{Poisson}(80)$. Approximate $P(70\le X\le90)$.

Use $Y\sim N(80,80)$ and correct both endpoints:

$$
P(70\le X\le90)
\approx
P(69.5\le Y\le90.5).
$$
$m08_L44_poisson$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'proportion','worked_example','Problem 6: sample proportion via CLT',
$m08_L44_proportion$
For iid Bernoulli$(p)$ trials,

$$
\hat p=\frac{X}{n},
\qquad
E[\hat p]=p,
\qquad
\operatorname{Var}(\hat p)=\frac{p(1-p)}{n}.
$$

For large $n$,

$$
\frac{\hat p-p}{\sqrt{p(1-p)/n}}
\approx N(0,1).
$$

This is the CLT expressed on the proportion scale.
$m08_L44_proportion$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'sample-size','worked_example','Problem 7: sample size from a CLT target',
$m08_L44_sample_size$
Suppose $\sigma=10$ and we want approximately 95% probability that $\bar X_n$ lies within $2$ of $\mu$.

Use

$$
1.96\frac{10}{\sqrt n}\le2,
$$

so

$$
n\ge\left(\frac{19.6}{2}\right)^2=96.04.
$$

Round upward to $n=97$.
$m08_L44_sample_size$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'chebyshev-vs-clt','application','Universal bound versus distributional approximation',
$m08_L44_chebyshev_vs_clt$
Chebyshev may give a conservative guarantee using only variance, while the CLT gives an approximate probability using asymptotic distributional information.

Do not compare them as though both were estimates of the same type. One is an inequality; the other is an approximation theorem.
$m08_L44_chebyshev_vs_clt$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'exact-vs-approx','application','Exact versus asymptotic calculation',
$m08_L44_exact_vs_approx$
If a Binomial or Poisson probability is easily available exactly, compute it alongside the approximation when studying accuracy.

A good report says, for example, “normal approximation $=0.084$; exact Binomial probability $=0.079$,” rather than silently replacing one with the other.
$m08_L44_exact_vs_approx$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'finite-n','application','Finite-sample diagnostic checklist',
$m08_L44_finite_n$
Ask:

- Are observations independent or weakly dependent under a relevant theorem?
- Is variance finite?
- Is the parent distribution extremely skewed or heavy-tailed?
- For counts, are expected successes/failures or $\lambda$ reasonably large?
- Is the requested probability in an extreme tail?

The theorem does not eliminate judgement.
$m08_L44_finite_n$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'tail-warning','application','Problem 8: why a far tail deserves caution',
$m08_L44_tail_warning$
Suppose a CLT approximation is requested five standard errors from the mean. Even if the centre of the approximation is excellent, relative error in such a tiny tail can be substantial.

A complete answer should state the approximation and flag tail sensitivity rather than presenting false precision.
$m08_L44_tail_warning$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'mixed','worked_example','Problem 9: LLN and CLT on the same sample mean',
$m08_L44_mixed$
For iid $X_i$ with mean $\mu$ and finite variance $\sigma^2$:

- WLLN: $\bar X_n\xrightarrow{P}\mu$;
- CLT: $\sqrt n(\bar X_n-\mu)/\sigma\xrightarrow{d}N(0,1)$.

The first describes collapse toward the centre. The second describes the scaled shape of the residual fluctuation.
$m08_L44_mixed$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'continuity-trap','misconception','Problem 10: continuity-correction trap',
$m08_L44_continuity_trap$
If $X$ is integer-valued,

$$
P(X>30)=P(X\ge31).
$$

The corrected continuous event is therefore

$$
P(Y>30.5),
$$

not $P(Y>29.5)$. Rewriting strict inequalities as integer-inclusive events first is the safest method.
$m08_L44_continuity_trap$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'standard-error-trap','misconception','Problem 11: standard-deviation versus standard-error trap',
$m08_L44_standard_error_trap$
For a mean, the denominator is

$$
\sigma/\sqrt n.
$$

For a sum, it is

$$
\sigma\sqrt n.
$$

The two formulas are reciprocal in their $\sqrt n$ behaviour because one quantity averages while the other accumulates.
$m08_L44_standard_error_trap$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'simulation','application','Simulation as a diagnostic, not a theorem substitute',
$m08_L44_simulation$
Simulation can reveal skewness, tail mismatch and convergence speed. It is especially useful for comparing exact finite-sample distributions with their normal approximations.

But simulation does not prove an asymptotic theorem; it only samples finitely many outcomes at finitely many sample sizes.
$m08_L44_simulation$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'communication','application','How to write an asymptotic solution',
$m08_L44_communication$
A strong solution should explicitly state:

1. the theorem or approximation used;
2. its relevant assumptions;
3. the mean and variance of the target quantity;
4. the standardisation/continuity correction;
5. the numerical probability or bound;
6. whether the answer is exact, bounded or approximate.
$m08_L44_communication$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'error-table','misconception','High-frequency asymptotic errors',
$m08_L44_error_table$
| Error | Repair |
|---|---|
| “By CLT, $\bar X_n\to\mu$” | That is LLN language; CLT needs $\sqrt n$ scaling. |
| Use $\sigma$ for a mean | Use $\sigma/\sqrt n$. |
| Forget ±0.5 | Translate the discrete event before standardising. |
| Treat Chebyshev as exact | Label it an upper bound. |
| “$n>30$ so CLT works” | Assess skewness, tails and dependence. |
$m08_L44_error_table$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'integrated-1','worked_example','Integrated challenge A',
$m08_L44_integrated_1$
A factory output has iid daily mean $100$ and standard deviation $20$.

1. Use Chebyshev to bound $P(|\bar X_{400}-100|\ge3)$.
2. Use the CLT to approximate the same probability.
3. Explain why the two numerical answers need not be close.

The exercise forces separation of a universal variance bound from a distributional approximation.
$m08_L44_integrated_1$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'integrated-2','worked_example','Integrated challenge B',
$m08_L44_integrated_2$
A component fails independently with probability $0.08$. Among $n=500$ components:

1. identify the exact distribution of the failure count;
2. check normal-approximation diagnostics;
3. approximate $P(X\le50)$ with continuity correction;
4. compute the exact Binomial probability in software;
5. compare the two answers and report approximation error.
$m08_L44_integrated_2$,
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
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'mastery','mastery_check','M08 synthesis and mastery',
$m08_L44_mastery$
Mastery means the learner can distinguish WLLN, SLLN and CLT; state the correct convergence mode; standardise sums, means and proportions; apply continuity correction to Binomial/Poisson counts; compare exact, bounded and approximate answers; and explain when asymptotic reasoning may be unreliable.

The key habit is **theorem selection before arithmetic**.
$m08_L44_mastery$,
250,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

delete from public.academic_teaching_intelligence
where lesson_id in (
      '2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,
      '6ec33874-f746-4cc9-8631-249529e01e34'::uuid,
      'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,
      '320d771e-99f9-4e3a-a828-89d133704df9'::uuid,
      '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid
)
and title like 'M08 ·%';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'teaching_strategy','M08 · L40 · Teaching progression',
$m08_L40_ti_1$
Begin with variance contraction of the sample mean, then convert it to probability concentration through Chebyshev.
$m08_L40_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'explanation_variant','M08 · L40 · Explanation variants',
$m08_L40_ti_2$
Use algebraic, graphical, Bernoulli-frequency and simulation views of the WLLN.
$m08_L40_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'misconception','M08 · L40 · Misconception diagnostic',
$m08_L40_ti_3$
Diagnose convergence-in-probability versus eventual equality and bound-versus-exact confusion.
$m08_L40_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'diagnostic_question','M08 · L40 · Mathematical diagnostic',
$m08_L40_ti_4$
Ask the learner to prove the finite-variance WLLN and derive a Chebyshev sample-size guarantee.
$m08_L40_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'intervention_strategy','M08 · L40 · Intervention strategy',
$m08_L40_ti_5$
When theorem assumptions are ignored, require explicit mean, variance and dependence checks before calculation.
$m08_L40_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'socratic_sequence','M08 · L40 · Socratic sequence',
$m08_L40_ti_6$
Ask what mathematical quantity shrinks with n and how that produces a probability statement.
$m08_L40_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'diagnostic_question','M08 · L40 · Computation diagnostic',
$m08_L40_ti_7$
Compare exact, simulated and Chebyshev probabilities for one finite-n example.
$m08_L40_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'explanation_variant','M08 · L40 · Visual teaching protocol',
$m08_L40_ti_8$
Use the concentration visual to show a fixed epsilon band receiving increasing mass.
$m08_L40_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'teaching_strategy','M08 · L40 · Workshop protocol',
$m08_L40_ti_9$
Workshop: sample mean moments → Chebyshev → Bernoulli proportion → finite-n bound → assumption stress test.
$m08_L40_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,'mastery_criterion','M08 · L40 · Mastery criterion',
$m08_L40_ti_10$
Mastery: learner states, proves and interprets the WLLN without confusing it with normal approximation.
$m08_L40_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'teaching_strategy','M08 · L41 · Teaching progression',
$m08_L41_ti_1$
Establish pathwise meaning first, then contrast SLLN with WLLN and discuss theorem scope rather than attempting a full advanced proof.
$m08_L41_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'explanation_variant','M08 · L41 · Explanation variants',
$m08_L41_ti_2$
Use infinite-path, relative-frequency, epsilon-band and Borel–Cantelli-preview explanations.
$m08_L41_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'misconception','M08 · L41 · Misconception diagnostic',
$m08_L41_ti_3$
Diagnose almost-sure versus sure-for-every-path confusion and monotonicity misconceptions.
$m08_L41_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'diagnostic_question','M08 · L41 · Mathematical diagnostic',
$m08_L41_ti_4$
Require a precise iid integrable statement and an explanation of why it implies convergence in probability.
$m08_L41_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'intervention_strategy','M08 · L41 · Intervention strategy',
$m08_L41_ti_5$
When the student treats the theorem as a slogan, ask them to name dependence and integrability assumptions.
$m08_L41_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'socratic_sequence','M08 · L41 · Socratic sequence',
$m08_L41_ti_6$
Ask what it means for one realised infinite path to converge and what probability-one contributes.
$m08_L41_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'diagnostic_question','M08 · L41 · Computation diagnostic',
$m08_L41_ti_7$
Simulate several cumulative-mean paths while explicitly noting that finite simulation is not proof.
$m08_L41_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'explanation_variant','M08 · L41 · Visual teaching protocol',
$m08_L41_ti_8$
Use the pathwise visual to contrast many converging trajectories with a probability-zero exceptional set.
$m08_L41_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'teaching_strategy','M08 · L41 · Workshop protocol',
$m08_L41_ti_9$
Workshop: statement → pathwise interpretation → WLLN comparison → Bernoulli frequencies → assumptions → null sets.
$m08_L41_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6ec33874-f746-4cc9-8631-249529e01e34'::uuid,'mastery_criterion','M08 · L41 · Mastery criterion',
$m08_L41_ti_10$
Mastery: learner interprets almost-sure convergence correctly and distinguishes theorem strength from finite-sample probability.
$m08_L41_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'teaching_strategy','M08 · L42 · Teaching progression',
$m08_L42_ti_1$
Present the CLT as the theorem of scaled fluctuations, after recalling LLN stability.
$m08_L42_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'explanation_variant','M08 · L42 · Explanation variants',
$m08_L42_ti_2$
Use sum, mean, z-score, sampling-distribution, simulation and Berry–Esseen-rate viewpoints.
$m08_L42_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'misconception','M08 · L42 · Misconception diagnostic',
$m08_L42_ti_3$
Diagnose “data become normal,” sigma-versus-standard-error and n=30-rule misconceptions.
$m08_L42_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'diagnostic_question','M08 · L42 · Mathematical diagnostic',
$m08_L42_ti_4$
Require conversion between sum and mean forms and at least one full probability standardisation.
$m08_L42_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'intervention_strategy','M08 · L42 · Intervention strategy',
$m08_L42_ti_5$
When formulas are memorised, ask what the numerator centres and what the denominator scales.
$m08_L42_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'socratic_sequence','M08 · L42 · Socratic sequence',
$m08_L42_ti_6$
Ask why sqrt(n) is needed to prevent the fluctuation distribution from collapsing to a point.
$m08_L42_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'diagnostic_question','M08 · L42 · Computation diagnostic',
$m08_L42_ti_7$
Simulate sample means from a skewed parent and compare empirical standard deviation with sigma/sqrt(n).
$m08_L42_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'explanation_variant','M08 · L42 · Visual teaching protocol',
$m08_L42_ti_8$
Use the CLT visual to show shrinking mean spread and rescaled non-degenerate normal shape.
$m08_L42_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'teaching_strategy','M08 · L42 · Workshop protocol',
$m08_L42_ti_9$
Workshop: theorem → standardisation → sum/mean forms → worked probabilities → finite-n diagnostics → simulation.
$m08_L42_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,'mastery_criterion','M08 · L42 · Mastery criterion',
$m08_L42_ti_10$
Mastery: learner distinguishes LLN from CLT and uses the correct standard error and convergence mode.
$m08_L42_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'teaching_strategy','M08 · L43 · Teaching progression',
$m08_L43_ti_1$
Derive the normal approximation from Bernoulli/Poisson sums, then teach continuity correction as lattice-to-area translation.
$m08_L43_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'explanation_variant','M08 · L43 · Explanation variants',
$m08_L43_ti_2$
Use lattice cells, corrected boundaries, exact-versus-approximate and skewness-diagnostic views.
$m08_L43_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'misconception','M08 · L43 · Misconception diagnostic',
$m08_L43_ti_3$
Diagnose wrong-direction 0.5 corrections, variance-as-SD mistakes and heuristic-threshold overconfidence.
$m08_L43_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'diagnostic_question','M08 · L43 · Mathematical diagnostic',
$m08_L43_ti_4$
Require correct translations of <=, <, >=, > and interval events before any z-score.
$m08_L43_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'intervention_strategy','M08 · L43 · Intervention strategy',
$m08_L43_ti_5$
When continuity correction is weak, make the learner rewrite the integer event in words and equivalent inclusive form.
$m08_L43_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'socratic_sequence','M08 · L43 · Socratic sequence',
$m08_L43_ti_6$
Ask which continuous interval represents a single integer mass and why its width is one.
$m08_L43_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'diagnostic_question','M08 · L43 · Computation diagnostic',
$m08_L43_ti_7$
Compare exact Binomial/Poisson probabilities with corrected and uncorrected normal approximations.
$m08_L43_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'explanation_variant','M08 · L43 · Visual teaching protocol',
$m08_L43_ti_8$
Use continuity-correction and diagnostic visuals together: first geometry, then model adequacy.
$m08_L43_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'teaching_strategy','M08 · L43 · Workshop protocol',
$m08_L43_ti_9$
Workshop: Binomial moments → correction table → worked tails → Poisson case → exact comparison → diagnostic checklist.
$m08_L43_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'320d771e-99f9-4e3a-a828-89d133704df9'::uuid,'mastery_criterion','M08 · L43 · Mastery criterion',
$m08_L43_ti_10$
Mastery: learner applies continuity correction reliably and labels normal answers as approximations.
$m08_L43_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'teaching_strategy','M08 · L44 · Teaching progression',
$m08_L44_ti_1$
Teach theorem selection as the first move, then cycle through increasingly mixed exam-style problems.
$m08_L44_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'explanation_variant','M08 · L44 · Explanation variants',
$m08_L44_ti_2$
Use decision-tree, template, comparison-table, error-analysis and exact-versus-approximate views.
$m08_L44_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'misconception','M08 · L44 · Misconception diagnostic',
$m08_L44_ti_3$
Diagnose formula-first behaviour, theorem misclassification and unlabelled approximation.
$m08_L44_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'diagnostic_question','M08 · L44 · Mathematical diagnostic',
$m08_L44_ti_4$
Require one WLLN bound, one CLT mean problem, one CLT sum problem and one corrected discrete approximation.
$m08_L44_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'intervention_strategy','M08 · L44 · Intervention strategy',
$m08_L44_ti_5$
When errors recur, force the six-step workflow and prohibit calculation until the target random variable is defined.
$m08_L44_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'socratic_sequence','M08 · L44 · Socratic sequence',
$m08_L44_ti_6$
Ask whether the requested result concerns stability, fluctuation distribution or a discrete finite-n probability.
$m08_L44_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'diagnostic_question','M08 · L44 · Computation diagnostic',
$m08_L44_ti_7$
Use software to compare exact and approximate answers and simulation to inspect convergence speed.
$m08_L44_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'explanation_variant','M08 · L44 · Visual teaching protocol',
$m08_L44_ti_8$
Use the asymptotic workflow visual as the final synthesis map for M08.
$m08_L44_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'teaching_strategy','M08 · L44 · Workshop protocol',
$m08_L44_ti_9$
Workshop: classify → moments → assumptions → standardise/correct → compute → label exact/bound/approximate.
$m08_L44_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,'mastery_criterion','M08 · L44 · Mastery criterion',
$m08_L44_ti_10$
Mastery: learner selects the right asymptotic tool under pressure and communicates assumptions and approximation status clearly.
$m08_L44_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

do $verify$
declare
  v_lessons integer; v_sections integer; v_ti integer;
  v_min_ti integer; v_max_ti integer;
  v_bad_sections integer; v_bad_ti integer; v_delivery integer;
  v_bad_section_counts integer; v_bad_rigor integer;
begin
  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101' and m.module_key='M08' and l.lesson_number between 40 and 44;
  if v_lessons <> 5 then raise exception 'M08 expected 5 lessons, found %.',v_lessons; end if;

  select count(*) into v_sections
  from public.academic_lesson_sections
  where lesson_id in ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid, '6ec33874-f746-4cc9-8631-249529e01e34'::uuid, 'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid, '320d771e-99f9-4e3a-a828-89d133704df9'::uuid, '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid);
  if v_sections <> 105 then raise exception 'M08 expected 105 sections, found %.',v_sections; end if;

  with expected_counts(lesson_id,n) as (values ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid,19), ('6ec33874-f746-4cc9-8631-249529e01e34'::uuid,19), ('cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid,22), ('320d771e-99f9-4e3a-a828-89d133704df9'::uuid,20), ('2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid,25)),
  actual_counts as (
    select lesson_id,count(*)::integer n
    from public.academic_lesson_sections
    where lesson_id in ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid, '6ec33874-f746-4cc9-8631-249529e01e34'::uuid, 'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid, '320d771e-99f9-4e3a-a828-89d133704df9'::uuid, '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid)
    group by lesson_id
  )
  select count(*) into v_bad_section_counts
  from expected_counts e
  left join actual_counts a on a.lesson_id=e.lesson_id
  where coalesce(a.n,-1)<>e.n;
  if v_bad_section_counts <> 0 then raise exception 'M08 per-lesson section-count verification failed for % lesson(s).',v_bad_section_counts; end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid, '6ec33874-f746-4cc9-8631-249529e01e34'::uuid, 'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid, '320d771e-99f9-4e3a-a828-89d133704df9'::uuid, '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid) and title like 'M08 ·%';
  if v_ti <> 50 then raise exception 'M08 expected 50 TI records, found %.',v_ti; end if;

  select min(n),max(n) into v_min_ti,v_max_ti from(
    select lesson_id,count(*) n from public.academic_teaching_intelligence
    where lesson_id in ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid, '6ec33874-f746-4cc9-8631-249529e01e34'::uuid, 'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid, '320d771e-99f9-4e3a-a828-89d133704df9'::uuid, '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid) and title like 'M08 ·%' group by lesson_id
  )x;
  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'M08 expected 10 TI items per lesson, found range %–%.',v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_rigor from public.academic_lessons
  where id in ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid, '6ec33874-f746-4cc9-8631-249529e01e34'::uuid, 'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid, '320d771e-99f9-4e3a-a828-89d133704df9'::uuid, '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid) and rigor_level not between 1 and 5;
  if v_bad_rigor<>0 then raise exception 'M08 contains rigor levels outside schema range 1–5.'; end if;

  select count(*) into v_bad_sections from public.academic_lesson_sections
  where lesson_id in ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid, '6ec33874-f746-4cc9-8631-249529e01e34'::uuid, 'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid, '320d771e-99f9-4e3a-a828-89d133704df9'::uuid, '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid) and lifecycle_status<>'draft';
  select count(*) into v_bad_ti from public.academic_teaching_intelligence
  where lesson_id in ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid, '6ec33874-f746-4cc9-8631-249529e01e34'::uuid, 'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid, '320d771e-99f9-4e3a-a828-89d133704df9'::uuid, '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid) and title like 'M08 ·%' and lifecycle_status<>'draft';
  select count(*) into v_delivery from public.academic_delivery_bindings
  where lesson_id in ('2d312ea1-1d00-4eaf-9c32-54dc3322fb64'::uuid, '6ec33874-f746-4cc9-8631-249529e01e34'::uuid, 'cbb65140-ec4a-4a63-9de6-e61c765f44c6'::uuid, '320d771e-99f9-4e3a-a828-89d133704df9'::uuid, '2a6febf4-b2eb-4299-82a5-8e029fc8f24a'::uuid) and enabled=true;

  if v_bad_sections<>0 or v_bad_ti<>0 then raise exception 'M08 contains non-draft authored records.'; end if;
  if v_delivery<>0 then raise exception 'M08 delivery is unexpectedly enabled.'; end if;
end;
$verify$;

commit;
