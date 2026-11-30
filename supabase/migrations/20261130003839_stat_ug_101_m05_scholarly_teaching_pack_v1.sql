-- MAT STAT-UG-101 M05 · Joint Distributions & Dependence
-- 98 scholarly sections · 60 teaching-intelligence records · 7 visuals
begin;

do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101'
    and m.module_key='M05'
    and l.id in (
      '85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,
      '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,
      '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,
      'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,
      '0fa87f09-832c-4db4-ac83-685406d08925'::uuid,
      '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid
    );
  if v_count <> 6 then
    raise exception 'M05 identity gate failed: expected 6 exact lesson IDs, found %.',v_count;
  end if;
end;
$identity$;

with lesson_updates(id,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
('85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,175,5,'Build joint probability from support geometry, double summation/integration, joint CDFs and two-variable LOTUS.','Represent two random variables jointly, integrate over regions and move between joint PDF/PMF, CDF and expectations.'),
('0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,180,5,'Develop marginalisation and conditioning as complementary operations, with careful support-dependent limits and normalisation.','Derive and interpret marginal and conditional distributions and conditional expectations from a joint law.'),
('134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,180,5,'Teach independence through factorisation, support geometry, events and counterexamples rather than slogan-level definitions.','Test independence correctly in discrete and continuous settings and distinguish it from weaker notions of association.'),
('bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,185,5,'Develop covariance and correlation from joint expectation, transformations, variance identities and dependence counterexamples.','Calculate and interpret covariance/correlation, understand their invariances and know what zero correlation does not imply.'),
('0fa87f09-832c-4db4-ac83-685406d08925'::uuid,190,5,'Derive distributions of sums using convolution, CDF methods and support geometry, then connect to closure properties and simulation.','Find distributions of sums/differences and combine means and variances under clearly stated dependence assumptions.'),
('6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,200,5,'Integrate M05 through multi-step problems requiring support sketches, integration choices, marginalisation, conditioning, dependence and sums.','Solve unfamiliar joint-distribution problems by structuring the geometry and reasoning before calculating.')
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'orientation','orientation','From one axis to a probability surface',
$m05_L24_orientation$
A pair $(X,Y)$ is one random object taking values in a two-dimensional support. The central change from M04 is geometric: probabilities now occupy **regions**, not intervals.

For a continuous pair with joint density $f_{X,Y}$,

$$
P((X,Y)\in A)=\iint_A f_{X,Y}(x,y)\,dx\,dy.
$$

The first task in almost every problem is therefore to identify the support before choosing limits.

![Joint support and probability surface](/academic/stat-ug-101/m05/joint-support-surface.svg)
$m05_L24_orientation$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m05_L24_prerequisite$
The learner should be fluent with one-variable PDFs/CDFs, definite integration, sums, expectation and support restrictions.

Diagnostic: explain why $f_{X,Y}(x,y)$ is a **density per unit area**, not $P(X=x,Y=y)$ for a continuous pair. Also sketch the region $0<y<x<1$ before attempting any integral.
$m05_L24_prerequisite$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'joint-cdf','theory','Joint cumulative distribution function',
$m05_L24_joint_cdf$
The joint CDF is

$$
F_{X,Y}(x,y)=P(X\le x,\,Y\le y).
$$

It is non-decreasing in each coordinate, right-continuous in each coordinate and tends to 1 as both coordinates tend to $+\infty$.

Unlike a univariate CDF, its increments over rectangles recover probabilities by inclusion–exclusion.
$m05_L24_joint_cdf$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'discrete-joint','theory','Joint PMFs in the discrete case',
$m05_L24_discrete_joint$
For discrete $X,Y$,

$$
p_{X,Y}(x,y)=P(X=x,Y=y),\qquad p_{X,Y}(x,y)\ge0,
$$

and

$$
\sum_x\sum_y p_{X,Y}(x,y)=1.
$$

A joint table is a probability surface on a grid. Row/column structure later produces marginals; individual cells retain genuinely joint information.
$m05_L24_discrete_joint$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'continuous-joint','theory','Joint PDFs in the continuous case',
$m05_L24_continuous_joint$
A valid joint density satisfies

$$
f_{X,Y}(x,y)\ge0,\qquad
\int_{-\infty}^{\infty}\int_{-\infty}^{\infty} f_{X,Y}(x,y)\,dy\,dx=1.
$$

For continuous variables, point probabilities are zero. Probability is obtained only after integrating over a region with non-zero area.
$m05_L24_continuous_joint$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'support','theory','Support is part of the model',
$m05_L24_support$
The support is the set of $(x,y)$ pairs where joint probability can occur. Rectangular supports allow independent-looking limits; triangular, curved or piecewise supports require more care.

For example,

$$
0<y<x<1
$$

is triangular. It encodes a structural ordering $Y<X$, which already rules out many candidate factorisations.
$m05_L24_support$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'region-probability','application','Probability over a two-dimensional region',
$m05_L24_region_probability$
If $A$ is a region inside the support,

$$
P((X,Y)\in A)=\iint_A f_{X,Y}(x,y)\,dA.
$$

The integral limits should describe the **intersection** of the event and the support. A correct integrand with incorrect geometry is still a wrong probability calculation.
$m05_L24_region_probability$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'integration-order','derivation','Changing the order of integration',
$m05_L24_integration_order$
For the triangular support $0<y<x<1$,

$$
\int_0^1\int_0^x f(x,y)\,dy\,dx
=
\int_0^1\int_y^1 f(x,y)\,dx\,dy.
$$

Both integrals describe the same region from different slicing directions. Draw the region, choose vertical or horizontal slices, then read the inner limits from the slice.

![Changing integration order on a joint support](/academic/stat-ug-101/m05/support-integration-order.svg)
$m05_L24_integration_order$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'normalisation','worked_example','Worked normalising-constant example',
$m05_L24_normalisation$
Suppose

$$
f(x,y)=c(x+y),\qquad 0<y<x<1.
$$

Normalisation requires

$$
1=c\int_0^1\int_0^x(x+y)\,dy\,dx
=c\int_0^1\frac{3x^2}{2}\,dx=\frac c2.
$$

Hence $c=2$. The support determines the constant as strongly as the algebraic kernel does.
$m05_L24_normalisation$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'rectangle-cdf','derivation','Rectangle probabilities from the joint CDF',
$m05_L24_rectangle_cdf$
For $a<b$ and $c<d$,

$$
P(a<X\le b,\,c<Y\le d)
=F(b,d)-F(a,d)-F(b,c)+F(a,c).
$$

This is two-dimensional inclusion–exclusion. Every corner contributes with a sign determined by whether it adds or removes overlap.
$m05_L24_rectangle_cdf$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'cdf-density','derivation','Recovering a joint density from a smooth CDF',
$m05_L24_cdf_density$
Where the joint CDF is twice differentiable,

$$
f_{X,Y}(x,y)=\frac{\partial^2}{\partial x\,\partial y}F_{X,Y}(x,y).
$$

The mixed derivative is the local rate at which cumulative probability grows per unit area.
$m05_L24_cdf_density$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'lotus2d','derivation','Two-variable LOTUS',
$m05_L24_lotus2d$
For a function $g(X,Y)$,

$$
E[g(X,Y)]
=\iint g(x,y)f_{X,Y}(x,y)\,dx\,dy
$$

whenever the integral exists. This computes joint moments such as $E[XY]$ directly, without first deriving the distribution of $g(X,Y)$.
$m05_L24_lotus2d$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'worked-region','worked_example','Worked region probability on a triangle',
$m05_L24_worked_region$
With $f(x,y)=2$ on $0<y<x<1$, find $P(X<1/2)$:

$$
P(X<1/2)=\int_0^{1/2}\int_0^x2\,dy\,dx
=\int_0^{1/2}2x\,dx=\frac14.
$$

The event truncates the triangular support at $x=1/2$.
$m05_L24_worked_region$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'computation','application','Numerical double integration in R and Python',
$m05_L24_computation$
### R
```r
f <- function(y, x) 2
integrate(function(x) sapply(x, function(xx)
  integrate(function(y) f(y, xx), 0, xx)$value), 0, 0.5)
```

### Python
```python
from scipy.integrate import dblquad
p, err = dblquad(lambda y, x: 2, 0, 0.5,
                 lambda x: 0, lambda x: x)
```

Numerical integration verifies the setup; it does not rescue incorrect support limits.
$m05_L24_computation$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'misconception','misconception','Common joint-distribution errors',
$m05_L24_misconception$
Frequent errors include treating $f(x,y)$ as point probability, integrating over a rectangle when the support is triangular, forgetting to intersect event and support, reversing inner limits and assuming integration order can be swapped without rewriting limits.

The corrective habit is: **sketch first, integrate second**.
$m05_L24_misconception$,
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
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'mastery','mastery_check','Mastery challenge',
$m05_L24_mastery$
A learner has mastered Lesson 24 when they can validate joint PMFs/PDFs, sketch support, compute region probabilities in either integration order, use a joint CDF and apply two-variable LOTUS.

Challenge: for $f(x,y)=6y$ on $0<y<x<1$, verify normalisation and calculate $P(Y<1/2<X)$ by drawing the relevant region before integrating.
$m05_L24_mastery$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'orientation','orientation','From the joint law to one-variable views',
$m05_L25_orientation$
A joint distribution contains several related views. **Marginalisation** forgets one coordinate by summing/integrating it out; **conditioning** fixes information about one coordinate and renormalises what remains.

![Marginalisation and conditioning](/academic/stat-ug-101/m05/marginal-conditional.svg)
$m05_L25_orientation$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'discrete-marginal','theory','Discrete marginals',
$m05_L25_discrete_marginal$
For a joint PMF,

$$
p_X(x)=\sum_y p_{X,Y}(x,y),\qquad
p_Y(y)=\sum_x p_{X,Y}(x,y).
$$

In a joint table, marginals are row or column totals. They retain the distribution of one variable but discard the pairing structure.
$m05_L25_discrete_marginal$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'continuous-marginal','theory','Continuous marginals',
$m05_L25_continuous_marginal$
For a joint PDF,

$$
f_X(x)=\int_{-\infty}^{\infty}f_{X,Y}(x,y)\,dy,
\qquad
f_Y(y)=\int_{-\infty}^{\infty}f_{X,Y}(x,y)\,dx.
$$

In practice the limits are the allowable cross-section of the support at the fixed coordinate.
$m05_L25_continuous_marginal$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'support-limits','derivation','Support-dependent marginal limits',
$m05_L25_support_limits$
On $0<y<x<1$,

$$
f_X(x)=\int_0^x f(x,y)\,dy,\qquad 0<x<1,
$$

whereas

$$
f_Y(y)=\int_y^1 f(x,y)\,dx,\qquad 0<y<1.
$$

The same triangle produces different limits depending on which coordinate is held fixed.
$m05_L25_support_limits$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'conditional-discrete','theory','Discrete conditional distributions',
$m05_L25_conditional_discrete$
When $p_Y(y)>0$,

$$
p_{X\mid Y}(x\mid y)=\frac{p_{X,Y}(x,y)}{p_Y(y)}.
$$

For fixed $y$, this must sum to one over the admissible $x$ values. Conditioning converts a selected slice of the joint table into a new probability distribution.
$m05_L25_conditional_discrete$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'conditional-continuous','theory','Conditional densities',
$m05_L25_conditional_continuous$
When $f_Y(y)>0$,

$$
f_{X\mid Y}(x\mid y)=\frac{f_{X,Y}(x,y)}{f_Y(y)}.
$$

A density at an exact conditioning value is defined through the joint-density ratio; it is not obtained by dividing two zero point probabilities.
$m05_L25_conditional_continuous$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'conditional-normalise','proof','Why a conditional density integrates to one',
$m05_L25_conditional_normalise$
For a fixed $y$ with $f_Y(y)>0$,

$$
\int f_{X\mid Y}(x\mid y)\,dx
=\frac{\int f_{X,Y}(x,y)\,dx}{f_Y(y)}
=1.
$$

The marginal in the denominator is exactly the normalising constant of the slice.
$m05_L25_conditional_normalise$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'conditional-support','theory','Conditioning changes support',
$m05_L25_conditional_support$
If $0<Y<X<1$ and we condition on $Y=y$, then

$$
y<X<1.
$$

The conditional support is therefore a slice of the joint support, not automatically the original marginal support of $X$.
$m05_L25_conditional_support$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'conditional-expectation','derivation','Conditional expectation',
$m05_L25_conditional_expectation$
For continuous variables,

$$
E[g(X)\mid Y=y]
=\int g(x)f_{X\mid Y}(x\mid y)\,dx.
$$

The result is generally a function of $y$. Conditional expectation is a random-variable-valued summary before a particular value of $Y$ is substituted.
$m05_L25_conditional_expectation$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'tower-preview','proof','Law of total expectation preview',
$m05_L25_tower_preview$
Under suitable integrability,

$$
E[X]=E\{E[X\mid Y]\}.
$$

For continuous $Y$,

$$
E[X]=\int E[X\mid Y=y]f_Y(y)\,dy.
$$

This reconstructs an unconditional mean by averaging conditional means over the distribution of the conditioning variable.
$m05_L25_tower_preview$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'bayes-density','derivation','Bayes rule for densities',
$m05_L25_bayes_density$
The joint factorisation can be written in either direction:

$$
f_{X,Y}(x,y)=f_{X\mid Y}(x\mid y)f_Y(y)
=f_{Y\mid X}(y\mid x)f_X(x).
$$

Hence

$$
f_{X\mid Y}(x\mid y)
=\frac{f_{Y\mid X}(y\mid x)f_X(x)}{f_Y(y)}.
$$
$m05_L25_bayes_density$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'worked-marginal','worked_example','Worked marginals on a triangular support',
$m05_L25_worked_marginal$
Let $f(x,y)=2$ on $0<y<x<1$.

Then

$$
f_X(x)=\int_0^x2\,dy=2x,
$$

and

$$
f_Y(y)=\int_y^12\,dx=2(1-y).
$$

The two marginals have different shapes even though the joint density height is constant.
$m05_L25_worked_marginal$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'worked-conditional','worked_example','Worked conditional density',
$m05_L25_worked_conditional$
For the same model,

$$
f_{X\mid Y}(x\mid y)=\frac{2}{2(1-y)}
=\frac1{1-y},\qquad y<x<1.
$$

Conditionally on $Y=y$, $X$ is uniform on $(y,1)$. Therefore

$$
E[X\mid Y=y]=\frac{1+y}{2}.
$$
$m05_L25_worked_conditional$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'computation','application','Computational marginal and conditional checks',
$m05_L25_computation$
### R
```r
fX <- function(x) 2*x
integrate(fX, 0, 1)
y <- 0.3
integrate(function(x) 1/(1-y), y, 1)
```

### Python
```python
from scipy.integrate import quad
quad(lambda x: 2*x, 0, 1)
y = 0.3
quad(lambda x: 1/(1-y), y, 1)
```

Every derived marginal or conditional should itself pass a probability-normalisation check.
$m05_L25_computation$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'misconception','misconception','Marginal/conditional misconceptions',
$m05_L25_misconception$
Common mistakes include integrating over impossible values, using the wrong marginal in the conditional denominator, keeping the unconditional support after conditioning, and confusing $f_{X\mid Y}(x\mid y)$ with $f_X(x)$.

Always write the support beside the formula.
$m05_L25_misconception$,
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
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'mastery','mastery_check','Mastery synthesis',
$m05_L25_mastery$
Mastery means deriving both marginals from non-rectangular support, constructing conditional distributions, checking their normalisation and calculating a conditional expectation.

Challenge: for $f(x,y)=6y$ on $0<y<x<1$, derive $f_X$, $f_Y$ and $f_{Y\mid X}$ and state every support explicitly.
$m05_L25_mastery$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'orientation','orientation','Independence is factorisation plus compatible support',
$m05_L26_orientation$
Independence means knowing one variable does not alter the distribution of the other. Algebraically it appears as factorisation; geometrically it usually requires a product-shaped support.

![Independent factorisation versus constrained support](/academic/stat-ug-101/m05/independence-factorisation.svg)
$m05_L26_orientation$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'definition','theory','Definition through events',
$m05_L26_definition$
$X$ and $Y$ are independent if for all suitable sets $A,B$,

$$
P(X\in A,\,Y\in B)=P(X\in A)P(Y\in B).
$$

This event-level definition is the foundation from which PMF, PDF and CDF factorisation criteria follow.
$m05_L26_definition$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'discrete-factorisation','theory','Discrete factorisation criterion',
$m05_L26_discrete_factorisation$
For discrete variables,

$$
X\perp Y
\quad\Longleftrightarrow\quad
p_{X,Y}(x,y)=p_X(x)p_Y(y)
$$

for every pair $(x,y)$. A single violating cell proves dependence.
$m05_L26_discrete_factorisation$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'continuous-factorisation','theory','Continuous factorisation criterion',
$m05_L26_continuous_factorisation$
For jointly continuous variables,

$$
X\perp Y
\quad\Longleftrightarrow\quad
f_{X,Y}(x,y)=f_X(x)f_Y(y)
$$

almost everywhere. The equality must be compatible with the actual support; matching only the algebraic kernel is not enough.
$m05_L26_continuous_factorisation$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'cdf-factorisation','proof','CDF factorisation',
$m05_L26_cdf_factorisation$
Independence also implies

$$
F_{X,Y}(x,y)=F_X(x)F_Y(y)
$$

for all $x,y$. Conversely, if this CDF factorisation holds everywhere, the variables are independent.
$m05_L26_cdf_factorisation$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'rectangular-support','application','Why rectangular support matters',
$m05_L26_rectangular_support$
If both marginals are positive on intervals $S_X$ and $S_Y$, an independent joint density is positive on the product set

$$
S_X\times S_Y.
$$

A support such as $0<y<x<1$ excludes many pairs that are individually possible, which is immediate structural evidence of dependence.
$m05_L26_rectangular_support$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'nonrectangular-counterexample','worked_example','Dependence from support alone',
$m05_L26_nonrectangular_counterexample$
Suppose $f(x,y)=2$ on $0<y<x<1$. The marginals are $f_X(x)=2x$ and $f_Y(y)=2(1-y)$.

Their product is positive at, for example, $(x,y)=(0.2,0.8)$, but the joint density there is zero because $y>x$. Hence factorisation fails and $X,Y$ are dependent.
$m05_L26_nonrectangular_counterexample$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'functions','proof','Functions of independent variables remain independent',
$m05_L26_functions$
If $X\perp Y$, then measurable functions $g(X)$ and $h(Y)$ are also independent.

The result follows because events involving $g(X)$ depend only on $X$, while events involving $h(Y)$ depend only on $Y$.
$m05_L26_functions$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'pairwise-mutual','theory','Pairwise versus mutual independence',
$m05_L26_pairwise_mutual$
For three or more variables, pairwise independence does not automatically imply mutual independence.

Mutual independence requires factorisation for every finite collection of events, not only every pair. This distinction becomes important in later probability constructions.
$m05_L26_pairwise_mutual$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'independent-events','theory','Indicators connect event and variable independence',
$m05_L26_independent_events$
For events $A$ and $B$, define indicators $I_A$ and $I_B$.

Then $A$ and $B$ are independent exactly when the Bernoulli variables $I_A$ and $I_B$ are independent. This gives a bridge between event algebra and random-variable factorisation.
$m05_L26_independent_events$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'zero-covariance-preview','theory','Independence is stronger than zero covariance',
$m05_L26_zero_covariance_preview$
If second moments exist, independence implies

$$
E[XY]=E[X]E[Y]
$$

and hence covariance zero. The converse is generally false: nonlinear dependence can cancel in the product moment.
$m05_L26_zero_covariance_preview$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'worked-table','worked_example','Worked discrete independence test',
$m05_L26_worked_table$
Suppose a $2\times2$ joint table has probabilities

$$
\begin{array}{c|cc}
 &Y=0&Y=1\\\hline
X=0&0.12&0.28\\
X=1&0.18&0.42
\end{array}
$$

The marginals are $P(X=0)=0.4$ and $P(Y=0)=0.3$. Since $0.4\times0.3=0.12$ and the same factorisation holds in every cell, the variables are independent.
$m05_L26_worked_table$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'worked-density','worked_example','Worked continuous factorisation test',
$m05_L26_worked_density$
Let

$$
f(x,y)=4xy,\qquad 0<x<1,\;0<y<1.
$$

Then $f_X(x)=2x$ and $f_Y(y)=2y$, so

$$
f(x,y)=f_X(x)f_Y(y).
$$

The rectangular support is consistent with the factorisation, so $X$ and $Y$ are independent.
$m05_L26_worked_density$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'computation','application','Simulation as an independence diagnostic',
$m05_L26_computation$
### Python
```python
import numpy as np
rng = np.random.default_rng(26)
x = rng.random(100000)**0.5   # density 2x
y = rng.random(100000)**0.5   # density 2y, generated independently
np.corrcoef(x, y)[0,1]
```

A near-zero sample correlation is compatible with independence but is not a proof. The model construction and factorisation provide the proof.
$m05_L26_computation$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'misconception','misconception','Independence misconceptions',
$m05_L26_misconception$
Frequent errors include checking only one point, ignoring support, equating zero correlation with independence, treating pairwise independence as mutual independence and assuming variables generated in the same experiment must be dependent.
$m05_L26_misconception$,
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
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'mastery','mastery_check','Mastery criterion',
$m05_L26_mastery$
The learner should test independence through PMF/PDF/CDF factorisation, use support geometry as a fast diagnostic, explain why independence implies zero covariance and recognise that the converse fails.

Challenge: construct two dependent variables with zero covariance and explain exactly where factorisation fails.
$m05_L26_mastery$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'orientation','orientation','Quantifying linear co-movement',
$m05_L27_orientation$
Covariance measures signed joint variation; correlation rescales covariance to a dimensionless quantity between $-1$ and $1$.

They are useful summaries of **linear** association, not complete descriptions of dependence.

![Covariance and correlation geometry](/academic/stat-ug-101/m05/covariance-correlation.svg)
$m05_L27_orientation$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'covariance-definition','theory','Covariance definition',
$m05_L27_covariance_definition$
For finite second moments,

$$
\operatorname{Cov}(X,Y)
=E[(X-E[X])(Y-E[Y])].
$$

Positive covariance means above-average values of one variable tend to accompany above-average values of the other; negative covariance indicates opposite signed co-movement.
$m05_L27_covariance_definition$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'covariance-identity','derivation','Computational covariance identity',
$m05_L27_covariance_identity$
Expanding gives

$$
\operatorname{Cov}(X,Y)=E[XY]-E[X]E[Y].
$$

For joint densities,

$$
E[XY]=\iint xyf_{X,Y}(x,y)\,dx\,dy.
$$
$m05_L27_covariance_identity$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'affine','proof','Covariance under affine transformations',
$m05_L27_affine$
For constants $a,b,c,d$,

$$
\operatorname{Cov}(aX+b,cY+d)=ac\operatorname{Cov}(X,Y).
$$

Location shifts disappear because covariance is centred; scale changes multiply covariance and can reverse its sign if one scale factor is negative.
$m05_L27_affine$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'variance-sum','derivation','Variance of a sum',
$m05_L27_variance_sum$
From covariance algebra,

$$
\operatorname{Var}(X+Y)
=\operatorname{Var}(X)+\operatorname{Var}(Y)+2\operatorname{Cov}(X,Y).
$$

For independent variables with finite variances, the covariance term is zero.
$m05_L27_variance_sum$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'correlation','theory','Pearson correlation',
$m05_L27_correlation$
If both standard deviations are positive,

$$
\rho_{X,Y}
=\frac{\operatorname{Cov}(X,Y)}{\sigma_X\sigma_Y}.
$$

Correlation is dimensionless and invariant to positive changes of measurement scale. Negative scaling flips its sign.
$m05_L27_correlation$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'bound','proof','Why correlation lies between −1 and 1',
$m05_L27_bound$
Cauchy–Schwarz applied to centred variables gives

$$
|E[(X-\mu_X)(Y-\mu_Y)]|
\le \sqrt{E[(X-\mu_X)^2]E[(Y-\mu_Y)^2]}.
$$

Therefore

$$
|\rho_{X,Y}|\le1.
$$

Equality occurs when the centred variables are linearly dependent almost surely.
$m05_L27_bound$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'units','application','Units and scale interpretation',
$m05_L27_units$
If $X$ is in kilograms and $Y$ in centimetres, covariance has units kilogram-centimetres. Correlation has no units.

This is why covariance is natural in algebra while correlation is easier to compare across differently scaled variables.
$m05_L27_units$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'matrix-preview','theory','Covariance matrix preview',
$m05_L27_matrix_preview$
For a vector $(X,Y)^T$,

$$
\Sigma=
\begin{pmatrix}
\operatorname{Var}(X)&\operatorname{Cov}(X,Y)\\
\operatorname{Cov}(X,Y)&\operatorname{Var}(Y)
\end{pmatrix}.
$$

Covariance matrices are symmetric and positive semidefinite. This structure later becomes central in multivariate normal theory and regression.
$m05_L27_matrix_preview$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'zero-not-independent','worked_example','Zero covariance does not imply independence',
$m05_L27_zero_not_independent$
Let $X\sim\operatorname{Uniform}(-1,1)$ and $Y=X^2$.

By symmetry $E[X]=0$ and $E[X^3]=0$, so

$$
\operatorname{Cov}(X,Y)=E[X^3]-E[X]E[X^2]=0.
$$

Yet $Y$ is completely determined by $X$. The dependence is nonlinear and invisible to covariance.
$m05_L27_zero_not_independent$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'independence-cov','proof','Independence implies zero covariance',
$m05_L27_independence_cov$
If $X\perp Y$ and the relevant moments exist,

$$
E[XY]=E[X]E[Y],
$$

so

$$
\operatorname{Cov}(X,Y)=0.
$$

The proof uses factorisation of the joint law, not a geometric claim about scatterplots.
$m05_L27_independence_cov$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'worked-joint','worked_example','Worked covariance from a joint density',
$m05_L27_worked_joint$
For $f(x,y)=2$ on $0<y<x<1$,

$$
E[X]=\frac23,\qquad E[Y]=\frac13,
$$

and

$$
E[XY]=2\int_0^1\int_0^xxy\,dy\,dx=\frac14.
$$

Therefore

$$
\operatorname{Cov}(X,Y)=\frac14-\frac29=\frac1{36}>0.
$$
$m05_L27_worked_joint$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'sample-population','theory','Population correlation versus sample correlation',
$m05_L27_sample_population$
$\rho$ is a property of a probability model. The sample Pearson correlation $r$ is a statistic computed from observed pairs and varies from sample to sample.

A sample correlation close to zero does not establish population independence, especially in small samples or under nonlinear dependence.
$m05_L27_sample_population$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'computation','application','R and Python covariance checks',
$m05_L27_computation$
### R
```r
x <- c(1,2,3,4)
y <- c(2,3,5,8)
cov(x,y); cor(x,y)
```

### Python
```python
import numpy as np
x = np.array([1,2,3,4.])
y = np.array([2,3,5,8.])
np.cov(x, y, ddof=1)[0,1]
np.corrcoef(x, y)[0,1]
```

Software defaults often use sample covariance, while theoretical calculations use population expectations. Keep those contexts separate.
$m05_L27_computation$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'misconception','misconception','Covariance/correlation misconceptions',
$m05_L27_misconception$
Common errors include treating correlation as causation, assuming zero correlation means independence, forgetting covariance units, using variance instead of standard deviation in the denominator and interpreting $|r|$ as the fraction of observations explained.
$m05_L27_misconception$,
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
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'mastery','mastery_check','Mastery synthesis',
$m05_L27_mastery$
Mastery means deriving covariance from $E[XY]$, manipulating affine transformations, using the variance-of-a-sum identity, interpreting correlation and producing a valid zero-covariance-but-dependent counterexample.
$m05_L27_mastery$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'orientation','orientation','A sum creates a geometric projection',
$m05_L28_orientation$
For $S=X+Y$, many $(x,y)$ pairs map to the same value $s$. The distribution of $S$ is obtained by accumulating joint probability along the diagonal line

$$
x+y=s.
$$

For independent variables this accumulation becomes convolution.

![Convolution as diagonal accumulation](/academic/stat-ug-101/m05/convolution-sum.svg)
$m05_L28_orientation$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'discrete-derivation','derivation','Deriving the PMF of a sum',
$m05_L28_discrete_derivation$
For discrete $S=X+Y$,

$$
P(S=s)=\sum_x P(X=x,Y=s-x).
$$

If $X$ and $Y$ are independent,

$$
p_S(s)=\sum_x p_X(x)p_Y(s-x).
$$

This is discrete convolution.
$m05_L28_discrete_derivation$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'discrete-convolution','worked_example','Worked discrete convolution',
$m05_L28_discrete_convolution$
Let $X,Y$ be independent Bernoulli$(p)$. Then

$$
P(X+Y=0)=(1-p)^2,
$$

$$
P(X+Y=1)=2p(1-p),
$$

and

$$
P(X+Y=2)=p^2.
$$

Thus $X+Y\sim\operatorname{Binomial}(2,p)$.
$m05_L28_discrete_convolution$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'continuous-convolution','derivation','Continuous convolution formula',
$m05_L28_continuous_convolution$
If independent continuous $X,Y$ have densities $f_X,f_Y$, then

$$
f_S(s)=\int_{-\infty}^{\infty}f_X(x)f_Y(s-x)\,dx.
$$

The effective limits are where both $x$ lies in the support of $X$ and $s-x$ lies in the support of $Y$.
$m05_L28_continuous_convolution$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'support-geometry','theory','Finding convolution limits geometrically',
$m05_L28_support_geometry$
Suppose $X,Y\sim\operatorname{Uniform}(0,1)$. For a fixed $s$, the line $x+y=s$ intersects the unit square.

For $0<s<1$, $0<x<s$; for $1<s<2$, $s-1<x<1$. The change at $s=1$ creates the triangular density of the sum.
$m05_L28_support_geometry$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'cdf-method','derivation','CDF method for sums',
$m05_L28_cdf_method$
Another route is

$$
F_S(s)=P(X+Y\le s)=\iint_{x+y\le s}f_{X,Y}(x,y)\,dx\,dy,
$$

followed by differentiation when appropriate. The CDF method is often easier when the event region has simple geometry.
$m05_L28_cdf_method$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'mean-variance','proof','Mean and variance of sums',
$m05_L28_mean_variance$
Linearity of expectation does **not** require independence:

$$
E[X+Y]=E[X]+E[Y].
$$

Variance is different:

$$
\operatorname{Var}(X+Y)=\operatorname{Var}(X)+\operatorname{Var}(Y)+2\operatorname{Cov}(X,Y).
$$

Independence removes the covariance term.
$m05_L28_mean_variance$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'normal-closure','theory','Normal closure under independent sums',
$m05_L28_normal_closure$
If independent

$$
X\sim N(\mu_X,\sigma_X^2),\qquad
Y\sim N(\mu_Y,\sigma_Y^2),
$$

then

$$
X+Y\sim N(\mu_X+\mu_Y,\sigma_X^2+\sigma_Y^2).
$$

This exact closure foreshadows sampling-distribution theory.
$m05_L28_normal_closure$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'gamma-closure','theory','Gamma closure at a common rate',
$m05_L28_gamma_closure$
If independent

$$
X\sim\operatorname{Gamma}(\alpha_1,\lambda),\quad
Y\sim\operatorname{Gamma}(\alpha_2,\lambda),
$$

then

$$
X+Y\sim\operatorname{Gamma}(\alpha_1+\alpha_2,\lambda).
$$

The common-rate condition is essential.
$m05_L28_gamma_closure$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'count-closure','theory','Poisson and Binomial addition',
$m05_L28_count_closure$
Independent Poisson variables add their rates:

$$
X\sim\operatorname{Pois}(\lambda_1),\ Y\sim\operatorname{Pois}(\lambda_2)
\Rightarrow X+Y\sim\operatorname{Pois}(\lambda_1+\lambda_2).
$$

Independent Binomial variables with a common success probability $p$ add their trial counts.
$m05_L28_count_closure$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'uniform-sum','worked_example','Worked sum of two uniforms',
$m05_L28_uniform_sum$
For independent $X,Y\sim\operatorname{Uniform}(0,1)$,

$$
f_S(s)=
\begin{cases}
s,&0<s<1,\\
2-s,&1\le s<2,\\
0,&\text{otherwise}.
\end{cases}
$$

The density is triangular because diagonal intersection length first increases and then decreases.
$m05_L28_uniform_sum$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'difference','derivation','Differences as sums',
$m05_L28_difference$
For $D=X-Y$, write

$$
D=X+(-Y).
$$

If $X$ and $Y$ are independent, $X$ and $-Y$ are independent, and the density of $-Y$ is obtained by reflection. Equivalently,

$$
f_D(d)=\int f_X(x)f_Y(x-d)\,dx.
$$
$m05_L28_difference$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'weighted-sums','theory','Linear combinations',
$m05_L28_weighted_sums$
For

$$
L=aX+bY,
$$

$$
E[L]=aE[X]+bE[Y],
$$

and

$$
\operatorname{Var}(L)=a^2\operatorname{Var}(X)+b^2\operatorname{Var}(Y)+2ab\operatorname{Cov}(X,Y).
$$

This identity is fundamental for estimators, portfolios and regression contrasts.
$m05_L28_weighted_sums$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'computation','application','Numerical convolution and simulation',
$m05_L28_computation$
### Python
```python
import numpy as np
rng = np.random.default_rng(28)
s = rng.random(200000) + rng.random(200000)
np.mean(s), np.var(s)
```

### R
```r
set.seed(28)
s <- runif(200000) + runif(200000)
mean(s); var(s)
```

For two Uniform$(0,1)$ variables, theory predicts $E[S]=1$ and $\operatorname{Var}(S)=1/6$.
$m05_L28_computation$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'misconception','misconception','Sum-distribution misconceptions',
$m05_L28_misconception$
Frequent errors include adding densities pointwise, using the variance-addition rule without checking covariance, forgetting convolution support, failing to split piecewise limits and assuming every family is closed under addition.
$m05_L28_misconception$,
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
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'mastery','mastery_check','Mastery criterion',
$m05_L28_mastery$
The learner should derive discrete and continuous convolution, obtain correct support limits, use the CDF method when advantageous, calculate means/variances of linear combinations and recognise common closure families.

Challenge: derive the density of $X-Y$ for independent Uniform$(0,1)$ variables and explain its symmetry.
$m05_L28_mastery$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'orientation','orientation','Problem class: geometry before algebra',
$m05_L29_orientation$
This problem class integrates M05. Each task should begin with four questions: **What is the support? What quantity is requested? Which representation is cheapest? Which assumptions are actually available?**

![Joint-distribution problem-solving workflow](/academic/stat-ug-101/m05/problem-class-workflow.svg)
$m05_L29_orientation$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'protocol','application','The M05 problem-solving protocol',
$m05_L29_protocol$
Use the sequence:

1. identify discrete/continuous structure;
2. sketch or tabulate support;
3. validate/normalise if needed;
4. derive marginals before conditionals;
5. test independence by factorisation and support;
6. compute $E[XY]$ before covariance;
7. use convolution or a CDF region for sums;
8. verify with bounds, units or computation.
$m05_L29_protocol$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'support-sketch','application','Support-sketch drill',
$m05_L29_support_sketch$
Sketch each support and rewrite it in both integration orders:

$$
A=\{(x,y):0<y<x<1\},
$$

$$
B=\{(x,y):x>0,y>0,x+y<1\},
$$

$$
C=\{(x,y):-1<x<1,x^2<y<1\}.
$$

The objective is to read bounds from geometry rather than memorise templates.
$m05_L29_support_sketch$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'order-choice','application','Choosing the cheaper integration order',
$m05_L29_order_choice$
A good order minimises piecewise splitting and makes the inner antiderivative simple.

Before integrating, ask whether vertical or horizontal slices cross the support in one interval. If one order requires two cases and the other requires one, choose the one-case order unless the integrand strongly favours otherwise.
$m05_L29_order_choice$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'problem-a','worked_example','Problem A: discrete joint table',
$m05_L29_problem_a$
A joint PMF is proportional to $x+y$ for $x\in\{1,2\}$ and $y\in\{0,1,2\}$.

Tasks: find the normalising constant, both marginals, $P(X=2\mid Y=1)$, test independence, calculate $E[X],E[Y],E[XY]$ and covariance.
$m05_L29_problem_a$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'solution-a','derivation','Problem A solution structure',
$m05_L29_solution_a$
The unnormalised cell weights are

$$
1,2,3,2,3,4,
$$

which sum to 15, so $c=1/15$.

For $Y=1$, the two cell probabilities are $2/15$ and $3/15$, hence

$$
P(X=2\mid Y=1)=\frac{3}{5}.
$$

Independence fails because the joint table is not the outer product of its marginals. Finish covariance from $E[XY]-E[X]E[Y]$.
$m05_L29_solution_a$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'problem-b','worked_example','Problem B: continuous triangular density',
$m05_L29_problem_b$
Let

$$
f(x,y)=c(x+y),\qquad 0<y<x<1.
$$

Tasks: find $c$, derive both marginals, calculate $f_{Y\mid X}$, find $E[Y\mid X=x]$, test independence, and calculate $P(X+Y<1)$.
$m05_L29_problem_b$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'solution-b-normalise','derivation','Problem B: normalisation and marginals',
$m05_L29_solution_b_normalise$
Normalisation gives $c=2$.

Then

$$
f_X(x)=\int_0^x2(x+y)\,dy=3x^2,
$$

while

$$
f_Y(y)=\int_y^12(x+y)\,dx=1+2y-3y^2,
$$

for $0<y<1$.
$m05_L29_solution_b_normalise$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'solution-b-conditional','derivation','Problem B: conditioning and dependence',
$m05_L29_solution_b_conditional$
For $0<y<x<1$,

$$
f_{Y\mid X}(y\mid x)
=\frac{2(x+y)}{3x^2}.
$$

The conditional support $0<y<x$ depends on $x$, so independence is impossible. Conditional means follow from the same slice; in this model, $E[Y\mid X=x]=5x/9$.
$m05_L29_solution_b_conditional$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'solution-b-region','derivation','Problem B: event geometry for X+Y<1',
$m05_L29_solution_b_region$
The event $x+y<1$ intersects the support $0<y<x<1$.

For vertical slices, $y<\min(x,1-x)$. The switch occurs at $x=1/2$, so

$$
P(X+Y<1)
=
\int_0^{1/2}\int_0^x2(x+y)\,dy\,dx
+
\int_{1/2}^{1}\int_0^{1-x}2(x+y)\,dy\,dx.
$$

The geometry explains why the calculation is piecewise.
$m05_L29_solution_b_region$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'problem-c','worked_example','Problem C: sum of independent exponentials',
$m05_L29_problem_c$
Let independent $X,Y\sim\operatorname{Exp}(\lambda)$ and $S=X+Y$.

Tasks: derive $f_S$ by convolution, identify the resulting family, then verify its mean and variance by both the family formula and sum identities.
$m05_L29_problem_c$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'solution-c','derivation','Problem C solution: Erlang from convolution',
$m05_L29_solution_c$
For $s>0$,

$$
f_S(s)=\int_0^s \lambda e^{-\lambda x}\lambda e^{-\lambda(s-x)}dx
=\lambda^2se^{-\lambda s}.
$$

Thus

$$
S\sim\operatorname{Gamma}(2,\lambda)
$$

in shape–rate form, with mean $2/\lambda$ and variance $2/\lambda^2$.
$m05_L29_solution_c$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'problem-d','worked_example','Problem D: nonlinear dependence with zero correlation',
$m05_L29_problem_d$
Let $X\sim\operatorname{Uniform}(-1,1)$ and $Y=X^2$.

Tasks: determine whether $X$ and $Y$ are independent, compute covariance, interpret correlation, and explain why a scatterplot would reveal dependence that correlation misses.
$m05_L29_problem_d$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'solution-d','derivation','Problem D solution: association beyond correlation',
$m05_L29_solution_d$
Because $Y$ is a deterministic function of $X$, the variables are dependent.

Symmetry gives $E[X]=E[X^3]=0$, hence

$$
\operatorname{Cov}(X,Y)=0.
$$

Therefore the population correlation is zero despite perfect nonlinear dependence. Correlation answers a narrower question than independence.
$m05_L29_solution_d$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'computation','application','Computational verification challenge',
$m05_L29_computation$
Use simulation to check one discrete and one continuous result, but report **which theoretical statement is being verified**.

### Python
```python
import numpy as np
rng = np.random.default_rng(29)
x = rng.uniform(-1,1,200000)
y = x**2
np.corrcoef(x,y)[0,1]
```

The numerical result should be close to zero while the deterministic relationship remains visually obvious.
$m05_L29_computation$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'exam-strategy','application','Exam and tutoring strategy',
$m05_L29_exam_strategy$
Allocate the first minute of a joint-density problem to a support sketch and annotation of requested regions. Write marginals before conditionals, state independence criteria explicitly, and keep covariance algebra separate from correlation scaling.

A structured setup earns marks even before the final integral is evaluated.
$m05_L29_exam_strategy$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'error-audit','misconception','Error audit across M05',
$m05_L29_error_audit$
Audit solutions for these high-frequency failures: rectangularising a non-rectangular support, omitting normalisation, dividing by the wrong marginal, claiming independence from zero covariance, adding variances without checking covariance, and writing convolution limits that include impossible values.
$m05_L29_error_audit$,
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
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'mastery','mastery_check','M05 mastery synthesis',
$m05_L29_mastery$
A learner has mastered M05 when they can move between joint, marginal and conditional laws; reason from support geometry; test independence; calculate covariance/correlation; derive sums; and choose a computational check without replacing mathematical justification.

The defining habit is **structure first, calculation second**.
$m05_L29_mastery$,
180,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

delete from public.academic_teaching_intelligence
where lesson_id in (
      '85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,
      '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,
      '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,
      'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,
      '0fa87f09-832c-4db4-ac83-685406d08925'::uuid,
      '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid
)
and title like 'M05 ·%';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'teaching_strategy','M05 · L24 · Teaching progression',
$m05_L24_ti_1$
Start with a support sketch, then move from region probability to joint CDF, double integration and two-variable LOTUS.
$m05_L24_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'explanation_variant','M05 · L24 · Explanation variants',
$m05_L24_ti_2$
Use grid, surface, contour and slice views so the learner sees a joint law as geometry rather than a longer formula.
$m05_L24_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'misconception','M05 · L24 · Misconception diagnostic',
$m05_L24_ti_3$
Ask whether a proposed double integral matches the shaded event-support intersection before discussing algebra.
$m05_L24_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'diagnostic_question','M05 · L24 · Mathematical diagnostic',
$m05_L24_ti_4$
Validate a joint density, change integration order, compute a region probability and recover density from a smooth joint CDF.
$m05_L24_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'intervention_strategy','M05 · L24 · Intervention strategy',
$m05_L24_ti_5$
When limits are wrong, remove the integrand and reconstruct only the support with vertical and horizontal slices.
$m05_L24_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'socratic_sequence','M05 · L24 · Socratic sequence',
$m05_L24_ti_6$
Which pairs are possible? What does one slice look like? What region corresponds to the event? Which order avoids piecewise limits?
$m05_L24_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'diagnostic_question','M05 · L24 · Computation diagnostic',
$m05_L24_ti_7$
Numerically reproduce one double integral and compare it with the analytic value and probability bounds.
$m05_L24_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'explanation_variant','M05 · L24 · Visual teaching protocol',
$m05_L24_ti_8$
Use the support and integration-order visuals before introducing any general double-integral notation.
$m05_L24_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'teaching_strategy','M05 · L24 · Workshop protocol',
$m05_L24_ti_9$
Workshop: support → normalisation → event region → order swap → joint CDF → LOTUS.
$m05_L24_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid,'mastery_criterion','M05 · L24 · Mastery criterion',
$m05_L24_ti_10$
Mastery: learner can translate a verbal joint event into a correct two-dimensional region and integral without prompting.
$m05_L24_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'teaching_strategy','M05 · L25 · Teaching progression',
$m05_L25_ti_1$
Treat marginalisation as collapsing a dimension and conditioning as slicing then renormalising.
$m05_L25_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'explanation_variant','M05 · L25 · Explanation variants',
$m05_L25_ti_2$
Use row totals, cross-sectional density slices, Bayes factorisation and conditional-support views.
$m05_L25_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'misconception','M05 · L25 · Misconception diagnostic',
$m05_L25_ti_3$
Test whether the learner changes support after conditioning and uses the correct marginal denominator.
$m05_L25_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'diagnostic_question','M05 · L25 · Mathematical diagnostic',
$m05_L25_ti_4$
Derive both marginals, one conditional density and one conditional expectation from a triangular joint density.
$m05_L25_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'intervention_strategy','M05 · L25 · Intervention strategy',
$m05_L25_ti_5$
Make the learner draw the fixed-x or fixed-y slice before writing marginal or conditional limits.
$m05_L25_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'socratic_sequence','M05 · L25 · Socratic sequence',
$m05_L25_ti_6$
What is being held fixed? What values remain possible? What constant makes the slice integrate to one?
$m05_L25_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'diagnostic_question','M05 · L25 · Computation diagnostic',
$m05_L25_ti_7$
Numerically verify that every derived marginal/conditional integrates to one on its stated support.
$m05_L25_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'explanation_variant','M05 · L25 · Visual teaching protocol',
$m05_L25_ti_8$
Use the marginal-conditional visual to distinguish collapse from slice-and-renormalise.
$m05_L25_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'teaching_strategy','M05 · L25 · Workshop protocol',
$m05_L25_ti_9$
Workshop: joint support → marginals → conditionals → conditional mean → total expectation.
$m05_L25_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid,'mastery_criterion','M05 · L25 · Mastery criterion',
$m05_L25_ti_10$
Mastery: learner obtains correct support-dependent marginals and conditionals without treating formulas as context-free.
$m05_L25_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'teaching_strategy','M05 · L26 · Teaching progression',
$m05_L26_ti_1$
Teach independence from event factorisation, then PMF/PDF/CDF criteria, with support geometry as a fast falsification tool.
$m05_L26_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'explanation_variant','M05 · L26 · Explanation variants',
$m05_L26_ti_2$
Use product tables, rectangular supports, conditional invariance and counterexamples with forbidden pairs.
$m05_L26_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'misconception','M05 · L26 · Misconception diagnostic',
$m05_L26_ti_3$
Ask whether zero correlation or one matching cell is sufficient to prove independence.
$m05_L26_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'diagnostic_question','M05 · L26 · Mathematical diagnostic',
$m05_L26_ti_4$
Test one discrete and one continuous model for independence using both marginals and support.
$m05_L26_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'intervention_strategy','M05 · L26 · Intervention strategy',
$m05_L26_ti_5$
If factorisation reasoning is weak, compare the actual support with the Cartesian product of marginal supports.
$m05_L26_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'socratic_sequence','M05 · L26 · Socratic sequence',
$m05_L26_ti_6$
If X is known, does the allowable set for Y change? Would the product of marginals assign mass to forbidden pairs?
$m05_L26_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'diagnostic_question','M05 · L26 · Computation diagnostic',
$m05_L26_ti_7$
Simulate independent variables and explain why near-zero empirical correlation is evidence but not a proof.
$m05_L26_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'explanation_variant','M05 · L26 · Visual teaching protocol',
$m05_L26_ti_8$
Use the factorisation visual to contrast rectangular independent support with constrained dependent support.
$m05_L26_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'teaching_strategy','M05 · L26 · Workshop protocol',
$m05_L26_ti_9$
Workshop: event definition → factorisation → support test → functions of independent variables → pairwise/mutual distinction.
$m05_L26_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid,'mastery_criterion','M05 · L26 · Mastery criterion',
$m05_L26_ti_10$
Mastery: learner can prove or disprove independence and articulate why it is stronger than zero covariance.
$m05_L26_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'teaching_strategy','M05 · L27 · Teaching progression',
$m05_L27_ti_1$
Build covariance from centred products, derive E[XY] identity, then scale to correlation and challenge interpretation with nonlinear dependence.
$m05_L27_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'explanation_variant','M05 · L27 · Explanation variants',
$m05_L27_ti_2$
Use quadrant signs around the mean, algebraic identities, covariance-matrix structure and scatterplot counterexamples.
$m05_L27_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'misconception','M05 · L27 · Misconception diagnostic',
$m05_L27_ti_3$
Ask whether correlation zero implies no relationship and whether covariance can be compared across units.
$m05_L27_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'diagnostic_question','M05 · L27 · Mathematical diagnostic',
$m05_L27_ti_4$
Compute E[XY], covariance, correlation and variance of a linear combination from a joint law.
$m05_L27_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'intervention_strategy','M05 · L27 · Intervention strategy',
$m05_L27_ti_5$
When signs are confusing, classify points by whether each coordinate is above or below its mean.
$m05_L27_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'socratic_sequence','M05 · L27 · Socratic sequence',
$m05_L27_ti_6$
What sign does each centred product have? What changes under shifting? What changes under scaling?
$m05_L27_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'diagnostic_question','M05 · L27 · Computation diagnostic',
$m05_L27_ti_7$
Compare theoretical population quantities with sample cov/cor software outputs and identify the denominator convention.
$m05_L27_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'explanation_variant','M05 · L27 · Visual teaching protocol',
$m05_L27_ti_8$
Use the covariance-correlation visual to connect sign, strength, scaling and nonlinear counterexamples.
$m05_L27_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'teaching_strategy','M05 · L27 · Workshop protocol',
$m05_L27_ti_9$
Workshop: centred product → E[XY] identity → affine rules → correlation bound → zero-covariance counterexample.
$m05_L27_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid,'mastery_criterion','M05 · L27 · Mastery criterion',
$m05_L27_ti_10$
Mastery: learner uses covariance correctly in variance algebra and interprets correlation without causal or independence claims.
$m05_L27_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'teaching_strategy','M05 · L28 · Teaching progression',
$m05_L28_ti_1$
Introduce sums as diagonal projections of joint probability, then derive discrete and continuous convolution from that geometry.
$m05_L28_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'explanation_variant','M05 · L28 · Explanation variants',
$m05_L28_ti_2$
Use diagonal slices, CDF regions, closure families and simulation as complementary views of a sum.
$m05_L28_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'misconception','M05 · L28 · Misconception diagnostic',
$m05_L28_ti_3$
Ask why densities cannot simply be added and why convolution limits change with the target sum.
$m05_L28_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'diagnostic_question','M05 · L28 · Mathematical diagnostic',
$m05_L28_ti_4$
Derive a discrete convolution, a piecewise continuous convolution and variance of a weighted sum.
$m05_L28_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'intervention_strategy','M05 · L28 · Intervention strategy',
$m05_L28_ti_5$
Draw the support and the line x+y=s; read the allowed x-interval directly from their intersection.
$m05_L28_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'socratic_sequence','M05 · L28 · Socratic sequence',
$m05_L28_ti_6$
Which pairs produce the same sum? How long is the diagonal slice? Where does that intersection change form?
$m05_L28_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'diagnostic_question','M05 · L28 · Computation diagnostic',
$m05_L28_ti_7$
Simulate a sum and verify its theoretical mean, variance and one probability or density feature.
$m05_L28_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'explanation_variant','M05 · L28 · Visual teaching protocol',
$m05_L28_ti_8$
Use the convolution visual to make the moving diagonal slice concrete before presenting the integral.
$m05_L28_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'teaching_strategy','M05 · L28 · Workshop protocol',
$m05_L28_ti_9$
Workshop: sum event → support → convolution limits → piecewise density → moments → closure cases.
$m05_L28_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'0fa87f09-832c-4db4-ac83-685406d08925'::uuid,'mastery_criterion','M05 · L28 · Mastery criterion',
$m05_L28_ti_10$
Mastery: learner derives sum distributions with correct support and states exactly where independence is required.
$m05_L28_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'teaching_strategy','M05 · L29 · Teaching progression',
$m05_L29_ti_1$
Run the class as mixed problems where method selection is part of the assessed reasoning, not only final arithmetic.
$m05_L29_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'explanation_variant','M05 · L29 · Explanation variants',
$m05_L29_ti_2$
Alternate discrete tables, triangular densities, convolution, nonlinear dependence and computational verification.
$m05_L29_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'misconception','M05 · L29 · Misconception diagnostic',
$m05_L29_ti_3$
Use an error-audit task where learners identify invalid support, conditioning, independence and variance steps.
$m05_L29_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'diagnostic_question','M05 · L29 · Mathematical diagnostic',
$m05_L29_ti_4$
Give one unseen joint model requiring normalisation, marginals, a conditional, covariance and an event probability.
$m05_L29_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'intervention_strategy','M05 · L29 · Intervention strategy',
$m05_L29_ti_5$
If a learner stalls, ask only for the support sketch and requested quantity before allowing any calculation.
$m05_L29_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'socratic_sequence','M05 · L29 · Socratic sequence',
$m05_L29_ti_6$
What representation is cheapest here: table, joint integral, conditional factorisation, covariance identity, CDF region or convolution?
$m05_L29_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'diagnostic_question','M05 · L29 · Computation diagnostic',
$m05_L29_ti_7$
Require a simulation or numerical integral that checks a derived result while keeping the analytic solution primary.
$m05_L29_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'explanation_variant','M05 · L29 · Visual teaching protocol',
$m05_L29_ti_8$
Use the workflow visual as a decision map, not as a formula sheet.
$m05_L29_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'teaching_strategy','M05 · L29 · Workshop protocol',
$m05_L29_ti_9$
Workshop: classify → sketch → derive → interpret → verify → audit assumptions.
$m05_L29_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid,'mastery_criterion','M05 · L29 · Mastery criterion',
$m05_L29_ti_10$
Mastery: learner independently selects a valid method for an unfamiliar M05 problem and defends each assumption.
$m05_L29_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

do $verify$
declare
  v_lessons integer; v_sections integer; v_ti integer;
  v_min_sections integer; v_max_sections integer;
  v_min_ti integer; v_max_ti integer;
  v_bad_sections integer; v_bad_ti integer; v_delivery integer; v_l29_sections integer;
begin
  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101' and m.module_key='M05' and l.lesson_number between 24 and 29;
  if v_lessons <> 6 then raise exception 'M05 expected 6 lessons, found %.',v_lessons; end if;

  select count(*) into v_sections from public.academic_lesson_sections where lesson_id in ('85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid, '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid, '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid, 'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid, '0fa87f09-832c-4db4-ac83-685406d08925'::uuid, '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid);
  if v_sections <> 98 then raise exception 'M05 expected 98 sections, found %.',v_sections; end if;

  select min(n),max(n) into v_min_sections,v_max_sections from(
    select lesson_id,count(*) n from public.academic_lesson_sections
    where lesson_id in ('85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid, '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid, '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid, 'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid, '0fa87f09-832c-4db4-ac83-685406d08925'::uuid, '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid) group by lesson_id
  )x;
  if v_min_sections <> 16 or v_max_sections <> 18 then
    raise exception 'M05 expected 16–18 sections per lesson, found range %–%.',v_min_sections,v_max_sections;
  end if;

  select count(*) into v_l29_sections
  from public.academic_lesson_sections
  where lesson_id='6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid;
  if v_l29_sections <> 18 then
    raise exception 'M05 L29 expected 18 sections, found %.',v_l29_sections;
  end if;

  select count(*) into v_ti from public.academic_teaching_intelligence
  where lesson_id in ('85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid, '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid, '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid, 'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid, '0fa87f09-832c-4db4-ac83-685406d08925'::uuid, '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid) and title like 'M05 ·%';
  if v_ti <> 60 then raise exception 'M05 expected 60 TI records, found %.',v_ti; end if;

  select min(n),max(n) into v_min_ti,v_max_ti from(
    select lesson_id,count(*) n from public.academic_teaching_intelligence
    where lesson_id in ('85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid, '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid, '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid, 'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid, '0fa87f09-832c-4db4-ac83-685406d08925'::uuid, '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid) and title like 'M05 ·%' group by lesson_id
  )x;
  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'M05 expected 10 TI items per lesson, found range %–%.',v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections from public.academic_lesson_sections
  where lesson_id in ('85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid, '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid, '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid, 'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid, '0fa87f09-832c-4db4-ac83-685406d08925'::uuid, '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid) and lifecycle_status<>'draft';
  select count(*) into v_bad_ti from public.academic_teaching_intelligence
  where lesson_id in ('85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid, '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid, '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid, 'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid, '0fa87f09-832c-4db4-ac83-685406d08925'::uuid, '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid) and title like 'M05 ·%' and lifecycle_status<>'draft';
  select count(*) into v_delivery from public.academic_delivery_bindings
  where lesson_id in ('85f3be0c-4bf2-4f80-9fca-d465bfd49e06'::uuid, '0ee5d875-2e0e-490c-ac39-fc4db1dcff2e'::uuid, '134d8e18-ac0b-4e88-b730-c3270f053cd4'::uuid, 'bf70fb30-6481-4c8d-88b3-9dfbf4217942'::uuid, '0fa87f09-832c-4db4-ac83-685406d08925'::uuid, '6e8fe6ef-3a4f-48df-a04b-a32f0411fe2c'::uuid) and enabled=true;

  if v_bad_sections<>0 or v_bad_ti<>0 then raise exception 'M05 contains non-draft authored records.'; end if;
  if v_delivery<>0 then raise exception 'M05 delivery is unexpectedly enabled.'; end if;
end;
$verify$;

commit;
