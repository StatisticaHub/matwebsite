-- ============================================================
-- DS-UG-101
-- M03 · Control Flow, Functions & Program Design
-- Scholarly Teaching Pack v1
--
-- 6 lessons
-- 108 scholarly sections
-- 60 teaching-intelligence records
-- 12 live coding exercises
-- 6 teaching visuals
--
-- Lifecycle remains draft.
-- ============================================================

begin;

do $preflight$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
  v_exercises integer;
begin

  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M03';

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M03';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M03';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M03';

  if v_lessons <> 6 then
    raise exception 'DS M03 expected 6 lessons, found %',v_lessons;
  end if;

  if v_sections<>0 or v_ti<>0 or v_exercises<>0 then
    raise exception
      'DS M03 requires empty shell. sections=%, TI=%, exercises=%',
      v_sections,v_ti,v_exercises;
  end if;

end;
$preflight$;


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s01',
'Programs can choose among paths',
'orientation',
$m03_l12_s1$
Conditional execution allows a program to perform different operations depending on whether a logical condition is satisfied.

![Boolean Logic & Conditional Execution](/academic/ds-ug-101/m03/boolean-branching.svg)
$m03_l12_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s02',
'Truth values',
'prerequisite_check',
$m03_l12_s2$
Conditions ultimately evaluate to logical values. Python uses `True` and `False`; R uses `TRUE` and `FALSE`.
$m03_l12_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s03',
'Comparison operators',
'theory',
$m03_l12_s3$
Comparisons such as equality, inequality and ordering produce logical results that can drive program flow.
$m03_l12_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s04',
'Boolean operators',
'theory',
$m03_l12_s4$
AND, OR and NOT combine or invert logical conditions. Operator precedence should be made explicit with parentheses when clarity matters.
$m03_l12_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s05',
'Python conditional syntax',
'theory',
$m03_l12_s5$
Python uses `if`, `elif` and `else`, with indentation defining blocks.
$m03_l12_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s06',
'R conditional syntax',
'theory',
$m03_l12_s6$
R uses `if`, `else if` and `else`, with braces commonly delimiting blocks.
$m03_l12_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s07',
'Simple threshold rule',
'worked_example',
$m03_l12_s7$
A measurement above a threshold may trigger one label while values at or below the threshold trigger another.
$m03_l12_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s08',
'Nested conditions',
'theory',
$m03_l12_s8$
Conditions can be nested, but excessive nesting often signals that logic should be simplified or decomposed.
$m03_l12_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s09',
'Assignment and equality are different',
'misconception',
$m03_l12_s9$
Using assignment where equality comparison was intended changes state rather than testing a proposition.
$m03_l12_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s10',
'Truthiness and implicit logical interpretation',
'theory',
$m03_l12_s10$
Python may interpret some non-boolean values in conditional contexts. R has stricter expectations for scalar logical conditions.
$m03_l12_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s11',
'Data validation rules',
'application',
$m03_l12_s11$
Conditional logic can encode checks such as valid ranges, missing values or allowable categories.
$m03_l12_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s12',
'Three-way classification',
'worked_example',
$m03_l12_s12$
An `if / elif / else` chain can separate values into low, medium and high categories.
$m03_l12_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s13',
'Short-circuit evaluation',
'theory',
$m03_l12_s13$
Boolean operators may avoid evaluating later expressions when the result is already determined.
$m03_l12_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s14',
'Guard conditions',
'application',
$m03_l12_s14$
A guard condition can reject invalid input before later calculations use it.
$m03_l12_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s15',
'Branch order matters',
'misconception',
$m03_l12_s15$
In a chain of conditions, the first satisfied branch usually determines execution. Overlapping conditions must therefore be ordered deliberately.
$m03_l12_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s16',
'Boundary conditions',
'worked_example',
$m03_l12_s16$
A rule such as `x > 10` differs from `x >= 10`. Boundary behaviour should be specified, not assumed.
$m03_l12_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s17',
'Predict before execution',
'application',
$m03_l12_s17$
The fastest way to learn branching is to predict which branch will execute for several boundary inputs before running code.
$m03_l12_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'ds-ug-101-l12-s18',
'Lesson synthesis',
'application',
$m03_l12_s18$
Conditional programming requires logical expressions, explicit boundary rules and an accurate mental model of which block executes.
$m03_l12_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s01',
'Iteration repeats computation',
'orientation',
$m03_l13_s1$
Loops execute a body repeatedly, either across items or while a condition remains satisfied.

![Iteration with for & while](/academic/ds-ug-101/m03/loop-state-trace.svg)
$m03_l13_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s02',
'State must change',
'prerequisite_check',
$m03_l13_s2$
A useful loop mental model identifies the initial state, update rule and stopping condition.
$m03_l13_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s03',
'Python for loops',
'theory',
$m03_l13_s3$
Python `for` loops iterate over items from an iterable.
$m03_l13_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s04',
'R for loops',
'theory',
$m03_l13_s4$
R `for` loops bind a loop variable successively to values from a vector or sequence.
$m03_l13_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s05',
'Accumulator pattern',
'theory',
$m03_l13_s5$
An accumulator stores a running result that changes at each iteration.
$m03_l13_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s06',
'Summing manually',
'worked_example',
$m03_l13_s6$
A loop can reproduce a sum by starting at zero and adding each value in turn.
$m03_l13_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s07',
'while loops',
'theory',
$m03_l13_s7$
A `while` loop repeats as long as its condition evaluates to true.
$m03_l13_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s08',
'Termination',
'theory',
$m03_l13_s8$
A while loop must eventually alter the state that determines its condition, unless infinite execution is intentional.
$m03_l13_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s09',
'Loop variables are not magic counters',
'misconception',
$m03_l13_s9$
Their values come from the iterable or explicit state updates defined by the program.
$m03_l13_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s10',
'break and continue',
'theory',
$m03_l13_s10$
Control statements can stop a loop early or skip directly to the next iteration.
$m03_l13_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s11',
'Searching until a condition',
'application',
$m03_l13_s11$
Loops are useful when the number of iterations is not known in advance.
$m03_l13_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s12',
'Iterative threshold search',
'worked_example',
$m03_l13_s12$
A while loop can repeatedly update a value until a target threshold is crossed.
$m03_l13_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s13',
'Nested loops',
'theory',
$m03_l13_s13$
Nested loops model repeated computation over combinations of indices or elements.
$m03_l13_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s14',
'Algorithmic complexity intuition',
'application',
$m03_l13_s14$
Nested iteration can multiply the amount of work, motivating later attention to vectorisation and algorithm design.
$m03_l13_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s15',
'A loop that runs is not necessarily correct',
'misconception',
$m03_l13_s15$
Off-by-one errors and incorrect update order can produce plausible but wrong results.
$m03_l13_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s16',
'Trace table',
'worked_example',
$m03_l13_s16$
Recording iteration number, current value and accumulator state exposes the exact evolution of a loop.
$m03_l13_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s17',
'When explicit loops are valuable',
'application',
$m03_l13_s17$
Loops are appropriate when operations are inherently sequential, stateful or difficult to express more clearly through vectorised tools.
$m03_l13_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'ds-ug-101-l13-s18',
'Lesson synthesis',
'application',
$m03_l13_s18$
Loop correctness depends on initial state, iteration order, update rules and termination.
$m03_l13_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s01',
'Two ways to express repeated work',
'orientation',
$m03_l14_s1$
Many data operations can be expressed either as explicit iteration or as higher-level vectorised transformations.

![Vectorisation vs Explicit Loops](/academic/ds-ug-101/m03/vectorisation-loop.svg)
$m03_l14_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s02',
'Separate semantics from implementation',
'prerequisite_check',
$m03_l14_s2$
First identify the transformation mathematically; then choose an implementation style.
$m03_l14_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s03',
'Vectorisation in NumPy',
'theory',
$m03_l14_s3$
NumPy operations apply efficiently across homogeneous arrays.
$m03_l14_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s04',
'Vectorisation in R',
'theory',
$m03_l14_s4$
R is designed around vectorised operations on vectors and matrices.
$m03_l14_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s05',
'Explicit loops remain general',
'theory',
$m03_l14_s5$
Loops can express arbitrary stateful logic that vectorised operations may not represent naturally.
$m03_l14_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s06',
'Doubling values',
'worked_example',
$m03_l14_s6$
An explicit loop and a vectorised multiplication can produce the same sequence of doubled values.
$m03_l14_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s07',
'Readability trade-offs',
'theory',
$m03_l14_s7$
Vectorisation can clarify intent when the operation is naturally element-wise, but overly clever expressions can become harder to understand than a simple loop.
$m03_l14_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s08',
'Performance intuition',
'theory',
$m03_l14_s8$
Vectorised operations often move iteration into optimised lower-level code, reducing interpreter overhead.
$m03_l14_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s09',
'Vectorisation is not automatically faster in every situation',
'misconception',
$m03_l14_s9$
Memory allocation, copying, object type and operation complexity can change performance.
$m03_l14_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s10',
'Boolean filtering',
'application',
$m03_l14_s10$
Filtering values with a vectorised logical mask is often clearer than manually appending matching elements.
$m03_l14_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s11',
'Standardisation',
'worked_example',
$m03_l14_s11$
Subtracting a mean and dividing by standard deviation can be expressed as a direct vector operation.
$m03_l14_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s12',
'Reduction operations',
'theory',
$m03_l14_s12$
Operations such as sum, mean and maximum collapse many values into a smaller result.
$m03_l14_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s13',
'When loops improve clarity',
'application',
$m03_l14_s13$
Sequential algorithms, recursive state updates or early stopping may be easier to express with explicit iteration.
$m03_l14_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s14',
'Preallocation',
'theory',
$m03_l14_s14$
When loops build large outputs, preallocating storage can avoid repeated memory growth.
$m03_l14_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s15',
'List comprehensions are not NumPy vectorisation',
'misconception',
$m03_l14_s15$
Python comprehensions remain explicit iteration at the language level.
$m03_l14_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s16',
'Compare three styles',
'worked_example',
$m03_l14_s16$
A transformation can be written as a loop, comprehension and NumPy vectorised expression to compare semantics.
$m03_l14_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s17',
'Choose based on meaning',
'application',
$m03_l14_s17$
Prefer the style that most clearly communicates the computation while meeting performance needs.
$m03_l14_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'ds-ug-101-l14-s18',
'Lesson synthesis',
'application',
$m03_l14_s18$
Vectorisation and loops are alternative computational expressions; neither should be selected by slogan alone.
$m03_l14_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s01',
'Functions create reusable abstractions',
'orientation',
$m03_l15_s1$
A function packages a computation behind a name and a defined interface.

![Writing Functions](/academic/ds-ug-101/m03/function-contract.svg)
$m03_l15_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s02',
'Inputs and outputs',
'prerequisite_check',
$m03_l15_s2$
A useful function should make clear what information enters, what transformation occurs and what value is returned.
$m03_l15_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s03',
'Python function definitions',
'theory',
$m03_l15_s3$
Python uses `def`, parameter lists and `return` to define ordinary functions.
$m03_l15_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s04',
'R function definitions',
'theory',
$m03_l15_s4$
R creates functions using `function(...)` and assigns the resulting function object to a name.
$m03_l15_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s05',
'Parameters and arguments',
'theory',
$m03_l15_s5$
Parameters belong to the function definition; arguments are values supplied during a call.
$m03_l15_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s06',
'Mean-centering function',
'worked_example',
$m03_l15_s6$
A reusable function can subtract the mean from every observation in a vector.
$m03_l15_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s07',
'Return values',
'theory',
$m03_l15_s7$
Returning a value exposes a result for further computation. Printing merely displays information.
$m03_l15_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s08',
'Printed output is not the same as returned output',
'misconception',
$m03_l15_s8$
A function that only prints a result may be difficult to compose into larger computations.
$m03_l15_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s09',
'Single responsibility',
'theory',
$m03_l15_s9$
Functions are easier to understand and test when each has one coherent responsibility.
$m03_l15_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s10',
'Removing duplicated code',
'application',
$m03_l15_s10$
Repeated computational logic is a strong signal that a function may provide a useful abstraction.
$m03_l15_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s11',
'Validation inside a function',
'worked_example',
$m03_l15_s11$
A function can check that its input satisfies assumptions before applying the main calculation.
$m03_l15_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s12',
'Default arguments',
'theory',
$m03_l15_s12$
Defaults provide optional behaviour while preserving an explicit interface.
$m03_l15_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s13',
'Keyword and named arguments',
'theory',
$m03_l15_s13$
Naming arguments at call sites can improve readability and reduce ambiguity.
$m03_l15_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s14',
'Function documentation',
'application',
$m03_l15_s14$
A function should communicate its purpose, inputs, output and important assumptions.
$m03_l15_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s15',
'Long functions are not automatically powerful',
'misconception',
$m03_l15_s15$
Excessive responsibility makes functions harder to test, reuse and reason about.
$m03_l15_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s16',
'Refactoring repeated transformations',
'worked_example',
$m03_l15_s16$
Two repeated blocks can be replaced with one parameterised function.
$m03_l15_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s17',
'Testing a function mentally',
'application',
$m03_l15_s17$
Before execution, predict output for ordinary, boundary and invalid inputs.
$m03_l15_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'ds-ug-101-l15-s18',
'Lesson synthesis',
'application',
$m03_l15_s18$
Good functions provide clear contracts, reusable abstractions and composable return values.
$m03_l15_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s01',
'Function calls create local execution context',
'orientation',
$m03_l16_s1$
Names created inside a function usually belong to a local scope distinct from surrounding state.

![Scope, Arguments, Return Values & Side Effects](/academic/ds-ug-101/m03/scope-side-effects.svg)
$m03_l16_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s02',
'Bindings versus values',
'prerequisite_check',
$m03_l16_s2$
Reasoning about scope requires distinguishing a name from the object or value it refers to.
$m03_l16_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s03',
'Local scope in Python',
'theory',
$m03_l16_s3$
Assignments inside a function generally create local bindings unless special declarations change lookup behaviour.
$m03_l16_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s04',
'Lexical scoping in R',
'theory',
$m03_l16_s4$
R resolves names through enclosing environments according to lexical scope.
$m03_l16_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s05',
'Argument passing',
'theory',
$m03_l16_s5$
Functions receive references or values according to language semantics; mutability determines whether externally visible changes can occur.
$m03_l16_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s06',
'Local variable isolation',
'worked_example',
$m03_l16_s6$
A local variable can share a name with an outer variable while representing a different binding.
$m03_l16_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s07',
'Return values as explicit outputs',
'theory',
$m03_l16_s7$
Returned objects provide a controlled way to communicate results from a function.
$m03_l16_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s08',
'Side effects',
'theory',
$m03_l16_s8$
A side effect changes observable state beyond the returned value, such as writing a file, printing output or mutating external state.
$m03_l16_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s09',
'Side effects are not always bad',
'misconception',
$m03_l16_s9$
They are necessary for many useful operations, but should be deliberate and controlled.
$m03_l16_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s10',
'Pure-function ideal',
'application',
$m03_l16_s10$
Functions without side effects are often easier to reason about and test because output depends only on input.
$m03_l16_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s11',
'Mutation through a mutable object',
'worked_example',
$m03_l16_s11$
Passing a mutable object into a function can allow changes visible outside the function.
$m03_l16_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s12',
'Default-object pitfalls',
'theory',
$m03_l16_s12$
Mutable default arguments in Python can retain state across calls when used incorrectly.
$m03_l16_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s13',
'Explicit versus hidden dependencies',
'application',
$m03_l16_s13$
Functions that rely heavily on global variables are harder to reuse and test than functions receiving dependencies as arguments.
$m03_l16_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s14',
'Multiple outputs',
'theory',
$m03_l16_s14$
Functions can return structured objects containing several related results.
$m03_l16_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s15',
'A global name is not automatically available safely',
'misconception',
$m03_l16_s15$
Availability does not guarantee that relying on it produces reproducible or understandable code.
$m03_l16_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s16',
'Separating computation from printing',
'worked_example',
$m03_l16_s16$
One function can compute a result while another layer decides how or whether to display it.
$m03_l16_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s17',
'Designing testable functions',
'application',
$m03_l16_s17$
Minimise hidden inputs, isolate side effects and return values explicitly.
$m03_l16_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'ds-ug-101-l16-s18',
'Lesson synthesis',
'application',
$m03_l16_s18$
Scope controls name resolution; arguments provide inputs; return values expose outputs; side effects alter external state.
$m03_l16_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s01',
'Functions can be values',
'orientation',
$m03_l17_s1$
In Python and R, functions can be stored, passed as arguments and returned from other functions.

![Functional Programming Foundations](/academic/ds-ug-101/m03/functional-pipeline.svg)
$m03_l17_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s02',
'Function contract review',
'prerequisite_check',
$m03_l17_s2$
Higher-order programming still depends on clear input-output contracts.
$m03_l17_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s03',
'Higher-order functions',
'theory',
$m03_l17_s3$
A higher-order function accepts a function as an argument or returns a function.
$m03_l17_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s04',
'Mapping',
'theory',
$m03_l17_s4$
Mapping applies a function independently to each element of a collection.
$m03_l17_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s05',
'Filtering',
'theory',
$m03_l17_s5$
Filtering retains elements satisfying a predicate.
$m03_l17_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s06',
'Reduction',
'theory',
$m03_l17_s6$
Reduction combines many values into a smaller accumulated result.
$m03_l17_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s07',
'Map a transformation',
'worked_example',
$m03_l17_s7$
Applying a square function across values demonstrates function-as-argument behaviour.
$m03_l17_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s08',
'Python map and comprehensions',
'theory',
$m03_l17_s8$
Python offers `map`, comprehensions and library-specific higher-order interfaces.
$m03_l17_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s09',
'R apply-family tools',
'theory',
$m03_l17_s9$
R provides `lapply`, `sapply`, `vapply` and related tools for function-based iteration.
$m03_l17_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s10',
'Functional style does not mean avoiding every loop',
'misconception',
$m03_l17_s10$
The key idea is expressing computation through functions and composition where it improves clarity.
$m03_l17_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s11',
'Data transformation pipelines',
'application',
$m03_l17_s11$
Small functions can be composed into staged transformations.
$m03_l17_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s12',
'Filtering then transforming',
'worked_example',
$m03_l17_s12$
A pipeline can retain positive values and then apply a transformation.
$m03_l17_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s13',
'Anonymous functions',
'theory',
$m03_l17_s13$
Python lambdas and R anonymous functions create small function objects inline.
$m03_l17_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s14',
'Function composition',
'application',
$m03_l17_s14$
The output of one function can become the input to another, creating reusable pipelines.
$m03_l17_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s15',
'Predictability and side effects',
'theory',
$m03_l17_s15$
Functional style is easiest to reason about when component functions have limited side effects.
$m03_l17_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s16',
'Concise code is not automatically better code',
'misconception',
$m03_l17_s16$
A dense higher-order expression can be less readable than a straightforward loop.
$m03_l17_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s17',
'Cross-language map pattern',
'worked_example',
$m03_l17_s17$
Python and R can express the same higher-order transformation using different APIs.
$m03_l17_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'ds-ug-101-l17-s18',
'Module synthesis',
'application',
$m03_l17_s18$
Control flow, loops and functions provide the machinery for designing reliable, reusable computational programs.
$m03_l17_s18$,
'draft',
180
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'teaching_strategy',
'M03 · L12 · Teaching progression',
$m03_l12_ti1$
Teach Boolean Logic & Conditional Execution through prediction and explicit execution traces before introducing compact syntax.
$m03_l12_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'explanation_variant',
'M03 · L12 · Alternative explanation',
$m03_l12_ti2$
Use a conceptual diagram, a small ordinary example and a deliberately failing example for Boolean Logic & Conditional Execution.
$m03_l12_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'misconception',
'M03 · L12 · Misconception diagnostic',
$m03_l12_ti3$
Diagnose whether the learner can explain control or function semantics rather than merely reproduce syntax.
$m03_l12_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'diagnostic_question',
'M03 · L12 · Diagnostic question',
$m03_l12_ti4$
Ask the learner to predict the next executed statement, state change or return value before running code.
$m03_l12_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'intervention_strategy',
'M03 · L12 · Intervention strategy',
$m03_l12_ti5$
If reasoning fails, reduce the program to one condition, one iteration or one function call and rebuild.
$m03_l12_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'socratic_sequence',
'M03 · L12 · Socratic sequence',
$m03_l12_ti6$
Ask: What is the current state? What executes next? What changes? What is returned? What remains external?
$m03_l12_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'example_ladder',
'M03 · L12 · Example ladder',
$m03_l12_ti7$
Progress from a literal example to parameterised behaviour, then add boundary conditions and failure cases.
$m03_l12_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'diagnostic_question',
'M03 · L12 · Execution diagnostic',
$m03_l12_ti8$
Require equivalent Python and R reasoning and distinguish syntax differences from semantic differences.
$m03_l12_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'teaching_strategy',
'M03 · L12 · Live-console protocol',
$m03_l12_ti9$
Use the live console only after the learner commits to a prediction, then compare prediction with evidence.
$m03_l12_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
'mastery_criterion',
'M03 · L12 · Mastery criterion',
$m03_l12_ti10$
Mastery requires tracing Boolean Logic & Conditional Execution, writing a small correct example, diagnosing a failure and explaining the corresponding Python/R semantics.
$m03_l12_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'teaching_strategy',
'M03 · L13 · Teaching progression',
$m03_l13_ti1$
Teach Iteration with for & while through prediction and explicit execution traces before introducing compact syntax.
$m03_l13_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'explanation_variant',
'M03 · L13 · Alternative explanation',
$m03_l13_ti2$
Use a conceptual diagram, a small ordinary example and a deliberately failing example for Iteration with for & while.
$m03_l13_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'misconception',
'M03 · L13 · Misconception diagnostic',
$m03_l13_ti3$
Diagnose whether the learner can explain control or function semantics rather than merely reproduce syntax.
$m03_l13_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'diagnostic_question',
'M03 · L13 · Diagnostic question',
$m03_l13_ti4$
Ask the learner to predict the next executed statement, state change or return value before running code.
$m03_l13_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'intervention_strategy',
'M03 · L13 · Intervention strategy',
$m03_l13_ti5$
If reasoning fails, reduce the program to one condition, one iteration or one function call and rebuild.
$m03_l13_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'socratic_sequence',
'M03 · L13 · Socratic sequence',
$m03_l13_ti6$
Ask: What is the current state? What executes next? What changes? What is returned? What remains external?
$m03_l13_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'example_ladder',
'M03 · L13 · Example ladder',
$m03_l13_ti7$
Progress from a literal example to parameterised behaviour, then add boundary conditions and failure cases.
$m03_l13_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'diagnostic_question',
'M03 · L13 · Execution diagnostic',
$m03_l13_ti8$
Require equivalent Python and R reasoning and distinguish syntax differences from semantic differences.
$m03_l13_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'teaching_strategy',
'M03 · L13 · Live-console protocol',
$m03_l13_ti9$
Use the live console only after the learner commits to a prediction, then compare prediction with evidence.
$m03_l13_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
'mastery_criterion',
'M03 · L13 · Mastery criterion',
$m03_l13_ti10$
Mastery requires tracing Iteration with for & while, writing a small correct example, diagnosing a failure and explaining the corresponding Python/R semantics.
$m03_l13_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'teaching_strategy',
'M03 · L14 · Teaching progression',
$m03_l14_ti1$
Teach Vectorisation vs Explicit Loops through prediction and explicit execution traces before introducing compact syntax.
$m03_l14_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'explanation_variant',
'M03 · L14 · Alternative explanation',
$m03_l14_ti2$
Use a conceptual diagram, a small ordinary example and a deliberately failing example for Vectorisation vs Explicit Loops.
$m03_l14_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'misconception',
'M03 · L14 · Misconception diagnostic',
$m03_l14_ti3$
Diagnose whether the learner can explain control or function semantics rather than merely reproduce syntax.
$m03_l14_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'diagnostic_question',
'M03 · L14 · Diagnostic question',
$m03_l14_ti4$
Ask the learner to predict the next executed statement, state change or return value before running code.
$m03_l14_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'intervention_strategy',
'M03 · L14 · Intervention strategy',
$m03_l14_ti5$
If reasoning fails, reduce the program to one condition, one iteration or one function call and rebuild.
$m03_l14_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'socratic_sequence',
'M03 · L14 · Socratic sequence',
$m03_l14_ti6$
Ask: What is the current state? What executes next? What changes? What is returned? What remains external?
$m03_l14_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'example_ladder',
'M03 · L14 · Example ladder',
$m03_l14_ti7$
Progress from a literal example to parameterised behaviour, then add boundary conditions and failure cases.
$m03_l14_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'diagnostic_question',
'M03 · L14 · Execution diagnostic',
$m03_l14_ti8$
Require equivalent Python and R reasoning and distinguish syntax differences from semantic differences.
$m03_l14_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'teaching_strategy',
'M03 · L14 · Live-console protocol',
$m03_l14_ti9$
Use the live console only after the learner commits to a prediction, then compare prediction with evidence.
$m03_l14_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
'mastery_criterion',
'M03 · L14 · Mastery criterion',
$m03_l14_ti10$
Mastery requires tracing Vectorisation vs Explicit Loops, writing a small correct example, diagnosing a failure and explaining the corresponding Python/R semantics.
$m03_l14_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'teaching_strategy',
'M03 · L15 · Teaching progression',
$m03_l15_ti1$
Teach Writing Functions through prediction and explicit execution traces before introducing compact syntax.
$m03_l15_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'explanation_variant',
'M03 · L15 · Alternative explanation',
$m03_l15_ti2$
Use a conceptual diagram, a small ordinary example and a deliberately failing example for Writing Functions.
$m03_l15_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'misconception',
'M03 · L15 · Misconception diagnostic',
$m03_l15_ti3$
Diagnose whether the learner can explain control or function semantics rather than merely reproduce syntax.
$m03_l15_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'diagnostic_question',
'M03 · L15 · Diagnostic question',
$m03_l15_ti4$
Ask the learner to predict the next executed statement, state change or return value before running code.
$m03_l15_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'intervention_strategy',
'M03 · L15 · Intervention strategy',
$m03_l15_ti5$
If reasoning fails, reduce the program to one condition, one iteration or one function call and rebuild.
$m03_l15_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'socratic_sequence',
'M03 · L15 · Socratic sequence',
$m03_l15_ti6$
Ask: What is the current state? What executes next? What changes? What is returned? What remains external?
$m03_l15_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'example_ladder',
'M03 · L15 · Example ladder',
$m03_l15_ti7$
Progress from a literal example to parameterised behaviour, then add boundary conditions and failure cases.
$m03_l15_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'diagnostic_question',
'M03 · L15 · Execution diagnostic',
$m03_l15_ti8$
Require equivalent Python and R reasoning and distinguish syntax differences from semantic differences.
$m03_l15_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'teaching_strategy',
'M03 · L15 · Live-console protocol',
$m03_l15_ti9$
Use the live console only after the learner commits to a prediction, then compare prediction with evidence.
$m03_l15_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
'mastery_criterion',
'M03 · L15 · Mastery criterion',
$m03_l15_ti10$
Mastery requires tracing Writing Functions, writing a small correct example, diagnosing a failure and explaining the corresponding Python/R semantics.
$m03_l15_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'teaching_strategy',
'M03 · L16 · Teaching progression',
$m03_l16_ti1$
Teach Scope, Arguments, Return Values & Side Effects through prediction and explicit execution traces before introducing compact syntax.
$m03_l16_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'explanation_variant',
'M03 · L16 · Alternative explanation',
$m03_l16_ti2$
Use a conceptual diagram, a small ordinary example and a deliberately failing example for Scope, Arguments, Return Values & Side Effects.
$m03_l16_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'misconception',
'M03 · L16 · Misconception diagnostic',
$m03_l16_ti3$
Diagnose whether the learner can explain control or function semantics rather than merely reproduce syntax.
$m03_l16_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'diagnostic_question',
'M03 · L16 · Diagnostic question',
$m03_l16_ti4$
Ask the learner to predict the next executed statement, state change or return value before running code.
$m03_l16_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'intervention_strategy',
'M03 · L16 · Intervention strategy',
$m03_l16_ti5$
If reasoning fails, reduce the program to one condition, one iteration or one function call and rebuild.
$m03_l16_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'socratic_sequence',
'M03 · L16 · Socratic sequence',
$m03_l16_ti6$
Ask: What is the current state? What executes next? What changes? What is returned? What remains external?
$m03_l16_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'example_ladder',
'M03 · L16 · Example ladder',
$m03_l16_ti7$
Progress from a literal example to parameterised behaviour, then add boundary conditions and failure cases.
$m03_l16_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'diagnostic_question',
'M03 · L16 · Execution diagnostic',
$m03_l16_ti8$
Require equivalent Python and R reasoning and distinguish syntax differences from semantic differences.
$m03_l16_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'teaching_strategy',
'M03 · L16 · Live-console protocol',
$m03_l16_ti9$
Use the live console only after the learner commits to a prediction, then compare prediction with evidence.
$m03_l16_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
'mastery_criterion',
'M03 · L16 · Mastery criterion',
$m03_l16_ti10$
Mastery requires tracing Scope, Arguments, Return Values & Side Effects, writing a small correct example, diagnosing a failure and explaining the corresponding Python/R semantics.
$m03_l16_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'teaching_strategy',
'M03 · L17 · Teaching progression',
$m03_l17_ti1$
Teach Functional Programming Foundations through prediction and explicit execution traces before introducing compact syntax.
$m03_l17_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'explanation_variant',
'M03 · L17 · Alternative explanation',
$m03_l17_ti2$
Use a conceptual diagram, a small ordinary example and a deliberately failing example for Functional Programming Foundations.
$m03_l17_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'misconception',
'M03 · L17 · Misconception diagnostic',
$m03_l17_ti3$
Diagnose whether the learner can explain control or function semantics rather than merely reproduce syntax.
$m03_l17_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'diagnostic_question',
'M03 · L17 · Diagnostic question',
$m03_l17_ti4$
Ask the learner to predict the next executed statement, state change or return value before running code.
$m03_l17_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'intervention_strategy',
'M03 · L17 · Intervention strategy',
$m03_l17_ti5$
If reasoning fails, reduce the program to one condition, one iteration or one function call and rebuild.
$m03_l17_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'socratic_sequence',
'M03 · L17 · Socratic sequence',
$m03_l17_ti6$
Ask: What is the current state? What executes next? What changes? What is returned? What remains external?
$m03_l17_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'example_ladder',
'M03 · L17 · Example ladder',
$m03_l17_ti7$
Progress from a literal example to parameterised behaviour, then add boundary conditions and failure cases.
$m03_l17_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'diagnostic_question',
'M03 · L17 · Execution diagnostic',
$m03_l17_ti8$
Require equivalent Python and R reasoning and distinguish syntax differences from semantic differences.
$m03_l17_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'teaching_strategy',
'M03 · L17 · Live-console protocol',
$m03_l17_ti9$
Use the live console only after the learner commits to a prediction, then compare prediction with evidence.
$m03_l17_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
'mastery_criterion',
'M03 · L17 · Mastery criterion',
$m03_l17_ti10$
Mastery requires tracing Functional Programming Foundations, writing a small correct example, diagnosing a failure and explaining the corresponding Python/R semantics.
$m03_l17_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
   and s.section_key='ds-ug-101-l12-s07'
),
'branch-boundaries',
'Explore conditional boundaries',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_12_1_py$
value = 10

if value > 10:
    label = "high"
elif value == 10:
    label = "boundary"
else:
    label = "low"

print(label)

$m03_ex_12_1_py$,
$m03_ex_12_1_r$
value <- 10

if (value > 10) {
  label <- "high"
} else if (value == 10) {
  label <- "boundary"
} else {
  label <- "low"
}

print(label)

$m03_ex_12_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=12
   and s.section_key='ds-ug-101-l12-s12'
),
'boolean-logic',
'Combine logical conditions',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_12_2_py$
age = 28
has_id = True

eligible = age >= 18 and has_id
print(eligible)

$m03_ex_12_2_py$,
$m03_ex_12_2_r$
age <- 28
has_id <- TRUE

eligible <- age >= 18 & has_id
print(eligible)

$m03_ex_12_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
   and s.section_key='ds-ug-101-l13-s07'
),
'accumulator-loop',
'Trace an accumulator',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_13_1_py$
values = [2, 4, 6, 8]
total = 0

for value in values:
    total = total + value
    print("value:", value, "total:", total)

$m03_ex_13_1_py$,
$m03_ex_13_1_r$
values <- c(2, 4, 6, 8)
total <- 0

for (value in values) {
  total <- total + value
  print(c(value=value, total=total))
}

$m03_ex_13_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=13
   and s.section_key='ds-ug-101-l13-s12'
),
'while-termination',
'Reason about while-loop termination',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_13_2_py$
x = 1

while x < 20:
    print(x)
    x = x * 2

print("final:", x)

$m03_ex_13_2_py$,
$m03_ex_13_2_r$
x <- 1

while (x < 20) {
  print(x)
  x <- x * 2
}

print(paste("final:", x))

$m03_ex_13_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
   and s.section_key='ds-ug-101-l14-s07'
),
'loop-v-vector',
'Compare explicit and vectorised transformation',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_14_1_py$
import numpy as np

x = np.array([1, 2, 3, 4])

loop_result = []
for value in x:
    loop_result.append(value * 2)

vector_result = x * 2

print(loop_result)
print(vector_result)

$m03_ex_14_1_py$,
$m03_ex_14_1_r$
x <- c(1, 2, 3, 4)

loop_result <- numeric(length(x))
for (i in seq_along(x)) {
  loop_result[i] <- x[i] * 2
}

vector_result <- x * 2

print(loop_result)
print(vector_result)

$m03_ex_14_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=14
   and s.section_key='ds-ug-101-l14-s12'
),
'mask-filter',
'Use vectorised filtering',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_14_2_py$
import numpy as np

x = np.array([3, 8, 2, 11, 5])
print(x[x > 5])

$m03_ex_14_2_py$,
$m03_ex_14_2_r$
x <- c(3, 8, 2, 11, 5)
print(x[x > 5])

$m03_ex_14_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
   and s.section_key='ds-ug-101-l15-s07'
),
'define-function',
'Write and call a function',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_15_1_py$
def centre(values):
    mean_value = sum(values) / len(values)
    return [x - mean_value for x in values]

print(centre([2, 4, 6]))

$m03_ex_15_1_py$,
$m03_ex_15_1_r$
centre <- function(values) {
  mean_value <- mean(values)
  return(values - mean_value)
}

print(centre(c(2, 4, 6)))

$m03_ex_15_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=15
   and s.section_key='ds-ug-101-l15-s12'
),
'return-v-print',
'Compare return and print',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_15_2_py$
def compute_double(x):
    return x * 2

result = compute_double(5)
print(result + 1)

$m03_ex_15_2_py$,
$m03_ex_15_2_r$
compute_double <- function(x) {
  return(x * 2)
}

result <- compute_double(5)
print(result + 1)

$m03_ex_15_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
   and s.section_key='ds-ug-101-l16-s07'
),
'local-scope',
'Inspect local scope',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_16_1_py$
x = 100

def example():
    x = 5
    return x

print(example())
print(x)

$m03_ex_16_1_py$,
$m03_ex_16_1_r$
x <- 100

example <- function() {
  x <- 5
  return(x)
}

print(example())
print(x)

$m03_ex_16_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=16
   and s.section_key='ds-ug-101-l16-s12'
),
'side-effect',
'Separate return value from side effect',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_16_2_py$
def square(x):
    print("computing square")
    return x * x

result = square(4)
print("returned:", result)

$m03_ex_16_2_py$,
$m03_ex_16_2_r$
square <- function(x) {
  print("computing square")
  return(x * x)
}

result <- square(4)
print(paste("returned:", result))

$m03_ex_16_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
   and s.section_key='ds-ug-101-l17-s07'
),
'map-function',
'Apply a function across values',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_17_1_py$
values = [1, 2, 3, 4]

def square(x):
    return x * x

result = list(map(square, values))
print(result)

$m03_ex_17_1_py$,
$m03_ex_17_1_r$
values <- c(1, 2, 3, 4)

square <- function(x) {
  x * x
}

result <- sapply(values, square)
print(result)

$m03_ex_17_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,section_id,slug,title,instructions,
allow_python,allow_r,default_language,
python_starter_code,r_starter_code,
expected_output,package_manifest,
execution_timeout_ms,lifecycle_status,sort_order
)
values(
(
 select l.id
 from public.academic_lessons l
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M03'
   and l.lesson_number=17
   and s.section_key='ds-ug-101-l17-s12'
),
'filter-transform',
'Filter then transform',
'Predict execution before pressing Run. Then run both language versions, modify one condition, loop rule or function component, and explain the changed behaviour.',
true,
true,
'python',
$m03_ex_17_2_py$
values = [-2, 3, -1, 5, 8]

positive = [x for x in values if x > 0]
squared = [x * x for x in positive]

print(squared)

$m03_ex_17_2_py$,
$m03_ex_17_2_r$
values <- c(-2, 3, -1, 5, 8)

positive <- values[values > 0]
squared <- sapply(positive, function(x) x * x)

print(squared)

$m03_ex_17_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


do $verify$
declare
  v_sections integer;
  v_ti integer;
  v_exercises integer;
begin

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M03';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M03';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M03';

  if v_sections<>108 then
    raise exception 'DS M03 expected 108 sections, found %',v_sections;
  end if;

  if v_ti<>60 then
    raise exception 'DS M03 expected 60 TI records, found %',v_ti;
  end if;

  if v_exercises<>12 then
    raise exception 'DS M03 expected 12 coding exercises, found %',v_exercises;
  end if;

  if exists(
    select 1 from(
      select l.id,count(s.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M03'
      group by l.id
    ) q
    where q.n<>18
  ) then
    raise exception 'DS M03 section distribution must be 18 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(ti.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M03'
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'DS M03 TI distribution must be 10 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(e.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_code_exercises e on e.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M03'
      group by l.id
    ) q
    where q.n<>2
  ) then
    raise exception 'DS M03 exercise distribution must be 2 per lesson.';
  end if;

end;
$verify$;

commit;
