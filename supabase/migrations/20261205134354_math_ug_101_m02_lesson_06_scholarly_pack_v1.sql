-- ============================================================
-- MATH-UG-101
-- M02 · Limits & Continuity
-- Lesson 6 · What Does It Mean to Approach a Limit?
--
-- 16 scholarly sections
-- 10 teaching-intelligence records
-- 2 teaching visuals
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
    and l.lesson_number=6
    and l.slug='math-ug-101-l06'
    and l.title='What Does It Mean to Approach a Limit?';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M02 L06 identity gate failed: found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=6;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=6;

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M02 L06 requires empty scholarly shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=195,
    rigor_level=3,
    tutor_focus='Develop limits as statements about local behaviour rather than substitution. Separate function value from limiting value and diagnose finite, jump, unbounded and oscillatory behaviour.',
    student_focus='Interpret limits numerically, graphically and symbolically; distinguish f(a) from the behaviour of f(x) near a; and identify common reasons a two-sided finite limit fails to exist.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'orientation','orientation','Limits study nearby behaviour',
$mathbody$
A limit asks what values of a function approach when the input moves close to a specified point.

The notation

$$
\lim_{x\to a}f(x)=L
$$

informally means that values of $f(x)$ can be made as close to $L$ as desired by taking $x$ sufficiently close to $a$, while $x$ need not equal $a$.

This distinction is fundamental.

![Limit versus function value](/academic/math-ug-101/m02/limit-local-behaviour.svg)

A limit is therefore a statement about **local behaviour around a point**, not automatically about the function value at that point.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
Before studying limits, the learner should be able to:

- evaluate functions;
- identify domains;
- read graphs;
- simplify algebraic expressions;
- interpret intervals and absolute-value neighbourhoods.

Diagnostic prompts:

1. What is the difference between $f(2)$ and values of $f(x)$ for $x$ close to $2$?
2. Can a function be undefined at $x=2$ but have meaningful values near $2$?
3. What does $0<|x-2|<0.1$ describe?
4. If a graph has a hole, what information does that give about nearby values?
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'function-value-vs-limit','theory','Function value versus limiting value',
$mathbody$
The three quantities

$$
f(a),
\qquad
\lim_{x\to a}f(x),
\qquad
\text{whether }f(a)\text{ exists}
$$

must be treated separately.

It is possible that:

1. both $f(a)$ and the limit exist and are equal;
2. both exist but are unequal;
3. $f(a)$ is undefined but the limit exists;
4. $f(a)$ exists but the limit does not.

Continuity will later require a particular relationship among these objects, but the concept of limit comes first.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'numerical-approach','application','Estimating a limit numerically',
$mathbody$
Consider

$$
f(x)=\frac{x^2-1}{x-1}
$$

for $x\ne1$.

Evaluate near $x=1$:

$$
f(0.9)=1.9,
$$

$$
f(0.99)=1.99,
$$

$$
f(1.01)=2.01,
$$

$$
f(1.001)=2.001.
$$

The values suggest

$$
\lim_{x\to1}f(x)=2.
$$

A numerical table can provide strong intuition, but finite numerical evidence is not a proof.

Later we will justify this limit algebraically and then formally.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'algebraic-hole','derivation','A removable hole can still have a limit',
$mathbody$
For $x\ne1$,

$$
\frac{x^2-1}{x-1}
=
\frac{(x-1)(x+1)}{x-1}
=
x+1.
$$

Therefore, near $x=1$, the original function behaves exactly like

$$
x+1.
$$

Thus

$$
\lim_{x\to1}\frac{x^2-1}{x-1}=2.
$$

The original formula is undefined at $x=1$, but the nearby behaviour still approaches $2$.

This is called a **removable discontinuity**.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'graphical-limit','theory','Reading limits from graphs',
$mathbody$
To estimate

$$
\lim_{x\to a}f(x)
$$

from a graph, trace the graph as $x$ approaches $a$ from both sides.

Ignore, initially, the actual filled point at $x=a$.

Ask:

- what $y$-value does the left-hand branch approach?
- what $y$-value does the right-hand branch approach?
- do those values agree?

If both sides approach the same finite number $L$, the graph suggests

$$
\lim_{x\to a}f(x)=L.
$$
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'local-not-global','theory','Limits are local',
$mathbody$
A limit at $x=a$ depends only on values of the function arbitrarily close to $a$.

Values far away are irrelevant.

Two functions may differ almost everywhere and still have the same limit at $a$, provided they agree sufficiently near $a$.

Similarly, changing the value of a function at the single point $a$ does not change

$$
\lim_{x\to a}f(x).
$$

This local viewpoint is one of the central organising ideas of calculus and analysis.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'punctured-neighbourhood','theory','Punctured neighbourhood intuition',
$mathbody$
The expression

$$
0<|x-a|<\delta
$$

describes values of $x$ that lie within distance $\delta$ of $a$ but are not equal to $a$.

This is called a **punctured neighbourhood** of $a$.

The exclusion

$$
x\ne a
$$

explains why a limit can exist even when the function itself is undefined at $a$.

This language will later appear directly in the epsilon-delta definition.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'one-sided-intuition','theory','Approaching from the left and right',
$mathbody$
The notation

$$
x\to a^-
$$

means that $x$ approaches $a$ through values smaller than $a$.

Similarly,

$$
x\to a^+
$$

means approach through values greater than $a$.

These give the one-sided limits

$$
\lim_{x\to a^-}f(x)
$$

and

$$
\lim_{x\to a^+}f(x).
$$

A finite two-sided limit exists only when both one-sided limits exist and agree.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'jump-example','worked_example','Worked example: jump behaviour',
$mathbody$
Consider

$$
f(x)=
\begin{cases}
1,&x<0,\\
3,&x\ge0.
\end{cases}
$$

As $x\to0^-$,

$$
f(x)\to1.
$$

As $x\to0^+$,

$$
f(x)\to3.
$$

Because

$$
1\ne3,
$$

the two-sided limit

$$
\lim_{x\to0}f(x)
$$

does not exist.

Notice that $f(0)=3$ is irrelevant to the disagreement between the two nearby behaviours.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'unbounded-behaviour','theory','Unbounded local behaviour',
$mathbody$
Consider

$$
f(x)=\frac1{x^2}.
$$

As $x$ approaches $0$ from either side, $f(x)$ becomes arbitrarily large.

We write informally

$$
\lim_{x\to0}\frac1{x^2}=+\infty.
$$

This does **not** mean $+\infty$ is a real number that the function reaches.

Instead, it records unbounded growth near the point.

Infinite limits will be studied carefully in Lesson 8.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'oscillation','theory','Oscillation can destroy a limit',
$mathbody$
Consider

$$
f(x)=\sin\left(\frac1x\right)
$$

for $x\ne0$.

As $x$ approaches $0$, the quantity $1/x$ becomes arbitrarily large in magnitude, causing the sine function to oscillate increasingly rapidly between $-1$ and $1$.

The function does not approach one number.

Therefore

$$
\lim_{x\to0}\sin\left(\frac1x\right)
$$

does not exist.

This is a different failure mechanism from a jump.

![Common local behaviours](/academic/math-ug-101/m02/limit-behaviour-cases.svg)
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'sequential-intuition','theory','Sequence intuition for limits',
$mathbody$
Suppose $x_n$ is a sequence of inputs satisfying

$$
x_n\to a
$$

with

$$
x_n\ne a.
$$

If

$$
\lim_{x\to a}f(x)=L,
$$

then we should expect

$$
f(x_n)\to L.
$$

This gives a useful way to test suspected limits.

If two different sequences approach $a$ but the corresponding function values approach different numbers, then the limit cannot exist.

This idea will later become a rigorous sequential characterisation.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'worked-sequences','worked_example','Worked example: disproving a limit with sequences',
$mathbody$
Consider

$$
f(x)=\frac{|x|}{x}
$$

for $x\ne0$.

Choose

$$
x_n=\frac1n.
$$

Then

$$
x_n\to0
$$

and

$$
f(x_n)=1.
$$

Now choose

$$
y_n=-\frac1n.
$$

Then

$$
y_n\to0
$$

but

$$
f(y_n)=-1.
$$

Since approaching the same point produces two different limiting outputs, the two-sided limit at $0$ cannot exist.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** $\lim_{x\to a}f(x)$ is found by always substituting $x=a$.

Substitution is one possible technique, not the definition.

**Incorrect:** If $f(a)$ is undefined, the limit cannot exist.

Limits concern nearby values.

**Incorrect:** If the left and right sides are both finite, the limit exists.

They must approach the **same** number.

**Incorrect:** A large table proves the limit.

Numerical evidence suggests behaviour but does not prove arbitrarily close control.

**Incorrect:** $\infty$ is an ordinary real limit value.

Infinite-limit notation describes unbounded behaviour.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
The central lesson is:

$$
\text{limit}
=
\text{nearby behaviour},
$$

not necessarily the value at the point.

A finite two-sided limit requires the function to approach one common finite number from both sides.

Limits may fail through:

- left-right disagreement;
- unbounded behaviour;
- persistent oscillation.

The next lesson develops algebraic rules that allow many limits to be evaluated systematically.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Opening diagnostic','diagnostic_question','Ask whether a function can have a limit at a point where it is undefined. Follow with a removable-hole example and require the learner to separate function value from nearby behaviour.','draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Substitution misconception','misconception','Explicitly correct the belief that limits are defined by substitution. Present a removable discontinuity where substitution fails but the limit exists.','draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Three-object discipline','teaching_strategy','Repeatedly distinguish f(a), existence of f(a), and lim f(x). Ask learners to state all three separately for each graphical example.','draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Graph-reading strategy','teaching_strategy','When using a graph, cover the actual point at x=a initially and ask only what the graph approaches from left and right. Reveal f(a) afterward.','draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Numerical evidence discipline','teaching_strategy','Use tables to motivate a candidate limit, then ask what the table cannot establish. Emphasise that finitely many evaluations do not control all sufficiently close inputs.','draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Failure-mode classification','teaching_strategy','Train learners to classify nonexistence as left-right disagreement, unbounded behaviour, oscillation, or another explicit mechanism rather than saying only “DNE”.','draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Visual strategy','teaching_strategy','Use the local-behaviour visual to separate f(a) from the limiting value and the four-case visual to compare finite, jump, unbounded and oscillatory behaviour.','draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Mastery criterion','teaching_strategy','Mastery requires interpretation of limit notation, separation of point value from local behaviour, graphical and numerical estimation, and diagnosis of common reasons a two-sided limit fails.','draft',80),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Advanced extension','teaching_strategy','For advanced learners, introduce the sequential intuition: a candidate limit must be reproduced along every sequence approaching the point from within the domain.','draft',90),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=6),'Retrieval sequence','teaching_strategy','End with mixed graphs, formulas and tables. Require the learner to state f(a), the left-hand limit, right-hand limit and two-sided limit separately without category prompts.','draft',100);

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
    and l.lesson_number=6;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=6;

  if v_sections<>16 then
    raise exception 'MATH M02 L06 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M02 L06 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
