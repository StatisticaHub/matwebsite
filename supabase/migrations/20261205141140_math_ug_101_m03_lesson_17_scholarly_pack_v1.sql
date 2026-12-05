-- ============================================================
-- MATH-UG-101
-- M03 · Differentiation: Definition, Rules & Theorems
-- Lesson 17 · Rolle's Theorem, Mean Value Theorem & Consequences
-- ============================================================

begin;

do $identity$
declare
  v_count integer;
  v_sections integer;
  v_ti integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=17
    and l.slug='math-ug-101-l17'
    and l.title='Rolle''s Theorem, Mean Value Theorem & Consequences';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M03 L17 identity gate failed: found %',v_count;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=17;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=17;

  if v_sections<>0 or v_ti<>0 then
    raise exception 'MATH M03 L17 requires empty shell. sections=%, TI=%',v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=245,
    rigor_level=5,
    tutor_focus='Develop Rolle''s Theorem and the Mean Value Theorem with explicit hypothesis checking, geometric interpretation and proof architecture. Use MVT to derive constancy, monotonicity and quantitative change bounds.',
    student_focus='State, prove and apply Rolle''s Theorem and the Mean Value Theorem, verify hypotheses carefully, locate guaranteed points and derive consequences from derivative information.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M03'
  and l.lesson_number=17;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'orientation','orientation','From local derivatives to global conclusions',
$mathbody$
A derivative is local information.

It describes how a function changes near a point.

The Mean Value Theorem connects this local information to finite changes across an entire interval.

It establishes that, under suitable hypotheses, somewhere inside the interval the instantaneous rate of change equals the average rate of change across the endpoints.

This theorem is one of the central bridges between local and global calculus.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already understand:

- continuity on closed intervals;
- differentiability on open intervals;
- secant and tangent slopes;
- derivative computation;
- theorem hypotheses and conclusions.

Diagnostic prompts:

1. What is the average slope from $a$ to $b$?
2. Does differentiability imply continuity?
3. Can a continuous function fail to be differentiable?
4. Why might a theorem require continuity on $[a,b]$ but differentiability only on $(a,b)$?
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'rolles-statement','theory','Rolle''s Theorem',
$mathbody$
Suppose $f$ satisfies:

1. $f$ is continuous on
   $$
   [a,b];
   $$
2. $f$ is differentiable on
   $$
   (a,b);
   $$
3.
   $$
   f(a)=f(b).
   $$

Then there exists at least one

$$
c\in(a,b)
$$

such that

$$
\boxed{
f'(c)=0
}.
$$

![Rolle's Theorem](/academic/math-ug-101/m03/rolles-theorem.svg)

The theorem guarantees an interior horizontal tangent.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'rolles-proof','proof','Proof architecture for Rolle''s Theorem',
$mathbody$
Because $f$ is continuous on the closed bounded interval

$$
[a,b],
$$

the Extreme Value Theorem guarantees that $f$ attains an absolute maximum and an absolute minimum.

If both extrema have the same value, then $f$ is constant and

$$
f'(x)=0
$$

throughout $(a,b)$.

Otherwise, at least one nontrivial extremum occurs at an interior point

$$
c\in(a,b),
$$

because the endpoint values are equal.

At an interior local extremum where $f$ is differentiable, Fermat's stationary-point result gives

$$
f'(c)=0.
$$

Thus the required point exists.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'rolles-example','worked_example','Applying Rolle''s Theorem',
$mathbody$
Let

$$
f(x)=x^2-4x+3
$$

on

$$
[1,3].
$$

The function is a polynomial, so it is continuous on $[1,3]$ and differentiable on $(1,3)$.

Also,

$$
f(1)=0
$$

and

$$
f(3)=0.
$$

Therefore Rolle's Theorem applies.

Now

$$
f'(x)=2x-4.
$$

Set

$$
f'(c)=0:
$$

$$
2c-4=0.
$$

Hence

$$
\boxed{c=2}.
$$
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'mvt-statement','theory','Mean Value Theorem',
$mathbody$
Suppose $f$ is:

- continuous on
  $$
  [a,b],
  $$
- differentiable on
  $$
  (a,b).
  $$

Then there exists at least one

$$
c\in(a,b)
$$

such that

$$
\boxed{
f'(c)
=
\frac{f(b)-f(a)}{b-a}
}.
$$

![Mean Value Theorem](/academic/math-ug-101/m03/mean-value-theorem.svg)

Thus some tangent line is parallel to the secant line joining the endpoints.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'mvt-from-rolle','proof','Deriving the Mean Value Theorem from Rolle''s Theorem',
$mathbody$
Define the secant line through the endpoint values:

$$
L(x)
=
f(a)
+
\frac{f(b)-f(a)}{b-a}(x-a).
$$

Now define

$$
g(x)=f(x)-L(x).
$$

Then

$$
g(a)=0
$$

and

$$
g(b)=0.
$$

Because $f$ and $L$ satisfy the required continuity and differentiability conditions, so does $g$.

Rolle's Theorem therefore gives some

$$
c\in(a,b)
$$

with

$$
g'(c)=0.
$$

But

$$
g'(c)
=
f'(c)
-
\frac{f(b)-f(a)}{b-a}.
$$

Hence

$$
\boxed{
f'(c)
=
\frac{f(b)-f(a)}{b-a}
}.
$$
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'mvt-example','worked_example','Locating the Mean Value Theorem point',
$mathbody$
Let

$$
f(x)=x^2
$$

on

$$
[1,4].
$$

The average slope is

$$
\frac{f(4)-f(1)}{4-1}
=
\frac{16-1}{3}
=
5.
$$

Since

$$
f'(x)=2x,
$$

the Mean Value Theorem guarantees a point $c$ satisfying

$$
2c=5.
$$

Thus

$$
\boxed{
c=\frac52
}.
$$

Since

$$
\frac52\in(1,4),
$$

the theorem's guaranteed point has been located.
$mathbody$,80,'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'hypothesis-checking','application','Checking hypotheses before applying the theorem',
$mathbody$
The Mean Value Theorem is conditional.

Before using it, verify:

1. continuity on
   $$
   [a,b];
   $$
2. differentiability on
   $$
   (a,b).
   $$

For example,

$$
f(x)=|x|
$$

is continuous on

$$
[-1,1]
$$

but is not differentiable at

$$
x=0.
$$

Therefore the Mean Value Theorem does not apply on the whole interval.

The fact that a desired conclusion might still appear plausible does not permit us to ignore the hypotheses.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'constant-derivative-zero','proof','If the derivative is zero, the function is constant',
$mathbody$
Suppose

$$
f'(x)=0
$$

for every

$$
x\in(a,b).
$$

Take any two points

$$
x_1<x_2
$$

inside the interval.

By the Mean Value Theorem, there exists

$$
c\in(x_1,x_2)
$$

such that

$$
\frac{f(x_2)-f(x_1)}{x_2-x_1}
=
f'(c).
$$

Since

$$
f'(c)=0,
$$

we obtain

$$
f(x_2)-f(x_1)=0.
$$

Hence

$$
f(x_2)=f(x_1).
$$

Because the two points were arbitrary,

$$
\boxed{f\text{ is constant}.}
$$
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'monotonicity','proof','Derivative sign and monotonicity',
$mathbody$
Suppose

$$
f'(x)>0
$$

throughout an interval.

Take

$$
x_1<x_2.
$$

By the Mean Value Theorem,

$$
f(x_2)-f(x_1)
=
f'(c)(x_2-x_1)
$$

for some

$$
c\in(x_1,x_2).
$$

Since

$$
f'(c)>0
$$

and

$$
x_2-x_1>0,
$$

we have

$$
f(x_2)-f(x_1)>0.
$$

Therefore

$$
f(x_2)>f(x_1).
$$

Hence

$$
\boxed{
f'>0
\Longrightarrow
f\text{ is strictly increasing}.
}
$$

Similarly,

$$
f'<0
$$

implies strict decrease.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'derivative-bound','proof','Bounding finite change using a derivative bound',
$mathbody$
Suppose

$$
|f'(x)|\le M
$$

throughout an interval containing $x_1$ and $x_2$.

By the Mean Value Theorem,

$$
f(x_2)-f(x_1)
=
f'(c)(x_2-x_1)
$$

for some intermediate point $c$.

Taking absolute values,

$$
|f(x_2)-f(x_1)|
=
|f'(c)|\,|x_2-x_1|.
$$

Since

$$
|f'(c)|\le M,
$$

we obtain

$$
\boxed{
|f(x_2)-f(x_1)|
\le
M|x_2-x_1|
}.
$$

![Consequences of the Mean Value Theorem](/academic/math-ug-101/m03/mvt-consequences.svg)

This converts a bound on local slope into a bound on global change.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'error-bound-example','worked_example','Using MVT for an approximation bound',
$mathbody$
Suppose

$$
f(x)=\sqrt{x}
$$

and we compare

$$
\sqrt{4.1}
$$

with

$$
2.
$$

Since

$$
f'(x)=\frac1{2\sqrt{x}},
$$

on the interval

$$
[4,4.1]
$$

we have

$$
|f'(x)|
\le
\frac14.
$$

Therefore the derivative-bound consequence of the Mean Value Theorem gives

$$
|\sqrt{4.1}-2|
\le
\frac14(0.1).
$$

Hence

$$
\boxed{
|\sqrt{4.1}-2|
\le
0.025
}.
$$

The theorem provides a rigorous error bound without requiring exact evaluation of the square root.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'uniqueness-consequence','application','Derivative information and uniqueness',
$mathbody$
The Mean Value Theorem can prove uniqueness.

Suppose two differentiable functions satisfy

$$
f'(x)=g'(x)
$$

throughout an interval.

Define

$$
h(x)=f(x)-g(x).
$$

Then

$$
h'(x)=0.
$$

By the zero-derivative consequence of the Mean Value Theorem,

$$
h(x)=C
$$

for some constant $C$.

Therefore

$$
\boxed{
f(x)=g(x)+C
}.
$$

This result underlies the statement that antiderivatives of the same function differ only by a constant.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** continuity alone is enough for the Mean Value Theorem.

Differentiability on the open interval is also required.

**Incorrect:** the theorem tells us exactly which point $c$ works.

It guarantees existence. There may be one, several or many possible values.

**Incorrect:** Rolle's Theorem and the Mean Value Theorem are unrelated.

Rolle's Theorem is a special case and is used directly in the standard proof of the Mean Value Theorem.

**Incorrect:** if $f'(x)>0$ at one point, then $f$ is increasing on the whole interval.

Monotonicity requires information about the derivative throughout the interval.

**Incorrect:** a theorem hypothesis is merely a technical formality.

Each assumption controls behaviour needed for the conclusion and cannot be discarded without analysis.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'synthesis','orientation','M03 synthesis and transition',
$mathbody$
Module M03 began with the derivative as a limit and developed a complete structural toolkit:

- derivative from the difference quotient;
- constant, sum, power, product and quotient rules;
- chain rule;
- inverse, implicit and logarithmic differentiation;
- trigonometric, exponential and logarithmic derivatives;
- Rolle's Theorem;
- Mean Value Theorem and its consequences.

The central conceptual progression is

$$
\text{limit}
\longrightarrow
\text{derivative}
\longrightarrow
\text{rules}
\longrightarrow
\text{theorems}
\longrightarrow
\text{global behaviour}.
$$

The next module, Applications of Differentiation, uses this machinery to analyse extrema, monotonicity, concavity, optimisation and curve behaviour.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Opening diagnostic','diagnostic_question',
'Give students a candidate function and interval and ask them to decide, before calculation, whether Rolle''s Theorem or the Mean Value Theorem applies and which hypotheses must be checked.',
'draft',10
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Hypothesis discipline','teaching_strategy',
'Require theorem solutions to begin with an explicit continuity and differentiability check. Do not allow students to jump directly to solving for c.',
'draft',20
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Existence misconception','misconception',
'Emphasise that the theorem guarantees existence of at least one point but does not imply uniqueness or provide the point automatically.',
'draft',30
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Secant-tangent strategy','teaching_strategy',
'Use diagrams to connect the endpoint secant slope with the guaranteed parallel tangent. Ask learners to identify both slopes numerically before solving for c.',
'draft',40
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Proof architecture','teaching_strategy',
'Teach the MVT proof as a construction: subtract the secant line so that the new function has equal endpoint values, then invoke Rolle''s Theorem.',
'draft',50
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Consequences strategy','teaching_strategy',
'After proving the theorem, immediately use it to establish constant-function, monotonicity and derivative-bound results so students see the theorem as a reusable engine rather than an isolated fact.',
'draft',60
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Quantitative bound strategy','teaching_strategy',
'Use |f(b)-f(a)| less than or equal to M|b-a| to introduce rigorous approximation and sensitivity bounds. Make students identify a valid bound M before substituting values.',
'draft',70
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Mastery criterion','teaching_strategy',
'Mastery requires accurate theorem statements, explicit hypothesis verification, proof-level understanding of MVT from Rolle''s Theorem, computation of guaranteed points, and derivation of global consequences.',
'draft',80
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Advanced extension','teaching_strategy',
'For advanced learners, connect the derivative bound consequence to Lipschitz continuity and explain how the Mean Value Theorem establishes stability estimates in analysis.',
'draft',90
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=17),
'Retrieval sequence','teaching_strategy',
'Finish with mixed tasks: identify whether a theorem applies, locate c, prove a function is constant, prove monotonicity, and derive a numerical change bound from a derivative estimate.',
'draft',100
);

do $verify$
declare
  v_sections integer;
  v_ti integer;
begin
  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=17;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=17;

  if v_sections<>16 then
    raise exception 'MATH M03 L17 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M03 L17 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
