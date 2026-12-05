-- ============================================================
-- MATH-UG-101
-- M02 · Limits & Continuity
-- Lesson 11 · Intermediate & Extreme Value Theorems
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
    and l.lesson_number=11
    and l.slug='math-ug-101-l11'
    and l.title='Intermediate & Extreme Value Theorems';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M02 L11 identity gate failed: found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=11;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=11;

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M02 L11 requires empty scholarly shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=225,
    rigor_level=4,
    tutor_focus='Teach the Intermediate and Extreme Value Theorems as existence results whose hypotheses must be checked explicitly. Emphasise continuity, closed intervals, boundedness and counterexamples when assumptions fail.',
    student_focus='State and apply IVT and EVT, prove existence of roots and attained extrema under appropriate hypotheses, distinguish existence from computation and diagnose failures when theorem assumptions are absent.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M02'
  and l.lesson_number=11;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'orientation','orientation','Continuity produces existence theorems',
$mathbody$
Continuity does more than justify substitution.

On closed intervals it forces strong global behaviour.

Two of the foundational results are:

- the **Intermediate Value Theorem**, which guarantees intermediate output values;
- the **Extreme Value Theorem**, which guarantees attained absolute maxima and minima.

These are existence theorems.

They often tell us that something **must exist** even when they do not tell us exactly where it occurs.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already be able to:

- test continuity on an interval;
- evaluate endpoint values;
- distinguish local from absolute extrema;
- understand theorem hypotheses and conclusions;
- use implication correctly.

Diagnostic prompts:

1. If a theorem says “if $f$ is continuous on $[a,b]$”, may we apply it to a discontinuous function?
2. What is the difference between showing a root exists and calculating the root?
3. Does a continuous function on an open interval necessarily attain a maximum?
4. Why might inclusion of endpoints matter?
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'ivt-statement','theory','Intermediate Value Theorem',
$mathbody$
Suppose $f$ is continuous on

$$
[a,b].
$$

Let $N$ be any number between

$$
f(a)
$$

and

$$
f(b).
$$

Then there exists some

$$
c\in[a,b]
$$

such that

$$
f(c)=N.
$$

![Intermediate Value Theorem](/academic/math-ug-101/m02/intermediate-value-theorem.svg)

A continuous graph cannot move from one endpoint height to another without passing through every intermediate height.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'ivt-root-corollary','theory','Root-existence corollary',
$mathbody$
A particularly important case occurs when

$$
f(a)
$$

and

$$
f(b)
$$

have opposite signs.

If

$$
f(a)<0<f(b)
$$

or

$$
f(b)<0<f(a),
$$

then $0$ lies between the endpoint values.

Therefore the Intermediate Value Theorem guarantees some

$$
c\in(a,b)
$$

such that

$$
f(c)=0.
$$

This proves existence of a root without necessarily finding it explicitly.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'ivt-worked-root','worked_example','Worked example: proving a root exists',
$mathbody$
Consider

$$
f(x)=x^3+x-1.
$$

Because $f$ is a polynomial, it is continuous on

$$
[0,1].
$$

Now

$$
f(0)=-1
$$

and

$$
f(1)=1.
$$

Since

$$
-1<0<1,
$$

the Intermediate Value Theorem guarantees some

$$
c\in(0,1)
$$

such that

$$
f(c)=0.
$$

The theorem proves existence even though the root has not been computed exactly.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'ivt-not-unique','misconception','IVT does not guarantee uniqueness',
$mathbody$
The Intermediate Value Theorem guarantees **at least one** point with the required output value.

It does not say the point is unique.

For example,

$$
f(x)=x^2-1
$$

is continuous on

$$
[-2,2].
$$

The equation

$$
f(x)=0
$$

has two solutions:

$$
x=-1
\qquad\text{and}\qquad
x=1.
$$

Additional properties such as strict monotonicity are needed to establish uniqueness.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'ivt-continuity-necessary','application','Why continuity matters for IVT',
$mathbody$
Consider

$$
f(x)=
\begin{cases}
-1,&x<0,\\
1,&x\ge0.
\end{cases}
$$

On

$$
[-1,1],
$$

we have

$$
f(-1)=-1
$$

and

$$
f(1)=1.
$$

The number $0$ lies between the endpoint values.

However, there is no $c$ such that

$$
f(c)=0.
$$

The reason is that the function is not continuous.

This counterexample shows why the continuity hypothesis cannot simply be ignored.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'evt-statement','theory','Extreme Value Theorem',
$mathbody$
Suppose $f$ is continuous on a closed bounded interval

$$
[a,b].
$$

Then $f$ attains both an absolute maximum and an absolute minimum on that interval.

That is, there exist points

$$
c,d\in[a,b]
$$

such that

$$
f(c)\le f(x)\le f(d)
$$

for every

$$
x\in[a,b].
$$

![Extreme Value Theorem](/academic/math-ug-101/m02/extreme-value-theorem.svg)

The words **attains** and **closed bounded interval** are essential.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'evt-existence-vs-location','theory','Existence is not the same as locating extrema',
$mathbody$
The Extreme Value Theorem guarantees that maximum and minimum values are attained.

It does not identify their locations.

For example, if

$$
f(x)=x^3-3x
$$

on

$$
[-2,2],
$$

EVT guarantees absolute extrema because $f$ is continuous on a closed bounded interval.

To determine exactly where they occur, later derivative methods will examine:

- critical points;
- endpoints;
- function values at each candidate.

Thus EVT supplies existence; differential calculus supplies a practical search method.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'open-interval-failure','application','Why closedness matters',
$mathbody$
Consider

$$
f(x)=x
$$

on the open interval

$$
(0,1).
$$

The function is continuous.

Its values can approach $1$ arbitrarily closely, but

$$
1\notin(0,1).
$$

Therefore the function has no absolute maximum on this domain.

Likewise it has no absolute minimum.

Continuity alone is insufficient.

The interval must include the limiting boundary points for the Extreme Value Theorem to guarantee attained extrema.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'unbounded-domain-failure','application','Why boundedness matters',
$mathbody$
Consider

$$
f(x)=x
$$

on

$$
\mathbb R.
$$

The function is continuous everywhere.

However, it has no absolute maximum because values can grow arbitrarily large, and no absolute minimum because values can become arbitrarily negative.

Thus continuity on a closed set alone is not enough in this elementary theorem.

The compact interval structure

$$
[a,b]
$$

provides both closedness and boundedness.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'hypotheses-map','theory','Reading theorem hypotheses structurally',
$mathbody$
A theorem has the logical form

$$
\text{hypotheses}
\Longrightarrow
\text{conclusion}.
$$

For IVT and EVT, the hypotheses are not decorative.

![Theorem hypotheses](/academic/math-ug-101/m02/theorem-hypotheses.svg)

Before applying a theorem, explicitly verify each assumption.

For example, for EVT ask:

1. Is the function continuous?
2. Is the domain a closed interval?
3. Is the interval bounded?

Only then invoke the conclusion.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'bisection-connection','application','IVT and numerical root finding',
$mathbody$
The Intermediate Value Theorem provides the conceptual basis for the bisection method.

Suppose

$$
f(a)f(b)<0
$$

and $f$ is continuous on $[a,b]$.

Then a root exists in the interval.

Evaluate at the midpoint

$$
m=\frac{a+b}{2}.
$$

One of the intervals

$$
[a,m]
$$

or

$$
[m,b]
$$

will preserve a sign change.

Repeating this process produces increasingly narrow intervals containing a root.

Thus a pure existence theorem becomes the foundation of a numerical algorithm.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'existence-reasoning','proof','A structured theorem-application argument',
$mathbody$
To prove that an equation

$$
g(x)=0
$$

has a solution in $(a,b)$ using IVT, a rigorous argument should have the form:

1. define
   $$
   f(x)=g(x);
   $$
2. establish that $f$ is continuous on $[a,b]$;
3. calculate $f(a)$ and $f(b)$;
4. show that $0$ lies between these values;
5. invoke the Intermediate Value Theorem;
6. conclude that there exists
   $$
   c\in(a,b)
   $$
   with
   $$
   f(c)=0.
   $$

Each step serves a theorem hypothesis or conclusion.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** A sign change proves a root exists for any function.

Continuity is required.

**Incorrect:** IVT tells us the exact root.

It guarantees existence, not generally a formula.

**Incorrect:** IVT guarantees exactly one root.

It guarantees at least one relevant point.

**Incorrect:** A continuous function always has maximum and minimum values.

EVT requires a closed bounded interval.

**Incorrect:** The theorem hypotheses can be assumed because the graph looks smooth.

They must be established mathematically.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'synthesis','orientation','M02 synthesis: limits, continuity & existence',
$mathbody$
Module M02 has built a progression:

1. limits describe nearby behaviour;
2. limit laws allow systematic evaluation;
3. one-sided and infinite limits classify more complex behaviour;
4. epsilon-delta language makes finite limits rigorous;
5. continuity links local limiting behaviour to function values;
6. IVT and EVT convert continuity into global existence guarantees.

This completes the conceptual foundation needed for differentiation.

The next module begins with the derivative as a limit of difference quotients and develops the rules and theorems of differential calculus.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'Opening diagnostic','diagnostic_question',
'Ask whether a sign change alone guarantees a root and whether continuity on an open interval guarantees an attained maximum. Use responses to expose missing-hypothesis reasoning.',
'draft',10),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'Hypothesis discipline','teaching_strategy',
'Require learners to list theorem hypotheses before computing endpoint values. Do not allow IVT or EVT to be cited until continuity and interval conditions have been checked.',
'draft',20),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'Existence versus computation','misconception',
'Explicitly distinguish statements of the form “there exists c” from calculations that determine c. Revisit this distinction in every IVT application.',
'draft',30),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'IVT root strategy','teaching_strategy',
'For root existence, use a fixed scaffold: continuity, endpoint evaluations, sign change, zero between values, IVT, existence conclusion.',
'draft',40),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'Uniqueness warning','teaching_strategy',
'Whenever IVT establishes a root, immediately ask whether the theorem proves uniqueness. Require an additional argument such as strict monotonicity if uniqueness is claimed.',
'draft',50),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'EVT hypothesis strategy','teaching_strategy',
'Link closedness to endpoint attainment and boundedness to prevention of escape to infinity. Use counterexamples on (0,1) and R to make each condition meaningful.',
'draft',60),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'Visual strategy','teaching_strategy',
'Use the IVT visual for intermediate outputs, the EVT visual for attained extrema and the hypothesis map to reinforce that theorem conclusions depend on structural assumptions.',
'draft',70),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'Mastery criterion','teaching_strategy',
'Mastery requires correct statements of IVT and EVT, verification of hypotheses, rigorous root-existence arguments, distinction between existence and uniqueness, and counterexamples when assumptions fail.',
'draft',80),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'Advanced extension','teaching_strategy',
'For advanced learners, connect EVT to compactness and IVT to connectedness, while keeping these ideas conceptual until the later real-analysis module.',
'draft',90),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=11),
'Retrieval sequence','teaching_strategy',
'Finish with theorem-selection tasks mixing valid and invalid IVT/EVT applications. Require students to identify the exact hypothesis that succeeds or fails before solving.',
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
    and l.lesson_number=11;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M02'
    and l.lesson_number=11;

  if v_sections<>16 then
    raise exception 'MATH M02 L11 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M02 L11 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
