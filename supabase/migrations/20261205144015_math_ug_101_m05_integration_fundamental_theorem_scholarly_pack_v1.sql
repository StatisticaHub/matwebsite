
-- ============================================================
-- MATH-UG-101
-- M05 · Integration & the Fundamental Theorem
-- Rich Scholarly Teaching Pack v1
--
-- 6 lessons
-- 108 scholarly sections
-- 60 teaching-intelligence records
-- 18 teaching visuals
--
-- Lifecycle remains draft.
-- No approval or publication occurs here.
-- ============================================================

begin;

do $identity$
declare
  v_count integer;
  v_sections integer;
  v_ti integer;
begin

  with expected(lesson_number,slug,title) as (
    values
      (23,'math-ug-101-l23','Accumulation, Area & Riemann Sums'),
      (24,'math-ug-101-l24','The Definite Integral & Integrability'),
      (25,'math-ug-101-l25','Fundamental Theorem of Calculus'),
      (26,'math-ug-101-l26','Substitution & Change of Variable'),
      (27,'math-ug-101-l27','Integration by Parts, Partial Fractions & Standard Techniques'),
      (28,'math-ug-101-l28','Applications of Integration: Area, Volume, Arc Length & Parametric Curves')
  )
  select count(*)
  into v_count
  from expected e
  join public.academic_lessons l
    on l.lesson_number=e.lesson_number
   and l.slug=e.slug
   and l.title=e.title
  join public.academic_course_modules m
    on m.id=l.module_id
  join public.academic_courses c
    on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M05';

  if v_count<>6 then
    raise exception
      'MATH M05 identity gate expected 6 exact lesson shells, found %',
      v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M05';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M05';

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M05 requires empty content shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;


with updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
values

(23,310,5,'Develop integration from accumulation and finite approximation. Make partitions, sample points, signed area, upper and lower approximations and the passage to a limiting Riemann sum mathematically explicit.','Construct and interpret left, right, midpoint and general Riemann sums, connect finite approximation to accumulated change, distinguish signed area from geometric area, and reason about refinement and limiting behaviour.'),
(24,320,5,'Define the Riemann integral rigorously enough for undergraduate analysis, develop integrability criteria, upper and lower sums, algebraic properties, order bounds, additivity and mean-value reasoning while keeping integral and antiderivative concepts separate.','State and interpret the definite integral, reason with upper and lower sums and integrability, use structural properties and bounds, and distinguish existence of an integral from existence of an elementary antiderivative.'),
(25,340,5,'Develop both parts of the Fundamental Theorem as structural theorems connecting accumulation and local change. Prove the accumulation-function derivative result using difference quotients and continuity, and derive endpoint evaluation from antiderivative uniqueness.','State, explain and apply both parts of the FTC, differentiate variable-limit integrals, evaluate definite integrals through antiderivatives, and articulate the hypotheses under which differentiation and integration become inverse processes.'),
(26,315,5,'Derive substitution from the chain rule and FTC, teach structural recognition rather than symbol replacement, develop indefinite and definite forms carefully, transform bounds explicitly, and diagnose substitutions that fail to simplify the integrand.','Recognise reverse-chain-rule structure, choose substitutions strategically, transform integrals and bounds correctly, handle domain and sign issues, and justify substitution as a change of variable.'),
(27,350,5,'Develop integration by parts from the product rule, partial fractions from algebraic decomposition, and selected trigonometric methods through structural reasoning. Emphasise method selection, verification and recognition of non-elementary cases.','Select and execute integration by parts, repeated integration, partial-fraction decomposition and standard trigonometric techniques, justify algebraic setup, and recognise when elementary antiderivatives are unavailable.'),
(28,350,5,'Require geometric modelling before integration. Develop area between curves, solids by slicing, disks, washers and shells, average value, arc length and parametric accumulation with explicit derivations, units and comparison of alternative setups.','Construct definite integrals from geometric and physical descriptions, choose suitable slicing variables and volume methods, compute arc length and average value, and interpret units and orientation correctly.')

)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from updates u,
     public.academic_course_modules m,
     public.academic_courses c
where u.lesson_number=l.lesson_number
  and m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M05';


-- ===== LESSON 23: Accumulation, Area & Riemann Sums =====


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s01-orientation',
'orientation',
'From instantaneous change to accumulation',
$mathbody$
Differentiation asks how rapidly a quantity changes at an instant.

Integration begins with the complementary question:

> How can many small contributions be accumulated into one total quantity?

If a changing quantity contributes approximately

$$
f(x_i^*)\Delta x_i
$$

over a small interval, then summing over many intervals gives

$$
\sum_{i=1}^n f(x_i^*)\Delta x_i.
$$

The definite integral emerges when the partition becomes increasingly fine and these finite approximations approach a stable limit.

This lesson develops that transition carefully rather than introducing the integral only as an antiderivative symbol.
$mathbody$,
10,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s02-area-motivation',
'theory',
'Area as an accumulation problem',
$mathbody$
For a constant height $c$ over an interval of width $b-a$, area is exactly

$$
c(b-a).
$$

For a varying function $f(x)$, there is no single height.

A natural idea is therefore to divide the interval into pieces and approximate the function on each piece by a rectangle.

If the $i$th subinterval has width $\Delta x_i$ and representative height $f(x_i^*)$, then its approximate signed contribution is

$$
f(x_i^*)\Delta x_i.
$$

Adding these contributions produces a finite approximation to total accumulation.
$mathbody$,
20,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s03-partitions',
'theory',
'Partitions of an interval',
$mathbody$
A partition $P$ of $[a,b]$ is a finite ordered set

$$
a=x_0<x_1<\cdots<x_n=b.
$$

The $i$th subinterval is

$$
[x_{i-1},x_i],
$$

with width

$$
\Delta x_i=x_i-x_{i-1}.
$$

For a uniform partition,

$$
\Delta x=\frac{b-a}{n}.
$$

The mesh of a partition is

$$
\|P\|
=
\max_i \Delta x_i.
$$

The condition

$$
\|P\|\to0
$$

formalises the idea that every subinterval becomes small.
$mathbody$,
30,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s04-visual-partition',
'orientation',
'Visual structure of a Riemann partition',
$mathbody$
A Riemann sum is built from three ingredients:

1. a partition;
2. a sample point inside each subinterval;
3. a rectangle contribution.

![Riemann partition and rectangles](/academic/math-ug-101/m05/riemann-partition.svg)

The eventual integral should not depend on arbitrary sample-point choices when the function is Riemann integrable.
$mathbody$,
40,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s05-left-sum',
'derivation',
'Left-endpoint sums',
$mathbody$
For a uniform partition of $[a,b]$,

$$
x_i=a+i\Delta x,
\qquad
\Delta x=\frac{b-a}{n}.
$$

A left Riemann sum uses

$$
x_{i-1}
$$

as the sample point:

$$
L_n
=
\sum_{i=1}^{n}
f(x_{i-1})\Delta x.
$$

If $f$ is increasing, each left rectangle lies below the graph on its subinterval, so $L_n$ typically underestimates positive geometric area.
$mathbody$,
50,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s06-right-sum',
'derivation',
'Right-endpoint sums',
$mathbody$
The corresponding right sum is

$$
R_n
=
\sum_{i=1}^{n}
f(x_i)\Delta x.
$$

For an increasing positive function,

$$
L_n\le R_n.
$$

The difference between the two sums often shrinks as $n$ increases.

For sufficiently regular functions,

$$
L_n
\longrightarrow I,
\qquad
R_n
\longrightarrow I,
$$

for the same limiting value $I$.
$mathbody$,
60,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s07-midpoint',
'theory',
'Midpoint sums',
$mathbody$
A midpoint rule uses

$$
m_i
=
\frac{x_{i-1}+x_i}{2}.
$$

Then

$$
M_n
=
\sum_{i=1}^{n}
f(m_i)\Delta x.
$$

Midpoint rectangles sample the function in the interior of each subinterval.

For smooth functions they often provide much better numerical accuracy than endpoint rules using the same number of rectangles.

The reason will later be connected to cancellation of first-order approximation errors.
$mathbody$,
70,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s08-worked-left-right',
'worked_example',
'Left and right sums for x squared',
$mathbody$
Approximate the accumulation of

$$
f(x)=x^2
$$

on $[0,1]$ using four equal subintervals.

Then

$$
\Delta x=\frac14.
$$

The left sum is

$$
L_4
=
\frac14
\left[
0^2+
\left(\frac14\right)^2+
\left(\frac12\right)^2+
\left(\frac34\right)^2
\right].
$$

The right sum is

$$
R_4
=
\frac14
\left[
\left(\frac14\right)^2+
\left(\frac12\right)^2+
\left(\frac34\right)^2+
1
\right].
$$

Because $x^2$ is increasing,

$$
L_4
<
\int_0^1x^2\,dx
<
R_4.
$$
$mathbody$,
80,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s09-general-sum',
'theory',
'General Riemann sums',
$mathbody$
Choose a sample point

$$
x_i^*\in[x_{i-1},x_i]
$$

for each subinterval.

The corresponding Riemann sum is

$$
S(P,f)
=
\sum_{i=1}^{n}
f(x_i^*)\Delta x_i.
$$

The crucial idea is that the eventual integral is not tied to left endpoints, right endpoints or midpoints.

For an integrable function, all sufficiently fine Riemann sums converge to the same value.
$mathbody$,
90,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s10-signed-area',
'theory',
'Signed accumulation versus geometric area',
$mathbody$
If

$$
f(x)>0,
$$

a rectangle contributes positively.

If

$$
f(x)<0,
$$

then

$$
f(x_i^*)\Delta x_i<0.
$$

Thus integration naturally computes **signed accumulation**.

A definite integral can therefore be zero even when the graph encloses substantial geometric area.

For example, symmetry can cause positive and negative contributions to cancel.
$mathbody$,
100,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s11-signed-example',
'worked_example',
'Cancellation in a signed integral',
$mathbody$
Consider

$$
f(x)=x
$$

on $[-1,1]$.

The graph is below the axis on $[-1,0]$ and above the axis on $[0,1]$.

By symmetry, the negative and positive signed contributions cancel.

Hence

$$
\int_{-1}^{1}x\,dx=0.
$$

But the geometric area between the graph and the axis is positive.

This distinction must be maintained throughout applications of integration.
$mathbody$,
110,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s12-accumulation-rate',
'application',
'Accumulation from a varying rate',
$mathbody$
Suppose $v(t)$ is velocity.

Over a small time interval $\Delta t$,

$$
\Delta s
\approx
v(t_i^*)\Delta t.
$$

Summing gives

$$
\sum_i v(t_i^*)\Delta t.
$$

In the limiting process this becomes net displacement:

$$
\int_a^b v(t)\,dt.
$$

Thus integration converts a continuously varying rate into total accumulated change.
$mathbody$,
120,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s13-units',
'application',
'Units of a Riemann sum',
$mathbody$
Units provide an important interpretation check.

If

$$
f(t)
$$

has units metres per second and

$$
\Delta t
$$

has units seconds, then

$$
f(t_i^*)\Delta t
$$

has units metres.

The sum therefore also has units metres.

Integration multiplies the units of the integrand by the units of the integration variable.
$mathbody$,
130,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s14-sum-formulas',
'derivation',
'From finite sums to exact limits',
$mathbody$
Some elementary integrals can be derived directly from Riemann sums.

For example,

$$
\int_0^1x\,dx
$$

can be approached with the right sum

$$
R_n
=
\sum_{i=1}^n
\frac{i}{n}\frac1n
=
\frac1{n^2}
\sum_{i=1}^n i.
$$

Using

$$
\sum_{i=1}^n i
=
\frac{n(n+1)}2,
$$

we obtain

$$
R_n
=
\frac{n+1}{2n}
\to
\boxed{\frac12}.
$$

This is integration constructed directly from finite algebraic sums.
$mathbody$,
140,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s15-x2-limit',
'proof',
'Deriving the integral of x squared from sums',
$mathbody$
For

$$
f(x)=x^2
$$

on $[0,1]$, the right sum is

$$
R_n
=
\sum_{i=1}^n
\left(\frac{i}{n}\right)^2
\frac1n
=
\frac1{n^3}
\sum_{i=1}^n i^2.
$$

Using

$$
\sum_{i=1}^n i^2
=
\frac{n(n+1)(2n+1)}6,
$$

we get

$$
R_n
=
\frac{n(n+1)(2n+1)}{6n^3}.
$$

Taking $n\to\infty$ yields

$$
\boxed{\frac13}.
$$

The familiar result is therefore a limit of explicit finite approximations.
$mathbody$,
150,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s16-refinement',
'theory',
'Partition refinement and approximation quality',
$mathbody$
Increasing $n$ in a uniform partition makes

$$
\Delta x=\frac{b-a}{n}
$$

smaller.

But the deeper concept is the mesh:

$$
\|P\|\to0.
$$

Riemann integration does not fundamentally require equal-width intervals.

What matters is that the largest subinterval becomes arbitrarily small.

This allows flexible partitions while preserving the limiting concept.
$mathbody$,
160,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s17-misconceptions',
'misconception',
'Riemann-sum misconceptions',
$mathbody$
**False:** a Riemann sum is the same thing as the definite integral.

A Riemann sum is finite; the integral is the limiting value.

**False:** rectangles must use equal widths.

General partitions need not be uniform.

**False:** area below the axis contributes positively.

The definite integral uses signed contributions.

**False:** only endpoint sampling is allowed.

Any sample point inside each subinterval may be used in a general Riemann sum.
$mathbody$,
170,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'math-ug-101-l23-s18-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
The definite integral begins as a limiting accumulation process.

The architecture is

$$
\text{partition}
\to
\text{local contribution}
\to
\text{finite sum}
\to
\text{refinement}
\to
\text{limit}.
$$

Riemann sums explain both geometric area and accumulation of changing rates.

The next lesson formalises the definite integral and studies which functions are integrable.
$mathbody$,
180,
'draft'
);


-- Lesson 23 teaching intelligence


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Opening diagnostic',
'diagnostic_question',
'Ask the learner to explain how a finite rectangle sum could approximate an accumulated quantity and what must happen as the partition becomes finer.',
'draft',
10
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Partition discipline',
'teaching_strategy',
'Require explicit notation for partition points, widths and sample points before any Riemann sum is calculated.',
'draft',
20
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Signed-area misconception',
'misconception',
'Use a function crossing the axis to distinguish signed accumulation from geometric area.',
'draft',
30
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Units cue',
'teaching_strategy',
'Require units for each rectangle contribution and for the final integral interpretation.',
'draft',
40
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Left-right comparison',
'teaching_strategy',
'Use monotone functions to predict whether left and right endpoint rules overestimate or underestimate.',
'draft',
50
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Limit-from-sums',
'teaching_strategy',
'Derive at least one exact integral from a finite sum formula rather than immediately using antiderivatives.',
'draft',
60
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Mesh concept',
'teaching_strategy',
'Emphasise maximum subinterval width rather than assuming every partition must be uniform.',
'draft',
70
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires constructing general Riemann sums, interpreting signed accumulation and evaluating at least one integral directly as a limit.',
'draft',
80
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Advanced extension',
'teaching_strategy',
'Connect refinement to upper and lower sums and preview formal integrability.',
'draft',
90
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
),
'Retrieval challenge',
'teaching_strategy',
'Provide a rate table, a graph and a formula and ask the learner to construct three different accumulation approximations.',
'draft',
100
);


-- ===== LESSON 24: The Definite Integral & Integrability =====


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s01-orientation',
'orientation',
'What the definite integral actually means',
$mathbody$
The symbol

$$
\int_a^b f(x)\,dx
$$

represents a number associated with a function and interval.

Its foundational meaning is a limit of Riemann sums.

It is not initially defined as “plug an antiderivative into the endpoints”.

That computational rule will emerge later from the Fundamental Theorem of Calculus.

Keeping definition and computational theorem separate is essential for rigorous reasoning.
$mathbody$,
10,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s02-formal-definition',
'theory',
'Riemann integral definition',
$mathbody$
A bounded function $f$ on $[a,b]$ is Riemann integrable if there exists a number $I$ such that for every sufficiently fine partition and allowable choice of sample points,

$$
\sum_{i=1}^{n}
f(x_i^*)\Delta x_i
\to I
$$

as

$$
\|P\|\to0.
$$

We then write

$$
I=
\int_a^b f(x)\,dx.
$$

The limiting value must be independent of the specific sample-point choices.
$mathbody$,
20,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s03-upper-lower',
'theory',
'Upper and lower sums',
$mathbody$
For a bounded function on each subinterval $[x_{i-1},x_i]$, define

$$
m_i
=
\inf_{[x_{i-1},x_i]}f,
$$

and

$$
M_i
=
\sup_{[x_{i-1},x_i]}f.
$$

The lower sum is

$$
L(f,P)
=
\sum_i m_i\Delta x_i,
$$

and the upper sum is

$$
U(f,P)
=
\sum_i M_i\Delta x_i.
$$

For every Riemann sum based on the same partition,

$$
L(f,P)
\le
S(f,P)
\le
U(f,P).
$$
$mathbody$,
30,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s04-visual-bounds',
'orientation',
'Upper and lower rectangles',
$mathbody$
Upper and lower sums bracket all sample-point Riemann sums.

![Upper and lower sums](/academic/math-ug-101/m05/upper-lower-sums.svg)

If refinements can make

$$
U(f,P)-L(f,P)
$$

arbitrarily small, then all admissible Riemann sums are forced toward one common value.
$mathbody$,
40,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s05-darboux-criterion',
'theory',
'An integrability criterion',
$mathbody$
A bounded function $f$ on $[a,b]$ is Riemann integrable precisely when, for every

$$
\varepsilon>0,
$$

there exists a partition $P$ such that

$$
U(f,P)-L(f,P)<\varepsilon.
$$

This criterion expresses integrability as the ability to squeeze the total uncertainty in rectangular approximation to an arbitrarily small amount.
$mathbody$,
50,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s06-continuous-integrable',
'proof',
'Why continuous functions are integrable',
$mathbody$
A continuous function on a closed bounded interval is uniformly continuous.

Thus for every $\varepsilon>0$, sufficiently small subinterval widths force the oscillation of $f$ on each subinterval to be small.

Consequently,

$$
M_i-m_i
$$

can be made uniformly small.

Since

$$
U(f,P)-L(f,P)
=
\sum_i(M_i-m_i)\Delta x_i,
$$

the total difference can be made less than $\varepsilon$.

Hence every continuous function on $[a,b]$ is Riemann integrable.
$mathbody$,
60,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s07-monotone-integrable',
'proof',
'Monotone functions are integrable',
$mathbody$
Suppose $f$ is increasing on $[a,b]$ and use a uniform partition.

Then

$$
U(f,P)-L(f,P)
=
\sum_{i=1}^{n}
\left[f(x_i)-f(x_{i-1})\right]\Delta x.
$$

Because the bracketed differences telescope,

$$
U-L
=
\Delta x[f(b)-f(a)].
$$

As

$$
\Delta x\to0,
$$

we obtain

$$
U-L\to0.
$$

Therefore bounded monotone functions are Riemann integrable.
$mathbody$,
70,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s08-nonintegrable',
'worked_example',
'A bounded function that is not Riemann integrable',
$mathbody$
Consider the Dirichlet-type function

$$
f(x)=
\begin{cases}
1,&x\in\mathbb Q,\\
0,&x\notin\mathbb Q.
\end{cases}
$$

Every interval contains both rational and irrational numbers.

Therefore on every subinterval,

$$
m_i=0,
\qquad
M_i=1.
$$

Hence

$$
L(f,P)=0,
$$

while

$$
U(f,P)=b-a
$$

for every partition.

The upper-lower gap never shrinks, so the function is not Riemann integrable.
$mathbody$,
80,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s09-finite-discontinuities',
'theory',
'Discontinuities do not automatically destroy integrability',
$mathbody$
A function can have discontinuities and still be Riemann integrable.

For example, a bounded step function with finitely many jump discontinuities is integrable.

By making subintervals around the discontinuities very narrow, the contribution of their oscillation to

$$
U-L
$$

can be made small.

Thus continuity is a sufficient condition for Riemann integrability, not a necessary one.
$mathbody$,
90,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s10-linearity',
'proof',
'Linearity of the integral',
$mathbody$
If $f$ and $g$ are integrable and $\alpha,\beta$ are constants, then

$$
\int_a^b
[\alpha f(x)+\beta g(x)]\,dx
=
\alpha\int_a^b f(x)\,dx
+
\beta\int_a^b g(x)\,dx.
$$

This follows from linearity of finite sums:

$$
\sum
[\alpha f(x_i^*)+\beta g(x_i^*)]\Delta x_i
=
\alpha\sum f(x_i^*)\Delta x_i
+
\beta\sum g(x_i^*)\Delta x_i.
$$

Passing to limits preserves the relationship.
$mathbody$,
100,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s11-additivity',
'proof',
'Additivity across intervals',
$mathbody$
If

$$
a<c<b,
$$

then

$$
\boxed{
\int_a^b f(x)\,dx
=
\int_a^c f(x)\,dx
+
\int_c^b f(x)\,dx
}.
$$

This reflects the fundamental meaning of accumulation.

Total accumulation over a whole interval equals accumulation over consecutive subintervals.
$mathbody$,
110,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s12-orientation-bounds',
'theory',
'Reversing limits and zero-width intervals',
$mathbody$
The orientation conventions are

$$
\int_a^a f(x)\,dx=0,
$$

and

$$
\int_b^a f(x)\,dx
=
-\int_a^b f(x)\,dx.
$$

Reversing the direction of accumulation changes the sign.

These conventions make interval additivity consistent even when points occur in different orders.
$mathbody$,
120,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s13-comparison',
'proof',
'Order and comparison properties',
$mathbody$
If

$$
f(x)\le g(x)
$$

for every $x\in[a,b]$, then

$$
\int_a^b f(x)\,dx
\le
\int_a^b g(x)\,dx.
$$

In particular, if

$$
m\le f(x)\le M,
$$

then

$$
m(b-a)
\le
\int_a^b f(x)\,dx
\le
M(b-a).
$$

Integral inequalities can therefore be derived directly from pointwise bounds.
$mathbody$,
130,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s14-absolute-bound',
'proof',
'Bounding an integral by the integral of absolute value',
$mathbody$
Since

$$
-|f(x)|
\le
f(x)
\le
|f(x)|,
$$

comparison gives

$$
-\int_a^b|f(x)|\,dx
\le
\int_a^bf(x)\,dx
\le
\int_a^b|f(x)|\,dx.
$$

Hence

$$
\boxed{
\left|
\int_a^b f(x)\,dx
\right|
\le
\int_a^b|f(x)|\,dx
}.
$$

This inequality is fundamental throughout analysis.
$mathbody$,
140,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s15-average-value',
'theory',
'Average value of a function',
$mathbody$
The average value of an integrable function on $[a,b]$ is

$$
f_{\text{avg}}
=
\frac1{b-a}
\int_a^b f(x)\,dx.
$$

This generalises the arithmetic mean.

Instead of averaging finitely many observations, the integral averages values continuously across an interval.
$mathbody$,
150,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s16-integral-mvt',
'proof',
'Mean Value Theorem for integrals',
$mathbody$
If $f$ is continuous on $[a,b]$, then there exists

$$
c\in[a,b]
$$

such that

$$
\int_a^b f(x)\,dx
=
f(c)(b-a).
$$

Equivalently,

$$
f(c)
=
\frac1{b-a}
\int_a^b f(x)\,dx.
$$

Thus a continuous function attains its own average value somewhere on the interval.
$mathbody$,
160,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s17-misconceptions',
'misconception',
'Integrability misconceptions',
$mathbody$
**False:** every bounded function is Riemann integrable.

The rational/irrational example disproves this.

**False:** every integrable function is continuous.

Step functions provide counterexamples.

**False:** a definite integral is defined by antiderivatives.

That is a later theorem.

**False:** positive geometric area and definite integral are always identical.

Signed contributions may cancel.
$mathbody$,
170,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'math-ug-101-l24-s18-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
Riemann integrability means that all sufficiently fine admissible sums converge to one common number.

Upper and lower sums reveal why this convergence occurs.

Continuity and monotonicity provide important sufficient conditions.

The integral then inherits algebraic, order and interval-additivity properties.

The next lesson establishes the structural bridge between this accumulation process and differentiation.
$mathbody$,
180,
'draft'
);


-- Lesson 24 teaching intelligence


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Opening diagnostic',
'diagnostic_question',
'Ask whether every bounded function is integrable and require justification rather than intuition.',
'draft',
10
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Definition discipline',
'teaching_strategy',
'Keep the Riemann integral definition separate from FTC endpoint evaluation throughout the lesson.',
'draft',
20
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Upper-lower strategy',
'teaching_strategy',
'Use upper and lower sums to make integrability a squeezing argument rather than a vague smoothness idea.',
'draft',
30
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Continuity criterion',
'teaching_strategy',
'Explain why uniform continuity on a compact interval controls oscillation on small subintervals.',
'draft',
40
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Discontinuity misconception',
'misconception',
'Contrast a step function with the rational-irrational function to show that discontinuity alone does not decide integrability.',
'draft',
50
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Inequality reasoning',
'teaching_strategy',
'Derive integral bounds from pointwise inequalities before evaluating any antiderivative.',
'draft',
60
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Average-value cue',
'teaching_strategy',
'Connect continuous average value to discrete arithmetic mean.',
'draft',
70
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires definition-level understanding, upper/lower-sum reasoning, core properties and at least one integrability proof.',
'draft',
80
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Advanced extension',
'teaching_strategy',
'Preview the idea that sets of discontinuities determine Riemann integrability in a deeper theorem.',
'draft',
90
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
),
'Retrieval challenge',
'teaching_strategy',
'Give several bounded functions with different discontinuity structures and ask which integrability arguments are available.',
'draft',
100
);


-- ===== LESSON 25: Fundamental Theorem of Calculus =====


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s01-orientation',
'orientation',
'The central bridge of calculus',
$mathbody$
Differentiation and integration were developed from apparently different ideas:

- differentiation from local rates of change;
- integration from global accumulation.

The Fundamental Theorem of Calculus shows that, under suitable hypotheses, these processes are intimately connected.

This theorem explains why a limit of infinitely many rectangular approximations can be evaluated using antiderivatives.
$mathbody$,
10,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s02-accumulation-function',
'theory',
'The accumulation function',
$mathbody$
Let $f$ be continuous and define

$$
F(x)
=
\int_a^x f(t)\,dt.
$$

As $x$ changes, the upper endpoint changes, so $F(x)$ records accumulated signed area from the fixed point $a$ to the moving point $x$.

The remarkable result is that

$$
F'(x)=f(x).
$$

The original integrand reappears as the instantaneous rate of change of its accumulated total.
$mathbody$,
20,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s03-visual-ftc1',
'orientation',
'Accumulation and local change',
$mathbody$
Increasing the endpoint from $x$ to $x+h$ adds a thin strip of accumulation.

![FTC accumulation strip](/academic/math-ug-101/m05/ftc-accumulation-strip.svg)

For small $h$, that additional area is approximately

$$
f(x)h.
$$

Dividing by $h$ suggests that the derivative of accumulated area should be $f(x)$.
$mathbody$,
30,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s04-ftc1-statement',
'theory',
'FTC Part I',
$mathbody$
Let $f$ be continuous on an interval containing $a$ and $x$.

Define

$$
F(x)
=
\int_a^x f(t)\,dt.
$$

Then $F$ is differentiable and

$$
\boxed{
F'(x)=f(x)
}.
$$

Continuity ensures the local values of $f$ near $x$ behave well enough for the added strip of accumulation to resemble a rectangle of height $f(x)$.
$mathbody$,
40,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s05-ftc1-proof',
'proof',
'Proof of FTC Part I',
$mathbody$
Consider

$$
\frac{F(x+h)-F(x)}{h}.
$$

Using interval additivity,

$$
F(x+h)-F(x)
=
\int_x^{x+h}f(t)\,dt.
$$

Hence

$$
\frac{F(x+h)-F(x)}{h}
=
\frac1h
\int_x^{x+h}f(t)\,dt.
$$

For $h>0$, the integral mean-value theorem gives a point $c_h$ between $x$ and $x+h$ such that

$$
\frac1h
\int_x^{x+h}f(t)\,dt
=
f(c_h).
$$

As $h\to0$,

$$
c_h\to x.
$$

By continuity,

$$
f(c_h)\to f(x).
$$

Therefore

$$
\boxed{F'(x)=f(x)}.
$$
$mathbody$,
50,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s06-ftc1-example',
'worked_example',
'Differentiating an accumulation function',
$mathbody$
Let

$$
F(x)
=
\int_2^x
\sqrt{1+t^4}\,dt.
$$

The integrand may not have an elementary antiderivative.

That does not matter.

FTC Part I gives immediately

$$
\boxed{
F'(x)=\sqrt{1+x^4}
}.
$$

This illustrates an important point: the theorem concerns the derivative of an integral even when symbolic integration is impossible.
$mathbody$,
60,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s07-chain-variable-limit',
'derivation',
'Variable upper limits and the chain rule',
$mathbody$
Suppose

$$
G(x)
=
\int_a^{g(x)}f(t)\,dt.
$$

Define

$$
F(u)=\int_a^u f(t)\,dt.
$$

Then

$$
G(x)=F(g(x)).
$$

By FTC Part I and the chain rule,

$$
\boxed{
G'(x)
=
f(g(x))g'(x)
}.
$$

The derivative of the upper limit must not be omitted.
$mathbody$,
70,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s08-two-variable-limits',
'derivation',
'Both limits depending on x',
$mathbody$
Consider

$$
H(x)
=
\int_{u(x)}^{v(x)} f(t)\,dt.
$$

Choose a fixed reference point $a$:

$$
H(x)
=
\int_a^{v(x)}f(t)\,dt
-
\int_a^{u(x)}f(t)\,dt.
$$

Differentiating gives

$$
\boxed{
H'(x)
=
f(v(x))v'(x)
-
f(u(x))u'(x)
}.
$$

The lower-limit contribution carries a minus sign because reversing orientation reverses the integral.
$mathbody$,
80,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s09-ftc2-statement',
'theory',
'FTC Part II',
$mathbody$
Suppose $f$ is continuous on $[a,b]$, and let $F$ be any antiderivative of $f$:

$$
F'(x)=f(x).
$$

Then

$$
\boxed{
\int_a^b f(x)\,dx
=
F(b)-F(a)
}.
$$

This converts the Riemann-sum limit into an endpoint calculation.
$mathbody$,
90,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s10-ftc2-proof',
'proof',
'Why endpoint evaluation works',
$mathbody$
Define

$$
G(x)=\int_a^x f(t)\,dt.
$$

By FTC Part I,

$$
G'(x)=f(x).
$$

If $F$ is another antiderivative,

$$
F'(x)=f(x),
$$

then

$$
(F-G)'=0.
$$

By the Mean Value Theorem consequence developed earlier,

$$
F(x)-G(x)=C.
$$

Since

$$
G(a)=0,
$$

we obtain

$$
G(b)=F(b)-F(a).
$$

But

$$
G(b)=\int_a^b f(t)\,dt.
$$

Therefore

$$
\int_a^b f(t)\,dt=F(b)-F(a).
$$
$mathbody$,
100,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s11-notation',
'theory',
'The evaluation notation',
$mathbody$
The shorthand

$$
[F(x)]_a^b
$$

means

$$
F(b)-F(a).
$$

Thus

$$
\int_a^b f(x)\,dx
=
[F(x)]_a^b.
$$

It is important that $F$ is an antiderivative of $f$, not simply a renamed copy of the integrand.
$mathbody$,
110,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s12-basic-example',
'worked_example',
'Evaluating a polynomial integral',
$mathbody$
Evaluate

$$
\int_1^3(2x^2-4x+1)\,dx.
$$

An antiderivative is

$$
F(x)
=
\frac23x^3-2x^2+x.
$$

Therefore

$$
\int_1^3(2x^2-4x+1)\,dx
=
F(3)-F(1).
$$

This is not the definition of the integral; it is the computational consequence of the FTC.
$mathbody$,
120,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s13-net-change',
'application',
'The net change theorem',
$mathbody$
If

$$
Q'(t)=r(t),
$$

then FTC Part II gives

$$
Q(b)-Q(a)
=
\int_a^b r(t)\,dt.
$$

Thus

$$
\boxed{
\text{net change}
=
\int
\text{rate of change}
}.
$$

Examples include:

- displacement from velocity;
- change in population from growth rate;
- change in stored quantity from inflow minus outflow;
- total mass from density along a line.
$mathbody$,
130,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s14-velocity-distance',
'worked_example',
'Displacement versus distance travelled',
$mathbody$
If $v(t)$ is velocity, then

$$
\int_a^b v(t)\,dt
$$

gives displacement.

Total distance travelled is instead

$$
\int_a^b |v(t)|\,dt.
$$

If velocity changes sign, these quantities differ.

The FTC gives accumulated signed change, while geometric or physical totals may require absolute values or interval splitting.
$mathbody$,
140,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s15-continuity-hypothesis',
'theory',
'What the continuity hypothesis is doing',
$mathbody$
Continuity is a clean sufficient hypothesis ensuring:

- the integral exists;
- the local average of $f$ near $x$ approaches $f(x)$;
- the accumulation function is differentiable.

More advanced versions weaken the hypotheses substantially.

At this level, continuity provides a reliable framework in which the inverse relationship between differentiation and integration works transparently.
$mathbody$,
150,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s16-visual-two-parts',
'orientation',
'The two directions of the FTC',
$mathbody$
The theorem has two conceptually distinct directions.

![Two parts of the FTC](/academic/math-ug-101/m05/ftc-two-parts.svg)

Part I says:

$$
\frac{d}{dx}
\left(
\int_a^x f(t)\,dt
\right)
=
f(x).
$$

Part II says:

$$
\int_a^b F'(x)\,dx
=
F(b)-F(a).
$$
$mathbody$,
160,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s17-misconceptions',
'misconception',
'FTC misconceptions',
$mathbody$
**False:** FTC Part I requires finding an antiderivative first.

It does not.

**False:** differentiation and integration are always inverse processes without hypotheses.

The theorem operates under structural assumptions.

**False:** the derivative of

$$
\int_a^{g(x)}f(t)\,dt
$$

is simply $f(g(x))$.

The chain factor $g'(x)$ is required.

**False:** definite integration and indefinite integration are the same object.

One returns a number; the other describes a family of antiderivatives.
$mathbody$,
170,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'math-ug-101-l25-s18-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
The Fundamental Theorem explains the central architecture of calculus:

$$
\text{local rate}
\longleftrightarrow
\text{accumulated change}.
$$

Part I differentiates an accumulation function.

Part II evaluates accumulated change through antiderivatives.

The next lesson turns this inverse relationship into a systematic integration technique by reversing the chain rule.
$mathbody$,
180,
'draft'
);


-- Lesson 25 teaching intelligence


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Opening diagnostic',
'diagnostic_question',
'Ask the learner to state two different claims called the Fundamental Theorem and explain why they are not the same statement.',
'draft',
10
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Accumulation-function strategy',
'teaching_strategy',
'Build FTC Part I from the incremental strip F(x+h)-F(x) before presenting the formal proof.',
'draft',
20
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Continuity role',
'teaching_strategy',
'Make the continuity hypothesis explicit at the exact step where f(c_h) tends to f(x).',
'draft',
30
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Variable-limit chain rule',
'misconception',
'Target omission of the derivative of a variable upper limit.',
'draft',
40
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Two-limit strategy',
'teaching_strategy',
'Rewrite variable lower and upper limits relative to a fixed reference point before differentiating.',
'draft',
50
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'FTC II proof map',
'teaching_strategy',
'Connect Part II to uniqueness of antiderivatives up to an additive constant.',
'draft',
60
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Net-change interpretation',
'teaching_strategy',
'Use velocity, population or flow examples to translate integrals of rates into accumulated change.',
'draft',
70
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires both theorem statements, proof architecture, variable-limit differentiation and endpoint evaluation.',
'draft',
80
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Advanced extension',
'teaching_strategy',
'Discuss why FTC Part I can remain meaningful even when elementary antiderivatives do not exist.',
'draft',
90
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
),
'Retrieval challenge',
'teaching_strategy',
'Mix differentiation of integral functions with evaluation of definite integrals so the learner must identify which FTC direction applies.',
'draft',
100
);


-- ===== LESSON 26: Substitution & Change of Variable =====


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s01-orientation',
'orientation',
'Integration by reversing the chain rule',
$mathbody$
Differentiation of a composition gives

$$
\frac{d}{dx}F(g(x))
=
F'(g(x))g'(x).
$$

Integration reverses this structure.

If

$$
F'(u)=f(u),
$$

then

$$
\int f(g(x))g'(x)\,dx
=
F(g(x))+C.
$$

Substitution is therefore not arbitrary symbol replacement. It is a systematic reverse-chain-rule method.
$mathbody$,
10,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s02-basic-rule',
'derivation',
'The substitution rule',
$mathbody$
Let

$$
u=g(x),
$$

so formally

$$
du=g'(x)\,dx.
$$

Then an integral of the form

$$
\int f(g(x))g'(x)\,dx
$$

becomes

$$
\int f(u)\,du.
$$

After integration,

$$
\int f(u)\,du
=
F(u)+C,
$$

and substituting back gives

$$
F(g(x))+C.
$$
$mathbody$,
20,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s03-visual-structure',
'orientation',
'Recognising substitution structure',
$mathbody$
A useful substitution compresses a repeated inner expression and matches its derivative elsewhere in the integrand.

![Substitution structure](/academic/math-ug-101/m05/substitution-structure.svg)

The strongest clue is the pair

$$
g(x)
\quad\text{and}\quad
g'(x).
$$
$mathbody$,
30,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s04-simple-example',
'worked_example',
'Polynomial inner function',
$mathbody$
Evaluate

$$
\int 2x(x^2+1)^5\,dx.
$$

Choose

$$
u=x^2+1.
$$

Then

$$
du=2x\,dx.
$$

Therefore

$$
\int 2x(x^2+1)^5\,dx
=
\int u^5\,du
=
\frac{u^6}{6}+C.
$$

Hence

$$
\boxed{
\frac{(x^2+1)^6}{6}+C
}.
$$
$mathbody$,
40,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s05-constant-factor',
'worked_example',
'When the derivative appears up to a constant',
$mathbody$
Evaluate

$$
\int x e^{x^2}\,dx.
$$

Let

$$
u=x^2.
$$

Then

$$
du=2x\,dx,
$$

so

$$
x\,dx=\frac12\,du.
$$

Hence

$$
\int xe^{x^2}\,dx
=
\frac12\int e^u\,du
=
\boxed{\frac12e^{x^2}+C}.
$$

Exact matching is unnecessary; constant factors can be adjusted.
$mathbody$,
50,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s06-log-pattern',
'worked_example',
'Logarithmic substitution pattern',
$mathbody$
If

$$
u=g(x),
$$

then

$$
\int
\frac{g'(x)}{g(x)}
\,dx
=
\int\frac1u\,du.
$$

Thus

$$
\boxed{
\int
\frac{g'(x)}{g(x)}
\,dx
=
\ln|g(x)|+C
}.
$$

The absolute value is essential because the antiderivative derivative is valid wherever $g(x)\ne0$.
$mathbody$,
60,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s07-trig-pattern',
'worked_example',
'Trigonometric reverse-chain structure',
$mathbody$
Consider

$$
\int
\sin(3x+1)\,dx.
$$

Let

$$
u=3x+1,
\qquad
du=3\,dx.
$$

Then

$$
dx=\frac13du,
$$

so

$$
\int\sin(3x+1)\,dx
=
\frac13\int\sin u\,du.
$$

Hence

$$
\boxed{
-\frac13\cos(3x+1)+C
}.
$$
$mathbody$,
70,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s08-definite-rule',
'theory',
'Definite-integral substitution',
$mathbody$
If

$$
u=g(x),
$$

then for suitable continuity and differentiability conditions,

$$
\boxed{
\int_a^b
f(g(x))g'(x)\,dx
=
\int_{g(a)}^{g(b)}
f(u)\,du
}.
$$

The bounds must be transformed when the integration variable changes.
$mathbody$,
80,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s09-definite-example',
'worked_example',
'Changing bounds directly',
$mathbody$
Evaluate

$$
\int_0^1
2x(x^2+1)^3\,dx.
$$

Set

$$
u=x^2+1.
$$

When $x=0$,

$$
u=1.
$$

When $x=1$,

$$
u=2.
$$

Thus

$$
\int_0^1
2x(x^2+1)^3\,dx
=
\int_1^2u^3\,du.
$$

Therefore

$$
=
\left[\frac{u^4}{4}\right]_1^2
=
\boxed{\frac{15}{4}}.
$$
$mathbody$,
90,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s10-proof-definite',
'proof',
'Why transformed bounds are correct',
$mathbody$
Let $F'(u)=f(u)$.

By the chain rule,

$$
\frac{d}{dx}F(g(x))
=
f(g(x))g'(x).
$$

FTC Part II gives

$$
\int_a^b
f(g(x))g'(x)\,dx
=
F(g(b))-F(g(a)).
$$

But applying FTC directly in the $u$ variable,

$$
\int_{g(a)}^{g(b)}
f(u)\,du
=
F(g(b))-F(g(a)).
$$

Hence the two definite integrals are equal.
$mathbody$,
100,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s11-nonmonotone',
'theory',
'Does g have to be increasing?',
$mathbody$
A substitution need not always have an increasing inner function.

If

$$
g(a)>g(b),
$$

the transformed bounds reverse naturally.

The orientation convention

$$
\int_\alpha^\beta
=
-\int_\beta^\alpha
$$

handles the sign correctly.

More delicate substitutions may require attention to injectivity, interval decomposition or domain restrictions.
$mathbody$,
110,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s12-domain',
'application',
'Domain restrictions and substitutions',
$mathbody$
Consider integrals involving

$$
\ln g(x),
\qquad
\sqrt{g(x)},
\qquad
\frac1{g(x)}.
$$

A substitution may simplify algebra while hiding important domain restrictions.

The final antiderivative must be interpreted on intervals where the original integrand is defined.

For logarithmic patterns, this is why

$$
\ln|g(x)|
$$

rather than simply $\ln g(x)$ often appears.
$mathbody$,
120,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s13-bad-choice',
'misconception',
'A substitution that does not simplify',
$mathbody$
Choosing

$$
u=x
$$

is formally legal but useless.

More subtly, choosing an inner expression whose derivative is absent may make the transformed integral harder.

For example,

$$
\int e^{x^2}\,dx
$$

does not become elementary merely by setting

$$
u=x^2,
$$

because the required factor $2x\,dx$ is missing.

Substitution succeeds when the differential structure matches.
$mathbody$,
130,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s14-nested',
'worked_example',
'Nested substitutions',
$mathbody$
Consider

$$
\int
\frac{2x}{(1+x^2)\sqrt{\ln(1+x^2)}}\,dx.
$$

A natural first substitution is

$$
u=\ln(1+x^2).
$$

Then

$$
du=
\frac{2x}{1+x^2}\,dx.
$$

The integral becomes

$$
\int u^{-1/2}\,du
=
2u^{1/2}+C.
$$

Hence

$$
\boxed{
2\sqrt{\ln(1+x^2)}+C
}.
$$

Recognising nested chain structure can eliminate several apparent layers at once.
$mathbody$,
140,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s15-symmetry-substitution',
'application',
'Substitution and symmetry',
$mathbody$
For some definite integrals, substitutions reveal identities rather than merely compute values.

For example, using

$$
u=a+b-x
$$

can relate

$$
\int_a^b f(x)\,dx
$$

to an integral containing

$$
f(a+b-u).
$$

Such transformations are useful in symmetry arguments and later in probability and analysis.
$mathbody$,
150,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s16-verification',
'application',
'Differentiate to verify an indefinite integral',
$mathbody$
After finding an antiderivative $F(x)$, differentiate it.

A correct result must satisfy

$$
F'(x)=f(x).
$$

This verification is particularly useful after substitution because missing constants and chain factors are common.

Integration answers should be tested by differentiation whenever practical.
$mathbody$,
160,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s17-method-selection',
'theory',
'How to choose u',
$mathbody$
Useful substitution candidates often include:

- repeated inner functions;
- denominators whose derivatives appear in numerators;
- powers of a compound expression;
- exponential or trigonometric arguments;
- expressions beneath roots;
- logarithmic inner functions.

The goal is not to “choose the most complicated expression”.

The goal is to expose a simpler standard integral.
$mathbody$,
170,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'math-ug-101-l26-s18-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
Substitution is the integration counterpart of the chain rule.

The structural pattern is

$$
f(g(x))g'(x)
\longrightarrow
f(u).
$$

For definite integrals, the variable and the bounds should change together.

The next lesson develops methods that reverse other differentiation structures: product rules, rational decomposition and selected trigonometric identities.
$mathbody$,
180,
'draft'
);


-- Lesson 26 teaching intelligence


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Opening diagnostic',
'diagnostic_question',
'Present several integrals and ask which contain a plausible inner-function/derivative pair.',
'draft',
10
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Reverse-chain cue',
'teaching_strategy',
'Require the learner to identify g(x) and g-prime(x) explicitly before writing u.',
'draft',
20
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Constant-factor strategy',
'teaching_strategy',
'Train adjustment for derivatives appearing only up to a multiplicative constant.',
'draft',
30
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Bounds discipline',
'misconception',
'Prevent mixed-variable definite integrals by requiring transformed bounds immediately after choosing u.',
'draft',
40
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Domain cue',
'teaching_strategy',
'Track logarithmic, radical and denominator domain restrictions through substitutions.',
'draft',
50
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Bad-substitution analysis',
'teaching_strategy',
'Include examples where an apparently natural substitution does not simplify the integral.',
'draft',
60
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Verification strategy',
'teaching_strategy',
'Differentiate indefinite results to detect missing chain factors and constants.',
'draft',
70
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires structural recognition, correct differential transformation, bound conversion and domain awareness.',
'draft',
80
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Advanced extension',
'teaching_strategy',
'Use substitutions in definite integrals to derive symmetry identities, not only numerical values.',
'draft',
90
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
),
'Retrieval challenge',
'teaching_strategy',
'Provide nested integrals with no named method and require the learner to justify the substitution choice.',
'draft',
100
);


-- ===== LESSON 27: Integration by Parts, Partial Fractions & Standard Techniques =====


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s01-orientation',
'orientation',
'Integration requires structural method selection',
$mathbody$
Unlike differentiation, integration has no single universal mechanical rule for elementary functions.

A successful strategy asks:

> Which differentiation rule could have produced this integrand?

Important reverse structures include:

- chain rule → substitution;
- product rule → integration by parts;
- rational algebra → partial fractions;
- trigonometric identities → trig integration.

Integration therefore requires pattern recognition and algebraic judgement.
$mathbody$,
10,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s02-ibp-derivation',
'derivation',
'Integration by parts from the product rule',
$mathbody$
The product rule gives

$$
\frac{d}{dx}(uv)
=
u\frac{dv}{dx}
+
v\frac{du}{dx}.
$$

Integrating both sides,

$$
uv
=
\int u\,dv
+
\int v\,du.
$$

Rearranging,

$$
\boxed{
\int u\,dv
=
uv-\int v\,du
}.
$$

Integration by parts is therefore exactly the product rule run in reverse.
$mathbody$,
20,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s03-visual-ibp',
'orientation',
'Choosing u and dv',
$mathbody$
The objective is to replace the original integral with an easier one.

![Integration by parts structure](/academic/math-ug-101/m05/integration-by-parts.svg)

A good choice makes $du$ simpler while keeping $dv$ easy to integrate.
$mathbody$,
30,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s04-ibp-log',
'worked_example',
'Integrating logarithm',
$mathbody$
Evaluate

$$
\int\ln x\,dx.
$$

Write

$$
u=\ln x,
\qquad
dv=dx.
$$

Then

$$
du=\frac1x\,dx,
\qquad
v=x.
$$

Therefore

$$
\int\ln x\,dx
=
x\ln x-\int1\,dx.
$$

Hence

$$
\boxed{x\ln x-x+C}.
$$
$mathbody$,
40,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s05-ibp-xexp',
'worked_example',
'Polynomial times exponential',
$mathbody$
Evaluate

$$
\int xe^x\,dx.
$$

Choose

$$
u=x,
\qquad
dv=e^x\,dx.
$$

Then

$$
du=dx,
\qquad
v=e^x.
$$

So

$$
\int xe^x\,dx
=
xe^x-\int e^x\,dx
=
\boxed{e^x(x-1)+C}.
$$
$mathbody$,
50,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s06-repeated-ibp',
'worked_example',
'Repeated integration by parts',
$mathbody$
For

$$
\int x^2e^x\,dx,
$$

integration by parts reduces the polynomial degree:

$$
\int x^2e^x\,dx
=
x^2e^x
-
2\int xe^x\,dx.
$$

Applying integration by parts again gives

$$
\boxed{
e^x(x^2-2x+2)+C
}.
$$

Repeated use is natural when differentiating one factor eventually simplifies it to zero.
$mathbody$,
60,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s07-cyclic-ibp',
'worked_example',
'A cyclic integration-by-parts equation',
$mathbody$
Consider

$$
I=\int e^x\cos x\,dx.
$$

Applying integration by parts twice returns an integral involving $I$ itself.

One obtains an equation of the form

$$
I
=
e^x(\sin x+\cos x)-I.
$$

Therefore

$$
2I
=
e^x(\sin x+\cos x),
$$

so

$$
\boxed{
I=
\frac12e^x(\sin x+\cos x)+C
}.
$$
$mathbody$,
70,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s08-definite-ibp',
'theory',
'Integration by parts for definite integrals',
$mathbody$
The definite version is

$$
\boxed{
\int_a^b u\,dv
=
[uv]_a^b
-
\int_a^b v\,du
}.
$$

The boundary contribution must be evaluated at both endpoints.

This form is especially important later in probability, Fourier analysis, differential equations and asymptotic analysis.
$mathbody$,
80,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s09-partial-intro',
'theory',
'Why partial fractions work',
$mathbody$
A rational function has the form

$$
\frac{P(x)}{Q(x)}.
$$

If

$$
\deg P\ge\deg Q,
$$

perform polynomial division first.

For a proper rational function, factor the denominator and decompose the fraction into simpler pieces whose antiderivatives are standard.

Partial fractions is therefore an algebraic preprocessing method for integration.
$mathbody$,
90,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s10-linear-factors',
'worked_example',
'Distinct linear factors',
$mathbody$
Consider

$$
\int
\frac{1}{(x-1)(x+2)}
\,dx.
$$

Write

$$
\frac{1}{(x-1)(x+2)}
=
\frac{A}{x-1}
+
\frac{B}{x+2}.
$$

Solving for coefficients gives

$$
A=\frac13,
\qquad
B=-\frac13.
$$

Hence

$$
\int
\frac{dx}{(x-1)(x+2)}
=
\frac13\ln|x-1|
-
\frac13\ln|x+2|
+C.
$$
$mathbody$,
100,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s11-repeated-factor',
'theory',
'Repeated linear factors',
$mathbody$
If the denominator contains

$$
(x-a)^m,
$$

the decomposition requires

$$
\frac{A_1}{x-a}
+
\frac{A_2}{(x-a)^2}
+\cdots+
\frac{A_m}{(x-a)^m}.
$$

Every power up to the multiplicity must appear.

Omitting intermediate powers creates an incomplete algebraic representation.
$mathbody$,
110,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s12-quadratic-factor',
'theory',
'Irreducible quadratic factors',
$mathbody$
For an irreducible quadratic factor

$$
x^2+px+q,
$$

the numerator must be linear:

$$
\frac{Ax+B}{x^2+px+q}.
$$

Repeated irreducible quadratics require a linear numerator over every power.

These terms lead to logarithmic and inverse-trigonometric antiderivatives after completing the square or splitting the numerator appropriately.
$mathbody$,
120,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s13-trig-powers',
'theory',
'Powers of sine and cosine',
$mathbody$
For integrals involving

$$
\sin^m x\cos^n x,
$$

method choice depends on parity.

If one power is odd, preserve one factor and convert the rest using

$$
\sin^2x+\cos^2x=1.
$$

If both powers are even, use half-angle identities such as

$$
\sin^2x
=
\frac{1-\cos2x}{2}.
$$

The identity should simplify the integral into a form suitable for substitution or direct integration.
$mathbody$,
130,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s14-trig-example',
'worked_example',
'Odd trigonometric power',
$mathbody$
Evaluate

$$
\int\sin^3x\cos^2x\,dx.
$$

Write

$$
\sin^3x
=
\sin x(1-\cos^2x).
$$

Set

$$
u=\cos x,
\qquad
du=-\sin x\,dx.
$$

Then the integral becomes a polynomial in $u$.

This illustrates how a trigonometric identity and substitution cooperate.
$mathbody$,
140,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s15-standard-forms',
'theory',
'Important standard antiderivatives',
$mathbody$
Several forms should become structurally familiar:

$$
\int\frac1{1+x^2}\,dx
=
\arctan x+C,
$$

$$
\int\frac1{\sqrt{1-x^2}}\,dx
=
\arcsin x+C,
$$

$$
\int\frac1x\,dx
=
\ln|x|+C.
$$

Recognition of standard forms reduces unnecessary algebra.
$mathbody$,
150,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s16-non-elementary',
'theory',
'Not every elementary function has an elementary antiderivative',
$mathbody$
Integrals such as

$$
\int e^{-x^2}\,dx
$$

and

$$
\int\frac{\sin x}{x}\,dx
$$

do not possess elementary antiderivatives.

This is not a failure of effort.

Such integrals motivate special functions, definite-integral methods and numerical integration.

A mature integration strategy includes recognising when elementary symbolic methods are unlikely to succeed.
$mathbody$,
160,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s17-misconceptions',
'misconception',
'Technique-selection misconceptions',
$mathbody$
**False:** integration by parts always makes an integral simpler.

A poor choice can create a harder integral.

**False:** every rational function goes directly to partial fractions.

Improper rational functions require division first.

**False:** all trigonometric integrals use substitution.

Parity and identities often determine the method.

**False:** every elementary integrand has an elementary antiderivative.

Many important counterexamples exist.
$mathbody$,
170,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'math-ug-101-l27-s18-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
Integration techniques reverse different algebraic and differential structures.

A useful decision hierarchy is:

1. simplify algebraically;
2. look for direct standard forms;
3. inspect reverse-chain structure;
4. consider integration by parts;
5. decompose rational functions;
6. apply trigonometric identities when appropriate;
7. recognise non-elementary cases.

The next lesson uses these tools to construct geometric and physical quantities from integration.
$mathbody$,
180,
'draft'
);


-- Lesson 27 teaching intelligence


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Opening diagnostic',
'diagnostic_question',
'Ask which differentiation rule each integration technique reverses and where algebra rather than calculus does the main work.',
'draft',
10
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'IBP choice strategy',
'teaching_strategy',
'Choose u so differentiation simplifies it and dv so integration is immediate; do not teach LIATE as an inflexible law.',
'draft',
20
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Repeated IBP cue',
'teaching_strategy',
'Use polynomial-exponential products to reveal termination after repeated differentiation.',
'draft',
30
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Cyclic integral strategy',
'teaching_strategy',
'Demonstrate how returning to the original integral creates an algebraic equation for the unknown integral.',
'draft',
40
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Partial-fraction discipline',
'teaching_strategy',
'Require polynomial division before decomposition whenever the rational function is improper.',
'draft',
50
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Decomposition misconception',
'misconception',
'Target missing repeated-factor terms and constant numerators over irreducible quadratics.',
'draft',
60
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Trig method selection',
'teaching_strategy',
'Use parity of sine and cosine powers to drive identity choice.',
'draft',
70
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires justified method selection, correct algebraic decomposition, execution and derivative verification.',
'draft',
80
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Advanced extension',
'teaching_strategy',
'Discuss examples with no elementary antiderivative to prevent the assumption that every symbolic integral has a familiar answer.',
'draft',
90
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=27
),
'Retrieval challenge',
'teaching_strategy',
'Give a mixed bank of integrals and assess method selection before calculation.',
'draft',
100
);


-- ===== LESSON 28: Applications of Integration: Area, Volume, Arc Length & Parametric Curves =====


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s01-orientation',
'orientation',
'Applications begin with geometry, not antiderivatives',
$mathbody$
In applied integration, the most important step is often not evaluating the integral.

It is constructing the correct integral.

A reliable workflow is

$$
\text{quantity}
\to
\text{small element}
\to
\text{approximate contribution}
\to
\text{sum}
\to
\text{integral}.
$$

This is the same Riemann-sum philosophy developed at the start of the module.
$mathbody$,
10,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s02-area-between',
'theory',
'Area between two curves',
$mathbody$
Suppose

$$
f(x)\ge g(x)
$$

on $[a,b]$.

A thin vertical slice has approximate area

$$
[f(x)-g(x)]\Delta x.
$$

Therefore

$$
\boxed{
A=
\int_a^b
[f(x)-g(x)]\,dx
}.
$$

The order “top minus bottom” is determined geometrically, not by whichever function appears first in the question.
$mathbody$,
20,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s03-visual-area',
'orientation',
'Vertical slices between curves',
$mathbody$
The integral is built from thin geometric slices.

![Area between curves](/academic/math-ug-101/m05/area-between-curves.svg)

Each slice contributes

$$
\text{height}\times\text{width}.
$$

The integral accumulates these contributions in the limit.
$mathbody$,
30,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s04-area-example',
'worked_example',
'Area enclosed by a line and parabola',
$mathbody$
Find the area between

$$
y=2x
$$

and

$$
y=x^2.
$$

Intersections satisfy

$$
x^2=2x,
$$

so

$$
x=0,\qquad x=2.
$$

On $[0,2]$,

$$
2x\ge x^2.
$$

Hence

$$
A
=
\int_0^2(2x-x^2)\,dx.
$$

The geometric setup comes before integration.
$mathbody$,
40,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s05-horizontal-slices',
'application',
'When horizontal slices are better',
$mathbody$
Sometimes solving the curves as

$$
x=x(y)
$$

produces a simpler integral.

A horizontal slice has width

$$
x_{\text{right}}(y)-x_{\text{left}}(y).
$$

Thus

$$
A
=
\int_c^d
[x_{\text{right}}(y)-x_{\text{left}}(y)]\,dy.
$$

Choosing the integration variable is a modelling decision.
$mathbody$,
50,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s06-volume-slicing',
'theory',
'Volumes from cross-sectional area',
$mathbody$
Suppose a solid has cross-sectional area

$$
A(x)
$$

perpendicular to the $x$-axis.

A thin slab has approximate volume

$$
A(x)\Delta x.
$$

Therefore

$$
\boxed{
V=
\int_a^bA(x)\,dx
}.
$$

The disk and washer methods are special cases of this general slicing principle.
$mathbody$,
60,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s07-disk',
'theory',
'Disk method',
$mathbody$
If a region under

$$
y=R(x)\ge0
$$

is revolved around the $x$-axis, a cross-section is a disk of radius $R(x)$.

Its area is

$$
A(x)=\pi R(x)^2.
$$

Hence

$$
\boxed{
V
=
\pi\int_a^bR(x)^2\,dx
}.
$$
$mathbody$,
70,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s08-washer',
'theory',
'Washer method',
$mathbody$
If the rotated region has outer radius $R(x)$ and inner radius $r(x)$, then each cross-section is a washer:

$$
A(x)
=
\pi R(x)^2-\pi r(x)^2.
$$

Therefore

$$
\boxed{
V
=
\pi
\int_a^b
[R(x)^2-r(x)^2]
\,dx
}.
$$

Confusing radii with squared radii is a common setup error.
$mathbody$,
80,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s09-visual-volume',
'orientation',
'Disk, washer and shell viewpoints',
$mathbody$
Different slicing orientations can describe the same solid.

![Volume methods](/academic/math-ug-101/m05/volume-methods.svg)

A strong solution chooses the representation that produces the simplest valid integral.
$mathbody$,
90,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s10-shell',
'theory',
'Cylindrical shell method',
$mathbody$
A vertical strip at position $x$ rotated around the $y$-axis creates a cylindrical shell.

Its approximate volume is

$$
2\pi
(\text{radius})
(\text{height})
\Delta x.
$$

Thus

$$
\boxed{
V
=
2\pi
\int_a^b
x\,h(x)\,dx
}
$$

when the radius is $x$.

Shells often avoid solving functions for the opposite variable.
$mathbody$,
100,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s11-volume-example',
'worked_example',
'Choosing between washers and shells',
$mathbody$
Consider the region under

$$
y=x^2,
\qquad
0\le x\le1,
$$

rotated about the $y$-axis.

Using shells:

$$
V
=
2\pi
\int_0^1
x(x^2)\,dx.
$$

Using washers requires rewriting

$$
x=\sqrt y.
$$

Both methods are valid, but one setup may be algebraically simpler.

Method selection should be justified by geometry.
$mathbody$,
110,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s12-average-value',
'application',
'Average value revisited',
$mathbody$
For a continuous function,

$$
f_{\text{avg}}
=
\frac1{b-a}
\int_a^b f(x)\,dx.
$$

If $f$ represents temperature along a rod, this gives the spatial average temperature.

If $f$ represents concentration over time, it gives time-averaged concentration.

Integration therefore generalises averaging from discrete samples to continuous distributions of values.
$mathbody$,
120,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s13-arc-length-derivation',
'derivation',
'Deriving the arc-length formula',
$mathbody$
Approximate a smooth curve by short line segments.

For a small displacement,

$$
\Delta s
\approx
\sqrt{
(\Delta x)^2+
(\Delta y)^2
}.
$$

Since

$$
\Delta y
\approx
f'(x)\Delta x,
$$

we get

$$
\Delta s
\approx
\sqrt{1+[f'(x)]^2}\Delta x.
$$

Passing to the limit gives

$$
\boxed{
L
=
\int_a^b
\sqrt{1+[f'(x)]^2}
\,dx
}.
$$
$mathbody$,
130,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s14-arc-example',
'worked_example',
'Arc length of a simple curve',
$mathbody$
For

$$
f(x)=\frac23x^{3/2},
\qquad
x\ge0,
$$

we have

$$
f'(x)=\sqrt x.
$$

Thus on $[0,3]$,

$$
L
=
\int_0^3
\sqrt{1+x}\,dx.
$$

This integral is elementary after substitution.

Arc-length problems are often designed so that the square-root expression simplifies structurally.
$mathbody$,
140,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s15-parametric',
'theory',
'Parametric curves',
$mathbody$
A parametric curve is described by

$$
x=x(t),
\qquad
y=y(t).
$$

The parameter $t$ may represent time or another indexing variable.

The velocity vector is

$$
\left(
\frac{dx}{dt},
\frac{dy}{dt}
\right).
$$

The speed is therefore

$$
\sqrt{
\left(\frac{dx}{dt}\right)^2
+
\left(\frac{dy}{dt}\right)^2
}.
$$
$mathbody$,
150,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s16-parametric-length',
'derivation',
'Arc length for parametric curves',
$mathbody$
For a parametric curve,

$$
ds
=
\sqrt{dx^2+dy^2}.
$$

Since

$$
dx=x'(t)\,dt,
\qquad
dy=y'(t)\,dt,
$$

we obtain

$$
\boxed{
L
=
\int_\alpha^\beta
\sqrt{
[x'(t)]^2+[y'(t)]^2
}
\,dt
}.
$$

This is the accumulated speed of the moving point tracing the curve.
$mathbody$,
160,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s17-misconceptions',
'misconception',
'Application misconceptions',
$mathbody$
**False:** area between curves is always

$$
\int(f-g).
$$

The order must follow the geometry and may change across the interval.

**False:** volume formulas should be memorised independently.

They arise from cross-sectional accumulation.

**False:** shells and washers are competing answers.

They are alternative valid decompositions of the same solid.

**False:** arc length is

$$
\int|f'(x)|\,dx.
$$

That measures accumulated vertical variation, not Euclidean path length.
$mathbody$,
170,
'draft'
);


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'math-ug-101-l28-s18-synthesis',
'orientation',
'M05 synthesis and transition',
$mathbody$
M05 began with finite rectangular approximations and ended with geometric and physical accumulation.

The conceptual chain is

$$
\text{Riemann sums}
\to
\text{definite integral}
\to
\text{integrability}
\to
\text{FTC}
\to
\text{integration techniques}
\to
\text{applications}.
$$

The next module extends integration and introduces improper integrals, sequences and infinite series, where limiting processes become even more central.
$mathbody$,
180,
'draft'
);


-- Lesson 28 teaching intelligence


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Opening diagnostic',
'diagnostic_question',
'Give a geometric region and ask the learner to identify the infinitesimal slice before writing any integral.',
'draft',
10
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Geometry-first strategy',
'teaching_strategy',
'Require labelled sketches and dimensions before volume or area formulas are accepted.',
'draft',
20
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Top-bottom misconception',
'misconception',
'Use crossing curves to show that the integrand may need interval splitting when top and bottom switch.',
'draft',
30
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Variable-choice cue',
'teaching_strategy',
'Compare vertical and horizontal slicing and ask which yields the cleaner description.',
'draft',
40
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Volume unification',
'teaching_strategy',
'Teach disks and washers as cross-sectional area and shells as accumulated cylindrical layers rather than unrelated formulas.',
'draft',
50
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Units strategy',
'teaching_strategy',
'Check square units for area, cubic units for volume and original coordinate units for arc length.',
'draft',
60
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Arc-length derivation',
'teaching_strategy',
'Derive the formula from Pythagorean line-segment approximation instead of presenting it as memorisation.',
'draft',
70
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires building integrals from geometry, choosing slicing methods, evaluating them and interpreting units.',
'draft',
80
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Advanced extension',
'teaching_strategy',
'Relate parametric arc length to accumulated speed and preview line-integral thinking.',
'draft',
90
);


insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M05'
  and l.lesson_number=28
),
'Retrieval challenge',
'teaching_strategy',
'Give one region that can be solved by washers or shells and require both valid setups before evaluating either.',
'draft',
100
);


do $verify$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
begin

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M05'
    and l.lesson_number between 23 and 28;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M05';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M05';

  if v_lessons<>6 then
    raise exception 'MATH M05 expected 6 lessons, found %',v_lessons;
  end if;

  if v_sections<>108 then
    raise exception 'MATH M05 expected 108 sections, found %',v_sections;
  end if;

  if v_ti<>60 then
    raise exception 'MATH M05 expected 60 TI records, found %',v_ti;
  end if;

  if exists (
    select 1
    from (
      select
        l.lesson_number,
        count(s.id) as n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      join public.academic_courses c on c.id=m.course_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where c.code='MATH-UG-101'
        and m.module_key='M05'
      group by l.lesson_number
    ) q
    where q.n<>18
  ) then
    raise exception 'MATH M05 section distribution is not 18 per lesson';
  end if;

  if exists (
    select 1
    from (
      select
        l.lesson_number,
        count(ti.id) as n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      join public.academic_courses c on c.id=m.course_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where c.code='MATH-UG-101'
        and m.module_key='M05'
      group by l.lesson_number
    ) q
    where q.n<>10
  ) then
    raise exception 'MATH M05 TI distribution is not 10 per lesson';
  end if;

  if exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    where c.code='MATH-UG-101'
      and m.module_key='M05'
      and l.lifecycle_status<>'draft'
  ) then
    raise exception 'MATH M05 lessons must remain draft';
  end if;

end;
$verify$;

commit;
