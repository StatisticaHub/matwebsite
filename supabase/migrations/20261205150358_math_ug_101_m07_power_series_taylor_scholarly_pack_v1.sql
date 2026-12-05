
-- ============================================================
-- MATH-UG-101 · M07
-- Power Series & Taylor Analysis
-- Rich Scholarly Pack v1
-- 5 lessons · 90 sections · 50 TI · 15 visuals
-- ============================================================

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
    and m.module_key='M07'
    and (
      (l.lesson_number=35 and l.slug='math-ug-101-l35' and l.title='Power Series & Radius of Convergence') or
      (l.lesson_number=36 and l.slug='math-ug-101-l36' and l.title='Differentiating & Integrating Power Series') or
      (l.lesson_number=37 and l.slug='math-ug-101-l37' and l.title='Taylor Polynomials & Taylor''s Theorem') or
      (l.lesson_number=38 and l.slug='math-ug-101-l38' and l.title='Taylor & Maclaurin Series Representations') or
      (l.lesson_number=39 and l.slug='math-ug-101-l39' and l.title='Approximation, Error & Asymptotic Reasoning')
    );

  if v_lessons<>5 then
    raise exception 'M07 exact lesson identity gate failed: found %',v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M07';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M07';

  if v_sections<>0 or v_ti<>0 then
    raise exception 'M07 requires empty shell. sections=%, TI=%',v_sections,v_ti;
  end if;
end;
$identity$;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=335,
    tutor_focus='Emphasise theorem hypotheses, convergence domains, proof architecture, representation versus formal manipulation, and explicit remainder or error control.',
    student_focus='Determine convergence rigorously, manipulate power series only where justified, construct Taylor representations, and quantify approximation error.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=335,
    tutor_focus='Emphasise theorem hypotheses, convergence domains, proof architecture, representation versus formal manipulation, and explicit remainder or error control.',
    student_focus='Determine convergence rigorously, manipulate power series only where justified, construct Taylor representations, and quantify approximation error.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=350,
    tutor_focus='Emphasise theorem hypotheses, convergence domains, proof architecture, representation versus formal manipulation, and explicit remainder or error control.',
    student_focus='Determine convergence rigorously, manipulate power series only where justified, construct Taylor representations, and quantify approximation error.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=335,
    tutor_focus='Emphasise theorem hypotheses, convergence domains, proof architecture, representation versus formal manipulation, and explicit remainder or error control.',
    student_focus='Determine convergence rigorously, manipulate power series only where justified, construct Taylor representations, and quantify approximation error.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=350,
    tutor_focus='Emphasise theorem hypotheses, convergence domains, proof architecture, representation versus formal manipulation, and explicit remainder or error control.',
    student_focus='Determine convergence rigorously, manipulate power series only where justified, construct Taylor representations, and quantify approximation error.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M07'
  and l.lesson_number=39;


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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s01',
'orientation',
'From numerical series to functions',
$mathbody$
## From numerical series to functions

A power series is an infinite series whose terms depend on a variable. Its convergence can change as x changes.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s02',
'theory',
'General power-series form',
$mathbody$
## General power-series form

A power series centred at a has the form \sum_{n=0}^\infty c_n(x-a)^n.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s03',
'theory',
'Convergence at the centre',
$mathbody$
## Convergence at the centre

At x=a all positive-power terms vanish, so every power series converges at its centre whenever c_0 is finite.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s04',
'theory',
'The radius-of-convergence principle',
$mathbody$
## The radius-of-convergence principle

Every power series has a radius R such that it converges absolutely inside |x-a|<R and diverges outside |x-a|>R.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s05',
'proof',
'Why convergence propagates inward',
$mathbody$
## Why convergence propagates inward

Once a power series converges at one nonzero distance from its centre, comparison with a geometric series forces absolute convergence at every smaller distance.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s06',
'proof',
'Why divergence propagates outward',
$mathbody$
## Why divergence propagates outward

If the series converged farther from the centre than a known divergent point, inward propagation would contradict divergence at the nearer point.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s07',
'orientation',
'Interval versus radius of convergence',
$mathbody$
## Interval versus radius of convergence

The radius determines the open interval; endpoints must always be tested separately.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s08',
'worked_example',
'Geometric power series',
$mathbody$
## Geometric power series

\sum x^n converges for |x|<1 and diverges for |x|>=1.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s09',
'worked_example',
'Shifted geometric series',
$mathbody$
## Shifted geometric series

\sum ((x-2)/3)^n converges for |x-2|<3.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s10',
'theory',
'Ratio-test method',
$mathbody$
## Ratio-test method

For \sum c_n(x-a)^n, examine |c_{n+1}(x-a)^{n+1}/(c_n(x-a)^n)|.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s11',
'worked_example',
'Factorial coefficients',
$mathbody$
## Factorial coefficients

Power series containing factorial coefficients often simplify strongly under the ratio test.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s12',
'theory',
'Root-test method',
$mathbody$
## Root-test method

The root test examines limsup |c_n|^(1/n)|x-a| and gives the radius directly.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s13',
'theory',
'Cauchy-Hadamard formula',
$mathbody$
## Cauchy-Hadamard formula

1/R = limsup_{n->infinity}|c_n|^(1/n), with the usual interpretations when the limsup is zero or infinite.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s14',
'worked_example',
'Endpoint asymmetry',
$mathbody$
## Endpoint asymmetry

Two endpoints at equal distance from the centre may behave differently because the resulting numerical series may be different.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s15',
'application',
'Power series define functions',
$mathbody$
## Power series define functions

Inside the convergence interval a power series is not merely a formal expression; it defines a genuine real-valued function.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s16',
'misconception',
'Endpoint behaviour is not encoded by R',
$mathbody$
## Endpoint behaviour is not encoded by R

The radius alone never decides whether x=a-R or x=a+R belongs to the interval.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s17',
'misconception',
'Convergence-set misconceptions',
$mathbody$
## Convergence-set misconceptions

Do not confuse radius, interval, centre, endpoint inclusion or absolute convergence.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'math-ug-101-l35-s18',
'orientation',
'Lesson synthesis',
$mathbody$
## Lesson synthesis

Power-series analysis separates interior convergence from endpoint analysis and prepares for termwise operations.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Opening diagnostic',
'diagnostic_question',
'Start with a problem that distinguishes formal algebra from a justified convergence statement. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Definition discipline',
'teaching_strategy',
'Require the precise convergence or Taylor definition before symbolic manipulation. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Hypothesis audit',
'teaching_strategy',
'Ask explicitly where the theorem or representation is valid and what happens at boundaries. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Proof architecture',
'teaching_strategy',
'Separate coefficient calculation, convergence, representation and error control into distinct logical steps. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Counterexample check',
'misconception',
'Use a nearby failure case to prevent overgeneralisation of power-series or Taylor arguments. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Method selection',
'teaching_strategy',
'Require a reason for choosing ratio test, root test, endpoint testing, Taylor order or remainder method. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Error-control strategy',
'teaching_strategy',
'Do not accept an approximation without a numerical or asymptotic statement about its remainder. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statements, valid convergence reasoning, correct calculations and interpretation. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Advanced extension',
'teaching_strategy',
'Connect the lesson to analyticity and later real analysis while preserving the undergraduate scope. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=35
),
'Retrieval challenge',
'teaching_strategy',
'Mix examples with similar algebraic appearance but different convergence or approximation behaviour. Apply this specifically to Lesson 35: Power Series & Radius of Convergence.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s01',
'orientation',
'Power series behave like infinite polynomials inside their radius',
$mathbody$
## Power series behave like infinite polynomials inside their radius

Inside the convergence interval, power series can be differentiated and integrated term by term.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s02',
'theory',
'Termwise differentiation theorem',
$mathbody$
## Termwise differentiation theorem

If \sum c_n(x-a)^n has radius R, then inside |x-a|<R its derivative is \sum_{n=1}^\infty n c_n(x-a)^{n-1}.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s03',
'theory',
'Termwise integration theorem',
$mathbody$
## Termwise integration theorem

Inside |x-a|<R, an antiderivative is C+\sum_{n=0}^\infty c_n(x-a)^{n+1}/(n+1).

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s04',
'proof',
'Why the radius is preserved',
$mathbody$
## Why the radius is preserved

Differentiating or integrating multiplies or divides coefficients by polynomial factors in n, which do not alter the exponential growth rate controlling R.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s05',
'orientation',
'Same radius, different endpoints',
$mathbody$
## Same radius, different endpoints

Termwise differentiation preserves the radius but may change convergence at endpoints.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s06',
'worked_example',
'Differentiate the geometric series',
$mathbody$
## Differentiate the geometric series

From 1/(1-x)=\sum x^n obtain 1/(1-x)^2=\sum_{n=1}^\infty n x^{n-1}.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s07',
'worked_example',
'Integrate the geometric series',
$mathbody$
## Integrate the geometric series

Integrating \sum x^n gives -ln(1-x)=\sum_{n=1}^\infty x^n/n for |x|<1.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s08',
'application',
'Generating related sums',
$mathbody$
## Generating related sums

Known series can be differentiated, integrated, multiplied by powers of x, or shifted to construct new identities.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s09',
'worked_example',
'Evaluating numerical series from function identities',
$mathbody$
## Evaluating numerical series from function identities

Once a valid representation is known, substituting an interior value can evaluate nontrivial convergent numerical series.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s10',
'theory',
'Repeated differentiation',
$mathbody$
## Repeated differentiation

Repeated termwise differentiation generates factorial-like coefficients and connects directly to Taylor coefficients.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s11',
'theory',
'Repeated integration',
$mathbody$
## Repeated integration

Repeated integration increases powers and can generate families of antiderivative series.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s12',
'theory',
'Uniform convergence preview',
$mathbody$
## Uniform convergence preview

Termwise operations are justified by deeper convergence structure; pointwise convergence alone is not generally enough for arbitrary function sequences.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s13',
'misconception',
'Formal manipulation outside the interval',
$mathbody$
## Formal manipulation outside the interval

A power-series identity is valid only where the relevant series converges to the function.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s14',
'misconception',
'Endpoint inheritance is unsafe',
$mathbody$
## Endpoint inheritance is unsafe

Never assume differentiated or integrated series keep the same endpoint behaviour.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s15',
'application',
'Differential-equation viewpoint',
$mathbody$
## Differential-equation viewpoint

Power-series differentiation allows unknown functions in differential equations to be represented by coefficient recurrences.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s16',
'application',
'Series as computational objects',
$mathbody$
## Series as computational objects

Termwise integration and differentiation support symbolic approximation and numerical evaluation.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s17',
'worked_example',
'Recovering logarithmic series',
$mathbody$
## Recovering logarithmic series

The logarithm series illustrates how integration can create conditional endpoint behaviour from an absolutely convergent interior.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'math-ug-101-l36-s18',
'orientation',
'Lesson synthesis',
$mathbody$
## Lesson synthesis

Termwise calculus turns one known power series into an entire family of function representations.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Opening diagnostic',
'diagnostic_question',
'Start with a problem that distinguishes formal algebra from a justified convergence statement. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Definition discipline',
'teaching_strategy',
'Require the precise convergence or Taylor definition before symbolic manipulation. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Hypothesis audit',
'teaching_strategy',
'Ask explicitly where the theorem or representation is valid and what happens at boundaries. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Proof architecture',
'teaching_strategy',
'Separate coefficient calculation, convergence, representation and error control into distinct logical steps. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Counterexample check',
'misconception',
'Use a nearby failure case to prevent overgeneralisation of power-series or Taylor arguments. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Method selection',
'teaching_strategy',
'Require a reason for choosing ratio test, root test, endpoint testing, Taylor order or remainder method. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Error-control strategy',
'teaching_strategy',
'Do not accept an approximation without a numerical or asymptotic statement about its remainder. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statements, valid convergence reasoning, correct calculations and interpretation. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Advanced extension',
'teaching_strategy',
'Connect the lesson to analyticity and later real analysis while preserving the undergraduate scope. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=36
),
'Retrieval challenge',
'teaching_strategy',
'Mix examples with similar algebraic appearance but different convergence or approximation behaviour. Apply this specifically to Lesson 36: Differentiating & Integrating Power Series.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s01',
'orientation',
'Local polynomial approximation beyond linearisation',
$mathbody$
## Local polynomial approximation beyond linearisation

Taylor polynomials extend the local-linear idea by matching higher derivatives at one point.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s02',
'theory',
'Taylor polynomial definition',
$mathbody$
## Taylor polynomial definition

P_n(x)=\sum_{k=0}^n f^{(k)}(a)(x-a)^k/k!.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s03',
'theory',
'Why the factorial appears',
$mathbody$
## Why the factorial appears

The kth derivative of (x-a)^k at a equals k!, so division by k! normalises the coefficient.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s04',
'theory',
'Derivative matching property',
$mathbody$
## Derivative matching property

P_n^{(k)}(a)=f^{(k)}(a) for k=0,...,n.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s05',
'worked_example',
'Quadratic approximation',
$mathbody$
## Quadratic approximation

P_2(x)=f(a)+f'(a)(x-a)+f''(a)(x-a)^2/2.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s06',
'worked_example',
'Maclaurin polynomial for exponential',
$mathbody$
## Maclaurin polynomial for exponential

For e^x, all derivatives at zero equal 1.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s07',
'worked_example',
'Maclaurin polynomial for sine',
$mathbody$
## Maclaurin polynomial for sine

Only odd derivatives contribute to the sine expansion at zero.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s08',
'worked_example',
'Maclaurin polynomial for cosine',
$mathbody$
## Maclaurin polynomial for cosine

Only even powers occur because odd derivatives vanish at zero.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s09',
'theory',
'Taylor''s theorem with Lagrange remainder',
$mathbody$
## Taylor's theorem with Lagrange remainder

f(x)=P_n(x)+R_n(x), with R_n(x)=f^{(n+1)}(\xi)(x-a)^{n+1}/(n+1)! for some \xi between a and x.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s10',
'proof',
'Meaning of the remainder',
$mathbody$
## Meaning of the remainder

The remainder is not decoration: it quantifies exactly how far the polynomial may lie from the function.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s11',
'application',
'Bounding the remainder',
$mathbody$
## Bounding the remainder

If |f^{(n+1)}(t)|<=M on the relevant interval, then |R_n(x)|<=M|x-a|^{n+1}/(n+1)!.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s12',
'worked_example',
'Error bound for e^x',
$mathbody$
## Error bound for e^x

Derivative bounds on a finite interval give explicit guarantees for exponential approximation.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s13',
'worked_example',
'Approximating sine near zero',
$mathbody$
## Approximating sine near zero

The bounded derivatives of sine and cosine make remainder control especially clean.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s14',
'theory',
'Taylor polynomial versus Taylor series',
$mathbody$
## Taylor polynomial versus Taylor series

A finite polynomial approximation is always defined; equality with the infinite Taylor series is a separate convergence question.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s15',
'misconception',
'Smooth does not automatically mean analytic',
$mathbody$
## Smooth does not automatically mean analytic

A function may possess derivatives of every order while failing to equal its Taylor series away from the expansion point.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s16',
'application',
'Choosing the order',
$mathbody$
## Choosing the order

Approximation order should be chosen from a required error tolerance, not by habit.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s17',
'orientation',
'Geometric view of higher-order contact',
$mathbody$
## Geometric view of higher-order contact

Higher-degree Taylor polynomials share more derivative information with the function at the centre.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'math-ug-101-l37-s18',
'orientation',
'Lesson synthesis',
$mathbody$
## Lesson synthesis

Taylor's theorem turns derivative information into a controlled polynomial approximation with explicit remainder.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Opening diagnostic',
'diagnostic_question',
'Start with a problem that distinguishes formal algebra from a justified convergence statement. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Definition discipline',
'teaching_strategy',
'Require the precise convergence or Taylor definition before symbolic manipulation. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Hypothesis audit',
'teaching_strategy',
'Ask explicitly where the theorem or representation is valid and what happens at boundaries. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Proof architecture',
'teaching_strategy',
'Separate coefficient calculation, convergence, representation and error control into distinct logical steps. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Counterexample check',
'misconception',
'Use a nearby failure case to prevent overgeneralisation of power-series or Taylor arguments. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Method selection',
'teaching_strategy',
'Require a reason for choosing ratio test, root test, endpoint testing, Taylor order or remainder method. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Error-control strategy',
'teaching_strategy',
'Do not accept an approximation without a numerical or asymptotic statement about its remainder. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statements, valid convergence reasoning, correct calculations and interpretation. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Advanced extension',
'teaching_strategy',
'Connect the lesson to analyticity and later real analysis while preserving the undergraduate scope. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=37
),
'Retrieval challenge',
'teaching_strategy',
'Mix examples with similar algebraic appearance but different convergence or approximation behaviour. Apply this specifically to Lesson 37: Taylor Polynomials & Taylor''s Theorem.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s01',
'orientation',
'From Taylor polynomials to infinite representations',
$mathbody$
## From Taylor polynomials to infinite representations

A Taylor series is the infinite series suggested by all derivative data at one centre.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s02',
'theory',
'Taylor-series definition',
$mathbody$
## Taylor-series definition

\sum_{n=0}^\infty f^{(n)}(a)(x-a)^n/n!.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s03',
'theory',
'Maclaurin series',
$mathbody$
## Maclaurin series

A Taylor series centred at zero is called a Maclaurin series.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s04',
'theory',
'Representation requires remainder tending to zero',
$mathbody$
## Representation requires remainder tending to zero

f(x)=\sum f^{(n)}(a)(x-a)^n/n! only where R_n(x)->0.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s05',
'proof',
'Exponential representation',
$mathbody$
## Exponential representation

Taylor's remainder can be bounded to prove that the Maclaurin series of e^x converges to e^x for every real x.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s06',
'proof',
'Sine representation',
$mathbody$
## Sine representation

Bounded derivatives and factorial growth force the sine remainder to zero for every real x.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s07',
'proof',
'Cosine representation',
$mathbody$
## Cosine representation

The same remainder argument proves the cosine series globally.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s08',
'worked_example',
'Standard exponential series',
$mathbody$
## Standard exponential series

e^x=\sum_{n=0}^\infty x^n/n!.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s09',
'worked_example',
'Standard sine series',
$mathbody$
## Standard sine series

\sin x=\sum_{n=0}^\infty (-1)^n x^{2n+1}/(2n+1)!.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s10',
'worked_example',
'Standard cosine series',
$mathbody$
## Standard cosine series

\cos x=\sum_{n=0}^\infty (-1)^n x^{2n}/(2n)!.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s11',
'worked_example',
'Logarithm from integration',
$mathbody$
## Logarithm from integration

\ln(1+x)=\sum_{n=1}^\infty (-1)^{n-1}x^n/n in its appropriate interval.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s12',
'worked_example',
'Rational-function series',
$mathbody$
## Rational-function series

1/(1+x)=\sum (-1)^n x^n for |x|<1.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s13',
'application',
'Series substitution',
$mathbody$
## Series substitution

Replacing x by another expression creates new local representations provided the substituted expression remains within the convergence region.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s14',
'application',
'Multiplying power series',
$mathbody$
## Multiplying power series

Cauchy products generate coefficients for products of analytic functions.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s15',
'application',
'Composing standard series',
$mathbody$
## Composing standard series

Known expansions can be combined to approximate composite functions locally.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s16',
'misconception',
'A Taylor series need not equal its generating function everywhere',
$mathbody$
## A Taylor series need not equal its generating function everywhere

Coefficient construction and function representation are distinct claims.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s17',
'misconception',
'Convergence and representation are separate',
$mathbody$
## Convergence and representation are separate

A Taylor series can converge at x without necessarily converging to the original function there.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'math-ug-101-l38-s18',
'orientation',
'Lesson synthesis',
$mathbody$
## Lesson synthesis

Standard Taylor representations create a reusable library for symbolic manipulation and approximation.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Opening diagnostic',
'diagnostic_question',
'Start with a problem that distinguishes formal algebra from a justified convergence statement. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Definition discipline',
'teaching_strategy',
'Require the precise convergence or Taylor definition before symbolic manipulation. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Hypothesis audit',
'teaching_strategy',
'Ask explicitly where the theorem or representation is valid and what happens at boundaries. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Proof architecture',
'teaching_strategy',
'Separate coefficient calculation, convergence, representation and error control into distinct logical steps. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Counterexample check',
'misconception',
'Use a nearby failure case to prevent overgeneralisation of power-series or Taylor arguments. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Method selection',
'teaching_strategy',
'Require a reason for choosing ratio test, root test, endpoint testing, Taylor order or remainder method. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Error-control strategy',
'teaching_strategy',
'Do not accept an approximation without a numerical or asymptotic statement about its remainder. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statements, valid convergence reasoning, correct calculations and interpretation. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Advanced extension',
'teaching_strategy',
'Connect the lesson to analyticity and later real analysis while preserving the undergraduate scope. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=38
),
'Retrieval challenge',
'teaching_strategy',
'Mix examples with similar algebraic appearance but different convergence or approximation behaviour. Apply this specifically to Lesson 38: Taylor & Maclaurin Series Representations.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s01',
'orientation',
'Approximation must come with an error argument',
$mathbody$
## Approximation must come with an error argument

A decimal answer without a bound is not the same as a controlled approximation.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s02',
'theory',
'Local asymptotic notation',
$mathbody$
## Local asymptotic notation

f(x)=g(x)+O((x-a)^k) records the scale of the neglected remainder.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s03',
'theory',
'Little-o notation',
$mathbody$
## Little-o notation

f(x)=g(x)+o((x-a)^k) means the error is negligible relative to (x-a)^k.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s04',
'theory',
'Leading-order behaviour',
$mathbody$
## Leading-order behaviour

The first nonzero Taylor term often determines local sign, growth and comparative size.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s05',
'worked_example',
'Small-angle approximation',
$mathbody$
## Small-angle approximation

\sin x=x-x^3/6+O(x^5), hence \sin x~x as x->0.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s06',
'worked_example',
'Cosine approximation',
$mathbody$
## Cosine approximation

\cos x=1-x^2/2+O(x^4).

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s07',
'worked_example',
'Exponential approximation',
$mathbody$
## Exponential approximation

e^x=1+x+x^2/2+O(x^3) near zero.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s08',
'worked_example',
'Logarithmic approximation',
$mathbody$
## Logarithmic approximation

\ln(1+x)=x-x^2/2+x^3/3+O(x^4) near zero.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s09',
'application',
'Evaluating difficult limits',
$mathbody$
## Evaluating difficult limits

Taylor expansions can expose cancellation and the first surviving order in indeterminate limits.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s10',
'worked_example',
'Cancellation in a limit',
$mathbody$
## Cancellation in a limit

1-\cos x behaves like x^2/2 near zero.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s11',
'application',
'Numerical approximation',
$mathbody$
## Numerical approximation

Choose the polynomial degree so the proven remainder bound falls below the requested tolerance.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s12',
'application',
'Relative versus absolute error',
$mathbody$
## Relative versus absolute error

An approximation can have small absolute error but poor relative error when the true quantity is near zero.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s13',
'theory',
'Asymptotic equivalence',
$mathbody$
## Asymptotic equivalence

f(x)~g(x) means f(x)/g(x)->1 in the relevant limit.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s14',
'theory',
'Dominant-balance reasoning',
$mathbody$
## Dominant-balance reasoning

Among several terms, the lowest surviving local order often controls the asymptotic behaviour.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s15',
'misconception',
'Truncating a series is not automatically accurate',
$mathbody$
## Truncating a series is not automatically accurate

Accuracy depends on location, order and a justified remainder estimate.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s16',
'misconception',
'More terms do not rescue use outside the convergence region',
$mathbody$
## More terms do not rescue use outside the convergence region

A divergent power-series representation is not made valid by taking many terms.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s17',
'application',
'Approximation workflow',
$mathbody$
## Approximation workflow

Identify centre, choose order, compute polynomial, establish derivative bound, verify tolerance, then interpret.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'math-ug-101-l39-s18',
'orientation',
'M07 synthesis',
$mathbody$
## M07 synthesis

Power series and Taylor analysis unite convergence, differentiation, integration, approximation and rigorous error control.

### Mathematical structure

Treat every infinite expression as a convergence statement, not merely as formal algebra. Identify the centre, convergence domain, theorem hypotheses and the operation being justified.

### Proof or derivation standard

A strong solution should distinguish among:

- constructing coefficients;
- proving convergence;
- proving equality with a function;
- performing termwise calculus;
- bounding the remainder;
- interpreting the approximation.

### Worked reasoning prompt

Explain what would need to be checked before using this result at a boundary point or outside the immediate neighbourhood of the expansion centre.

### Counterexample discipline

Identify at least one way the conclusion could fail if a convergence condition, derivative bound or representation assumption were omitted.

### Forward connection

These ideas prepare the rigorous real-analysis material that follows, where pointwise convergence, uniform convergence and function approximation require even more careful control.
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Opening diagnostic',
'diagnostic_question',
'Start with a problem that distinguishes formal algebra from a justified convergence statement. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Definition discipline',
'teaching_strategy',
'Require the precise convergence or Taylor definition before symbolic manipulation. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Hypothesis audit',
'teaching_strategy',
'Ask explicitly where the theorem or representation is valid and what happens at boundaries. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Proof architecture',
'teaching_strategy',
'Separate coefficient calculation, convergence, representation and error control into distinct logical steps. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Counterexample check',
'misconception',
'Use a nearby failure case to prevent overgeneralisation of power-series or Taylor arguments. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Method selection',
'teaching_strategy',
'Require a reason for choosing ratio test, root test, endpoint testing, Taylor order or remainder method. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Error-control strategy',
'teaching_strategy',
'Do not accept an approximation without a numerical or asymptotic statement about its remainder. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statements, valid convergence reasoning, correct calculations and interpretation. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Advanced extension',
'teaching_strategy',
'Connect the lesson to analyticity and later real analysis while preserving the undergraduate scope. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
  and m.module_key='M07'
  and l.lesson_number=39
),
'Retrieval challenge',
'teaching_strategy',
'Mix examples with similar algebraic appearance but different convergence or approximation behaviour. Apply this specifically to Lesson 39: Approximation, Error & Asymptotic Reasoning.',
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
    and m.module_key='M07';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M07';

  if v_sections<>90 then
    raise exception 'M07 expected 90 sections, found %',v_sections;
  end if;

  if v_ti<>50 then
    raise exception 'M07 expected 50 TI records, found %',v_ti;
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
        and m.module_key='M07'
      group by l.lesson_number
    ) q
    where n<>18
  ) then
    raise exception 'M07 section distribution failure';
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
        and m.module_key='M07'
      group by l.lesson_number
    ) q
    where n<>10
  ) then
    raise exception 'M07 TI distribution failure';
  end if;

  if exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    where c.code='MATH-UG-101'
      and m.module_key='M07'
      and l.lifecycle_status<>'draft'
  ) then
    raise exception 'M07 lessons must remain draft';
  end if;

end;
$verify$;

commit;
