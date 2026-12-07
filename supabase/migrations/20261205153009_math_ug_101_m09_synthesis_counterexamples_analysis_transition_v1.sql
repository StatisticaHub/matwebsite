
-- ============================================================
-- MATH-UG-101 · M09
-- Synthesis, Counterexamples & Transition to Analysis
-- 3 lessons · 54 sections · 30 TI · 9 visuals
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
    and m.module_key='M09'
    and (
      (l.lesson_number=46 and l.slug='math-ug-101-l46' and l.title='Pointwise & Uniform Convergence: A First Look') or
      (l.lesson_number=47 and l.slug='math-ug-101-l47' and l.title='Counterexamples, Pathologies & Theorem Hypotheses') or
      (l.lesson_number=48 and l.slug='math-ug-101-l48' and l.title='Integrated Calculus & Analysis Synthesis Problem Class')
    );

  if v_lessons<>3 then
    raise exception 'M09 identity gate failed: found % exact lessons',v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101' and m.module_key='M09';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101' and m.module_key='M09';

  if v_sections<>0 or v_ti<>0 then
    raise exception 'M09 requires empty shell. sections=%, TI=%',v_sections,v_ti;
  end if;

end;
$identity$;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=360,
    tutor_focus='Assess mathematical maturity through theorem selection, explicit hypotheses, counterexamples, proof repair and multi-step synthesis across the whole course.',
    student_focus='Solve unfamiliar problems, distinguish nearby convergence and theorem concepts, construct counterexamples, and justify every theorem used.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=375,
    tutor_focus='Assess mathematical maturity through theorem selection, explicit hypotheses, counterexamples, proof repair and multi-step synthesis across the whole course.',
    student_focus='Solve unfamiliar problems, distinguish nearby convergence and theorem concepts, construct counterexamples, and justify every theorem used.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


update public.academic_lessons l
set rigor_level=5,
    estimated_minutes=420,
    tutor_focus='Assess mathematical maturity through theorem selection, explicit hypotheses, counterexamples, proof repair and multi-step synthesis across the whole course.',
    student_focus='Solve unfamiliar problems, distinguish nearby convergence and theorem concepts, construct counterexamples, and justify every theorem used.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MATH-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s01',
'orientation',
'Why sequences of functions need new convergence ideas',
$mathbody$
## Why sequences of functions need new convergence ideas

Earlier modules studied sequences of numbers. Here each term is itself a function, so convergence must be interpreted across an entire domain.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s02',
'theory',
'Pointwise convergence definition',
$mathbody$
## Pointwise convergence definition

A sequence f_n converges pointwise to f on E if for every fixed x in E, f_n(x)->f(x).

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s03',
'theory',
'Uniform convergence definition',
$mathbody$
## Uniform convergence definition

f_n converges uniformly to f if for every epsilon>0 there exists N such that n>=N implies |f_n(x)-f(x)|<epsilon for every x in E.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s04',
'theory',
'The quantifier difference',
$mathbody$
## The quantifier difference

Pointwise convergence allows N to depend on x; uniform convergence requires one N that works simultaneously for all x.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s05',
'orientation',
'Visualising the distinction',
$mathbody$
## Visualising the distinction

Uniform convergence means the entire graph eventually lies inside a fixed vertical epsilon-band around the limit function.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s06',
'worked_example',
'Powers on zero to one',
$mathbody$
## Powers on zero to one

f_n(x)=x^n converges pointwise on [0,1] to a discontinuous limit: 0 for x<1 and 1 at x=1.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s07',
'proof',
'Why x to the n is not uniformly convergent on zero to one',
$mathbody$
## Why x to the n is not uniformly convergent on zero to one

Near x=1 the values remain close to one for arbitrarily large n, preventing a single uniform N from controlling the whole interval.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s08',
'worked_example',
'Uniform convergence on a smaller interval',
$mathbody$
## Uniform convergence on a smaller interval

x^n converges uniformly to 0 on [0,a] for every fixed a<1 because sup|x^n|=a^n->0.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s09',
'theory',
'Supremum norm criterion',
$mathbody$
## Supremum norm criterion

Uniform convergence is equivalent to sup_{x in E}|f_n(x)-f(x)|->0 whenever the supremum is well-defined.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s10',
'application',
'Uniform limits preserve continuity',
$mathbody$
## Uniform limits preserve continuity

If each f_n is continuous and f_n converges uniformly to f, then f is continuous.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s11',
'proof',
'Continuity of a uniform limit',
$mathbody$
## Continuity of a uniform limit

Split |f(x)-f(a)| into two uniform approximation errors plus a continuity term for one fixed f_N.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s12',
'misconception',
'Pointwise limits need not preserve continuity',
$mathbody$
## Pointwise limits need not preserve continuity

The x^n example shows that continuous functions may converge pointwise to a discontinuous limit.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s13',
'application',
'Interchanging limits with integration',
$mathbody$
## Interchanging limits with integration

Uniform convergence on a compact interval allows integration to pass through the limit under standard Riemann-level assumptions.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s14',
'proof',
'Integral stability under uniform convergence',
$mathbody$
## Integral stability under uniform convergence

|int(f_n-f)|<=length times sup|f_n-f|, which tends to zero.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s15',
'theory',
'Differentiation is more delicate',
$mathbody$
## Differentiation is more delicate

Uniform convergence of functions alone is not enough to justify differentiating a limit term by term.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s16',
'application',
'Connection to power series',
$mathbody$
## Connection to power series

Inside compact subintervals of a power series convergence interval, stronger convergence properties justify termwise operations.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s17',
'misconception',
'Fast pointwise convergence is not the same as uniform convergence',
$mathbody$
## Fast pointwise convergence is not the same as uniform convergence

Numerical closeness at many sample points does not prove one N controls the entire domain.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'math-ug-101-l46-s18',
'orientation',
'Lesson synthesis',
$mathbody$
## Lesson synthesis

Uniform convergence strengthens pointwise convergence precisely enough to preserve important global properties such as continuity and integration.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a mixed problem where the correct theorem or convergence notion is not named. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Theorem selection',
'teaching_strategy',
'Require the learner to justify why one theorem applies and why nearby alternatives do not. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Hypothesis audit',
'teaching_strategy',
'List every hypothesis before using a theorem and identify which are structural rather than cosmetic. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Counterexample habit',
'teaching_strategy',
'After each major claim, ask for a counterexample to the strongest nearby false generalisation. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Proof repair',
'teaching_strategy',
'Use deliberately flawed arguments and require identification of the first invalid logical step. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Multi-step synthesis',
'teaching_strategy',
'Combine results from different modules rather than allowing single-technique pattern matching. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Representation discipline',
'misconception',
'Distinguish a formal expression from a justified limit, series representation, derivative or integral. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires correct theorem selection, complete hypotheses, coherent proof structure and interpretation. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Transition to analysis',
'teaching_strategy',
'Connect the lesson explicitly to future study of metric spaces, uniform convergence and rigorous integration. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=46
),
'Retrieval challenge',
'teaching_strategy',
'Use unfamiliar problems that force independent recall across the full MATH-UG-101 course. Apply this specifically to Lesson 46: Pointwise & Uniform Convergence: A First Look.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s01',
'orientation',
'Counterexamples as mathematical tools',
$mathbody$
## Counterexamples as mathematical tools

A counterexample does more than show a statement is false; it identifies which hypothesis or logical direction has been misunderstood.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s02',
'theory',
'Necessary versus sufficient conditions',
$mathbody$
## Necessary versus sufficient conditions

A hypothesis may be necessary, sufficient, both or neither. Reversing an implication is a common source of false statements.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s03',
'worked_example',
'Continuous but not differentiable',
$mathbody$
## Continuous but not differentiable

f(x)=|x| is continuous at 0 but not differentiable there.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s04',
'worked_example',
'Differentiable but derivative discontinuous',
$mathbody$
## Differentiable but derivative discontinuous

Derivative existence does not force the derivative itself to be continuous.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s05',
'worked_example',
'Bounded but divergent sequence',
$mathbody$
## Bounded but divergent sequence

(-1)^n is bounded yet does not converge.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s06',
'worked_example',
'Terms tend to zero but series diverges',
$mathbody$
## Terms tend to zero but series diverges

1/n->0 while the harmonic series diverges.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s07',
'worked_example',
'Monotone but not finitely convergent',
$mathbody$
## Monotone but not finitely convergent

a_n=n is increasing but unbounded.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s08',
'worked_example',
'Cauchy failure in an incomplete space',
$mathbody$
## Cauchy failure in an incomplete space

Rational approximations to sqrt(2) form a Cauchy sequence in Q with no rational limit.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s09',
'worked_example',
'Pointwise but not uniform convergence',
$mathbody$
## Pointwise but not uniform convergence

x^n on [0,1] separates the two convergence modes.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s10',
'worked_example',
'Smooth but not analytic',
$mathbody$
## Smooth but not analytic

The function e^{-1/x^2} for x!=0 with f(0)=0 has all derivatives zero at 0 but is not equal to its Taylor series near 0.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s11',
'worked_example',
'Principal value without improper convergence',
$mathbody$
## Principal value without improper convergence

1/x over [-1,1] has symmetric principal value zero but the improper integral diverges.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s12',
'worked_example',
'Continuous function not uniformly continuous on an unbounded domain',
$mathbody$
## Continuous function not uniformly continuous on an unbounded domain

x^2 is continuous on R but not uniformly continuous.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s13',
'worked_example',
'Fixed point without recursive convergence',
$mathbody$
## Fixed point without recursive convergence

a_{n+1}=1-a_n has fixed point 1/2 but may oscillate.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s14',
'worked_example',
'Ratio test inconclusive',
$mathbody$
## Ratio test inconclusive

For 1/n^p the ratio tends to 1 regardless of whether the series converges or diverges.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s15',
'application',
'Repairing a false theorem',
$mathbody$
## Repairing a false theorem

Given a false statement, identify the failed hypothesis and formulate the weakest plausible corrected version.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s16',
'application',
'Theorem-hypothesis matrix',
$mathbody$
## Theorem-hypothesis matrix

Organise major results by hypotheses such as boundedness, continuity, differentiability, monotonicity, compactness and completeness.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s17',
'misconception',
'Examples do not replace proofs',
$mathbody$
## Examples do not replace proofs

A large collection of successful examples cannot establish a universal theorem.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'math-ug-101-l47-s18',
'orientation',
'Lesson synthesis',
$mathbody$
## Lesson synthesis

Mathematical maturity includes knowing not only why a theorem works, but exactly where it stops working.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a mixed problem where the correct theorem or convergence notion is not named. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Theorem selection',
'teaching_strategy',
'Require the learner to justify why one theorem applies and why nearby alternatives do not. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Hypothesis audit',
'teaching_strategy',
'List every hypothesis before using a theorem and identify which are structural rather than cosmetic. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Counterexample habit',
'teaching_strategy',
'After each major claim, ask for a counterexample to the strongest nearby false generalisation. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Proof repair',
'teaching_strategy',
'Use deliberately flawed arguments and require identification of the first invalid logical step. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Multi-step synthesis',
'teaching_strategy',
'Combine results from different modules rather than allowing single-technique pattern matching. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Representation discipline',
'misconception',
'Distinguish a formal expression from a justified limit, series representation, derivative or integral. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires correct theorem selection, complete hypotheses, coherent proof structure and interpretation. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Transition to analysis',
'teaching_strategy',
'Connect the lesson explicitly to future study of metric spaces, uniform convergence and rigorous integration. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=47
),
'Retrieval challenge',
'teaching_strategy',
'Use unfamiliar problems that force independent recall across the full MATH-UG-101 course. Apply this specifically to Lesson 47: Counterexamples, Pathologies & Theorem Hypotheses.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s01',
'orientation',
'Capstone problem-class philosophy',
$mathbody$
## Capstone problem-class philosophy

The final lesson combines techniques from the whole course. Problems are organised by proof strategy rather than chapter labels.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s02',
'application',
'Problem 1: mixed limit selection',
$mathbody$
## Problem 1: mixed limit selection

Given an indeterminate limit, decide whether algebra, squeeze, Taylor expansion or MVT-style reasoning is the most efficient rigorous method.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s03',
'application',
'Problem 2: continuity plus existence',
$mathbody$
## Problem 2: continuity plus existence

Use continuity and compact-interval theorems to prove existence of roots or extrema without solving explicitly.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s04',
'application',
'Problem 3: derivative hypotheses',
$mathbody$
## Problem 3: derivative hypotheses

Use MVT or Rolle to prove uniqueness, monotonicity, comparison or a quantitative error bound.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s05',
'application',
'Problem 4: integral construction',
$mathbody$
## Problem 4: integral construction

Build a definite or improper integral from geometric or rate information and justify convergence before evaluation.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s06',
'application',
'Problem 5: recursive sequence',
$mathbody$
## Problem 5: recursive sequence

Prove invariant bounds and monotonicity before identifying the recursive limit.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s07',
'application',
'Problem 6: subsequence diagnosis',
$mathbody$
## Problem 6: subsequence diagnosis

Use convergent subsequences or distinct subsequential limits to analyse bounded oscillatory sequences.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s08',
'application',
'Problem 7: Cauchy versus candidate limit',
$mathbody$
## Problem 7: Cauchy versus candidate limit

Establish convergence from internal tail control rather than guessing a limit first.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s09',
'application',
'Problem 8: series test selection',
$mathbody$
## Problem 8: series test selection

Choose among comparison, limit comparison, integral, ratio, root or alternating tests and justify why alternatives are weaker or inconclusive.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s10',
'application',
'Problem 9: absolute versus conditional convergence',
$mathbody$
## Problem 9: absolute versus conditional convergence

Classify a sign-changing series and quantify approximation error when an alternating estimate applies.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s11',
'application',
'Problem 10: power-series interval',
$mathbody$
## Problem 10: power-series interval

Determine radius and endpoints separately, then state exactly where termwise operations are justified.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s12',
'application',
'Problem 11: Taylor approximation',
$mathbody$
## Problem 11: Taylor approximation

Choose expansion centre and degree, compute the approximation and prove the requested tolerance using a remainder bound.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s13',
'application',
'Problem 12: counterexample construction',
$mathbody$
## Problem 12: counterexample construction

Construct an example showing why one chosen theorem hypothesis cannot simply be deleted.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s14',
'application',
'Problem 13: uniform-convergence reasoning',
$mathbody$
## Problem 13: uniform-convergence reasoning

Determine whether a function sequence converges pointwise or uniformly and identify which limit operations are therefore legitimate.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s15',
'application',
'Problem 14: integrated theorem chain',
$mathbody$
## Problem 14: integrated theorem chain

Combine compactness, continuity and MVT-style reasoning in a single proof where no one theorem alone completes the argument.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s16',
'application',
'Problem 15: proof repair',
$mathbody$
## Problem 15: proof repair

Analyse a flawed proof, identify the first invalid inference and rewrite the argument correctly.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s17',
'application',
'Problem 16: unfamiliar synthesis',
$mathbody$
## Problem 16: unfamiliar synthesis

Solve a problem whose surface form does not reveal whether the central tool comes from limits, sequences, series, integration or derivatives.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'math-ug-101-l48-s18',
'orientation',
'Course synthesis and transition',
$mathbody$
## Course synthesis and transition

The course concludes by shifting from technique recognition to theorem selection, proof construction and readiness for a full real-analysis course.

### Mathematical reasoning

Identify the relevant definition or theorem before calculation. The central question is not merely whether a conclusion is true, but why the hypotheses justify it.

### Hypothesis check

State every required condition explicitly and identify what would fail if one were removed.

### Counterexample or boundary case

Give a nearby example that distinguishes the correct theorem from a tempting but false generalisation.

### Synthesis link

Connect this argument to at least one earlier module: limits, continuity, differentiation, integration, sequences, series, Taylor analysis or completeness.

### Analysis-level checkpoint

Write the conclusion in a form precise enough that another reader could identify exactly what has been proved and what has not.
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Opening diagnostic',
'diagnostic_question',
'Begin with a mixed problem where the correct theorem or convergence notion is not named. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Theorem selection',
'teaching_strategy',
'Require the learner to justify why one theorem applies and why nearby alternatives do not. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Hypothesis audit',
'teaching_strategy',
'List every hypothesis before using a theorem and identify which are structural rather than cosmetic. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Counterexample habit',
'teaching_strategy',
'After each major claim, ask for a counterexample to the strongest nearby false generalisation. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Proof repair',
'teaching_strategy',
'Use deliberately flawed arguments and require identification of the first invalid logical step. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Multi-step synthesis',
'teaching_strategy',
'Combine results from different modules rather than allowing single-technique pattern matching. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Representation discipline',
'misconception',
'Distinguish a formal expression from a justified limit, series representation, derivative or integral. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Mastery criterion',
'teaching_strategy',
'Mastery requires correct theorem selection, complete hypotheses, coherent proof structure and interpretation. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Transition to analysis',
'teaching_strategy',
'Connect the lesson explicitly to future study of metric spaces, uniform convergence and rigorous integration. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
  and m.module_key='M09'
  and l.lesson_number=48
),
'Retrieval challenge',
'teaching_strategy',
'Use unfamiliar problems that force independent recall across the full MATH-UG-101 course. Apply this specifically to Lesson 48: Integrated Calculus & Analysis Synthesis Problem Class.',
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
    and m.module_key='M09';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M09';

  if v_sections<>54 then
    raise exception 'M09 expected 54 sections, found %',v_sections;
  end if;

  if v_ti<>30 then
    raise exception 'M09 expected 30 TI records, found %',v_ti;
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
        and m.module_key='M09'
      group by l.lesson_number
    ) q
    where n<>18
  ) then
    raise exception 'M09 section distribution failure';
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
        and m.module_key='M09'
      group by l.lesson_number
    ) q
    where n<>10
  ) then
    raise exception 'M09 TI distribution failure';
  end if;

  if exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    where c.code='MATH-UG-101'
      and m.module_key='M09'
      and l.lifecycle_status<>'draft'
  ) then
    raise exception 'M09 lessons must remain draft';
  end if;

end;
$verify$;

commit;
