-- ============================================================
-- DS-UG-101
-- M08 · Reproducible Computational Workflows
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
    and m.module_key='M08';

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M08';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M08';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M08';

  if v_lessons<>5 then
    raise exception 'DS M08 expected 5 lessons, found %',v_lessons;
  end if;

  if v_sections<>0 or v_ti<>0 or v_exercises<>0 then
    raise exception
      'DS M08 requires empty shell. sections=%, TI=%, exercises=%',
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s01',
'A project is more than a collection of scripts',
'orientation',
$m08_l39_s1$
Reliable data-science work separates inputs, source code, tests, outputs and documentation into a deliberate structure.

![Project Organisation for Data Science](/academic/ds-ug-101/m08/project-structure.svg)
$m08_l39_s1$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s02',
'Identify project components',
'prerequisite_check',
$m08_l39_s2$
Before organising files, distinguish raw data, derived data, executable code, reports and temporary artefacts.
$m08_l39_s2$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s03',
'Project root',
'theory',
$m08_l39_s3$
A project root provides a stable reference point for paths, configuration and version control.
$m08_l39_s3$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s04',
'Raw data',
'theory',
$m08_l39_s4$
Source data should generally be preserved unchanged so that transformations remain auditable.
$m08_l39_s4$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s05',
'Derived data',
'theory',
$m08_l39_s5$
Cleaned or transformed datasets should be regenerated from raw data and code rather than manually overwritten.
$m08_l39_s5$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s06',
'Source code directories',
'theory',
$m08_l39_s6$
Reusable Python and R functions belong in explicit source locations rather than being scattered across notebooks.
$m08_l39_s6$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s07',
'A minimal project tree',
'worked_example',
$m08_l39_s7$
Organise `data`, `src`, `tests`, `reports` and configuration under one project root.
$m08_l39_s7$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s08',
'Outputs',
'theory',
$m08_l39_s8$
Tables, figures and rendered reports should be separated from source code and raw input.
$m08_l39_s8$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s09',
'Desktop folders are not a project architecture',
'misconception',
$m08_l39_s9$
Machine-specific locations obscure dependencies and make handoff difficult.
$m08_l39_s9$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s10',
'Naming conventions',
'application',
$m08_l39_s10$
Consistent file and directory names reduce ambiguity and improve automation.
$m08_l39_s10$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s11',
'Temporary artefacts',
'theory',
$m08_l39_s11$
Caches and temporary files should be distinguishable from durable project outputs.
$m08_l39_s11$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s12',
'Raw-to-derived flow',
'worked_example',
$m08_l39_s12$
A script reads `data/raw`, performs cleaning and writes only to `data/derived`.
$m08_l39_s12$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s13',
'README files',
'theory',
$m08_l39_s13$
A README should explain purpose, structure, setup and core execution steps.
$m08_l39_s13$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s14',
'One-command thinking',
'application',
$m08_l39_s14$
A mature project should move toward a small number of documented entry points for common workflows.
$m08_l39_s14$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s15',
'More folders always mean better organisation',
'misconception',
$m08_l39_s15$
Structure should reflect meaningful responsibilities rather than arbitrary fragmentation.
$m08_l39_s15$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s16',
'Separation of concerns',
'theory',
$m08_l39_s16$
Data ingestion, transformation, analysis and reporting can be separated into modules with clear interfaces.
$m08_l39_s16$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s17',
'Project audit',
'worked_example',
$m08_l39_s17$
Inspect a project and identify files that are misplaced, manually generated or impossible to reproduce.
$m08_l39_s17$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'ds-ug-101-l39-s18',
'Lesson synthesis',
'application',
$m08_l39_s18$
Project organisation makes computational dependencies visible and prepares analysis for automation, review and collaboration.
$m08_l39_s18$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s01',
'Software versions are analytical dependencies',
'orientation',
$m08_l40_s1$
Code can behave differently when language runtimes or packages change.

![Package & Environment Management](/academic/ds-ug-101/m08/environment-lock.svg)
$m08_l40_s1$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s02',
'Runtime versus package',
'prerequisite_check',
$m08_l40_s2$
Python or R itself is one dependency; installed libraries form additional dependencies.
$m08_l40_s2$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s03',
'Isolated environments',
'theory',
$m08_l40_s3$
Project-specific environments reduce interference between unrelated projects.
$m08_l40_s3$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s04',
'Python virtual environments',
'theory',
$m08_l40_s4$
Python environments isolate interpreters and installed packages.
$m08_l40_s4$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s05',
'Conda-style environments',
'theory',
$m08_l40_s5$
Environment managers can coordinate language runtimes and compiled dependencies.
$m08_l40_s5$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s06',
'R project environments',
'theory',
$m08_l40_s6$
Tools such as `renv` can record and restore project-specific R package versions.
$m08_l40_s6$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s07',
'Dependency inventory',
'worked_example',
$m08_l40_s7$
List the packages a workflow actually imports rather than documenting everything installed on the machine.
$m08_l40_s7$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s08',
'Version constraints',
'theory',
$m08_l40_s8$
Dependency specifications may pin exact versions or allow controlled ranges.
$m08_l40_s8$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s09',
'The latest package version is always best for reproducibility',
'misconception',
$m08_l40_s9$
Updating dependencies can change APIs, numerical behaviour or transitive dependencies.
$m08_l40_s9$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s10',
'Lock files',
'application',
$m08_l40_s10$
Lock files capture resolved package versions so another environment can reproduce the dependency graph.
$m08_l40_s10$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s11',
'Transitive dependencies',
'theory',
$m08_l40_s11$
A package may depend on other packages that influence reproducibility even when they are not imported directly.
$m08_l40_s11$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s12',
'Environment specification',
'worked_example',
$m08_l40_s12$
Compare a loose dependency list with an exact environment snapshot.
$m08_l40_s12$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s13',
'System dependencies',
'theory',
$m08_l40_s13$
Compiled packages may rely on operating-system libraries outside Python or R package managers.
$m08_l40_s13$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s14',
'Environment restoration',
'application',
$m08_l40_s14$
A reproducible setup should document how to create a fresh environment from declared dependencies.
$m08_l40_s14$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s15',
'Sharing source code alone shares the environment',
'misconception',
$m08_l40_s15$
The recipient may have incompatible package or language versions.
$m08_l40_s15$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s16',
'Minimal dependencies',
'theory',
$m08_l40_s16$
Reducing unnecessary dependencies lowers complexity and potential compatibility problems.
$m08_l40_s16$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s17',
'Fresh-environment test',
'worked_example',
$m08_l40_s17$
Recreate an environment from its specification and run the project's tests or smoke workflow.
$m08_l40_s17$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'ds-ug-101-l40-s18',
'Lesson synthesis',
'application',
$m08_l40_s18$
Environment management treats software versions as part of the computational specification.
$m08_l40_s18$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s01',
'Version control records the evolution of work',
'orientation',
$m08_l41_s1$
Git stores meaningful project states and allows changes to be inspected, compared and recovered.

![Git Fundamentals for Data Science](/academic/ds-ug-101/m08/git-history.svg)
$m08_l41_s1$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s02',
'Working tree, staging area and commits',
'prerequisite_check',
$m08_l41_s2$
Git distinguishes current files, selected changes and committed history.
$m08_l41_s2$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s03',
'Repository',
'theory',
$m08_l41_s3$
A Git repository stores version history and metadata for a project.
$m08_l41_s3$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s04',
'git status',
'theory',
$m08_l41_s4$
Status reveals tracked, modified, staged and untracked files.
$m08_l41_s4$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s05',
'git add',
'theory',
$m08_l41_s5$
Staging selects changes intended for the next commit.
$m08_l41_s5$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s06',
'git commit',
'theory',
$m08_l41_s6$
A commit records a project checkpoint with metadata and a message.
$m08_l41_s6$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s07',
'Small checkpoint',
'worked_example',
$m08_l41_s7$
Stage one source change and create a commit describing the completed behaviour.
$m08_l41_s7$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s08',
'Commit messages',
'theory',
$m08_l41_s8$
Messages should explain the meaningful project change rather than merely restating filenames.
$m08_l41_s8$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s09',
'Git is only for collaborative software teams',
'misconception',
$m08_l41_s9$
Individual analytical projects benefit from history, rollback and provenance.
$m08_l41_s9$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s10',
'Inspecting diffs',
'application',
$m08_l41_s10$
Diffs show exactly what changed before or between commits.
$m08_l41_s10$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s11',
'Branches',
'theory',
$m08_l41_s11$
Branches allow independent lines of development without immediately changing the main history.
$m08_l41_s11$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s12',
'Feature branch concept',
'worked_example',
$m08_l41_s12$
Create a branch for an analysis change, commit there and compare it with main.
$m08_l41_s12$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s13',
'Merging',
'theory',
$m08_l41_s13$
Merging integrates compatible lines of history and may require conflict resolution.
$m08_l41_s13$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s14',
'Remote repositories',
'application',
$m08_l41_s14$
Remotes provide shared or backed-up copies of repository history.
$m08_l41_s14$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s15',
'Version control means committing every generated file',
'misconception',
$m08_l41_s15$
Large raw data, secrets, caches and reproducible build artefacts may need exclusion.
$m08_l41_s15$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s16',
'gitignore',
'theory',
$m08_l41_s16$
Ignore rules prevent selected files or patterns from being treated as ordinary tracked project content.
$m08_l41_s16$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s17',
'Analytical repository audit',
'worked_example',
$m08_l41_s17$
Identify source files to track and temporary, secret or generated files to exclude.
$m08_l41_s17$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'ds-ug-101-l41-s18',
'Lesson synthesis',
'application',
$m08_l41_s18$
Git provides an inspectable history linking analytical changes to explicit project checkpoints.
$m08_l41_s18$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s01',
'Reproducibility requires control over variable inputs',
'orientation',
$m08_l42_s1$
Configuration, randomness and environment state can all alter computational results.

![Configuration, Seeds & Deterministic Workflows](/academic/ds-ug-101/m08/deterministic-workflow.svg)
$m08_l42_s1$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s02',
'Deterministic versus stochastic computation',
'prerequisite_check',
$m08_l42_s2$
A deterministic procedure returns the same result for the same controlled inputs; a stochastic procedure includes randomness.
$m08_l42_s2$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s03',
'Configuration',
'theory',
$m08_l42_s3$
Parameters such as file locations, thresholds and model options should be explicit rather than hidden throughout source code.
$m08_l42_s3$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s04',
'Configuration objects',
'theory',
$m08_l42_s4$
Dictionaries, lists or structured files can centralise parameters used across a workflow.
$m08_l42_s4$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s05',
'Random seeds',
'theory',
$m08_l42_s5$
Pseudo-random generators can be initialised with a seed to reproduce a particular random sequence.
$m08_l42_s5$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s06',
'Python seeds',
'theory',
$m08_l42_s6$
Randomness may come from Python, NumPy or specialised libraries, each potentially requiring control.
$m08_l42_s6$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s07',
'Repeatable random sample',
'worked_example',
$m08_l42_s7$
Setting a NumPy seed before sampling yields the same sequence across equivalent runs.
$m08_l42_s7$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s08',
'R seeds',
'theory',
$m08_l42_s8$
`set.seed()` controls R's pseudo-random generator for reproducible stochastic operations.
$m08_l42_s8$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s09',
'Setting one seed controls every source of randomness',
'misconception',
$m08_l42_s9$
Parallel systems, external libraries and hardware-specific algorithms may introduce additional nondeterminism.
$m08_l42_s9$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s10',
'Simulation studies',
'application',
$m08_l42_s10$
Simulation code should record seeds, parameters and iteration counts.
$m08_l42_s10$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s11',
'Configuration versus code',
'theory',
$m08_l42_s11$
Changing an analytical parameter should not require editing unrelated source logic.
$m08_l42_s11$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s12',
'Threshold configuration',
'worked_example',
$m08_l42_s12$
Move a classification threshold from a hard-coded expression into a named configuration object.
$m08_l42_s12$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s13',
'Deterministic ordering',
'theory',
$m08_l42_s13$
File discovery, set-like collections or parallel execution can produce variable ordering unless explicitly controlled.
$m08_l42_s13$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s14',
'Stable outputs',
'application',
$m08_l42_s14$
Sorting rows, labels or files before export can improve deterministic comparison.
$m08_l42_s14$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s15',
'Identical printed summaries prove identical workflows',
'misconception',
$m08_l42_s15$
Underlying ordering, intermediate objects or environments may still differ.
$m08_l42_s15$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s16',
'Reproducibility metadata',
'theory',
$m08_l42_s16$
Important configuration and seed values should be stored alongside outputs or logs.
$m08_l42_s16$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s17',
'Configuration fingerprint',
'worked_example',
$m08_l42_s17$
Serialise selected parameters into a stable representation that can be associated with an output.
$m08_l42_s17$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'ds-ug-101-l42-s18',
'Lesson synthesis',
'application',
$m08_l42_s18$
Deterministic workflows make variable inputs, random state and execution assumptions explicit.
$m08_l42_s18$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s01',
'A result should be explainable after it is produced',
'orientation',
$m08_l43_s1$
Documentation and provenance connect outputs to data, code, configuration and execution history.

![Documentation, Logging & Provenance](/academic/ds-ug-101/m08/provenance-chain.svg)
$m08_l43_s1$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s02',
'Documentation versus logging',
'prerequisite_check',
$m08_l43_s2$
Documentation explains intended use and design; logs record events that occurred during execution.
$m08_l43_s2$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s03',
'README documentation',
'theory',
$m08_l43_s3$
Project-level documentation should explain purpose, setup, structure and major workflows.
$m08_l43_s3$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s04',
'Function documentation',
'theory',
$m08_l43_s4$
Functions should communicate inputs, outputs, assumptions and important failure conditions.
$m08_l43_s4$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s05',
'Logging',
'theory',
$m08_l43_s5$
Logs capture structured execution events useful for monitoring and diagnosis.
$m08_l43_s5$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s06',
'Log levels',
'theory',
$m08_l43_s6$
Debug, info, warning and error messages represent different levels of operational significance.
$m08_l43_s6$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s07',
'Simple workflow log',
'worked_example',
$m08_l43_s7$
Record when an input is read, how many records are processed and where output is written.
$m08_l43_s7$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s08',
'Provenance',
'theory',
$m08_l43_s8$
Provenance describes where data and results came from and how they were transformed.
$m08_l43_s8$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s09',
'A final filename is sufficient provenance',
'misconception',
$m08_l43_s9$
`final_results_v2_revised.csv` does not reveal its generating inputs, code or configuration.
$m08_l43_s9$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s10',
'Execution metadata',
'application',
$m08_l43_s10$
Record timestamps, code versions, package versions, seeds and configuration when appropriate.
$m08_l43_s10$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s11',
'Checksums and fingerprints',
'theory',
$m08_l43_s11$
Hashes can identify exact file or configuration contents without relying solely on names.
$m08_l43_s11$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s12',
'Data fingerprint',
'worked_example',
$m08_l43_s12$
Compute a digest of input content and associate it with a generated result.
$m08_l43_s12$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s13',
'Structured logs',
'theory',
$m08_l43_s13$
Machine-readable logs support filtering, aggregation and automated monitoring.
$m08_l43_s13$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s14',
'Run manifests',
'application',
$m08_l43_s14$
A workflow can emit a manifest summarising inputs, parameters, software version and outputs.
$m08_l43_s14$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s15',
'More logging is always better',
'misconception',
$m08_l43_s15$
Excessive logs create noise and may expose sensitive information.
$m08_l43_s15$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s16',
'Sensitive data',
'theory',
$m08_l43_s16$
Logs and provenance artefacts must avoid leaking confidential or personally identifiable information.
$m08_l43_s16$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s17',
'Provenance chain',
'worked_example',
$m08_l43_s17$
Link a result to source data, script version, configuration and execution metadata.
$m08_l43_s17$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'ds-ug-101-l43-s18',
'Module synthesis',
'application',
$m08_l43_s18$
Professional reproducibility combines project structure, controlled environments, version history, deterministic configuration and inspectable provenance.
$m08_l43_s18$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'teaching_strategy',
'M08 · L39 · Teaching progression',
$m08_l39_ti1$
Teach Project Organisation for Data Science as part of a complete professional workflow rather than an isolated tooling skill.
$m08_l39_ti1$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'explanation_variant',
'M08 · L39 · Alternative explanation',
$m08_l39_ti2$
Contrast a fragile ad-hoc workflow with a reproducible workflow for Project Organisation for Data Science.
$m08_l39_ti2$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'misconception',
'M08 · L39 · Misconception diagnostic',
$m08_l39_ti3$
Diagnose whether the learner can identify hidden project, environment, version or provenance dependencies.
$m08_l39_ti3$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'diagnostic_question',
'M08 · L39 · Diagnostic question',
$m08_l39_ti4$
Ask the learner to predict which changes could alter a result even when analytical code appears unchanged.
$m08_l39_ti4$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'intervention_strategy',
'M08 · L39 · Intervention strategy',
$m08_l39_ti5$
If reasoning fails, reduce the workflow to explicit inputs, code, configuration, environment and outputs.
$m08_l39_ti5$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'socratic_sequence',
'M08 · L39 · Socratic sequence',
$m08_l39_ti6$
Ask: What is controlled? What is hidden? What changed? Could another person reconstruct the same result?
$m08_l39_ti6$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'example_ladder',
'M08 · L39 · Example ladder',
$m08_l39_ti7$
Progress from a minimal project to versioned, configured and documented execution.
$m08_l39_ti7$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'diagnostic_question',
'M08 · L39 · Execution diagnostic',
$m08_l39_ti8$
Require equivalent reasoning for Python and R environments even when their tooling differs.
$m08_l39_ti8$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'teaching_strategy',
'M08 · L39 · Live-console protocol',
$m08_l39_ti9$
Use live exercises to model workflow metadata and deterministic behaviour before introducing full external tools.
$m08_l39_ti9$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
'mastery_criterion',
'M08 · L39 · Mastery criterion',
$m08_l39_ti10$
Mastery requires explaining and designing a reproducible implementation of Project Organisation for Data Science, including one realistic failure mode.
$m08_l39_ti10$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'teaching_strategy',
'M08 · L40 · Teaching progression',
$m08_l40_ti1$
Teach Package & Environment Management as part of a complete professional workflow rather than an isolated tooling skill.
$m08_l40_ti1$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'explanation_variant',
'M08 · L40 · Alternative explanation',
$m08_l40_ti2$
Contrast a fragile ad-hoc workflow with a reproducible workflow for Package & Environment Management.
$m08_l40_ti2$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'misconception',
'M08 · L40 · Misconception diagnostic',
$m08_l40_ti3$
Diagnose whether the learner can identify hidden project, environment, version or provenance dependencies.
$m08_l40_ti3$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'diagnostic_question',
'M08 · L40 · Diagnostic question',
$m08_l40_ti4$
Ask the learner to predict which changes could alter a result even when analytical code appears unchanged.
$m08_l40_ti4$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'intervention_strategy',
'M08 · L40 · Intervention strategy',
$m08_l40_ti5$
If reasoning fails, reduce the workflow to explicit inputs, code, configuration, environment and outputs.
$m08_l40_ti5$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'socratic_sequence',
'M08 · L40 · Socratic sequence',
$m08_l40_ti6$
Ask: What is controlled? What is hidden? What changed? Could another person reconstruct the same result?
$m08_l40_ti6$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'example_ladder',
'M08 · L40 · Example ladder',
$m08_l40_ti7$
Progress from a minimal project to versioned, configured and documented execution.
$m08_l40_ti7$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'diagnostic_question',
'M08 · L40 · Execution diagnostic',
$m08_l40_ti8$
Require equivalent reasoning for Python and R environments even when their tooling differs.
$m08_l40_ti8$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'teaching_strategy',
'M08 · L40 · Live-console protocol',
$m08_l40_ti9$
Use live exercises to model workflow metadata and deterministic behaviour before introducing full external tools.
$m08_l40_ti9$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
'mastery_criterion',
'M08 · L40 · Mastery criterion',
$m08_l40_ti10$
Mastery requires explaining and designing a reproducible implementation of Package & Environment Management, including one realistic failure mode.
$m08_l40_ti10$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'teaching_strategy',
'M08 · L41 · Teaching progression',
$m08_l41_ti1$
Teach Git Fundamentals for Data Science as part of a complete professional workflow rather than an isolated tooling skill.
$m08_l41_ti1$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'explanation_variant',
'M08 · L41 · Alternative explanation',
$m08_l41_ti2$
Contrast a fragile ad-hoc workflow with a reproducible workflow for Git Fundamentals for Data Science.
$m08_l41_ti2$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'misconception',
'M08 · L41 · Misconception diagnostic',
$m08_l41_ti3$
Diagnose whether the learner can identify hidden project, environment, version or provenance dependencies.
$m08_l41_ti3$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'diagnostic_question',
'M08 · L41 · Diagnostic question',
$m08_l41_ti4$
Ask the learner to predict which changes could alter a result even when analytical code appears unchanged.
$m08_l41_ti4$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'intervention_strategy',
'M08 · L41 · Intervention strategy',
$m08_l41_ti5$
If reasoning fails, reduce the workflow to explicit inputs, code, configuration, environment and outputs.
$m08_l41_ti5$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'socratic_sequence',
'M08 · L41 · Socratic sequence',
$m08_l41_ti6$
Ask: What is controlled? What is hidden? What changed? Could another person reconstruct the same result?
$m08_l41_ti6$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'example_ladder',
'M08 · L41 · Example ladder',
$m08_l41_ti7$
Progress from a minimal project to versioned, configured and documented execution.
$m08_l41_ti7$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'diagnostic_question',
'M08 · L41 · Execution diagnostic',
$m08_l41_ti8$
Require equivalent reasoning for Python and R environments even when their tooling differs.
$m08_l41_ti8$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'teaching_strategy',
'M08 · L41 · Live-console protocol',
$m08_l41_ti9$
Use live exercises to model workflow metadata and deterministic behaviour before introducing full external tools.
$m08_l41_ti9$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
'mastery_criterion',
'M08 · L41 · Mastery criterion',
$m08_l41_ti10$
Mastery requires explaining and designing a reproducible implementation of Git Fundamentals for Data Science, including one realistic failure mode.
$m08_l41_ti10$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'teaching_strategy',
'M08 · L42 · Teaching progression',
$m08_l42_ti1$
Teach Configuration, Seeds & Deterministic Workflows as part of a complete professional workflow rather than an isolated tooling skill.
$m08_l42_ti1$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'explanation_variant',
'M08 · L42 · Alternative explanation',
$m08_l42_ti2$
Contrast a fragile ad-hoc workflow with a reproducible workflow for Configuration, Seeds & Deterministic Workflows.
$m08_l42_ti2$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'misconception',
'M08 · L42 · Misconception diagnostic',
$m08_l42_ti3$
Diagnose whether the learner can identify hidden project, environment, version or provenance dependencies.
$m08_l42_ti3$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'diagnostic_question',
'M08 · L42 · Diagnostic question',
$m08_l42_ti4$
Ask the learner to predict which changes could alter a result even when analytical code appears unchanged.
$m08_l42_ti4$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'intervention_strategy',
'M08 · L42 · Intervention strategy',
$m08_l42_ti5$
If reasoning fails, reduce the workflow to explicit inputs, code, configuration, environment and outputs.
$m08_l42_ti5$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'socratic_sequence',
'M08 · L42 · Socratic sequence',
$m08_l42_ti6$
Ask: What is controlled? What is hidden? What changed? Could another person reconstruct the same result?
$m08_l42_ti6$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'example_ladder',
'M08 · L42 · Example ladder',
$m08_l42_ti7$
Progress from a minimal project to versioned, configured and documented execution.
$m08_l42_ti7$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'diagnostic_question',
'M08 · L42 · Execution diagnostic',
$m08_l42_ti8$
Require equivalent reasoning for Python and R environments even when their tooling differs.
$m08_l42_ti8$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'teaching_strategy',
'M08 · L42 · Live-console protocol',
$m08_l42_ti9$
Use live exercises to model workflow metadata and deterministic behaviour before introducing full external tools.
$m08_l42_ti9$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
'mastery_criterion',
'M08 · L42 · Mastery criterion',
$m08_l42_ti10$
Mastery requires explaining and designing a reproducible implementation of Configuration, Seeds & Deterministic Workflows, including one realistic failure mode.
$m08_l42_ti10$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'teaching_strategy',
'M08 · L43 · Teaching progression',
$m08_l43_ti1$
Teach Documentation, Logging & Provenance as part of a complete professional workflow rather than an isolated tooling skill.
$m08_l43_ti1$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'explanation_variant',
'M08 · L43 · Alternative explanation',
$m08_l43_ti2$
Contrast a fragile ad-hoc workflow with a reproducible workflow for Documentation, Logging & Provenance.
$m08_l43_ti2$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'misconception',
'M08 · L43 · Misconception diagnostic',
$m08_l43_ti3$
Diagnose whether the learner can identify hidden project, environment, version or provenance dependencies.
$m08_l43_ti3$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'diagnostic_question',
'M08 · L43 · Diagnostic question',
$m08_l43_ti4$
Ask the learner to predict which changes could alter a result even when analytical code appears unchanged.
$m08_l43_ti4$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'intervention_strategy',
'M08 · L43 · Intervention strategy',
$m08_l43_ti5$
If reasoning fails, reduce the workflow to explicit inputs, code, configuration, environment and outputs.
$m08_l43_ti5$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'socratic_sequence',
'M08 · L43 · Socratic sequence',
$m08_l43_ti6$
Ask: What is controlled? What is hidden? What changed? Could another person reconstruct the same result?
$m08_l43_ti6$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'example_ladder',
'M08 · L43 · Example ladder',
$m08_l43_ti7$
Progress from a minimal project to versioned, configured and documented execution.
$m08_l43_ti7$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'diagnostic_question',
'M08 · L43 · Execution diagnostic',
$m08_l43_ti8$
Require equivalent reasoning for Python and R environments even when their tooling differs.
$m08_l43_ti8$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'teaching_strategy',
'M08 · L43 · Live-console protocol',
$m08_l43_ti9$
Use live exercises to model workflow metadata and deterministic behaviour before introducing full external tools.
$m08_l43_ti9$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
'mastery_criterion',
'M08 · L43 · Mastery criterion',
$m08_l43_ti10$
Mastery requires explaining and designing a reproducible implementation of Documentation, Logging & Provenance, including one realistic failure mode.
$m08_l43_ti10$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=39
   and s.section_key='ds-ug-101-l39-s07'
),
'project-layout',
'Represent a project structure',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_39_1_py$
project = {
    "data": ["raw", "derived"],
    "src": ["python", "R"],
    "tests": ["unit", "fixtures"],
    "reports": ["figures", "tables"]
}

for folder, children in project.items():
    print(folder)
    for child in children:
        print("  -", child)

$m08_ex_39_1_py$,
$m08_ex_39_1_r$
project <- list(
  data=c("raw","derived"),
  src=c("python","R"),
  tests=c("unit","fixtures"),
  reports=c("figures","tables")
)

for (folder in names(project)) {
  print(folder)
  print(project[[folder]])
}

$m08_ex_39_1_r$,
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
   and m.module_key='M08'
   and l.lesson_number=39
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=39
   and s.section_key='ds-ug-101-l39-s12'
),
'classify-project-files',
'Classify project artefacts',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_39_2_py$
files = [
    ("data/raw/source.csv", "raw"),
    ("data/derived/clean.csv", "derived"),
    ("src/clean.py", "source"),
    ("reports/table.csv", "output")
]

for path, kind in files:
    print(f"{kind:8} -> {path}")

$m08_ex_39_2_py$,
$m08_ex_39_2_r$
files <- data.frame(
  path=c(
    "data/raw/source.csv",
    "data/derived/clean.csv",
    "src/clean.R",
    "reports/table.csv"
  ),
  kind=c("raw","derived","source","output")
)

print(files)

$m08_ex_39_2_r$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=40
   and s.section_key='ds-ug-101-l40-s07'
),
'dependency-manifest',
'Create a dependency manifest',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_40_1_py$
dependencies = {
    "python": "3.11",
    "pandas": "2.3.0",
    "numpy": "2.2.0"
}

for package, version in dependencies.items():
    print(package, "==", version)

$m08_ex_40_1_py$,
$m08_ex_40_1_r$
dependencies <- list(
  R="4.6",
  dplyr="1.1.4",
  ggplot2="3.5.2"
)

for (package in names(dependencies)) {
  print(paste(package, dependencies[[package]], sep="=="))
}

$m08_ex_40_1_r$,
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
   and m.module_key='M08'
   and l.lesson_number=40
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=40
   and s.section_key='ds-ug-101-l40-s12'
),
'version-compatibility',
'Check a simple version requirement',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_40_2_py$
installed = {
    "pandas": "2.3.0",
    "numpy": "2.2.0"
}

required = {
    "pandas": "2.3.0"
}

for package, version in required.items():
    ok = installed.get(package) == version
    print(package, "compatible:", ok)

$m08_ex_40_2_py$,
$m08_ex_40_2_r$
installed <- list(
  dplyr="1.1.4",
  ggplot2="3.5.2"
)

required <- list(
  dplyr="1.1.4"
)

for (package in names(required)) {
  ok <- identical(installed[[package]], required[[package]])
  print(paste(package, "compatible:", ok))
}

$m08_ex_40_2_r$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=41
   and s.section_key='ds-ug-101-l41-s07'
),
'git-state-model',
'Model working, staged and committed state',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_41_1_py$
state = {
    "working": ["analysis.py", "README.md"],
    "staged": ["analysis.py"],
    "committed": ["config.yml"]
}

for area, files in state.items():
    print(area)
    for file in files:
        print("  ", file)

$m08_ex_41_1_py$,
$m08_ex_41_1_r$
state <- list(
  working=c("analysis.R","README.md"),
  staged=c("analysis.R"),
  committed=c("config.yml")
)

print(state)

$m08_ex_41_1_r$,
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
   and m.module_key='M08'
   and l.lesson_number=41
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=41
   and s.section_key='ds-ug-101-l41-s12'
),
'commit-history',
'Represent commit history',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_41_2_py$
history = [
    "Create project structure",
    "Add data validation",
    "Add analysis workflow",
    "Add reproducible report"
]

for i, message in enumerate(history, start=1):
    print(f"{i}: {message}")

$m08_ex_41_2_py$,
$m08_ex_41_2_r$
history <- c(
  "Create project structure",
  "Add data validation",
  "Add analysis workflow",
  "Add reproducible report"
)

for (i in seq_along(history)) {
  print(paste(i, history[i], sep=": "))
}

$m08_ex_41_2_r$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=42
   and s.section_key='ds-ug-101-l42-s07'
),
'seed-reproducibility',
'Control random state',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_42_1_py$
import numpy as np

np.random.seed(42)
first = np.random.normal(size=5)

np.random.seed(42)
second = np.random.normal(size=5)

print(first)
print(second)
print("identical:", np.allclose(first, second))

$m08_ex_42_1_py$,
$m08_ex_42_1_r$
set.seed(42)
first <- rnorm(5)

set.seed(42)
second <- rnorm(5)

print(first)
print(second)
print(all.equal(first, second))

$m08_ex_42_1_r$,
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
   and m.module_key='M08'
   and l.lesson_number=42
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=42
   and s.section_key='ds-ug-101-l42-s12'
),
'configuration-object',
'Move parameters into configuration',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_42_2_py$
config = {
    "threshold": 70,
    "min_age": 18
}

scores = [65, 72, 81]

labels = [
    "pass" if score >= config["threshold"] else "review"
    for score in scores
]

print(config)
print(labels)

$m08_ex_42_2_py$,
$m08_ex_42_2_r$
config <- list(
  threshold=70,
  min_age=18
)

scores <- c(65,72,81)

labels <- ifelse(
  scores >= config$threshold,
  "pass",
  "review"
)

print(config)
print(labels)

$m08_ex_42_2_r$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=43
   and s.section_key='ds-ug-101-l43-s07'
),
'workflow-log',
'Create structured execution records',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_43_1_py$
events = []

def log_event(level, message):
    events.append({
        "level": level,
        "message": message
    })

log_event("INFO", "read input")
log_event("INFO", "validated 120 records")
log_event("INFO", "wrote summary")

for event in events:
    print(event)

$m08_ex_43_1_py$,
$m08_ex_43_1_r$
events <- list()

log_event <- function(level, message) {
  events[[length(events) + 1]] <<- list(
    level=level,
    message=message
  )
}

log_event("INFO", "read input")
log_event("INFO", "validated 120 records")
log_event("INFO", "wrote summary")

print(events)

$m08_ex_43_1_r$,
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
   and m.module_key='M08'
   and l.lesson_number=43
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M08'
   and l.lesson_number=43
   and s.section_key='ds-ug-101-l43-s12'
),
'provenance-manifest',
'Build a run manifest',
'Predict the reproducibility implication before execution. Run both language versions, modify one dependency, configuration item or provenance record, and explain what would change in a real project.',
true,
true,
'python',
$m08_ex_43_2_py$
manifest = {
    "input": "data/raw/study.csv",
    "script": "src/analyse.py",
    "seed": 42,
    "output": "reports/summary.csv"
}

for key, value in manifest.items():
    print(f"{key}: {value}")

$m08_ex_43_2_py$,
$m08_ex_43_2_r$
manifest <- list(
  input="data/raw/study.csv",
  script="src/analyse.R",
  seed=42,
  output="reports/summary.csv"
)

print(manifest)

$m08_ex_43_2_r$,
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
    and m.module_key='M08';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M08';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M08';

  if v_sections<>90 then
    raise exception 'DS M08 expected 90 sections, found %',v_sections;
  end if;

  if v_ti<>50 then
    raise exception 'DS M08 expected 50 TI records, found %',v_ti;
  end if;

  if v_exercises<>10 then
    raise exception 'DS M08 expected 10 coding exercises, found %',v_exercises;
  end if;

  if exists(
    select 1 from(
      select l.id,count(s.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M08'
      group by l.id
    ) q
    where q.n<>18
  ) then
    raise exception 'DS M08 section distribution must be 18 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(ti.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M08'
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'DS M08 TI distribution must be 10 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(e.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_code_exercises e on e.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M08'
      group by l.id
    ) q
    where q.n<>2
  ) then
    raise exception 'DS M08 exercise distribution must be 2 per lesson.';
  end if;

end;
$verify$;

commit;
