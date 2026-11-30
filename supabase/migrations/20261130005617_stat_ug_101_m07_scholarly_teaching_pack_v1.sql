-- MAT STAT-UG-101 M07 · Expectation, Inequalities & Convergence
-- 102 scholarly sections · 50 teaching-intelligence records · 6 visuals
begin;

do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101'
    and m.module_key='M07'
    and l.id in (
      '97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,
      'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,
      '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,
      '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,
      'f43a33d2-dc71-4257-b870-f82377796017'::uuid
    );
  if v_count <> 5 then
    raise exception 'M07 identity gate failed: expected 5 exact lesson IDs, found %.',v_count;
  end if;
end;
$identity$;

with lesson_updates(id,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,190,5,'Deepen expectation as a linear operator and use indicators to convert counting, matching and occupancy questions into tractable sums.','Exploit linearity without unnecessary independence assumptions and solve counting problems by expressing totals as sums of indicators.'),
('b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,205,5,'Develop conditional expectation from conditional distributions to random-variable-valued prediction, with discrete, continuous and structural viewpoints.','Compute and interpret conditional expectations, use conditional LOTUS and structural properties, and recognise conditioning as information updating.'),
('99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,200,5,'Build total expectation and total variance as decomposition laws for mixtures, hierarchical models and within-versus-between uncertainty.','Apply and derive the tower and total-variance laws, interpret their components and use them to analyse mixture and hierarchical models.'),
('7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,210,5,'Develop probability inequalities from first principles, emphasising assumptions, proof structure, equality cases and the difference between exact probabilities and universal bounds.','Derive and apply Markov, Chebyshev and Jensen inequalities, assess bound sharpness and connect inequalities to concentration and convergence arguments.'),
('f43a33d2-dc71-4257-b870-f82377796017'::uuid,220,5,'Build a rigorous hierarchy of almost-sure, probability, mean-square and distributional convergence, with implication proofs, counterexamples and asymptotic interpretation.','Distinguish convergence modes, prove key implications, diagnose invalid converses and connect LLN/CLT statements to the correct asymptotic language.')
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'orientation','orientation','Expectation is linear before it is computational',
$m07_L35_orientation$
Expectation is best understood as a **linear operator**. For integrable random variables $X_1,\ldots,X_n$ and constants $a_1,\ldots,a_n$,

$$
E\!\left[\sum_{i=1}^n a_iX_i\right]=\sum_{i=1}^n a_iE[X_i].
$$

No independence assumption appears. Indicator variables then turn many counting questions into sums whose expectations are immediate.

![Indicator variables turn counts into sums](/academic/stat-ug-101/m07/indicator-linearity.svg)
$m07_L35_orientation$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_L35_prerequisite$
The learner should know expectation for discrete and continuous variables, variance, Bernoulli variables and basic event algebra.

Diagnostic: ask whether $E[X+Y]=E[X]+E[Y]$ requires $X$ and $Y$ to be independent. If the learner says yes, the central misconception of this lesson has been identified.
$m07_L35_prerequisite$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'linearity','theory','Finite linearity of expectation',
$m07_L35_linearity$
For integrable $X$ and $Y$ and constants $a,b$,

$$
E[aX+bY]=aE[X]+bE[Y].
$$

Repeated application gives finite linearity for arbitrary finite sums. In particular,

$$
E\left[\frac1n\sum_{i=1}^n X_i\right]
=\frac1n\sum_{i=1}^nE[X_i].
$$

This identity is algebraic; dependence changes variances and joint probabilities, not linearity itself.
$m07_L35_linearity$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'proof','proof','Why linearity holds',
$m07_L35_proof$
For discrete variables with joint PMF $p(x,y)$,

$$
E[aX+bY]
=\sum_x\sum_y(ax+by)p(x,y).
$$

Distribute the sum:

$$
=a\sum_xx\sum_yp(x,y)+b\sum_yy\sum_xp(x,y)
=aE[X]+bE[Y].
$$

The continuous proof is the analogous application of linearity of integration.
$m07_L35_proof$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'dependence','theory','Linearity does not require independence',
$m07_L35_dependence$
Let $Y=X$. Then $X$ and $Y$ are maximally dependent, yet

$$
E[X+Y]=E[2X]=2E[X]=E[X]+E[Y].
$$

Independence becomes important for statements such as

$$
E[XY]=E[X]E[Y]
$$

and for simplifying variances of sums, but not for expectation of a sum.
$m07_L35_dependence$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'indicator','theory','Indicators convert events into random variables',
$m07_L35_indicator$
For an event $A$, define

$$
I_A=\mathbf 1_A=
\begin{cases}
1,&A\text{ occurs},\\
0,&A\text{ does not occur}.
\end{cases}
$$

Then

$$
E[I_A]=1\cdot P(A)+0\cdot P(A^c)=P(A).
$$

This simple identity is the engine behind the indicator method.
$m07_L35_indicator$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'counts','derivation','Every finite count can be written as a sum of indicators',
$m07_L35_counts$
Suppose $N$ counts how many of events $A_1,\ldots,A_m$ occur. Then

$$
N=\sum_{i=1}^m I_{A_i}.
$$

Therefore

$$
E[N]=\sum_{i=1}^mP(A_i).
$$

The events may be dependent. This is often much easier than deriving the full distribution of $N$.
$m07_L35_counts$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'binomial','application','Binomial expectation from indicators',
$m07_L35_binomial$
Let $X$ count successes in $n$ Bernoulli trials and write

$$
X=I_1+\cdots+I_n,
$$

where $I_i$ indicates success on trial $i$. If each trial has success probability $p$,

$$
E[X]=\sum_{i=1}^nE[I_i]=np.
$$

Independence is needed for the usual Binomial distribution, but the expectation $np$ only needs the marginal success probabilities to equal $p$.
$m07_L35_binomial$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'heterogeneous','application','Poisson-binomial expectation without identical probabilities',
$m07_L35_heterogeneous$
If trial $i$ has success probability $p_i$, possibly with dependence among trials, then for the total number of successes

$$
X=\sum_{i=1}^n I_i
$$

we still have

$$
E[X]=\sum_{i=1}^n p_i.
$$

This illustrates why indicator methods remain useful far beyond textbook Binomial assumptions.
$m07_L35_heterogeneous$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'fixed-points','worked_example','Worked example: expected fixed points of a random permutation',
$m07_L35_fixed_points$
Choose a permutation of $\{1,\ldots,n\}$ uniformly at random. Let $I_i$ indicate that element $i$ remains in position $i$ and let

$$
F=\sum_{i=1}^n I_i.
$$

For each $i$,

$$
P(I_i=1)=\frac1n.
$$

Hence

$$
E[F]=\sum_{i=1}^n\frac1n=1.
$$

The indicators are dependent, but that does not affect the expectation calculation.
$m07_L35_fixed_points$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'matching','worked_example','Worked example: matching pairs',
$m07_L35_matching$
Suppose $n$ people independently choose one of $m$ categories uniformly. Let $N$ be the number of unordered pairs choosing the same category.

For each pair $i<j$, define $I_{ij}$ to indicate a match. Then

$$
N=\sum_{i<j}I_{ij},\qquad P(I_{ij}=1)=\frac1m.
$$

Therefore

$$
E[N]=\binom n2\frac1m.
$$

This avoids finding the complicated distribution of the total number of matching pairs.
$m07_L35_matching$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'occupancy','application','Occupancy via empty-box indicators',
$m07_L35_occupancy$
Throw $n$ balls independently and uniformly into $m$ boxes. Let $E_j$ indicate that box $j$ is empty. Then the number of empty boxes is

$$
Z=\sum_{j=1}^mE_j.
$$

Since

$$
P(E_j=1)=\left(1-\frac1m\right)^n,
$$

we obtain

$$
E[Z]=m\left(1-\frac1m\right)^n.
$$
$m07_L35_occupancy$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'pair-counting','application','Pair counting and second-order indicators',
$m07_L35_pair_counting$
Many statistics count pairs, edges or collisions. Write

$$
T=\sum_{i<j}I_{ij}
$$

where $I_{ij}$ marks whether pair $(i,j)$ has the desired property. Then

$$
E[T]=\sum_{i<j}P(I_{ij}=1).
$$

The difficulty moves from deriving a distribution for $T$ to calculating a single-pair probability.
$m07_L35_pair_counting$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'tail-sum','proof','Tail-sum expectation from indicators',
$m07_L35_tail_sum$
For a non-negative integer-valued random variable $X$,

$$
X=\sum_{k=1}^{\infty}\mathbf 1\{X\ge k\}.
$$

Taking expectations gives the tail-sum identity

$$
E[X]=\sum_{k=1}^{\infty}P(X\ge k),
$$

provided the interchange is justified. This is the discrete analogue of the survival-integral formula from M04.
$m07_L35_tail_sum$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'random-sums','theory','Random sums: conditioning before invoking a theorem',
$m07_L35_random_sums$
For a random sum

$$
S=\sum_{i=1}^{N}X_i,
$$

a tempting formula is $E[S]=E[N]E[X_1]$. That conclusion needs assumptions. A safe route is to condition on $N$:

$$
E[S\mid N=n]=E[X_1+\cdots+X_n\mid N=n].
$$

Under suitable independence and identical-mean assumptions this becomes $n\mu$, leading later to Wald-type identities through total expectation.
$m07_L35_random_sums$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'computation','application','Simulation check for indicator counts',
$m07_L35_computation$
### R
```r
set.seed(35)
n <- 20; m <- 5; B <- 50000
z <- replicate(B, {
  x <- sample.int(m, n, replace=TRUE)
  sum(outer(x, x, "==")[upper.tri(matrix(0,n,n))])
})
mean(z)
choose(n,2)/m
```

### Python
```python
import numpy as np
rng = np.random.default_rng(35)
n, m, B = 20, 5, 50000
counts = []
for _ in range(B):
    x = rng.integers(0, m, n)
    counts.append(sum(x[i] == x[j] for i in range(n) for j in range(i+1,n)))
np.mean(counts), n*(n-1)/(2*m)
```
$m07_L35_computation$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'misconception','misconception','Common expectation and indicator errors',
$m07_L35_misconception$
Frequent errors include requiring independence for linearity, confusing $E[I_A]$ with $I_A$, forgetting that an indicator's expectation is a probability, double-counting unordered pairs, and deriving an entire count distribution when only its expectation is needed.

A strong habit is: **define the count first, then decompose it into atomic indicators**.
$m07_L35_misconception$,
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
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'mastery','mastery_check','Mastery synthesis',
$m07_L35_mastery$
A learner has mastered Lesson 35 when they can use linearity without independence, represent counts as indicator sums, compute expectations through marginal event probabilities, and recognise when conditioning or a tail-sum representation is more efficient than direct enumeration.

The core chain is

$$
\text{count}=\sum I_i
\quad\Longrightarrow\quad
E[\text{count}]=\sum P(I_i=1).
$$
$m07_L35_mastery$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'orientation','orientation','Conditional expectation is expectation after information',
$m07_L36_orientation$
Conditional expectation answers: **what should we expect once some information is known?** If $Y$ is observed, then

$$
E[X\mid Y]
$$

is itself a random variable because its value depends on the realised value of $Y$.

![Conditional expectation as information-dependent prediction](/academic/stat-ug-101/m07/conditional-expectation.svg)
$m07_L36_orientation$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_L36_prerequisite$
The learner should be comfortable with conditional probability, joint/marginal distributions, conditional PMFs/PDFs, expectation and functions of random variables.

Diagnostic: ask whether $E[X\mid Y]$ is always a number. It is generally a function of $Y$; only $E[X\mid Y=y]$ is a number for a specified $y$.
$m07_L36_prerequisite$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'event','theory','Conditioning on an event',
$m07_L36_event$
For an event $A$ with $P(A)>0$, conditional expectation is the expectation under the conditional distribution:

$$
E[X\mid A]
=\sum_x xP(X=x\mid A)
$$

in the discrete case, or

$$
E[X\mid A]=\int x f_{X\mid A}(x)\,dx
$$

in the continuous case.
$m07_L36_event$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'discrete','theory','Conditional expectation given a discrete variable',
$m07_L36_discrete$
For discrete $X,Y$ and any $y$ with $P(Y=y)>0$,

$$
E[X\mid Y=y]
=\sum_x x\,P(X=x\mid Y=y).
$$

Define

$$
m(y)=E[X\mid Y=y].
$$

Then the random variable $E[X\mid Y]$ is $m(Y)$.
$m07_L36_discrete$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'continuous','theory','Conditional expectation with a conditional density',
$m07_L36_continuous$
When a conditional density exists,

$$
E[X\mid Y=y]
=\int_{-\infty}^{\infty}x f_{X\mid Y}(x\mid y)\,dx.
$$

The support of $X\mid Y=y$ may depend on $y$, so the integration limits are part of the conditioning problem rather than a cosmetic detail.
$m07_L36_continuous$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'joint-route','derivation','From a joint law to conditional expectation',
$m07_L36_joint_route$
For a joint density,

$$
f_{X\mid Y}(x\mid y)=\frac{f_{X,Y}(x,y)}{f_Y(y)}
$$

whenever $f_Y(y)>0$. Therefore

$$
E[X\mid Y=y]
=\frac{\int x f_{X,Y}(x,y)\,dx}{f_Y(y)}.
$$

The numerator is a first-moment marginalisation; the denominator normalises the conditional slice.
$m07_L36_joint_route$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'conditional-lotus','derivation','Conditional LOTUS',
$m07_L36_conditional_lotus$
For a measurable transformation $g$,

$$
E[g(X)\mid Y=y]
=\sum_x g(x)P(X=x\mid Y=y)
$$

or

$$
E[g(X)\mid Y=y]
=\int g(x)f_{X\mid Y}(x\mid y)\,dx.
$$

As with ordinary LOTUS, one need not derive the distribution of $g(X)$ first.
$m07_L36_conditional_lotus$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'linearity','theory','Linearity survives conditioning',
$m07_L36_linearity$
For integrable $X,Z$ and constants $a,b$,

$$
E[aX+bZ\mid Y]
=aE[X\mid Y]+bE[Z\mid Y].
$$

Conditional expectation is therefore linear just like ordinary expectation.
$m07_L36_linearity$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'known','proof','Taking out what is known',
$m07_L36_known$
If $h(Y)$ is a function of the conditioning variable, then it is already known once $Y$ is known. Under suitable integrability,

$$
E[h(Y)X\mid Y]=h(Y)E[X\mid Y].
$$

A particularly important special case is

$$
E[h(Y)\mid Y]=h(Y).
$$
$m07_L36_known$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'independence','theory','Independence removes the update',
$m07_L36_independence$
If $X$ and $Y$ are independent and $E|X|<\infty$, then the conditional distribution of $X$ given $Y=y$ is the same as the marginal distribution. Hence

$$
E[X\mid Y]=E[X].
$$

The conditional expectation is then constant: observing $Y$ provides no predictive information about $X$.
$m07_L36_independence$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'discrete-worked','worked_example','Worked example: conditional mean from a joint table',
$m07_L36_discrete_worked$
Suppose the joint PMF is

| | $Y=0$ | $Y=1$ |
|---|---:|---:|
| $X=0$ | 0.20 | 0.10 |
| $X=1$ | 0.20 | 0.30 |
| $X=2$ | 0.05 | 0.15 |

Then $P(Y=1)=0.55$ and

$$
E[X\mid Y=1]
=\frac{0(0.10)+1(0.30)+2(0.15)}{0.55}
=\frac{0.60}{0.55}.
$$

The calculation uses the conditional column, not the marginal PMF of $X$.
$m07_L36_discrete_worked$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'continuous-worked','worked_example','Worked example: triangular support',
$m07_L36_continuous_worked$
Let

$$
f_{X,Y}(x,y)=2,
\qquad 0<y<x<1.
$$

For fixed $0<y<1$, the conditional support is $y<x<1$. First

$$
f_Y(y)=\int_y^1 2\,dx=2(1-y).
$$

Thus

$$
f_{X\mid Y}(x\mid y)=\frac1{1-y},\qquad y<x<1,
$$

and

$$
E[X\mid Y=y]=\frac{1+y}{2}.
$$
$m07_L36_continuous_worked$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'prediction','theory','Conditional expectation as a predictor',
$m07_L36_prediction$
Among all square-integrable functions $g(Y)$, the conditional mean $E[X\mid Y]$ minimises mean squared prediction error:

$$
E\big[(X-g(Y))^2\big].
$$

This makes conditional expectation the canonical least-squares predictor of $X$ using information in $Y$.
$m07_L36_prediction$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'orthogonality','proof','Prediction error has zero conditional mean',
$m07_L36_orthogonality$
Let

$$
R=X-E[X\mid Y].
$$

Then

$$
E[R\mid Y]
=E[X\mid Y]-E[X\mid Y]=0.
$$

Consequently, for suitable functions $h(Y)$,

$$
E\{R\,h(Y)\}=0.
$$

This orthogonality viewpoint foreshadows regression and projection methods.
$m07_L36_orthogonality$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'variance-preview','theory','Conditional variance',
$m07_L36_variance_preview$
Conditional variance measures residual uncertainty after observing $Y$:

$$
\operatorname{Var}(X\mid Y)
=E[X^2\mid Y]-\{E[X\mid Y]\}^2.
$$

It is also a random variable because the remaining uncertainty may depend on the observed value of $Y$.
$m07_L36_variance_preview$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'nested','theory','Nested information and iterated conditioning',
$m07_L36_nested$
If information set $\mathcal G$ is contained in richer information $\mathcal H$, then conditioning in stages satisfies

$$
E\big[E[X\mid\mathcal H]\mid\mathcal G\big]
=E[X\mid\mathcal G].
$$

For ordinary random variables this appears as tower identities such as conditioning first on $(Y,Z)$ and then on $Y$.
$m07_L36_nested$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'mixture','application','Conditional expectation in mixture models',
$m07_L36_mixture$
Suppose a latent group $G$ determines a group-specific mean $\mu_g$. Then

$$
E[X\mid G=g]=\mu_g.
$$

The random variable $E[X\mid G]$ takes the group mean corresponding to the realised group. This viewpoint becomes central in hierarchical models and the total-variance decomposition.
$m07_L36_mixture$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'computation','application','Computing conditional means from simulated data',
$m07_L36_computation$
### R
```r
set.seed(36)
y <- rbinom(100000, 1, 0.4)
x <- 2 + 3*y + rnorm(100000)
tapply(x, y, mean)
```

### Python
```python
import numpy as np
rng = np.random.default_rng(36)
y = rng.binomial(1, 0.4, 100000)
x = 2 + 3*y + rng.normal(size=100000)
[x[y==k].mean() for k in [0,1]]
```

Simulation estimates $E[X\mid Y=0]$ and $E[X\mid Y=1]$ by subgroup averages.
$m07_L36_computation$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'misconception','misconception','Common conditional-expectation errors',
$m07_L36_misconception$
Frequent errors include treating $E[X\mid Y]$ as a constant, confusing $E[X\mid Y]$ with $E[Y\mid X]$, using marginal rather than conditional support, cancelling conditioning without independence, and taking a random factor outside the conditional expectation when it is not determined by the conditioning information.
$m07_L36_misconception$,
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
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'mastery','mastery_check','Mastery synthesis',
$m07_L36_mastery$
A learner has mastered conditional expectation when they can construct it from a conditional law, recognise it as a function of the conditioning information, use linearity and the “take out what is known” rule, interpret it as a predictor, and move between discrete, continuous and hierarchical examples.
$m07_L36_mastery$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'orientation','orientation','Expectation and variance decompose across information',
$m07_L37_orientation$
Conditioning can simplify a problem and then be averaged away. Two fundamental identities are

$$
E[X]=E\{E[X\mid Y]\}
$$

and

$$
\operatorname{Var}(X)
=E\{\operatorname{Var}(X\mid Y)\}
+\operatorname{Var}\{E[X\mid Y]\}.
$$

![Total expectation and total variance decomposition](/academic/stat-ug-101/m07/total-variance.svg)
$m07_L37_orientation$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_L37_prerequisite$
The learner should understand conditional expectation as a random variable, conditional variance, marginalisation and ordinary variance identities.

Diagnostic: ask what is random in $E[X\mid Y]$. If the answer is “nothing,” revisit Lesson 36 before using the total laws.
$m07_L37_prerequisite$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'toe','theory','Law of total expectation',
$m07_L37_toe$
For integrable $X$,

$$
E[X]=E\big[E[X\mid Y]\big].
$$

This is also called the **tower property** or **law of iterated expectations**. It says that averaging the conditional mean over the distribution of the conditioning variable recovers the overall mean.
$m07_L37_toe$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'toe-discrete','derivation','Discrete derivation of total expectation',
$m07_L37_toe_discrete$
For discrete $Y$,

$$
E[E[X\mid Y]]
=\sum_y E[X\mid Y=y]P(Y=y).
$$

Substitute the conditional expectation:

$$
=\sum_y\sum_x xP(X=x\mid Y=y)P(Y=y)
=\sum_x\sum_y xP(X=x,Y=y)
=E[X].
$$
$m07_L37_toe_discrete$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'toe-continuous','derivation','Continuous derivation by integration',
$m07_L37_toe_continuous$
When densities exist,

$$
E[E[X\mid Y]]
=\int \left(\int x f_{X\mid Y}(x\mid y)\,dx\right)f_Y(y)\,dy.
$$

Using

$$
f_{X\mid Y}(x\mid y)f_Y(y)=f_{X,Y}(x,y)
$$

reduces this to the joint integral for $E[X]$.
$m07_L37_toe_continuous$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'partition','theory','Total expectation over a partition',
$m07_L37_partition$
If $A_1,\ldots,A_k$ form a partition with positive probabilities, then

$$
E[X]=\sum_{j=1}^kE[X\mid A_j]P(A_j).
$$

This is often the most practical form when a population consists of identifiable strata or regimes.
$m07_L37_partition$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'mixture','application','Mixture means are weighted component means',
$m07_L37_mixture$
If $G$ selects component $g$ with probability $\pi_g$ and

$$
E[X\mid G=g]=\mu_g,
$$

then

$$
E[X]=\sum_g\pi_g\mu_g.
$$

This is the expectation analogue of marginalising a mixture distribution.
$m07_L37_mixture$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'random-sum','application','Random sums via total expectation',
$m07_L37_random_sum$
Let

$$
S=\sum_{i=1}^{N}X_i,
$$

where $N$ is independent of iid $X_i$ with mean $\mu$. Conditional on $N$,

$$
E[S\mid N]=N\mu.
$$

Therefore

$$
E[S]=E[N\mu]=\mu E[N].
$$

The theorem emerges naturally from conditioning rather than memorisation.
$m07_L37_random_sum$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'total-variance','theory','Law of total variance',
$m07_L37_total_variance$
For square-integrable $X$,

$$
\operatorname{Var}(X)
=E\big[\operatorname{Var}(X\mid Y)\big]
+\operatorname{Var}\big(E[X\mid Y]\big).
$$

The first term is average **within-group** uncertainty. The second is **between-group** variation in conditional means.
$m07_L37_total_variance$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'variance-proof','proof','Deriving total variance',
$m07_L37_variance_proof$
Start from

$$
\operatorname{Var}(X)=E[X^2]-E[X]^2.
$$

Since

$$
\operatorname{Var}(X\mid Y)
=E[X^2\mid Y]-E[X\mid Y]^2,
$$

we have

$$
E[X^2\mid Y]
=\operatorname{Var}(X\mid Y)+E[X\mid Y]^2.
$$

Take expectations and subtract $E[X]^2$ to obtain the decomposition.
$m07_L37_variance_proof$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'within-between','theory','Within and between variation',
$m07_L37_within_between$
Write

$$
m(Y)=E[X\mid Y].
$$

Then total variance says

$$
\text{total variability}
=	ext{average residual variability}
+	ext{variability of conditional means}.
$$

Conditioning cannot create variance; it partitions the total uncertainty into explainable and residual components.
$m07_L37_within_between$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'bernoulli-mixture','worked_example','Worked example: Bernoulli with a random success probability',
$m07_L37_bernoulli_mixture$
Suppose $X\mid P=p\sim\operatorname{Bernoulli}(p)$. Then

$$
E[X\mid P]=P,
\qquad
\operatorname{Var}(X\mid P)=P(1-P).
$$

Hence

$$
E[X]=E[P]
$$

and

$$
\operatorname{Var}(X)
=E[P(1-P)]+\operatorname{Var}(P).
$$

The second term captures heterogeneity in success probabilities.
$m07_L37_bernoulli_mixture$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'poisson-mixture','worked_example','Poisson mixtures and overdispersion',
$m07_L37_poisson_mixture$
Suppose

$$
X\mid\Lambda\sim\operatorname{Poisson}(\Lambda).
$$

Then

$$
E[X\mid\Lambda]=\Lambda,
\qquad
\operatorname{Var}(X\mid\Lambda)=\Lambda.
$$

Therefore

$$
E[X]=E[\Lambda],
$$

and

$$
\operatorname{Var}(X)=E[\Lambda]+\operatorname{Var}(\Lambda).
$$

A random rate produces variance exceeding the mean unless $\Lambda$ is constant.
$m07_L37_poisson_mixture$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'hierarchical','application','Hierarchical models through variance decomposition',
$m07_L37_hierarchical$
In clustered data, let $G$ identify a group. Then

$$
E[\operatorname{Var}(X\mid G)]
$$

measures average within-group variation, while

$$
\operatorname{Var}(E[X\mid G])
$$

measures heterogeneity between group means. This same conceptual split underlies random-effects models and intraclass correlation.
$m07_L37_hierarchical$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'prediction','theory','Explained variance and prediction',
$m07_L37_prediction$
Because

$$
\operatorname{Var}(E[X\mid Y])\le \operatorname{Var}(X),
$$

one can interpret the ratio

$$
\frac{\operatorname{Var}(E[X\mid Y])}{\operatorname{Var}(X)}
$$

as the fraction of marginal variance attributable to variation in the conditional mean, when the quantities are finite and the interpretation is scientifically appropriate.
$m07_L37_prediction$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'covariance-extension','theory','Conditional covariance extension',
$m07_L37_covariance_extension$
For square-integrable $X,Z$,

$$
\operatorname{Cov}(X,Z)
=E[\operatorname{Cov}(X,Z\mid Y)]
+\operatorname{Cov}(E[X\mid Y],E[Z\mid Y]).
$$

Total variance is the special case $Z=X$. This extension separates within-condition and between-condition association.
$m07_L37_covariance_extension$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'worked-strata','worked_example','Worked example: two strata',
$m07_L37_worked_strata$
Suppose $P(G=0)=0.7$, $P(G=1)=0.3$ with

$$
E[X\mid G=0]=10,\quad \operatorname{Var}(X\mid G=0)=4,
$$

$$
E[X\mid G=1]=20,\quad \operatorname{Var}(X\mid G=1)=9.
$$

Then

$$
E[X]=0.7(10)+0.3(20)=13.
$$

The within component is $0.7(4)+0.3(9)=5.5$ and the between component is

$$
0.7(10-13)^2+0.3(20-13)^2=21.
$$

Thus $\operatorname{Var}(X)=26.5$.
$m07_L37_worked_strata$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'computation','application','Computational decomposition check',
$m07_L37_computation$
### Python
```python
import numpy as np
p = np.array([.7,.3])
mu = np.array([10.,20.])
var = np.array([4.,9.])
overall = np.sum(p*mu)
within = np.sum(p*var)
between = np.sum(p*(mu-overall)**2)
overall, within, between, within+between
```

The calculation should be organised by the decomposition rather than by expanding a mixture density unnecessarily.
$m07_L37_computation$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'misconception','misconception','Common total-law errors',
$m07_L37_misconception$
Frequent errors include forgetting the outer expectation, averaging conditional variances without weights, omitting the between-group variance term, confusing $\operatorname{Var}(E[X\mid Y])$ with $E[X\mid Y]^2$, and applying random-sum formulas without checking independence or integrability assumptions.
$m07_L37_misconception$,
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
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'mastery','mastery_check','Mastery synthesis',
$m07_L37_mastery$
A learner has mastered Lesson 37 when they can condition on a useful variable, compute a simpler conditional mean/variance, average back to the marginal scale, and interpret total variance as within-plus-between uncertainty in mixtures and hierarchical models.
$m07_L37_mastery$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'orientation','orientation','Inequalities trade precision for universality',
$m07_L38_orientation$
Probability inequalities provide guaranteed bounds when an exact distribution is unavailable or unnecessary. They are driven by limited information such as non-negativity, a mean, a variance or convexity.

![Markov, Chebyshev and Jensen as structural bounds](/academic/stat-ug-101/m07/probability-inequalities.svg)
$m07_L38_orientation$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_L38_prerequisite$
The learner should know expectation, variance, indicators and basic convexity.

Diagnostic: ask whether a probability bound must equal the true probability. Inequalities provide guarantees; they are often conservative and need not be close to the truth.
$m07_L38_prerequisite$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'markov','theory','Markov inequality',
$m07_L38_markov$
If $X\ge0$ almost surely and $a>0$, then

$$
P(X\ge a)\le \frac{E[X]}{a}.
$$

The non-negativity assumption is essential. Markov uses only one numerical summary: the mean.
$m07_L38_markov$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'markov-proof','proof','Markov from a pointwise indicator bound',
$m07_L38_markov_proof$
For $X\ge0$,

$$
X\ge a\mathbf 1\{X\ge a\}.
$$

Taking expectations gives

$$
E[X]\ge aP(X\ge a),
$$

and hence

$$
P(X\ge a)\le \frac{E[X]}{a}.
$$

The proof shows why indicators are a natural bridge between random variables and event probabilities.
$m07_L38_markov_proof$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'markov-tight','theory','When Markov can be tight',
$m07_L38_markov_tight$
Markov is not automatically crude. For example, if

$$
P(X=a)=p,\qquad P(X=0)=1-p,
$$

then $E[X]=ap$ and

$$
P(X\ge a)=p=\frac{E[X]}a.
$$

Equality is possible because the proof's pointwise bound can itself be exact.
$m07_L38_markov_tight$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'chebyshev','theory','Chebyshev inequality',
$m07_L38_chebyshev$
If $X$ has finite mean $\mu$ and variance $\sigma^2$, then for $k>0$,

$$
P(|X-\mu|\ge k)\le \frac{\sigma^2}{k^2}.
$$

Equivalently, for $c>0$,

$$
P(|X-\mu|\ge c\sigma)\le \frac1{c^2}.
$$
$m07_L38_chebyshev$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'chebyshev-proof','proof','Chebyshev is Markov applied to squared deviation',
$m07_L38_chebyshev_proof$
The random variable

$$
Y=(X-\mu)^2
$$

is non-negative and has expectation $E[Y]=\sigma^2$. Apply Markov at threshold $k^2$:

$$
P((X-\mu)^2\ge k^2)
\le\frac{\sigma^2}{k^2}.
$$

Since the event is equivalent to $|X-\mu|\ge k$, Chebyshev follows.
$m07_L38_chebyshev_proof$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'central-bound','application','Guaranteed central mass',
$m07_L38_central_bound$
Chebyshev can be rewritten as

$$
P(|X-\mu|<c\sigma)\ge1-\frac1{c^2}.
$$

For $c=2$, at least $75\%$ of probability lies within two standard deviations of the mean; for $c=3$, at least $8/9\approx88.9\%$ lies within three.

These are universal lower bounds, not normal-distribution percentages.
$m07_L38_central_bound$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'cantelli','theory','One-sided Chebyshev: Cantelli inequality',
$m07_L38_cantelli$
A useful refinement is Cantelli's inequality. For $a>0$,

$$
P(X-\mu\ge a)
\le\frac{\sigma^2}{\sigma^2+a^2}.
$$

It is one-sided and can be sharper than applying the symmetric Chebyshev bound to an upper-tail question.
$m07_L38_cantelli$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'wlln-preview','application','Chebyshev gives a weak law of large numbers',
$m07_L38_wlln_preview$
Let $X_1,\ldots,X_n$ be iid with mean $\mu$ and finite variance $\sigma^2$. Then

$$
E[\bar X_n]=\mu,
\qquad
\operatorname{Var}(\bar X_n)=\frac{\sigma^2}{n}.
$$

For any $\varepsilon>0$, Chebyshev gives

$$
P(|\bar X_n-\mu|\ge\varepsilon)
\le\frac{\sigma^2}{n\varepsilon^2}\to0.
$$

Thus $\bar X_n\to\mu$ in probability.
$m07_L38_wlln_preview$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'jensen','theory','Jensen inequality',
$m07_L38_jensen$
If $\phi$ is convex and the relevant expectations exist, then

$$
\phi(E[X])\le E[\phi(X)].
$$

For concave $\phi$, the inequality reverses.

Jensen compares “transform after averaging” with “average after transforming.”
$m07_L38_jensen$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'convexity','theory','Convexity is the geometric engine',
$m07_L38_convexity$
A convex function lies below each chord joining two points on its graph. For differentiable convex $\phi$, every tangent line is a global lower bound:

$$
\phi(x)\ge \phi(m)+\phi'(m)(x-m).
$$

Set $m=E[X]$ and average both sides to obtain Jensen.
$m07_L38_convexity$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'jensen-proof','proof','Jensen proof from a supporting tangent',
$m07_L38_jensen_proof$
With $m=E[X]$ and differentiable convex $\phi$,

$$
\phi(X)\ge\phi(m)+\phi'(m)(X-m).
$$

Taking expectations,

$$
E[\phi(X)]
\ge\phi(m)+\phi'(m)(E[X]-m)
=\phi(E[X]).
$$

The general theorem extends beyond differentiable functions via supporting lines/subgradients.
$m07_L38_jensen_proof$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'equality','theory','Equality conditions in Jensen',
$m07_L38_equality$
If $\phi$ is strictly convex, Jensen is an equality only when $X$ is almost surely constant, subject to standard regularity conditions.

If $\phi$ is linear on the region where $X$ varies, equality can also occur without degeneracy.

Understanding equality conditions is part of understanding the inequality itself.
$m07_L38_equality$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'examples','application','Jensen examples',
$m07_L38_examples$
Because $x^2$ is convex,

$$
(E[X])^2\le E[X^2],
$$

which is equivalent to non-negative variance.

Because $\log x$ is concave on $x>0$,

$$
E[\log X]\le\log E[X].
$$

Exponentiating yields a geometric-mean versus arithmetic-mean relationship.
$m07_L38_examples$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'moment-bounds','application','Generating additional bounds by choosing a transform',
$m07_L38_moment_bounds$
Markov can be applied to any non-negative transform. If $h(X)\ge0$ and $h$ is increasing on the relevant tail, then

$$
P(X\ge a)
=P(h(X)\ge h(a))
\le\frac{E[h(X)]}{h(a)}.
$$

Choosing $h(x)=x^2$ yields second-moment bounds; choosing exponential transforms leads toward Chernoff bounds in more advanced probability.
$m07_L38_moment_bounds$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'compare','worked_example','Worked comparison: exact normal tail versus universal bounds',
$m07_L38_compare$
Suppose $X$ has mean $0$ and variance $1$. Chebyshev guarantees

$$
P(|X|\ge2)\le\frac14.
$$

If we additionally know $X\sim N(0,1)$, the exact probability is about $0.0455$.

The difference is not a defect: Chebyshev must remain valid for **every** distribution with the same finite variance.
$m07_L38_compare$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'selection','application','Which inequality should you use?',
$m07_L38_selection$
Use **Markov** when the variable is non-negative and a mean is known.

Use **Chebyshev** when a mean and finite variance are known and deviation from the mean matters.

Use **Jensen** when comparing an expectation before and after a convex/concave transformation.

The assumptions and the target quantity should determine the tool.
$m07_L38_selection$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'computation','application','Numerical bound comparison',
$m07_L38_computation$
### Python
```python
from scipy.stats import norm
exact = 2*norm.sf(2)
cheb = 1/2**2
exact, cheb
```

A computational comparison can illustrate conservatism, but software should not replace checking the assumptions under which each bound is valid.
$m07_L38_computation$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'misconception','misconception','Common inequality errors',
$m07_L38_misconception$
Frequent errors include applying Markov to variables that can be negative, treating bounds as exact probabilities, forgetting to square the threshold in Chebyshev, using Jensen in the wrong direction, ignoring convexity/concavity domains, and assuming a tighter-looking numerical bound is valid without checking its assumptions.
$m07_L38_misconception$,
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
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'mastery','mastery_check','Mastery synthesis',
$m07_L38_mastery$
A learner has mastered Lesson 38 when they can derive Markov and Chebyshev, prove Jensen geometrically, state assumptions explicitly, identify equality/tightness issues, choose an appropriate inequality and explain why universal bounds may be conservative.
$m07_L38_mastery$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'orientation','orientation','Convergence asks what becomes close, and in what sense',
$m07_L39_orientation$
A sequence of random variables can approach a limit in several distinct ways. The strongest common modes control sample paths or numerical error; weaker modes control probabilities or distributions.

![Hierarchy of common convergence modes](/academic/stat-ug-101/m07/convergence-hierarchy.svg)
$m07_L39_orientation$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_L39_prerequisite$
The learner should understand sequences, limits, CDFs, expectation, variance and probability inequalities.

Diagnostic: ask whether “$X_n$ converges to $X$” is a complete mathematical statement. In probability theory the **mode of convergence must be specified**.
$m07_L39_prerequisite$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'almost-sure','theory','Almost-sure convergence',
$m07_L39_almost_sure$
We say

$$
X_n\xrightarrow{a.s.}X
$$

if

$$
P\left(\left\{\omega:\lim_{n\to\infty}X_n(\omega)=X(\omega)\right\}\right)=1.
$$

Almost-sure convergence is a statement about pointwise convergence of sample paths except on a probability-zero set.
$m07_L39_almost_sure$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'probability','theory','Convergence in probability',
$m07_L39_probability$
We say

$$
X_n\xrightarrow{P}X
$$

if for every $\varepsilon>0$,

$$
P(|X_n-X|>\varepsilon)\to0.
$$

The probability of a practically meaningful error eventually becomes arbitrarily small.
$m07_L39_probability$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'lp','theory','Convergence in $L^p$',
$m07_L39_lp$
For $p\ge1$, we say

$$
X_n\xrightarrow{L^p}X
$$

if

$$
E[|X_n-X|^p]\to0.
$$

For $p=2$ this is **mean-square convergence**. It directly controls expected squared error.
$m07_L39_lp$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'distribution','theory','Convergence in distribution',
$m07_L39_distribution$
We say

$$
X_n\xrightarrow{d}X
$$

if

$$
F_{X_n}(x)\to F_X(x)
$$

at every continuity point $x$ of $F_X$.

This is a statement about distributions, not about $X_n$ and $X$ being close on the same sample path.
$m07_L39_distribution$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'hierarchy','theory','The main implication hierarchy',
$m07_L39_hierarchy$
Key implications are

$$
X_n\xrightarrow{a.s.}X
\quad\Longrightarrow\quad
X_n\xrightarrow{P}X
\quad\Longrightarrow\quad
X_n\xrightarrow{d}X.
$$

Also, for $p\ge1$,

$$
X_n\xrightarrow{L^p}X
\quad\Longrightarrow\quad
X_n\xrightarrow{P}X.
$$

The reverse implications generally fail without additional assumptions.
$m07_L39_hierarchy$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'lp-proof','proof','$L^p$ convergence implies convergence in probability',
$m07_L39_lp_proof$
For $\varepsilon>0$, apply Markov to the non-negative variable $|X_n-X|^p$:

$$
P(|X_n-X|>\varepsilon)
=P(|X_n-X|^p>\varepsilon^p)
\le\frac{E|X_n-X|^p}{\varepsilon^p}.
$$

If the numerator tends to zero, the probability tends to zero. This is a direct application of Lesson 38.
$m07_L39_lp_proof$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'l2','derivation','Mean-square convergence through bias and variance',
$m07_L39_l2$
If the limit is a constant $\theta$, then

$$
E[(X_n-\theta)^2]
=\operatorname{Var}(X_n)+\{E[X_n]-\theta\}^2.
$$

Thus $X_n\to\theta$ in $L^2$ if both variance and squared bias tend to zero.

This identity is especially useful for estimators.
$m07_L39_l2$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'as-prob','proof','Almost-sure convergence implies convergence in probability',
$m07_L39_as_prob$
If $X_n\to X$ almost surely, then for fixed $\varepsilon>0$ the indicators

$$
I_n=\mathbf 1\{|X_n-X|>\varepsilon\}
$$

converge to zero almost surely. Since $0\le I_n\le1$, bounded/dominated convergence yields

$$
E[I_n]=P(|X_n-X|>\varepsilon)\to0.
$$

This proves convergence in probability.
$m07_L39_as_prob$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'prob-dist','theory','Probability convergence implies distribution convergence',
$m07_L39_prob_dist$
If $X_n\xrightarrow{P}X$, then the CDFs converge at continuity points of $F_X$. Intuitively, if $X_n$ is close to $X$ with high probability, threshold events for $X_n$ and $X$ can differ only when either the variables are separated by a non-negligible amount or $X$ lies close to the threshold.
$m07_L39_prob_dist$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'counter-prob-as','worked_example','Probability convergence need not be almost sure',
$m07_L39_counter_prob_as$
Let $X_n$ be independent Bernoulli variables with

$$
P(X_n=1)=\frac1n.
$$

Then for any $0<\varepsilon<1$,

$$
P(|X_n|>\varepsilon)=\frac1n\to0,
$$

so $X_n\to0$ in probability.

However, because $\sum_n1/n=\infty$, the second Borel–Cantelli lemma implies $X_n=1$ infinitely often almost surely; hence $X_n$ does not converge to zero almost surely.
$m07_L39_counter_prob_as$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'counter-dist-prob','worked_example','Distribution convergence need not be probability convergence',
$m07_L39_counter_dist_prob$
Let $X$ be Bernoulli$(1/2)$ and define

$$
X_n=1-X
$$

for every $n$. Then $X_n$ has the same Bernoulli$(1/2)$ distribution as $X$, so

$$
X_n\xrightarrow{d}X.
$$

But

$$
P(|X_n-X|=1)=1,
$$

so there is no convergence in probability to $X$.
$m07_L39_counter_dist_prob$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'expectation-counter','worked_example','Probability convergence does not force mean convergence',
$m07_L39_expectation_counter$
Let

$$
X_n=
\begin{cases}
n,&\text{with probability }1/n,\\
0,&\text{with probability }1-1/n.
\end{cases}
$$

Then $X_n\to0$ in probability because $P(X_n\ne0)=1/n\to0$. But

$$
E[X_n]=1
$$

for every $n$.

Convergence in probability alone does not justify interchanging limit and expectation.
$m07_L39_expectation_counter$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'continuous-mapping','theory','Continuous mapping theorem',
$m07_L39_continuous_mapping$
If

$$
X_n\xrightarrow{d}X
$$

and $g$ is continuous at all points that matter for the limit distribution, then

$$
g(X_n)\xrightarrow{d}g(X).
$$

Analogous versions hold for convergence in probability and almost surely. This theorem transports asymptotic results through continuous transformations.
$m07_L39_continuous_mapping$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'slutsky','theory','Slutsky theorem preview',
$m07_L39_slutsky$
If

$$
X_n\xrightarrow{d}X,
\qquad
Y_n\xrightarrow{P}c
$$

for a constant $c$, then

$$
X_n+Y_n\xrightarrow{d}X+c,
$$

$$
X_nY_n\xrightarrow{d}cX,
$$

and, when $c\ne0$,

$$
\frac{X_n}{Y_n}\xrightarrow{d}\frac{X}{c}.
$$

Slutsky is central to large-sample statistical inference.
$m07_L39_slutsky$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'wlln','theory','Weak law of large numbers',
$m07_L39_wlln$
For iid variables with finite mean $\mu$ under standard conditions,

$$
\bar X_n\xrightarrow{P}\mu.
$$

With finite variance, Chebyshev provides the direct proof developed in Lesson 38. The weak law is therefore a convergence-in-probability statement.
$m07_L39_wlln$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'slln','theory','Strong law of large numbers',
$m07_L39_slln$
Under standard integrability conditions, the strong law strengthens the conclusion to

$$
\bar X_n\xrightarrow{a.s.}\mu.
$$

This means that for almost every infinite sample path, the sequence of sample means converges numerically to the population mean.
$m07_L39_slln$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'clt','theory','CLT is distributional convergence, not convergence of the sample mean to a random normal limit',
$m07_L39_clt$
For iid variables with mean $\mu$ and variance $\sigma^2\in(0,\infty)$,

$$
\frac{\sqrt n(\bar X_n-\mu)}{\sigma}
\xrightarrow{d}N(0,1).
$$

The law of large numbers describes $\bar X_n\to\mu$. The central limit theorem describes the **scaled fluctuations** around $\mu$ and uses convergence in distribution.
$m07_L39_clt$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'simulation','application','Sample-path versus distributional views in simulation',
$m07_L39_simulation$
### Python
```python
import numpy as np
rng = np.random.default_rng(39)
x = rng.normal(size=5000)
means = np.cumsum(x) / np.arange(1, len(x)+1)
means[-10:]
```

A single cumulative-mean path illustrates the almost-sure intuition, while repeated experiments are needed to study the sampling distribution of scaled errors.

![Sample means stabilise while scaled errors retain a distribution](/academic/stat-ug-101/m07/lln-clt.svg)
$m07_L39_simulation$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'decision','application','A practical convergence-language checklist',
$m07_L39_decision$
Ask what the theorem controls:

- **Sample paths?** Think almost sure.
- **Probability of a fixed error?** Think convergence in probability.
- **Expected $p$th-power error?** Think $L^p$.
- **Shape of the distribution/CDF?** Think convergence in distribution.

Then check whether the desired conclusion follows from the known mode rather than relying on vague language such as “gets closer.”
$m07_L39_decision$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'misconception','misconception','Common convergence errors',
$m07_L39_misconception$
Frequent errors include omitting the convergence mode, reversing implication arrows, assuming convergence in distribution means numerical closeness on the same probability space, assuming probability convergence implies expectation convergence, confusing LLN and CLT, and interpreting almost sure as “certain for every possible outcome.”
$m07_L39_misconception$,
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
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'mastery','mastery_check','M07 synthesis',
$m07_L39_mastery$
A learner has mastered M07 when they can use linearity and indicators to simplify expectations, condition on information, decompose total uncertainty, derive universal inequalities and distinguish the major convergence modes with correct implications and counterexamples.

The module-level progression is

$$
\text{expectation structure}
\to\text{conditioning}
\to\text{decomposition}
\to\text{bounds}
\to\text{asymptotic convergence}.
$$
$m07_L39_mastery$,
230,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

delete from public.academic_teaching_intelligence
where lesson_id in (
      '97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,
      'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,
      '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,
      '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,
      'f43a33d2-dc71-4257-b870-f82377796017'::uuid
)
and title like 'M07 ·%';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'teaching_strategy','M07 · L35 · Teaching progression',
$m07_L35_ti_1$
Begin by separating linearity from independence, then turn counting variables into explicit sums of indicators.
$m07_L35_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'explanation_variant','M07 · L35 · Explanation variants',
$m07_L35_ti_2$
Use operator algebra, event indicators, occupancy, permutation and pair-counting views of expectation.
$m07_L35_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'misconception','M07 · L35 · Misconception diagnostic',
$m07_L35_ti_3$
Diagnose the belief that dependent variables invalidate E[X+Y]=E[X]+E[Y].
$m07_L35_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'diagnostic_question','M07 · L35 · Mathematical diagnostic',
$m07_L35_ti_4$
Require a nontrivial counting problem to be represented as a sum of atomic indicators before computing its mean.
$m07_L35_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'intervention_strategy','M07 · L35 · Intervention strategy',
$m07_L35_ti_5$
If enumeration explodes, stop and ask what the smallest yes/no events are whose indicators sum to the target count.
$m07_L35_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'socratic_sequence','M07 · L35 · Socratic sequence',
$m07_L35_ti_6$
Ask: what exactly is being counted, and can each possible contribution be represented by a 0/1 variable?
$m07_L35_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'diagnostic_question','M07 · L35 · Computation diagnostic',
$m07_L35_ti_7$
Simulate an occupancy or matching problem and compare the empirical mean with the indicator-method expectation.
$m07_L35_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'explanation_variant','M07 · L35 · Visual teaching protocol',
$m07_L35_ti_8$
Use the indicator-linearity visual to show count decomposition followed by expectation decomposition.
$m07_L35_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'teaching_strategy','M07 · L35 · Workshop protocol',
$m07_L35_ti_9$
Workshop: define count → indicators → marginal event probabilities → linearity → simulation check.
$m07_L35_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,'mastery_criterion','M07 · L35 · Mastery criterion',
$m07_L35_ti_10$
Mastery: learner uses indicators and linearity without unnecessary distribution derivations or independence assumptions.
$m07_L35_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'teaching_strategy','M07 · L36 · Teaching progression',
$m07_L36_ti_1$
Build from E[X|Y=y] as an ordinary conditional mean to E[X|Y] as a function/random variable.
$m07_L36_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'explanation_variant','M07 · L36 · Explanation variants',
$m07_L36_ti_2$
Use conditional tables, density slices, information-updating, prediction and orthogonality views.
$m07_L36_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'misconception','M07 · L36 · Misconception diagnostic',
$m07_L36_ti_3$
Diagnose treating E[X|Y] as a fixed scalar or taking out factors that are not known given Y.
$m07_L36_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'diagnostic_question','M07 · L36 · Mathematical diagnostic',
$m07_L36_ti_4$
Require one discrete and one continuous conditional-mean calculation with explicit conditional support.
$m07_L36_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'intervention_strategy','M07 · L36 · Intervention strategy',
$m07_L36_ti_5$
When conditioning feels abstract, freeze Y=y, solve the ordinary conditional distribution problem, then unfreeze y.
$m07_L36_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'socratic_sequence','M07 · L36 · Socratic sequence',
$m07_L36_ti_6$
Ask what becomes known after observing Y and what uncertainty about X remains.
$m07_L36_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'diagnostic_question','M07 · L36 · Computation diagnostic',
$m07_L36_ti_7$
Estimate subgroup conditional means from simulation and compare with analytic E[X|Y=y].
$m07_L36_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'explanation_variant','M07 · L36 · Visual teaching protocol',
$m07_L36_ti_8$
Use the conditional-expectation visual to distinguish information, conditional law and information-dependent prediction.
$m07_L36_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'teaching_strategy','M07 · L36 · Workshop protocol',
$m07_L36_ti_9$
Workshop: joint law → conditional law → conditional LOTUS → structural properties → prediction interpretation.
$m07_L36_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,'mastery_criterion','M07 · L36 · Mastery criterion',
$m07_L36_ti_10$
Mastery: learner computes and interprets conditional expectations as information-dependent random variables.
$m07_L36_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'teaching_strategy','M07 · L37 · Teaching progression',
$m07_L37_ti_1$
Condition on a variable that makes the problem simpler, solve conditionally, then average or decompose back to the marginal level.
$m07_L37_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'explanation_variant','M07 · L37 · Explanation variants',
$m07_L37_ti_2$
Use mixture, strata, random-sum, within-between and hierarchical-model views.
$m07_L37_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'misconception','M07 · L37 · Misconception diagnostic',
$m07_L37_ti_3$
Diagnose omission of the between-group term in total variance and missing outer expectations.
$m07_L37_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'diagnostic_question','M07 · L37 · Mathematical diagnostic',
$m07_L37_ti_4$
Require derivation of both total expectation and total variance and application to a mixture model.
$m07_L37_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'intervention_strategy','M07 · L37 · Intervention strategy',
$m07_L37_ti_5$
If algebra becomes opaque, label conditional mean m(Y) and conditional variance v(Y) before applying the identities.
$m07_L37_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'socratic_sequence','M07 · L37 · Socratic sequence',
$m07_L37_ti_6$
Ask what variability remains within a condition and what variability is created by changing conditional means.
$m07_L37_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'diagnostic_question','M07 · L37 · Computation diagnostic',
$m07_L37_ti_7$
Compute within and between components numerically and verify their sum against a simulated marginal variance.
$m07_L37_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'explanation_variant','M07 · L37 · Visual teaching protocol',
$m07_L37_ti_8$
Use the total-variance visual to make within-plus-between decomposition explicit.
$m07_L37_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'teaching_strategy','M07 · L37 · Workshop protocol',
$m07_L37_ti_9$
Workshop: choose conditioner → conditional moments → outer expectation/variance → interpret components → verify.
$m07_L37_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,'mastery_criterion','M07 · L37 · Mastery criterion',
$m07_L37_ti_10$
Mastery: learner treats total laws as structural decomposition tools rather than memorised formulas.
$m07_L37_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'teaching_strategy','M07 · L38 · Teaching progression',
$m07_L38_ti_1$
Derive Markov from an indicator bound, Chebyshev from Markov, and Jensen from convex geometry so the inequalities form a connected story.
$m07_L38_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'explanation_variant','M07 · L38 · Explanation variants',
$m07_L38_ti_2$
Use event-bound, squared-deviation, tangent-line, equality-case and concentration views.
$m07_L38_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'misconception','M07 · L38 · Misconception diagnostic',
$m07_L38_ti_3$
Diagnose applying Markov without non-negativity or reversing Jensen without checking convexity.
$m07_L38_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'diagnostic_question','M07 · L38 · Mathematical diagnostic',
$m07_L38_ti_4$
Require proofs of Markov/Chebyshev and one Jensen application with assumptions and equality discussion.
$m07_L38_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'intervention_strategy','M07 · L38 · Intervention strategy',
$m07_L38_ti_5$
If a learner treats a bound as exact, compare it with a known distribution and explain why universality costs sharpness.
$m07_L38_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'socratic_sequence','M07 · L38 · Socratic sequence',
$m07_L38_ti_6$
Ask which information is being used by the bound and what assumptions permit that information to control the target probability.
$m07_L38_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'diagnostic_question','M07 · L38 · Computation diagnostic',
$m07_L38_ti_7$
Compare exact and inequality-based tail probabilities computationally for several distributions.
$m07_L38_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'explanation_variant','M07 · L38 · Visual teaching protocol',
$m07_L38_ti_8$
Use the inequalities visual to show each theorem as assumption → transformation → guaranteed conclusion.
$m07_L38_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'teaching_strategy','M07 · L38 · Workshop protocol',
$m07_L38_ti_9$
Workshop: assumptions → proof mechanism → numerical bound → sharpness → convergence application.
$m07_L38_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,'mastery_criterion','M07 · L38 · Mastery criterion',
$m07_L38_ti_10$
Mastery: learner chooses, proves and interprets probability inequalities with correct assumptions and direction.
$m07_L38_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'teaching_strategy','M07 · L39 · Teaching progression',
$m07_L39_ti_1$
Define each convergence mode operationally, then build the implication hierarchy and attack invalid converses with counterexamples.
$m07_L39_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'explanation_variant','M07 · L39 · Explanation variants',
$m07_L39_ti_2$
Use sample-path, fixed-error probability, mean-error and CDF/distribution views.
$m07_L39_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'misconception','M07 · L39 · Misconception diagnostic',
$m07_L39_ti_3$
Diagnose vague “converges” language, reversed arrows and conflation of LLN with CLT.
$m07_L39_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'diagnostic_question','M07 · L39 · Mathematical diagnostic',
$m07_L39_ti_4$
Require formal definitions, two implication proofs and counterexamples to at least two converses.
$m07_L39_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'intervention_strategy','M07 · L39 · Intervention strategy',
$m07_L39_ti_5$
When modes blur together, ask exactly what mathematical quantity tends to zero or what event occurs with probability one.
$m07_L39_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'socratic_sequence','M07 · L39 · Socratic sequence',
$m07_L39_ti_6$
Ask whether the claim concerns paths, error probability, expected error or distribution shape.
$m07_L39_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'diagnostic_question','M07 · L39 · Computation diagnostic',
$m07_L39_ti_7$
Simulate cumulative means and repeated scaled errors to contrast LLN stabilisation with CLT distributional behaviour.
$m07_L39_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'explanation_variant','M07 · L39 · Visual teaching protocol',
$m07_L39_ti_8$
Use the hierarchy and LLN/CLT visuals to separate implication strength from asymptotic purpose.
$m07_L39_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'teaching_strategy','M07 · L39 · Workshop protocol',
$m07_L39_ti_9$
Workshop: definitions → hierarchy → Markov proof of Lp⇒P → counterexamples → LLN/CLT classification.
$m07_L39_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f43a33d2-dc71-4257-b870-f82377796017'::uuid,'mastery_criterion','M07 · L39 · Mastery criterion',
$m07_L39_ti_10$
Mastery: learner states convergence modes precisely, uses valid implications and rejects invalid converses with explicit examples.
$m07_L39_ti_10$,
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
  where c.code='STAT-UG-101' and m.module_key='M07' and l.lesson_number between 35 and 39;
  if v_lessons <> 5 then raise exception 'M07 expected 5 lessons, found %.',v_lessons; end if;

  select count(*) into v_sections
  from public.academic_lesson_sections
  where lesson_id in ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid, 'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid, '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid, '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid, 'f43a33d2-dc71-4257-b870-f82377796017'::uuid);
  if v_sections <> 102 then raise exception 'M07 expected 102 sections, found %.',v_sections; end if;

  with expected_counts(lesson_id,n) as (values ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid,18), ('b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid,20), ('99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid,20), ('7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid,21), ('f43a33d2-dc71-4257-b870-f82377796017'::uuid,23)),
  actual_counts as (
    select lesson_id,count(*)::integer n
    from public.academic_lesson_sections
    where lesson_id in ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid, 'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid, '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid, '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid, 'f43a33d2-dc71-4257-b870-f82377796017'::uuid)
    group by lesson_id
  )
  select count(*) into v_bad_section_counts
  from expected_counts e
  left join actual_counts a on a.lesson_id=e.lesson_id
  where coalesce(a.n,-1)<>e.n;
  if v_bad_section_counts <> 0 then raise exception 'M07 per-lesson section-count verification failed for % lesson(s).',v_bad_section_counts; end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid, 'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid, '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid, '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid, 'f43a33d2-dc71-4257-b870-f82377796017'::uuid) and title like 'M07 ·%';
  if v_ti <> 50 then raise exception 'M07 expected 50 TI records, found %.',v_ti; end if;

  select min(n),max(n) into v_min_ti,v_max_ti from(
    select lesson_id,count(*) n from public.academic_teaching_intelligence
    where lesson_id in ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid, 'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid, '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid, '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid, 'f43a33d2-dc71-4257-b870-f82377796017'::uuid) and title like 'M07 ·%' group by lesson_id
  )x;
  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'M07 expected 10 TI items per lesson, found range %–%.',v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_rigor from public.academic_lessons
  where id in ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid, 'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid, '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid, '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid, 'f43a33d2-dc71-4257-b870-f82377796017'::uuid) and rigor_level not between 1 and 5;
  if v_bad_rigor<>0 then raise exception 'M07 contains rigor levels outside schema range 1–5.'; end if;

  select count(*) into v_bad_sections from public.academic_lesson_sections
  where lesson_id in ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid, 'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid, '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid, '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid, 'f43a33d2-dc71-4257-b870-f82377796017'::uuid) and lifecycle_status<>'draft';
  select count(*) into v_bad_ti from public.academic_teaching_intelligence
  where lesson_id in ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid, 'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid, '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid, '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid, 'f43a33d2-dc71-4257-b870-f82377796017'::uuid) and title like 'M07 ·%' and lifecycle_status<>'draft';
  select count(*) into v_delivery from public.academic_delivery_bindings
  where lesson_id in ('97c83a41-8104-4bd9-bb6c-49bfb4c52624'::uuid, 'b0fa01ac-6ad2-4a37-8464-a88678644061'::uuid, '99bd9ca1-6fe4-4613-9f6a-8d2cb35933ec'::uuid, '7d4a8f75-9489-49bd-8496-2f38db40da9b'::uuid, 'f43a33d2-dc71-4257-b870-f82377796017'::uuid) and enabled=true;

  if v_bad_sections<>0 or v_bad_ti<>0 then raise exception 'M07 contains non-draft authored records.'; end if;
  if v_delivery<>0 then raise exception 'M07 delivery is unexpectedly enabled.'; end if;
end;
$verify$;

commit;
