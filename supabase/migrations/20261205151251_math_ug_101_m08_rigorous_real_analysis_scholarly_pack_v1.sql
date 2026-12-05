
-- ============================================================
-- MATH-UG-101 · M08
-- Rigorous Real Analysis Foundations
-- 6 lessons · 108 sections · 60 TI · 18 visuals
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
    and m.module_key='M08'
    and (
      (l.lesson_number=40 and l.slug='math-ug-101-l40' and l.title='Completeness & the Least-Upper-Bound Property') or
      (l.lesson_number=41 and l.slug='math-ug-101-l41' and l.title='Subsequences & Bolzano-Weierstrass') or
      (l.lesson_number=42 and l.slug='math-ug-101-l42' and l.title='Cauchy Sequences & Completeness') or
      (l.lesson_number=43 and l.slug='math-ug-101-l43' and l.title='Rigorous Continuity & Compact-Interval Theorems') or
      (l.lesson_number=44 and l.slug='math-ug-101-l44' and l.title='Rigorous Differentiability & Mean-Value Arguments') or
      (l.lesson_number=45 and l.slug='math-ug-101-l45' and l.title='Riemann Integrability & Rigorous Integration')
    );

  if v_lessons<>6 then
    raise exception 'M08 identity gate failed: found % exact lessons',v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101' and m.module_key='M08';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101' and m.module_key='M08';

  if v_sections<>0 or v_ti<>0 then
    raise exception 'M08 requires empty shell. sections=%, TI=%',v_sections,v_ti;
  end if;

end;
$identity$;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=380,
    tutor_focus='Teach theorem-level real analysis with explicit quantifiers, hypotheses, proof architecture, completeness dependencies and counterexamples.',
    student_focus='Construct rigorous proofs, verify hypotheses precisely, use completeness and compactness arguments, and distinguish computation from proof.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=370,
    tutor_focus='Teach theorem-level real analysis with explicit quantifiers, hypotheses, proof architecture, completeness dependencies and counterexamples.',
    student_focus='Construct rigorous proofs, verify hypotheses precisely, use completeness and compactness arguments, and distinguish computation from proof.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=375,
    tutor_focus='Teach theorem-level real analysis with explicit quantifiers, hypotheses, proof architecture, completeness dependencies and counterexamples.',
    student_focus='Construct rigorous proofs, verify hypotheses precisely, use completeness and compactness arguments, and distinguish computation from proof.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=390,
    tutor_focus='Teach theorem-level real analysis with explicit quantifiers, hypotheses, proof architecture, completeness dependencies and counterexamples.',
    student_focus='Construct rigorous proofs, verify hypotheses precisely, use completeness and compactness arguments, and distinguish computation from proof.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=390,
    tutor_focus='Teach theorem-level real analysis with explicit quantifiers, hypotheses, proof architecture, completeness dependencies and counterexamples.',
    student_focus='Construct rigorous proofs, verify hypotheses precisely, use completeness and compactness arguments, and distinguish computation from proof.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M08'
  and l.lesson_number=44;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=400,
    tutor_focus='Teach theorem-level real analysis with explicit quantifiers, hypotheses, proof architecture, completeness dependencies and counterexamples.',
    student_focus='Construct rigorous proofs, verify hypotheses precisely, use completeness and compactness arguments, and distinguish computation from proof.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M08'
  and l.lesson_number=45;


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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s01',
'orientation',
'Why completeness matters',
$mathbody$
## Why completeness matters

Many convergence theorems in calculus ultimately rely on a structural property of the real numbers: bounded nonempty sets possess suprema.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s02',
'theory',
'Upper bounds and least upper bounds',
$mathbody$
## Upper bounds and least upper bounds

A number M is an upper bound for A if x<=M for every x in A. The supremum sup A is the least such upper bound.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s03',
'theory',
'Lower bounds and infima',
$mathbody$
## Lower bounds and infima

The infimum is the greatest lower bound and is dual to the supremum.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s04',
'theory',
'Maximum versus supremum',
$mathbody$
## Maximum versus supremum

A maximum must belong to the set; a supremum need not.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s05',
'worked_example',
'A supremum not attained',
$mathbody$
## A supremum not attained

For A={x in R:x^2<2}, sup A=sqrt(2), but sqrt(2) is not in A.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s06',
'proof',
'Uniqueness of the supremum',
$mathbody$
## Uniqueness of the supremum

If two numbers were both least upper bounds, each would be less than or equal to the other.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s07',
'theory',
'Least-upper-bound property',
$mathbody$
## Least-upper-bound property

Every nonempty subset of R that is bounded above has a supremum in R.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s08',
'application',
'Monotone convergence revisited',
$mathbody$
## Monotone convergence revisited

An increasing bounded sequence converges because its set of values has a supremum.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s09',
'proof',
'Supremum proof of monotone convergence',
$mathbody$
## Supremum proof of monotone convergence

Let L=sup{a_n}. For epsilon>0, L-epsilon cannot be an upper bound, giving a late term above L-epsilon.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s10',
'theory',
'Completeness versus density',
$mathbody$
## Completeness versus density

Density of rationals and irrationals does not imply completeness.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s11',
'proof',
'Why Q is not complete',
$mathbody$
## Why Q is not complete

The rational set {q:q^2<2} is bounded above in Q but has no rational least upper bound.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s12',
'application',
'Completeness and nested approximation',
$mathbody$
## Completeness and nested approximation

Repeated interval refinement can approach a real number that may fail to belong to an incomplete number system.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s13',
'theory',
'Archimedean property',
$mathbody$
## Archimedean property

For every real x there exists n in N with n>x.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s14',
'proof',
'Deriving small reciprocals',
$mathbody$
## Deriving small reciprocals

From the Archimedean property, for epsilon>0 there exists n with 1/n<epsilon.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s15',
'application',
'Decimal approximation and completeness',
$mathbody$
## Decimal approximation and completeness

Increasing finite decimal truncations of a real number form bounded monotone sequences.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s16',
'misconception',
'Boundedness does not itself create a supremum in every number system',
$mathbody$
## Boundedness does not itself create a supremum in every number system

The least-upper-bound principle is a specific completeness property of R.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s17',
'proof',
'Infimum from supremum',
$mathbody$
## Infimum from supremum

The infimum property follows by applying the supremum property to the reflected set -A.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'math-ug-101-l40-s18',
'orientation',
'Completeness synthesis',
$mathbody$
## Completeness synthesis

Completeness supplies the hidden existence principle behind many limit, sequence and compactness arguments.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a theorem-choice problem requiring the learner to identify the exact definition or existence principle in use. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Quantifier discipline',
'teaching_strategy',
'Require quantifier order to be stated explicitly in epsilon, Cauchy and continuity arguments. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Hypothesis audit',
'teaching_strategy',
'Before applying any theorem, require every hypothesis to be checked line by line. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Proof architecture',
'teaching_strategy',
'Teach proofs as structured chains of definitions, auxiliary constructions, theorem use and conclusion. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Counterexample check',
'misconception',
'Pair each major theorem with a nearby failure case showing why its hypotheses matter. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Completeness connection',
'teaching_strategy',
'Make explicit when an argument depends on completeness rather than algebra alone. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Sequential reasoning',
'teaching_strategy',
'Use subsequences and Cauchy criteria as alternative lenses on convergence and compactness. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid proof structure, counterexample awareness and precise interpretation. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Advanced extension',
'teaching_strategy',
'Connect the material to later metric-space and measure-theoretic analysis without exceeding the course level. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=40
),
'Retrieval challenge',
'teaching_strategy',
'Mix proof problems so learners must identify whether the engine is completeness, compactness, MVT or integrability. Apply this specifically to Lesson 40: Completeness & the Least-Upper-Bound Property.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s01',
'orientation',
'Why subsequences matter',
$mathbody$
## Why subsequences matter

Subsequences isolate persistent behaviour inside a sequence and expose both convergence and divergence.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s02',
'theory',
'Formal definition of a subsequence',
$mathbody$
## Formal definition of a subsequence

A subsequence has the form a_{n_k} where n_1<n_2<... is a strictly increasing sequence of indices.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s03',
'proof',
'Subsequences of convergent sequences',
$mathbody$
## Subsequences of convergent sequences

If a_n->L, every subsequence a_{n_k}->L.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s04',
'worked_example',
'Even and odd subsequences',
$mathbody$
## Even and odd subsequences

For a_n=(-1)^n, the subsequences a_{2k}=1 and a_{2k-1}=-1 show divergence.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s05',
'theory',
'Accumulation values',
$mathbody$
## Accumulation values

A subsequential limit is any limit obtained from some convergent subsequence.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s06',
'application',
'Diagnosing oscillation',
$mathbody$
## Diagnosing oscillation

Different subsequential limits prove the original sequence cannot converge.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s07',
'theory',
'Bolzano-Weierstrass theorem',
$mathbody$
## Bolzano-Weierstrass theorem

Every bounded sequence in R has a convergent subsequence.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s08',
'proof',
'Interval-bisection proof idea',
$mathbody$
## Interval-bisection proof idea

Repeatedly choose a half-interval containing infinitely many sequence terms, producing nested intervals of shrinking length.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s09',
'proof',
'Constructing indices',
$mathbody$
## Constructing indices

Choose n_k strictly increasing so that a_{n_k} lies in the kth nested interval.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s10',
'proof',
'Why the extracted subsequence converges',
$mathbody$
## Why the extracted subsequence converges

Shrinking interval diameters force all sufficiently late extracted terms into every neighbourhood of the unique nested point.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s11',
'application',
'Bounded sequences need not converge',
$mathbody$
## Bounded sequences need not converge

Bolzano-Weierstrass guarantees a convergent subsequence, not convergence of the full sequence.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s12',
'theory',
'Monotone subsequence theorem',
$mathbody$
## Monotone subsequence theorem

Every real sequence contains a monotone subsequence.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s13',
'application',
'From monotone subsequences to Bolzano-Weierstrass',
$mathbody$
## From monotone subsequences to Bolzano-Weierstrass

A bounded monotone subsequence converges by monotone convergence.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s14',
'worked_example',
'Dense oscillation intuition',
$mathbody$
## Dense oscillation intuition

A bounded sequence can have many accumulation points while still possessing convergent subsequences.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s15',
'theory',
'Sequential compactness preview',
$mathbody$
## Sequential compactness preview

For closed bounded subsets of R, every sequence has a convergent subsequence whose limit remains in the set.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s16',
'misconception',
'Subsequence versus subset',
$mathbody$
## Subsequence versus subset

A subsequence preserves order and indices; it is not merely a subset of values.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s17',
'misconception',
'One convergent subsequence does not prove sequence convergence',
$mathbody$
## One convergent subsequence does not prove sequence convergence

A divergent sequence may contain many convergent subsequences.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'math-ug-101-l41-s18',
'orientation',
'Subsequence synthesis',
$mathbody$
## Subsequence synthesis

Bolzano-Weierstrass converts boundedness into partial convergence and prepares compactness-style reasoning.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a theorem-choice problem requiring the learner to identify the exact definition or existence principle in use. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Quantifier discipline',
'teaching_strategy',
'Require quantifier order to be stated explicitly in epsilon, Cauchy and continuity arguments. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Hypothesis audit',
'teaching_strategy',
'Before applying any theorem, require every hypothesis to be checked line by line. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Proof architecture',
'teaching_strategy',
'Teach proofs as structured chains of definitions, auxiliary constructions, theorem use and conclusion. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Counterexample check',
'misconception',
'Pair each major theorem with a nearby failure case showing why its hypotheses matter. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Completeness connection',
'teaching_strategy',
'Make explicit when an argument depends on completeness rather than algebra alone. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Sequential reasoning',
'teaching_strategy',
'Use subsequences and Cauchy criteria as alternative lenses on convergence and compactness. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid proof structure, counterexample awareness and precise interpretation. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Advanced extension',
'teaching_strategy',
'Connect the material to later metric-space and measure-theoretic analysis without exceeding the course level. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=41
),
'Retrieval challenge',
'teaching_strategy',
'Mix proof problems so learners must identify whether the engine is completeness, compactness, MVT or integrability. Apply this specifically to Lesson 41: Subsequences & Bolzano-Weierstrass.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s01',
'orientation',
'Convergence without knowing the limit',
$mathbody$
## Convergence without knowing the limit

Cauchy sequences measure internal closeness among late terms rather than distance from a known limit.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s02',
'theory',
'Cauchy definition',
$mathbody$
## Cauchy definition

(a_n) is Cauchy if for every epsilon>0 there exists N such that m,n>=N implies |a_n-a_m|<epsilon.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s03',
'proof',
'Every convergent sequence is Cauchy',
$mathbody$
## Every convergent sequence is Cauchy

If a_n->L, then |a_n-a_m|<=|a_n-L|+|a_m-L|.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s04',
'theory',
'The converse needs completeness',
$mathbody$
## The converse needs completeness

In R every Cauchy sequence converges, but this can fail in Q.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s05',
'proof',
'Cauchy sequences are bounded',
$mathbody$
## Cauchy sequences are bounded

Choose epsilon=1 to bound the tail, then combine with finitely many initial terms.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s06',
'proof',
'Cauchy implies existence of a convergent subsequence in R',
$mathbody$
## Cauchy implies existence of a convergent subsequence in R

Boundedness plus Bolzano-Weierstrass provides a convergent subsequence.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s07',
'proof',
'Cauchy plus convergent subsequence implies convergence',
$mathbody$
## Cauchy plus convergent subsequence implies convergence

Once one subsequence approaches L, Cauchy closeness forces the entire tail near L.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s08',
'theory',
'Cauchy criterion for completeness',
$mathbody$
## Cauchy criterion for completeness

R is complete precisely because every Cauchy sequence of real numbers converges in R.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s09',
'worked_example',
'A rational Cauchy sequence approaching sqrt2',
$mathbody$
## A rational Cauchy sequence approaching sqrt2

Rational decimal approximations to sqrt2 are Cauchy in Q but have no rational limit.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s10',
'application',
'Series as Cauchy sequences of partial sums',
$mathbody$
## Series as Cauchy sequences of partial sums

A series converges exactly when its partial-sum sequence is Cauchy.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s11',
'theory',
'Cauchy tail criterion for series',
$mathbody$
## Cauchy tail criterion for series

For every epsilon>0, sufficiently large m>n must satisfy |sum_{k=n+1}^m a_k|<epsilon.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s12',
'worked_example',
'Absolute convergence through Cauchy tails',
$mathbody$
## Absolute convergence through Cauchy tails

|sum a_k|<=sum |a_k| transfers small absolute tails to the original series.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s13',
'application',
'Numerical algorithms',
$mathbody$
## Numerical algorithms

A computed sequence whose increments become small is not automatically Cauchy; uniform tail control is stronger.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s14',
'misconception',
'Successive differences tending to zero are insufficient',
$mathbody$
## Successive differences tending to zero are insufficient

a_{n+1}-a_n->0 does not imply Cauchy.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s15',
'worked_example',
'Harmonic partial sums',
$mathbody$
## Harmonic partial sums

Successive harmonic partial-sum differences tend to zero, yet the partial sums are not Cauchy.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s16',
'theory',
'Cauchy structure versus candidate limits',
$mathbody$
## Cauchy structure versus candidate limits

Cauchy analysis can establish existence before the limit is explicitly identified.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s17',
'proof',
'Uniqueness revisited',
$mathbody$
## Uniqueness revisited

Once a Cauchy sequence is shown to converge, uniqueness follows from the standard limit uniqueness theorem.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'math-ug-101-l42-s18',
'orientation',
'Cauchy synthesis',
$mathbody$
## Cauchy synthesis

Cauchy convergence expresses completeness internally and is central to rigorous analysis.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a theorem-choice problem requiring the learner to identify the exact definition or existence principle in use. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Quantifier discipline',
'teaching_strategy',
'Require quantifier order to be stated explicitly in epsilon, Cauchy and continuity arguments. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Hypothesis audit',
'teaching_strategy',
'Before applying any theorem, require every hypothesis to be checked line by line. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Proof architecture',
'teaching_strategy',
'Teach proofs as structured chains of definitions, auxiliary constructions, theorem use and conclusion. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Counterexample check',
'misconception',
'Pair each major theorem with a nearby failure case showing why its hypotheses matter. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Completeness connection',
'teaching_strategy',
'Make explicit when an argument depends on completeness rather than algebra alone. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Sequential reasoning',
'teaching_strategy',
'Use subsequences and Cauchy criteria as alternative lenses on convergence and compactness. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid proof structure, counterexample awareness and precise interpretation. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Advanced extension',
'teaching_strategy',
'Connect the material to later metric-space and measure-theoretic analysis without exceeding the course level. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=42
),
'Retrieval challenge',
'teaching_strategy',
'Mix proof problems so learners must identify whether the engine is completeness, compactness, MVT or integrability. Apply this specifically to Lesson 42: Cauchy Sequences & Completeness.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s01',
'orientation',
'From local continuity to global consequences',
$mathbody$
## From local continuity to global consequences

The epsilon-delta definition is local, but on closed bounded intervals continuity produces powerful global conclusions.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s02',
'theory',
'Epsilon-delta continuity',
$mathbody$
## Epsilon-delta continuity

f is continuous at a if for every epsilon>0 there exists delta>0 such that |x-a|<delta implies |f(x)-f(a)|<epsilon.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s03',
'proof',
'Sequential criterion for continuity',
$mathbody$
## Sequential criterion for continuity

f is continuous at a iff x_n->a implies f(x_n)->f(a).

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s04',
'proof',
'Continuity of sums and products',
$mathbody$
## Continuity of sums and products

Use epsilon-delta estimates or sequence criteria to prove closure under algebraic operations.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s05',
'proof',
'Continuity of compositions',
$mathbody$
## Continuity of compositions

If g is continuous at a and f is continuous at g(a), then f o g is continuous at a.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s06',
'theory',
'Closed and bounded intervals',
$mathbody$
## Closed and bounded intervals

Intervals [a,b] are the basic compact sets of elementary real analysis.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s07',
'theory',
'Heine-Borel theorem in R',
$mathbody$
## Heine-Borel theorem in R

A subset of R is compact exactly when it is closed and bounded.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s08',
'theory',
'Sequential compactness',
$mathbody$
## Sequential compactness

Every sequence in a compact subset of R possesses a subsequence converging to a point in that set.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s09',
'proof',
'Extreme Value Theorem',
$mathbody$
## Extreme Value Theorem

A continuous function on [a,b] attains both its maximum and minimum.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s10',
'proof',
'EVT via subsequences',
$mathbody$
## EVT via subsequences

Choose points approaching the supremum of f-values, extract a convergent subsequence, then use continuity.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s11',
'proof',
'Intermediate Value Theorem',
$mathbody$
## Intermediate Value Theorem

Continuity on [a,b] forces every intermediate value between f(a) and f(b) to occur.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s12',
'proof',
'IVT via supremum',
$mathbody$
## IVT via supremum

Define the set of points where f lies below the target and use its supremum.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s13',
'application',
'Existence without explicit solution',
$mathbody$
## Existence without explicit solution

IVT proves roots exist even when no algebraic formula is available.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s14',
'theory',
'Uniform continuity',
$mathbody$
## Uniform continuity

Uniform continuity chooses one delta that works across the entire domain for a given epsilon.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s15',
'proof',
'Heine-Cantor theorem',
$mathbody$
## Heine-Cantor theorem

Every continuous function on a compact interval is uniformly continuous.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s16',
'misconception',
'Pointwise continuity is not automatically uniform on unbounded domains',
$mathbody$
## Pointwise continuity is not automatically uniform on unbounded domains

For example, x^2 is continuous on R but not uniformly continuous there.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s17',
'application',
'Why compact intervals matter',
$mathbody$
## Why compact intervals matter

Closedness retains limits; boundedness prevents escape; together they produce compactness.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'math-ug-101-l43-s18',
'orientation',
'Continuity synthesis',
$mathbody$
## Continuity synthesis

Compactness transforms local epsilon-delta continuity into existence, boundedness and uniform-control theorems.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a theorem-choice problem requiring the learner to identify the exact definition or existence principle in use. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Quantifier discipline',
'teaching_strategy',
'Require quantifier order to be stated explicitly in epsilon, Cauchy and continuity arguments. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Hypothesis audit',
'teaching_strategy',
'Before applying any theorem, require every hypothesis to be checked line by line. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Proof architecture',
'teaching_strategy',
'Teach proofs as structured chains of definitions, auxiliary constructions, theorem use and conclusion. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Counterexample check',
'misconception',
'Pair each major theorem with a nearby failure case showing why its hypotheses matter. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Completeness connection',
'teaching_strategy',
'Make explicit when an argument depends on completeness rather than algebra alone. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Sequential reasoning',
'teaching_strategy',
'Use subsequences and Cauchy criteria as alternative lenses on convergence and compactness. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid proof structure, counterexample awareness and precise interpretation. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Advanced extension',
'teaching_strategy',
'Connect the material to later metric-space and measure-theoretic analysis without exceeding the course level. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=43
),
'Retrieval challenge',
'teaching_strategy',
'Mix proof problems so learners must identify whether the engine is completeness, compactness, MVT or integrability. Apply this specifically to Lesson 43: Rigorous Continuity & Compact-Interval Theorems.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s01',
'orientation',
'Derivative hypotheses as proof engines',
$mathbody$
## Derivative hypotheses as proof engines

Differentiability is not only computational; derivative information can establish global facts about functions.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s02',
'theory',
'Differentiability definition',
$mathbody$
## Differentiability definition

f'(a)=lim_{h->0}[f(a+h)-f(a)]/h when this finite limit exists.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s03',
'proof',
'Differentiability implies continuity',
$mathbody$
## Differentiability implies continuity

Rewrite f(a+h)-f(a) as h times the difference quotient and pass to the limit.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s04',
'misconception',
'Continuity does not imply differentiability',
$mathbody$
## Continuity does not imply differentiability

|x| is continuous at zero but not differentiable there.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s05',
'theory',
'Fermat''s theorem',
$mathbody$
## Fermat's theorem

If f has a local extremum at an interior point and is differentiable there, then f'(c)=0.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s06',
'proof',
'Fermat via one-sided difference quotients',
$mathbody$
## Fermat via one-sided difference quotients

At a local maximum, right difference quotients are nonpositive and left quotients nonnegative.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s07',
'theory',
'Rolle''s theorem',
$mathbody$
## Rolle's theorem

If f is continuous on [a,b], differentiable on (a,b), and f(a)=f(b), then some c has f'(c)=0.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s08',
'proof',
'Rolle from EVT and Fermat',
$mathbody$
## Rolle from EVT and Fermat

EVT gives extrema; if the function is nonconstant, an interior extremum exists.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s09',
'theory',
'Mean Value Theorem',
$mathbody$
## Mean Value Theorem

Under the standard hypotheses, some c satisfies f'(c)=[f(b)-f(a)]/(b-a).

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s10',
'proof',
'MVT from Rolle',
$mathbody$
## MVT from Rolle

Subtract the secant line so the auxiliary function has equal endpoint values.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s11',
'application',
'Zero derivative implies constant',
$mathbody$
## Zero derivative implies constant

Apply MVT to any pair of points.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s12',
'application',
'Positive derivative implies increasing',
$mathbody$
## Positive derivative implies increasing

MVT converts derivative sign into difference-sign information.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s13',
'application',
'Derivative comparison theorem',
$mathbody$
## Derivative comparison theorem

If f'<=g' on an interval and f(a)<=g(a), then f(x)<=g(x) to the right of a.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s14',
'application',
'Uniqueness of solutions',
$mathbody$
## Uniqueness of solutions

MVT-style arguments can prove that certain equations or differential constraints have at most one solution.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s15',
'application',
'Lipschitz bounds from derivatives',
$mathbody$
## Lipschitz bounds from derivatives

If |f'|<=M then |f(x)-f(y)|<=M|x-y|.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s16',
'application',
'Error bounds from derivative estimates',
$mathbody$
## Error bounds from derivative estimates

Derivative bounds control how far function values can move across an interval.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s17',
'misconception',
'The MVT conclusion cannot be used without its hypotheses',
$mathbody$
## The MVT conclusion cannot be used without its hypotheses

Endpoint continuity and interior differentiability are essential.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'math-ug-101-l44-s18',
'orientation',
'Differentiability synthesis',
$mathbody$
## Differentiability synthesis

Rolle and MVT convert local derivative information into global comparison, uniqueness and error results.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a theorem-choice problem requiring the learner to identify the exact definition or existence principle in use. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Quantifier discipline',
'teaching_strategy',
'Require quantifier order to be stated explicitly in epsilon, Cauchy and continuity arguments. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Hypothesis audit',
'teaching_strategy',
'Before applying any theorem, require every hypothesis to be checked line by line. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Proof architecture',
'teaching_strategy',
'Teach proofs as structured chains of definitions, auxiliary constructions, theorem use and conclusion. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Counterexample check',
'misconception',
'Pair each major theorem with a nearby failure case showing why its hypotheses matter. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Completeness connection',
'teaching_strategy',
'Make explicit when an argument depends on completeness rather than algebra alone. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Sequential reasoning',
'teaching_strategy',
'Use subsequences and Cauchy criteria as alternative lenses on convergence and compactness. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid proof structure, counterexample awareness and precise interpretation. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Advanced extension',
'teaching_strategy',
'Connect the material to later metric-space and measure-theoretic analysis without exceeding the course level. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=44
),
'Retrieval challenge',
'teaching_strategy',
'Mix proof problems so learners must identify whether the engine is completeness, compactness, MVT or integrability. Apply this specifically to Lesson 44: Rigorous Differentiability & Mean-Value Arguments.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s01',
'orientation',
'Integration as a limiting construction',
$mathbody$
## Integration as a limiting construction

The Riemann integral is built from finite approximations whose upper and lower discrepancies vanish.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s02',
'theory',
'Partitions of an interval',
$mathbody$
## Partitions of an interval

A partition P of [a,b] is a finite ordered set a=x_0<x_1<...<x_n=b.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s03',
'theory',
'Upper and lower sums',
$mathbody$
## Upper and lower sums

U(f,P)=sum M_i Delta x_i and L(f,P)=sum m_i Delta x_i.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s04',
'theory',
'Refinement behaviour',
$mathbody$
## Refinement behaviour

Refining a partition can only decrease upper sums and increase lower sums.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s05',
'theory',
'Darboux integrability criterion',
$mathbody$
## Darboux integrability criterion

A bounded function is Riemann integrable iff for every epsilon>0 there exists P with U(f,P)-L(f,P)<epsilon.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s06',
'proof',
'Continuous functions are Riemann integrable',
$mathbody$
## Continuous functions are Riemann integrable

Uniform continuity on [a,b] makes oscillation small on sufficiently short subintervals.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s07',
'proof',
'Monotone functions are Riemann integrable',
$mathbody$
## Monotone functions are Riemann integrable

A uniform partition controls the total upper-lower gap through telescoping endpoint differences.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s08',
'worked_example',
'A function with one discontinuity',
$mathbody$
## A function with one discontinuity

A bounded function with a single jump can still be Riemann integrable.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s09',
'worked_example',
'The Dirichlet function',
$mathbody$
## The Dirichlet function

The indicator of rational numbers has lower sums zero and upper sums one on every nontrivial partition, so it is not Riemann integrable.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s10',
'theory',
'Integrability and boundedness',
$mathbody$
## Integrability and boundedness

Riemann integrability on a closed bounded interval requires boundedness.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s11',
'proof',
'Linearity of the integral',
$mathbody$
## Linearity of the integral

Upper/lower-sum or Riemann-sum arguments justify integral linearity.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s12',
'proof',
'Order preservation',
$mathbody$
## Order preservation

If f<=g and both are integrable, then integral f <= integral g.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s13',
'proof',
'Absolute-value inequality',
$mathbody$
## Absolute-value inequality

|int f|<=int |f|.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s14',
'theory',
'Additivity across intervals',
$mathbody$
## Additivity across intervals

int_a^b f=int_a^c f+int_c^b f.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s15',
'application',
'Average value theorem for integrals',
$mathbody$
## Average value theorem for integrals

For continuous f, some c satisfies f(c)=1/(b-a) int_a^b f.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s16',
'proof',
'Integral mean-value theorem',
$mathbody$
## Integral mean-value theorem

Use min/max bounds and IVT after dividing the integral by interval length.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s17',
'application',
'Connection back to the FTC',
$mathbody$
## Connection back to the FTC

Rigorous integrability supplies the foundation on which the Fundamental Theorem operates.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'math-ug-101-l45-s18',
'orientation',
'M08 synthesis',
$mathbody$
## M08 synthesis

Completeness, compactness, Cauchy convergence, MVT reasoning and Riemann integrability form the rigorous backbone of single-variable analysis.

### Formal statement

Write the mathematical claim with all quantifiers and hypotheses visible. Do not replace a theorem by geometric intuition when a proof requires completeness, compactness, boundedness, differentiability or integrability assumptions.

### Proof architecture

A rigorous argument should identify:

1. the objects under study;
2. the exact hypothesis being used;
3. any auxiliary set, sequence or function constructed;
4. the theorem or completeness principle invoked;
5. the logical route to the conclusion.

### Counterexample discipline

Ask what fails if a key assumption is removed. A theorem is understood only when the boundary of its validity is understood.

### Connection to prior calculus

Earlier modules used limits, continuity, derivatives and integrals computationally. Here those same concepts are reconstructed as proof tools.

### Analysis-level checkpoint

Give a concise proof or counterexample showing that you can distinguish existence, uniqueness, boundedness, convergence and attainment.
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a theorem-choice problem requiring the learner to identify the exact definition or existence principle in use. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Quantifier discipline',
'teaching_strategy',
'Require quantifier order to be stated explicitly in epsilon, Cauchy and continuity arguments. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Hypothesis audit',
'teaching_strategy',
'Before applying any theorem, require every hypothesis to be checked line by line. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Proof architecture',
'teaching_strategy',
'Teach proofs as structured chains of definitions, auxiliary constructions, theorem use and conclusion. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Counterexample check',
'misconception',
'Pair each major theorem with a nearby failure case showing why its hypotheses matter. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Completeness connection',
'teaching_strategy',
'Make explicit when an argument depends on completeness rather than algebra alone. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Sequential reasoning',
'teaching_strategy',
'Use subsequences and Cauchy criteria as alternative lenses on convergence and compactness. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires theorem statement, valid proof structure, counterexample awareness and precise interpretation. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Advanced extension',
'teaching_strategy',
'Connect the material to later metric-space and measure-theoretic analysis without exceeding the course level. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
  and m.module_key='M08'
  and l.lesson_number=45
),
'Retrieval challenge',
'teaching_strategy',
'Mix proof problems so learners must identify whether the engine is completeness, compactness, MVT or integrability. Apply this specifically to Lesson 45: Riemann Integrability & Rigorous Integration.',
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
    and m.module_key='M08';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M08';

  if v_sections<>108 then
    raise exception 'M08 expected 108 sections, found %',v_sections;
  end if;

  if v_ti<>60 then
    raise exception 'M08 expected 60 TI records, found %',v_ti;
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
        and m.module_key='M08'
      group by l.lesson_number
    ) q
    where n<>18
  ) then
    raise exception 'M08 section distribution failure';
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
        and m.module_key='M08'
      group by l.lesson_number
    ) q
    where n<>10
  ) then
    raise exception 'M08 TI distribution failure';
  end if;

  if exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    where c.code='MATH-UG-101'
      and m.module_key='M08'
      and l.lifecycle_status<>'draft'
  ) then
    raise exception 'M08 lessons must remain draft';
  end if;

end;
$verify$;

commit;
