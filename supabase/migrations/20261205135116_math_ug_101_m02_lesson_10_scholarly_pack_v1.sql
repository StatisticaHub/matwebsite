-- ============================================================
-- MATH-UG-101
-- M02 · Limits & Continuity
-- Lesson 10 · Continuity: Definitions, Algebra & Composition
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
    and l.lesson_number=10
    and l.slug='math-ug-101-l10'
    and l.title='Continuity: Definitions, Algebra & Composition';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M02 L10 identity gate failed: found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=10;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=10;

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M02 L10 requires empty scholarly shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=220,
    rigor_level=4,
    tutor_focus='Define continuity through limits and distinguish pointwise, one-sided and interval continuity. Develop algebraic and compositional preservation theorems and classify major discontinuity types.',
    student_focus='Test continuity at a point, classify discontinuities, determine parameters that make piecewise functions continuous and use continuity theorems to justify limits of algebraic and composite functions.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'orientation','orientation','Continuity connects limits to function values',
$mathbody$
A limit describes nearby behaviour.

Continuity adds the requirement that this nearby behaviour matches the actual function value.

A function $f$ is continuous at $a$ when

$$
\lim_{x\to a}f(x)=f(a).
$$

This compact equation contains several logically distinct requirements.

![Three conditions for continuity](/academic/math-ug-101/m02/continuity-three-conditions.svg)

Continuity therefore formalises the intuitive idea that the graph has no local break at the point.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already be able to:

- distinguish $f(a)$ from $\lim_{x\to a}f(x)$;
- compute one-sided and two-sided limits;
- identify removable, jump and infinite limiting behaviour;
- work with the epsilon-delta definition conceptually.

Diagnostic prompts:

1. If $\lim_{x\to2}f(x)=5$ but $f(2)=7$, is $f$ continuous at $2$?
2. Can a function be continuous where it is undefined?
3. What must the left and right limits do at an interior continuity point?
4. Does a removable discontinuity necessarily mean the limit fails to exist?
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'three-conditions','theory','The three-condition test for continuity',
$mathbody$
A function $f$ is continuous at $a$ if and only if:

1. $f(a)$ is defined;
2. $\lim_{x\to a}f(x)$ exists;
3. the two values agree:

$$
\lim_{x\to a}f(x)=f(a).
$$

If any one condition fails, continuity fails.

This three-part structure is often more useful diagnostically than the compact equation alone.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'epsilon-delta-continuity','theory','Epsilon-delta formulation of continuity',
$mathbody$
Because continuity requires

$$
\lim_{x\to a}f(x)=f(a),
$$

the epsilon-delta definition becomes:

for every

$$
\varepsilon>0,
$$

there exists

$$
\delta>0
$$

such that

$$
|x-a|<\delta
$$

implies

$$
|f(x)-f(a)|<\varepsilon.
$$

Unlike the punctured limit definition, the point $x=a$ may be included because

$$
|f(a)-f(a)|=0.
$$

This is the rigorous local definition of continuity.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'removable-discontinuity','theory','Removable discontinuity',
$mathbody$
A removable discontinuity occurs when

$$
\lim_{x\to a}f(x)
$$

exists finitely, but continuity fails because either:

- $f(a)$ is undefined; or
- $f(a)$ is defined at the wrong value.

For example,

$$
f(x)=\frac{x^2-1}{x-1},
\qquad x\ne1
$$

has limit

$$
2
$$

at $x=1$.

Defining

$$
f(1)=2
$$

removes the discontinuity.

![Types of discontinuity](/academic/math-ug-101/m02/discontinuity-types.svg)
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'jump-discontinuity','theory','Jump discontinuity',
$mathbody$
A jump discontinuity occurs when the one-sided limits exist finitely but disagree.

If

$$
\lim_{x\to a^-}f(x)=L_-
$$

and

$$
\lim_{x\to a^+}f(x)=L_+
$$

with

$$
L_-\ne L_+,
$$

then the two-sided limit does not exist.

No choice of $f(a)$ can repair such a discontinuity because the nearby behaviour itself is inconsistent.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'infinite-discontinuity','theory','Infinite discontinuity',
$mathbody$
If a function becomes unbounded near $a$, continuity fails.

For example,

$$
f(x)=\frac1{x-2}
$$

has a vertical asymptote at

$$
x=2.
$$

The function is not continuous there.

This failure is fundamentally different from a removable discontinuity: assigning a finite value at $x=2$ cannot eliminate the unbounded nearby behaviour.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'continuity-on-interval','theory','Continuity on intervals',
$mathbody$
A function is continuous on an open interval

$$
(a,b)
$$

if it is continuous at every point of that interval.

For a closed interval

$$
[a,b],
$$

we use one-sided continuity at the endpoints:

$$
\lim_{x\to a^+}f(x)=f(a)
$$

and

$$
\lim_{x\to b^-}f(x)=f(b).
$$

This endpoint convention becomes essential in the Intermediate Value and Extreme Value Theorems.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'algebra-continuity','theory','Algebra of continuous functions',
$mathbody$
Suppose $f$ and $g$ are continuous at $a$.

Then:

$$
f+g,
\qquad
f-g,
\qquad
cf,
\qquad
fg
$$

are continuous at $a$.

The quotient

$$
\frac fg
$$

is continuous at $a$ provided

$$
g(a)\ne0.
$$

These results follow from the corresponding limit laws together with

$$
\lim_{x\to a}f(x)=f(a)
$$

and

$$
\lim_{x\to a}g(x)=g(a).
$$
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'elementary-functions','theory','Continuity of elementary functions',
$mathbody$
Standard elementary functions are continuous on their natural domains.

Examples include:

- polynomials on $\mathbb R$;
- rational functions where the denominator is nonzero;
- exponential functions on $\mathbb R$;
- logarithms on $(0,\infty)$;
- sine and cosine on $\mathbb R$;
- roots wherever their real-valued domains permit.

This is why direct substitution works for so many familiar limits.

The justification is continuity, not a separate magical rule.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'composition-theorem','theory','Continuity under composition',
$mathbody$
Suppose $g$ is continuous at $a$ and $f$ is continuous at $g(a)$.

Then the composition

$$
f\circ g
$$

is continuous at $a$.

Therefore

$$
\lim_{x\to a}f(g(x))
=
f(g(a)).
$$

More conceptually,

$$
g(x)\to g(a)
$$

and continuity of $f$ transfers this convergence into

$$
f(g(x))\to f(g(a)).
$$

![Continuity under composition](/academic/math-ug-101/m02/continuity-composition.svg)
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'piecewise-parameter','worked_example','Choosing a parameter for continuity',
$mathbody$
Let

$$
f(x)=
\begin{cases}
x^2+k,&x<2,\\
3x-1,&x\ge2.
\end{cases}
$$

To make $f$ continuous at $2$, require

$$
\lim_{x\to2^-}f(x)
=
\lim_{x\to2^+}f(x)
=
f(2).
$$

The right-hand value is

$$
f(2)=3(2)-1=5.
$$

The left-hand limit is

$$
4+k.
$$

Thus continuity requires

$$
4+k=5,
$$

so

$$
k=1.
$$
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'continuity-limit-example','worked_example','Using continuity to evaluate a composite limit',
$mathbody$
Evaluate

$$
\lim_{x\to0}
\exp(\sin x).
$$

Since sine is continuous,

$$
\lim_{x\to0}\sin x
=
\sin0
=
0.
$$

Since the exponential function is continuous,

$$
\lim_{u\to0}e^u
=
e^0
=
1.
$$

Therefore, by continuity of composition,

$$
\lim_{x\to0}\exp(\sin x)
=
1.
$$

The substitution is justified by two continuity statements.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'continuity-proof','proof','Direct epsilon-delta proof of continuity for a linear function',
$mathbody$
Consider

$$
f(x)=4x-3.
$$

We prove continuity at an arbitrary real number $a$.

Let

$$
\varepsilon>0.
$$

Choose

$$
\delta=\frac{\varepsilon}{4}.
$$

If

$$
|x-a|<\delta,
$$

then

$$
|f(x)-f(a)|
=
|(4x-3)-(4a-3)|
=
4|x-a|
<
4\delta
=
\varepsilon.
$$

Thus $f$ is continuous at every real $a$.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** If $f(a)$ exists, then $f$ is continuous at $a$.

The limit must also exist and equal $f(a)$.

**Incorrect:** Every discontinuity can be repaired by redefining one point.

Only removable discontinuities have this property.

**Incorrect:** A rational function is continuous everywhere.

It is continuous only where its denominator is nonzero.

**Incorrect:** Substitution is always valid in composite limits.

It requires appropriate continuity hypotheses.

**Incorrect:** Closed-interval continuity uses ordinary two-sided limits at endpoints.

Endpoints use the appropriate one-sided limits.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
Continuity at $a$ means

$$
\lim_{x\to a}f(x)=f(a).
$$

This requires:

- existence of the function value;
- existence of the limit;
- equality between them.

Continuous functions are stable under sums, products, quotients with nonzero denominator and suitable compositions.

These preservation laws make continuity a powerful theorem-building concept.

The next lesson uses continuity on closed intervals to prove existence results: the Intermediate Value Theorem and the Extreme Value Theorem.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Opening diagnostic','diagnostic_question',
'Give three cases: function undefined but limit exists, function value differs from the limit, and left/right limits disagree. Ask whether each is continuous and why.',
'draft',10),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Three-condition discipline','teaching_strategy',
'Require continuity checks to list f(a), the limit, and the equality test separately before compressing them into lim f(x)=f(a).',
'draft',20),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Discontinuity classification','teaching_strategy',
'Do not accept the generic statement “not continuous”. Require classification as removable, jump, infinite or another identified mechanism whenever possible.',
'draft',30),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Removable misconception','misconception',
'Correct the belief that any discontinuity can be repaired by assigning a point value. Contrast a removable hole with a jump and a vertical asymptote.',
'draft',40),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Algebra theorem strategy','teaching_strategy',
'When asserting continuity of a sum, product or quotient, identify the component continuous functions and state the quotient nonzero-denominator condition explicitly.',
'draft',50),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Composition strategy','teaching_strategy',
'For composite functions, identify the inner function, its limit value, and the point at which the outer function must be continuous before using substitution.',
'draft',60),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Piecewise continuity','teaching_strategy',
'At a joining point of a piecewise function, compute the left limit, right limit and function value separately, then solve parameter equations only after writing the continuity requirement.',
'draft',70),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Mastery criterion','teaching_strategy',
'Mastery requires the three-condition continuity test, correct discontinuity classification, algebra/composition theorem use, parameter matching for piecewise functions and endpoint continuity on closed intervals.',
'draft',80),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Advanced extension','teaching_strategy',
'For advanced learners, discuss sequential continuity and prove that continuity at a implies f(x_n) tends to f(a) whenever x_n tends to a.',
'draft',90),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=10),
'Retrieval sequence','teaching_strategy',
'Finish with mixed pointwise, piecewise, rational and composite functions. Require continuity domains, discontinuity types and theorem justification without naming the method in advance.',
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
    and l.lesson_number=10;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=10;

  if v_sections<>16 then
    raise exception 'MATH M02 L10 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M02 L10 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
