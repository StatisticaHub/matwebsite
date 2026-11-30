-- ============================================================
-- MAT STAT-UG-101 · M03 SCHOLARLY TEACHING PACK v1
-- Discrete Random Variables
--
-- Progressive increase from M02:
--   6 lessons
--   66 scholarly lesson sections (11 per lesson)
--   48 teaching-intelligence records (8 per lesson)
--   derivations + proofs + computation/simulation
--   model-selection diagnostics
--
-- All records remain DRAFT.
-- No delivery target is enabled.
-- ============================================================

begin;

do $identity$
declare
  v_count integer;
begin
  select count(*)
  into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M03'
    and l.id in (
      '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
    );

  if v_count <> 6 then
    raise exception
      'M03 identity gate failed: expected 6 exact lesson IDs, found %.',
      v_count;
  end if;
end;
$identity$;

with lesson_updates (
  id,
  estimated_minutes,
  rigor_level,
  tutor_focus,
  student_focus
) as (
  values
    (
      '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      110,
      4,
      'Build random variables as functions and connect support, PMF, CDF and simulation.',
      'Construct discrete random-variable models and move fluently between PMFs and CDFs.'
    ),
    (
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      115,
      4,
      'Develop expectation as an operator using LOTUS, indicators and linearity.',
      'Calculate and interpret expectation and transformed expectations.'
    ),
    (
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      120,
      5,
      'Derive variance identities, moments and standardisation from first principles.',
      'Compute and interpret variance, moments and standardised variables.'
    ),
    (
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      125,
      5,
      'Derive binomial structure from Bernoulli indicators and diagnose assumption failures.',
      'Derive, calculate, simulate and justify Bernoulli/binomial models.'
    ),
    (
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      130,
      5,
      'Teach waiting-time models, parameterisation discipline and memorylessness.',
      'Derive and apply geometric and negative-binomial models under explicit conventions.'
    ),
    (
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
      135,
      5,
      'Compare rate-based and without-replacement count models and teach model selection by mechanism.',
      'Derive, simulate and distinguish Poisson and hypergeometric models.'
    )
)
update public.academic_lessons l
set
  estimated_minutes = u.estimated_minutes,
  rigor_level = u.rigor_level,
  tutor_focus = u.tutor_focus,
  student_focus = u.student_focus,
  ai_teaching_note =
    'Draft MAT Tutor Academy material. Use for AI teaching only after academic review and explicit ai_tutor delivery approval.',
  updated_at = now()
from lesson_updates u
where l.id = u.id;


-- ===== 12. Random Variables & Probability Mass Functions =====

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'orientation',
  'orientation',
  'From events to numerical random variables',
  $m03_L12_orientation$
M01 and M02 worked primarily with events. Statistics usually moves one step further and studies **numerical functions of random outcomes**.

A random variable is a function

$$
X:\Omega\to\mathbb R.
$$

The function $X$ is fixed; the randomness comes from the realised outcome $\omega\in\Omega$.

By the end of this lesson the learner should be able to distinguish an outcome $\omega$, a random variable $X$, a realised value $x$, the support $\mathcal S_X$, the PMF $p_X$, and the CDF $F_X$.

The conceptual chain is

$$
\omega
\longmapsto
X(\omega)
\longmapsto
\text{distribution of }X.
$$

This is the bridge from event-based probability to statistical modelling.
$m03_L12_orientation$,
  10,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $m03_L12_prerequisite$
A fair coin is tossed three times. Define

$$
X=\text{number of heads}.
$$

The sample space contains eight outcomes, while the support of $X$ is only

$$
\mathcal S_X=\{0,1,2,3\}.
$$

Several outcomes map to the same value. For example,

$$
X(HHT)=X(HTH)=X(THH)=2.
$$

A learner is ready to proceed when they can explain why

$$
\{X=2\}
$$

is an event consisting of several elementary outcomes, whereas $2$ itself is simply a possible numerical value.
$m03_L12_prerequisite$,
  20,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'rv-function',
  'theory',
  'Random variables as functions',
  $m03_L12_rv_function$
Formally, a random variable is a measurable function from the sample space to the real line. At this stage, the key idea is the functional mapping

$$
X:\Omega\to\mathbb R.
$$

If two coins are tossed,

$$
\Omega=\{HH,HT,TH,TT\},
$$

and $X$ counts heads, then

$$
X(HH)=2,\qquad
X(HT)=X(TH)=1,\qquad
X(TT)=0.
$$

The notation

$$
P(X=1)
$$

is shorthand for

$$
P\bigl(\{\omega:X(\omega)=1\}\bigr).
$$

This link between numerical statements and events is fundamental throughout probability theory.
$m03_L12_rv_function$,
  30,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'pmf-support',
  'theory',
  'Discrete support and probability mass functions',
  $m03_L12_pmf_support$
A random variable is **discrete** when its support is finite or countably infinite.

The support is

$$
\mathcal S_X
=
\{x:P(X=x)>0\}.
$$

The probability mass function is

$$
p_X(x)=P(X=x).
$$

A valid PMF satisfies

$$
p_X(x)\ge0
$$

for every $x$, and

$$
\sum_{x\in\mathcal S_X}p_X(x)=1.
$$

Outside the support, the PMF is zero.

Discrete does not mean finite: geometric and Poisson distributions have countably infinite supports.
$m03_L12_pmf_support$,
  40,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'induced-pmf',
  'derivation',
  'Deriving a PMF from the sample space',
  $m03_L12_induced_pmf$
The event corresponding to a value $x$ is the inverse image

$$
X^{-1}(\{x\})
=
\{\omega\in\Omega:X(\omega)=x\}.
$$

Therefore

$$
p_X(x)
=
P(X=x)
=
P\left(X^{-1}(\{x\})\right).
$$

For two fair coin tosses with $X=$ number of heads,

$$
P(X=1)
=
P(\{HT,TH\})
=
\frac24
=
\frac12.
$$

The PMF is therefore obtained by **collecting probability mass from all elementary outcomes that map to the same numerical value**.
$m03_L12_induced_pmf$,
  50,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'cdf',
  'theory',
  'CDFs for discrete random variables',
  $m03_L12_cdf$
The cumulative distribution function is

$$
F_X(x)
=
P(X\le x).
$$

For a discrete random variable,

$$
F_X(x)
=
\sum_{t\le x}p_X(t).
$$

Every CDF is non-decreasing, right-continuous, bounded between 0 and 1, tends to 0 at $-\infty$, and tends to 1 at $+\infty$.

For a discrete variable, point masses are the jump sizes:

$$
P(X=x)
=
F_X(x)-F_X(x^-),
$$

where

$$
F_X(x^-)=\lim_{t\uparrow x}F_X(t).
$$

The CDF provides a representation that later works for both discrete and continuous variables.
$m03_L12_cdf$,
  60,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'worked-dice',
  'worked_example',
  'Worked example: maximum of two dice',
  $m03_L12_worked_dice$
Let two fair dice be rolled and define

$$
X=\max(D_1,D_2).
$$

For $x=1,\ldots,6$,

$$
P(X\le x)
=
P(D_1\le x,D_2\le x)
=
\left(\frac{x}{6}\right)^2.
$$

Hence

$$
F_X(x)=\frac{x^2}{36}.
$$

The PMF follows by differencing:

$$
P(X=x)
=
F_X(x)-F_X(x-1)
=
\frac{x^2-(x-1)^2}{36}
=
\frac{2x-1}{36}.
$$

This example illustrates a useful strategy: derive the CDF first when cumulative events are simpler than exact-value events.
$m03_L12_worked_dice$,
  70,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'worked-normalise',
  'worked_example',
  'Worked example: normalising an unknown PMF',
  $m03_L12_worked_normalise$
Suppose

$$
p_X(x)=c(x+1),
\qquad
x=0,1,2,3.
$$

Impose the normalisation condition:

$$
\sum_{x=0}^3c(x+1)=1.
$$

Therefore

$$
c(1+2+3+4)=1,
$$

so

$$
c=\frac1{10}.
$$

Thus

$$
p_X(x)=\frac{x+1}{10}.
$$

A proposed PMF must satisfy **both** non-negativity and total probability 1. A function that becomes negative cannot be repaired merely by rescaling.
$m03_L12_worked_normalise$,
  80,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'computation',
  'application',
  'R and Python: PMF simulation',
  $m03_L12_computation$
For support

$$
\{0,1,2,3\}
$$

with probabilities

$$
(0.1,0.2,0.3,0.4),
$$

### R

```r
x <- 0:3
p <- c(0.1, 0.2, 0.3, 0.4)

sum(p)

set.seed(42)
draws <- sample(
  x,
  size = 100000,
  replace = TRUE,
  prob = p
)

prop.table(table(draws))
```

### Python

```python
import numpy as np

x = np.array([0, 1, 2, 3])
p = np.array([0.1, 0.2, 0.3, 0.4])

rng = np.random.default_rng(42)
draws = rng.choice(
    x,
    size=100_000,
    p=p
)

np.bincount(draws) / len(draws)
```

Simulation should reproduce the PMF approximately as the number of draws becomes large.
$m03_L12_computation$,
  90,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'misconception',
  'misconception',
  'Common PMF misconceptions',
  $m03_L12_misconception$
Common errors include:

- treating $X$ as one realised value rather than a function;
- confusing the sample space with the support;
- assuming all support values are equally likely;
- forgetting that discrete supports may be infinite;
- treating a PMF as though it were a CDF;
- forgetting to check normalisation.

A useful diagnostic is to ask the learner to explain, in words, the difference between

$$
\omega,\quad X,\quad X(\omega),\quad p_X(x),\quad F_X(x).
$$
$m03_L12_misconception$,
  100,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'mastery',
  'mastery_check',
  'Mastery and transfer challenge',
  $m03_L12_mastery$
A learner has mastered the lesson when they can construct a random variable from an experiment, derive its PMF, verify validity, build its CDF, recover jump probabilities and simulate it computationally.

### Challenge

Roll two fair dice and define

$$
X=|D_1-D_2|.
$$

Determine:

1. the support;
2. the PMF;
3. the CDF.

A high-quality solution should derive counts from ordered die pairs and verify that all PMF values sum to 1.
$m03_L12_mastery$,
  110,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== 13. Expectation of Discrete Random Variables =====

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'orientation',
  'orientation',
  'Expectation as a distributional centre',
  $m03_L13_orientation$
Expectation summarises an entire probability distribution through a probability-weighted average.

For discrete $X$,

$$
E[X]
=
\sum_xx\,p_X(x),
$$

provided the sum is well defined.

Expectation is not necessarily the most likely value, and it need not be a value that $X$ can actually attain.

This lesson develops expectation as a weighted average, a long-run centre, a linear operator, a tool for transformations, and the basis of indicator-variable arguments.
$m03_L13_orientation$,
  10,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $m03_L13_prerequisite$
Suppose

$$
P(X=0)=0.2,\quad
P(X=1)=0.5,\quad
P(X=3)=0.3.
$$

The probability-weighted average is

$$
0(0.2)+1(0.5)+3(0.3)=1.4.
$$

Before continuing, the learner should be fluent with PMFs, summation notation and functions of a random variable such as

$$
g(X)=X^2.
$$
$m03_L13_prerequisite$,
  20,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'definition',
  'theory',
  'Definition and existence of expectation',
  $m03_L13_definition$
For discrete $X$ with support $\mathcal S_X$,

$$
E[X]
=
\sum_{x\in\mathcal S_X}x\,p_X(x).
$$

A standard sufficient condition for finite expectation is

$$
\sum_x|x|p_X(x)<\infty.
$$

Expectation is therefore not guaranteed to be finite for every distribution.

For non-negative random variables, the expectation may equal $+\infty$.

This existence issue becomes increasingly important in heavy-tailed probability models.
$m03_L13_definition$,
  30,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'intuition',
  'intuition',
  'Long-run and centre-of-mass interpretations',
  $m03_L13_intuition$
Under repeated independent sampling from the same distribution, the sample mean tends to stabilise near $E[X]$ under suitable conditions.

This motivates the long-run interpretation

$$
E[X]\approx\text{long-run average outcome}.
$$

A second interpretation treats $p_X(x)$ as probability mass placed at location $x$. Then $E[X]$ is the balancing point or centre of mass.

These interpretations support intuition but do not replace the formal definition.
$m03_L13_intuition$,
  40,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'lotus',
  'derivation',
  'LOTUS: expectation of a transformation',
  $m03_L13_lotus$
If

$$
Y=g(X),
$$

then one could derive the full distribution of $Y$ and calculate its expectation.

Often this is unnecessary.

For discrete $X$,

$$
E[g(X)]
=
\sum_xg(x)p_X(x).
$$

For example,

$$
E[X^2]
=
\sum_xx^2p_X(x).
$$

This result is commonly called the Law of the Unconscious Statistician. It is central to variance, moments and transformed quantities.
$m03_L13_lotus$,
  50,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'linearity',
  'proof',
  'Linearity of expectation',
  $m03_L13_linearity$
For constants $a,b$ and integrable random variables,

$$
E[aX+bY]
=
aE[X]+bE[Y].
$$

Linearity follows by distributing the sum or integral defining expectation.

Crucially,

> independence is not required.

Therefore

$$
E[X_1+\cdots+X_n]
=
\sum_{i=1}^nE[X_i]
$$

even when the variables are dependent, provided the relevant expectations exist.
$m03_L13_linearity$,
  60,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'worked-game',
  'worked_example',
  'Worked example: expected net gain',
  $m03_L13_worked_game$
A game pays £10 with probability $0.1$, £2 with probability $0.4$, and £0 with probability $0.5$.

Let $X$ be the payout.

$$
E[X]
=
10(0.1)+2(0.4)+0(0.5)
=
1.8.
$$

If entry costs £2, define

$$
Y=X-2.
$$

By linearity,

$$
E[Y]
=
E[X]-2
=
-0.2.
$$

The expected net gain is \(-£0.20\) per play. This is a long-run average statement, not a prediction of the next play.
$m03_L13_worked_game$,
  70,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'indicators',
  'application',
  'Indicator variables: counting by expectation',
  $m03_L13_indicators$
For an event $A$, define

$$
I_A=
\begin{cases}
1,&A\text{ occurs},\\
0,&A^c\text{ occurs}.
\end{cases}
$$

Then

$$
E[I_A]=P(A).
$$

If

$$
N=I_1+\cdots+I_m
$$

counts how many events occur, linearity gives

$$
E[N]
=
\sum_{i=1}^mP(I_i=1).
$$

No independence is required.

This technique is extremely powerful in combinatorics, occupancy problems, random graphs and repeated-count arguments.
$m03_L13_indicators$,
  80,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'computation',
  'application',
  'R and Python: exact versus simulated expectation',
  $m03_L13_computation$
Let

$$
P(X=0,1,2,3)
=
(0.1,0.2,0.3,0.4).
$$

### R

```r
x <- 0:3
p <- c(0.1, 0.2, 0.3, 0.4)

EX <- sum(x * p)
EX2 <- sum(x^2 * p)

set.seed(1)
draws <- sample(x, 100000, replace = TRUE, prob = p)
mean(draws)
```

### Python

```python
import numpy as np

x = np.array([0, 1, 2, 3])
p = np.array([0.1, 0.2, 0.3, 0.4])

EX = np.sum(x * p)
EX2 = np.sum(x**2 * p)

rng = np.random.default_rng(1)
draws = rng.choice(x, size=100_000, p=p)
draws.mean()
```

The empirical mean should approach the exact expectation as simulation size increases.
$m03_L13_computation$,
  90,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'misconception',
  'misconception',
  'Expectation misconceptions',
  $m03_L13_misconception$
Typical errors include:

- expectation must be an attainable value;
- expectation equals the mode;
- expectation predicts the next observation;
- linearity requires independence;
- every random variable has a finite mean.

A fair die gives a useful counterexample to the first misconception:

$$
E[X]=3.5,
$$

which is not a possible die outcome.
$m03_L13_misconception$,
  100,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'mastery',
  'mastery_check',
  'Mastery and indicator challenge',
  $m03_L13_mastery$
The learner should be able to calculate $E[X]$, $E[g(X)]$, use linearity, reason with indicators, and interpret expectation both mathematically and substantively.

### Challenge

A random permutation of $n$ objects is selected. Let $I_i$ indicate that object $i$ remains in its original position.

Then

$$
N=\sum_{i=1}^nI_i
$$

counts fixed points.

Since

$$
P(I_i=1)=\frac1n,
$$

we obtain

$$
E[N]
=
n\left(\frac1n\right)
=
1.
$$

No independence among the indicators is required.
$m03_L13_mastery$,
  110,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== 14. Variance, Moments & Standardisation =====

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'orientation',
  'orientation',
  'Variance as second-order structure',
  $m03_L14_orientation$
Expectation gives a centre; variance quantifies dispersion around that centre.

For finite second moment,

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2],
\qquad
\mu=E[X].
$$

This lesson develops variance from its definition, derives the computational identity, proves affine-transformation rules, introduces moments and standardisation, and connects exact calculations to software and simulation.
$m03_L14_orientation$,
  10,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $m03_L14_prerequisite$
Suppose

$$
P(X=0)=0.25,\quad
P(X=2)=0.50,\quad
P(X=4)=0.25.
$$

Then

$$
E[X]=2
$$

and

$$
E[X^2]=6.
$$

The learner should already be able to obtain both quantities using LOTUS. They are the ingredients for

$$
\operatorname{Var}(X)
=
E[X^2]-E[X]^2.
$$
$m03_L14_prerequisite$,
  20,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'definition',
  'theory',
  'Variance and standard deviation',
  $m03_L14_definition$
Let $\mu=E[X]$.

The variance is

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2].
$$

For a discrete variable,

$$
\operatorname{Var}(X)
=
\sum_x(x-\mu)^2p_X(x).
$$

Variance is non-negative.

The standard deviation is

$$
\operatorname{SD}(X)
=
\sqrt{\operatorname{Var}(X)}.
$$

Variance is expressed in squared units; standard deviation returns to the original units.
$m03_L14_definition$,
  30,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'identity',
  'derivation',
  'Deriving the computational identity',
  $m03_L14_identity$
Starting from

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2],
$$

expand:

$$
(X-\mu)^2
=
X^2-2\mu X+\mu^2.
$$

Taking expectations gives

$$
\operatorname{Var}(X)
=
E[X^2]-2\mu E[X]+\mu^2.
$$

Since $E[X]=\mu$,

$$
\operatorname{Var}(X)
=
E[X^2]-\mu^2
=
E[X^2]-[E[X]]^2.
$$

This identity is computationally convenient and conceptually important.
$m03_L14_identity$,
  40,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'affine',
  'proof',
  'Affine transformations of variance',
  $m03_L14_affine$
Let

$$
Y=aX+b.
$$

Then

$$
E[Y]=aE[X]+b.
$$

Therefore

$$
Y-E[Y]
=
a(X-E[X]).
$$

Hence

$$
\operatorname{Var}(aX+b)
=
a^2\operatorname{Var}(X).
$$

Adding $b$ changes location but not dispersion.

Multiplying by $a$ multiplies standard deviation by $|a|$ and variance by $a^2$.
$m03_L14_affine$,
  50,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'moments',
  'theory',
  'Raw and central moments',
  $m03_L14_moments$
The $k$th raw moment is

$$
E[X^k].
$$

The $k$th central moment is

$$
E[(X-\mu)^k].
$$

Important examples are:

$$
E[X]
$$

for location and

$$
E[(X-\mu)^2]
$$

for variance.

Higher moments help describe asymmetry and tail behaviour and later connect to moment-generating functions and asymptotic theory.
$m03_L14_moments$,
  60,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'standardisation',
  'theory',
  'Standardisation',
  $m03_L14_standardisation$
If

$$
E[X]=\mu
$$

and

$$
\operatorname{SD}(X)=\sigma>0,
$$

define

$$
Z=\frac{X-\mu}{\sigma}.
$$

Then

$$
E[Z]=0
$$

and

$$
\operatorname{Var}(Z)=1.
$$

Standardisation produces a dimensionless scale and enables comparisons between variables originally measured in different units.
$m03_L14_standardisation$,
  70,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'worked-example',
  'worked_example',
  'Worked example: variance from a PMF',
  $m03_L14_worked_example$
Suppose

$$
P(X=0)=0.2,\quad
P(X=1)=0.5,\quad
P(X=3)=0.3.
$$

Then

$$
E[X]=1.4,
$$

and

$$
E[X^2]
=
0+0.5+2.7
=
3.2.
$$

Therefore

$$
\operatorname{Var}(X)
=
3.2-(1.4)^2
=
1.24.
$$

The standard deviation is

$$
\sqrt{1.24}\approx1.114.
$$
$m03_L14_worked_example$,
  80,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'computation',
  'application',
  'R and Python: theoretical and empirical variance',
  $m03_L14_computation$
### R

```r
x <- c(0, 1, 3)
p <- c(0.2, 0.5, 0.3)

EX <- sum(x * p)
EX2 <- sum(x^2 * p)

VX <- EX2 - EX^2

set.seed(7)
draws <- sample(x, 100000, replace = TRUE, prob = p)

mean(draws)
var(draws)
```

### Python

```python
import numpy as np

x = np.array([0, 1, 3])
p = np.array([0.2, 0.5, 0.3])

EX = np.sum(x * p)
EX2 = np.sum(x**2 * p)
VX = EX2 - EX**2

rng = np.random.default_rng(7)
draws = rng.choice(x, size=100_000, p=p)

draws.mean()
draws.var(ddof=0)
```

Software denominator conventions must be distinguished from the theoretical population variance.
$m03_L14_computation$,
  90,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'misconception',
  'misconception',
  'Variance misconceptions',
  $m03_L14_misconception$
Common mistakes include:

- claiming $\operatorname{Var}(aX)=a\operatorname{Var}(X)$;
- believing adding a constant changes variance;
- confusing variance with standard deviation;
- ignoring squared units;
- assuming zero variance implies zero mean;
- confusing theoretical variance with sample-variance estimators.

The correct scaling rule is

$$
\operatorname{Var}(aX+b)=a^2\operatorname{Var}(X).
$$
$m03_L14_misconception$,
  100,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'mastery',
  'mastery_check',
  'Mastery and transformation challenge',
  $m03_L14_mastery$
The learner should be able to derive the shortcut identity, prove transformation rules, compute moments, standardise variables and reconcile theory with software.

### Challenge

Let

$$
Y=3X-5.
$$

If

$$
E[X]=4
$$

and

$$
\operatorname{Var}(X)=2,
$$

then

$$
E[Y]=7
$$

and

$$
\operatorname{Var}(Y)=18.
$$

A high-quality solution derives these results rather than merely quoting rules.
$m03_L14_mastery$,
  110,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== 15. Bernoulli & Binomial Distributions =====

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'orientation',
  'orientation',
  'Bernoulli trials and binomial counts',
  $m03_L15_orientation$
A Bernoulli variable models one binary trial. A binomial variable counts successes over repeated independent Bernoulli trials with a common success probability.

This lesson derives the PMF from combinatorics, derives moments using indicator variables, and emphasises the assumptions required before applying the model.
$m03_L15_orientation$,
  10,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'bernoulli',
  'theory',
  'Bernoulli distribution',
  $m03_L15_bernoulli$
If

$$
X\sim\operatorname{Bernoulli}(p),
$$

then

$$
P(X=1)=p,
\qquad
P(X=0)=1-p.
$$

The PMF is

$$
P(X=x)
=
p^x(1-p)^{1-x},
\qquad
x\in\{0,1\}.
$$

Expectation and variance are

$$
E[X]=p,
$$

$$
\operatorname{Var}(X)=p(1-p).
$$

A Bernoulli variable is an indicator variable for an event of probability $p$.
$m03_L15_bernoulli$,
  20,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'construction',
  'theory',
  'Constructing a binomial variable',
  $m03_L15_construction$
Let

$$
X_1,\ldots,X_n
$$

be independent Bernoulli variables with common success probability $p$.

Then

$$
X=X_1+\cdots+X_n
$$

counts the number of successes and

$$
X\sim\operatorname{Binomial}(n,p).
$$

The assumptions are:

1. fixed $n$;
2. binary trial outcome;
3. constant $p$;
4. independent trials.

These assumptions are part of the model, not optional details.
$m03_L15_construction$,
  30,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'pmf',
  'derivation',
  'Deriving the binomial PMF',
  $m03_L15_pmf$
For exactly $x$ successes:

- choose which $x$ of the $n$ positions are successes;
- multiply the probability of one particular success/failure arrangement.

There are

$$
\binom nx
$$

such arrangements.

Each has probability

$$
p^x(1-p)^{n-x}.
$$

Therefore

$$
P(X=x)
=
\binom nx
p^x(1-p)^{n-x},
\qquad
x=0,\ldots,n.
$$
$m03_L15_pmf$,
  40,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'mean',
  'proof',
  'Deriving the binomial mean with indicators',
  $m03_L15_mean$
Write

$$
X=I_1+\cdots+I_n.
$$

Each indicator has expectation

$$
E[I_i]=p.
$$

By linearity,

$$
E[X]
=
\sum_{i=1}^nE[I_i]
=
np.
$$

Linearity of expectation itself does not require independence.
$m03_L15_mean$,
  50,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'variance',
  'proof',
  'Deriving the binomial variance',
  $m03_L15_variance$
Because the indicators are independent,

$$
\operatorname{Var}(X)
=
\sum_{i=1}^n\operatorname{Var}(I_i).
$$

Each Bernoulli indicator has variance

$$
p(1-p).
$$

Hence

$$
\operatorname{Var}(X)
=
np(1-p).
$$

This derivation shows exactly where independence enters.
$m03_L15_variance$,
  60,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'worked-example',
  'worked_example',
  'Worked example: treatment responders',
  $m03_L15_worked_example$
Suppose 20 independent patients respond with probability

$$
p=0.3.
$$

Let $X$ be the number of responders.

Then

$$
X\sim\operatorname{Binomial}(20,0.3).
$$

For exactly 8 responders,

$$
P(X=8)
=
\binom{20}{8}(0.3)^8(0.7)^{12}.
$$

Also,

$$
E[X]=6,
$$

and

$$
\operatorname{Var}(X)=4.2.
$$
$m03_L15_worked_example$,
  70,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'diagnostics',
  'application',
  'When the binomial model fails',
  $m03_L15_diagnostics$
A binomial model may fail when:

- success probabilities vary across trials;
- trials are dependent;
- the number of trials is random or determined by a stopping rule;
- sampling is without replacement from a non-negligible finite population;
- the outcome is not genuinely binary.

In applied work, choosing a named distribution requires understanding the data-generating mechanism.
$m03_L15_diagnostics$,
  80,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'computation',
  'application',
  'R and Python: exact binomial probability and simulation',
  $m03_L15_computation$
For

$$
X\sim\operatorname{Binomial}(20,0.3),
$$

### R

```r
dbinom(8, size = 20, prob = 0.3)
pbinom(8, size = 20, prob = 0.3)

set.seed(10)
x <- rbinom(100000, size = 20, prob = 0.3)

mean(x)
var(x)
```

### Python

```python
import numpy as np
from scipy.stats import binom

binom.pmf(8, n=20, p=0.3)
binom.cdf(8, n=20, p=0.3)

rng = np.random.default_rng(10)
x = rng.binomial(20, 0.3, size=100_000)

x.mean()
x.var()
```
$m03_L15_computation$,
  90,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'misconception',
  'misconception',
  'Bernoulli/binomial misconceptions',
  $m03_L15_misconception$
Binary data are not automatically binomial.

The ordinary binomial requires fixed $n$, constant $p$ and independent trials.

Other common errors include:

- treating sampling without replacement as independent;
- assuming $np$ must be an integer;
- forgetting the combinatorial coefficient;
- interpreting $p$ as the observed sample proportion rather than a model parameter.
$m03_L15_misconception$,
  100,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'mastery',
  'mastery_check',
  'Mastery and model-selection challenge',
  $m03_L15_mastery$
The learner should derive the binomial PMF and moments, calculate exact probabilities, simulate the model and defend every model assumption.

### Challenge

Decide whether the ordinary binomial model is appropriate for:

1. 50 independent tosses of one fixed coin;
2. 20 outcomes from members of the same household cluster;
3. 10 cards sampled without replacement;
4. 100 independent manufactured items from a stable process.

The answer must be justified from mechanism, not simply from the presence of binary outcomes.
$m03_L15_mastery$,
  110,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== 16. Geometric & Negative Binomial Distributions =====

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'orientation',
  'orientation',
  'Waiting-time distributions',
  $m03_L16_orientation$
The binomial model fixes a number of trials and counts successes. Geometric and negative-binomial models instead fix a success target and count how long we wait.

This lesson emphasises stopping rules, parameterisation discipline, memorylessness and the relationship between the geometric and negative-binomial families.
$m03_L16_orientation$,
  10,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'parameterisation',
  'theory',
  'Parameterisation conventions',
  $m03_L16_parameterisation$
For a geometric model, one convention counts trials until first success:

$$
X\in\{1,2,\ldots\},
$$

$$
P(X=x)=(1-p)^{x-1}p.
$$

Another counts failures before first success:

$$
Y\in\{0,1,\ldots\},
$$

$$
P(Y=y)=(1-p)^yp.
$$

The variables satisfy

$$
X=Y+1.
$$

A solution must state the convention explicitly.
$m03_L16_parameterisation$,
  20,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'geometric-pmf',
  'derivation',
  'Deriving the geometric PMF',
  $m03_L16_geometric_pmf$
If the first success occurs on trial $x$, then the first $x-1$ trials must fail and the $x$th must succeed.

Under independent Bernoulli trials,

$$
P(X=x)
=
(1-p)^{x-1}p.
$$

The probabilities sum to 1 because

$$
p\sum_{k=0}^\infty(1-p)^k=1.
$$
$m03_L16_geometric_pmf$,
  30,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'memoryless',
  'proof',
  'Memorylessness',
  $m03_L16_memoryless$
For the trials-until-success convention,

$$
P(X>s+t\mid X>s)
=
P(X>t).
$$

Since

$$
P(X>k)=(1-p)^k,
$$

we obtain

$$
\frac{(1-p)^{s+t}}{(1-p)^s}
=
(1-p)^t.
$$

Thus past failures do not change the future waiting-time distribution under the model assumptions.
$m03_L16_memoryless$,
  40,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'geometric-moments',
  'derivation',
  'Geometric expectation and variance',
  $m03_L16_geometric_moments$
For a positive integer-valued random variable,

$$
E[X]
=
\sum_{k=0}^\infty P(X>k).
$$

For geometric $X$,

$$
P(X>k)=(1-p)^k.
$$

Hence

$$
E[X]
=
\sum_{k=0}^\infty(1-p)^k
=
\frac1p.
$$

The variance is

$$
\operatorname{Var}(X)
=
\frac{1-p}{p^2}.
$$
$m03_L16_geometric_moments$,
  50,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'negative-pmf',
  'derivation',
  'Deriving the negative-binomial PMF',
  $m03_L16_negative_pmf$
Let $X$ be the trial on which the $r$th success occurs.

For $X=x$:

- trial $x$ must be a success;
- among the first $x-1$ trials, exactly $r-1$ must be successes.

Therefore

$$
P(X=x)
=
\binom{x-1}{r-1}
p^r
(1-p)^{x-r},
$$

for

$$
x=r,r+1,\ldots.
$$

The geometric distribution is the special case $r=1$.
$m03_L16_negative_pmf$,
  60,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'negative-moments',
  'theory',
  'Negative-binomial moments from geometric sums',
  $m03_L16_negative_moments$
Represent the waiting time to the $r$th success as

$$
X=G_1+\cdots+G_r,
$$

where the $G_i$ are independent geometric waiting times.

Then

$$
E[X]
=
\frac rp,
$$

and

$$
\operatorname{Var}(X)
=
\frac{r(1-p)}{p^2}.
$$

This decomposition is structurally cleaner than deriving the moments directly from the PMF.
$m03_L16_negative_moments$,
  70,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'worked-example',
  'worked_example',
  'Worked example: third success on trial seven',
  $m03_L16_worked_example$
Suppose independent attempts succeed with probability

$$
p=0.4.
$$

Let $X$ be the trial on which the third success occurs.

Then

$$
P(X=7)
=
\binom62
(0.4)^3
(0.6)^4.
$$

The first six trials must contain exactly two successes, and trial seven must be the third.
$m03_L16_worked_example$,
  80,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'computation',
  'application',
  'R and Python: parameterisation-aware simulation',
  $m03_L16_computation$
### R

`rgeom()` returns failures before the first success.

```r
set.seed(12)

y <- rgeom(100000, prob = 0.4)
x <- y + 1

mean(x)

z <- rnbinom(
  100000,
  size = 3,
  prob = 0.4
)
```

### Python

NumPy's `geometric` returns trials until first success.

```python
import numpy as np

rng = np.random.default_rng(12)

x = rng.geometric(
    p=0.4,
    size=100_000
)

z = rng.negative_binomial(
    n=3,
    p=0.4,
    size=100_000
)
```

Software conventions must be aligned before comparing results.
$m03_L16_computation$,
  90,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'misconception',
  'misconception',
  'Waiting-time misconceptions',
  $m03_L16_misconception$
Common errors include:

- assuming geometric support always begins at zero;
- forgetting to state whether failures or trials are counted;
- interpreting repeated failures as making success "due";
- assuming all software uses identical negative-binomial conventions;
- confusing fixed-trial and fixed-success stopping rules.

The stopping rule determines the appropriate family.
$m03_L16_misconception$,
  100,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'mastery',
  'mastery_check',
  'Mastery and parameterisation challenge',
  $m03_L16_mastery$
The learner should derive both PMFs, prove memorylessness, derive geometric expectation, obtain negative-binomial moments through geometric sums and use software with explicit parameter conventions.

### Challenge

If

$$
p=0.2,
$$

the probability that the fourth success occurs on trial 10 is

$$
\binom93
(0.2)^4
(0.8)^6.
$$

A complete solution explains why the first nine trials contain exactly three successes.
$m03_L16_mastery$,
  110,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== 17. Poisson & Hypergeometric Distributions =====

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'orientation',
  'orientation',
  'Poisson and hypergeometric: counts from different mechanisms',
  $m03_L17_orientation$
Poisson and hypergeometric variables are both counts, but their mechanisms differ fundamentally.

Poisson models events accumulating over an exposure with a rate.

Hypergeometric models successes in sampling without replacement from a finite population.

The objective is not only to calculate probabilities but to choose the correct family from the generating mechanism.
$m03_L17_orientation$,
  10,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'poisson-pmf',
  'theory',
  'Poisson distribution',
  $m03_L17_poisson_pmf$
For $\lambda>0$,

$$
X\sim\operatorname{Poisson}(\lambda)
$$

has PMF

$$
P(X=x)
=
e^{-\lambda}\frac{\lambda^x}{x!},
\qquad
x=0,1,2,\ldots.
$$

Its mean and variance are both

$$
\lambda.
$$

The parameter $\lambda$ is interpreted relative to the exposure window. A rate of 3 events per hour corresponds to expected count 6 over two hours.
$m03_L17_poisson_pmf$,
  20,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'poisson-normalise',
  'proof',
  'Normalising the Poisson PMF',
  $m03_L17_poisson_normalise$
Using the exponential power series,

$$
e^\lambda
=
\sum_{x=0}^\infty\frac{\lambda^x}{x!},
$$

we obtain

$$
\sum_{x=0}^\infty
e^{-\lambda}\frac{\lambda^x}{x!}
=
e^{-\lambda}e^\lambda
=
1.
$$

Thus the Poisson PMF is correctly normalised.
$m03_L17_poisson_normalise$,
  30,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'poisson-moments',
  'derivation',
  'Deriving Poisson mean and variance',
  $m03_L17_poisson_moments$
For

$$
X\sim\operatorname{Poisson}(\lambda),
$$

$$
E[X]
=
\sum_{x=1}^\infty
x e^{-\lambda}
\frac{\lambda^x}{x!}
=
\lambda.
$$

Using the factorial moment,

$$
E[X(X-1)]
=
\lambda^2.
$$

Therefore

$$
E[X^2]
=
\lambda^2+\lambda,
$$

and

$$
\operatorname{Var}(X)
=
\lambda.
$$
$m03_L17_poisson_moments$,
  40,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'poisson-structure',
  'application',
  'Rate, exposure and Poisson additivity',
  $m03_L17_poisson_structure$
If independent counts satisfy

$$
X_1\sim\operatorname{Poisson}(\lambda_1),
\qquad
X_2\sim\operatorname{Poisson}(\lambda_2),
$$

then

$$
X_1+X_2
\sim
\operatorname{Poisson}(\lambda_1+\lambda_2).
$$

This structure is useful for event counts over disjoint periods or regions.

Applications include calls per hour, mutations per region, infections per person-time and defects per batch.
$m03_L17_poisson_structure$,
  50,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'hypergeometric',
  'derivation',
  'Deriving the hypergeometric PMF',
  $m03_L17_hypergeometric$
Suppose a finite population contains $N$ items, $K$ of which are successes. Draw $n$ items uniformly without replacement.

If

$$
X=\text{number of sampled successes},
$$

then

$$
P(X=x)
=
\frac{
\binom Kx
\binom{N-K}{n-x}
}{
\binom Nn
}.
$$

The numerator selects the success and non-success items; the denominator counts all possible samples.
$m03_L17_hypergeometric$,
  60,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'hyper-moments',
  'theory',
  'Hypergeometric moments and finite-population correction',
  $m03_L17_hyper_moments$
For

$$
X\sim\operatorname{Hypergeometric}(N,K,n),
$$

$$
E[X]
=
n\frac KN.
$$

The variance is

$$
\operatorname{Var}(X)
=
n\frac KN
\left(1-\frac KN\right)
\frac{N-n}{N-1}.
$$

The factor

$$
\frac{N-n}{N-1}
$$

is the finite-population correction.

It reflects the negative dependence induced by sampling without replacement.
$m03_L17_hyper_moments$,
  70,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'comparison',
  'theory',
  'Binomial, hypergeometric and Poisson model selection',
  $m03_L17_comparison$
Use **binomial** for fixed independent binary trials with constant $p$.

Use **hypergeometric** for finite-population sampling without replacement.

Use **Poisson** for counts accumulated over exposure under an approximately stable event rate.

A count response alone is not enough to choose a distribution.

The data-generating mechanism determines the model family.

### Approximation bridges

If

$$
X\sim\operatorname{Binomial}(n,p)
$$

with large $n$, small $p$ and

$$
np\approx\lambda,
$$

then the Poisson distribution can approximate the binomial.

Likewise, when a small fraction of a large population is sampled without replacement, the hypergeometric distribution may be approximated by

$$
\operatorname{Binomial}\left(n,\frac KN\right).
$$

These are approximations, not identities. Their quality depends on the parameter regime.
$m03_L17_comparison$,
  80,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'worked-example',
  'worked_example',
  'Worked example: audit sampling',
  $m03_L17_worked_example$
A batch contains

$$
N=100
$$

items with

$$
K=8
$$

defectives.

An auditor samples

$$
n=10
$$

without replacement.

Then

$$
X\sim\operatorname{Hypergeometric}(100,8,10).
$$

The probability of exactly two defectives is

$$
P(X=2)
=
\frac{
\binom82
\binom{92}{8}
}{
\binom{100}{10}
}.
$$

The expected number of defectives is

$$
10\left(\frac8{100}\right)=0.8.
$$
$m03_L17_worked_example$,
  90,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'computation',
  'application',
  'R and Python: Poisson and hypergeometric simulation',
  $m03_L17_computation$
### R

```r
dpois(4, lambda = 3)

set.seed(21)
xp <- rpois(100000, lambda = 3)

mean(xp)
var(xp)

dhyper(2, m = 8, n = 92, k = 10)

xh <- rhyper(
  100000,
  m = 8,
  n = 92,
  k = 10
)
```

### Python

```python
import numpy as np
from scipy.stats import poisson, hypergeom

poisson.pmf(4, mu=3)
hypergeom.pmf(2, M=100, n=8, N=10)

rng = np.random.default_rng(21)

xp = rng.poisson(3, size=100_000)

xh = rng.hypergeometric(
    ngood=8,
    nbad=92,
    nsample=10,
    size=100_000
)
```
$m03_L17_computation$,
  100,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'mastery',
  'mastery_check',
  'M03 synthesis and distribution-selection challenge',
  $m03_L17_mastery$
A learner has mastered M03 when they can move from a data-generating mechanism to:

1. a random variable;
2. a support;
3. a PMF;
4. expectation and variance;
5. a named distribution when appropriate;
6. exact and simulated calculations.

Choose the most natural first model for:

- fixed independent trials: **binomial**;
- waiting until the third success: **negative binomial**;
- finite sampling without replacement: **hypergeometric**;
- event counts over exposure: **Poisson**;
- waiting until first success: **geometric**.

A high-level answer justifies each choice from assumptions.
$m03_L17_mastery$,
  110,
  'draft'
)
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

delete from public.academic_teaching_intelligence
where lesson_id in (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
)
and title like 'M03 ·%';

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'teaching_strategy',
  'M03 · L12 · Teaching progression',
  $m03_L12_ti_1$
Move from explicit outcomes to the mapping X(ω), then to support, PMF and CDF. Require the learner to build the PMF before introducing compact notation. Finish by comparing exact probabilities with simulation.
$m03_L12_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'explanation_variant',
  'M03 · L12 · Explanation variants',
  $m03_L12_ti_2$
Functional: X maps outcomes to numbers. Distributional: the PMF moves probability mass onto numerical values. Graphical: PMF bars are point masses and the CDF accumulates them. Computational: support and probability arrays generate random draws.
$m03_L12_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'misconception',
  'M03 · L12 · Misconception diagnostic',
  $m03_L12_ti_3$
Ask whether X=2 is a value or an event. The value is 2; the event is {X=2}. If the learner confuses support with sample space, return to an explicit outcome-to-value table.
$m03_L12_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'diagnostic_question',
  'M03 · L12 · Concept diagnostic',
  $m03_L12_ti_4$
Define a random variable, support, PMF and CDF. State PMF validity conditions. Recover a point mass from a CDF jump.
$m03_L12_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'intervention_strategy',
  'M03 · L12 · Intervention strategy',
  $m03_L12_ti_5$
For mapping confusion, group elementary outcomes by their X value and sum probability mass within each group before writing any PMF formula.
$m03_L12_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'socratic_sequence',
  'M03 · L12 · Socratic sequence',
  $m03_L12_ti_6$
What is random before X is defined? What numerical feature do we care about? Which outcomes map to the same value? How much mass do they contribute? What happens when we accumulate mass up to x?
$m03_L12_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'diagnostic_question',
  'M03 · L12 · Modelling and computation diagnostic',
  $m03_L12_ti_7$
Given a small simulation, identify the support and probability vector, predict empirical frequencies, and detect any invalid probability vector.
$m03_L12_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  70
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
  'mastery_criterion',
  'M03 · L12 · Mastery criterion',
  $m03_L12_ti_8$
The learner can derive and validate a discrete distribution from an experiment and reconcile PMF, CDF and simulation.
$m03_L12_ti_8$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  80
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'teaching_strategy',
  'M03 · L13 · Teaching progression',
  $m03_L13_ti_1$
Teach expectation as weighted averaging before treating E as an operator. Introduce LOTUS after basic PMF calculations and use indicator variables to demonstrate the reach of linearity.
$m03_L13_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'explanation_variant',
  'M03 · L13 · Explanation variants',
  $m03_L13_ti_2$
Weighted average, long-run average, centre of mass, linear operator, and indicator expectation are complementary interpretations.
$m03_L13_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'misconception',
  'M03 · L13 · Misconception diagnostic',
  $m03_L13_ti_3$
Ask whether expectation must be attainable and whether linearity needs independence. Use a fair die and a dependent pair of variables to diagnose misconceptions.
$m03_L13_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'diagnostic_question',
  'M03 · L13 · Concept diagnostic',
  $m03_L13_ti_4$
Compute E[X], E[X²], E[g(X)], use linearity, and state a condition for finite expectation.
$m03_L13_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'intervention_strategy',
  'M03 · L13 · Intervention strategy',
  $m03_L13_ti_5$
If the learner is formula-bound, replace x by g(x) in the weighted-average calculation and let them reconstruct LOTUS.
$m03_L13_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'socratic_sequence',
  'M03 · L13 · Socratic sequence',
  $m03_L13_ti_6$
If Y=g(X), what value does Y take whenever X=x? How much probability is attached there? Do we need the full PMF of Y to average g(X)?
$m03_L13_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'diagnostic_question',
  'M03 · L13 · Modelling and computation diagnostic',
  $m03_L13_ti_7$
Compare an exact expectation with a small Monte Carlo estimate and explain sampling variation rather than treating discrepancy as contradiction.
$m03_L13_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  70
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
  'mastery_criterion',
  'M03 · L13 · Mastery criterion',
  $m03_L13_ti_8$
The learner can calculate and interpret expectation, use LOTUS and indicators, and apply linearity without unnecessary independence assumptions.
$m03_L13_ti_8$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  80
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'teaching_strategy',
  'M03 · L14 · Teaching progression',
  $m03_L14_ti_1$
Start from squared deviations around the mean, derive the shortcut, then derive affine rules and standardisation. Require units and interpretation at every stage.
$m03_L14_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'explanation_variant',
  'M03 · L14 · Explanation variants',
  $m03_L14_ti_2$
Variance can be explained as squared deviation, second central moment, computational identity, or transformation rule.
$m03_L14_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'misconception',
  'M03 · L14 · Misconception diagnostic',
  $m03_L14_ti_3$
Ask whether Var(3X)=3Var(X). If yes, derive the scaling rule from first principles. Also distinguish theoretical variance from software sample variance.
$m03_L14_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'diagnostic_question',
  'M03 · L14 · Concept diagnostic',
  $m03_L14_ti_4$
Derive Var(X)=E[X²]-E[X]², derive Var(aX+b), define moments and standardise a variable.
$m03_L14_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'intervention_strategy',
  'M03 · L14 · Intervention strategy',
  $m03_L14_ti_5$
If variance and SD are conflated, require explicit units. If sample and population variance are conflated, label the random variable distribution separately from an observed-data estimator.
$m03_L14_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'socratic_sequence',
  'M03 · L14 · Socratic sequence',
  $m03_L14_ti_6$
What happens to deviations if all values are shifted? What happens if all values are doubled? What does squaring those deviations do to variance?
$m03_L14_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'diagnostic_question',
  'M03 · L14 · Modelling and computation diagnostic',
  $m03_L14_ti_7$
Compare exact variance with R `var()` and NumPy `var(ddof=0)`, and explain denominator conventions.
$m03_L14_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
  'mastery_criterion',
  'M03 · L14 · Mastery criterion',
  $m03_L14_ti_8$
The learner can derive, compute and interpret variance, moments and standardisation and reconcile formulas with software.
$m03_L14_ti_8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'teaching_strategy',
  'M03 · L15 · Teaching progression',
  $m03_L15_ti_1$
Build binomial from Bernoulli indicators. Derive the combinatorial coefficient and moments. Test all four binomial assumptions on applied scenarios.
$m03_L15_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'explanation_variant',
  'M03 · L15 · Explanation variants',
  $m03_L15_ti_2$
Trial view, indicator-sum view, combinatorial view, and simulation view should all lead to the same model.
$m03_L15_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'misconception',
  'M03 · L15 · Misconception diagnostic',
  $m03_L15_ti_3$
Binary outcomes are not sufficient for a binomial model. Diagnose independence, constant p, fixed n and replacement structure.
$m03_L15_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'diagnostic_question',
  'M03 · L15 · Concept diagnostic',
  $m03_L15_ti_4$
Derive the PMF, mean and variance; state assumptions; compute exact probabilities.
$m03_L15_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'intervention_strategy',
  'M03 · L15 · Intervention strategy',
  $m03_L15_ti_5$
If the binomial coefficient appears mysterious, calculate one exact success/failure sequence first and then count how many sequences have the same number of successes.
$m03_L15_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'socratic_sequence',
  'M03 · L15 · Socratic sequence',
  $m03_L15_ti_6$
What is the probability of one particular sequence with x successes? How many such sequences exist? Why can their probabilities be added?
$m03_L15_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'diagnostic_question',
  'M03 · L15 · Modelling and computation diagnostic',
  $m03_L15_ti_7$
Classify clustered binary data, without-replacement sampling, changing-p trials and independent fixed-p trials.
$m03_L15_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
  'mastery_criterion',
  'M03 · L15 · Mastery criterion',
  $m03_L15_ti_8$
The learner derives the model and can defend or reject it from the data-generating process.
$m03_L15_ti_8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'teaching_strategy',
  'M03 · L16 · Teaching progression',
  $m03_L16_ti_1$
Contrast fixed-trial and fixed-success stopping rules. State parameterisation before every calculation and use memorylessness as a conceptual test.
$m03_L16_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'explanation_variant',
  'M03 · L16 · Explanation variants',
  $m03_L16_ti_2$
Waiting-time, failures-count and sum-of-geometric views should be connected explicitly.
$m03_L16_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'misconception',
  'M03 · L16 · Misconception diagnostic',
  $m03_L16_ti_3$
Ask whether geometric support starts at zero or one. The answer depends on the convention. Check software parameterisation before computation.
$m03_L16_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'diagnostic_question',
  'M03 · L16 · Concept diagnostic',
  $m03_L16_ti_4$
Derive geometric and negative-binomial PMFs, prove memorylessness and derive moments.
$m03_L16_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'intervention_strategy',
  'M03 · L16 · Intervention strategy',
  $m03_L16_ti_5$
Use a two-column translation table: failures before success versus trial number of success. Resolve off-by-one errors before any algebra.
$m03_L16_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'socratic_sequence',
  'M03 · L16 · Socratic sequence',
  $m03_L16_ti_6$
If first success is on trial x, what happened before x? If the rth success is on trial x, how many successes occurred among the first x-1 trials?
$m03_L16_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'diagnostic_question',
  'M03 · L16 · Modelling and computation diagnostic',
  $m03_L16_ti_7$
Given R and Python code, identify whether the software counts failures or trials and predict the theoretical mean.
$m03_L16_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
  'mastery_criterion',
  'M03 · L16 · Mastery criterion',
  $m03_L16_ti_8$
The learner can move safely across parameterisations and explain the role of the stopping rule.
$m03_L16_ti_8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'teaching_strategy',
  'M03 · L17 · Teaching progression',
  $m03_L17_ti_1$
Teach Poisson and hypergeometric side by side to force mechanism-based distribution selection rather than formula recognition.
$m03_L17_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'explanation_variant',
  'M03 · L17 · Explanation variants',
  $m03_L17_ti_2$
Poisson is rate-over-exposure; hypergeometric is finite-population sampling without replacement; binomial is independent repeated trials.
$m03_L17_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'misconception',
  'M03 · L17 · Misconception diagnostic',
  $m03_L17_ti_3$
A variable being a count does not imply Poisson. Require the learner to identify the generating mechanism.
$m03_L17_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'diagnostic_question',
  'M03 · L17 · Concept diagnostic',
  $m03_L17_ti_4$
Normalise the Poisson PMF, derive its moments, derive the hypergeometric PMF and explain the finite-population correction.
$m03_L17_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'intervention_strategy',
  'M03 · L17 · Intervention strategy',
  $m03_L17_ti_5$
Remove distribution names and ask: fixed trials? fixed successes? finite population? without replacement? stable event rate over exposure? Name the distribution only after mechanism classification.
$m03_L17_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'socratic_sequence',
  'M03 · L17 · Socratic sequence',
  $m03_L17_ti_6$
Is there a finite population? Are draws without replacement? Is the count generated over time or exposure? Is there a fixed number of independent trials?
$m03_L17_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'diagnostic_question',
  'M03 · L17 · Modelling and computation diagnostic',
  $m03_L17_ti_7$
Simulate binomial, Poisson and hypergeometric counts with similar means and compare variances and mechanisms.
$m03_L17_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values (
  'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid,
  'mastery_criterion',
  'M03 · L17 · Mastery criterion',
  $m03_L17_ti_8$
The learner can derive both families, use approximations conditionally and select models from assumptions rather than appearance.
$m03_L17_ti_8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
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
  v_bad_sections integer;
  v_bad_ti integer;
  v_delivery integer;
begin
  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M03'
    and l.lesson_number between 12 and 17;

  if v_lessons <> 6 then
    raise exception 'M03 expected 6 lessons, found %.', v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections
  where lesson_id in (
    '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
  );

  if v_sections <> 66 then
    raise exception
      'M03 expected 66 scholarly sections, found %.',
      v_sections;
  end if;

  select min(n), max(n)
  into v_min_sections, v_max_sections
  from (
    select lesson_id, count(*) as n
    from public.academic_lesson_sections
    where lesson_id in (
      '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
    )
    group by lesson_id
  ) x;

  if v_min_sections <> 11 or v_max_sections <> 11 then
    raise exception
      'M03 expected exactly 11 sections per lesson, found range %–%.',
      v_min_sections, v_max_sections;
  end if;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in (
    '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
  )
    and title like 'M03 ·%';

  if v_ti <> 48 then
    raise exception
      'M03 expected 48 teaching-intelligence records, found %.',
      v_ti;
  end if;

  select min(n), max(n)
  into v_min_ti, v_max_ti
  from (
    select lesson_id, count(*) as n
    from public.academic_teaching_intelligence
    where lesson_id in (
      '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
    )
      and title like 'M03 ·%'
    group by lesson_id
  ) x;

  if v_min_ti <> 8 or v_max_ti <> 8 then
    raise exception
      'M03 expected exactly 8 teaching-intelligence items per lesson, found range %–%.',
      v_min_ti, v_max_ti;
  end if;

  select count(*)
  into v_bad_sections
  from public.academic_lesson_sections
  where lesson_id in (
    '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
  )
    and lifecycle_status <> 'draft';

  if v_bad_sections <> 0 then
    raise exception 'M03 contains non-draft scholarly sections.';
  end if;

  select count(*)
  into v_bad_ti
  from public.academic_teaching_intelligence
  where lesson_id in (
    '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
  )
    and title like 'M03 ·%'
    and lifecycle_status <> 'draft';

  if v_bad_ti <> 0 then
    raise exception 'M03 contains non-draft teaching intelligence.';
  end if;

  select count(*)
  into v_delivery
  from public.academic_delivery_bindings
  where lesson_id in (
    '1e77d32a-b6d4-4885-95de-147dad863a69'::uuid,
      '815f3eed-6c4d-4364-9c29-daf18b3fc089'::uuid,
      '5ce1cf59-1cc3-4ea2-aef2-f65c7c6150f2'::uuid,
      'ca38a572-7434-4ab3-8fba-4da466291e71'::uuid,
      '20681bf2-f258-4b1b-b428-b97a07ab13e5'::uuid,
      'f43d52a3-0fcd-44ed-b921-68b189018277'::uuid
  )
    and enabled = true;

  if v_delivery <> 0 then
    raise exception 'M03 delivery is unexpectedly enabled.';
  end if;
end;
$verify$;

commit;
