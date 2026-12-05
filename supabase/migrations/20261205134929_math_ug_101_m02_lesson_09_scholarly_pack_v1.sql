-- ============================================================
-- MATH-UG-101
-- M02 · Limits & Continuity
-- Lesson 9 · The Epsilon-Delta Definition of a Limit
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
    and l.lesson_number=9
    and l.slug='math-ug-101-l09'
    and l.title='The Epsilon-Delta Definition of a Limit';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M02 L09 identity gate failed: found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=9;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=9;

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M02 L09 requires empty scholarly shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=240,
    rigor_level=4,
    tutor_focus='Make the epsilon-delta definition operational rather than symbolic. Emphasise quantifier order, the distinction between discovery and proof, and construction of delta from epsilon through inequalities.',
    student_focus='Interpret the formal definition of a finite limit, translate between geometric and symbolic forms, construct delta choices and write complete epsilon-delta proofs for elementary functions.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'orientation','orientation','From intuition to a precise definition',
$mathbody$
Earlier lessons described

$$
\lim_{x\to a}f(x)=L
$$

as the statement that $f(x)$ approaches $L$ when $x$ approaches $a$.

The epsilon-delta definition makes the words “approaches” and “sufficiently close” mathematically precise.

The definition must express a guarantee:

> no matter how small an output tolerance is demanded, there is an input tolerance that guarantees it.

![Epsilon-delta window](/academic/math-ug-101/m02/epsilon-delta-window.svg)

This is the bridge from computational calculus to rigorous analysis.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already be able to:

- interpret absolute value as distance;
- solve inequalities involving absolute values;
- understand universal and existential quantifiers;
- distinguish implication from converse;
- manipulate limits algebraically.

Diagnostic prompts:

1. Rewrite $|x-3|<0.2$ as an interval.
2. What does $|f(x)-5|<0.01$ mean geometrically?
3. In the statement “for every $\varepsilon>0$ there exists $\delta>0$”, which quantity is chosen first?
4. Why is the condition $x\ne a$ natural in a limit definition?
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'formal-definition','theory','Formal epsilon-delta definition',
$mathbody$
Let $f$ be defined on a punctured neighbourhood of $a$.

We say

$$
\lim_{x\to a}f(x)=L
$$

if

$$
\forall\varepsilon>0,
\exists\delta>0
$$

such that

$$
0<|x-a|<\delta
$$

implies

$$
|f(x)-L|<\varepsilon.
$$

Every symbol matters.

The definition states a relationship between allowed input error and guaranteed output error.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'quantifier-order','theory','Why quantifier order matters',
$mathbody$
The definition begins

$$
\forall\varepsilon>0,\ \exists\delta>0.
$$

The output tolerance $\varepsilon$ is chosen first.

Only then may $\delta$ be selected.

Thus $\delta$ may depend on $\varepsilon$.

![Quantifier order](/academic/math-ug-101/m02/epsilon-delta-quantifiers.svg)

The reversed statement

$$
\exists\delta>0,\ \forall\varepsilon>0
$$

would demand one fixed input window that works for every arbitrarily small output tolerance.

That is a much stronger and generally false claim.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'geometric-meaning','theory','Geometric interpretation',
$mathbody$
The inequality

$$
|f(x)-L|<\varepsilon
$$

means

$$
L-\varepsilon<f(x)<L+\varepsilon.
$$

This defines a horizontal band around $L$.

Likewise,

$$
|x-a|<\delta
$$

means

$$
a-\delta<x<a+\delta.
$$

This defines a vertical input window around $a$.

The definition says that the input window can be made narrow enough so that every permitted graph point inside it lies within the required horizontal band.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'punctured-condition','theory','Why 0 < |x-a| appears',
$mathbody$
The condition

$$
0<|x-a|<\delta
$$

contains two parts.

First,

$$
|x-a|<\delta
$$

requires $x$ to be close to $a$.

Second,

$$
0<|x-a|
$$

requires

$$
x\ne a.
$$

This exclusion is essential because the value $f(a)$ is irrelevant to the existence of the limit.

The definition therefore formalises the punctured-neighbourhood idea introduced earlier.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'discovery-vs-proof','theory','Discovery phase versus proof phase',
$mathbody$
An epsilon-delta proof usually has two stages.

### Discovery

Start with

$$
|f(x)-L|
$$

and manipulate it until it can be controlled using

$$
|x-a|.
$$

This suggests an appropriate formula for $\delta$.

### Proof

Begin again from

$$
0<|x-a|<\delta
$$

and use the chosen $\delta$ to show

$$
|f(x)-L|<\varepsilon.
$$

The discovery calculations motivate the choice of $\delta$ but are not themselves the final proof.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'linear-discovery','derivation','Constructing delta for a linear function',
$mathbody$
Prove

$$
\lim_{x\to2}(3x+1)=7.
$$

Start with the desired output error:

$$
|(3x+1)-7|.
$$

Simplify:

$$
|3x-6|
=
3|x-2|.
$$

To guarantee

$$
3|x-2|<\varepsilon,
$$

it is enough to require

$$
|x-2|<\frac{\varepsilon}{3}.
$$

Therefore choose

$$
\delta=\frac{\varepsilon}{3}.
$$

![Constructing delta from epsilon](/academic/math-ug-101/m02/delta-construction.svg)
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'linear-proof','proof','Complete epsilon-delta proof for a linear limit',
$mathbody$
We prove

$$
\lim_{x\to2}(3x+1)=7.
$$

Let

$$
\varepsilon>0
$$

be arbitrary.

Choose

$$
\delta=\frac{\varepsilon}{3}.
$$

Suppose

$$
0<|x-2|<\delta.
$$

Then

$$
|(3x+1)-7|
=
3|x-2|
<
3\delta
=
3\frac{\varepsilon}{3}
=
\varepsilon.
$$

Therefore, by the epsilon-delta definition,

$$
\lim_{x\to2}(3x+1)=7.
$$
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'quadratic-difficulty','derivation','Why nonlinear proofs require an extra bound',
$mathbody$
Consider

$$
\lim_{x\to2}x^2=4.
$$

We have

$$
|x^2-4|
=
|x-2||x+2|.
$$

The factor

$$
|x-2|
$$

is directly controlled by $\delta$.

But

$$
|x+2|
$$

also varies with $x$.

Therefore we first impose a convenient restriction such as

$$
|x-2|<1.
$$

Then

$$
1<x<3,
$$

so

$$
3<x+2<5,
$$

and therefore

$$
|x+2|<5.
$$

Now the output error can be bounded by

$$
5|x-2|.
$$
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'quadratic-proof','proof','Complete epsilon-delta proof for a quadratic limit',
$mathbody$
We prove

$$
\lim_{x\to2}x^2=4.
$$

Let $\varepsilon>0$.

Choose

$$
\delta=
\min\left\{
1,\frac{\varepsilon}{5}
\right\}.
$$

Suppose

$$
0<|x-2|<\delta.
$$

Since

$$
|x-2|<1,
$$

we have

$$
1<x<3,
$$

hence

$$
|x+2|<5.
$$

Therefore

$$
|x^2-4|
=
|x-2||x+2|
<
5|x-2|
<
5\delta
\le
\varepsilon.
$$

Thus

$$
\lim_{x\to2}x^2=4.
$$
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'min-construction','theory','Why delta often uses a minimum',
$mathbody$
In nonlinear proofs, $\delta$ often must satisfy more than one requirement.

For the quadratic example we needed

$$
\delta\le1
$$

to control $|x+2|$, and

$$
\delta\le\frac{\varepsilon}{5}
$$

to control the final error.

Both are guaranteed by choosing

$$
\delta=
\min\left\{
1,\frac{\varepsilon}{5}
\right\}.
$$

This pattern appears repeatedly in rigorous analysis.

The minimum combines a **local control condition** with an **epsilon control condition**.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'absolute-value-proof','worked_example','Worked example with absolute values',
$mathbody$
Prove

$$
\lim_{x\to3}|x|=3.
$$

We use the reverse triangle inequality:

$$
\big||x|-|3|\big|
\le
|x-3|.
$$

Thus

$$
\big||x|-3\big|
\le
|x-3|.
$$

Given $\varepsilon>0$, choose

$$
\delta=\varepsilon.
$$

If

$$
0<|x-3|<\delta,
$$

then

$$
\big||x|-3\big|
\le
|x-3|
<
\delta
=
\varepsilon.
$$

Hence

$$
\lim_{x\to3}|x|=3.
$$
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'negating-definition','theory','What failure of a limit means',
$mathbody$
The statement

$$
\lim_{x\to a}f(x)=L
$$

means

$$
\forall\varepsilon>0,\exists\delta>0
$$

such that the required implication holds.

Its negation begins:

$$
\exists\varepsilon_0>0
$$

such that for every $\delta>0$, there is some $x$ satisfying

$$
0<|x-a|<\delta
$$

but

$$
|f(x)-L|\ge\varepsilon_0.
$$

Thus failure means there is some fixed output tolerance that cannot be enforced, no matter how tightly the input is restricted.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** $\varepsilon$ is chosen after $\delta$.

The definition requires $\varepsilon$ first.

**Incorrect:** One successful $\varepsilon$ proves the limit.

The argument must work for every positive $\varepsilon$.

**Incorrect:** $\delta$ cannot depend on $\varepsilon$.

It normally does.

**Incorrect:** We must make $x=a$.

The definition explicitly excludes $x=a$.

**Incorrect:** Discovery calculations alone are the proof.

The final proof must start with an arbitrary $\varepsilon$, specify $\delta$, assume the input condition and derive the output condition.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
The formal definition

$$
\forall\varepsilon>0,\exists\delta>0:
0<|x-a|<\delta
\Longrightarrow
|f(x)-L|<\varepsilon
$$

turns informal closeness into a quantified guarantee.

The central proof strategy is:

1. analyse $|f(x)-L|$;
2. express or bound it using $|x-a|$;
3. discover a suitable $\delta$;
4. restart with an arbitrary $\varepsilon$;
5. verify the implication rigorously.

The next lesson uses limits to define continuity and explains why continuous functions preserve many algebraic and compositional structures.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Opening diagnostic','diagnostic_question',
'Ask the learner to interpret |x-a| and |f(x)-L| as distances, then identify which of epsilon and delta is chosen first. Do not introduce proof mechanics until this language is secure.',
'draft',10),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Quantifier-order misconception','misconception',
'Explicitly challenge the reversed claim “there exists delta such that for every epsilon”. Use small epsilon values to show why one fixed delta usually cannot satisfy arbitrary output tolerances.',
'draft',20),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Geometry before algebra','teaching_strategy',
'Before symbolic proofs, use the epsilon-delta window visual and require the learner to explain the horizontal epsilon band and vertical delta window in ordinary language.',
'draft',30),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Discovery versus proof','teaching_strategy',
'Keep scratch-work discovery visibly separate from the final proof. Discovery works backward from |f(x)-L|; the final proof must proceed forward from 0<|x-a|<delta.',
'draft',40),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Linear proof scaffold','teaching_strategy',
'Use linear functions first because the output error becomes a constant multiple of |x-a|. Require the learner to derive delta rather than memorise epsilon divided by slope.',
'draft',50),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Nonlinear bounding strategy','teaching_strategy',
'For nonlinear examples, identify uncontrolled factors explicitly. Introduce a simple local restriction such as |x-a|<1, derive a numerical bound, then combine conditions using min.',
'draft',60),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Proof-language discipline','teaching_strategy',
'Require every proof to include: arbitrary epsilon, explicit delta choice, assumption 0<|x-a|<delta, inequality chain, conclusion below epsilon, and a final statement invoking the definition.',
'draft',70),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Mastery criterion','teaching_strategy',
'Mastery requires verbal interpretation of the definition, correct quantifier order, construction of delta for linear limits, use of auxiliary bounds for nonlinear limits, and complete proof writing.',
'draft',80),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Advanced extension','teaching_strategy',
'For advanced learners, derive the negation of the epsilon-delta definition and connect it with sequential counterexamples and uniqueness of limits.',
'draft',90),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=9),
'Retrieval sequence','teaching_strategy',
'Finish with one interpretation task, one linear proof, one quadratic proof and one invalid proof containing a quantifier or delta-dependence error. Require diagnosis without prompts.',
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
    and m.module_key='M02'
    and l.lesson_number=9;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=9;

  if v_sections<>16 then
    raise exception 'MATH M02 L09 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M02 L09 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
