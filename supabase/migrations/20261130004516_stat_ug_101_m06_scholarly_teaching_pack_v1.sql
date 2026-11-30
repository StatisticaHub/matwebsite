-- MAT STAT-UG-101 M06 · Transformations & Distributional Tools
-- 91 scholarly sections · 50 teaching-intelligence records · 6 visuals
begin;

do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101'
    and m.module_key='M06'
    and l.id in (
      'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,
      '09776524-14f3-469d-9442-d21020a7da5b'::uuid,
      '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,
      '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,
      'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid
    );
  if v_count <> 5 then
    raise exception 'M06 identity gate failed: expected 5 exact lesson IDs, found %.',v_count;
  end if;
end;
$identity$;

with lesson_updates(id,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,180,5,'Develop discrete transformations as push-forward probability, with explicit preimages, support mapping and many-to-one aggregation.','Derive PMFs of transformed discrete variables, track transformed support and use LOTUS without unnecessary re-derivation.'),
('09776524-14f3-469d-9442-d21020a7da5b'::uuid,190,5,'Develop continuous transformations through the CDF method, inverse mappings, derivative factors and multiple-root reasoning.','Derive transformed continuous distributions using CDF and change-of-variable methods, including monotone and non-monotone maps.'),
('12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,205,5,'Build multivariate change of variables from geometry, invertibility, support transformation and Jacobian determinants, with advanced worked derivations.','Transform joint densities correctly by finding inverse maps, Jacobians and transformed supports, and interpret determinant scaling geometrically.'),
('7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,195,5,'Deepen convolution beyond M05 by deriving limits from support geometry, comparing PMF/PDF/CDF routes and connecting closure families.','Derive distributions of sums and differences by convolution, choose correct limits and verify results analytically and computationally.'),
('f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,205,5,'Develop PGFs and MGFs as algebraic encodings of distributions, moments and independent sums, while teaching existence and uniqueness conditions carefully.','Use generating functions to recover moments, coefficients and distributions of independent sums, and know when an MGF argument is valid.')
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'orientation','orientation','Probability moves through a mapping',
$m06_L30_orientation$
If $Y=g(X)$, the distribution of $Y$ is obtained by **pushing the probability mass of $X$ through the map $g$**. The key object is not a derivative; it is the set of input values that land on each output value.

$$
P(Y=y)=P(g(X)=y).
$$

![Discrete transformation mapping](/academic/stat-ug-101/m06/discrete-transformation-map.svg)
$m06_L30_orientation$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_L30_prerequisite$
The learner should be comfortable with discrete support, PMFs, events, sums and LOTUS.

Diagnostic: if $X$ has support $\{-2,-1,0,1,2\}$ and $Y=X^2$, ask which values of $X$ contribute to $P(Y=1)$. A learner who writes only $P(X=1)$ has not yet internalised many-to-one transformations.
$m06_L30_prerequisite$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'pushforward','theory','The push-forward rule',
$m06_L30_pushforward$
For a discrete random variable $X$ with PMF $p_X$, the transformed variable $Y=g(X)$ has

$$
p_Y(y)=\sum_{x:\,g(x)=y}p_X(x).
$$

The sum is over the **preimage** of $y$. This formula is the discrete transformation rule in its most general form.
$m06_L30_pushforward$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'support','theory','Transform the support before the probabilities',
$m06_L30_support$
If $S_X$ is the support of $X$, then

$$
S_Y=g(S_X)=\{g(x):x\in S_X\}.
$$

Repeated output values are listed once. Support mapping should happen before probability calculation because it reveals whether the transformation is one-to-one or many-to-one.
$m06_L30_support$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'one-to-one','derivation','One-to-one transformations',
$m06_L30_one_to_one$
If $g$ is one-to-one on the support of $X$, each attainable $y$ has one inverse value $x=g^{-1}(y)$, so

$$
p_Y(y)=p_X(g^{-1}(y)).
$$

No probability mass is merged. The transformation merely relabels the atoms.
$m06_L30_one_to_one$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'many-to-one','derivation','Many-to-one transformations aggregate mass',
$m06_L30_many_to_one$
When several input values map to one output, their probabilities must be added.

For $Y=X^2$,

$$
p_Y(y)=p_X(\sqrt y)+p_X(-\sqrt y)
$$

whenever both square roots belong to the support of $X$. The exact preimage must always be checked rather than assumed.
$m06_L30_many_to_one$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'indicator','application','Indicator transformations',
$m06_L30_indicator$
For an event $A$, define $Y=\mathbf 1\{X\in A\}$. Then $Y$ is Bernoulli with

$$
P(Y=1)=P(X\in A),\qquad P(Y=0)=1-P(X\in A).
$$

Indicator transformations turn arbitrary events into random variables and become fundamental in expectation, counting and asymptotic arguments.
$m06_L30_indicator$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'affine','theory','Affine transformations of lattice variables',
$m06_L30_affine$
For $Y=aX+b$ with $a\ne0$, the transformed support is $aS_X+b$ and

$$
P(Y=y)=P\!\left(X=\frac{y-b}{a}\right)
$$

for attainable lattice points. The mean and variance follow structurally:

$$
E[Y]=aE[X]+b,\qquad \operatorname{Var}(Y)=a^2\operatorname{Var}(X).
$$
$m06_L30_affine$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'parity','application','Parity and modulo transformations',
$m06_L30_parity$
Transformations such as $Y=X\bmod m$ collapse an infinite or large support into residue classes.

For $m=2$,

$$
P(Y=0)=\sum_{x\text{ even}}p_X(x),\qquad
P(Y=1)=\sum_{x\text{ odd}}p_X(x).
$$

This is a useful model for parity, cyclical states and grouped counts.
$m06_L30_parity$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'coarsening','application','Binning and coarsening',
$m06_L30_coarsening$
If $Y=\lfloor X/k\rfloor$, multiple consecutive values of $X$ are grouped into one bin. For integer-valued $X$,

$$
P(Y=j)=\sum_{x=jk}^{(j+1)k-1}p_X(x).
$$

Coarsening reduces information: $Y$ may not determine the original $X$.
$m06_L30_coarsening$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'lotus','derivation','LOTUS avoids unnecessary distribution derivations',
$m06_L30_lotus$
If only an expectation is required, derive it directly from $X$:

$$
E[h(Y)]=E[h(g(X))]=\sum_x h(g(x))p_X(x).
$$

There is no need to construct $p_Y$ first unless the distribution of $Y$ itself is needed.
$m06_L30_lotus$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'worked-square','worked_example','Worked example: a many-to-one square map',
$m06_L30_worked_square$
Let

$$
P(X=-2,-1,0,1,2)=(0.1,0.2,0.3,0.25,0.15)
$$

and $Y=X^2$. Then $S_Y=\{0,1,4\}$ and

$$
P(Y=0)=0.3,
$$

$$
P(Y=1)=0.2+0.25=0.45,
$$

$$
P(Y=4)=0.1+0.15=0.25.
$$

The probabilities still sum to one because mass has been regrouped, not created or lost.
$m06_L30_worked_square$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'worked-binomial','worked_example','Worked example: complementing a Binomial count',
$m06_L30_worked_binomial$
If $X\sim\operatorname{Bin}(n,p)$ counts successes and $Y=n-X$ counts failures, then

$$
P(Y=y)=P(X=n-y)
=\binom{n}{y}(1-p)^y p^{n-y}.
$$

Therefore

$$
Y\sim\operatorname{Bin}(n,1-p).
$$

The result follows by transformation, not by memorising a separate distributional fact.
$m06_L30_worked_binomial$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'computation','application','Computational push-forward of a PMF',
$m06_L30_computation$
### R
```r
x <- -2:2
px <- c(.1,.2,.3,.25,.15)
y <- x^2
aggregate(px, by=list(y=y), FUN=sum)
```

### Python
```python
from collections import defaultdict
x = [-2,-1,0,1,2]
p = [.1,.2,.3,.25,.15]
out = defaultdict(float)
for xi, pi in zip(x,p):
    out[xi**2] += pi
```

The computational algorithm mirrors the mathematical preimage sum exactly.
$m06_L30_computation$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'misconception','misconception','Common discrete-transformation errors',
$m06_L30_misconception$
Frequent errors include transforming probabilities instead of outcomes, forgetting to merge preimages, retaining impossible output values, assuming a many-to-one map has an inverse, and deriving a full PMF when LOTUS would answer the question directly.

A reliable check is: **what inputs produce this output?**
$m06_L30_misconception$,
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
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'mastery','mastery_check','Mastery synthesis',
$m06_L30_mastery$
A learner has mastered discrete transformations when they can map support first, distinguish one-to-one from many-to-one maps, aggregate probability over preimages, use indicators and coarsening correctly, and decide whether the transformed PMF is actually needed.

The governing rule is

$$
p_Y(y)=\sum_{x:g(x)=y}p_X(x).
$$
$m06_L30_mastery$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'orientation','orientation','From transformed events to transformed density',
$m06_L31_orientation$
For continuous variables, transforming outcomes changes both **location** and **density scale**. The safest universal starting point is the CDF:

$$
F_Y(y)=P(g(X)\le y).
$$

![Continuous transformation workflow](/academic/stat-ug-101/m06/continuous-transformation-cdf.svg)
$m06_L31_orientation$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_L31_prerequisite$
The learner should be fluent with continuous CDFs/PDFs, differentiation, inverse functions, support and chain-rule derivatives.

Diagnostic: for $X>0$ and $Y=X^2$, ask whether $Y$ can be negative and what event in $X$ corresponds to $Y\le y$.
$m06_L31_prerequisite$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'cdf-method','theory','The CDF method is universal',
$m06_L31_cdf_method$
For any transformation $Y=g(X)$,

$$
F_Y(y)=P(g(X)\le y).
$$

Rewrite the event in terms of $X$, evaluate it using $F_X$, and differentiate where appropriate:

$$
f_Y(y)=\frac{d}{dy}F_Y(y).
$$

This method remains valid even when $g$ is not one-to-one.
$m06_L31_cdf_method$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'increasing','derivation','Monotone increasing transformation',
$m06_L31_increasing$
If $g$ is strictly increasing and differentiable, then

$$
F_Y(y)=P(X\le g^{-1}(y))=F_X(g^{-1}(y)).
$$

Differentiating gives

$$
f_Y(y)=f_X(g^{-1}(y))\left|\frac{d}{dy}g^{-1}(y)\right|.
$$
$m06_L31_increasing$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'decreasing','derivation','Monotone decreasing transformation',
$m06_L31_decreasing$
If $g$ is strictly decreasing,

$$
F_Y(y)=P(X\ge g^{-1}(y))
=1-F_X(g^{-1}(y))
$$

for a continuous $X$. Differentiation again produces the absolute inverse-derivative factor.

The absolute value prevents density from becoming negative when the inverse slope is negative.
$m06_L31_decreasing$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'change-variable','theory','One-dimensional change-of-variable formula',
$m06_L31_change_variable$
For a differentiable one-to-one transformation $Y=g(X)$,

$$
f_Y(y)=f_X(x(y))\left|\frac{dx}{dy}\right|,
$$

where $x(y)=g^{-1}(y)$.

The derivative factor compensates for local stretching or compression of the measurement axis.
$m06_L31_change_variable$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'density-geometry','theory','Why the derivative factor appears',
$m06_L31_density_geometry$
For a small interval,

$$
P(y<Y<y+dy)\approx f_Y(y)\,dy.
$$

The corresponding input interval has width approximately $|dx/dy|dy$, so probability conservation gives

$$
f_Y(y)dy\approx f_X(x)\left|\frac{dx}{dy}\right|dy.
$$

![Density rescales under stretching](/academic/stat-ug-101/m06/density-stretching.svg)
$m06_L31_density_geometry$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'support','application','Support transformation is not optional',
$m06_L31_support$
The density formula is meaningful only on the transformed support

$$
S_Y=g(S_X).
$$

For example, if $X>0$ and $Y=\log X$, then $Y\in\mathbb R$; if $X\in(0,1)$ and $Y=X^2$, then $Y\in(0,1)$.

Support errors often survive algebraic manipulation, so determine support before simplifying the density.
$m06_L31_support$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'affine','worked_example','Affine transformation as a consistency check',
$m06_L31_affine$
Let $Y=aX+b$, $a\ne0$. Then

$$
x=\frac{y-b}{a},\qquad \left|\frac{dx}{dy}\right|=\frac1{|a|}.
$$

Therefore

$$
f_Y(y)=\frac1{|a|}f_X\left(\frac{y-b}{a}\right).
$$

This agrees with familiar location-scale transformations such as standardisation.
$m06_L31_affine$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'square-positive','worked_example','Monotone nonlinear example: squaring a positive variable',
$m06_L31_square_positive$
Suppose $X\sim\operatorname{Exp}(\lambda)$ and $Y=X^2$. Since $X>0$, the map is one-to-one:

$$
x=\sqrt y,\qquad \frac{dx}{dy}=\frac1{2\sqrt y}.
$$

Hence for $y>0$,

$$
f_Y(y)=\frac{\lambda e^{-\lambda\sqrt y}}{2\sqrt y}.
$$
$m06_L31_square_positive$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'multiple-roots','derivation','Non-monotone transformations require all inverse branches',
$m06_L31_multiple_roots$
If $g(x)=y$ has several simple roots $x_1(y),\ldots,x_k(y)$ on the support, then

$$
f_Y(y)=\sum_{j=1}^k f_X(x_j(y))\left|\frac{dx_j}{dy}\right|.
$$

Each inverse branch contributes probability density. Omitting a valid root loses probability mass.
$m06_L31_multiple_roots$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'square-symmetric','worked_example','Worked example: squaring Uniform(-1,1)',
$m06_L31_square_symmetric$
Let $X\sim\operatorname{Uniform}(-1,1)$ and $Y=X^2$. For $0<y<1$, the roots are $\pm\sqrt y$ and $f_X=1/2$.

Thus

$$
f_Y(y)=\frac12\frac1{2\sqrt y}+\frac12\frac1{2\sqrt y}
=\frac1{2\sqrt y}.
$$

Although the density diverges near zero, it integrates to one.
$m06_L31_square_symmetric$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'absolute','application','Absolute-value and folded distributions',
$m06_L31_absolute$
For $Y=|X|$ and $y>0$,

$$
f_Y(y)=f_X(y)+f_X(-y).
$$

If $X$ is symmetric about zero, this becomes

$$
f_Y(y)=2f_X(y),\qquad y>0.
$$

This is the basic mechanism behind folded distributions.
$m06_L31_absolute$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'lognormal','worked_example','Exponentiating a normal variable',
$m06_L31_lognormal$
If $X\sim N(\mu,\sigma^2)$ and $Y=e^X$, then $x=\log y$ and $dx/dy=1/y$. Hence

$$
f_Y(y)=\frac{1}{y\sigma\sqrt{2\pi}}
\exp\left[-\frac{(\log y-\mu)^2}{2\sigma^2}\right],\qquad y>0.
$$

This derives the lognormal distribution from a normal variable.
$m06_L31_lognormal$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'simulation','application','Transformation as a simulation engine',
$m06_L31_simulation$
A transformation can construct random variables. If $U\sim\operatorname{Uniform}(0,1)$ and $F$ is a continuous strictly increasing CDF, then

$$
X=F^{-1}(U)
$$

has CDF $F$. This is the inverse-transform principle introduced in M04 and now justified as a distributional transformation.
$m06_L31_simulation$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'computation','application','Symbolic and numerical verification',
$m06_L31_computation$
### R
```r
set.seed(31)
x <- runif(200000, -1, 1)
y <- x^2
mean(y <= 0.25)   # should be about 0.5
```

### Python
```python
import numpy as np
rng = np.random.default_rng(31)
x = rng.uniform(-1, 1, 200_000)
y = x**2
(y <= .25).mean()
```

Simulation checks the transformed CDF but does not replace an analytic derivation.
$m06_L31_computation$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'misconception','misconception','Common continuous-transformation errors',
$m06_L31_misconception$
Common errors include forgetting transformed support, using $|g'(x)|$ instead of $|dx/dy|$ without inversion, dropping the absolute value, applying a one-to-one formula to a many-to-one map, and keeping only one inverse branch.

When uncertain, return to the CDF method.
$m06_L31_misconception$,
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
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'mastery','mastery_check','Mastery synthesis',
$m06_L31_mastery$
A learner has mastered one-dimensional continuous transformations when they can derive distributions by the CDF method, recover the inverse-derivative formula, transform support, handle decreasing maps and multiple roots, and verify a result by normalisation or simulation.
$m06_L31_mastery$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'orientation','orientation','Area distortion in two dimensions',
$m06_L32_orientation$
For a multivariate transformation, probability is conserved while small areas change size. The Jacobian determinant measures that local area scaling.

$$
f_{U,V}(u,v)=f_{X,Y}(x(u,v),y(u,v))
\left|\frac{\partial(x,y)}{\partial(u,v)}\right|.
$$

![Jacobian as local area scaling](/academic/stat-ug-101/m06/jacobian-area.svg)
$m06_L32_orientation$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_L32_prerequisite$
The learner should know joint PDFs, support geometry, partial derivatives, determinants and inverse mappings.

Diagnostic: for $U=X+Y$ and $V=X-Y$, solve for $X,Y$ in terms of $U,V$ before computing any determinant.
$m06_L32_prerequisite$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'mapping','theory','Vector transformations and invertibility',
$m06_L32_mapping$
Write the transformation as

$$
T:(x,y)\mapsto(u,v)=(g_1(x,y),g_2(x,y)).
$$

A direct Jacobian formula requires an inverse map on the region being used. If the transformation is globally many-to-one, partition the original support into one-to-one pieces and sum contributions.
$m06_L32_mapping$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'jacobian','theory','The Jacobian determinant',
$m06_L32_jacobian$
For the inverse map $(u,v)\mapsto(x(u,v),y(u,v))$,

$$
J=\frac{\partial(x,y)}{\partial(u,v)}
=
\begin{vmatrix}
\partial x/\partial u & \partial x/\partial v\\
\partial y/\partial u & \partial y/\partial v
\end{vmatrix}.
$$

The density uses $|J|$.
$m06_L32_jacobian$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'geometry','proof','Geometric meaning of the determinant',
$m06_L32_geometry$
A tiny rectangle of area $du\,dv$ in transformed coordinates maps approximately to a parallelogram of area

$$
|J(u,v)|\,du\,dv
$$

in the original coordinates. Probability conservation therefore forces the density multiplier $|J|$.
$m06_L32_geometry$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'direct-inverse','derivation','Direct and inverse Jacobians',
$m06_L32_direct_inverse$
If both Jacobians are nonsingular,

$$
\frac{\partial(x,y)}{\partial(u,v)}
=\left(\frac{\partial(u,v)}{\partial(x,y)}\right)^{-1}
$$

at the matrix level, so determinants satisfy

$$
\left|\det\frac{\partial(x,y)}{\partial(u,v)}\right|
=\frac1{\left|\det\frac{\partial(u,v)}{\partial(x,y)}\right|}.
$$

Use whichever direction is algebraically simpler, but do not confuse the two.
$m06_L32_direct_inverse$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'workflow','application','A six-step Jacobian workflow',
$m06_L32_workflow$
A reliable workflow is:

1. define $(u,v)$;
2. solve the inverse $(x(u,v),y(u,v))$;
3. compute the inverse Jacobian determinant;
4. transform the support;
5. substitute into $f_{X,Y}$ and multiply by $|J|$;
6. verify normalisation and any claimed independence.

Support transformation is often the hardest step.
$m06_L32_workflow$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'linear','worked_example','Linear transformation: sum and difference',
$m06_L32_linear$
Let

$$
U=X+Y,\qquad V=X-Y.
$$

Then

$$
X=\frac{U+V}{2},\qquad Y=\frac{U-V}{2},
$$

and

$$
\left|\frac{\partial(x,y)}{\partial(u,v)}\right|=\frac12.
$$

Thus the transformed joint density is the original density evaluated at these inverse expressions, multiplied by $1/2$ on the transformed support.
$m06_L32_linear$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'support-linear','application','Transforming support under a linear map',
$m06_L32_support_linear$
If $(X,Y)$ lies on a rectangle, the $(U,V)$ support under a non-axis-aligned linear transformation is typically a parallelogram or diamond.

Writing the density formula without this transformed region is incomplete. The support carries dependence information that algebra alone can hide.
$m06_L32_support_linear$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'polar','derivation','Polar coordinates as a Jacobian transformation',
$m06_L32_polar$
For

$$
X=R\cos\Theta,\qquad Y=R\sin\Theta,
$$

the inverse-coordinate Jacobian is

$$
\left|\frac{\partial(x,y)}{\partial(r,\theta)}\right|=r.
$$

Hence

$$
f_{R,\Theta}(r,\theta)
=f_{X,Y}(r\cos\theta,r\sin\theta)r.
$$

The factor $r$ is geometric area expansion, not an arbitrary correction.
$m06_L32_polar$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'normal-polar','worked_example','Worked example: radius from two standard normals',
$m06_L32_normal_polar$
If $X,Y$ are independent $N(0,1)$, then

$$
f_{X,Y}(x,y)=\frac1{2\pi}e^{-(x^2+y^2)/2}.
$$

Using polar coordinates,

$$
f_{R,\Theta}(r,\theta)=\frac1{2\pi}e^{-r^2/2}r,
\qquad r>0,\ 0<\theta<2\pi.
$$

This factorises, so $R$ and $\Theta$ are independent; $\Theta$ is uniform and $R$ has Rayleigh density $re^{-r^2/2}$.
$m06_L32_normal_polar$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'sum-proportion','derivation','Sum and proportion transformation',
$m06_L32_sum_proportion$
For positive $X,Y$, define

$$
U=X+Y,\qquad V=\frac{X}{X+Y}.
$$

Then

$$
X=UV,\qquad Y=U(1-V),
$$

with support $u>0$, $0<v<1$, and

$$
\left|\frac{\partial(x,y)}{\partial(u,v)}\right|=u.
$$

This transformation separates total magnitude from composition.
$m06_L32_sum_proportion$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'gamma-beta','worked_example','Gamma–Beta independence from a Jacobian',
$m06_L32_gamma_beta$
Suppose independent

$$
X\sim\operatorname{Gamma}(\alpha,\lambda),\qquad
Y\sim\operatorname{Gamma}(\beta,\lambda).
$$

For $U=X+Y$ and $V=X/(X+Y)$, substitution with Jacobian $u$ yields a density that factorises into

$$
U\sim\operatorname{Gamma}(\alpha+\beta,\lambda)
$$

and

$$
V\sim\operatorname{Beta}(\alpha,\beta).
$$

The factorisation also proves $U\perp V$.
$m06_L32_gamma_beta$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'orientation-sign','theory','Orientation versus density scaling',
$m06_L32_orientation_sign$
A determinant can be negative because the transformation reverses orientation. Density cannot be negative, so the change-of-variables formula uses

$$
|\det J|.
$$

The sign encodes orientation; the magnitude encodes local area scaling.
$m06_L32_orientation_sign$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'non-one-one','theory','Many-to-one multivariate maps',
$m06_L32_non_one_one$
If a transformed point has several inverse preimages, the transformed density is the **sum of the contribution from each valid inverse branch**.

This is the multivariate analogue of the multiple-root rule from Lesson 31. A Jacobian determinant alone does not resolve multiplicity.
$m06_L32_non_one_one$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'computation','application','Symbolic Jacobians and numerical checks',
$m06_L32_computation$
### Python / SymPy
```python
import sympy as sp
u,v = sp.symbols('u v', positive=True)
x, y = u*v, u*(1-v)
J = sp.Matrix([[sp.diff(x,u), sp.diff(x,v)],
               [sp.diff(y,u), sp.diff(y,v)]]).det()
sp.simplify(J)   # -u
```

The density uses $|J|=u$. Numerical integration over transformed support can then verify total probability one.
$m06_L32_computation$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'diagnostic','application','Jacobian sanity checks',
$m06_L32_diagnostic$
After deriving a transformed density, check:

- support has the correct dimension and bounds;
- $|J|$ has plausible units;
- the density is nonnegative;
- total probability integrates to one;
- symmetry or independence claims follow from the final expression rather than intuition alone.
$m06_L32_diagnostic$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'misconception','misconception','Common Jacobian errors',
$m06_L32_misconception$
Frequent errors include differentiating in the wrong direction, omitting the absolute value, failing to invert the map, using the original support after transformation, assuming global one-to-one behaviour, and treating a factorised formula as independence without also checking factorised support.
$m06_L32_misconception$,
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
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'mastery','mastery_check','Mastery synthesis',
$m06_L32_mastery$
A learner has mastered multivariate transformations when they can invert a map, compute and interpret a Jacobian, transform support, handle polar and linear coordinates, recognise multiplicity, and use factorisation of both density and support to establish independence.
$m06_L32_mastery$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'orientation','orientation','Convolution as overlap of shifted densities',
$m06_L33_orientation$
If $S=X+Y$, then every decomposition $s=x+y$ can contribute probability. Convolution accumulates those compatible contributions.

For independent continuous variables,

$$
f_S(s)=\int_{-\infty}^{\infty}f_X(x)f_Y(s-x)\,dx.
$$

![Convolution as sliding overlap](/academic/stat-ug-101/m06/convolution-sliding.svg)
$m06_L33_orientation$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_L33_prerequisite$
The learner should know joint distributions, independence, support geometry and the M05 introduction to sums.

Diagnostic: if $X,Y\in(0,1)$, ask for the possible range of $S=X+Y$ before any convolution integral is written.
$m06_L33_prerequisite$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'discrete','theory','Discrete convolution',
$m06_L33_discrete$
For independent discrete $X,Y$,

$$
p_{X+Y}(s)=\sum_x p_X(x)p_Y(s-x),
$$

where the sum runs over values for which both PMFs are nonzero.

This is a coefficient-matching operation on the supports.
$m06_L33_discrete$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'continuous','theory','Continuous convolution',
$m06_L33_continuous$
For independent continuous $X,Y$,

$$
f_{X+Y}(s)=\int f_X(x)f_Y(s-x)\,dx.
$$

The integrand corresponds to the line $x+y=s$ through the joint support. The integration limits depend on where that line intersects the support.
$m06_L33_continuous$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'support','application','Support before integrand',
$m06_L33_support$
If $S_X=(a,b)$ and $S_Y=(c,d)$, then

$$
S_{X+Y}=(a+c,b+d)
$$

for interval supports. But the convolution limits may change within that interval.

The correct sequence is: derive support, sketch overlap, then write limits.
$m06_L33_support$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'limits','derivation','Deriving convolution limits by inequalities',
$m06_L33_limits$
The requirements

$$
x\in S_X,\qquad s-x\in S_Y
$$

must hold simultaneously. For $X,Y\sim U(0,1)$,

$$
0<x<1,\qquad 0<s-x<1,
$$

so

$$
\max(0,s-1)<x<\min(1,s).
$$

The max/min form explains the piecewise density automatically.
$m06_L33_limits$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'cdf-route','theory','CDF route to a sum',
$m06_L33_cdf_route$
Another route is

$$
F_S(s)=P(X+Y\le s)
=\iint_{x+y\le s}f_{X,Y}(x,y)\,dx\,dy,
$$

followed by differentiation. This can be easier when the region $x+y\le s$ has simple geometry.
$m06_L33_cdf_route$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'difference','derivation','Distribution of a difference',
$m06_L33_difference$
For $D=X-Y=X+(-Y)$, independence gives

$$
f_D(d)=\int f_X(x)f_Y(x-d)\,dx.
$$

Equivalently, first transform $Y$ to $-Y$ and convolve. Sign mistakes are best prevented by deriving the event rather than memorising a shifted formula.
$m06_L33_difference$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'bernoulli','worked_example','Bernoulli convolution produces Binomial counts',
$m06_L33_bernoulli$
If $X_1,X_2$ are independent Bernoulli$(p)$, then $S=X_1+X_2$ has

$$
P(S=0)=(1-p)^2,
$$

$$
P(S=1)=2p(1-p),
$$

$$
P(S=2)=p^2.
$$

Repeated convolution of $n$ Bernoulli PMFs produces the Binomial$(n,p)$ distribution.
$m06_L33_bernoulli$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'uniform','worked_example','Uniform plus Uniform gives a triangular density',
$m06_L33_uniform$
If $X,Y\stackrel{ind}{\sim}U(0,1)$, then

$$
f_S(s)=
\begin{cases}
s, & 0<s<1,\\
2-s, & 1\le s<2,\\
0, & \text{otherwise}.
\end{cases}
$$

The piecewise form comes from the changing length of overlap between the line $x+y=s$ and the unit square.
$m06_L33_uniform$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'exponential','worked_example','Two exponentials produce an Erlang density',
$m06_L33_exponential$
If $X,Y\stackrel{ind}{\sim}\operatorname{Exp}(\lambda)$, then for $s>0$,

$$
f_S(s)=\int_0^s \lambda e^{-\lambda x}\lambda e^{-\lambda(s-x)}dx
=\lambda^2 s e^{-\lambda s}.
$$

Thus $S\sim\operatorname{Gamma}(2,\lambda)$ in shape-rate form.
$m06_L33_exponential$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'gamma','theory','Gamma closure at a common rate',
$m06_L33_gamma$
If independent

$$
X\sim\operatorname{Gamma}(\alpha,\lambda),\qquad
Y\sim\operatorname{Gamma}(\beta,\lambda),
$$

then

$$
X+Y\sim\operatorname{Gamma}(\alpha+\beta,\lambda).
$$

Lesson 32 derived this through a Jacobian; convolution provides a second route. Lesson 34 will provide a generating-function route.
$m06_L33_gamma$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'normal','theory','Normal closure under independent sums',
$m06_L33_normal$
If independent

$$
X\sim N(\mu_X,\sigma_X^2),\qquad
Y\sim N(\mu_Y,\sigma_Y^2),
$$

then

$$
X+Y\sim N(\mu_X+\mu_Y,\sigma_X^2+\sigma_Y^2).
$$

Direct convolution is possible but algebraically expensive; MGFs make this closure almost immediate.
$m06_L33_normal$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'moments','derivation','Moments of sums do not require convolution',
$m06_L33_moments$
Even when the full distribution is hard to derive,

$$
E[X+Y]=E[X]+E[Y]
$$

without independence, while

$$
\operatorname{Var}(X+Y)=\operatorname{Var}(X)+\operatorname{Var}(Y)+2\operatorname{Cov}(X,Y).
$$

Convolution is a distributional tool, not a prerequisite for moment calculation.
$m06_L33_moments$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'numerical','application','Numerical convolution and FFT intuition',
$m06_L33_numerical$
On a fine grid, discrete convolution can approximate continuous convolution. Fast Fourier Transform methods accelerate large convolutions because convolution in the original domain corresponds to multiplication in the frequency domain.

This computational connection is valuable, but grid spacing and truncation affect numerical accuracy.
$m06_L33_numerical$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'simulation','application','Simulation verification',
$m06_L33_simulation$
### Python
```python
import numpy as np
rng = np.random.default_rng(33)
x = rng.uniform(size=300_000)
y = rng.uniform(size=300_000)
s = x + y
print(s.mean(), s.var())  # about 1 and 1/6
```

Simulation checks moments and shape. It should agree with, not replace, the analytic convolution.
$m06_L33_simulation$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'misconception','misconception','Common convolution errors',
$m06_L33_misconception$
Frequent errors include convolving dependent variables as if independent, using fixed limits when overlap changes with $s$, forgetting the support of the sum, writing $f_Y(x-s)$ instead of deriving the needed argument, and using convolution merely to obtain mean or variance.
$m06_L33_misconception$,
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
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'mastery','mastery_check','Mastery synthesis',
$m06_L33_mastery$
A learner has mastered convolution when they can derive discrete and continuous formulas, obtain limits from support geometry, use CDF and difference routes, recognise closure families, and choose between convolution, transformations, moments and later generating functions based on the goal.
$m06_L33_mastery$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'orientation','orientation','A distribution encoded as a function',
$m06_L34_orientation$
Generating functions convert probability calculations into algebra. For non-negative integer-valued $X$, the PGF is

$$
G_X(s)=E[s^X],
$$

while the MGF, when finite near zero, is

$$
M_X(t)=E[e^{tX}].
$$

![Generating functions encode distributions and sums](/academic/stat-ug-101/m06/generating-functions.svg)
$m06_L34_orientation$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_L34_prerequisite$
The learner should know series, derivatives, expectation, independence and common discrete/continuous families.

Diagnostic: explain why $G_X(s)$ is naturally suited to non-negative integer support and why $M_X(t)$ can be used for either discrete or continuous $X$ when the expectation exists.
$m06_L34_prerequisite$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'pgf','theory','Probability generating function',
$m06_L34_pgf$
For $X\in\{0,1,2,\ldots\}$,

$$
G_X(s)=E[s^X]=\sum_{k=0}^{\infty}P(X=k)s^k.
$$

Thus the PMF appears directly as the coefficients of the power series.
$m06_L34_pgf$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'pgf-coeff','derivation','Recovering probabilities from a PGF',
$m06_L34_pgf_coeff$
If

$$
G_X(s)=\sum_{k\ge0}p_k s^k,
$$

then

$$
p_k=\frac{G_X^{(k)}(0)}{k!}.
$$

The PGF therefore uniquely identifies the distribution of a non-negative integer-valued random variable.
$m06_L34_pgf_coeff$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'pgf-moments','derivation','Factorial moments from derivatives',
$m06_L34_pgf_moments$
Differentiating,

$$
G'_X(1)=E[X],
$$

and

$$
G''_X(1)=E[X(X-1)].
$$

Hence

$$
\operatorname{Var}(X)=G''_X(1)+G'_X(1)-[G'_X(1)]^2.
$$
$m06_L34_pgf_moments$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'pgf-examples','worked_example','PGFs of Bernoulli and Binomial variables',
$m06_L34_pgf_examples$
For $X\sim\operatorname{Bernoulli}(p)$,

$$
G_X(s)=1-p+ps.
$$

For $Y\sim\operatorname{Bin}(n,p)$,

$$
G_Y(s)=(1-p+ps)^n.
$$

The Binomial PGF already hints that a sum of independent Bernoulli variables multiplies their PGFs.
$m06_L34_pgf_examples$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'pgf-poisson','worked_example','Poisson PGF',
$m06_L34_pgf_poisson$
If $X\sim\operatorname{Poisson}(\lambda)$,

$$
G_X(s)=\sum_{k=0}^{\infty}e^{-\lambda}\frac{\lambda^k}{k!}s^k
=e^{\lambda(s-1)}.
$$

Differentiating at $s=1$ gives $E[X]=\lambda$ and $\operatorname{Var}(X)=\lambda$.
$m06_L34_pgf_poisson$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'pgf-sums','proof','Independent sums multiply PGFs',
$m06_L34_pgf_sums$
If $X$ and $Y$ are independent non-negative integer-valued variables,

$$
G_{X+Y}(s)=E[s^{X+Y}]
=E[s^Xs^Y]
=G_X(s)G_Y(s).
$$

Multiplication of generating functions is the algebraic counterpart of discrete convolution.
$m06_L34_pgf_sums$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'mgf','theory','Moment generating function',
$m06_L34_mgf$
The moment generating function is

$$
M_X(t)=E[e^{tX}]
$$

for values of $t$ where the expectation is finite.

If $M_X(t)$ is finite on an open interval containing $0$, it can encode the distribution and generate moments.
$m06_L34_mgf$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'mgf-moments','derivation','Moments from MGF derivatives',
$m06_L34_mgf_moments$
When differentiation under expectation is justified,

$$
M_X^{(r)}(0)=E[X^r].
$$

In particular,

$$
M'_X(0)=E[X],\qquad M''_X(0)=E[X^2],
$$

so variance follows from $M''_X(0)-[M'_X(0)]^2$.
$m06_L34_mgf_moments$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'existence','theory','MGFs need not exist',
$m06_L34_existence$
Not every distribution has a finite MGF around zero. Heavy-tailed examples such as the Cauchy distribution have no MGF in the required sense.

Therefore “identify the distribution by its MGF” is valid only when the relevant MGF exists on an open neighbourhood of zero. Characteristic functions are more general, but belong to a later level of probability theory.
$m06_L34_existence$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'mgf-exponential','worked_example','Exponential and Gamma MGFs',
$m06_L34_mgf_exponential$
For $X\sim\operatorname{Exp}(\lambda)$,

$$
M_X(t)=\frac{\lambda}{\lambda-t},\qquad t<\lambda.
$$

More generally, for $X\sim\operatorname{Gamma}(\alpha,\lambda)$ in shape-rate form,

$$
M_X(t)=\left(\frac{\lambda}{\lambda-t}\right)^\alpha,
\qquad t<\lambda.
$$
$m06_L34_mgf_exponential$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'mgf-normal','worked_example','Normal MGF',
$m06_L34_mgf_normal$
If $X\sim N(\mu,\sigma^2)$, completing the square yields

$$
M_X(t)=\exp\left(\mu t+\frac12\sigma^2t^2\right).
$$

The linear term encodes the mean and the quadratic term encodes variance.
$m06_L34_mgf_normal$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'mgf-sums','proof','Independent sums multiply MGFs',
$m06_L34_mgf_sums$
For independent $X,Y$,

$$
M_{X+Y}(t)=E[e^{t(X+Y)}]
=M_X(t)M_Y(t).
$$

This turns convolution into multiplication and often makes closure results nearly immediate.
$m06_L34_mgf_sums$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'affine','derivation','MGF under affine transformation',
$m06_L34_affine$
For $Y=aX+b$,

$$
M_Y(t)=E[e^{t(aX+b)}]
=e^{bt}M_X(at).
$$

This formula can derive location-scale effects and provides a quick consistency check for transformed families.
$m06_L34_affine$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'sum-derivations','worked_example','Using MGFs to identify sums',
$m06_L34_sum_derivations$
If independent $X_i\sim\operatorname{Gamma}(\alpha_i,\lambda)$ share rate $\lambda$, then

$$
M_{\sum X_i}(t)
=\prod_i\left(\frac{\lambda}{\lambda-t}\right)^{\alpha_i}
=\left(\frac{\lambda}{\lambda-t}\right)^{\sum_i\alpha_i}.
$$

Hence

$$
\sum_iX_i\sim\operatorname{Gamma}\left(\sum_i\alpha_i,\lambda\right).
$$

The same logic proves closure of independent normal sums.
$m06_L34_sum_derivations$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'pgf-mgf-link','theory','Relationship between PGFs and MGFs',
$m06_L34_pgf_mgf_link$
For a non-negative integer-valued variable,

$$
M_X(t)=G_X(e^t)
$$

whenever the expressions are finite. Equivalently,

$$
G_X(s)=M_X(\log s)
$$

for $s>0$ in the common domain.

The two transforms encode the same distribution in different coordinates.
$m06_L34_pgf_mgf_link$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'computation','application','Symbolic generating-function checks',
$m06_L34_computation$
### Python / SymPy
```python
import sympy as sp
s, p = sp.symbols('s p')
G = (1-p+p*s)**5
mean = sp.diff(G, s).subs(s, 1)
fact2 = sp.diff(G, s, 2).subs(s, 1)
var = sp.simplify(fact2 + mean - mean**2)
```

Symbolic software is useful for derivatives and coefficient extraction, but domain/existence arguments remain mathematical responsibilities.
$m06_L34_computation$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'misconception','misconception','Common generating-function errors',
$m06_L34_misconception$
Frequent errors include using a PGF for arbitrary real-valued variables, differentiating at the wrong point, confusing raw and factorial moments, multiplying transforms without independence, ignoring the MGF domain, and identifying distributions from expressions that are not finite near zero.
$m06_L34_misconception$,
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
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'mastery','mastery_check','M06 synthesis',
$m06_L34_mastery$
A learner has mastered M06 when they can derive distributions by discrete preimages, continuous CDF/inverse methods, multivariate Jacobians and convolution, then use PGFs/MGFs to encode moments and independent sums.

The module-level choice is strategic: **preimages for discrete maps, CDF/inverse derivatives for one-dimensional continuous maps, Jacobians for multivariate maps, convolution for sums, and generating functions when algebra is simpler than integration.**
$m06_L34_mastery$,
200,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

delete from public.academic_teaching_intelligence
where lesson_id in (
      'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,
      '09776524-14f3-469d-9442-d21020a7da5b'::uuid,
      '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,
      '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,
      'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid
)
and title like 'M06 ·%';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'teaching_strategy','M06 · L30 · Teaching progression',
$m06_L30_ti_1$
Begin with support mapping and preimages, then distinguish one-to-one relabelling from many-to-one aggregation.
$m06_L30_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'explanation_variant','M06 · L30 · Explanation variants',
$m06_L30_ti_2$
Use mapping diagrams, PMF tables, indicator events, modulo classes and LOTUS as complementary views.
$m06_L30_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'misconception','M06 · L30 · Misconception diagnostic',
$m06_L30_ti_3$
Diagnose the belief that transformed probabilities are obtained by applying g to probability values.
$m06_L30_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'diagnostic_question','M06 · L30 · Mathematical diagnostic',
$m06_L30_ti_4$
Given a many-to-one map, require the learner to list every preimage before calculating a PMF.
$m06_L30_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'intervention_strategy','M06 · L30 · Intervention strategy',
$m06_L30_ti_5$
If mass is lost, make the learner build a two-column input→output table and regroup probabilities explicitly.
$m06_L30_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'socratic_sequence','M06 · L30 · Socratic sequence',
$m06_L30_ti_6$
Ask: what values of X can create this y, and have we included all of them?
$m06_L30_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'diagnostic_question','M06 · L30 · Computation diagnostic',
$m06_L30_ti_7$
Implement a push-forward dictionary/table and compare its probabilities with the analytic PMF.
$m06_L30_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'explanation_variant','M06 · L30 · Visual teaching protocol',
$m06_L30_ti_8$
Use the discrete mapping visual to show arrows merging into shared output atoms.
$m06_L30_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'teaching_strategy','M06 · L30 · Workshop protocol',
$m06_L30_ti_9$
Workshop: support → mapping → preimages → PMF aggregation → LOTUS → computational check.
$m06_L30_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,'mastery_criterion','M06 · L30 · Mastery criterion',
$m06_L30_ti_10$
Mastery: learner derives discrete transformed PMFs without inverse-function assumptions or missing mass.
$m06_L30_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'teaching_strategy','M06 · L31 · Teaching progression',
$m06_L31_ti_1$
Start from the CDF method as the universal argument, then derive the inverse-derivative shortcut.
$m06_L31_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'explanation_variant','M06 · L31 · Explanation variants',
$m06_L31_ti_2$
Use event, inverse-map, local stretching, support and simulation views of the same transformation.
$m06_L31_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'misconception','M06 · L31 · Misconception diagnostic',
$m06_L31_ti_3$
Diagnose missing inverse branches and confusion between |g prime| and |d inverse/dy|.
$m06_L31_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'diagnostic_question','M06 · L31 · Mathematical diagnostic',
$m06_L31_ti_4$
Require one monotone and one non-monotone derivation including support and normalisation.
$m06_L31_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'intervention_strategy','M06 · L31 · Intervention strategy',
$m06_L31_ti_5$
When formulas become unreliable, return to F_Y(y)=P(g(X)≤y) and solve the event carefully.
$m06_L31_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'socratic_sequence','M06 · L31 · Socratic sequence',
$m06_L31_ti_6$
Ask how the event g(X)≤y changes as y moves and whether the map reverses inequalities.
$m06_L31_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'diagnostic_question','M06 · L31 · Computation diagnostic',
$m06_L31_ti_7$
Simulate a transformed variable and compare empirical CDF values with the derived CDF.
$m06_L31_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'explanation_variant','M06 · L31 · Visual teaching protocol',
$m06_L31_ti_8$
Use the CDF workflow and stretching visuals to separate event transformation from density scaling.
$m06_L31_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'teaching_strategy','M06 · L31 · Workshop protocol',
$m06_L31_ti_9$
Workshop: transformed support → CDF event → inverse branches → derivative factor → normalisation.
$m06_L31_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'09776524-14f3-469d-9442-d21020a7da5b'::uuid,'mastery_criterion','M06 · L31 · Mastery criterion',
$m06_L31_ti_10$
Mastery: learner chooses CDF or change-of-variable methods appropriately and handles multiple roots.
$m06_L31_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'teaching_strategy','M06 · L32 · Teaching progression',
$m06_L32_ti_1$
Build Jacobians from local area geometry before introducing determinant manipulation.
$m06_L32_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'explanation_variant','M06 · L32 · Explanation variants',
$m06_L32_ti_2$
Use inverse maps, determinant scaling, transformed support, polar coordinates and factorisation views.
$m06_L32_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'misconception','M06 · L32 · Misconception diagnostic',
$m06_L32_ti_3$
Diagnose wrong-direction Jacobians, omitted support and unjustified one-to-one assumptions.
$m06_L32_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'diagnostic_question','M06 · L32 · Mathematical diagnostic',
$m06_L32_ti_4$
Require inversion, determinant, support transformation and final density for a two-dimensional map.
$m06_L32_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'intervention_strategy','M06 · L32 · Intervention strategy',
$m06_L32_ti_5$
If a learner stalls, separate the task into algebraic inversion and geometric support transformation.
$m06_L32_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'socratic_sequence','M06 · L32 · Socratic sequence',
$m06_L32_ti_6$
Ask which small area element is being stretched and which determinant corresponds to that direction.
$m06_L32_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'diagnostic_question','M06 · L32 · Computation diagnostic',
$m06_L32_ti_7$
Use symbolic differentiation to verify a Jacobian, then numerically integrate the density to one.
$m06_L32_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'explanation_variant','M06 · L32 · Visual teaching protocol',
$m06_L32_ti_8$
Use the Jacobian visual to make determinant magnitude a geometric scale factor rather than a memorised correction.
$m06_L32_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'teaching_strategy','M06 · L32 · Workshop protocol',
$m06_L32_ti_9$
Workshop: define map → invert → Jacobian → transform support → substitute → normalise/factorise.
$m06_L32_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,'mastery_criterion','M06 · L32 · Mastery criterion',
$m06_L32_ti_10$
Mastery: learner executes multivariate change of variables and explains every factor geometrically.
$m06_L32_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'teaching_strategy','M06 · L33 · Teaching progression',
$m06_L33_ti_1$
Teach convolution as support-line overlap, then derive formulas and piecewise limits from geometry.
$m06_L33_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'explanation_variant','M06 · L33 · Explanation variants',
$m06_L33_ti_2$
Use discrete coefficient matching, continuous sliding overlap, CDF regions and closure-family views.
$m06_L33_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'misconception','M06 · L33 · Misconception diagnostic',
$m06_L33_ti_3$
Diagnose fixed-limit integrals and convolution applied without an independence assumption.
$m06_L33_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'diagnostic_question','M06 · L33 · Mathematical diagnostic',
$m06_L33_ti_4$
Require the learner to derive support and limits for Uniform+Uniform before integrating.
$m06_L33_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'intervention_strategy','M06 · L33 · Intervention strategy',
$m06_L33_ti_5$
If limits are wrong, write x∈S_X and s−x∈S_Y as simultaneous inequalities and intersect them.
$m06_L33_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'socratic_sequence','M06 · L33 · Socratic sequence',
$m06_L33_ti_6$
Ask where the line x+y=s enters and leaves the joint support as s changes.
$m06_L33_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'diagnostic_question','M06 · L33 · Computation diagnostic',
$m06_L33_ti_7$
Numerically convolve or simulate a sum and compare with the analytic density and moments.
$m06_L33_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'explanation_variant','M06 · L33 · Visual teaching protocol',
$m06_L33_ti_8$
Use the sliding-overlap visual to explain why bounded convolutions are often piecewise.
$m06_L33_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'teaching_strategy','M06 · L33 · Workshop protocol',
$m06_L33_ti_9$
Workshop: support → overlap inequalities → convolution/CDF route → closure recognition → verification.
$m06_L33_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,'mastery_criterion','M06 · L33 · Mastery criterion',
$m06_L33_ti_10$
Mastery: learner derives and interprets sums without treating convolution as a formula with fixed limits.
$m06_L33_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'teaching_strategy','M06 · L34 · Teaching progression',
$m06_L34_ti_1$
Introduce generating functions as encodings, then connect derivatives, coefficients and independent sums.
$m06_L34_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'explanation_variant','M06 · L34 · Explanation variants',
$m06_L34_ti_2$
Use power-series coefficients, derivative moments, transform multiplication and family-identification views.
$m06_L34_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'misconception','M06 · L34 · Misconception diagnostic',
$m06_L34_ti_3$
Diagnose factorial-versus-raw moment confusion and silent assumptions that every MGF exists.
$m06_L34_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'diagnostic_question','M06 · L34 · Mathematical diagnostic',
$m06_L34_ti_4$
Require coefficient extraction from a PGF and a sum-identification proof using MGFs.
$m06_L34_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'intervention_strategy','M06 · L34 · Intervention strategy',
$m06_L34_ti_5$
When transform algebra seems magical, expand the expectation definition and reconstruct the product step from independence.
$m06_L34_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'socratic_sequence','M06 · L34 · Socratic sequence',
$m06_L34_ti_6$
Ask what information is stored in coefficients, what is stored in derivatives, and where independence enters.
$m06_L34_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'diagnostic_question','M06 · L34 · Computation diagnostic',
$m06_L34_ti_7$
Use symbolic software for derivatives/coefficients and verify the recovered mean and variance numerically.
$m06_L34_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'explanation_variant','M06 · L34 · Visual teaching protocol',
$m06_L34_ti_8$
Use the generating-functions visual to link distribution → transform → algebra → recovered probability/moments.
$m06_L34_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'teaching_strategy','M06 · L34 · Workshop protocol',
$m06_L34_ti_9$
Workshop: define transform → domain → coefficients/derivatives → products for sums → identify family → verify.
$m06_L34_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,'mastery_criterion','M06 · L34 · Mastery criterion',
$m06_L34_ti_10$
Mastery: learner selects PGF or MGF appropriately, states existence conditions and proves sum results cleanly.
$m06_L34_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

do $verify$
declare
  v_lessons integer; v_sections integer; v_ti integer;
  v_min_ti integer; v_max_ti integer;
  v_bad_sections integer; v_bad_ti integer; v_delivery integer;
  v_bad_section_counts integer;
begin
  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101' and m.module_key='M06' and l.lesson_number between 30 and 34;
  if v_lessons <> 5 then raise exception 'M06 expected 5 lessons, found %.',v_lessons; end if;

  select count(*) into v_sections
  from public.academic_lesson_sections
  where lesson_id in ('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid, '09776524-14f3-469d-9442-d21020a7da5b'::uuid, '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid, '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid, 'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid);
  if v_sections <> 91 then raise exception 'M06 expected 91 sections, found %.',v_sections; end if;

  with expected_counts(lesson_id,n) as (values ('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid,16), ('09776524-14f3-469d-9442-d21020a7da5b'::uuid,18), ('12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid,19), ('7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid,18), ('f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid,20)),
  actual_counts as (
    select lesson_id,count(*)::integer n
    from public.academic_lesson_sections
    where lesson_id in ('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid, '09776524-14f3-469d-9442-d21020a7da5b'::uuid, '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid, '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid, 'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid)
    group by lesson_id
  )
  select count(*) into v_bad_section_counts
  from expected_counts e
  left join actual_counts a on a.lesson_id=e.lesson_id
  where coalesce(a.n,-1)<>e.n;
  if v_bad_section_counts <> 0 then raise exception 'M06 per-lesson section-count verification failed for % lesson(s).',v_bad_section_counts; end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in ('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid, '09776524-14f3-469d-9442-d21020a7da5b'::uuid, '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid, '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid, 'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid) and title like 'M06 ·%';
  if v_ti <> 50 then raise exception 'M06 expected 50 TI records, found %.',v_ti; end if;

  select min(n),max(n) into v_min_ti,v_max_ti from(
    select lesson_id,count(*) n from public.academic_teaching_intelligence
    where lesson_id in ('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid, '09776524-14f3-469d-9442-d21020a7da5b'::uuid, '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid, '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid, 'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid) and title like 'M06 ·%' group by lesson_id
  )x;
  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'M06 expected 10 TI items per lesson, found range %–%.',v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections from public.academic_lesson_sections
  where lesson_id in ('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid, '09776524-14f3-469d-9442-d21020a7da5b'::uuid, '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid, '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid, 'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid) and lifecycle_status<>'draft';
  select count(*) into v_bad_ti from public.academic_teaching_intelligence
  where lesson_id in ('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid, '09776524-14f3-469d-9442-d21020a7da5b'::uuid, '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid, '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid, 'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid) and title like 'M06 ·%' and lifecycle_status<>'draft';
  select count(*) into v_delivery from public.academic_delivery_bindings
  where lesson_id in ('fb71b671-b5f5-4b91-a1de-f4d098d264e9'::uuid, '09776524-14f3-469d-9442-d21020a7da5b'::uuid, '12f60ff7-3d7f-46c9-9062-2030df5dfb92'::uuid, '7b61c39e-0527-47cd-9eaf-3f314901b006'::uuid, 'f2fb2d1b-982b-4563-a129-710fe3744d33'::uuid) and enabled=true;

  if v_bad_sections<>0 or v_bad_ti<>0 then raise exception 'M06 contains non-draft authored records.'; end if;
  if v_delivery<>0 then raise exception 'M06 delivery is unexpectedly enabled.'; end if;
end;
$verify$;

commit;
