-- ============================================================
-- MATH-UG-101
-- M02 · Limits & Continuity
-- Lesson 8 · One-Sided, Infinite Limits & Asymptotic Behaviour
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
    and m.module_key='M02'
    and l.lesson_number=8
    and l.slug='math-ug-101-l08'
    and l.title='One-Sided, Infinite Limits & Asymptotic Behaviour';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M02 L08 identity gate failed: found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=8;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=8;

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M02 L08 requires empty scholarly shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=215,
    rigor_level=3,
    tutor_focus='Develop one-sided limits, infinite limits and asymptotic behaviour with careful sign analysis. Distinguish finite nonexistence from unbounded behaviour and connect limits at infinity with horizontal asymptotes.',
    student_focus='Evaluate one-sided and infinite limits, diagnose vertical asymptotes, analyse rational-function end behaviour and distinguish local asymptotes from long-run asymptotic behaviour.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'orientation','orientation','Beyond finite two-sided limits',
$mathbody$
Not every useful limit describes a function approaching a finite number from both sides.

Calculus also studies:

- approach from only one side;
- unbounded growth near a finite point;
- behaviour as the input itself becomes arbitrarily large;
- asymptotes that summarise these behaviours.

The notation must therefore distinguish several different limiting processes.

This lesson develops those distinctions systematically.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already be able to:

- interpret two-sided limits;
- read local graph behaviour;
- factor and simplify rational expressions;
- analyse signs of products and quotients;
- distinguish infinity from an ordinary real number.

Diagnostic prompts:

1. What is the difference between $x\to a^-$ and $x\to a^+$?
2. What must happen for a two-sided finite limit to exist?
3. Is $\infty$ a real number?
4. What is the sign of $1/(x-2)$ when $x$ is slightly less than $2$?
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'left-hand-limit','theory','Left-hand limits',
$mathbody$
The notation

$$
\lim_{x\to a^-}f(x)=L
$$

means that $f(x)$ approaches $L$ as $x$ approaches $a$ through values satisfying

$$
x<a.
$$

Only points to the left of $a$ are relevant.

For piecewise-defined functions this is especially important because the formula governing $x<a$ may differ from the formula governing $x>a$.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'right-hand-limit','theory','Right-hand limits',
$mathbody$
Similarly,

$$
\lim_{x\to a^+}f(x)=L
$$

means that $f(x)$ approaches $L$ as $x$ approaches $a$ through values satisfying

$$
x>a.
$$

Again, only one side contributes.

One-sided limits allow us to analyse endpoint behaviour and discontinuities that a two-sided limit would hide.

![One-sided limits](/academic/math-ug-101/m02/one-sided-limits.svg)
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'two-sided-criterion','theory','Criterion for a finite two-sided limit',
$mathbody$
A finite two-sided limit exists exactly when both one-sided limits exist and agree.

Thus

$$
\lim_{x\to a}f(x)=L
$$

if and only if

$$
\lim_{x\to a^-}f(x)=L
$$

and

$$
\lim_{x\to a^+}f(x)=L.
$$

If the two values differ, the two-sided limit does not exist.

This criterion gives a precise structural test for jump discontinuities.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'piecewise-example','worked_example','Worked example: one-sided limits of a piecewise function',
$mathbody$
Let

$$
f(x)=
\begin{cases}
2x+1,&x<1,\\
x^2+3,&x\ge1.
\end{cases}
$$

From the left,

$$
\lim_{x\to1^-}f(x)
=
2(1)+1
=
3.
$$

From the right,

$$
\lim_{x\to1^+}f(x)
=
1^2+3
=
4.
$$

Since

$$
3\ne4,
$$

the two-sided limit at $1$ does not exist.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'infinite-limits','theory','Infinite limits',
$mathbody$
The notation

$$
\lim_{x\to a}f(x)=+\infty
$$

means that $f(x)$ grows without bound as $x$ approaches $a$.

Similarly,

$$
\lim_{x\to a}f(x)=-\infty
$$

means that the function becomes arbitrarily large in negative magnitude.

These are not finite limits in $\mathbb R$.

The notation records a particular kind of unbounded local behaviour.

![Infinite limits and vertical asymptotes](/academic/math-ug-101/m02/vertical-asymptote.svg)
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'vertical-asymptote','theory','Vertical asymptotes',
$mathbody$
The line

$$
x=a
$$

is a vertical asymptote if the function becomes unbounded on at least one side of $a$.

For example,

$$
f(x)=\frac1{x-2}
$$

has a vertical asymptote at

$$
x=2.
$$

Indeed,

$$
\lim_{x\to2^-}\frac1{x-2}=-\infty
$$

while

$$
\lim_{x\to2^+}\frac1{x-2}=+\infty.
$$

The signs must be determined from the local denominator behaviour.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'sign-analysis','derivation','Sign analysis near a vertical asymptote',
$mathbody$
Consider

$$
f(x)=\frac{3}{(x-1)(x+2)}.
$$

Near $x=1$, the factor

$$
x+2
$$

is positive.

Therefore the sign is controlled by

$$
x-1.
$$

If $x<1$ but close to $1$, then

$$
x-1<0,
$$

so

$$
f(x)\to-\infty.
$$

If $x>1$ but close to $1$, then

$$
x-1>0,
$$

so

$$
f(x)\to+\infty.
$$

A sign chart is often more reliable than intuition alone.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'removable-vs-vertical','misconception','Hole or vertical asymptote?',
$mathbody$
A denominator equal to zero does not automatically produce a vertical asymptote.

Compare

$$
\frac{x^2-1}{x-1}
$$

with

$$
\frac1{x-1}.
$$

In the first expression,

$$
x^2-1=(x-1)(x+1),
$$

so the common factor cancels for $x\ne1$.

The singularity is removable.

In the second expression there is no cancellation, and the magnitude becomes unbounded near $1$.

Thus algebraic structure determines whether the discontinuity is removable or asymptotic.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'limits-at-infinity','theory','Limits as x tends to infinity',
$mathbody$
The notation

$$
\lim_{x\to\infty}f(x)=L
$$

describes the long-run behaviour of $f(x)$ as $x$ becomes arbitrarily large.

Similarly,

$$
\lim_{x\to-\infty}f(x)=L
$$

describes behaviour far to the left.

These are not local limits near a finite input.

Instead they describe **end behaviour**.

![End behaviour and horizontal asymptotes](/academic/math-ug-101/m02/asymptotic-end-behaviour.svg)
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'horizontal-asymptotes','theory','Horizontal asymptotes',
$mathbody$
If

$$
\lim_{x\to\infty}f(x)=L
$$

or

$$
\lim_{x\to-\infty}f(x)=L,
$$

then

$$
y=L
$$

is a horizontal asymptote in the corresponding direction.

A function may cross its horizontal asymptote.

The asymptote describes end behaviour, not an impenetrable boundary.

It is also possible for the limits as $x\to\infty$ and $x\to-\infty$ to be different.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'rational-end-behaviour','derivation','Rational functions at infinity',
$mathbody$
Consider

$$
f(x)=\frac{a_nx^n+\cdots}{b_mx^m+\cdots}.
$$

For large $|x|$, the highest powers dominate.

Three basic cases occur.

If

$$
n<m,
$$

then

$$
f(x)\to0.
$$

If

$$
n=m,
$$

then

$$
f(x)\to\frac{a_n}{b_m}.
$$

If

$$
n>m,
$$

the function generally does not approach a finite horizontal asymptote.

These conclusions follow by dividing numerator and denominator by the highest relevant power of $x$.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'worked-rational-infinity','worked_example','Worked example: rational end behaviour',
$mathbody$
Evaluate

$$
\lim_{x\to\infty}
\frac{3x^2-5x+1}{2x^2+7}.
$$

Divide numerator and denominator by $x^2$:

$$
\frac{3-\frac5x+\frac1{x^2}}
{2+\frac7{x^2}}.
$$

As $x\to\infty$,

$$
\frac1x\to0
$$

and

$$
\frac1{x^2}\to0.
$$

Therefore

$$
\lim_{x\to\infty}
\frac{3x^2-5x+1}{2x^2+7}
=
\frac32.
$$

Hence

$$
y=\frac32
$$

is a horizontal asymptote.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** If one one-sided limit exists, the two-sided limit exists.

Both must exist and agree.

**Incorrect:** $\infty$ is a real number that can be substituted into a formula.

It describes unbounded growth or end behaviour.

**Incorrect:** Every denominator zero gives a vertical asymptote.

A common factor may produce a removable discontinuity instead.

**Incorrect:** A graph cannot cross a horizontal asymptote.

Horizontal asymptotes concern behaviour as $x\to\pm\infty$.

**Incorrect:** The same asymptote must occur at both ends.

The limits at $+\infty$ and $-\infty$ may differ.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
This lesson extends the concept of limit in three directions.

First, one-sided limits distinguish behaviour from the left and right.

Second, infinite limits describe unbounded local behaviour and lead to vertical asymptotes.

Third, limits at infinity describe long-run behaviour and lead to horizontal asymptotes.

The next lesson replaces intuition with the formal epsilon-delta definition, making precise what it means for values of $f(x)$ to become arbitrarily close to a finite limit.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'Opening diagnostic','diagnostic_question','Present a piecewise graph with different left and right behaviour and ask for the two one-sided limits before asking for the two-sided limit.','draft',10),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'One-sided discipline','teaching_strategy','Require learners to state explicitly whether x approaches through values less than or greater than a. Do not allow a two-sided conclusion until both sides are checked.','draft',20),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'Infinity misconception','misconception','Correct language such as “the answer is infinity”. Explain that infinite-limit notation records unbounded behaviour rather than a finite real limit value.','draft',30),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'Sign-chart strategy','teaching_strategy','For vertical asymptotes, isolate factors controlling the sign near the critical point and use a two-sided sign chart before assigning positive or negative infinity.','draft',40),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'Hole-versus-asymptote','teaching_strategy','Before declaring a vertical asymptote, factor numerator and denominator fully and check whether the problematic factor cancels.','draft',50),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'End-behaviour strategy','teaching_strategy','For rational functions at infinity, compare polynomial degrees first, then confirm by dividing through by the dominant power of x.','draft',60),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'Visual strategy','teaching_strategy','Use the one-sided diagram for finite limits, the vertical-asymptote visual for unbounded local behaviour, and the end-behaviour visual for limits at infinity.','draft',70),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'Mastery criterion','teaching_strategy','Mastery requires correct one-sided notation, sign-sensitive infinite limits, distinction between holes and vertical asymptotes, and rational-function end-behaviour analysis.','draft',80),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'Advanced extension','teaching_strategy','For advanced learners, discuss oblique asymptotes when numerator degree exceeds denominator degree by one and distinguish asymptotic equivalence from equality.','draft',90),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=8),'Retrieval sequence','teaching_strategy','End with mixed piecewise, rational and graphical examples requiring left limit, right limit, infinite behaviour, vertical asymptote and end-behaviour classification without labels.','draft',100);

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
    and m.module_key='M02'
    and l.lesson_number=8;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=8;

  if v_sections<>16 then
    raise exception 'MATH M02 L08 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M02 L08 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
