-- MAT STAT-UG-101 M04 · Continuous Random Variables
-- 92 scholarly sections · 60 teaching-intelligence records · 6 visuals
begin;

do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101'
    and m.module_key='M04'
    and l.id in (
      '8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid
    );
  if v_count <> 6 then
    raise exception 'M04 identity gate failed: expected 6 exact lesson IDs, found %.',v_count;
  end if;
end;
$identity$;

with lesson_updates(id,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
('8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,145,4,'Build density and cumulative probability from calculus with strong PDF/CDF separation.','Move fluently among support, PDF, CDF, interval probability and quantiles.'),
('16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,150,5,'Develop continuous expectation through integration, LOTUS, symmetry, tail integrals and numerical quadrature.','Calculate and interpret continuous moments and verify them analytically and numerically.'),
('d16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,155,5,'Contrast bounded uniform uncertainty with exponential waiting-time, survival and constant hazard.','Derive and apply uniform/exponential models and translate rate, scale, survival and quantiles.'),
('d464d861-0fab-4beb-8363-2a01a1578667'::uuid,160,5,'Connect Gamma-function analysis to waiting-time structure, Erlang sums and parameter conventions.','Derive and interpret Gamma/Erlang models and use rate/scale conventions correctly.'),
('2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,165,5,'Develop normal geometry, standardisation, symmetry, quantiles and affine transformations.','Use z-scores, normal probabilities and quantiles correctly and computationally.'),
('01ced3e6-a98e-4751-95dc-baf043528127'::uuid,170,5,'Develop Beta shape mathematics and compare continuous families using support and mechanism.','Interpret Beta parameters and select plausible continuous families from scientific structure.')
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'orientation','orientation','From probability mass to probability density',
$m04_L18_orientation$
M03 placed probability mass on individual values. Continuous variables require a different representation: individual points carry probability zero while intervals carry probability through area.

$$
P(a<X<b)=\int_a^b f_X(x)\,dx.
$$

This lesson develops support, PDFs, CDFs, quantiles, numerical integration and the calculus linking density to cumulative probability.

![Continuous density and cumulative probability](/academic/stat-ug-101/m04/pdf-cdf-area.svg)
$m04_L18_orientation$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m04_L18_prerequisite$
The learner should distinguish support, PMF, CDF, point probability and interval probability.

For a discrete variable, $P(X=x)$ may be positive. For a continuous variable, $f_X(x)$ is a density height rather than a point probability.

A useful diagnostic is to ask the learner to explain the difference between $p_X(x)$ and $f_X(x)$ without simply saying “one is discrete and one is continuous.”
$m04_L18_prerequisite$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'support','theory','Continuous support and modelling',
$m04_L18_support$
A continuous random variable is usually modelled on an interval or union of intervals. Examples include waiting time, lifetime, height, measurement error and continuously represented proportions.

Instrument rounding does not automatically make the underlying probability model discrete. The probability model describes the idealised data-generating quantity, while the recorded measurement may have finite precision.
$m04_L18_support$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'pdf','theory','Probability density functions',
$m04_L18_pdf$
A valid PDF satisfies

$$
f_X(x)\ge0
$$

for every $x$, and

$$
\int_{-\infty}^{\infty}f_X(x)\,dx=1.
$$

Interval probabilities are areas:

$$
P(a<X\le b)=\int_a^b f_X(x)\,dx.
$$
$m04_L18_pdf$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'height','theory','Why density can exceed one',
$m04_L18_height$
Density is not probability. If

$$
X\sim\operatorname{Uniform}(0,0.2),
$$

then $f_X(x)=5$ on its support. This is valid because total area is

$$
5(0.2)=1.
$$

If $X$ is measured in hours, density has units of inverse hours. Area becomes dimensionless probability after multiplying by interval width.
$m04_L18_height$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'cdf','theory','The cumulative distribution function',
$m04_L18_cdf$
For every random variable,

$$
F_X(x)=P(X\le x).
$$

For continuous $X$,

$$
F_X(x)=\int_{-\infty}^{x}f_X(t)\,dt.
$$

A CDF is non-decreasing, right-continuous, bounded between 0 and 1, and approaches 0 and 1 in the two tails.
$m04_L18_cdf$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'pdf-cdf','derivation','PDF and CDF through the Fundamental Theorem',
$m04_L18_pdf_cdf$
If

$$
F_X(x)=\int_{-\infty}^{x}f_X(t)\,dt
$$

and $f_X$ is continuous at $x$, then the Fundamental Theorem of Calculus gives

$$
F'_X(x)=f_X(x).
$$

Integration moves from PDF to CDF; differentiation moves from a smooth CDF back to the PDF.
$m04_L18_pdf_cdf$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'point-zero','proof','Why point probability is zero',
$m04_L18_point_zero$
For a continuous density,

$$
P(X=x)=\int_x^x f_X(t)\,dt=0.
$$

Hence changing finitely many interval endpoints does not change probability:

$$
P(a<X<b)=P(a\le X\le b).
$$

Probability zero does not mean logical impossibility; it means zero probability measure.
$m04_L18_point_zero$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'local','application','Local probability approximation',
$m04_L18_local$
For small $\Delta x$,

$$
P(x<X<x+\Delta x)\approx f_X(x)\Delta x.
$$

This approximation explains the operational meaning of density: near $x$, $f_X(x)$ is approximately probability per unit of the measurement scale.
$m04_L18_local$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'quantiles','theory','Quantiles and inverse-CDF reasoning',
$m04_L18_quantiles$
For a strictly increasing continuous CDF, the $p$th quantile $q_p$ satisfies

$$
F_X(q_p)=p,
$$

so

$$
q_p=F_X^{-1}(p).
$$

Quantiles reverse the usual probability question by finding a threshold from a cumulative probability.
$m04_L18_quantiles$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'worked','worked_example','Worked example: triangular density',
$m04_L18_worked$
Let

$$
f_X(x)=2x,\qquad0<x<1.
$$

Then

$$
F_X(x)=\int_0^x2t\,dt=x^2.
$$

Therefore

$$
P(0.3<X<0.8)=0.8^2-0.3^2=0.55.
$$

The 90th percentile satisfies $q^2=0.9$.
$m04_L18_worked$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'numerical','application','Numerical integration',
$m04_L18_numerical$
### R
```r
integrate(function(x) 2*x, 0.3, 0.8)
```

### Python
```python
from scipy.integrate import quad
prob, err = quad(lambda x: 2*x, 0.3, 0.8)
```

Numerical integration is valuable when closed-form antiderivatives are unavailable. Numerical error is approximation error, not statistical uncertainty.
$m04_L18_numerical$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'misconception','misconception','Common PDF/CDF errors',
$m04_L18_misconception$
Common errors include treating $f_X(x)$ as $P(X=x)$, requiring density below one, forgetting support, confusing CDF values with density values, and interpreting zero point probability as impossibility.

A robust check is to identify which expressions are dimensionless probabilities and which have density units.
$m04_L18_misconception$,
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
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'mastery','mastery_check','Mastery challenge',
$m04_L18_mastery$
The learner should validate PDFs, derive CDFs, recover densities, calculate interval probabilities, explain point probability zero and solve inverse-CDF problems.

For

$$
f_X(x)=3x^2,\qquad0<x<1,
$$

derive $F_X(x)=x^3$ and hence

$$
q_{0.9}=0.9^{1/3}.
$$
$m04_L18_mastery$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'orientation','orientation','Expectation becomes integration',
$m04_L19_orientation$
For continuous variables, probability-weighted sums become integrals.

$$
E[X]=\int_{-\infty}^{\infty}x f_X(x)\,dx.
$$

The same transition applies to transformations, moments and variance.

![Expectation as a continuous balance point](/academic/stat-ug-101/m04/continuous-expectation.svg)
$m04_L19_orientation$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m04_L19_prerequisite$
The learner should be comfortable with definite and improper integration, substitutions, integration by parts and the discrete identity

$$
E[g(X)]=\sum_xg(x)p_X(x).
$$

The continuous analogue replaces the sum with an integral.
$m04_L19_prerequisite$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'expectation','theory','Definition and existence',
$m04_L19_expectation$
For continuous $X$,

$$
E[X]=\int_{-\infty}^{\infty}x f_X(x)\,dx.
$$

A standard sufficient condition for finite expectation is

$$
\int_{-\infty}^{\infty}|x|f_X(x)\,dx<\infty.
$$

Some heavy-tailed distributions do not have finite means.
$m04_L19_expectation$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'lotus','derivation','LOTUS for continuous variables',
$m04_L19_lotus$
For a transformation $g$,

$$
E[g(X)]=\int g(x)f_X(x)\,dx
$$

under suitable integrability. This avoids deriving the full distribution of $Y=g(X)$ when only its expectation is required.
$m04_L19_lotus$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'variance','derivation','Variance and second moments',
$m04_L19_variance$
Variance remains

$$
\operatorname{Var}(X)=E[(X-\mu)^2].
$$

Expanding gives

$$
\operatorname{Var}(X)=E[X^2]-[E[X]]^2.
$$

The algebra is identical to the discrete case; integration replaces summation.
$m04_L19_variance$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'affine','proof','Affine transformation rules',
$m04_L19_affine$
For $Y=aX+b$,

$$
E[Y]=aE[X]+b,
$$

and

$$
\operatorname{Var}(Y)=a^2\operatorname{Var}(X).
$$

These are structural properties of the expectation and variance operators.
$m04_L19_affine$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'tail','proof','Tail-integral identity',
$m04_L19_tail$
For non-negative $X$,

$$
E[X]=\int_0^\infty P(X>x)\,dx.
$$

With survival $S_X(x)=1-F_X(x)$,

$$
E[X]=\int_0^\infty S_X(x)\,dx.
$$

Expected lifetime is therefore area under the survival curve.
$m04_L19_tail$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'moments','theory','Raw and central moments',
$m04_L19_moments$
The $k$th raw moment is $E[X^k]$ and the $k$th central moment is $E[(X-\mu)^k]$.

Variance is the second central moment. Higher standardised moments help describe asymmetry and tail behaviour while removing units.
$m04_L19_moments$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'symmetry','proof','Expectation under symmetry',
$m04_L19_symmetry$
If a distribution is symmetric around $c$ and has finite mean, then $E[X]=c$.

Set $Y=X-c$. Symmetry implies $Y$ and $-Y$ have the same distribution, so

$$
E[Y]=-E[Y],
$$

hence $E[Y]=0$.
$m04_L19_symmetry$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'worked','worked_example','Worked example: triangular moments',
$m04_L19_worked$
For $f_X(x)=2x$ on $(0,1)$,

$$
E[X]=2\int_0^1x^2dx=\frac23,
$$

and

$$
E[X^2]=2\int_0^1x^3dx=\frac12.
$$

Therefore

$$
\operatorname{Var}(X)=\frac1{18}.
$$
$m04_L19_worked$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'numerical','application','Numerical moment calculation',
$m04_L19_numerical$
### R
```r
EX <- integrate(function(x) x*(2*x), 0, 1)$value
EX2 <- integrate(function(x) x^2*(2*x), 0, 1)$value
EX2 - EX^2
```

### Python
```python
from scipy.integrate import quad
EX = quad(lambda x: x*(2*x), 0, 1)[0]
EX2 = quad(lambda x: x**2*(2*x), 0, 1)[0]
VX = EX2 - EX**2
```
$m04_L19_numerical$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'units','application','Units and interpretation',
$m04_L19_units$
If $T$ is measured in hours, $E[T]$ is in hours, variance is in hours squared and standard deviation is in hours.

Dimensional reasoning is a practical error check: an expected time should not emerge in squared time units.
$m04_L19_units$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'misconception','misconception','Expectation/variance misconceptions',
$m04_L19_misconception$
Common mistakes include integrating only $f_X$, forgetting the factor $x$ or $g(x)$, ignoring support, assuming every improper integral converges, confusing $E[X^2]$ with variance, and believing a location shift changes variance.
$m04_L19_misconception$,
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
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'mastery','mastery_check','Mastery challenge',
$m04_L19_mastery$
The learner should calculate continuous moments, apply LOTUS, use affine rules, exploit symmetry, apply the tail integral and verify calculations numerically.

For survival $S(x)=e^{-\lambda x}$, show

$$
E[X]=\int_0^\infty e^{-\lambda x}dx=\frac1\lambda.
$$
$m04_L19_mastery$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'orientation','orientation','Uniform versus exponential',
$m04_L20_orientation$
Uniform models bounded constant density; exponential models unbounded waiting time with constant hazard.

![Uniform and exponential density comparison](/academic/stat-ug-101/m04/uniform-exponential.svg)
$m04_L20_orientation$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'uniform','theory','Uniform density',
$m04_L20_uniform$
If $X\sim\operatorname{Uniform}(a,b)$,

$$
f_X(x)=\frac1{b-a},\qquad a<x<b.
$$

Equal-length subintervals receive equal probability.
$m04_L20_uniform$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'uniform-cdf','derivation','Uniform CDF',
$m04_L20_uniform_cdf$
For $a<x<b$,

$$
F_X(x)=\frac{x-a}{b-a}.
$$

Outside the support, the CDF is 0 to the left and 1 to the right.
$m04_L20_uniform_cdf$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'uniform-moments','proof','Uniform mean and variance',
$m04_L20_uniform_moments$
Direct integration gives

$$
E[X]=\frac{a+b}{2}
$$

and

$$
\operatorname{Var}(X)=\frac{(b-a)^2}{12}.
$$

The mean is the midpoint because the density is symmetric.
$m04_L20_uniform_moments$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'exponential','theory','Exponential distribution',
$m04_L20_exponential$
For rate $\lambda>0$,

$$
f_X(x)=\lambda e^{-\lambda x},\qquad x\ge0.
$$

Its CDF and survival are

$$
F_X(x)=1-e^{-\lambda x},\qquad S_X(x)=e^{-\lambda x}.
$$
$m04_L20_exponential$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'moments','derivation','Exponential mean and variance',
$m04_L20_moments$
Integration gives

$$
E[X]=\frac1\lambda,
$$

$$
E[X^2]=\frac2{\lambda^2},
$$

and therefore

$$
\operatorname{Var}(X)=\frac1{\lambda^2}.
$$
$m04_L20_moments$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'memoryless','proof','Continuous memorylessness',
$m04_L20_memoryless$
For $s,t\ge0$,

$$
P(X>s+t\mid X>s)=\frac{e^{-\lambda(s+t)}}{e^{-\lambda s}}=e^{-\lambda t}=P(X>t).
$$

Elapsed waiting does not change the future waiting distribution under the model.
$m04_L20_memoryless$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'hazard','derivation','Survival and hazard',
$m04_L20_hazard$
The hazard is

$$
h(t)=\frac{f(t)}{S(t)}.
$$

For exponential waiting time,

$$
h(t)=\lambda.
$$

Constant hazard is more structurally informative than merely observing a decreasing density.
$m04_L20_hazard$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'poisson','theory','Poisson-process connection',
$m04_L20_poisson$
If $N(t)$ is a Poisson process with rate $\lambda$,

$$
P(T>t)=P(N(t)=0)=e^{-\lambda t}.
$$

Therefore the waiting time to the next event is exponential.
$m04_L20_poisson$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'worked','worked_example','Worked example: arrivals',
$m04_L20_worked$
If arrivals occur at rate 3/hour and $T\sim\operatorname{Exp}(3)$,

$$
P(T>0.5)=e^{-1.5}.
$$

The expected wait is

$$
\frac13\text{ hour}=20\text{ minutes}.
$$
$m04_L20_worked$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'quantiles','derivation','Exponential quantiles',
$m04_L20_quantiles$
Solving $F(q_p)=p$ gives

$$
q_p=-\frac{\log(1-p)}{\lambda}.
$$

The median is

$$
q_{0.5}=\frac{\log2}{\lambda}.
$$
$m04_L20_quantiles$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'inverse','application','Inverse-transform simulation preview',
$m04_L20_inverse$
If $U\sim\operatorname{Uniform}(0,1)$, then

$$
X=-\frac{\log U}{\lambda}
$$

has an exponential distribution of rate $\lambda$.

This previews the inverse-CDF simulation principle.
$m04_L20_inverse$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'computation','application','R and Python',
$m04_L20_computation$
### R
```r
pexp(0.5, rate=3, lower.tail=FALSE)
x <- rexp(100000, rate=3)
mean(x)
```

### Python
```python
import numpy as np
from scipy.stats import expon
expon.sf(0.5, scale=1/3)
x = np.random.default_rng(15).exponential(1/3, 100000)
```
$m04_L20_computation$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'model-check','application','Model-selection diagnostics',
$m04_L20_model_check$
Use a uniform model when a bounded interval and constant density are scientifically defensible.

Use an exponential model when positive waiting time and constant hazard are plausible.

A decreasing histogram alone does not establish constant hazard.
$m04_L20_model_check$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'misconception','misconception','Uniform/exponential misconceptions',
$m04_L20_misconception$
Common errors include choosing uniform because “nothing is known,” confusing rate and scale, interpreting decreasing density as decreasing hazard, treating memorylessness as universally realistic, and mixing minutes with hours.
$m04_L20_misconception$,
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
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'mastery','mastery_check','Mastery comparison',
$m04_L20_mastery$
The learner should derive both CDFs, moments, exponential memorylessness, hazard, Poisson linkage, quantiles and simulation.

Uniform: bounded constant density.

Exponential: positive memoryless waiting time with constant hazard.
$m04_L20_mastery$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'orientation','orientation','Gamma as accumulated waiting time',
$m04_L21_orientation$
The Gamma family generalises exponential waiting times and introduces the Gamma function.

![Gamma density shapes](/academic/stat-ug-101/m04/gamma-shapes.svg)
$m04_L21_orientation$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'gamma-function','theory','The Gamma function',
$m04_L21_gamma_function$
For $\alpha>0$,

$$
\Gamma(\alpha)=\int_0^\infty x^{\alpha-1}e^{-x}dx.
$$

For positive integers,

$$
\Gamma(n)=(n-1)!.
$$
$m04_L21_gamma_function$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'recurrence','proof','Gamma recurrence',
$m04_L21_recurrence$
Integration by parts gives

$$
\Gamma(\alpha+1)=\alpha\Gamma(\alpha).
$$

This recurrence explains how the Gamma function extends factorial structure beyond integers.
$m04_L21_recurrence$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'rate-form','theory','Gamma shape–rate density',
$m04_L21_rate_form$
For shape $\alpha>0$ and rate $\lambda>0$,

$$
f_X(x)=\frac{\lambda^\alpha}{\Gamma(\alpha)}x^{\alpha-1}e^{-\lambda x},\qquad x>0.
$$

Mean and variance are $\alpha/\lambda$ and $\alpha/\lambda^2$.
$m04_L21_rate_form$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'scale-form','theory','Rate versus scale',
$m04_L21_scale_form$
With scale $\theta=1/\lambda$,

$$
f_X(x)=\frac{x^{\alpha-1}e^{-x/\theta}}{\Gamma(\alpha)\theta^\alpha}.
$$

Then

$$
E[X]=\alpha\theta,\qquad \operatorname{Var}(X)=\alpha\theta^2.
$$
$m04_L21_scale_form$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'normalise','proof','Normalising the density',
$m04_L21_normalise$
Using $u=\lambda x$,

$$
\int_0^\infty \frac{\lambda^\alpha}{\Gamma(\alpha)}x^{\alpha-1}e^{-\lambda x}dx
=\frac1{\Gamma(\alpha)}\int_0^\infty u^{\alpha-1}e^{-u}du=1.
$$
$m04_L21_normalise$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'mean','derivation','Deriving the Gamma mean',
$m04_L21_mean$
Using the recurrence,

$$
E[X]=\frac1\lambda\frac{\Gamma(\alpha+1)}{\Gamma(\alpha)}=\frac\alpha\lambda.
$$

A second-moment calculation yields variance $\alpha/\lambda^2$.
$m04_L21_mean$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'erlang','theory','Erlang and Poisson waiting times',
$m04_L21_erlang$
If $\alpha=k$ is a positive integer, Gamma$(k,\lambda)$ is often called Erlang.

It is the distribution of the sum of $k$ independent Exp$(\lambda)$ waiting times, equivalently the waiting time to the $k$th Poisson event.
$m04_L21_erlang$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'additivity','theory','Gamma additivity at common rate',
$m04_L21_additivity$
If independent

$$
X\sim\operatorname{Gamma}(\alpha_1,\lambda),\qquad Y\sim\operatorname{Gamma}(\alpha_2,\lambda),
$$

then

$$
X+Y\sim\operatorname{Gamma}(\alpha_1+\alpha_2,\lambda).
$$
$m04_L21_additivity$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'chi-square','theory','Chi-square connection',
$m04_L21_chi_square$
Under shape–rate convention,

$$
\chi_\nu^2\sim\operatorname{Gamma}\left(\frac\nu2,\frac12\right).
$$

Hence

$$
E[\chi_\nu^2]=\nu,\qquad \operatorname{Var}(\chi_\nu^2)=2\nu.
$$
$m04_L21_chi_square$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'shape','application','Shape and hazard behaviour',
$m04_L21_shape$
For $\alpha<1$, density concentrates near zero. At $\alpha=1$, Gamma becomes exponential. For $\alpha>1$, the density has interior mode

$$
\frac{\alpha-1}{\lambda}.
$$

Gamma hazards need not be constant.
$m04_L21_shape$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'worked','worked_example','Worked example: waiting to fourth event',
$m04_L21_worked$
If

$$
X\sim\operatorname{Gamma}(4,2)
$$

in shape–rate form, then

$$
E[X]=2,\qquad \operatorname{Var}(X)=1.
$$

Interpret $X$ as waiting time to the fourth event in a Poisson process of rate 2.
$m04_L21_worked$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'computation','application','R and Python',
$m04_L21_computation$
### R
```r
x <- rgamma(100000, shape=3, rate=2)
mean(x); var(x)
```

### Python
```python
import numpy as np
x = np.random.default_rng(19).gamma(shape=3, scale=1/2, size=100000)
```
$m04_L21_computation$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'model-check','application','Gamma model diagnostics',
$m04_L21_model_check$
Gamma is a candidate for positive continuous quantities, especially waiting-time sums and right-skewed positive outcomes.

It is inappropriate when scientifically meaningful negative values are possible. A fitted Gamma shape should also be interpreted rather than treated as a purely numerical tuning parameter.
$m04_L21_model_check$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'misconception','misconception','Gamma misconceptions',
$m04_L21_misconception$
Frequent errors include writing $\Gamma(n)=n!$, confusing the Gamma function with a Gamma random variable, mixing rate and scale, forgetting exponential is the $\alpha=1$ case, and applying Gamma to variables that can be negative.
$m04_L21_misconception$,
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
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'mastery','mastery_check','Mastery synthesis',
$m04_L21_mastery$
The learner should derive the recurrence and normalisation, translate rate/scale, derive moments, explain Erlang, use additivity and connect Gamma to chi-square.

Strong understanding combines calculus, process interpretation and software parameter discipline.
$m04_L21_mastery$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'orientation','orientation','Normal family and standardisation',
$m04_L22_orientation$
The normal distribution is a central symmetric location–scale family and later becomes a major approximation through the Central Limit Theorem.

![Normal distribution and z-score standardisation](/academic/stat-ug-101/m04/normal-standardisation.svg)
$m04_L22_orientation$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'pdf','theory','Normal density',
$m04_L22_pdf$
If

$$
X\sim N(\mu,\sigma^2),
$$

then

$$
f_X(x)=\frac1{\sigma\sqrt{2\pi}}\exp\left(-\frac{(x-\mu)^2}{2\sigma^2}\right).
$$

$\mu$ controls location and $\sigma$ controls scale.
$m04_L22_pdf$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'shape','theory','Geometry and symmetry',
$m04_L22_shape$
The normal density is symmetric about $\mu$. Mean, median and mode coincide at $\mu$, while inflection points occur at $\mu\pm\sigma$.

Changing $\mu$ shifts the curve; changing $\sigma$ changes spread.
$m04_L22_shape$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'standard','theory','The standard normal',
$m04_L22_standard$
For

$$
Z\sim N(0,1),
$$

$$
\phi(z)=\frac1{\sqrt{2\pi}}e^{-z^2/2},
$$

and

$$
\Phi(z)=P(Z\le z).
$$

$\Phi$ has no elementary antiderivative.
$m04_L22_standard$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'standardise','derivation','Standardisation',
$m04_L22_standardise$
If $X\sim N(\mu,\sigma^2)$,

$$
Z=\frac{X-\mu}{\sigma}\sim N(0,1).
$$

Therefore

$$
P(X\le x)=\Phi\left(\frac{x-\mu}{\sigma}\right).
$$
$m04_L22_standardise$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'affine','proof','Affine transformations',
$m04_L22_affine$
If $Y=aX+b$, then

$$
Y\sim N(a\mu+b,a^2\sigma^2).
$$

The normal family is closed under affine transformation.
$m04_L22_affine$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'symmetry','derivation','Symmetry identities',
$m04_L22_symmetry$
Standard-normal symmetry gives

$$
\Phi(-z)=1-\Phi(z).
$$

For $z\ge0$,

$$
P(|Z|\le z)=2\Phi(z)-1.
$$
$m04_L22_symmetry$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'empirical','application','68–95–99.7 rule',
$m04_L22_empirical$
Approximately 68%, 95% and 99.7% of a normal distribution lie within one, two and three standard deviations of the mean.

These are useful approximations, not exact replacements for $\Phi$.
$m04_L22_empirical$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'worked','worked_example','Worked example: upper tail',
$m04_L22_worked$
If

$$
X\sim N(100,15^2),
$$

then for $X>130$,

$$
z=\frac{130-100}{15}=2.
$$

Thus

$$
P(X>130)=1-\Phi(2)\approx0.0228.
$$
$m04_L22_worked$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'quantiles','derivation','Normal quantiles',
$m04_L22_quantiles$
If $\Phi(z_p)=p$, then the $p$th quantile of $N(\mu,\sigma^2)$ is

$$
q_p=\mu+\sigma z_p.
$$

The central 95% interval is approximately $\mu\pm1.96\sigma$.
$m04_L22_quantiles$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'combination','theory','Independent normal sums',
$m04_L22_combination$
If independent normal $X$ and $Y$ are combined as $aX+bY$, the result is normal with mean

$$
a\mu_X+b\mu_Y
$$

and variance

$$
a^2\sigma_X^2+b^2\sigma_Y^2.
$$

This closure becomes important in sampling theory.
$m04_L22_combination$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'computation','application','R and Python',
$m04_L22_computation$
### R
```r
pnorm(130, mean=100, sd=15, lower.tail=FALSE)
qnorm(0.975)
```

### Python
```python
from scipy.stats import norm
norm.sf(130, loc=100, scale=15)
norm.ppf(0.975)
```
$m04_L22_computation$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'extension','theory','The Gaussian integral',
$m04_L22_extension$
The normalising constant comes from

$$
\int_{-\infty}^{\infty}e^{-x^2/2}dx=\sqrt{2\pi}.
$$

A classical proof squares the integral and uses polar coordinates. This is a valuable multivariable-calculus extension.
$m04_L22_extension$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'model-check','application','Normal model diagnostics',
$m04_L22_model_check$
Normality is more than symmetry. Check support, skewness, tail behaviour, outliers and the scientific mechanism.

Strongly bounded, heavily skewed or zero-inflated variables may require other families even when a normal curve looks visually convenient.
$m04_L22_model_check$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'misconception','misconception','Normal misconceptions',
$m04_L22_misconception$
Common errors include confusing $\sigma$ and $\sigma^2$, dividing by variance when standardising, treating a z-score as a probability, assuming every symmetric distribution is normal, and treating the empirical rule as exact.
$m04_L22_misconception$,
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
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'mastery','mastery_check','Mastery synthesis',
$m04_L22_mastery$
The learner should interpret parameters, standardise/unstandardise, use symmetry, compute probabilities and quantiles, transform normal variables, handle independent sums and verify results computationally.

The key reversible map is

$$
X=\mu+\sigma Z.
$$
$m04_L22_mastery$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'orientation','orientation','Beta and broader continuous families',
$m04_L23_orientation$
The Beta family provides flexible bounded distributions on $(0,1)$ and naturally models probabilities and proportions.

![Beta density shapes](/academic/stat-ug-101/m04/beta-shapes.svg)
$m04_L23_orientation$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'beta-function','theory','The Beta function',
$m04_L23_beta_function$
For $\alpha,\beta>0$,

$$
B(\alpha,\beta)=\int_0^1x^{\alpha-1}(1-x)^{\beta-1}dx.
$$

It is linked to Gamma by

$$
B(\alpha,\beta)=\frac{\Gamma(\alpha)\Gamma(\beta)}{\Gamma(\alpha+\beta)}.
$$
$m04_L23_beta_function$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'pdf','theory','Beta density',
$m04_L23_pdf$
If

$$
X\sim\operatorname{Beta}(\alpha,\beta),
$$

then

$$
f_X(x)=\frac{x^{\alpha-1}(1-x)^{\beta-1}}{B(\alpha,\beta)},\qquad0<x<1.
$$

The parameters control shape and concentration.
$m04_L23_pdf$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'moments','derivation','Mean and variance',
$m04_L23_moments$
For Beta$(\alpha,\beta)$,

$$
E[X]=\frac{\alpha}{\alpha+\beta},
$$

and

$$
\operatorname{Var}(X)=\frac{\alpha\beta}{(\alpha+\beta)^2(\alpha+\beta+1)}.
$$
$m04_L23_moments$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'shapes','theory','Parameter regimes and shape',
$m04_L23_shapes$
Important cases include $\alpha=\beta=1$ (uniform), $\alpha,\beta>1$ (interior concentration), $\alpha>\beta$ (mass toward 1), $\alpha<\beta$ (mass toward 0), $\alpha,\beta<1$ (U-shaped), and $\alpha=\beta$ (symmetry around 0.5).
$m04_L23_shapes$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'mode','derivation','Beta mode',
$m04_L23_mode$
For $\alpha,\beta>1$, differentiating the log-density gives

$$
\text{mode}=\frac{\alpha-1}{\alpha+\beta-2}.
$$

This directly connects shape parameters to the interior peak.
$m04_L23_mode$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'bayesian','application','Beta–Binomial conjugacy preview',
$m04_L23_bayesian$
If

$$
p\sim\operatorname{Beta}(\alpha,\beta)
$$

and data contain $x$ successes and $n-x$ failures, then

$$
p\mid\text{data}\sim\operatorname{Beta}(\alpha+x,\beta+n-x).
$$

This previews conjugate Bayesian updating.
$m04_L23_bayesian$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'order','theory','Order-statistic connection',
$m04_L23_order$
For independent Uniform$(0,1)$ variables, the $k$th order statistic satisfies

$$
U_{(k)}\sim\operatorname{Beta}(k,n-k+1).
$$

This connects Beta distributions to ranked observations and later quantile theory.
$m04_L23_order$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'other','theory','Other important continuous families',
$m04_L23_other$
**Lognormal:** positive and often right-skewed under multiplicative variation.

**Weibull:** positive lifetime family with flexible hazard.

**Chi-square:** Gamma special case central to variance inference.

**Student t:** symmetric heavy-tailed family used in mean inference.

**F:** positive ratio family used in variance comparisons and ANOVA.
$m04_L23_other$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'selection','application','Choosing a continuous family',
$m04_L23_selection$
Before looking at a histogram, ask whether support is bounded, whether values must be positive, whether the variable is a proportion or waiting time, whether constant hazard is plausible, and whether a sampling theorem implies a family.

Mechanism and support come before visual resemblance.
$m04_L23_selection$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'worked','worked_example','Worked example: Beta(2,5)',
$m04_L23_worked$
For

$$
X\sim\operatorname{Beta}(2,5),
$$

$$
E[X]=\frac27\approx0.286,
$$

$$
\operatorname{Var}(X)=\frac{10}{392}\approx0.0255,
$$

and the interior mode is $0.2$.
$m04_L23_worked$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'computation','application','R and Python',
$m04_L23_computation$
### R
```r
dbeta(0.2, 2, 5)
pbeta(0.5, 2, 5)
x <- rbeta(100000, 2, 5)
```

### Python
```python
from scipy.stats import beta
import numpy as np
beta.pdf(0.2, a=2, b=5)
beta.cdf(0.5, a=2, b=5)
x = np.random.default_rng(23).beta(2,5,100000)
```
$m04_L23_computation$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'comparison','theory','Continuous-family comparison',
$m04_L23_comparison$
| Family | Support | Structural cue |
|---|---|---|
| Uniform | bounded | constant density |
| Exponential | positive | constant hazard |
| Gamma/Erlang | positive | accumulated waiting |
| Normal | real line | symmetric location–scale |
| Beta | $(0,1)$ | bounded shape/concentration |
| Weibull | positive | flexible hazard |
| Lognormal | positive | multiplicative right-skew |
$m04_L23_comparison$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'model-check','application','Family-selection workflow',
$m04_L23_model_check$
A disciplined workflow is: identify support, identify mechanism, identify parameter interpretation, inspect shape, check tail behaviour, then compare the candidate model with data.

This prevents the common error of choosing a distribution solely because its curve looks similar to a histogram.
$m04_L23_model_check$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'misconception','misconception','Beta and family-selection misconceptions',
$m04_L23_misconception$
Frequent errors include treating $\alpha,\beta$ as mean/variance, forgetting Beta support, failing to rescale percentages, selecting a family only by visual similarity, and using positive-only distributions when negative values are scientifically possible.
$m04_L23_misconception$,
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
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'mastery','mastery_check','M04 synthesis',
$m04_L23_mastery$
A learner has mastered M04 when they can move between PDF/CDF, integrate probabilities and moments, interpret survival/hazard, manage rate/scale, standardise normals, interpret Beta shape parameters, use R/Python consistently and select continuous families from support and mechanism.

The objective is structural understanding rather than catalogue memorisation.
$m04_L23_mastery$,
160,'draft')
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();

delete from public.academic_teaching_intelligence
where lesson_id in (
  '8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid
)
and title like 'M04 ·%';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'teaching_strategy','M04 · L18 · Teaching progression',
$m04_L18_ti_1$
Break point-mass intuition first, then rebuild continuous probability as area.
$m04_L18_ti_1$,
'tutor_and_ai','undergraduate',4,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'explanation_variant','M04 · L18 · Explanation variants',
$m04_L18_ti_2$
Use PDF area, CDF accumulation, local approximation and calculus views.
$m04_L18_ti_2$,
'tutor_and_ai','undergraduate',4,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'misconception','M04 · L18 · Misconception diagnostic',
$m04_L18_ti_3$
Diagnose density-height versus probability confusion.
$m04_L18_ti_3$,
'tutor_and_ai','undergraduate',4,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'diagnostic_question','M04 · L18 · Mathematical diagnostic',
$m04_L18_ti_4$
Validate a PDF, derive a CDF, differentiate, calculate interval probability and quantile.
$m04_L18_ti_4$,
'tutor_and_ai','undergraduate',4,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'intervention_strategy','M04 · L18 · Intervention strategy',
$m04_L18_ti_5$
Use unit analysis and shaded-area reasoning for intervention.
$m04_L18_ti_5$,
'tutor_and_ai','undergraduate',4,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'socratic_sequence','M04 · L18 · Socratic sequence',
$m04_L18_ti_6$
Ask what accumulates left-to-right and why a point has zero width.
$m04_L18_ti_6$,
'tutor_and_ai','undergraduate',4,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'diagnostic_question','M04 · L18 · Computation diagnostic',
$m04_L18_ti_7$
Verify one integral numerically and interpret tolerance.
$m04_L18_ti_7$,
'tutor_and_ai','undergraduate',4,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'explanation_variant','M04 · L18 · Visual teaching protocol',
$m04_L18_ti_8$
Use the PDF/CDF visual to connect height, area and cumulative probability.
$m04_L18_ti_8$,
'tutor_and_ai','undergraduate',4,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'teaching_strategy','M04 · L18 · Workshop protocol',
$m04_L18_ti_9$
Workshop: support → PDF conditions → area → CDF → derivative → quantile.
$m04_L18_ti_9$,
'tutor_and_ai','undergraduate',4,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,'mastery_criterion','M04 · L18 · Mastery criterion',
$m04_L18_ti_10$
Mastery: learner moves among PDF, CDF, area and quantiles without category errors.
$m04_L18_ti_10$,
'tutor_and_ai','undergraduate',4,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'teaching_strategy','M04 · L19 · Teaching progression',
$m04_L19_ti_1$
Map M03 expectation formulas to integrals, then add existence, symmetry and survival-area reasoning.
$m04_L19_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'explanation_variant','M04 · L19 · Explanation variants',
$m04_L19_ti_2$
Use weighted-area, balance-point, operator, symmetry and survival views.
$m04_L19_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'misconception','M04 · L19 · Misconception diagnostic',
$m04_L19_ti_3$
Diagnose missing x/g(x) factors and E[X²]-versus-variance confusion.
$m04_L19_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'diagnostic_question','M04 · L19 · Mathematical diagnostic',
$m04_L19_ti_4$
Compute E[X], E[g(X)], variance and tail expectation.
$m04_L19_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'intervention_strategy','M04 · L19 · Intervention strategy',
$m04_L19_ti_5$
Require support and units before every integral.
$m04_L19_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'socratic_sequence','M04 · L19 · Socratic sequence',
$m04_L19_ti_6$
Ask what replaces summation and what weights the density.
$m04_L19_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'diagnostic_question','M04 · L19 · Computation diagnostic',
$m04_L19_ti_7$
Compare symbolic and numerical moments.
$m04_L19_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'explanation_variant','M04 · L19 · Visual teaching protocol',
$m04_L19_ti_8$
Use the expectation visual as a balance-point explanation.
$m04_L19_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'teaching_strategy','M04 · L19 · Workshop protocol',
$m04_L19_ti_9$
Workshop: exact integral → LOTUS → variance → tail identity → numerical check.
$m04_L19_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,'mastery_criterion','M04 · L19 · Mastery criterion',
$m04_L19_ti_10$
Mastery: learner derives continuous moments and verifies them analytically/computationally.
$m04_L19_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'teaching_strategy','M04 · L20 · Teaching progression',
$m04_L20_ti_1$
Contrast bounded flat uncertainty with memoryless waiting time.
$m04_L20_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'explanation_variant','M04 · L20 · Explanation variants',
$m04_L20_ti_2$
Use rectangle area, survival, hazard, Poisson-process and inverse-transform views.
$m04_L20_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'misconception','M04 · L20 · Misconception diagnostic',
$m04_L20_ti_3$
Diagnose decreasing-density versus decreasing-hazard confusion.
$m04_L20_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'diagnostic_question','M04 · L20 · Mathematical diagnostic',
$m04_L20_ti_4$
Derive CDFs, moments, memorylessness, hazard and quantiles.
$m04_L20_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'intervention_strategy','M04 · L20 · Intervention strategy',
$m04_L20_ti_5$
Use units to separate rate from scale.
$m04_L20_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'socratic_sequence','M04 · L20 · Socratic sequence',
$m04_L20_ti_6$
Ask how zero Poisson events relates to waiting-time survival.
$m04_L20_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'diagnostic_question','M04 · L20 · Computation diagnostic',
$m04_L20_ti_7$
Translate R rate to SciPy/NumPy scale and simulate.
$m04_L20_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'explanation_variant','M04 · L20 · Visual teaching protocol',
$m04_L20_ti_8$
Use the visual to compare bounded and unbounded support.
$m04_L20_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'teaching_strategy','M04 · L20 · Workshop protocol',
$m04_L20_ti_9$
Workshop: mechanism → CDF → survival/hazard → quantile → simulation.
$m04_L20_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,'mastery_criterion','M04 · L20 · Mastery criterion',
$m04_L20_ti_10$
Mastery: learner justifies uniform/exponential from mechanism and parameter units.
$m04_L20_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'teaching_strategy','M04 · L21 · Teaching progression',
$m04_L21_ti_1$
Build Gamma analytically and as accumulated exponential waiting time.
$m04_L21_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'explanation_variant','M04 · L21 · Explanation variants',
$m04_L21_ti_2$
Connect recurrence, normalisation, rate/scale, Erlang, additivity and chi-square.
$m04_L21_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'misconception','M04 · L21 · Misconception diagnostic',
$m04_L21_ti_3$
Diagnose ambiguous Gamma notation before calculation.
$m04_L21_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'diagnostic_question','M04 · L21 · Mathematical diagnostic',
$m04_L21_ti_4$
Derive recurrence, normalisation, mean and special cases.
$m04_L21_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'intervention_strategy','M04 · L21 · Intervention strategy',
$m04_L21_ti_5$
Use a rate/scale conversion table with units.
$m04_L21_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'socratic_sequence','M04 · L21 · Socratic sequence',
$m04_L21_ti_6$
Ask what happens when independent exponential gaps are added.
$m04_L21_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'diagnostic_question','M04 · L21 · Computation diagnostic',
$m04_L21_ti_7$
Match R and Python parameter conventions and moments.
$m04_L21_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'explanation_variant','M04 · L21 · Visual teaching protocol',
$m04_L21_ti_8$
Use Gamma-shape curves to connect alpha to geometry.
$m04_L21_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'teaching_strategy','M04 · L21 · Workshop protocol',
$m04_L21_ti_9$
Workshop: Gamma function → density → moments → process interpretation → special cases.
$m04_L21_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,'mastery_criterion','M04 · L21 · Mastery criterion',
$m04_L21_ti_10$
Mastery: learner connects calculus, process interpretation and software safely.
$m04_L21_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'teaching_strategy','M04 · L22 · Teaching progression',
$m04_L22_ti_1$
Teach geometry first, then standardisation as a location-scale map.
$m04_L22_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'explanation_variant','M04 · L22 · Explanation variants',
$m04_L22_ti_2$
Use symmetry, z-scores, quantiles, affine transformation and Gaussian-integral views.
$m04_L22_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'misconception','M04 · L22 · Misconception diagnostic',
$m04_L22_ti_3$
Diagnose z-score/probability and sigma/variance confusion.
$m04_L22_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'diagnostic_question','M04 · L22 · Mathematical diagnostic',
$m04_L22_ti_4$
Standardise, calculate tails, quantiles and transformed normals.
$m04_L22_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'intervention_strategy','M04 · L22 · Intervention strategy',
$m04_L22_ti_5$
Require sketches and units when signs/tails are wrong.
$m04_L22_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'socratic_sequence','M04 · L22 · Socratic sequence',
$m04_L22_ti_6$
Ask how many SDs x is from mu and which tail is requested.
$m04_L22_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'diagnostic_question','M04 · L22 · Computation diagnostic',
$m04_L22_ti_7$
Reproduce a probability in R and Python.
$m04_L22_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'explanation_variant','M04 · L22 · Visual teaching protocol',
$m04_L22_ti_8$
Use the normal visual to map x=130 to z=2.
$m04_L22_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'teaching_strategy','M04 · L22 · Workshop protocol',
$m04_L22_ti_9$
Workshop: geometry → z-map → Phi → inverse Phi → sums.
$m04_L22_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,'mastery_criterion','M04 · L22 · Mastery criterion',
$m04_L22_ti_10$
Mastery: learner treats z as coordinate and moves fluently between normal scales.
$m04_L22_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'teaching_strategy','M04 · L23 · Teaching progression',
$m04_L23_ti_1$
Start from bounded support and shape, then connect Beta function, moments and applications.
$m04_L23_ti_1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'explanation_variant','M04 · L23 · Explanation variants',
$m04_L23_ti_2$
Use shape, concentration, Bayesian, order-statistic and model-selection views.
$m04_L23_ti_2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'misconception','M04 · L23 · Misconception diagnostic',
$m04_L23_ti_3$
Diagnose interpreting alpha/beta as ordinary mean/variance parameters.
$m04_L23_ti_3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'diagnostic_question','M04 · L23 · Mathematical diagnostic',
$m04_L23_ti_4$
State support, moments, mode, Beta–Gamma identity and shape regime.
$m04_L23_ti_4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'intervention_strategy','M04 · L23 · Intervention strategy',
$m04_L23_ti_5$
Force a support/mechanism checklist before histogram matching.
$m04_L23_ti_5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'socratic_sequence','M04 · L23 · Socratic sequence',
$m04_L23_ti_6$
Ask what changes concentration while holding the mean roughly fixed.
$m04_L23_ti_6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'diagnostic_question','M04 · L23 · Computation diagnostic',
$m04_L23_ti_7$
Compare empirical and theoretical Beta means.
$m04_L23_ti_7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'explanation_variant','M04 · L23 · Visual teaching protocol',
$m04_L23_ti_8$
Use Beta-shape visual to compare U-shaped, uniform, skewed and concentrated cases.
$m04_L23_ti_8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'teaching_strategy','M04 · L23 · Workshop protocol',
$m04_L23_ti_9$
Workshop: support → Beta function → shapes → moments → applications → family selection.
$m04_L23_ti_9$,
'tutor_and_ai','undergraduate',5,'draft',90);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'01ced3e6-a98e-4751-95dc-baf043528127'::uuid,'mastery_criterion','M04 · L23 · Mastery criterion',
$m04_L23_ti_10$
Mastery: learner compares Beta and other continuous candidates structurally.
$m04_L23_ti_10$,
'tutor_and_ai','undergraduate',5,'draft',100);

do $verify$
declare
  v_lessons integer; v_sections integer; v_ti integer;
  v_min_sections integer; v_max_sections integer;
  v_min_ti integer; v_max_ti integer;
  v_bad_sections integer; v_bad_ti integer; v_delivery integer;
begin
  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='STAT-UG-101' and m.module_key='M04' and l.lesson_number between 18 and 23;
  if v_lessons <> 6 then raise exception 'M04 expected 6 lessons, found %.',v_lessons; end if;

  select count(*) into v_sections from public.academic_lesson_sections where lesson_id in ('8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid);
  if v_sections <> 92 then raise exception 'M04 expected 92 sections, found %.',v_sections; end if;

  select min(n),max(n) into v_min_sections,v_max_sections from(
    select lesson_id,count(*) n from public.academic_lesson_sections
    where lesson_id in ('8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid) group by lesson_id
  )x;
  if v_min_sections < 14 or v_max_sections > 16 then
    raise exception 'M04 expected 14–16 sections per lesson, found range %–%.',v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti from public.academic_teaching_intelligence
  where lesson_id in ('8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid) and title like 'M04 ·%';
  if v_ti <> 60 then raise exception 'M04 expected 60 TI records, found %.',v_ti; end if;

  select min(n),max(n) into v_min_ti,v_max_ti from(
    select lesson_id,count(*) n from public.academic_teaching_intelligence
    where lesson_id in ('8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid) and title like 'M04 ·%' group by lesson_id
  )x;
  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'M04 expected 10 TI items per lesson, found range %–%.',v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections from public.academic_lesson_sections
  where lesson_id in ('8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid) and lifecycle_status<>'draft';
  select count(*) into v_bad_ti from public.academic_teaching_intelligence
  where lesson_id in ('8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid) and title like 'M04 ·%' and lifecycle_status<>'draft';
  select count(*) into v_delivery from public.academic_delivery_bindings
  where lesson_id in ('8fd4d9f1-8ba8-460f-8b47-68e7a8621b75'::uuid,
      '16fa8dd2-d94b-47e3-a0bd-864f5751e279'::uuid,
      'd16fe793-48b1-41d0-b960-a1ddc88535b8'::uuid,
      'd464d861-0fab-4beb-8363-2a01a1578667'::uuid,
      '2cb21543-92b0-4599-b1f3-1faefaeccdd3'::uuid,
      '01ced3e6-a98e-4751-95dc-baf043528127'::uuid) and enabled=true;

  if v_bad_sections<>0 or v_bad_ti<>0 then raise exception 'M04 contains non-draft authored records.'; end if;
  if v_delivery<>0 then raise exception 'M04 delivery is unexpectedly enabled.'; end if;
end;
$verify$;

commit;
