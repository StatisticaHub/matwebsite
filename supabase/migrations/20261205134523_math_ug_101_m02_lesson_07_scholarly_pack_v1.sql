-- ============================================================
-- MATH-UG-101
-- M02 · Limits & Continuity
-- Lesson 7 · Limit Laws & Algebraic Evaluation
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
    and l.lesson_number=7
    and l.slug='math-ug-101-l07'
    and l.title='Limit Laws & Algebraic Evaluation';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M02 L07 identity gate failed: found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=7;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=7;

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M02 L07 requires empty scholarly shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=210,
    rigor_level=3,
    tutor_focus='Develop limit laws as theorems rather than mechanical substitutions. Teach direct substitution, factorisation, rationalisation, squeeze arguments and standard trigonometric limits with explicit attention to hypotheses.',
    student_focus='Evaluate limits using justified algebraic techniques, recognise indeterminate forms, select an appropriate simplification strategy and explain why the method preserves the limiting behaviour.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'orientation','orientation','From intuition to calculable limits',
$mathbody$
Once a limit is understood as local behaviour, the next task is to evaluate limits efficiently.

Many complicated-looking limits can be reduced to simpler ones using algebraic laws.

Suppose

$$
\lim_{x\to a}f(x)=L
$$

and

$$
\lim_{x\to a}g(x)=M.
$$

Then, under the appropriate conditions, limits behave predictably under arithmetic operations.

![Core limit laws](/academic/math-ug-101/m02/limit-laws-map.svg)

These laws convert the qualitative idea of approaching into a systematic computational framework.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
Check that the learner can:

- factor quadratic expressions;
- simplify rational expressions;
- use conjugates;
- work with elementary trigonometric identities;
- distinguish a limit from a function value.

Prompts:

1. Factor $x^2-9$.
2. Rationalise $\sqrt{x}+2$ in a numerator difference.
3. Simplify $\sin^2x+\cos^2x$.
4. What does a result of $0/0$ after substitution actually tell us?

The final answer should be: more work is required.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'constant-sum-laws','theory','Constant, sum & difference laws',
$mathbody$
If

$$
\lim_{x\to a}f(x)=L
$$

and

$$
\lim_{x\to a}g(x)=M,
$$

then

$$
\lim_{x\to a}c=c
$$

for any constant $c$, and

$$
\lim_{x\to a}[f(x)+g(x)]
=
L+M.
$$

Similarly,

$$
\lim_{x\to a}[f(x)-g(x)]
=
L-M.
$$

These rules allow complicated expressions to be decomposed into simpler parts.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'product-constant-multiple','theory','Constant multiples & products',
$mathbody$
The constant multiple law states

$$
\lim_{x\to a}[cf(x)]
=
cL.
$$

The product law states

$$
\lim_{x\to a}[f(x)g(x)]
=
LM.
$$

For example, if

$$
\lim_{x\to2}f(x)=3
$$

and

$$
\lim_{x\to2}g(x)=-1,
$$

then

$$
\lim_{x\to2}[4f(x)g(x)]
=
4(3)(-1)
=
-12.
$$
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'quotient-law','theory','The quotient law and its condition',
$mathbody$
If

$$
\lim_{x\to a}f(x)=L
$$

and

$$
\lim_{x\to a}g(x)=M,
$$

then

$$
\lim_{x\to a}\frac{f(x)}{g(x)}
=
\frac{L}{M}
$$

provided

$$
M\ne0.
$$

The nonzero-denominator condition is essential.

If $M=0$, the quotient law cannot be applied directly.

The resulting limit may be finite, infinite or nonexistent depending on the local structure.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'power-root-laws','theory','Powers and roots',
$mathbody$
For positive integer $n$,

$$
\lim_{x\to a}[f(x)]^n=L^n.
$$

Where the relevant root is defined and continuous,

$$
\lim_{x\to a}\sqrt[n]{f(x)}
=
\sqrt[n]{L}.
$$

These laws imply, for example, that polynomial limits can be evaluated by direct substitution.

If

$$
p(x)=a_nx^n+\cdots+a_0,
$$

then

$$
\lim_{x\to a}p(x)=p(a).
$$
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'direct-substitution','worked_example','Direct substitution',
$mathbody$
Evaluate

$$
\lim_{x\to2}(3x^2-5x+4).
$$

Because polynomials are continuous,

$$
\lim_{x\to2}(3x^2-5x+4)
=
3(2)^2-5(2)+4.
$$

Hence

$$
=12-10+4
=6.
$$

Direct substitution works because the expression is built from operations whose limit laws apply without violating any conditions.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'indeterminate-form','misconception','Why 0/0 is not an answer',
$mathbody$
Consider

$$
\lim_{x\to1}\frac{x^2-1}{x-1}.
$$

Substitution gives

$$
\frac00.
$$

The expression

$$
\frac00
$$

is undefined.

More importantly, it is **indeterminate**: different functions producing the form $0/0$ can have completely different limits.

Therefore $0/0$ is not a limit value.

It is a diagnostic signal that algebraic simplification or another method is needed.

![Strategies for 0/0 forms](/academic/math-ug-101/m02/indeterminate-strategies.svg)
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'factorisation','worked_example','Removing a common factor',
$mathbody$
Evaluate

$$
\lim_{x\to3}\frac{x^2-9}{x-3}.
$$

Factor:

$$
x^2-9=(x-3)(x+3).
$$

For $x\ne3$,

$$
\frac{x^2-9}{x-3}=x+3.
$$

Therefore

$$
\lim_{x\to3}\frac{x^2-9}{x-3}
=
\lim_{x\to3}(x+3)
=
6.
$$

Cancellation is legitimate because a limit concerns nearby values with $x\ne3$.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'rationalisation','worked_example','Rationalisation with conjugates',
$mathbody$
Evaluate

$$
\lim_{x\to0}\frac{\sqrt{x+4}-2}{x}.
$$

Multiply by the conjugate:

$$
\frac{\sqrt{x+4}-2}{x}
\cdot
\frac{\sqrt{x+4}+2}{\sqrt{x+4}+2}.
$$

The numerator becomes

$$
(x+4)-4=x.
$$

Thus for $x\ne0$,

$$
\frac{\sqrt{x+4}-2}{x}
=
\frac1{\sqrt{x+4}+2}.
$$

Therefore

$$
\lim_{x\to0}\frac{\sqrt{x+4}-2}{x}
=
\frac14.
$$
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'squeeze-theorem','theory','The Squeeze Theorem',
$mathbody$
Suppose that near $a$,

$$
g(x)\le f(x)\le h(x),
$$

and

$$
\lim_{x\to a}g(x)
=
\lim_{x\to a}h(x)
=
L.
$$

Then

$$
\lim_{x\to a}f(x)=L.
$$

The function $f$ is trapped between two functions approaching the same value.

This theorem is especially useful when direct algebra cannot isolate the behaviour cleanly.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'squeeze-example','proof','Worked squeeze argument',
$mathbody$
Consider

$$
f(x)=x^2\sin\left(\frac1x\right)
$$

for $x\ne0$.

Since

$$
-1\le
\sin\left(\frac1x\right)
\le1,
$$

multiplying by $x^2\ge0$ gives

$$
-x^2
\le
x^2\sin\left(\frac1x\right)
\le
x^2.
$$

As $x\to0$,

$$
-x^2\to0
$$

and

$$
x^2\to0.
$$

Therefore, by the Squeeze Theorem,

$$
\lim_{x\to0}
x^2\sin\left(\frac1x\right)
=
0.
$$
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'trig-limit','theory','The fundamental trigonometric limit',
$mathbody$
A central result is

$$
\lim_{x\to0}\frac{\sin x}{x}=1,
$$

with $x$ measured in radians.

This limit can be established geometrically using inequalities on the unit circle and the Squeeze Theorem.

It leads immediately to

$$
\lim_{x\to0}\frac{\sin(kx)}{x}=k.
$$

Indeed,

$$
\frac{\sin(kx)}{x}
=
k\frac{\sin(kx)}{kx},
$$

and as $x\to0$,

$$
kx\to0.
$$
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'second-trig-limit','derivation','Deriving a second standard trigonometric limit',
$mathbody$
Using

$$
1-\cos x
=
2\sin^2\left(\frac x2\right),
$$

consider

$$
\frac{1-\cos x}{x}.
$$

Then

$$
\frac{1-\cos x}{x}
=
\sin\left(\frac x2\right)
\cdot
\frac{\sin(x/2)}{x/2}.
$$

As $x\to0$,

$$
\sin\left(\frac x2\right)\to0
$$

and

$$
\frac{\sin(x/2)}{x/2}\to1.
$$

Therefore

$$
\lim_{x\to0}\frac{1-\cos x}{x}=0.
$$
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** $0/0=1$ because numerator and denominator are equal.

$0/0$ is undefined and indeterminate.

**Incorrect:** Any factor equal to zero may simply be cancelled.

Cancellation is valid only after factorisation and only for nearby points where the cancelled factor is nonzero.

**Incorrect:** The quotient law always applies.

The denominator limit must be nonzero.

**Incorrect:** Radians and degrees behave identically in the standard sine limit.

The result

$$
\lim_{x\to0}\frac{\sin x}{x}=1
$$

uses radians.

**Incorrect:** Squeeze means estimating approximately.

It is a theorem based on ordered inequalities and equal outer limits.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
Limit evaluation should follow a hierarchy:

1. try direct substitution;
2. inspect whether a theorem condition fails;
3. if an indeterminate form appears, simplify structurally;
4. use factorisation, rationalisation, identities or comparison;
5. apply a justified limit law.

The next lesson broadens the picture to one-sided limits, infinite limits and asymptotic behaviour, where finite algebraic evaluation alone is no longer sufficient.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Opening diagnostic','diagnostic_question','Give one polynomial limit, one rational limit with nonzero denominator, and one 0/0 form. Ask the learner to classify which can be evaluated immediately and which needs transformation.','draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Theorem conditions','teaching_strategy','Whenever a limit law is used, ask which hypotheses justify it. In particular, make the denominator condition explicit for quotient limits.','draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'0/0 misconception','misconception','Treat 0/0 as a diagnostic form rather than an answer. Ask learners to identify what structural simplification might expose the nearby behaviour.','draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Method-selection strategy','teaching_strategy','Use a decision sequence: substitute, classify, factor or rationalise, simplify, then re-evaluate. This prevents random algebraic manipulation.','draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Cancellation discipline','teaching_strategy','When cancelling factors, require the learner to state that equality holds for x near the point but not necessarily at the point itself. Connect this directly to punctured neighbourhoods.','draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Squeeze strategy','teaching_strategy','When introducing the Squeeze Theorem, identify the lower function, middle function and upper function explicitly, then verify both outer limits before concluding.','draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Trigonometric-limit precision','teaching_strategy','State explicitly that the fundamental sine limit is in radians. Connect it to later derivative formulas for sine and cosine.','draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Mastery criterion','teaching_strategy','Mastery requires correct use of limit laws, identification of indeterminate forms, selection of factorisation or rationalisation, and justified use of squeeze and standard trigonometric limits.','draft',80),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Advanced extension','teaching_strategy','For advanced learners, distinguish theorem-level limit laws from continuity shortcuts and discuss why algebraic equality on a punctured neighbourhood is sufficient for equal limits.','draft',90),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=7),'Retrieval sequence','teaching_strategy','Finish with a mixed set containing direct substitution, factorisation, conjugates, squeeze and trigonometric limits. Do not label the required method.','draft',100);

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
    and l.lesson_number=7;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=7;

  if v_sections<>16 then
    raise exception 'MATH M02 L07 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M02 L07 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
