-- ============================================================
-- DS-UG-101
-- M06 · Reliable Programming, Debugging & Testing
-- Scholarly Teaching Pack v1
--
-- 5 lessons
-- 90 scholarly sections
-- 50 teaching-intelligence records
-- 10 live coding exercises
-- 5 teaching visuals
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
    and m.module_key='M06';

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M06';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M06';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M06';

  if v_lessons<>5 then
    raise exception 'DS M06 expected 5 lessons, found %',v_lessons;
  end if;

  if v_sections<>0 or v_ti<>0 or v_exercises<>0 then
    raise exception
      'DS M06 requires empty shell. sections=%, TI=%, exercises=%',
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s01',
'Failures are part of program behaviour',
'orientation',
$m06_l29_s1$
Reliable programs define what should happen when operations cannot be completed normally.

![Exceptions & Error Handling](/academic/ds-ug-101/m06/exception-flow.svg)
$m06_l29_s1$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s02',
'Errors versus incorrect results',
'prerequisite_check',
$m06_l29_s2$
An exception interrupts execution explicitly; a silent incorrect result may be more dangerous because execution continues.
$m06_l29_s2$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s03',
'Exception model',
'theory',
$m06_l29_s3$
Exceptions represent abnormal conditions that propagate through the call stack until handled or reported.
$m06_l29_s3$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s04',
'Python try and except',
'theory',
$m06_l29_s4$
Python uses `try` blocks with `except` handlers for selected exception classes.
$m06_l29_s4$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s05',
'Specific exception types',
'theory',
$m06_l29_s5$
Catching specific exceptions preserves information and avoids hiding unrelated failures.
$m06_l29_s5$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s06',
'else and finally',
'theory',
$m06_l29_s6$
Python can separate successful post-processing from cleanup that must occur regardless of success.
$m06_l29_s6$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s07',
'Invalid numeric conversion',
'worked_example',
$m06_l29_s7$
Attempting to parse nonnumeric text raises an exception that can be handled deliberately.
$m06_l29_s7$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s08',
'R conditions',
'theory',
$m06_l29_s8$
R represents errors, warnings and messages through its condition system.
$m06_l29_s8$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s09',
'Catching every error is not robustness',
'misconception',
$m06_l29_s9$
A broad handler may suppress evidence of programming defects.
$m06_l29_s9$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s10',
'Recoverable failures',
'application',
$m06_l29_s10$
User input or optional resources may justify recovery when an alternative action is meaningful.
$m06_l29_s10$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s11',
'Fail-fast failures',
'theory',
$m06_l29_s11$
Corrupted schemas or violated scientific assumptions often warrant immediate termination.
$m06_l29_s11$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s12',
'Meaningful error message',
'worked_example',
$m06_l29_s12$
A wrapper can catch a low-level parsing problem and report a clearer domain-specific explanation.
$m06_l29_s12$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s13',
'Exception propagation',
'theory',
$m06_l29_s13$
A function need not handle an exception if a higher layer is better placed to decide what recovery means.
$m06_l29_s13$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s14',
'Cleanup',
'application',
$m06_l29_s14$
Resources such as files should be closed or managed even when failures occur.
$m06_l29_s14$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s15',
'Printing an error is not the same as handling it',
'misconception',
$m06_l29_s15$
A program may display a message yet continue in an invalid state.
$m06_l29_s15$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s16',
'Custom errors',
'theory',
$m06_l29_s16$
Custom exception or condition messages can encode domain-relevant failure semantics.
$m06_l29_s16$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s17',
'Boundary failure',
'worked_example',
$m06_l29_s17$
Rejecting an impossible denominator or invalid parameter is preferable to producing meaningless output.
$m06_l29_s17$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'ds-ug-101-l29-s18',
'Lesson synthesis',
'application',
$m06_l29_s18$
Error handling should distinguish recoverable conditions from violations that require explicit failure.
$m06_l29_s18$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s01',
'Defensive programming makes assumptions executable',
'orientation',
$m06_l30_s1$
Important expectations about state can be checked directly rather than left only in comments.

![Assertions & Defensive Programming](/academic/ds-ug-101/m06/assertion-contract.svg)
$m06_l30_s1$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s02',
'Preconditions and postconditions',
'prerequisite_check',
$m06_l30_s2$
A precondition must hold before computation; a postcondition describes what should hold after it.
$m06_l30_s2$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s03',
'Assertions',
'theory',
$m06_l30_s3$
Assertions state conditions that programmers believe must be true at a particular point.
$m06_l30_s3$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s04',
'Python assert',
'theory',
$m06_l30_s4$
Python `assert` can detect internal invariant violations during development and testing.
$m06_l30_s4$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s05',
'R stopifnot',
'theory',
$m06_l30_s5$
R's `stopifnot` provides concise assertion-style checks.
$m06_l30_s5$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s06',
'Input validation',
'theory',
$m06_l30_s6$
Public-facing functions should generally validate user or external input explicitly.
$m06_l30_s6$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s07',
'Positive denominator',
'worked_example',
$m06_l30_s7$
A function can reject a denominator of zero before division.
$m06_l30_s7$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s08',
'Invariants',
'theory',
$m06_l30_s8$
An invariant is a property expected to remain true throughout some stage of computation.
$m06_l30_s8$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s09',
'Assertions are not a substitute for ordinary input validation',
'misconception',
$m06_l30_s9$
Assertions may be disabled or may communicate the wrong interface semantics.
$m06_l30_s9$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s10',
'Shape validation',
'application',
$m06_l30_s10$
Numerical code can verify expected vector lengths or array dimensions.
$m06_l30_s10$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s11',
'Range checks',
'theory',
$m06_l30_s11$
Values may be restricted by mathematical or domain assumptions.
$m06_l30_s11$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s12',
'Probability validation',
'worked_example',
$m06_l30_s12$
A probability parameter should satisfy bounds before being used.
$m06_l30_s12$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s13',
'Defensive copies',
'theory',
$m06_l30_s13$
Copying mutable input can prevent accidental modification when mutation is not part of the contract.
$m06_l30_s13$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s14',
'Explicit dependencies',
'application',
$m06_l30_s14$
Passing configuration and data explicitly reduces hidden global assumptions.
$m06_l30_s14$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s15',
'More checks do not always mean better code',
'misconception',
$m06_l30_s15$
Redundant or meaningless checks can obscure the actual contract.
$m06_l30_s15$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s16',
'Error locality',
'theory',
$m06_l30_s16$
Checking assumptions near their source makes failures easier to diagnose.
$m06_l30_s16$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s17',
'Validate-transform-validate',
'worked_example',
$m06_l30_s17$
A function can validate input, compute a result and then verify a key output invariant.
$m06_l30_s17$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'ds-ug-101-l30-s18',
'Lesson synthesis',
'application',
$m06_l30_s18$
Defensive programming converts critical assumptions into explicit executable checks.
$m06_l30_s18$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s01',
'Tests specify expected behaviour',
'orientation',
$m06_l31_s1$
A unit test checks whether a small piece of code behaves as intended under defined conditions.

![Unit Testing in Python](/academic/ds-ug-101/m06/unit-test-cycle.svg)
$m06_l31_s1$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s02',
'Deterministic functions are easiest to test',
'prerequisite_check',
$m06_l31_s2$
A function with explicit inputs and outputs provides a natural unit-test boundary.
$m06_l31_s2$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s03',
'Arrange–Act–Assert',
'theory',
$m06_l31_s3$
Tests commonly prepare inputs, execute behaviour and assert an expected result.
$m06_l31_s3$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s04',
'Plain assertions',
'theory',
$m06_l31_s4$
Simple Python tests can begin with ordinary functions and `assert` statements.
$m06_l31_s4$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s05',
'pytest model',
'theory',
$m06_l31_s5$
pytest discovers test functions and provides expressive assertions and fixtures.
$m06_l31_s5$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s06',
'Testing ordinary cases',
'theory',
$m06_l31_s6$
Representative valid inputs establish baseline expected behaviour.
$m06_l31_s6$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s07',
'Testing a square function',
'worked_example',
$m06_l31_s7$
A test can assert that squaring 4 returns 16.
$m06_l31_s7$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s08',
'Boundary cases',
'theory',
$m06_l31_s8$
Values at limits often reveal mistakes that ordinary examples miss.
$m06_l31_s8$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s09',
'One passing example does not establish correctness',
'misconception',
$m06_l31_s9$
Tests sample behaviour; they are evidence, not proof.
$m06_l31_s9$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s10',
'Expected exceptions',
'theory',
$m06_l31_s10$
Tests should verify that invalid inputs fail in the intended way.
$m06_l31_s10$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s11',
'Regression tests',
'application',
$m06_l31_s11$
When a bug is fixed, a test can preserve the corrected behaviour against future changes.
$m06_l31_s11$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s12',
'Testing invalid probability',
'worked_example',
$m06_l31_s12$
A unit test can verify that an out-of-range probability raises an error.
$m06_l31_s12$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s13',
'Floating-point comparison',
'theory',
$m06_l31_s13$
Numerical results often require approximate rather than exact equality.
$m06_l31_s13$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s14',
'Parameterized tests',
'application',
$m06_l31_s14$
The same behavioural rule can be checked across multiple inputs.
$m06_l31_s14$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s15',
'Testing implementation details creates brittle tests',
'misconception',
$m06_l31_s15$
Prefer observable behaviour unless internal structure itself is part of the contract.
$m06_l31_s15$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s16',
'Test isolation',
'theory',
$m06_l31_s16$
A unit test should minimise dependence on external state, ordering and unrelated components.
$m06_l31_s16$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s17',
'Three-case test design',
'worked_example',
$m06_l31_s17$
Test a typical case, boundary case and invalid case for one function.
$m06_l31_s17$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'ds-ug-101-l31-s18',
'Lesson synthesis',
'application',
$m06_l31_s18$
Useful tests are small, deterministic, behaviour-focused and informative when they fail.
$m06_l31_s18$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s01',
'R code benefits from executable expectations',
'orientation',
$m06_l32_s1$
Analytical functions should be tested just as ordinary software functions are.

![Testing in R](/academic/ds-ug-101/m06/r-testing.svg)
$m06_l32_s1$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s02',
'Define observable behaviour',
'prerequisite_check',
$m06_l32_s2$
Specify expected return values, classes, dimensions, warnings or errors.
$m06_l32_s2$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s03',
'Base R checks',
'theory',
$m06_l32_s3$
`stopifnot` can support lightweight test-like assertions.
$m06_l32_s3$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s04',
'testthat',
'theory',
$m06_l32_s4$
The `testthat` framework provides structured expectations and test organisation.
$m06_l32_s4$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s05',
'expect_equal',
'theory',
$m06_l32_s5$
Numerical or structural equality can be checked with testing helpers.
$m06_l32_s5$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s06',
'expect_error',
'theory',
$m06_l32_s6$
Invalid input behaviour should be tested explicitly.
$m06_l32_s6$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s07',
'Testing a mean-centering function',
'worked_example',
$m06_l32_s7$
A test can verify that centred values have mean approximately zero.
$m06_l32_s7$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s08',
'expect_true and predicates',
'theory',
$m06_l32_s8$
Logical properties can often be tested more clearly than exact full-object equality.
$m06_l32_s8$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s09',
'Testing analytical code is not optional because results look plausible',
'misconception',
$m06_l32_s9$
Statistical outputs may be numerically reasonable while still wrong.
$m06_l32_s9$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s10',
'Class and dimension tests',
'application',
$m06_l32_s10$
Returned analytical objects should have expected classes, names and dimensions.
$m06_l32_s10$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s11',
'Warnings',
'theory',
$m06_l32_s11$
A test can assert that a warning is produced when warning behaviour is part of the interface.
$m06_l32_s11$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s12',
'Testing input rejection',
'worked_example',
$m06_l32_s12$
A function intended for positive values can be tested against negative input.
$m06_l32_s12$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s13',
'Tolerance',
'theory',
$m06_l32_s13$
Floating-point results should be compared with scientifically appropriate tolerance.
$m06_l32_s13$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s14',
'Reproducible random tests',
'application',
$m06_l32_s14$
Tests involving randomness should control seeds or avoid randomness where possible.
$m06_l32_s14$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s15',
'A fixed seed does not make a poor test meaningful',
'misconception',
$m06_l32_s15$
Reproducibility cannot compensate for testing the wrong property.
$m06_l32_s15$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s16',
'Organising tests',
'theory',
$m06_l32_s16$
Tests should mirror logical software components rather than become one large script.
$m06_l32_s16$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s17',
'Property-based thinking',
'worked_example',
$m06_l32_s17$
Instead of checking one answer, verify a property such as output length matching input length.
$m06_l32_s17$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'ds-ug-101-l32-s18',
'Lesson synthesis',
'application',
$m06_l32_s18$
Testing in R should verify analytical behaviour, object structure, failure modes and numerical tolerance.
$m06_l32_s18$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s01',
'Working code can still be difficult code',
'orientation',
$m06_l33_s1$
Code quality concerns readability, maintainability, testability and clarity in addition to immediate correctness.

![Refactoring, Modularity & Code Quality](/academic/ds-ug-101/m06/refactoring-map.svg)
$m06_l33_s1$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s02',
'Behaviour before restructuring',
'prerequisite_check',
$m06_l33_s2$
Refactoring should preserve intended external behaviour while improving internal organisation.
$m06_l33_s2$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s03',
'Refactoring',
'theory',
$m06_l33_s3$
Refactoring changes code structure without intentionally changing its observable behaviour.
$m06_l33_s3$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s04',
'Duplication',
'theory',
$m06_l33_s4$
Repeated logic increases maintenance risk because fixes must be applied consistently in multiple places.
$m06_l33_s4$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s05',
'Modularity',
'theory',
$m06_l33_s5$
Modules and functions divide a system into components with defined responsibilities.
$m06_l33_s5$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s06',
'Cohesion',
'theory',
$m06_l33_s6$
A well-designed component contains closely related responsibilities.
$m06_l33_s6$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s07',
'Extracting a function',
'worked_example',
$m06_l33_s7$
Repeated data cleaning logic can be moved into one reusable function.
$m06_l33_s7$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s08',
'Coupling',
'theory',
$m06_l33_s8$
Components become harder to change when they depend heavily on each other's internal details.
$m06_l33_s8$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s09',
'Short code is not automatically clean code',
'misconception',
$m06_l33_s9$
Dense expressions may reduce line count while increasing cognitive difficulty.
$m06_l33_s9$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s10',
'Naming',
'application',
$m06_l33_s10$
Names should communicate domain meaning and computational purpose.
$m06_l33_s10$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s11',
'Comments',
'theory',
$m06_l33_s11$
Comments should explain reasoning or constraints rather than repeat obvious syntax.
$m06_l33_s11$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s12',
'Replace duplicated thresholds',
'worked_example',
$m06_l33_s12$
A repeated validation rule can be centralised in one helper.
$m06_l33_s12$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s13',
'Module interfaces',
'theory',
$m06_l33_s13$
A component should expose only what callers need and hide incidental implementation details.
$m06_l33_s13$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s14',
'Tests enable refactoring',
'application',
$m06_l33_s14$
A reliable test suite gives evidence that behaviour remains intact after structural changes.
$m06_l33_s14$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s15',
'Refactoring without tests can silently change behaviour',
'misconception',
$m06_l33_s15$
Structural edits can introduce subtle regression defects.
$m06_l33_s15$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s16',
'Code review criteria',
'theory',
$m06_l33_s16$
Review should consider correctness, readability, failure behaviour, duplication and hidden dependencies.
$m06_l33_s16$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s17',
'Before-and-after decomposition',
'worked_example',
$m06_l33_s17$
A long function can be split into validation, computation and formatting stages.
$m06_l33_s17$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'ds-ug-101-l33-s18',
'Module synthesis',
'application',
$m06_l33_s18$
Reliable programming combines explicit failures, defensive checks, tests and modular design.
$m06_l33_s18$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'teaching_strategy',
'M06 · L29 · Teaching progression',
$m06_l29_ti1$
Teach Exceptions & Error Handling through deliberately failing examples followed by diagnosis and correction.
$m06_l29_ti1$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'explanation_variant',
'M06 · L29 · Alternative explanation',
$m06_l29_ti2$
Contrast normal execution with one controlled failure so learners can see exactly where behaviour diverges in Exceptions & Error Handling.
$m06_l29_ti2$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'misconception',
'M06 · L29 · Misconception diagnostic',
$m06_l29_ti3$
Diagnose whether the learner understands the behavioural contract rather than merely recognising testing syntax.
$m06_l29_ti3$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'diagnostic_question',
'M06 · L29 · Diagnostic question',
$m06_l29_ti4$
Ask the learner to predict whether execution should succeed, fail, warn or return a value before running code.
$m06_l29_ti4$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'intervention_strategy',
'M06 · L29 · Intervention strategy',
$m06_l29_ti5$
If reasoning fails, isolate the smallest function and one failing input before rebuilding the larger example.
$m06_l29_ti5$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'socratic_sequence',
'M06 · L29 · Socratic sequence',
$m06_l29_ti6$
Ask: What behaviour was expected? What was observed? Which assumption failed? Where should that failure be detected?
$m06_l29_ti6$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'example_ladder',
'M06 · L29 · Example ladder',
$m06_l29_ti7$
Progress from ordinary behaviour to boundary cases, invalid input and regression-style testing.
$m06_l29_ti7$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'diagnostic_question',
'M06 · L29 · Execution diagnostic',
$m06_l29_ti8$
Require equivalent reasoning in Python and R even where their exception and testing APIs differ.
$m06_l29_ti8$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'teaching_strategy',
'M06 · L29 · Live-console protocol',
$m06_l29_ti9$
Use the live console to make failures visible and interpretable rather than encouraging trial-and-error patching.
$m06_l29_ti9$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
'mastery_criterion',
'M06 · L29 · Mastery criterion',
$m06_l29_ti10$
Mastery requires explaining, testing and improving Exceptions & Error Handling, including one success case and one intentional failure case.
$m06_l29_ti10$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'teaching_strategy',
'M06 · L30 · Teaching progression',
$m06_l30_ti1$
Teach Assertions & Defensive Programming through deliberately failing examples followed by diagnosis and correction.
$m06_l30_ti1$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'explanation_variant',
'M06 · L30 · Alternative explanation',
$m06_l30_ti2$
Contrast normal execution with one controlled failure so learners can see exactly where behaviour diverges in Assertions & Defensive Programming.
$m06_l30_ti2$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'misconception',
'M06 · L30 · Misconception diagnostic',
$m06_l30_ti3$
Diagnose whether the learner understands the behavioural contract rather than merely recognising testing syntax.
$m06_l30_ti3$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'diagnostic_question',
'M06 · L30 · Diagnostic question',
$m06_l30_ti4$
Ask the learner to predict whether execution should succeed, fail, warn or return a value before running code.
$m06_l30_ti4$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'intervention_strategy',
'M06 · L30 · Intervention strategy',
$m06_l30_ti5$
If reasoning fails, isolate the smallest function and one failing input before rebuilding the larger example.
$m06_l30_ti5$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'socratic_sequence',
'M06 · L30 · Socratic sequence',
$m06_l30_ti6$
Ask: What behaviour was expected? What was observed? Which assumption failed? Where should that failure be detected?
$m06_l30_ti6$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'example_ladder',
'M06 · L30 · Example ladder',
$m06_l30_ti7$
Progress from ordinary behaviour to boundary cases, invalid input and regression-style testing.
$m06_l30_ti7$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'diagnostic_question',
'M06 · L30 · Execution diagnostic',
$m06_l30_ti8$
Require equivalent reasoning in Python and R even where their exception and testing APIs differ.
$m06_l30_ti8$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'teaching_strategy',
'M06 · L30 · Live-console protocol',
$m06_l30_ti9$
Use the live console to make failures visible and interpretable rather than encouraging trial-and-error patching.
$m06_l30_ti9$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
'mastery_criterion',
'M06 · L30 · Mastery criterion',
$m06_l30_ti10$
Mastery requires explaining, testing and improving Assertions & Defensive Programming, including one success case and one intentional failure case.
$m06_l30_ti10$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'teaching_strategy',
'M06 · L31 · Teaching progression',
$m06_l31_ti1$
Teach Unit Testing in Python through deliberately failing examples followed by diagnosis and correction.
$m06_l31_ti1$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'explanation_variant',
'M06 · L31 · Alternative explanation',
$m06_l31_ti2$
Contrast normal execution with one controlled failure so learners can see exactly where behaviour diverges in Unit Testing in Python.
$m06_l31_ti2$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'misconception',
'M06 · L31 · Misconception diagnostic',
$m06_l31_ti3$
Diagnose whether the learner understands the behavioural contract rather than merely recognising testing syntax.
$m06_l31_ti3$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'diagnostic_question',
'M06 · L31 · Diagnostic question',
$m06_l31_ti4$
Ask the learner to predict whether execution should succeed, fail, warn or return a value before running code.
$m06_l31_ti4$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'intervention_strategy',
'M06 · L31 · Intervention strategy',
$m06_l31_ti5$
If reasoning fails, isolate the smallest function and one failing input before rebuilding the larger example.
$m06_l31_ti5$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'socratic_sequence',
'M06 · L31 · Socratic sequence',
$m06_l31_ti6$
Ask: What behaviour was expected? What was observed? Which assumption failed? Where should that failure be detected?
$m06_l31_ti6$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'example_ladder',
'M06 · L31 · Example ladder',
$m06_l31_ti7$
Progress from ordinary behaviour to boundary cases, invalid input and regression-style testing.
$m06_l31_ti7$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'diagnostic_question',
'M06 · L31 · Execution diagnostic',
$m06_l31_ti8$
Require equivalent reasoning in Python and R even where their exception and testing APIs differ.
$m06_l31_ti8$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'teaching_strategy',
'M06 · L31 · Live-console protocol',
$m06_l31_ti9$
Use the live console to make failures visible and interpretable rather than encouraging trial-and-error patching.
$m06_l31_ti9$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
'mastery_criterion',
'M06 · L31 · Mastery criterion',
$m06_l31_ti10$
Mastery requires explaining, testing and improving Unit Testing in Python, including one success case and one intentional failure case.
$m06_l31_ti10$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'teaching_strategy',
'M06 · L32 · Teaching progression',
$m06_l32_ti1$
Teach Testing in R through deliberately failing examples followed by diagnosis and correction.
$m06_l32_ti1$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'explanation_variant',
'M06 · L32 · Alternative explanation',
$m06_l32_ti2$
Contrast normal execution with one controlled failure so learners can see exactly where behaviour diverges in Testing in R.
$m06_l32_ti2$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'misconception',
'M06 · L32 · Misconception diagnostic',
$m06_l32_ti3$
Diagnose whether the learner understands the behavioural contract rather than merely recognising testing syntax.
$m06_l32_ti3$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'diagnostic_question',
'M06 · L32 · Diagnostic question',
$m06_l32_ti4$
Ask the learner to predict whether execution should succeed, fail, warn or return a value before running code.
$m06_l32_ti4$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'intervention_strategy',
'M06 · L32 · Intervention strategy',
$m06_l32_ti5$
If reasoning fails, isolate the smallest function and one failing input before rebuilding the larger example.
$m06_l32_ti5$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'socratic_sequence',
'M06 · L32 · Socratic sequence',
$m06_l32_ti6$
Ask: What behaviour was expected? What was observed? Which assumption failed? Where should that failure be detected?
$m06_l32_ti6$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'example_ladder',
'M06 · L32 · Example ladder',
$m06_l32_ti7$
Progress from ordinary behaviour to boundary cases, invalid input and regression-style testing.
$m06_l32_ti7$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'diagnostic_question',
'M06 · L32 · Execution diagnostic',
$m06_l32_ti8$
Require equivalent reasoning in Python and R even where their exception and testing APIs differ.
$m06_l32_ti8$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'teaching_strategy',
'M06 · L32 · Live-console protocol',
$m06_l32_ti9$
Use the live console to make failures visible and interpretable rather than encouraging trial-and-error patching.
$m06_l32_ti9$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
'mastery_criterion',
'M06 · L32 · Mastery criterion',
$m06_l32_ti10$
Mastery requires explaining, testing and improving Testing in R, including one success case and one intentional failure case.
$m06_l32_ti10$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'teaching_strategy',
'M06 · L33 · Teaching progression',
$m06_l33_ti1$
Teach Refactoring, Modularity & Code Quality through deliberately failing examples followed by diagnosis and correction.
$m06_l33_ti1$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'explanation_variant',
'M06 · L33 · Alternative explanation',
$m06_l33_ti2$
Contrast normal execution with one controlled failure so learners can see exactly where behaviour diverges in Refactoring, Modularity & Code Quality.
$m06_l33_ti2$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'misconception',
'M06 · L33 · Misconception diagnostic',
$m06_l33_ti3$
Diagnose whether the learner understands the behavioural contract rather than merely recognising testing syntax.
$m06_l33_ti3$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'diagnostic_question',
'M06 · L33 · Diagnostic question',
$m06_l33_ti4$
Ask the learner to predict whether execution should succeed, fail, warn or return a value before running code.
$m06_l33_ti4$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'intervention_strategy',
'M06 · L33 · Intervention strategy',
$m06_l33_ti5$
If reasoning fails, isolate the smallest function and one failing input before rebuilding the larger example.
$m06_l33_ti5$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'socratic_sequence',
'M06 · L33 · Socratic sequence',
$m06_l33_ti6$
Ask: What behaviour was expected? What was observed? Which assumption failed? Where should that failure be detected?
$m06_l33_ti6$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'example_ladder',
'M06 · L33 · Example ladder',
$m06_l33_ti7$
Progress from ordinary behaviour to boundary cases, invalid input and regression-style testing.
$m06_l33_ti7$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'diagnostic_question',
'M06 · L33 · Execution diagnostic',
$m06_l33_ti8$
Require equivalent reasoning in Python and R even where their exception and testing APIs differ.
$m06_l33_ti8$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'teaching_strategy',
'M06 · L33 · Live-console protocol',
$m06_l33_ti9$
Use the live console to make failures visible and interpretable rather than encouraging trial-and-error patching.
$m06_l33_ti9$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
'mastery_criterion',
'M06 · L33 · Mastery criterion',
$m06_l33_ti10$
Mastery requires explaining, testing and improving Refactoring, Modularity & Code Quality, including one success case and one intentional failure case.
$m06_l33_ti10$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=29
   and s.section_key='ds-ug-101-l29-s07'
),
'exception-handling',
'Handle a conversion failure',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_29_1_py$
values = ["12", "bad", "19"]

for value in values:
    try:
        number = float(value)
        print("parsed:", number)
    except ValueError:
        print("invalid:", value)

$m06_ex_29_1_py$,
$m06_ex_29_1_r$
values <- c("12", "bad", "19")

for (value in values) {
  number <- suppressWarnings(as.numeric(value))

  if (is.na(number)) {
    print(paste("invalid:", value))
  } else {
    print(paste("parsed:", number))
  }
}

$m06_ex_29_1_r$,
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
   and m.module_key='M06'
   and l.lesson_number=29
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=29
   and s.section_key='ds-ug-101-l29-s12'
),
'fail-clearly',
'Raise a meaningful error',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_29_2_py$
def safe_divide(a, b):
    if b == 0:
        raise ValueError("denominator must be non-zero")
    return a / b

print(safe_divide(8, 2))
print(safe_divide(8, 0))

$m06_ex_29_2_py$,
$m06_ex_29_2_r$
safe_divide <- function(a, b) {
  if (b == 0) {
    stop("denominator must be non-zero")
  }

  a / b
}

print(safe_divide(8, 2))
print(safe_divide(8, 0))

$m06_ex_29_2_r$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=30
   and s.section_key='ds-ug-101-l30-s07'
),
'assert-invariant',
'Check an invariant',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_30_1_py$
def probability_to_percent(p):
    assert 0 <= p <= 1
    return p * 100

print(probability_to_percent(0.35))

$m06_ex_30_1_py$,
$m06_ex_30_1_r$
probability_to_percent <- function(p) {
  stopifnot(p >= 0, p <= 1)
  p * 100
}

print(probability_to_percent(0.35))

$m06_ex_30_1_r$,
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
   and m.module_key='M06'
   and l.lesson_number=30
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=30
   and s.section_key='ds-ug-101-l30-s12'
),
'validate-input',
'Validate before computation',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_30_2_py$
def mean_positive(values):
    if len(values) == 0:
        raise ValueError("values must not be empty")

    if any(x <= 0 for x in values):
        raise ValueError("all values must be positive")

    return sum(values) / len(values)

print(mean_positive([2, 4, 6]))

$m06_ex_30_2_py$,
$m06_ex_30_2_r$
mean_positive <- function(values) {
  if (length(values) == 0) {
    stop("values must not be empty")
  }

  if (any(values <= 0)) {
    stop("all values must be positive")
  }

  mean(values)
}

print(mean_positive(c(2,4,6)))

$m06_ex_30_2_r$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=31
   and s.section_key='ds-ug-101-l31-s07'
),
'python-unit-test',
'Write simple unit tests',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_31_1_py$
def square(x):
    return x * x

def test_square():
    assert square(4) == 16
    assert square(0) == 0
    assert square(-3) == 9

test_square()
print("all tests passed")

$m06_ex_31_1_py$,
$m06_ex_31_1_r$
square <- function(x) {
  x * x
}

stopifnot(square(4) == 16)
stopifnot(square(0) == 0)
stopifnot(square(-3) == 9)

print("all checks passed")

$m06_ex_31_1_r$,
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
   and m.module_key='M06'
   and l.lesson_number=31
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=31
   and s.section_key='ds-ug-101-l31-s12'
),
'test-failure',
'Observe a failing test',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_31_2_py$
def add_one(x):
    return x + 1

expected = 5
actual = add_one(3)

assert actual == expected, f"expected {expected}, got {actual}"

$m06_ex_31_2_py$,
$m06_ex_31_2_r$
add_one <- function(x) {
  x + 1
}

expected <- 5
actual <- add_one(3)

stopifnot(actual == expected)

$m06_ex_31_2_r$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=32
   and s.section_key='ds-ug-101-l32-s07'
),
'r-testing-properties',
'Test a mathematical property',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_32_1_py$
def centre(values):
    m = sum(values) / len(values)
    return [x - m for x in values]

result = centre([2, 4, 6])

assert abs(sum(result) / len(result)) < 1e-12
print(result)

$m06_ex_32_1_py$,
$m06_ex_32_1_r$
centre <- function(values) {
  values - mean(values)
}

result <- centre(c(2,4,6))

stopifnot(abs(mean(result)) < 1e-12)
print(result)

$m06_ex_32_1_r$,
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
   and m.module_key='M06'
   and l.lesson_number=32
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=32
   and s.section_key='ds-ug-101-l32-s12'
),
'expected-error',
'Check invalid input behaviour',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_32_2_py$
def positive_log_input(x):
    if x <= 0:
        raise ValueError("x must be positive")
    return x

try:
    positive_log_input(-1)
    raise AssertionError("expected an error")
except ValueError:
    print("expected error observed")

$m06_ex_32_2_py$,
$m06_ex_32_2_r$
positive_log_input <- function(x) {
  if (x <= 0) {
    stop("x must be positive")
  }
  x
}

observed_error <- FALSE

tryCatch(
  positive_log_input(-1),
  error=function(e) {
    observed_error <<- TRUE
  }
)

stopifnot(observed_error)
print("expected error observed")

$m06_ex_32_2_r$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=33
   and s.section_key='ds-ug-101-l33-s07'
),
'refactor-duplicate',
'Refactor duplicated logic',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_33_1_py$
def valid_probability(p):
    return 0 <= p <= 1

def risk_percent(p):
    if not valid_probability(p):
        raise ValueError("invalid probability")
    return p * 100

def complement(p):
    if not valid_probability(p):
        raise ValueError("invalid probability")
    return 1 - p

print(risk_percent(0.2))
print(complement(0.2))

$m06_ex_33_1_py$,
$m06_ex_33_1_r$
valid_probability <- function(p) {
  p >= 0 && p <= 1
}

risk_percent <- function(p) {
  if (!valid_probability(p)) stop("invalid probability")
  p * 100
}

complement <- function(p) {
  if (!valid_probability(p)) stop("invalid probability")
  1 - p
}

print(risk_percent(0.2))
print(complement(0.2))

$m06_ex_33_1_r$,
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
   and m.module_key='M06'
   and l.lesson_number=33
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M06'
   and l.lesson_number=33
   and s.section_key='ds-ug-101-l33-s12'
),
'decompose-function',
'Separate validation and computation',
'Predict whether the code should succeed or fail before execution. Run both language versions, inspect the result or error, then modify one assumption, boundary or test and explain the effect.',
true,
true,
'python',
$m06_ex_33_2_py$
def validate_scores(scores):
    if len(scores) == 0:
        raise ValueError("no scores")
    if any(x < 0 or x > 100 for x in scores):
        raise ValueError("scores must be between 0 and 100")

def average_score(scores):
    validate_scores(scores)
    return sum(scores) / len(scores)

print(average_score([70, 80, 90]))

$m06_ex_33_2_py$,
$m06_ex_33_2_r$
validate_scores <- function(scores) {
  if (length(scores) == 0) stop("no scores")
  if (any(scores < 0 | scores > 100)) {
    stop("scores must be between 0 and 100")
  }
}

average_score <- function(scores) {
  validate_scores(scores)
  mean(scores)
}

print(average_score(c(70,80,90)))

$m06_ex_33_2_r$,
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
    and m.module_key='M06';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M06';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M06';

  if v_sections<>90 then
    raise exception 'DS M06 expected 90 sections, found %',v_sections;
  end if;

  if v_ti<>50 then
    raise exception 'DS M06 expected 50 TI records, found %',v_ti;
  end if;

  if v_exercises<>10 then
    raise exception 'DS M06 expected 10 coding exercises, found %',v_exercises;
  end if;

  if exists(
    select 1 from(
      select l.id,count(s.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M06'
      group by l.id
    ) q
    where q.n<>18
  ) then
    raise exception 'DS M06 section distribution must be 18 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(ti.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M06'
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'DS M06 TI distribution must be 10 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(e.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_code_exercises e on e.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M06'
      group by l.id
    ) q
    where q.n<>2
  ) then
    raise exception 'DS M06 exercise distribution must be 2 per lesson.';
  end if;

end;
$verify$;

commit;
