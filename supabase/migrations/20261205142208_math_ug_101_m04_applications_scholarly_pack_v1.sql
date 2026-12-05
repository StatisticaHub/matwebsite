
-- ============================================================
-- MATH-UG-101
-- M04 · Applications of Differentiation
-- Rich Scholarly Teaching Pack v1
--
-- 5 lessons
-- 90 scholarly sections
-- 50 teaching-intelligence records
-- 15 teaching visuals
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
  select count(*)
  into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 18 and 22
    and l.slug in (
      'math-ug-101-l18',
      'math-ug-101-l19',
      'math-ug-101-l20',
      'math-ug-101-l21',
      'math-ug-101-l22'
    );

  if v_count<>5 then
    raise exception
      'MATH M04 identity gate expected 5 lesson shells (18-22), found %',
      v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M04';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M04';

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M04 requires empty content shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;


with updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
values

(18,300,5,'Develop differentiability as local linear approximation, derive tangent-line linearisation and differential notation, quantify approximation and measurement errors, and connect first-order sensitivity to rigorous derivative reasoning.','Construct and interpret linear approximations, use differentials for absolute and relative error estimation, assess approximation quality, and explain differentiability as first-order local linear behaviour.'),
(19,290,5,'Use the Mean Value Theorem to justify monotonicity criteria, then develop sign charts and the first derivative test as consequences rather than memorised procedures. Integrate domain decomposition, asymptotes and full qualitative curve analysis.','Infer interval behaviour from derivative signs, construct reliable sign charts, classify critical points using the first derivative test, and synthesise domain, intercept, asymptotic and monotonicity information into rigorous curve analysis.'),
(20,290,5,'Develop the second derivative as rate of change of slope, establish concavity criteria, distinguish candidate inflection points from genuine changes of concavity, and compare first- and second-derivative classification methods including failure cases.','Determine concavity intervals, identify genuine inflection points, use the second derivative test appropriately, diagnose inconclusive cases, and integrate first- and second-derivative evidence in curve analysis.'),
(21,310,5,'Teach optimisation as mathematical modelling: define variables, feasible domain, objective, constraints, existence, candidate generation and interpretation. Include geometric, economic, physical and sensitivity examples with dimensional and boundary checks.','Translate contextual problems into one-variable objective functions, justify feasible domains, solve and verify optimisation problems, interpret units and boundaries, and diagnose when stationary-point calculations are insufficient.'),
(22,320,5,'Integrate related-rates modelling, exponential growth and decay, separable elementary differential equations, equilibrium reasoning and qualitative model interpretation with explicit units, assumptions and initial conditions.','Set up and solve related-rates problems, derive and interpret exponential growth and decay models, solve elementary first-order separable differential equations, analyse equilibria and connect derivative equations to scientific models.')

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
  and m.module_key='M04';


-- ------------------------------------------------------------
-- Lesson 18 · rich scholarly sections
-- ------------------------------------------------------------






































-- ------------------------------------------------------------
-- Lesson 19 · rich scholarly sections
-- ------------------------------------------------------------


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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s01-orientation',
'orientation',
'The derivative as a global shape detector',
$mathbody$
The derivative provides local slope information, but when its sign is known across an interval it determines global directional behaviour.

If

$$
f'(x)>0
$$

throughout an interval, the function increases there.

If

$$
f'(x)<0,
$$

the function decreases.

This lesson turns that principle into a systematic method for analysing the qualitative shape of a function.

The logical foundation is the Mean Value Theorem, not visual guesswork.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s02-mvt-increasing',
'proof',
'Why a positive derivative forces increase',
$mathbody$
Suppose $f$ is continuous on $[a,b]$, differentiable on $(a,b)$, and

$$
f'(x)>0
$$

throughout $(a,b)$.

Take $x_1<x_2$.

By the Mean Value Theorem, some $c\in(x_1,x_2)$ satisfies

$$
f(x_2)-f(x_1)=f'(c)(x_2-x_1).
$$

Both factors on the right are positive, so

$$
f(x_2)>f(x_1).
$$

Thus $f$ is strictly increasing.

The decreasing result follows analogously when $f'<0$.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s03-sign-chart',
'theory',
'Derivative sign charts',
$mathbody$
A sign chart converts an algebraic derivative into interval information.

The procedure is:

1. determine the domain;
2. factor or otherwise analyse $f'$;
3. identify points where $f'=0$ or $f'$ is undefined;
4. use those points to partition the domain;
5. determine the sign of $f'$ on each interval.

The derivative need not be evaluated at many points. Within a connected interval where the relevant factors do not cross zero or become undefined, one suitable test point is often enough.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s04-visual',
'orientation',
'Reading a first-derivative sign chart',
$mathbody$
A first-derivative sign chart records where the function rises and falls.

![First derivative sign chart](/academic/math-ug-101/m04/first-derivative-sign-chart.svg)

A transition

$$
+\to-
$$

indicates a local maximum.

A transition

$$
-\to+
$$

indicates a local minimum.

If the sign does not change, a stationary point need not be an extremum.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s05-fdt',
'theory',
'The first derivative test',
$mathbody$
Suppose $c$ is a critical number.

If $f'$ changes from positive to negative at $c$, then $f$ changes from increasing to decreasing, so $c$ is a local maximum.

If $f'$ changes from negative to positive, then $c$ is a local minimum.

If $f'$ retains the same sign on both sides, no local extremum occurs there.

The first derivative test is therefore a **sign-change theorem about local behaviour**, not merely a table-making recipe.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s06-example-cubic',
'worked_example',
'Complete first-derivative analysis of a cubic',
$mathbody$
Let

$$
f(x)=x^3-3x.
$$

Then

$$
f'(x)=3x^2-3=3(x-1)(x+1).
$$

Critical numbers are

$$
x=-1,\qquad x=1.
$$

Sign analysis gives:

- $f'>0$ on $(-\infty,-1)$;
- $f'<0$ on $(-1,1)$;
- $f'>0$ on $(1,\infty)$.

Therefore $f$ has a local maximum at $x=-1$ and local minimum at $x=1$.

The values are

$$
f(-1)=2,\qquad f(1)=-2.
$$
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s07-repeated-root',
'worked_example',
'A stationary point without a sign change',
$mathbody$
Consider

$$
f(x)=x^4.
$$

Then

$$
f'(x)=4x^3.
$$

The derivative changes from negative to positive at $0$, so $0$ is a minimum.

Contrast this with

$$
g(x)=x^3,
$$

for which

$$
g'(x)=3x^2.
$$

Although $g'(0)=0$, the derivative is positive on both sides of zero. Therefore there is no extremum.

The multiplicity and sign structure of derivative factors matter.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s08-rational',
'worked_example',
'Monotonicity with a restricted domain',
$mathbody$
Consider

$$
f(x)=\frac{x}{x^2+1}.
$$

Then

$$
f'(x)
=
\frac{1-x^2}{(x^2+1)^2}.
$$

The denominator is always positive, so the sign is controlled by

$$
1-x^2.
$$

Thus:

- decreasing on $(-\infty,-1)$;
- increasing on $(-1,1)$;
- decreasing on $(1,\infty)$.

Hence $x=-1$ is a local minimum and $x=1$ is a local maximum.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s09-domain-breaks',
'theory',
'Undefined points split the analysis',
$mathbody$
For

$$
f(x)=\frac1{x-2},
$$

the domain excludes $x=2$.

Although derivative-sign methods can be used on

$$
(-\infty,2)
$$

and

$$
(2,\infty),
$$

one must never treat these as one continuous interval.

Domain gaps act as structural boundaries.

A sign chart must therefore include points where the original function is undefined, not merely zeros of the derivative.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s10-asymptotes',
'theory',
'Asymptotes and curve analysis',
$mathbody$
Qualitative curve analysis combines derivative information with limit information.

Vertical asymptotes arise from behaviour such as

$$
\lim_{x\to a^\pm}f(x)=\pm\infty.
$$

Horizontal asymptotes arise when

$$
\lim_{x\to\pm\infty}f(x)=L.
$$

Oblique asymptotes may occur when the difference between $f(x)$ and a nonhorizontal line tends to zero.

Derivative signs describe motion between these structural features.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s11-intercepts',
'application',
'Intercepts, symmetry and derivative information',
$mathbody$
A strong curve analysis starts before differentiation.

Check:

- domain;
- $x$-intercepts;
- $y$-intercept;
- even or odd symmetry;
- periodicity;
- known asymptotic structure.

These features constrain the possible graph and provide checks against derivative calculations.

For example, if a function is odd and differentiable, its qualitative behaviour should be symmetric under a $180^\circ$ rotation about the origin.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s12-curve-worked',
'worked_example',
'Integrated curve analysis',
$mathbody$
For

$$
f(x)=x+\frac1x,\qquad x\ne0,
$$

we have

$$
f'(x)=1-\frac1{x^2}
=
\frac{x^2-1}{x^2}.
$$

Critical numbers are $\pm1$, while $x=0$ splits the domain.

The derivative is positive for $|x|>1$ and negative for $0<|x|<1$.

Hence:

- increasing on $(-\infty,-1)$ and $(1,\infty)$;
- decreasing on $(-1,0)$ and $(0,1)$.

The function also has vertical asymptote $x=0$ and oblique asymptote $y=x$.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s13-inverse-monotonicity',
'application',
'Monotonicity and invertibility',
$mathbody$
A strictly monotone function on an interval is one-to-one there.

Thus derivative-sign information can help establish invertibility.

If

$$
f'(x)>0
$$

throughout an interval, then $f$ is strictly increasing and therefore injective.

This provides a calculus route to validating inverse functions on restricted domains.

For example, $x^2$ is not one-to-one on $\mathbb R$, but it is strictly increasing on $[0,\infty)$.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s14-derivative-data',
'application',
'Reconstructing a function from derivative information',
$mathbody$
Sometimes the derivative graph or a table of derivative signs is given directly.

The task is then to infer properties of the original function.

From $f'$ one can determine:

- intervals of increase/decrease;
- local extrema through sign changes;
- stationary but non-extremal points;
- possible nondifferentiable boundaries if derivative data break.

This reverse reasoning is more conceptually demanding than differentiating a formula and is essential for mastering derivative interpretation.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s15-counterexample',
'misconception',
'Misconceptions about derivative signs',
$mathbody$
**False:** $f'(c)>0$ implies the function is increasing everywhere.

It gives only local information unless the sign condition holds throughout an interval.

**False:** $f'(c)=0$ implies a maximum or minimum.

Example: $f(x)=x^3$.

**False:** if $f$ is increasing, then $f'>0$ everywhere.

An increasing differentiable function may have isolated points where $f'=0$.

For example,

$$
f(x)=x^3
$$

is strictly increasing, but $f'(0)=0$.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s16-exam',
'application',
'A disciplined curve-sketching workflow',
$mathbody$
A rigorous qualitative analysis may be organised as:

1. determine the domain;
2. identify intercepts and symmetry;
3. compute relevant limits and asymptotes;
4. calculate $f'$;
5. construct a derivative sign chart;
6. identify local extrema;
7. later incorporate concavity information from $f''$;
8. reconcile every conclusion into one consistent graph.

The sketch is the **final synthesis**, not the starting evidence.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s17-advanced',
'proof',
'Non-strict derivative inequalities',
$mathbody$
If

$$
f'(x)\ge0
$$

throughout an interval, the Mean Value Theorem gives

$$
f(x_2)-f(x_1)=f'(c)(x_2-x_1)\ge0
$$

whenever $x_2>x_1$.

Thus $f$ is nondecreasing.

However, $f'\ge0$ does not by itself guarantee strict increase from this argument.

Logical distinctions between increasing, strictly increasing, decreasing and nonincreasing should be maintained carefully.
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'math-ug-101-l19-s18-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
The derivative sign translates local slope into global directional behaviour.

The Mean Value Theorem supplies the proof.

Sign charts organise the domain.

The first derivative test classifies sign changes at critical points.

Domain restrictions, asymptotes, intercepts and symmetry then combine with monotonicity to produce a complete qualitative description.

The next lesson adds the second derivative, which measures how slope itself changes.
$mathbody$,
180,
'draft'
);


-- ------------------------------------------------------------
-- Lesson 20 · rich scholarly sections
-- ------------------------------------------------------------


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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s01-orientation',
'orientation',
'The derivative of the derivative',
$mathbody$
The first derivative describes slope.

The second derivative describes how that slope changes.

If

$$
f''(x)>0,
$$

the derivative tends to increase: tangent slopes become larger as $x$ moves right.

If

$$
f''(x)<0,
$$

the derivative tends to decrease.

This leads to the geometric notions of concavity and provides a second layer of information for curve analysis.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s02-definition',
'theory',
'Concave up and concave down',
$mathbody$
A differentiable function is **concave up** on an interval when its derivative is increasing there.

It is **concave down** when its derivative is decreasing.

When $f''$ exists, the standard sufficient criteria are

$$
f''>0\Rightarrow \text{concave up},
$$

and

$$
f''<0\Rightarrow \text{concave down}.
$$

Concavity describes bending through slope behaviour, not whether the graph lies above or below the $x$-axis.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s03-mvt-proof',
'proof',
'Why the sign of f'''' controls the behaviour of f''',
$mathbody$
Apply the monotonicity theorem from the previous lesson to the function $f'$.

If

$$
f''(x)>0
$$

throughout an interval, then the derivative of $f'$ is positive.

Therefore $f'$ is increasing.

Increasing tangent slopes are precisely the analytic signature of concave-up behaviour.

Likewise,

$$
f''<0
$$

forces $f'$ to decrease and gives concave-down behaviour.

Thus concavity is another application of derivative-sign reasoning.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s04-visual',
'orientation',
'Concavity as changing tangent slope',
$mathbody$
The same graph can be increasing while concave down, or decreasing while concave up.

These are independent properties.

![Concavity and tangent slopes](/academic/math-ug-101/m04/concavity-tangent-slopes.svg)

The sign of $f'$ tells us the direction of motion.

The sign of $f''$ tells us how the slope evolves.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s05-inflection',
'theory',
'Inflection points require a change of concavity',
$mathbody$
A point $x=c$ is an inflection point when the graph changes concavity at $c$.

It is not enough that

$$
f''(c)=0.
$$

It is not even necessary that $f''(c)$ exist.

The essential criterion is a **change in concavity**.

Thus zeros and undefined points of $f''$ are only candidates that must be tested on neighbouring intervals.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s06-inflection-example',
'worked_example',
'A genuine inflection point',
$mathbody$
Let

$$
f(x)=x^3.
$$

Then

$$
f''(x)=6x.
$$

For $x<0$,

$$
f''(x)<0,
$$

so the graph is concave down.

For $x>0$,

$$
f''(x)>0,
$$

so the graph is concave up.

Therefore concavity changes at $x=0$, making

$$
\boxed{(0,0)}
$$

an inflection point.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s07-false-inflection',
'worked_example',
'When f''''=0 does not give an inflection point',
$mathbody$
Consider

$$
f(x)=x^4.
$$

Then

$$
f''(x)=12x^2.
$$

Although

$$
f''(0)=0,
$$

we have

$$
f''(x)>0
$$

for every $x\ne0$.

The graph is concave up on both sides of zero.

Therefore $x=0$ is **not** an inflection point.

This is the second-derivative analogue of the warning that $f'=0$ does not automatically imply an extremum.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s08-undefined-second',
'worked_example',
'Inflection where the second derivative is undefined',
$mathbody$
Consider

$$
f(x)=x^{1/3}.
$$

The second derivative is not defined at $x=0$.

Nevertheless, concavity can be analysed on the two sides of zero, and it changes there.

Thus the absence of $f''(0)$ does not prevent an inflection point.

Again, classification depends on interval behaviour rather than a single equation.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s09-sdt',
'theory',
'The second derivative test',
$mathbody$
Suppose

$$
f'(c)=0
$$

and $f''(c)$ exists.

If

$$
f''(c)>0,
$$

then locally the slope changes from smaller to larger values, yielding a local minimum.

If

$$
f''(c)<0,
$$

then the function has a local maximum.

Thus

$$
f''(c)>0\Rightarrow \text{local minimum},
$$

$$
f''(c)<0\Rightarrow \text{local maximum}.
$$

If

$$
f''(c)=0,
$$

the test is inconclusive.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s10-sdt-example',
'worked_example',
'Second derivative classification',
$mathbody$
Let

$$
f(x)=x^3-3x^2+2.
$$

Then

$$
f'(x)=3x(x-2),
$$

so the stationary points are $0$ and $2$.

Also,

$$
f''(x)=6x-6.
$$

At $x=0$,

$$
f''(0)=-6<0,
$$

so $x=0$ is a local maximum.

At $x=2$,

$$
f''(2)=6>0,
$$

so $x=2$ is a local minimum.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s11-inconclusive',
'worked_example',
'When the second derivative test fails',
$mathbody$
For

$$
f(x)=x^4,
$$

we have

$$
f'(0)=0
$$

and

$$
f''(0)=0.
$$

The second derivative test gives no conclusion.

However,

$$
f(x)\ge0=f(0),
$$

so $0$ is a minimum.

For

$$
g(x)=x^3,
$$

we also have

$$
g'(0)=g''(0)=0,
$$

but $0$ is not an extremum.

Thus identical first and second derivative values can correspond to different local geometry.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s12-fdt-vs-sdt',
'application',
'First derivative test versus second derivative test',
$mathbody$
The first derivative test uses sign change of $f'$ and is often more robust.

The second derivative test can be faster when

$$
f''(c)\ne0,
$$

but becomes inconclusive when $f''(c)=0$ or does not exist.

A mature solution chooses the test that matches the available structure rather than forcing one method mechanically.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s13-curve-analysis',
'worked_example',
'Full derivative profile',
$mathbody$
For a polynomial or rational function, a complete profile may include:

- zeros of $f'$;
- intervals where $f'>0$ or $f'<0$;
- zeros or undefined points of $f''$;
- intervals of concavity;
- local extrema;
- inflection points.

These layers should agree geometrically.

For example, if $f'$ is increasing through a stationary point, the point should behave like a local minimum, consistent with positive second derivative.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s14-acceleration',
'application',
'Second derivatives in motion',
$mathbody$
If $s(t)$ denotes position, then

$$
v(t)=s'(t)
$$

is velocity and

$$
a(t)=s''(t)
$$

is acceleration.

The sign of acceleration tells us how velocity changes, not directly whether the object moves left or right.

An object can have

$$
v<0,\qquad a>0,
$$

meaning it moves in the negative direction while its velocity increases toward zero.

This provides a physical interpretation of the distinction between $f'$ and $f''$.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s15-convexity-preview',
'theory',
'Concavity and the beginnings of convexity',
$mathbody$
A twice differentiable function satisfying

$$
f''(x)\ge0
$$

on an interval is convex there.

Convexity has major consequences in optimisation: under appropriate conditions, local minima of convex functions are global minima.

A full theory belongs later, but the second derivative already gives a first glimpse of why curvature matters in optimisation and numerical methods.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s16-misconceptions',
'misconception',
'Concavity misconceptions',
$mathbody$
**False:** $f''>0$ means the function is increasing.

It means $f'$ is increasing.

**False:** every solution of $f''=0$ is an inflection point.

Concavity must change.

**False:** positive $f$ means concave up.

Function value and concavity are unrelated concepts.

**False:** $f''(c)=0$ means the second derivative test says there is no extremum.

The test says only that it is inconclusive.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s17-advanced',
'proof',
'Second derivative and local quadratic behaviour',
$mathbody$
Near a sufficiently smooth point $c$, the function behaves approximately like

$$
f(c)+f'(c)(x-c)+\frac12f''(c)(x-c)^2.
$$

At a stationary point,

$$
f'(c)=0,
$$

so the leading local correction is often quadratic.

If

$$
f''(c)>0,
$$

the quadratic term bends upward.

If

$$
f''(c)<0,
$$

it bends downward.

This anticipates Taylor approximation and explains the geometry behind the second derivative test.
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'math-ug-101-l20-s18-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
The second derivative measures variation of slope.

Its sign determines concavity when appropriate.

Inflection points require a genuine change of concavity.

The second derivative test can classify stationary points, but zero second derivative is inconclusive.

Combining the signs of $f'$ and $f''$ provides a powerful qualitative description of a graph and prepares the ground for practical optimisation.
$mathbody$,
180,
'draft'
);


-- ------------------------------------------------------------
-- Lesson 21 · rich scholarly sections
-- ------------------------------------------------------------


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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s01-orientation',
'orientation',
'Optimisation is modelling before differentiation',
$mathbody$
A real optimisation problem does not begin with a derivative.

It begins with a situation containing:

- quantities that can vary;
- constraints;
- an objective to maximise or minimise;
- a feasible domain.

Only after these elements are translated into mathematics should differentiation begin.

The central workflow is

$$
\text{context}
\to
\text{variables}
\to
\text{constraints}
\to
\text{objective}
\to
\text{domain}
\to
\text{calculus}
\to
\text{interpretation}.
$$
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s02-modelling',
'theory',
'Decision variables, parameters and objective functions',
$mathbody$
A **decision variable** is a quantity we are allowed to choose.

A **parameter** is fixed within the model.

An **objective function** measures the quantity to be maximised or minimised.

For example, if a rectangle has fixed perimeter $P$, one may let $x$ be its width.

The length is then

$$
\frac P2-x,
$$

and area becomes

$$
A(x)=x\left(\frac P2-x\right).
$$

The constraint has reduced a two-variable problem to one variable.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s03-domain',
'theory',
'The feasible set is part of the model',
$mathbody$
For the rectangle example,

$$
x>0
$$

and

$$
\frac P2-x>0,
$$

so

$$
0<x<\frac P2.
$$

If degenerate rectangles are allowed as limiting boundary cases, one might consider the closed interval

$$
0\le x\le\frac P2.
$$

The mathematical domain must reflect the physical interpretation.

An algebraically valid stationary point outside the feasible set has no relevance to the original optimisation problem.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s04-visual',
'orientation',
'Optimisation modelling pipeline',
$mathbody$
A reliable optimisation solution separates modelling from calculus.

![Optimisation modelling pipeline](/academic/math-ug-101/m04/optimisation-pipeline.svg)

This separation is valuable because many mistakes occur before the derivative is ever computed.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s05-rectangle',
'worked_example',
'Maximum-area rectangle with fixed perimeter',
$mathbody$
Let a rectangle have perimeter $P$.

Write width $x$ and length

$$
\frac P2-x.
$$

Area is

$$
A(x)=x\left(\frac P2-x\right)
=
\frac P2x-x^2.
$$

Then

$$
A'(x)=\frac P2-2x.
$$

Setting $A'(x)=0$ gives

$$
x=\frac P4.
$$

The corresponding length is also $P/4$.

Thus the optimal rectangle is a square.

Because

$$
A''(x)=-2<0,
$$

the objective is concave down and the stationary point is a maximum.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s06-box',
'worked_example',
'Open-top box optimisation',
$mathbody$
Suppose a square sheet has side length $L$. Squares of side $x$ are removed from each corner and the sides are folded upward.

The box dimensions are

$$
L-2x,\quad L-2x,\quad x.
$$

Hence

$$
V(x)=x(L-2x)^2.
$$

The physical constraints require

$$
0<x<\frac L2.
$$

Differentiate:

$$
V'(x)
=
(L-2x)(L-6x).
$$

The interior candidates are

$$
x=\frac L6
$$

and the boundary-related value $L/2$.

The nondegenerate volume is maximised at

$$
\boxed{x=L/6}.
$$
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s07-cylinder',
'worked_example',
'Material-efficient cylinder',
$mathbody$
Suppose a closed cylinder must have fixed volume

$$
V=\pi r^2h.
$$

Its surface area is

$$
S=2\pi r^2+2\pi rh.
$$

Eliminate $h$:

$$
h=\frac{V}{\pi r^2}.
$$

Then

$$
S(r)=2\pi r^2+\frac{2V}{r},
\qquad r>0.
$$

Differentiating and solving

$$
S'(r)=0
$$

gives

$$
2\pi r^3=V.
$$

Using the volume relation then yields

$$
h=2r.
$$

The optimal closed cylinder has height equal to its diameter.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s08-distance',
'worked_example',
'Minimising distance using squared distance',
$mathbody$
When minimising Euclidean distance,

$$
D=\sqrt{(x-a)^2+(y-b)^2},
$$

it is often easier to minimise

$$
D^2.
$$

Because the square-root function is strictly increasing on nonnegative numbers, $D$ and $D^2$ have the same minimisers.

This transformation removes the radical and often simplifies differentiation substantially.

A good modeller looks for monotone transformations that preserve the optimiser.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s09-revenue',
'worked_example',
'Revenue and profit optimisation',
$mathbody$
Suppose demand is modelled by

$$
p(q)=a-bq,
$$

where $q$ is quantity sold.

Revenue is

$$
R(q)=q\,p(q)=aq-bq^2.
$$

If cost is

$$
C(q)=F+cq,
$$

profit becomes

$$
\Pi(q)=R(q)-C(q).
$$

Then

$$
\Pi'(q)=a-c-2bq.
$$

The stationary production level is

$$
q^*=\frac{a-c}{2b},
$$

provided it lies in the feasible range.

Economic interpretation requires checking whether quantities, prices and constraints remain meaningful.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s11-rates',
'application',
'Optimisation under physical constraints',
$mathbody$
Physical models often impose positivity, capacity, conservation or geometric restrictions.

Examples include:

- minimum material for a container;
- maximum volume;
- shortest path;
- minimum energy;
- maximum concentration under a dose constraint.

Every constraint should be translated into an explicit mathematical condition before optimisation.

Dimensional consistency provides a powerful error check: an area objective must have units of length squared, a volume objective length cubed, and so on.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s12-existence',
'proof',
'When does an optimum exist?',
$mathbody$
A model may have an infimum or supremum without attaining it.

For example,

$$
f(x)=x
$$

on $(0,1)$ has infimum $0$ and supremum $1$, but neither is attained.

If a reduced objective is continuous on a closed bounded feasible interval, the Extreme Value Theorem guarantees existence of both absolute extrema.

Thus domain design is directly connected to existence theory.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s13-boundary',
'worked_example',
'Boundary optima',
$mathbody$
Suppose

$$
P(x)=100x-x^2
$$

but production capacity restricts

$$
0\le x\le20.
$$

The unconstrained stationary point occurs at

$$
x=50,
$$

which is infeasible.

On the feasible interval,

$$
P'(x)=100-2x>0,
$$

so profit increases throughout the allowed range.

The constrained optimum is therefore the boundary point

$$
\boxed{x=20}.
$$

Optimisation under constraints can move the solution away from the unconstrained critical point.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s14-sensitivity',
'application',
'Sensitivity to model parameters',
$mathbody$
Suppose the optimal decision depends on a parameter $\theta$:

$$
x^*=x^*(\theta).
$$

A useful modelling question is not only “what is the optimum?” but also:

> How much does the optimum change when the assumptions change?

For the revenue model,

$$
q^*=\frac{a-c}{2b},
$$

so changes in $a$, $b$ or $c$ alter the recommended production level.

Sensitivity analysis distinguishes a robust optimisation conclusion from one that depends heavily on uncertain parameter values.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s15-numerical',
'application',
'When symbolic optimisation is difficult',
$mathbody$
Not every objective has an algebraically solvable derivative equation.

For example,

$$
f'(x)=0
$$

may be transcendental.

The calculus framework still matters:

1. identify a feasible interval;
2. derive the derivative;
3. locate roots numerically;
4. classify or compare candidates;
5. verify boundary behaviour.

Numerical methods do not replace mathematical structure; they operate within it.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s16-misconceptions',
'misconception',
'Optimisation misconceptions',
$mathbody$
**False:** differentiation is the first step.

Modelling and domain definition come first.

**False:** solving $f'=0$ always gives the optimum.

The root may be infeasible, non-extremal or dominated by a boundary.

**False:** a positive physical variable means the mathematical domain is automatically $(0,\infty)$.

Other constraints may impose upper bounds.

**False:** a numerically larger objective is automatically meaningful.

Units, assumptions and feasibility must be interpreted.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s17-exam',
'application',
'How to present an optimisation solution',
$mathbody$
A strong written solution should include:

1. definition of variables and units;
2. constraint equation;
3. objective function;
4. feasible domain;
5. derivative calculation;
6. candidate analysis;
7. verification of maximum/minimum;
8. final answer in contextual language.

A bare derivative calculation is not a complete modelling solution.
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s18-advanced',
'theory',
'Optimisation and convexity intuition',
$mathbody$
If an objective is convex on an interval, any local minimum is global.

If it is strictly convex, the global minimum is unique.

For twice differentiable one-variable functions, a condition such as

$$
f''(x)>0
$$

throughout an interval establishes strict convexity there.

This gives a deeper reason why some optimisation problems are structurally easy: their geometry rules out competing local minima.
$mathbody$,
180,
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'math-ug-101-l21-s19-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
Applied optimisation combines modelling and calculus.

The derivative generates candidates, but the domain and constraints determine which candidates matter.

Existence theorems explain whether an optimum must occur.

Second derivative or sign analysis provides classification.

Boundary checks and interpretation complete the argument.

The next lesson turns derivatives toward approximation and numerical root finding, where local linear information is used computationally.
$mathbody$,
190,
'draft'
);


-- ------------------------------------------------------------
-- Lesson 22 · rich scholarly sections
-- ------------------------------------------------------------






































-- Lesson 18 teaching intelligence






















-- Lesson 19 teaching intelligence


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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Opening diagnostic',
'diagnostic_question',
'Give only a derivative sign table and ask the learner to reconstruct where the original function increases, decreases and has extrema.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'MVT foundation',
'teaching_strategy',
'Derive monotonicity from the Mean Value Theorem before using sign charts mechanically.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Sign-chart construction',
'teaching_strategy',
'Require domain breaks, derivative zeros and derivative undefined points to appear explicitly on every sign chart.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Stationary misconception',
'misconception',
'Contrast x cubed with a genuine extremum to show that zero derivative alone does not classify a critical point.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Domain segmentation',
'teaching_strategy',
'Use rational functions to train the distinction between derivative critical numbers and points excluded from the original domain.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Reverse reasoning',
'teaching_strategy',
'Show graphs or sign charts of f-prime and ask students to infer properties of f without ever seeing its formula.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Curve synthesis',
'teaching_strategy',
'Combine domain, intercepts, limits, asymptotes and monotonicity before allowing a final sketch.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires proof-level monotonicity reasoning, reliable sign charts, first-derivative classification and integrated curve analysis.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Advanced extension',
'teaching_strategy',
'Discuss nondecreasing versus strictly increasing behaviour when f-prime is nonnegative but may vanish.',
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
  and m.module_key='M04'
  and l.lesson_number=19
),
'Retrieval challenge',
'teaching_strategy',
'Provide an unlabeled rational derivative and require complete interval analysis plus a verbal description of the original graph.',
'draft',
100
);


-- Lesson 20 teaching intelligence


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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Opening diagnostic',
'diagnostic_question',
'Ask the learner to explain the difference between function value, first derivative and second derivative using one motion or geometric scenario.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Slope-of-slope',
'teaching_strategy',
'Frame concavity as monotonicity of f-prime before introducing sign rules for f-double-prime.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Inflection misconception',
'misconception',
'Require a counterexample to the false rule f-double-prime equals zero implies an inflection point.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Concavity sign charts',
'teaching_strategy',
'Construct second-derivative sign charts independently from first-derivative charts before combining them.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Test selection',
'teaching_strategy',
'Give critical points where the second derivative test is conclusive and inconclusive and ask students to choose the appropriate classification method.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Motion interpretation',
'teaching_strategy',
'Use velocity and acceleration to prevent confusion between direction of motion and direction of change in velocity.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Curve synthesis',
'teaching_strategy',
'Require every final graph to be compatible with both first- and second-derivative sign information.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires genuine inflection classification, correct second-derivative-test use, failure diagnosis and integrated derivative profiles.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Advanced extension',
'teaching_strategy',
'Connect positive second derivative to convexity and preview why convex optimisation has strong global guarantees.',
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
  and m.module_key='M04'
  and l.lesson_number=20
),
'Retrieval challenge',
'teaching_strategy',
'Give f-prime and f-double-prime information at several points and ask the learner to reconstruct all possible local geometry.',
'draft',
100
);


-- Lesson 21 teaching intelligence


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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Opening diagnostic',
'diagnostic_question',
'Give a word problem and ask the learner to identify decision variable, parameter, objective, constraint and feasible set before doing calculus.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Model-before-derivative',
'teaching_strategy',
'Do not accept differentiation until the learner has written an objective function and explicit feasible domain.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Units check',
'teaching_strategy',
'Use dimensional consistency after every model construction to detect algebraic mistakes.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Boundary misconception',
'misconception',
'Use a capacity-constrained example where the unconstrained stationary point lies outside the feasible set.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Constraint elimination',
'teaching_strategy',
'Practise reducing two-variable geometric models to one variable before differentiation.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Existence reasoning',
'teaching_strategy',
'Ask whether the feasible set and continuity assumptions guarantee an optimum before candidate calculations.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Sensitivity cue',
'teaching_strategy',
'After finding an optimum, vary one parameter and ask how the solution changes.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires correct modelling, feasible-domain construction, derivative analysis, boundary checks, verification and contextual interpretation.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Advanced extension',
'teaching_strategy',
'Preview convexity as a structural guarantee converting local minima into global minima.',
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
  and m.module_key='M04'
  and l.lesson_number=21
),
'Retrieval challenge',
'teaching_strategy',
'Give a fresh optimisation scenario with redundant information and require the learner to build the model from first principles.',
'draft',
100
);


-- Lesson 22 teaching intelligence























-- ------------------------------------------------------------
-- Lesson 18 · Linearisation, Differentials & Local Approximation
-- ------------------------------------------------------------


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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s01-orientation',
'orientation',
'Differentiability as local linear structure',
$mathbody$
The deepest interpretation of differentiability is not merely “a tangent exists”.

A function $f$ is differentiable at $a$ when its change can be written locally as

$$
f(a+h)-f(a)=f'(a)h+r(h),
$$

where the remainder satisfies

$$
\frac{r(h)}{h}\to0
\qquad(h\to0).
$$

Thus the leading behaviour is linear:

$$
f(a+h)\approx f(a)+f'(a)h.
$$

The derivative is therefore the coefficient of the best first-order linear approximation.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s02-definition',
'theory',
'The linearisation formula',
$mathbody$
The linearisation of $f$ at $a$ is

$$
\boxed{
L(x)=f(a)+f'(a)(x-a)
}.
$$

This is exactly the tangent-line equation at $(a,f(a))$.

For $x$ sufficiently close to $a$,

$$
f(x)\approx L(x).
$$

The approximation is local. Moving far from $a$ can make neglected nonlinear behaviour important.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s03-visual',
'orientation',
'Reading local linearisation geometrically',
$mathbody$
A differentiable curve becomes increasingly similar to its tangent when viewed at sufficiently small scale.

![Local linear approximation](/academic/math-ug-101/m04/local-linearisation-application.svg)

The tangent line is valuable not because it merely touches the curve, but because it captures the first-order response of the function to a small input change.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s04-first-principles',
'derivation',
'From the derivative definition to linear approximation',
$mathbody$
By differentiability,

$$
f'(a)
=
\lim_{h\to0}
\frac{f(a+h)-f(a)}{h}.
$$

Therefore

$$
\frac{f(a+h)-f(a)}{h}
=
f'(a)+\varepsilon(h),
$$

where

$$
\varepsilon(h)\to0.
$$

Multiplying by $h$ gives

$$
f(a+h)
=
f(a)+f'(a)h+h\varepsilon(h).
$$

Since

$$
h\varepsilon(h)=o(h),
$$

the nonlinear remainder is smaller than the linear term relative to the displacement $h$.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s05-sqrt-example',
'worked_example',
'Approximating a square root',
$mathbody$
Approximate

$$
\sqrt{4.1}.
$$

Let

$$
f(x)=\sqrt x
$$

and linearise at $a=4$.

Then

$$
f(4)=2
$$

and

$$
f'(4)=\frac14.
$$

Thus

$$
L(x)=2+\frac14(x-4).
$$

Hence

$$
\sqrt{4.1}
\approx
2+\frac14(0.1)
=
\boxed{2.025}.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s06-cube-root',
'worked_example',
'A less obvious approximation',
$mathbody$
Approximate

$$
\sqrt[3]{8.12}.
$$

Let

$$
f(x)=x^{1/3}
$$

and use $a=8$.

Then

$$
f(8)=2,
$$

and

$$
f'(x)=\frac1{3x^{2/3}},
$$

so

$$
f'(8)=\frac1{12}.
$$

Therefore

$$
\sqrt[3]{8.12}
\approx
2+\frac1{12}(0.12)
=
\boxed{2.01}.
$$

Choosing an expansion point with simple exact values often makes linearisation efficient.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s07-exp-log',
'worked_example',
'Linearising exponential and logarithmic functions',
$mathbody$
For

$$
f(x)=e^x
$$

at $a=0$,

$$
L(x)=1+x.
$$

Hence

$$
e^x\approx1+x
$$

for small $x$.

For

$$
g(x)=\ln x
$$

at $a=1$,

$$
g(1)=0,\qquad g'(1)=1,
$$

so

$$
\ln x\approx x-1
$$

near $x=1$.

These first-order approximations appear throughout applied mathematics.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s08-trig',
'worked_example',
'Small-angle approximation',
$mathbody$
For

$$
f(x)=\sin x,
$$

linearisation at $0$ gives

$$
f(0)=0,
\qquad
f'(0)=1.
$$

Thus

$$
\boxed{\sin x\approx x}
$$

for small $x$ measured in radians.

Similarly,

$$
\cos x
$$

has linearisation

$$
1
$$

at the origin because

$$
\cos0=1,\qquad -\sin0=0.
$$

This also explains why the first nontrivial correction for cosine is second order rather than first order.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s09-differentials',
'theory',
'Differentials and first-order change',
$mathbody$
If

$$
y=f(x),
$$

we define the differential

$$
dy=f'(x)\,dx.
$$

For a small actual input change

$$
\Delta x,
$$

take

$$
dx=\Delta x.
$$

Then

$$
\Delta y
=
f(x+\Delta x)-f(x)
$$

is approximated by

$$
\boxed{
\Delta y\approx dy=f'(x)\Delta x
}.
$$

Differentials are therefore a compact language for first-order change.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s10-error-visual',
'orientation',
'Input uncertainty becomes output uncertainty',
$mathbody$
The derivative controls local sensitivity.

![Differential error propagation](/academic/math-ug-101/m04/error-propagation.svg)

A small uncertainty in $x$ produces approximate output uncertainty

$$
|dy|
=
|f'(x)|\,|dx|.
$$

Large derivative magnitude means strong local amplification of input error.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s11-absolute-error',
'application',
'Absolute error propagation',
$mathbody$
Suppose a measurement $x$ has maximum absolute error

$$
|\Delta x|\le\varepsilon.
$$

Then the first-order propagated error is approximately

$$
|\Delta y|
\approx
|f'(x)|\varepsilon.
$$

For example, if

$$
y=x^2,
$$

then

$$
dy=2x\,dx.
$$

At $x=10$ with $|dx|\le0.01$,

$$
|dy|
\approx
2(10)(0.01)
=
0.2.
$$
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s12-relative-error',
'application',
'Relative and percentage error',
$mathbody$
Relative error compares error with the scale of the quantity.

For

$$
y=x^n,
$$

we have

$$
dy=nx^{n-1}dx.
$$

Dividing by $y=x^n$,

$$
\boxed{
\frac{dy}{y}
=
n\frac{dx}{x}
}.
$$

Thus a small relative error in $x$ is approximately multiplied by $|n|$ in the power $x^n$.

Percentage error follows by multiplying relative error by $100\%$.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s13-sphere',
'worked_example',
'Measurement uncertainty in a sphere',
$mathbody$
A sphere has

$$
V=\frac43\pi r^3.
$$

Therefore

$$
dV=4\pi r^2dr.
$$

Dividing,

$$
\frac{dV}{V}
=
3\frac{dr}{r}.
$$

Hence a radius measurement with approximately $0.5\%$ relative error induces approximately

$$
1.5\%
$$

relative error in the computed volume.

The cubic relationship amplifies uncertainty.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s14-mvt-bound',
'proof',
'From approximation to rigorous change bounds',
$mathbody$
Differentials provide first-order estimates.

The Mean Value Theorem can supply rigorous bounds.

If

$$
|f'(x)|\le M
$$

throughout the interval between $a$ and $x$, then

$$
|f(x)-f(a)|
\le
M|x-a|.
$$

This is not merely an approximation.

It is a genuine inequality.

Thus derivative bounds connect local sensitivity to rigorous global control across a finite interval.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s15-second-order',
'theory',
'Why linearisation error is often quadratic',
$mathbody$
For a sufficiently smooth function, Taylor's theorem later gives

$$
f(a+h)
=
f(a)+f'(a)h
+
\frac12f''(\xi)h^2
$$

for some intermediate $\xi$ under appropriate hypotheses.

Thus after removing the linear part, the leading error is often proportional to

$$
h^2.
$$

This explains why linear approximations improve rapidly as the input moves closer to the expansion point.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s16-conditioning',
'application',
'Derivative as a sensitivity measure',
$mathbody$
Suppose an output is

$$
y=f(x).
$$

The magnitude

$$
|f'(x)|
$$

measures absolute first-order sensitivity.

When relative sensitivity matters, one may examine

$$
\left|
\frac{x f'(x)}{f(x)}
\right|.
$$

This anticipates the idea of a condition number in numerical analysis.

Differentiation therefore provides an early language for studying whether small data perturbations can produce large output changes.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s17-misconceptions',
'misconception',
'Linearisation misconceptions',
$mathbody$
**False:** a tangent line is a good approximation everywhere.

Linearisation is local.

**False:** $dy$ is always exactly equal to $\Delta y$.

Usually,

$$
dy\approx\Delta y.
$$

**False:** small absolute input error always gives small relative output error.

Sensitivity depends on both the derivative and scale.

**False:** differentiability is only a geometric smoothness condition.

Analytically, differentiability means the function admits a first-order linear approximation with a smaller-order remainder.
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'math-ug-101-l18-s18-synthesis',
'orientation',
'Lesson synthesis',
$mathbody$
Differentiability can be expressed as

$$
f(a+h)
=
f(a)+f'(a)h+o(h).
$$

That single statement unifies:

- tangent-line approximation;
- differentials;
- small-change estimates;
- error propagation;
- sensitivity analysis.

The next lesson uses derivative signs to move from local approximation to global monotonicity, critical points and extrema.
$mathbody$,
180,
'draft'
);


-- Lesson 18 teaching intelligence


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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Opening diagnostic',
'diagnostic_question',
'Ask what differentiability means beyond existence of a tangent and whether the learner can explain why a tangent approximates a curve locally.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'First-order structure',
'teaching_strategy',
'Use f(a+h)=f(a)+f-prime(a)h+o(h) as the organising statement connecting derivative, tangent line and approximation.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Expansion-point choice',
'teaching_strategy',
'Train learners to choose nearby points with simple exact function values before building a linear approximation.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Differential misconception',
'misconception',
'Explicitly distinguish the exact change Delta y from the first-order differential dy.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Error propagation',
'teaching_strategy',
'Use measurement examples to convert input uncertainty into output uncertainty through derivative magnitude.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Relative-error reasoning',
'teaching_strategy',
'Require relative as well as absolute error when scale matters, especially for powers and geometric quantities.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Rigorous bound bridge',
'teaching_strategy',
'Contrast differential approximations with Mean Value Theorem bounds so learners distinguish estimates from guaranteed inequalities.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires construction of linearisations, differential error estimates, sensitivity interpretation and explanation of differentiability as local linearity.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Advanced extension',
'teaching_strategy',
'Preview little-o notation and second-order Taylor error as the formal language behind first-order approximation.',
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
  and m.module_key='M04'
  and l.lesson_number=18
),
'Retrieval challenge',
'teaching_strategy',
'Mix square-root, logarithmic, trigonometric and measurement-error tasks without naming the required approximation strategy.',
'draft',
100
);


-- ------------------------------------------------------------
-- Lesson 22 · Related Rates, Growth Models & Elementary Differential Equations
-- ------------------------------------------------------------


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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s01-orientation',
'orientation',
'Derivative equations as models of changing systems',
$mathbody$
A differential equation relates an unknown function to one or more of its derivatives.

In elementary one-variable modelling, the typical form is

$$
\frac{dy}{dt}=F(t,y).
$$

Instead of asking only “what is the derivative?”, we ask:

> Which functions have derivatives satisfying this relationship?

This changes the role of differentiation from analysis of a known function to modelling of an unknown evolving system.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s02-related-rates',
'theory',
'Related rates from linked quantities',
$mathbody$
Suppose several quantities depend on time.

If a geometric or physical constraint links them, differentiating that constraint with respect to time creates a relationship between their rates.

For example, if

$$
x^2+y^2=r^2,
$$

where $r$ is constant, then

$$
2x\frac{dx}{dt}
+
2y\frac{dy}{dt}
=
0.
$$

Thus

$$
\boxed{
\frac{dy}{dt}
=
-\frac{x}{y}\frac{dx}{dt}
}.
$$

The chain rule is the central mechanism.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s03-visual-related',
'orientation',
'Related-rates dependency chain',
$mathbody$
In a related-rates problem, quantities are linked by a constraint while each varies with time.

![Related rates chain](/academic/math-ug-101/m04/related-rates-chain.svg)

The safest method is to write the constraint first and differentiate second.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s04-related-worked',
'worked_example',
'Expanding circle',
$mathbody$
For a circle,

$$
A=\pi r^2.
$$

Differentiate with respect to time:

$$
\frac{dA}{dt}
=
2\pi r\frac{dr}{dt}.
$$

If

$$
r=5
$$

and

$$
\frac{dr}{dt}=2,
$$

then

$$
\frac{dA}{dt}
=
2\pi(5)(2)
=
\boxed{20\pi}.
$$

The area rate depends on both the current radius and the radius growth rate.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s05-ladder',
'worked_example',
'Sliding ladder',
$mathbody$
A ladder of fixed length $L$ satisfies

$$
x^2+y^2=L^2,
$$

where $x$ is the distance of the foot from the wall and $y$ is the height of the top.

Differentiate:

$$
2x\frac{dx}{dt}
+
2y\frac{dy}{dt}
=
0.
$$

Hence

$$
\frac{dy}{dt}
=
-\frac{x}{y}\frac{dx}{dt}.
$$

If the foot moves away from the wall, then $dx/dt>0$, so $dy/dt<0$: the top slides downward.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s06-units',
'application',
'Units as a modelling check',
$mathbody$
Rates carry units.

If $r$ is measured in metres and $t$ in seconds, then

$$
\frac{dr}{dt}
$$

has units metres per second.

For

$$
A=\pi r^2,
$$

the derivative

$$
\frac{dA}{dt}
=
2\pi r\frac{dr}{dt}
$$

has units

$$
(\text{metres})(\text{metres/second})
=
\text{metres}^2/\text{second}.
$$

Dimensional consistency is one of the fastest ways to detect modelling errors.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s07-growth-law',
'theory',
'Proportional growth and decay',
$mathbody$
A fundamental differential equation is

$$
\frac{dP}{dt}=kP.
$$

It states that the instantaneous rate of change is proportional to the current amount.

If

$$
k>0,
$$

the model describes exponential growth.

If

$$
k<0,
$$

it describes exponential decay.

The solution family is

$$
\boxed{
P(t)=Ce^{kt}
}.
$$

An initial condition determines $C$.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s08-derive-growth',
'derivation',
'Solving the exponential growth equation',
$mathbody$
Starting from

$$
\frac{dP}{dt}=kP,
$$

assume $P>0$ and separate variables:

$$
\frac{dP}{P}=k\,dt.
$$

Integrate:

$$
\ln P=kt+C_1.
$$

Exponentiating,

$$
P=C e^{kt}.
$$

If

$$
P(0)=P_0,
$$

then

$$
C=P_0.
$$

Thus

$$
\boxed{
P(t)=P_0e^{kt}
}.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s10-doubling',
'worked_example',
'Doubling time',
$mathbody$
For exponential growth,

$$
P(t)=P_0e^{kt},
\qquad k>0.
$$

The doubling time $T_2$ satisfies

$$
2P_0=P_0e^{kT_2}.
$$

Therefore

$$
2=e^{kT_2},
$$

so

$$
\boxed{
T_2=\frac{\ln2}{k}
}.
$$

Doubling time depends only on the growth constant, not on the initial population.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s11-half-life',
'worked_example',
'Half-life',
$mathbody$
For exponential decay,

$$
N(t)=N_0e^{-kt},
\qquad k>0.
$$

The half-life $T_{1/2}$ satisfies

$$
\frac{N_0}{2}
=
N_0e^{-kT_{1/2}}.
$$

Hence

$$
\boxed{
T_{1/2}
=
\frac{\ln2}{k}
}.
$$

The same logarithmic structure appears in both doubling and halving because both involve fixed multiplicative changes.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s12-separable',
'theory',
'Elementary separable differential equations',
$mathbody$
A first-order differential equation is separable when it can be rearranged into the form

$$
g(y)\,dy
=
h(x)\,dx.
$$

Integrating gives

$$
\int g(y)\,dy
=
\int h(x)\,dx.
$$

One then solves, explicitly or implicitly, for $y$.

Separation is an algebraic strategy applied before integration; not every first-order differential equation is separable.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s13-separable-example',
'worked_example',
'Solving a separable equation',
$mathbody$
Solve

$$
\frac{dy}{dx}=xy.
$$

Assuming $y\ne0$,

$$
\frac{dy}{y}=x\,dx.
$$

Integrate:

$$
\ln|y|
=
\frac{x^2}{2}+C.
$$

Hence

$$
\boxed{
y=C e^{x^2/2}
}.
$$

The constant solution

$$
y=0
$$

should also be checked separately because division by $y$ excluded it during the algebra.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s14-initial-values',
'theory',
'Initial-value problems',
$mathbody$
A differential equation usually generates a family of solutions containing one or more arbitrary constants.

An initial condition such as

$$
y(t_0)=y_0
$$

selects a particular member of that family.

For

$$
y'=ky,
$$

the general solution is

$$
y=Ce^{kt}.
$$

Applying

$$
y(0)=y_0
$$

gives

$$
C=y_0.
$$

The pair consisting of a differential equation and initial data is called an initial-value problem.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s15-equilibria',
'theory',
'Equilibrium solutions',
$mathbody$
For an autonomous equation

$$
y'=F(y),
$$

an equilibrium is a constant solution

$$
y(t)=y^*
$$

satisfying

$$
F(y^*)=0.
$$

At equilibrium, the instantaneous rate of change vanishes.

But an equilibrium can be stable or unstable depending on the sign of $F(y)$ on either side.

Derivative equations therefore encode qualitative dynamics even before an explicit solution is found.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s16-phase-line',
'application',
'Phase-line reasoning',
$mathbody$
Consider

$$
y'=y(1-y).
$$

Equilibria occur at

$$
y=0,\qquad y=1.
$$

For

$$
0<y<1,
$$

we have $y'>0$, so solutions increase.

For

$$
y>1,
$$

we have $y'<0$, so solutions decrease.

Thus trajectories are pushed toward $y=1$ from both sides.

![Elementary phase line](/academic/math-ug-101/m04/equilibrium-phase-line.svg)

This is the qualitative core of logistic-type growth.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s17-model-assumptions',
'application',
'Model assumptions and limitations',
$mathbody$
Exponential growth assumes the per-capita growth rate remains constant:

$$
\frac{1}{P}\frac{dP}{dt}=k.
$$

Real populations may face resource limitation, changing environment, competition or intervention.

Radioactive decay may fit the proportional model extremely well, while biological populations often do not over long periods.

A differential equation is a model, not a law automatically valid in every context.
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s18-misconceptions',
'misconception',
'Related-rates and ODE misconceptions',
$mathbody$
**False:** substitute numerical values before differentiating a related-rates constraint.

Doing so can destroy the changing-variable structure.

**False:** $y'=ky$ means $y$ changes by the same absolute amount each unit time.

It changes at a rate proportional to its current size.

**False:** every differential equation can be solved by separation.

Separability is a structural property.

**False:** dividing by $y$ is harmless.

It may discard the equilibrium solution $y=0$.

**False:** an explicit solution is always required to understand dynamics.

Equilibria and sign analysis can reveal substantial qualitative behaviour.
$mathbody$,
180,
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'math-ug-101-l22-s19-synthesis',
'orientation',
'M04 synthesis and transition to integration',
$mathbody$
M04 has used differentiation as a tool for:

- local approximation;
- monotonicity and extrema;
- concavity and inflection;
- optimisation;
- related rates;
- dynamic growth and decay models;
- elementary differential equations.

The derivative now serves three roles:

$$
\text{local sensitivity},
\qquad
\text{global shape information},
\qquad
\text{dynamic law}.
$$

The next module develops integration, accumulation and the Fundamental Theorem of Calculus, providing the inverse perspective to differentiation.
$mathbody$,
190,
'draft'
);


-- Lesson 22 teaching intelligence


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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Opening diagnostic',
'diagnostic_question',
'Present a related-rates diagram, an exponential-growth statement and a differential equation and ask what the derivative represents in each.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Constraint-first related rates',
'teaching_strategy',
'Require the geometric or physical constraint to be written symbolically before differentiating with respect to time.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Chain-rule discipline',
'teaching_strategy',
'Mark every time-dependent quantity explicitly during related-rates differentiation to prevent missing derivative factors.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Units audit',
'teaching_strategy',
'Require units on all rates and use dimensional consistency to check the final equation.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Growth-law interpretation',
'teaching_strategy',
'Teach y-prime equals ky as a constant proportional growth-rate statement rather than a formula to memorise.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Separation caution',
'misconception',
'When dividing by the dependent variable, explicitly check whether an equilibrium solution was excluded.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Initial-condition strategy',
'teaching_strategy',
'Separate solving the differential equation from applying the initial condition so the role of the arbitrary constant remains clear.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Equilibrium reasoning',
'teaching_strategy',
'Use sign charts for autonomous differential equations to analyse direction of motion without requiring explicit solutions.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires correct related-rates setup, exponential model derivation, separable ODE solution, initial-condition use and qualitative equilibrium analysis.',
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
  and m.module_key='M04'
  and l.lesson_number=22
),
'Advanced extension',
'teaching_strategy',
'Preview logistic growth and stability language while keeping the core analysis within one-dimensional autonomous equations.',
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
    and m.module_key='M04'
    and l.lesson_number between 18 and 22;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 18 and 22;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 18 and 22;

  if v_lessons<>5 then
    raise exception 'MATH M04 expected 5 lessons, found %',v_lessons;
  end if;

  if v_sections<>90 then
    raise exception 'MATH M04 expected 90 sections, found %',v_sections;
  end if;

  if v_ti<>50 then
    raise exception 'MATH M04 expected 50 TI records, found %',v_ti;
  end if;

  if exists (
    select 1
    from (
      select l.lesson_number,count(s.id) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      join public.academic_courses c on c.id=m.course_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where c.code='MATH-UG-101'
        and m.module_key='M04'
        and l.lesson_number between 18 and 22
      group by l.lesson_number
    ) q
    where q.n<>18
  ) then
    raise exception 'MATH M04 section distribution is not 18 per lesson';
  end if;

  if exists (
    select 1
    from (
      select l.lesson_number,count(ti.id) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      join public.academic_courses c on c.id=m.course_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where c.code='MATH-UG-101'
        and m.module_key='M04'
        and l.lesson_number between 18 and 22
      group by l.lesson_number
    ) q
    where q.n<>10
  ) then
    raise exception 'MATH M04 TI distribution is not 10 per lesson';
  end if;

  if exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    where c.code='MATH-UG-101'
      and m.module_key='M04'
      and l.lifecycle_status<>'draft'
  ) then
    raise exception 'MATH M04 lesson lifecycle must remain draft';
  end if;
end;
$verify$;

commit;