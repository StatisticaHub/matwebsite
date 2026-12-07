-- ============================================================
-- DS-UG-101
-- M09 · Applied Programming Synthesis
-- Scholarly Teaching Pack v1
--
-- 3 lessons
-- 54 scholarly sections
-- 30 teaching-intelligence records
-- 6 live coding exercises
-- 3 teaching visuals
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
    and m.module_key='M09';

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M09';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M09';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M09';

  if v_lessons<>3 then
    raise exception 'DS M09 expected 3 lessons, found %',v_lessons;
  end if;

  if v_sections<>0 or v_ti<>0 or v_exercises<>0 then
    raise exception
      'DS M09 requires empty shell. sections=%, TI=%, exercises=%',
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s01',
'A workflow connects many small programming ideas',
'orientation',
$m09_l44_s1$
Real data-science work combines import, validation, transformation, analysis, testing and reporting rather than treating them as separate tricks.

![End-to-End Python Data Workflow](/academic/ds-ug-101/m09/python-workflow.svg)
$m09_l44_s1$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s02',
'Define the analytical contract',
'prerequisite_check',
$m09_l44_s2$
Before coding, identify the input schema, required outputs, assumptions and failure conditions.
$m09_l44_s2$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s03',
'Workflow stages',
'theory',
$m09_l44_s3$
A robust workflow separates ingestion, validation, transformation, analysis and communication.
$m09_l44_s3$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s04',
'Reusable functions',
'theory',
$m09_l44_s4$
Repeated or logically distinct stages should be packaged into functions with clear inputs and outputs.
$m09_l44_s4$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s05',
'Configuration',
'theory',
$m09_l44_s5$
Thresholds, paths and behavioural options should be explicit configuration rather than scattered constants.
$m09_l44_s5$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s06',
'Validation boundary',
'theory',
$m09_l44_s6$
External data should be validated before being trusted by downstream code.
$m09_l44_s6$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s07',
'Small Python pipeline',
'worked_example',
$m09_l44_s7$
Read a small table, validate expected columns, derive a variable and compute a grouped summary.
$m09_l44_s7$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s08',
'Intermediate objects',
'theory',
$m09_l44_s8$
Intermediate structures should have clearly understood schemas and observational units.
$m09_l44_s8$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s09',
'One long notebook cell is an end-to-end workflow',
'misconception',
$m09_l44_s9$
A single block may run successfully while remaining difficult to test, reuse and diagnose.
$m09_l44_s9$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s10',
'Error handling',
'application',
$m09_l44_s10$
Failures should occur near the violated assumption and carry enough context to diagnose the problem.
$m09_l44_s10$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s11',
'Testing workflow functions',
'theory',
$m09_l44_s11$
Unit tests can protect transformation and validation behaviour independently of the full pipeline.
$m09_l44_s11$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s12',
'Validate then summarise',
'worked_example',
$m09_l44_s12$
A function checks score ranges before calculating a group-level mean.
$m09_l44_s12$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s13',
'Logging and provenance',
'theory',
$m09_l44_s13$
Record important execution events, configuration and outputs so a result can be traced.
$m09_l44_s13$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s14',
'Deterministic execution',
'application',
$m09_l44_s14$
Control ordering, seeds and configuration when workflow results depend on them.
$m09_l44_s14$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s15',
'A final DataFrame is sufficient evidence',
'misconception',
$m09_l44_s15$
A trustworthy result also requires knowledge of inputs, transformations and validation.
$m09_l44_s15$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s16',
'Output persistence',
'theory',
$m09_l44_s16$
Generated tables and objects should be written deliberately with reproducible filenames or manifests.
$m09_l44_s16$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s17',
'Workflow audit',
'worked_example',
$m09_l44_s17$
Trace one reported number backward through summary, transformed table, validation and raw input.
$m09_l44_s17$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'ds-ug-101-l44-s18',
'Lesson synthesis',
'application',
$m09_l44_s18$
An end-to-end Python workflow is a chain of explicit, testable contracts from raw input to reported result.
$m09_l44_s18$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s01',
'R workflows integrate data manipulation and reporting',
'orientation',
$m09_l45_s1$
A mature R analysis combines structured projects, functions, validation, tests and literate reporting.

![End-to-End R Data Workflow](/academic/ds-ug-101/m09/r-workflow.svg)
$m09_l45_s1$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s02',
'Separate analysis stages',
'prerequisite_check',
$m09_l45_s2$
Identify what belongs to import, cleaning, transformation, analysis and reporting before writing a long pipeline.
$m09_l45_s2$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s03',
'Import layer',
'theory',
$m09_l45_s3$
Source-reading code should define parsing and missing-value assumptions explicitly.
$m09_l45_s3$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s04',
'Validation layer',
'theory',
$m09_l45_s4$
Check column names, types, ranges and keys before analytical transformations.
$m09_l45_s4$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s05',
'Transformation layer',
'theory',
$m09_l45_s5$
Derived variables and reshaping should preserve clearly defined observational meaning.
$m09_l45_s5$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s06',
'Analysis layer',
'theory',
$m09_l45_s6$
Summaries and models should consume validated, documented inputs.
$m09_l45_s6$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s07',
'Small R pipeline',
'worked_example',
$m09_l45_s7$
Construct a table, validate values, derive a category and compute a grouped summary.
$m09_l45_s7$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s08',
'Functions',
'theory',
$m09_l45_s8$
Reusable transformations and checks should be extracted from repeated interactive code.
$m09_l45_s8$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s09',
'A pipe makes code automatically modular',
'misconception',
$m09_l45_s9$
A long pipeline can still mix responsibilities and hide assumptions.
$m09_l45_s9$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s10',
'Testing analytical helpers',
'application',
$m09_l45_s10$
Small functions can be tested for expected outputs, errors and structural properties.
$m09_l45_s10$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s11',
'Literate reporting',
'theory',
$m09_l45_s11$
Quarto or R Markdown can regenerate tables and narrative from the same analytical code.
$m09_l45_s11$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s12',
'Generated summary statement',
'worked_example',
$m09_l45_s12$
Compute a result and insert it into report text programmatically.
$m09_l45_s12$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s13',
'Environment capture',
'theory',
$m09_l45_s13$
R and package versions should be documented or restored using project environment tooling.
$m09_l45_s13$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s14',
'Project-relative files',
'application',
$m09_l45_s14$
Scripts and reports should locate resources from a stable project structure.
$m09_l45_s14$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s15',
'Saved workspace state is a reproducible workflow',
'misconception',
$m09_l45_s15$
Persisted interactive objects may hide the code required to regenerate them.
$m09_l45_s15$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s16',
'Fresh-session execution',
'theory',
$m09_l45_s16$
Restarting R and rebuilding outputs from source is a strong reproducibility test.
$m09_l45_s16$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s17',
'Traceable output',
'worked_example',
$m09_l45_s17$
Associate a summary with its input file, script, seed and report.
$m09_l45_s17$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'ds-ug-101-l45-s18',
'Lesson synthesis',
'application',
$m09_l45_s18$
An end-to-end R workflow links validated data, modular code and regenerated communication products.
$m09_l45_s18$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s01',
'The final goal is transferable computational reasoning',
'orientation',
$m09_l46_s1$
Python and R differ syntactically, but a reproducible analytical contract should survive translation between them.

![Dual-Language Reproducible Data Science Project](/academic/ds-ug-101/m09/dual-language-project.svg)
$m09_l46_s1$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s02',
'Define shared semantics',
'prerequisite_check',
$m09_l46_s2$
Specify input schema, transformations, missingness rules and expected outputs before implementing either language.
$m09_l46_s2$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s03',
'Language-independent workflow design',
'theory',
$m09_l46_s3$
Data meaning, validation logic and analytical goals should not depend on syntax.
$m09_l46_s3$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s04',
'Equivalent inputs',
'theory',
$m09_l46_s4$
Both implementations should begin from equivalent records, types and missing-value conventions.
$m09_l46_s4$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s05',
'Equivalent transformations',
'theory',
$m09_l46_s5$
Operations such as filtering, deriving variables and grouping should preserve the same observational semantics.
$m09_l46_s5$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s06',
'Equivalent outputs',
'theory',
$m09_l46_s6$
Compare row counts, column names, summaries and important values rather than only printed appearance.
$m09_l46_s6$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s07',
'Parallel implementation',
'worked_example',
$m09_l46_s7$
Implement the same group-summary task in pandas and R and compare the resulting means.
$m09_l46_s7$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s08',
'Cross-language tests',
'theory',
$m09_l46_s8$
Shared expected values can serve as acceptance criteria for both implementations.
$m09_l46_s8$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s09',
'Matching syntax is the objective',
'misconception',
$m09_l46_s9$
The objective is behavioural and analytical equivalence, not textual resemblance.
$m09_l46_s9$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s10',
'Tolerance',
'application',
$m09_l46_s10$
Numerical comparisons may require tolerance because floating-point implementations can differ slightly.
$m09_l46_s10$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s11',
'Metadata equivalence',
'theory',
$m09_l46_s11$
Record language, package versions, configuration and seeds for each implementation.
$m09_l46_s11$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s12',
'Dual-language validation',
'worked_example',
$m09_l46_s12$
Check that Python and R return identical group labels and numerically equivalent summaries.
$m09_l46_s12$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s13',
'Independent implementation as verification',
'theory',
$m09_l46_s13$
A second implementation can reveal hidden assumptions or translation mistakes.
$m09_l46_s13$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s14',
'Project handoff',
'application',
$m09_l46_s14$
Document setup and execution so another analyst can reproduce either workflow from a fresh environment.
$m09_l46_s14$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s15',
'Two programs agreeing proves the result is correct',
'misconception',
$m09_l46_s15$
Both can share the same conceptual mistake, so scientific validation remains necessary.
$m09_l46_s15$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s16',
'Capstone architecture',
'theory',
$m09_l46_s16$
A complete project includes source data, validation, source code, tests, environment specifications, reports and provenance.
$m09_l46_s16$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s17',
'Final reproducibility audit',
'worked_example',
$m09_l46_s17$
Verify fresh execution, language equivalence, expected outputs, tests, documentation and clean project structure.
$m09_l46_s17$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'ds-ug-101-l46-s18',
'Course synthesis',
'application',
$m09_l46_s18$
Programming for data science is the disciplined construction of transparent, testable and reproducible computational reasoning.
$m09_l46_s18$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'teaching_strategy',
'M09 · L44 · Teaching progression',
$m09_l44_ti1$
Teach End-to-End Python Data Workflow by requiring the learner to integrate earlier programming ideas into one explicit analytical contract.
$m09_l44_ti1$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'explanation_variant',
'M09 · L44 · Alternative explanation',
$m09_l44_ti2$
Present the workflow as a sequence of inspectable stages rather than one large code block.
$m09_l44_ti2$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'misconception',
'M09 · L44 · Misconception diagnostic',
$m09_l44_ti3$
Diagnose whether the learner can explain where validation, testing, transformation and reporting belong.
$m09_l44_ti3$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'diagnostic_question',
'M09 · L44 · Diagnostic question',
$m09_l44_ti4$
Ask the learner to predict both the analytical result and the failure points before running the workflow.
$m09_l44_ti4$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'intervention_strategy',
'M09 · L44 · Intervention strategy',
$m09_l44_ti5$
If the learner struggles, decompose the project into input, validation, transformation, analysis, output and provenance.
$m09_l44_ti5$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'socratic_sequence',
'M09 · L44 · Socratic sequence',
$m09_l44_ti6$
Ask: What are the inputs? What assumptions are checked? What is transformed? What is tested? How can the output be regenerated?
$m09_l44_ti6$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'example_ladder',
'M09 · L44 · Example ladder',
$m09_l44_ti7$
Progress from a tiny workflow to a reusable and auditable project structure.
$m09_l44_ti7$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'diagnostic_question',
'M09 · L44 · Execution diagnostic',
$m09_l44_ti8$
Require semantic translation between Python and R without demanding identical syntax.
$m09_l44_ti8$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'teaching_strategy',
'M09 · L44 · Live-console protocol',
$m09_l44_ti9$
Use live exercises as miniature capstones that combine several earlier concepts in one execution.
$m09_l44_ti9$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
'mastery_criterion',
'M09 · L44 · Mastery criterion',
$m09_l44_ti10$
Mastery requires producing and defending a reproducible implementation of End-to-End Python Data Workflow from fresh state to validated output.
$m09_l44_ti10$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'teaching_strategy',
'M09 · L45 · Teaching progression',
$m09_l45_ti1$
Teach End-to-End R Data Workflow by requiring the learner to integrate earlier programming ideas into one explicit analytical contract.
$m09_l45_ti1$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'explanation_variant',
'M09 · L45 · Alternative explanation',
$m09_l45_ti2$
Present the workflow as a sequence of inspectable stages rather than one large code block.
$m09_l45_ti2$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'misconception',
'M09 · L45 · Misconception diagnostic',
$m09_l45_ti3$
Diagnose whether the learner can explain where validation, testing, transformation and reporting belong.
$m09_l45_ti3$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'diagnostic_question',
'M09 · L45 · Diagnostic question',
$m09_l45_ti4$
Ask the learner to predict both the analytical result and the failure points before running the workflow.
$m09_l45_ti4$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'intervention_strategy',
'M09 · L45 · Intervention strategy',
$m09_l45_ti5$
If the learner struggles, decompose the project into input, validation, transformation, analysis, output and provenance.
$m09_l45_ti5$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'socratic_sequence',
'M09 · L45 · Socratic sequence',
$m09_l45_ti6$
Ask: What are the inputs? What assumptions are checked? What is transformed? What is tested? How can the output be regenerated?
$m09_l45_ti6$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'example_ladder',
'M09 · L45 · Example ladder',
$m09_l45_ti7$
Progress from a tiny workflow to a reusable and auditable project structure.
$m09_l45_ti7$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'diagnostic_question',
'M09 · L45 · Execution diagnostic',
$m09_l45_ti8$
Require semantic translation between Python and R without demanding identical syntax.
$m09_l45_ti8$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'teaching_strategy',
'M09 · L45 · Live-console protocol',
$m09_l45_ti9$
Use live exercises as miniature capstones that combine several earlier concepts in one execution.
$m09_l45_ti9$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
'mastery_criterion',
'M09 · L45 · Mastery criterion',
$m09_l45_ti10$
Mastery requires producing and defending a reproducible implementation of End-to-End R Data Workflow from fresh state to validated output.
$m09_l45_ti10$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'teaching_strategy',
'M09 · L46 · Teaching progression',
$m09_l46_ti1$
Teach Dual-Language Reproducible Data Science Project by requiring the learner to integrate earlier programming ideas into one explicit analytical contract.
$m09_l46_ti1$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'explanation_variant',
'M09 · L46 · Alternative explanation',
$m09_l46_ti2$
Present the workflow as a sequence of inspectable stages rather than one large code block.
$m09_l46_ti2$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'misconception',
'M09 · L46 · Misconception diagnostic',
$m09_l46_ti3$
Diagnose whether the learner can explain where validation, testing, transformation and reporting belong.
$m09_l46_ti3$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'diagnostic_question',
'M09 · L46 · Diagnostic question',
$m09_l46_ti4$
Ask the learner to predict both the analytical result and the failure points before running the workflow.
$m09_l46_ti4$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'intervention_strategy',
'M09 · L46 · Intervention strategy',
$m09_l46_ti5$
If the learner struggles, decompose the project into input, validation, transformation, analysis, output and provenance.
$m09_l46_ti5$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'socratic_sequence',
'M09 · L46 · Socratic sequence',
$m09_l46_ti6$
Ask: What are the inputs? What assumptions are checked? What is transformed? What is tested? How can the output be regenerated?
$m09_l46_ti6$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'example_ladder',
'M09 · L46 · Example ladder',
$m09_l46_ti7$
Progress from a tiny workflow to a reusable and auditable project structure.
$m09_l46_ti7$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'diagnostic_question',
'M09 · L46 · Execution diagnostic',
$m09_l46_ti8$
Require semantic translation between Python and R without demanding identical syntax.
$m09_l46_ti8$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'teaching_strategy',
'M09 · L46 · Live-console protocol',
$m09_l46_ti9$
Use live exercises as miniature capstones that combine several earlier concepts in one execution.
$m09_l46_ti9$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
'mastery_criterion',
'M09 · L46 · Mastery criterion',
$m09_l46_ti10$
Mastery requires producing and defending a reproducible implementation of Dual-Language Reproducible Data Science Project from fresh state to validated output.
$m09_l46_ti10$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M09'
   and l.lesson_number=44
   and s.section_key='ds-ug-101-l44-s07'
),
'python-pipeline',
'Build a compact Python workflow',
'Treat this as a miniature project. Predict the expected output and failure conditions, run both languages, modify one assumption, and verify whether the workflow still satisfies its contract.',
true,
true,
'python',
$m09_ex_44_1_py$
import pandas as pd

df = pd.DataFrame({
    "group": ["A", "A", "B", "B"],
    "score": [70, 90, 60, 80]
})

required = {"group", "score"}

if not required.issubset(df.columns):
    raise ValueError("required columns missing")

if ((df["score"] < 0) | (df["score"] > 100)).any():
    raise ValueError("invalid score")

df["passed"] = df["score"] >= 70

summary = (
    df.groupby("group", as_index=False)
      .agg(
          mean_score=("score", "mean"),
          pass_rate=("passed", "mean")
      )
)

print(df)
print(summary)

$m09_ex_44_1_py$,
$m09_ex_44_1_r$
df <- data.frame(
  group=c("A","A","B","B"),
  score=c(70,90,60,80)
)

required <- c("group","score")

if (!all(required %in% names(df))) {
  stop("required columns missing")
}

if (any(df$score < 0 | df$score > 100)) {
  stop("invalid score")
}

df$passed <- df$score >= 70

summary <- aggregate(
  cbind(score, passed) ~ group,
  data=df,
  FUN=mean
)

print(df)
print(summary)

$m09_ex_44_1_r$,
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
   and m.module_key='M09'
   and l.lesson_number=44
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M09'
   and l.lesson_number=44
   and s.section_key='ds-ug-101-l44-s12'
),
'python-workflow-test',
'Test a workflow helper',
'Treat this as a miniature project. Predict the expected output and failure conditions, run both languages, modify one assumption, and verify whether the workflow still satisfies its contract.',
true,
true,
'python',
$m09_ex_44_2_py$
def validate_scores(scores):
    if not scores:
        raise ValueError("empty scores")

    if any(x < 0 or x > 100 for x in scores):
        raise ValueError("invalid score")

    return True

assert validate_scores([0, 50, 100]) is True

try:
    validate_scores([40, 120])
    raise AssertionError("expected error")
except ValueError:
    print("invalid data correctly rejected")

$m09_ex_44_2_py$,
$m09_ex_44_2_r$
validate_scores <- function(scores) {
  if (length(scores) == 0) {
    stop("empty scores")
  }

  if (any(scores < 0 | scores > 100)) {
    stop("invalid score")
  }

  TRUE
}

stopifnot(validate_scores(c(0,50,100)))

failed <- FALSE

tryCatch(
  validate_scores(c(40,120)),
  error=function(e) failed <<- TRUE
)

stopifnot(failed)
print("invalid data correctly rejected")

$m09_ex_44_2_r$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M09'
   and l.lesson_number=45
   and s.section_key='ds-ug-101-l45-s07'
),
'r-pipeline',
'Build a compact R workflow',
'Treat this as a miniature project. Predict the expected output and failure conditions, run both languages, modify one assumption, and verify whether the workflow still satisfies its contract.',
true,
true,
'python',
$m09_ex_45_1_py$
import pandas as pd

df = pd.DataFrame({
    "group": ["A","A","B","B"],
    "value": [4,8,10,14]
})

df["centred"] = (
    df["value"]
    - df.groupby("group")["value"].transform("mean")
)

print(df)

$m09_ex_45_1_py$,
$m09_ex_45_1_r$
df <- data.frame(
  group=c("A","A","B","B"),
  value=c(4,8,10,14)
)

df$group_mean <- ave(
  df$value,
  df$group,
  FUN=mean
)

df$centred <- df$value - df$group_mean

print(df)

$m09_ex_45_1_r$,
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
   and m.module_key='M09'
   and l.lesson_number=45
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M09'
   and l.lesson_number=45
   and s.section_key='ds-ug-101-l45-s12'
),
'generated-report-value',
'Generate a report value',
'Treat this as a miniature project. Predict the expected output and failure conditions, run both languages, modify one assumption, and verify whether the workflow still satisfies its contract.',
true,
true,
'python',
$m09_ex_45_2_py$
values = [4, 8, 10, 14]

mean_value = sum(values) / len(values)

report_line = (
    f"The dataset contains {len(values)} observations "
    f"with mean {mean_value:.1f}."
)

print(report_line)

$m09_ex_45_2_py$,
$m09_ex_45_2_r$
values <- c(4,8,10,14)

mean_value <- mean(values)

report_line <- sprintf(
  "The dataset contains %d observations with mean %.1f.",
  length(values),
  mean_value
)

print(report_line)

$m09_ex_45_2_r$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M09'
   and l.lesson_number=46
   and s.section_key='ds-ug-101-l46-s07'
),
'dual-language-result',
'Check an equivalent grouped result',
'Treat this as a miniature project. Predict the expected output and failure conditions, run both languages, modify one assumption, and verify whether the workflow still satisfies its contract.',
true,
true,
'python',
$m09_ex_46_1_py$
import pandas as pd

df = pd.DataFrame({
    "group": ["A","A","B","B"],
    "value": [4,8,10,14]
})

result = (
    df.groupby("group", as_index=False)
      .agg(mean_value=("value", "mean"))
)

expected = {
    "A": 6.0,
    "B": 12.0
}

observed = dict(
    zip(result["group"], result["mean_value"])
)

print(result)
print("matches contract:", observed == expected)

$m09_ex_46_1_py$,
$m09_ex_46_1_r$
df <- data.frame(
  group=c("A","A","B","B"),
  value=c(4,8,10,14)
)

result <- aggregate(
  value ~ group,
  data=df,
  FUN=mean
)

names(result)[2] <- "mean_value"

expected <- c(A=6, B=12)
observed <- setNames(
  result$mean_value,
  result$group
)

print(result)
print(all(observed[names(expected)] == expected))

$m09_ex_46_1_r$,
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
   and m.module_key='M09'
   and l.lesson_number=46
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M09'
   and l.lesson_number=46
   and s.section_key='ds-ug-101-l46-s12'
),
'capstone-audit',
'Run a reproducibility checklist',
'Treat this as a miniature project. Predict the expected output and failure conditions, run both languages, modify one assumption, and verify whether the workflow still satisfies its contract.',
true,
true,
'python',
$m09_ex_46_2_py$
audit = {
    "schema_validated": True,
    "tests_pass": True,
    "seed_recorded": True,
    "environment_recorded": True,
    "fresh_run_passes": True,
    "outputs_documented": True
}

for item, status in audit.items():
    print(f"{item}: {status}")

print("ready:", all(audit.values()))

$m09_ex_46_2_py$,
$m09_ex_46_2_r$
audit <- c(
  schema_validated=TRUE,
  tests_pass=TRUE,
  seed_recorded=TRUE,
  environment_recorded=TRUE,
  fresh_run_passes=TRUE,
  outputs_documented=TRUE
)

print(audit)
print(all(audit))

$m09_ex_46_2_r$,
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
    and m.module_key='M09';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M09';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M09';

  if v_sections<>54 then
    raise exception 'DS M09 expected 54 sections, found %',v_sections;
  end if;

  if v_ti<>30 then
    raise exception 'DS M09 expected 30 TI records, found %',v_ti;
  end if;

  if v_exercises<>6 then
    raise exception 'DS M09 expected 6 coding exercises, found %',v_exercises;
  end if;

  if exists(
    select 1 from(
      select l.id,count(s.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M09'
      group by l.id
    ) q
    where q.n<>18
  ) then
    raise exception 'DS M09 section distribution must be 18 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(ti.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M09'
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'DS M09 TI distribution must be 10 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(e.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_code_exercises e on e.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M09'
      group by l.id
    ) q
    where q.n<>2
  ) then
    raise exception 'DS M09 exercise distribution must be 2 per lesson.';
  end if;

end;
$verify$;

commit;
