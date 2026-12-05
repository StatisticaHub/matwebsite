-- ============================================================
-- MATH-UG-101
-- M03 · Differentiation: Definition, Rules & Theorems
-- Lesson 12 · Derivative as a Limit & Local Linear Change
--
-- 16 scholarly sections
-- 10 teaching-intelligence records
-- 3 teaching visuals
--
-- Lifecycle remains draft.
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
    and m.module_key='M03'
    and l.lesson_number=12
    and l.slug='math-ug-101-l12'
    and l.title='Derivative as a Limit & Local Linear Change';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M03 L12 identity gate failed: found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=12;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=12;

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M03 L12 requires empty scholarly shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=220,
    rigor_level=4,
    tutor_focus='Develop the derivative directly from the limit of average rates of change. Connect secant slopes, tangent slopes, instantaneous rate, differentiability and local linear approximation before introducing derivative rules.',
    student_focus='Construct derivatives from first principles, interpret derivative notation and units, distinguish average from instantaneous change, and use the derivative as a local linear model.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'orientation','orientation','Differentiation begins with change',
$mathbody$
Differential calculus asks how rapidly one quantity changes in response to another.

For two distinct points $x=a$ and $x=a+h$, the average rate of change is

$$
\frac{f(a+h)-f(a)}{h}.
$$

The derivative arises when the interval of comparison shrinks toward zero.

Thus differentiation is fundamentally a limit process.

![Difference quotient anatomy](/academic/math-ug-101/m03/difference-quotient.svg)

The derivative is not initially a formula to memorise; it is a precise mathematical description of local change.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already be able to:

- calculate slopes of lines;
- manipulate function notation;
- simplify algebraic expressions;
- evaluate finite limits;
- factor polynomial differences;
- interpret units and rates.

Diagnostic prompts:

1. What is the slope between $(x_1,y_1)$ and $(x_2,y_2)$?
2. Expand $(a+h)^2$.
3. Factor $x^2-a^2$.
4. What does
   $$
   \lim_{h\to0}
   $$
   mean?
5. Why can we not simply substitute $h=0$ into a difference quotient before simplifying?
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'average-rate','theory','Average rate of change',
$mathbody$
For a function $f$, the average rate of change from $x=a$ to $x=b$ is

$$
\frac{f(b)-f(a)}{b-a}.
$$

Geometrically, this is the slope of the secant line through

$$
(a,f(a))
$$

and

$$
(b,f(b)).
$$

If $x$ represents time and $f(x)$ represents position, this quotient has units of position per unit time and represents average velocity.

Average change compares two distinct points.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'secant-to-tangent','theory','From secant lines to tangent lines',
$mathbody$
Fix the point

$$
(a,f(a)).
$$

Choose a nearby point

$$
(a+h,f(a+h)).
$$

The secant slope is

$$
\frac{f(a+h)-f(a)}{h}.
$$

As

$$
h\to0,
$$

the second point approaches the first.

If the secant slopes approach a finite limit, that limit is the slope of the tangent line.

![Secant to tangent](/academic/math-ug-101/m03/secant-to-tangent.svg)
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'derivative-definition','theory','Derivative at a point',
$mathbody$
The derivative of $f$ at $a$ is defined by

$$
f'(a)
=
\lim_{h\to0}
\frac{f(a+h)-f(a)}{h},
$$

provided this limit exists finitely.

Equivalently,

$$
f'(a)
=
\lim_{x\to a}
\frac{f(x)-f(a)}{x-a}.
$$

These two formulations describe the same limiting process.

The derivative measures the first-order response of the output to an infinitesimal change in the input.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'first-principles-square','worked_example','First-principles derivative of x²',
$mathbody$
Let

$$
f(x)=x^2.
$$

Then

$$
f'(a)
=
\lim_{h\to0}
\frac{(a+h)^2-a^2}{h}.
$$

Expand:

$$
(a+h)^2-a^2
=
2ah+h^2.
$$

Therefore

$$
f'(a)
=
\lim_{h\to0}
\frac{2ah+h^2}{h}.
$$

For $h\ne0$,

$$
=
\lim_{h\to0}(2a+h).
$$

Hence

$$
f'(a)=2a.
$$
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'derivative-function','theory','From derivative at a point to derivative function',
$mathbody$
If $f'(a)$ exists for many values of $a$, we may replace the fixed point $a$ by a variable $x$.

This produces the derivative function

$$
f'(x).
$$

For

$$
f(x)=x^2,
$$

the first-principles calculation gives

$$
f'(x)=2x.
$$

The original function gives output values.

The derivative function gives local rates of change of those outputs.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'notation','theory','Derivative notation',
$mathbody$
Several notations are commonly used:

$$
f'(x),
$$

$$
y',
$$

$$
\frac{dy}{dx},
$$

and

$$
D_xf.
$$

At a particular point,

$$
f'(a)
$$

or

$$
\left.\frac{dy}{dx}\right|_{x=a}
$$

denotes the derivative value.

Leibniz notation

$$
\frac{dy}{dx}
$$

is especially useful when tracking dependent variables and later in implicit differentiation and differential equations.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'instantaneous-rate','application','Instantaneous rate of change',
$mathbody$
Suppose position is

$$
s(t)=t^2+3t.
$$

Average velocity over an interval is

$$
\frac{s(t+h)-s(t)}{h}.
$$

Instantaneous velocity is

$$
s'(t).
$$

From first principles,

$$
s'(t)=2t+3.
$$

At

$$
t=4,
$$

the instantaneous velocity is

$$
s'(4)=11.
$$

If $s$ is measured in metres and $t$ in seconds, then the derivative has units

$$
\text{metres per second}.
$$
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'tangent-line','worked_example','Equation of the tangent line',
$mathbody$
Let

$$
f(x)=x^2
$$

and consider

$$
x=3.
$$

We have

$$
f(3)=9
$$

and

$$
f'(3)=6.
$$

The tangent line passes through

$$
(3,9)
$$

with slope $6$.

Using point-slope form,

$$
y-9=6(x-3).
$$

Therefore

$$
y=6x-9.
$$

The derivative determines the slope; the original function determines the point.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'differentiability','theory','Differentiability at a point',
$mathbody$
A function is **differentiable at $a$** if

$$
f'(a)
$$

exists as a finite real number.

This means the difference quotient

$$
\frac{f(a+h)-f(a)}{h}
$$

approaches one finite value as

$$
h\to0.
$$

Differentiability is stronger than merely having nearby function values.

Corners, cusps, vertical tangents and discontinuities can all interfere with derivative existence.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'absolute-value-corner','worked_example','Why |x| is not differentiable at 0',
$mathbody$
Consider

$$
f(x)=|x|.
$$

At $0$, the difference quotient is

$$
\frac{|h|-0}{h}
=
\frac{|h|}{h}.
$$

If

$$
h>0,
$$

this equals $1$.

If

$$
h<0,
$$

this equals $-1$.

Therefore

$$
\lim_{h\to0^-}\frac{|h|}{h}=-1
$$

while

$$
\lim_{h\to0^+}\frac{|h|}{h}=1.
$$

The one-sided derivative limits disagree, so

$$
f'(0)
$$

does not exist.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'differentiability-continuity','proof','Differentiability implies continuity',
$mathbody$
If $f$ is differentiable at $a$, then $f$ is continuous at $a$.

Write

$$
f(x)-f(a)
=
\frac{f(x)-f(a)}{x-a}(x-a)
$$

for $x\ne a$.

As

$$
x\to a,
$$

differentiability gives

$$
\frac{f(x)-f(a)}{x-a}\to f'(a),
$$

while

$$
x-a\to0.
$$

Therefore

$$
f(x)-f(a)\to0,
$$

so

$$
f(x)\to f(a).
$$

Hence differentiability implies continuity.

The converse is false.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'local-linearisation','theory','Derivative as local linear approximation',
$mathbody$
If $f$ is differentiable at $a$, then for small $h$,

$$
f(a+h)
\approx
f(a)+f'(a)h.
$$

The expression

$$
L(x)
=
f(a)+f'(a)(x-a)
$$

is the local linear approximation of $f$ near $a$.

![Local linearisation](/academic/math-ug-101/m03/local-linearisation.svg)

This viewpoint is deeper than “derivative equals slope”.

Differentiability means the function becomes increasingly well approximated by a linear function at sufficiently small scales.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** The derivative is the slope between two separate points.

That is an average rate; the derivative is the limiting slope as the points merge.

**Incorrect:** We may substitute $h=0$ immediately into the difference quotient.

The quotient is generally undefined at $h=0$ before simplification.

**Incorrect:** A continuous function is automatically differentiable.

The function $|x|$ is continuous at $0$ but not differentiable there.

**Incorrect:** The derivative has the same units as the original function.

Derivative units are output units divided by input units.

**Incorrect:** A tangent line must intersect the curve only once.

Tangency is defined locally through derivative agreement, not global intersection count.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
The derivative is defined by

$$
f'(a)
=
\lim_{h\to0}
\frac{f(a+h)-f(a)}{h}.
$$

It unifies several interpretations:

- tangent slope;
- instantaneous rate of change;
- sensitivity of output to input;
- local linear response.

Differentiability is a limit property and implies continuity.

The next lesson develops derivative rules from this structure so that differentiation can be performed efficiently without returning to the full limit definition every time.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Opening diagnostic','diagnostic_question',
'Ask the learner to distinguish slope between two points from slope at one point. Follow with a difference quotient and ask what happens as h tends to zero.',
'draft',10),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Average-versus-instantaneous','misconception',
'Explicitly separate average rate from instantaneous rate. Require the learner to identify which quantity uses a finite interval and which requires a limit.',
'draft',20),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'First-principles discipline','teaching_strategy',
'For first-principles problems, use a fixed sequence: construct f(a+h), subtract f(a), divide by h, simplify for h nonzero, then take the limit.',
'draft',30),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Geometric strategy','teaching_strategy',
'Use the secant-to-tangent visual before symbolic manipulation. Ask what changes geometrically when h becomes smaller and why a limiting slope is needed.',
'draft',40),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Units strategy','teaching_strategy',
'Whenever the derivative appears in an applied setting, require explicit output-units divided by input-units. Use this to connect symbolic differentiation with interpretation.',
'draft',50),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Non-differentiability diagnosis','teaching_strategy',
'When a derivative fails, classify the mechanism: left-right slope disagreement, unbounded slope, discontinuity or oscillatory difference quotient.',
'draft',60),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Continuity connection','teaching_strategy',
'Emphasise the direction differentiable implies continuous. Immediately provide |x| as a counterexample to the converse.',
'draft',70),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Mastery criterion','teaching_strategy',
'Mastery requires construction of the derivative from first principles, correct tangent-line interpretation, unit interpretation, diagnosis of derivative failure and explanation of local linear approximation.',
'draft',80),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Advanced extension','teaching_strategy',
'For advanced learners, express differentiability as f(a+h)=f(a)+f''(a)h+o(h) conceptually, while clarifying that the formal little-o notation will be revisited later.',
'draft',90),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=12),
'Retrieval sequence','teaching_strategy',
'Finish with one first-principles polynomial derivative, one tangent-line problem, one units interpretation and one continuity-versus-differentiability classification task without method labels.',
'draft',100);

do $verify$
declare
  v_sections integer;
  v_ti integer;
begin
  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=12;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=12;

  if v_sections<>16 then
    raise exception 'MATH M03 L12 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M03 L12 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
