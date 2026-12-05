
-- MATH-UG-101 · M06 Rich Scholarly Pack v1
-- 6 lessons · 108 sections · 60 TI · 18 visuals
begin;

do $identity$
declare
  v_lessons int;
  v_sections int;
  v_ti int;
begin
  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M06'
    and (
      (l.lesson_number=29 and l.slug='math-ug-101-l29' and l.title='Improper Integrals & Convergence') or
      (l.lesson_number=30 and l.slug='math-ug-101-l30' and l.title='Sequences & Limits') or
      (l.lesson_number=31 and l.slug='math-ug-101-l31' and l.title='Monotone Sequences, Boundedness & Recursive Limits') or
      (l.lesson_number=32 and l.slug='math-ug-101-l32' and l.title='Infinite Series, Partial Sums, Geometric & Telescoping Series') or
      (l.lesson_number=33 and l.slug='math-ug-101-l33' and l.title='Positive-Series Convergence Tests') or
      (l.lesson_number=34 and l.slug='math-ug-101-l34' and l.title='Absolute, Conditional & Alternating Convergence')
    );

  if v_lessons<>6 then
    raise exception 'M06 identity mismatch: % lessons',v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101' and m.module_key='M06';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101' and m.module_key='M06';

  if v_sections<>0 or v_ti<>0 then
    raise exception 'M06 shell not empty: sections %, TI %',v_sections,v_ti;
  end if;
end;
$identity$;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=325,
    tutor_focus='Require theorem-level convergence reasoning, explicit hypotheses, counterexamples, proof structure and careful distinction between candidate limits and established convergence.',
    student_focus='State convergence definitions precisely, select justified methods, prove conclusions rigorously and diagnose invalid convergence arguments.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=325,
    tutor_focus='Require theorem-level convergence reasoning, explicit hypotheses, counterexamples, proof structure and careful distinction between candidate limits and established convergence.',
    student_focus='State convergence definitions precisely, select justified methods, prove conclusions rigorously and diagnose invalid convergence arguments.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=340,
    tutor_focus='Require theorem-level convergence reasoning, explicit hypotheses, counterexamples, proof structure and careful distinction between candidate limits and established convergence.',
    student_focus='State convergence definitions precisely, select justified methods, prove conclusions rigorously and diagnose invalid convergence arguments.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=325,
    tutor_focus='Require theorem-level convergence reasoning, explicit hypotheses, counterexamples, proof structure and careful distinction between candidate limits and established convergence.',
    student_focus='State convergence definitions precisely, select justified methods, prove conclusions rigorously and diagnose invalid convergence arguments.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=340,
    tutor_focus='Require theorem-level convergence reasoning, explicit hypotheses, counterexamples, proof structure and careful distinction between candidate limits and established convergence.',
    student_focus='State convergence definitions precisely, select justified methods, prove conclusions rigorously and diagnose invalid convergence arguments.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M06'
  and l.lesson_number=33;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=340,
    tutor_focus='Require theorem-level convergence reasoning, explicit hypotheses, counterexamples, proof structure and careful distinction between candidate limits and established convergence.',
    student_focus='State convergence definitions precisely, select justified methods, prove conclusions rigorously and diagnose invalid convergence arguments.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M06'
  and l.lesson_number=34;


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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s01',
'orientation',
'Improper integrals are limits',
$mathbody$
## Improper integrals are limits

An improper integral is defined through a limit of proper integrals. Infinity and singular endpoints are not ordinary substitution values.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s02',
'theory',
'Infinite upper intervals',
$mathbody$
## Infinite upper intervals

\int_a^\infty f(x)\,dx=\lim_{R\to\infty}\int_a^R f(x)\,dx, provided the limit is finite.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s03',
'theory',
'Infinite lower and two-sided intervals',
$mathbody$
## Infinite lower and two-sided intervals

Two-sided infinite integrals require both tails to converge separately; cancellation of divergent tails is not ordinary convergence.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s04',
'proof',
'The p-integral at infinity',
$mathbody$
## The p-integral at infinity

\int_1^\infty x^{-p}\,dx converges exactly when p>1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s05',
'theory',
'Endpoint singularities',
$mathbody$
## Endpoint singularities

If f is unbounded near a, define \int_a^b f=\lim_{t\to a^+}\int_t^b f.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s06',
'proof',
'The p-integral near zero',
$mathbody$
## The p-integral near zero

\int_0^1 x^{-p}\,dx converges exactly when p<1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s07',
'orientation',
'Comparing the two p-thresholds',
$mathbody$
## Comparing the two p-thresholds

Near infinity strong decay is required; near zero excessive blow-up destroys integrability.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s08',
'theory',
'Interior singularities',
$mathbody$
## Interior singularities

An interior singularity forces the interval to be split into separate one-sided improper limits.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s09',
'worked_example',
'Why one over x diverges across zero',
$mathbody$
## Why one over x diverges across zero

\int_{-1}^{1}1/x\,dx diverges because the one-sided pieces diverge.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s10',
'theory',
'Principal value is a different concept',
$mathbody$
## Principal value is a different concept

Symmetric cancellation may produce a Cauchy principal value even when the ordinary improper integral diverges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s11',
'proof',
'Direct comparison theorem',
$mathbody$
## Direct comparison theorem

Positive improper integrals may be compared with known convergent or divergent benchmark functions.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s12',
'worked_example',
'Comparison with one over x squared',
$mathbody$
## Comparison with one over x squared

Since 0<1/(x^2+1)<1/x^2 for x>=1, comparison proves convergence.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s13',
'theory',
'Limit comparison for improper integrals',
$mathbody$
## Limit comparison for improper integrals

If f/g tends to L with 0<L<infinity, f and g have the same tail convergence behaviour.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s14',
'worked_example',
'Exponential tails',
$mathbody$
## Exponential tails

\int_0^\infty e^{-x}\,dx=1, showing that an infinite interval can still produce finite accumulation.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s15',
'worked_example',
'More than one improper feature',
$mathbody$
## More than one improper feature

An integral can have both a singular endpoint and an infinite tail; each feature must be analysed separately.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s16',
'application',
'Finite area beneath an unbounded graph',
$mathbody$
## Finite area beneath an unbounded graph

\int_0^1 x^{-1/2}\,dx=2 even though x^{-1/2} becomes unbounded at zero.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s17',
'misconception',
'Common improper-integral errors',
$mathbody$
## Common improper-integral errors

Never substitute infinity as a number, hide interior singularities, or use symmetric cancellation as proof of ordinary convergence.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'math-ug-101-l29-s18',
'orientation',
'Improper-integral synthesis',
$mathbody$
## Improper-integral synthesis

Locate every improper feature, split if required, convert each piece to a limit, then prove each limit converges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
$mathbody$,
180,
'draft'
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a conceptual problem that forces the learner to identify the relevant convergence definition before computation. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Definition discipline',
'teaching_strategy',
'Require the formal definition or theorem hypotheses before accepting symbolic manipulation. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Proof architecture',
'teaching_strategy',
'Separate existence, bounds, monotonicity, comparison and limit-identification steps explicitly. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Counterexample check',
'misconception',
'Use a nearby false converse or failed implication to prevent theorem overgeneralisation. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Method selection',
'teaching_strategy',
'Ask why the chosen method is structurally appropriate before calculation begins. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Hypothesis audit',
'teaching_strategy',
'Require every theorem hypothesis to be checked rather than inferred from appearance. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Error diagnosis',
'teaching_strategy',
'Ask learners to identify the exact invalid logical step in a deliberately flawed convergence argument. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid calculation, proof-level reasoning and interpretation of the conclusion. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Advanced extension',
'teaching_strategy',
'Connect this lesson to later real analysis without replacing the undergraduate framework. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=29
),
'Retrieval challenge',
'teaching_strategy',
'Mix several superficially similar examples so the learner must choose the convergence tool independently. Apply this specifically to Lesson 29: Improper Integrals & Convergence.',
'draft',
100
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s01',
'orientation',
'Sequences are functions on the natural numbers',
$mathbody$
## Sequences are functions on the natural numbers

A sequence is a function a:N->R, written a_n.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s02',
'theory',
'The epsilon-N definition',
$mathbody$
## The epsilon-N definition

a_n->L means: for every epsilon>0 there exists N such that n>=N implies |a_n-L|<epsilon.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s03',
'orientation',
'Eventually inside every epsilon-band',
$mathbody$
## Eventually inside every epsilon-band

Convergence is a tail property: early terms may behave arbitrarily.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s04',
'proof',
'Proving one over n tends to zero',
$mathbody$
## Proving one over n tends to zero

For epsilon>0 choose N>1/epsilon; then n>=N implies 1/n<epsilon.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s05',
'proof',
'Uniqueness of sequence limits',
$mathbody$
## Uniqueness of sequence limits

Assuming two distinct limits and using the triangle inequality produces a contradiction.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s06',
'proof',
'Every convergent sequence is bounded',
$mathbody$
## Every convergent sequence is bounded

Once the tail lies within distance one of the limit, only finitely many earlier terms remain to control.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s07',
'theory',
'Algebra of sequence limits',
$mathbody$
## Algebra of sequence limits

Sum, product, scalar and quotient limit laws parallel function-limit laws under the usual denominator condition.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s08',
'proof',
'Squeeze theorem for sequences',
$mathbody$
## Squeeze theorem for sequences

If eventually a_n<=b_n<=c_n and both outer sequences tend to L, then b_n tends to L.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s09',
'worked_example',
'Polynomial ratios',
$mathbody$
## Polynomial ratios

(3n^2-2n+1)/(5n^2+7)->3/5 after division by n^2.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s10',
'worked_example',
'Nth roots of constants',
$mathbody$
## Nth roots of constants

For c>0, c^(1/n)=exp((ln c)/n)->1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s11',
'application',
'Exponential growth dominates polynomial growth',
$mathbody$
## Exponential growth dominates polynomial growth

For r>1 and fixed k, n^k/r^n->0.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s12',
'theory',
'Subsequences',
$mathbody$
## Subsequences

Every subsequence of a convergent sequence converges to the same limit.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s13',
'proof',
'Different subsequential limits imply divergence',
$mathbody$
## Different subsequential limits imply divergence

Even and odd subsequences of (-1)^n tend to 1 and -1 respectively.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s14',
'orientation',
'Subsequence visual reasoning',
$mathbody$
## Subsequence visual reasoning

Oscillation often becomes transparent after separating index classes.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s15',
'theory',
'Link with function limits',
$mathbody$
## Link with function limits

If f(x)->L as x->infinity then f(n)->L, but the converse need not hold.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s16',
'misconception',
'Small successive differences are insufficient',
$mathbody$
## Small successive differences are insufficient

ln(n+1)-ln(n)->0 while ln n diverges to infinity.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s17',
'misconception',
'Sequence-limit misconceptions',
$mathbody$
## Sequence-limit misconceptions

Boundedness alone, small differences, or apparent numerical settling do not replace the epsilon-N definition.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'math-ug-101-l30-s18',
'orientation',
'Sequence synthesis',
$mathbody$
## Sequence synthesis

Convergence combines quantitative tail control, uniqueness, boundedness and compatibility with algebraic operations.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
$mathbody$,
180,
'draft'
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a conceptual problem that forces the learner to identify the relevant convergence definition before computation. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Definition discipline',
'teaching_strategy',
'Require the formal definition or theorem hypotheses before accepting symbolic manipulation. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Proof architecture',
'teaching_strategy',
'Separate existence, bounds, monotonicity, comparison and limit-identification steps explicitly. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Counterexample check',
'misconception',
'Use a nearby false converse or failed implication to prevent theorem overgeneralisation. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Method selection',
'teaching_strategy',
'Ask why the chosen method is structurally appropriate before calculation begins. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Hypothesis audit',
'teaching_strategy',
'Require every theorem hypothesis to be checked rather than inferred from appearance. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Error diagnosis',
'teaching_strategy',
'Ask learners to identify the exact invalid logical step in a deliberately flawed convergence argument. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid calculation, proof-level reasoning and interpretation of the conclusion. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Advanced extension',
'teaching_strategy',
'Connect this lesson to later real analysis without replacing the undergraduate framework. Apply this specifically to Lesson 30: Sequences & Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=30
),
'Retrieval challenge',
'teaching_strategy',
'Mix several superficially similar examples so the learner must choose the convergence tool independently. Apply this specifically to Lesson 30: Sequences & Limits.',
'draft',
100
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s01',
'orientation',
'Order plus boundedness creates convergence',
$mathbody$
## Order plus boundedness creates convergence

Monotone convergence is one of the first major consequences of completeness of the real numbers.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s02',
'theory',
'Increasing and decreasing sequences',
$mathbody$
## Increasing and decreasing sequences

Increasing means a_{n+1}>=a_n; decreasing means a_{n+1}<=a_n.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s03',
'theory',
'Upper and lower bounds',
$mathbody$
## Upper and lower bounds

An increasing sequence needs an upper bound; a decreasing sequence needs a lower bound.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s04',
'theory',
'Monotone Convergence Theorem',
$mathbody$
## Monotone Convergence Theorem

Every increasing sequence bounded above converges, and every decreasing sequence bounded below converges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s05',
'proof',
'Proof using the supremum',
$mathbody$
## Proof using the supremum

Let L be the supremum. L-epsilon cannot remain an upper bound, which forces sufficiently late terms into the epsilon-neighbourhood of L.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s06',
'orientation',
'Monotone convergence visual',
$mathbody$
## Monotone convergence visual

An increasing bounded sequence approaches its least upper bound.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s07',
'worked_example',
'A simple increasing bounded sequence',
$mathbody$
## A simple increasing bounded sequence

a_n=1-1/n is increasing, bounded above by 1 and converges to 1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s08',
'theory',
'Recursive convergence workflow',
$mathbody$
## Recursive convergence workflow

Prove invariant bounds, prove monotonicity, invoke convergence, then solve the fixed-point equation.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s09',
'proof',
'Invariant regions by induction',
$mathbody$
## Invariant regions by induction

To prove a_n<=M, show the initial term satisfies it and F(x)<=M whenever x<=M in the invariant region.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s10',
'worked_example',
'Nested-radical recurrence',
$mathbody$
## Nested-radical recurrence

a_{n+1}=sqrt(2+a_n) can be shown increasing and bounded by 2, hence converges to 2.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s11',
'misconception',
'A fixed-point equation does not prove convergence',
$mathbody$
## A fixed-point equation does not prove convergence

Solving L=F(L) only identifies candidate limits.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s12',
'worked_example',
'A fixed point with oscillation',
$mathbody$
## A fixed point with oscillation

a_{n+1}=1-a_n with a_1=0 oscillates 0,1,0,1,... despite fixed point 1/2.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s13',
'application',
'Newton iteration as a sequence',
$mathbody$
## Newton iteration as a sequence

x_{n+1}=x_n-f(x_n)/f'(x_n) is a recursive sequence whose convergence requires analysis.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s14',
'theory',
'Bounded does not imply convergent',
$mathbody$
## Bounded does not imply convergent

(-1)^n is bounded but divergent.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s15',
'theory',
'Monotone does not imply finite convergence',
$mathbody$
## Monotone does not imply finite convergence

a_n=n is increasing but unbounded.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s16',
'orientation',
'Recursive proof architecture',
$mathbody$
## Recursive proof architecture

Bounds and monotonicity come before any limit algebra.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s17',
'misconception',
'Monotone-sequence misconceptions',
$mathbody$
## Monotone-sequence misconceptions

Neither monotonicity nor boundedness alone is enough; candidate fixed points are not convergence proofs.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'math-ug-101-l31-s18',
'orientation',
'Recursive-sequence synthesis',
$mathbody$
## Recursive-sequence synthesis

Completeness turns monotonicity plus boundedness into convergence and supports rigorous fixed-point analysis.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
$mathbody$,
180,
'draft'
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a conceptual problem that forces the learner to identify the relevant convergence definition before computation. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Definition discipline',
'teaching_strategy',
'Require the formal definition or theorem hypotheses before accepting symbolic manipulation. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Proof architecture',
'teaching_strategy',
'Separate existence, bounds, monotonicity, comparison and limit-identification steps explicitly. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Counterexample check',
'misconception',
'Use a nearby false converse or failed implication to prevent theorem overgeneralisation. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Method selection',
'teaching_strategy',
'Ask why the chosen method is structurally appropriate before calculation begins. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Hypothesis audit',
'teaching_strategy',
'Require every theorem hypothesis to be checked rather than inferred from appearance. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Error diagnosis',
'teaching_strategy',
'Ask learners to identify the exact invalid logical step in a deliberately flawed convergence argument. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid calculation, proof-level reasoning and interpretation of the conclusion. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Advanced extension',
'teaching_strategy',
'Connect this lesson to later real analysis without replacing the undergraduate framework. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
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
  and m.module_key='M06'
  and l.lesson_number=31
),
'Retrieval challenge',
'teaching_strategy',
'Mix several superficially similar examples so the learner must choose the convergence tool independently. Apply this specifically to Lesson 31: Monotone Sequences, Boundedness & Recursive Limits.',
'draft',
100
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s01',
'orientation',
'A series is a limit of partial sums',
$mathbody$
## A series is a limit of partial sums

For sum a_n define S_N=sum_{n=1}^N a_n. The series converges when S_N has a finite limit.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s02',
'theory',
'Formal definition of series convergence',
$mathbody$
## Formal definition of series convergence

sum a_n=S means lim_{N->infinity} S_N=S.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s03',
'orientation',
'Terms versus partial sums',
$mathbody$
## Terms versus partial sums

The sequence a_n and the partial-sum sequence S_N are different objects.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s04',
'proof',
'Necessary nth-term condition',
$mathbody$
## Necessary nth-term condition

If sum a_n converges, then a_n=S_n-S_{n-1}->0.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s05',
'misconception',
'Zero terms are not sufficient',
$mathbody$
## Zero terms are not sufficient

1/n->0 but the harmonic series diverges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s06',
'derivation',
'Finite geometric sums',
$mathbody$
## Finite geometric sums

1+r+...+r^N=(1-r^(N+1))/(1-r) for r!=1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s07',
'proof',
'Infinite geometric series',
$mathbody$
## Infinite geometric series

sum_{n=0}^\infty r^n=1/(1-r) exactly when |r|<1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s08',
'worked_example',
'General geometric series',
$mathbody$
## General geometric series

a+ar+ar^2+... has sum a/(1-r) when |r|<1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s09',
'application',
'Repeating decimals',
$mathbody$
## Repeating decimals

Repeating decimal expansions can be represented and evaluated as geometric series.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s10',
'theory',
'Telescoping structure',
$mathbody$
## Telescoping structure

Partial-fraction decompositions often reveal cancellation across successive terms.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s11',
'orientation',
'Telescoping cancellation',
$mathbody$
## Telescoping cancellation

Writing several partial sums explicitly shows which boundary terms survive.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s12',
'proof',
'Harmonic-series divergence',
$mathbody$
## Harmonic-series divergence

Grouping terms in dyadic blocks gives infinitely many contributions bounded below by one half.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s13',
'theory',
'The p-series benchmark',
$mathbody$
## The p-series benchmark

sum 1/n^p converges exactly when p>1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s14',
'proof',
'Finite changes do not affect convergence',
$mathbody$
## Finite changes do not affect convergence

Changing finitely many initial terms changes partial sums only by a constant.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s15',
'theory',
'Algebra of convergent series',
$mathbody$
## Algebra of convergent series

Linear combinations of convergent series remain convergent with the corresponding linear combination of sums.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s16',
'theory',
'Cauchy tail criterion',
$mathbody$
## Cauchy tail criterion

Convergence means sufficiently far-out finite tails can be made arbitrarily small.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s17',
'misconception',
'Series misconceptions',
$mathbody$
## Series misconceptions

Term limits, finite numerical evidence and informal infinite addition do not replace the partial-sum definition.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'math-ug-101-l32-s18',
'orientation',
'Series synthesis',
$mathbody$
## Series synthesis

Partial sums convert an infinite addition problem into an ordinary sequence-limit problem.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
$mathbody$,
180,
'draft'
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a conceptual problem that forces the learner to identify the relevant convergence definition before computation. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Definition discipline',
'teaching_strategy',
'Require the formal definition or theorem hypotheses before accepting symbolic manipulation. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Proof architecture',
'teaching_strategy',
'Separate existence, bounds, monotonicity, comparison and limit-identification steps explicitly. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Counterexample check',
'misconception',
'Use a nearby false converse or failed implication to prevent theorem overgeneralisation. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Method selection',
'teaching_strategy',
'Ask why the chosen method is structurally appropriate before calculation begins. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Hypothesis audit',
'teaching_strategy',
'Require every theorem hypothesis to be checked rather than inferred from appearance. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Error diagnosis',
'teaching_strategy',
'Ask learners to identify the exact invalid logical step in a deliberately flawed convergence argument. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid calculation, proof-level reasoning and interpretation of the conclusion. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Advanced extension',
'teaching_strategy',
'Connect this lesson to later real analysis without replacing the undergraduate framework. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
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
  and m.module_key='M06'
  and l.lesson_number=32
),
'Retrieval challenge',
'teaching_strategy',
'Mix several superficially similar examples so the learner must choose the convergence tool independently. Apply this specifically to Lesson 32: Infinite Series, Partial Sums, Geometric & Telescoping Series.',
'draft',
100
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s01',
'orientation',
'Why convergence tests are needed',
$mathbody$
## Why convergence tests are needed

Many series have partial sums with no closed form, so convergence must be determined indirectly.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s02',
'theory',
'Positive terms give monotone partial sums',
$mathbody$
## Positive terms give monotone partial sums

For a_n>=0 the partial sums increase, so convergence is equivalent to boundedness above.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s03',
'proof',
'Direct comparison for convergence',
$mathbody$
## Direct comparison for convergence

If 0<=a_n<=b_n eventually and sum b_n converges, then sum a_n converges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s04',
'proof',
'Direct comparison for divergence',
$mathbody$
## Direct comparison for divergence

If 0<=b_n<=a_n eventually and sum b_n diverges, then sum a_n diverges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s05',
'worked_example',
'Comparison with a p-series',
$mathbody$
## Comparison with a p-series

1/(n^2+5)<1/n^2, so the series converges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s06',
'theory',
'Limit comparison test',
$mathbody$
## Limit comparison test

If a_n/b_n->L with 0<L<infinity, the two positive series share convergence behaviour.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s07',
'worked_example',
'Dominant powers',
$mathbody$
## Dominant powers

(3n+1)/(n^3+7) is asymptotic to 3/n^2.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s08',
'theory',
'Integral test',
$mathbody$
## Integral test

Positive continuous decreasing f links sum f(n) to the improper integral of f.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s09',
'proof',
'Geometry behind the integral test',
$mathbody$
## Geometry behind the integral test

Monotonicity lets rectangles bound integral strips above and below.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s10',
'proof',
'p-series from the integral test',
$mathbody$
## p-series from the integral test

sum 1/n^p converges exactly when p>1.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s11',
'application',
'Integral-test remainder bounds',
$mathbody$
## Integral-test remainder bounds

Tail integrals provide upper and lower bounds on truncation error.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s12',
'theory',
'Ratio test',
$mathbody$
## Ratio test

If lim a_{n+1}/a_n=L<1 the positive series converges; if L>1 it diverges; L=1 is inconclusive.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s13',
'worked_example',
'Factorials suggest ratios',
$mathbody$
## Factorials suggest ratios

Terms involving factorials often simplify dramatically after taking consecutive ratios.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s14',
'theory',
'Root test',
$mathbody$
## Root test

If limsup (a_n)^(1/n)=L<1 the series converges; L>1 gives divergence; L=1 is inconclusive.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s15',
'worked_example',
'Nth powers suggest roots',
$mathbody$
## Nth powers suggest roots

((2n+1)/(3n+4))^n has nth-root limit 2/3, so the series converges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s16',
'orientation',
'Choosing a positive-series test',
$mathbody$
## Choosing a positive-series test

Use asymptotic structure to select comparison, integral, ratio or root methods.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s17',
'misconception',
'Inconclusive does not mean divergent',
$mathbody$
## Inconclusive does not mean divergent

Ratio or root limit equal to one means only that another method is required.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'math-ug-101-l33-s18',
'orientation',
'Positive-series synthesis',
$mathbody$
## Positive-series synthesis

Correct test selection requires theorem hypotheses, valid asymptotic reasoning and precise interpretation.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
$mathbody$,
180,
'draft'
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a conceptual problem that forces the learner to identify the relevant convergence definition before computation. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Definition discipline',
'teaching_strategy',
'Require the formal definition or theorem hypotheses before accepting symbolic manipulation. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Proof architecture',
'teaching_strategy',
'Separate existence, bounds, monotonicity, comparison and limit-identification steps explicitly. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Counterexample check',
'misconception',
'Use a nearby false converse or failed implication to prevent theorem overgeneralisation. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Method selection',
'teaching_strategy',
'Ask why the chosen method is structurally appropriate before calculation begins. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Hypothesis audit',
'teaching_strategy',
'Require every theorem hypothesis to be checked rather than inferred from appearance. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Error diagnosis',
'teaching_strategy',
'Ask learners to identify the exact invalid logical step in a deliberately flawed convergence argument. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid calculation, proof-level reasoning and interpretation of the conclusion. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Advanced extension',
'teaching_strategy',
'Connect this lesson to later real analysis without replacing the undergraduate framework. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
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
  and m.module_key='M06'
  and l.lesson_number=33
),
'Retrieval challenge',
'teaching_strategy',
'Mix several superficially similar examples so the learner must choose the convergence tool independently. Apply this specifically to Lesson 33: Positive-Series Convergence Tests.',
'draft',
100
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s01',
'orientation',
'Sign changes create new phenomena',
$mathbody$
## Sign changes create new phenomena

Cancellation may produce convergence even when absolute magnitudes are not summable.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s02',
'theory',
'Absolute convergence',
$mathbody$
## Absolute convergence

sum a_n is absolutely convergent when sum |a_n| converges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s03',
'proof',
'Absolute convergence implies convergence',
$mathbody$
## Absolute convergence implies convergence

|sum_{k=n}^m a_k|<=sum_{k=n}^m |a_k|, so Cauchy tails of the absolute series control the original series.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s04',
'theory',
'Conditional convergence',
$mathbody$
## Conditional convergence

A conditionally convergent series converges while its absolute-value series diverges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s05',
'theory',
'Alternating-series criterion',
$mathbody$
## Alternating-series criterion

If b_n>=0 decreases eventually and b_n->0, then sum (-1)^(n-1)b_n converges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s06',
'proof',
'Proof with even and odd partial sums',
$mathbody$
## Proof with even and odd partial sums

Even and odd partial sums form monotone bounding subsequences whose gap tends to zero.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s07',
'orientation',
'Nested alternating partial sums',
$mathbody$
## Nested alternating partial sums

The two partial-sum subsequences approach the same limit from opposite sides.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s08',
'worked_example',
'Alternating harmonic series',
$mathbody$
## Alternating harmonic series

sum (-1)^(n-1)/n converges conditionally.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s09',
'worked_example',
'Absolute convergence example',
$mathbody$
## Absolute convergence example

sum (-1)^n/n^2 converges absolutely because sum 1/n^2 converges.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s10',
'theory',
'Alternating-series error bound',
$mathbody$
## Alternating-series error bound

If S_N is the Nth partial sum, then |S-S_N|<=b_{N+1}.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s11',
'worked_example',
'Choosing enough terms',
$mathbody$
## Choosing enough terms

Require the first omitted magnitude to be below the desired tolerance.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s12',
'application',
'Test absolute values with positive-series tools',
$mathbody$
## Test absolute values with positive-series tools

Comparison, integral, ratio and root tests apply directly to the absolute-value series.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s13',
'worked_example',
'Alternating factorial structure',
$mathbody$
## Alternating factorial structure

Alternating signs do not prevent using the ratio test on absolute values first.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s14',
'misconception',
'Alternation alone is insufficient',
$mathbody$
## Alternation alone is insufficient

The magnitudes must tend to zero and satisfy the required eventual decrease.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s15',
'theory',
'Conditional convergence is less stable',
$mathbody$
## Conditional convergence is less stable

Conditionally convergent real series can change value under rearrangement.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s16',
'orientation',
'Convergence hierarchy',
$mathbody$
## Convergence hierarchy

Absolute convergence is stronger than ordinary convergence; conditional convergence is convergence without absolute convergence.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s17',
'application',
'Classification workflow',
$mathbody$
## Classification workflow

Test absolute convergence first; if it fails, test the original series for conditional convergence.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'math-ug-101-l34-s18',
'orientation',
'M06 synthesis',
$mathbody$
## M06 synthesis

Improper integrals, sequences and series are unified by rigorous limiting processes and convergence criteria.

### Mathematical focus

This section should be read as a convergence argument rather than a pattern-matching exercise. State the relevant definition or theorem, verify its hypotheses, perform the limiting or comparison step, and explain exactly what the conclusion establishes.

### Reasoning standard

A complete solution should distinguish carefully between:

- a candidate value and an established limit;
- necessary and sufficient conditions;
- finite algebraic manipulation and the limiting process;
- convergence, divergence and an inconclusive test.

### Check

Explain why the conclusion would fail if one of the essential hypotheses were removed, and identify a nearby counterexample whenever possible.

### Forward connection

This result feeds directly into later power-series and Taylor-series analysis, where convergence determines whether infinite algebraic representations genuinely define functions.
$mathbody$,
180,
'draft'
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a conceptual problem that forces the learner to identify the relevant convergence definition before computation. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Definition discipline',
'teaching_strategy',
'Require the formal definition or theorem hypotheses before accepting symbolic manipulation. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Proof architecture',
'teaching_strategy',
'Separate existence, bounds, monotonicity, comparison and limit-identification steps explicitly. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Counterexample check',
'misconception',
'Use a nearby false converse or failed implication to prevent theorem overgeneralisation. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Method selection',
'teaching_strategy',
'Ask why the chosen method is structurally appropriate before calculation begins. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Hypothesis audit',
'teaching_strategy',
'Require every theorem hypothesis to be checked rather than inferred from appearance. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Error diagnosis',
'teaching_strategy',
'Ask learners to identify the exact invalid logical step in a deliberately flawed convergence argument. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid calculation, proof-level reasoning and interpretation of the conclusion. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Advanced extension',
'teaching_strategy',
'Connect this lesson to later real analysis without replacing the undergraduate framework. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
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
  and m.module_key='M06'
  and l.lesson_number=34
),
'Retrieval challenge',
'teaching_strategy',
'Mix several superficially similar examples so the learner must choose the convergence tool independently. Apply this specifically to Lesson 34: Absolute, Conditional & Alternating Convergence.',
'draft',
100
);


do $verify$
declare
  v_sections int;
  v_ti int;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M06';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M06';

  if v_sections<>108 then
    raise exception 'M06 expected 108 sections, found %',v_sections;
  end if;

  if v_ti<>60 then
    raise exception 'M06 expected 60 TI records, found %',v_ti;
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
        and m.module_key='M06'
      group by l.lesson_number
    ) q
    where n<>18
  ) then
    raise exception 'M06 section distribution failure';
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
        and m.module_key='M06'
      group by l.lesson_number
    ) q
    where n<>10
  ) then
    raise exception 'M06 TI distribution failure';
  end if;
end;
$verify$;

commit;
