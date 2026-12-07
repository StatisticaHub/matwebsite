-- ============================================================
-- DS-UG-101
-- M05 · Files, Input, Output & Data Validation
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
    and m.module_key='M05';

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M05';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M05';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M05';

  if v_lessons<>5 then
    raise exception 'DS M05 expected 5 lessons, found %',v_lessons;
  end if;

  if v_sections<>0 or v_ti<>0 or v_exercises<>0 then
    raise exception
      'DS M05 requires empty shell. sections=%, TI=%, exercises=%',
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s01',
'Files live inside a filesystem context',
'orientation',
$m05_l24_s1$
Programs interact with files through paths, and every relative path is interpreted from some reference location.

![Paths, Files & Working Directories](/academic/ds-ug-101/m05/path-resolution.svg)
$m05_l24_s1$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s02',
'Absolute versus relative paths',
'prerequisite_check',
$m05_l24_s2$
An absolute path identifies a location from the filesystem root; a relative path is resolved from a working or project directory.
$m05_l24_s2$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s03',
'Working directories',
'theory',
$m05_l24_s3$
The current working directory influences how relative paths are interpreted.
$m05_l24_s3$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s04',
'Project-relative paths',
'theory',
$m05_l24_s4$
Project-relative paths improve portability because they do not encode one person's machine-specific directory layout.
$m05_l24_s4$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s05',
'Path construction',
'theory',
$m05_l24_s5$
Path components should be joined using language and operating-system-aware tools rather than manual string concatenation.
$m05_l24_s5$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s06',
'Python pathlib',
'theory',
$m05_l24_s6$
`pathlib.Path` provides object-oriented path construction, inspection and file operations.
$m05_l24_s6$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s07',
'Building a project path',
'worked_example',
$m05_l24_s7$
A project root plus `data/raw/input.csv` forms a stable relative convention.
$m05_l24_s7$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s08',
'R path tools',
'theory',
$m05_l24_s8$
Base R functions and packages such as `here` can support portable project-relative paths.
$m05_l24_s8$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s09',
'Changing the working directory is not reproducibility',
'misconception',
$m05_l24_s9$
A script that requires manually setting a directory outside the code has a hidden setup dependency.
$m05_l24_s9$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s10',
'Existence checks',
'theory',
$m05_l24_s10$
Before reading a file, code can verify whether the expected path exists and whether it is a file or directory.
$m05_l24_s10$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s11',
'Directory creation',
'application',
$m05_l24_s11$
Output workflows should create required directories explicitly rather than assuming they already exist.
$m05_l24_s11$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s12',
'Safe output directory',
'worked_example',
$m05_l24_s12$
A script can create `results/` only when needed and then write outputs beneath it.
$m05_l24_s12$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s13',
'File extensions',
'theory',
$m05_l24_s13$
Extensions communicate conventional format but do not guarantee actual file contents.
$m05_l24_s13$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s14',
'Separating raw and derived data',
'application',
$m05_l24_s14$
Raw input should generally remain unchanged while cleaned or derived objects are written elsewhere.
$m05_l24_s14$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s15',
'Machine-specific paths are not harmless',
'misconception',
$m05_l24_s15$
A path such as `/Users/name/Desktop/data.csv` embeds an environmental assumption that fails on another machine.
$m05_l24_s15$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s16',
'Path normalisation',
'theory',
$m05_l24_s16$
Different textual paths may refer to the same location; normalisation can clarify path resolution.
$m05_l24_s16$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s17',
'Portable configuration',
'worked_example',
$m05_l24_s17$
A workflow can accept a base directory as configuration rather than hard-coding infrastructure.
$m05_l24_s17$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'ds-ug-101-l24-s18',
'Lesson synthesis',
'application',
$m05_l24_s18$
Reliable file workflows make path assumptions explicit, portable and project-relative.
$m05_l24_s18$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s01',
'Text files require interpretation',
'orientation',
$m05_l25_s1$
Delimited text looks simple but must still be parsed according to delimiter, quoting, encoding, missingness and type rules.

![CSV, TSV & Text Data](/academic/ds-ug-101/m05/delimited-data.svg)
$m05_l25_s1$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s02',
'Rows and fields',
'prerequisite_check',
$m05_l25_s2$
A delimited file represents records split into fields according to a separator such as comma or tab.
$m05_l25_s2$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s03',
'CSV structure',
'theory',
$m05_l25_s3$
CSV commonly uses commas as separators, but embedded commas may appear inside quoted fields.
$m05_l25_s3$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s04',
'TSV structure',
'theory',
$m05_l25_s4$
TSV uses tab characters and is often convenient when text fields contain commas.
$m05_l25_s4$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s05',
'Headers',
'theory',
$m05_l25_s5$
A header row usually supplies variable names, but files may omit or duplicate headers.
$m05_l25_s5$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s06',
'Encoding',
'theory',
$m05_l25_s6$
Text encoding determines how bytes map to characters. UTF-8 is common but not universal.
$m05_l25_s6$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s07',
'Reading a small CSV',
'worked_example',
$m05_l25_s7$
Python pandas and R can parse the same CSV into tabular structures.
$m05_l25_s7$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s08',
'Type inference',
'theory',
$m05_l25_s8$
Readers often infer column types from observed values, which may produce unexpected results.
$m05_l25_s8$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s09',
'Automatic parsing is not always correct',
'misconception',
$m05_l25_s9$
A mostly numeric identifier column can be wrongly interpreted as numeric.
$m05_l25_s9$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s10',
'Missing tokens',
'theory',
$m05_l25_s10$
Blank fields, `NA`, `N/A`, `.` or sentinel strings may encode missingness differently.
$m05_l25_s10$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s11',
'Explicit parsing options',
'application',
$m05_l25_s11$
Specify delimiter, missing tokens, encoding or target types when the source format demands it.
$m05_l25_s11$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s12',
'Preserving an identifier',
'worked_example',
$m05_l25_s12$
Reading an identifier column as text can preserve leading zeros.
$m05_l25_s12$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s13',
'Writing delimited data',
'theory',
$m05_l25_s13$
Export should specify whether to write indexes, row names, quoting and missing-value representations.
$m05_l25_s13$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s14',
'Round-trip checking',
'application',
$m05_l25_s14$
A saved file can be reread and compared with the source object to verify that important structure survived.
$m05_l25_s14$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s15',
'CSV does not preserve rich types',
'misconception',
$m05_l25_s15$
Dates, categories and nested objects are written as text representations and may require reconstruction.
$m05_l25_s15$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s16',
'Line endings',
'theory',
$m05_l25_s16$
Operating systems may use different newline conventions, though modern libraries generally handle them.
$m05_l25_s16$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s17',
'Inspecting before modelling',
'worked_example',
$m05_l25_s17$
Immediately check dimensions, names, dtypes and representative values after import.
$m05_l25_s17$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'ds-ug-101-l25-s18',
'Lesson synthesis',
'application',
$m05_l25_s18$
Delimited data import is a parsing problem with explicit structural and semantic assumptions.
$m05_l25_s18$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s01',
'JSON represents nested structured data',
'orientation',
$m05_l26_s1$
JSON can encode objects, arrays, strings, numbers, booleans and null values.

![JSON & Structured Data](/academic/ds-ug-101/m05/json-tree.svg)
$m05_l26_s1$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s02',
'Tree-shaped thinking',
'prerequisite_check',
$m05_l26_s2$
Unlike a rectangular table, JSON may contain nested structures of uneven depth.
$m05_l26_s2$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s03',
'JSON objects',
'theory',
$m05_l26_s3$
Objects map string keys to values and often correspond naturally to dictionaries or named lists.
$m05_l26_s3$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s04',
'JSON arrays',
'theory',
$m05_l26_s4$
Arrays preserve ordered collections and can contain primitives or nested structures.
$m05_l26_s4$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s05',
'Primitive values',
'theory',
$m05_l26_s5$
Strings, numbers, booleans and null values form JSON's basic leaves.
$m05_l26_s5$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s06',
'Parsing JSON',
'theory',
$m05_l26_s6$
A parser converts JSON text into language-native objects.
$m05_l26_s6$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s07',
'One JSON record',
'worked_example',
$m05_l26_s7$
A record containing an id, active flag and scores array becomes a nested Python or R object.
$m05_l26_s7$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s08',
'Serialising to JSON',
'theory',
$m05_l26_s8$
Serialisation converts native structures into JSON text subject to JSON's type limitations.
$m05_l26_s8$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s09',
'JSON is not automatically tabular',
'misconception',
$m05_l26_s9$
Nested records may need normalisation before they can become rows and columns.
$m05_l26_s9$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s10',
'Missing versus null',
'theory',
$m05_l26_s10$
JSON `null` represents an explicit null value but does not necessarily carry the same analytical meaning as missing data.
$m05_l26_s10$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s11',
'API responses',
'application',
$m05_l26_s11$
Web APIs frequently return JSON because it represents nested structured responses efficiently.
$m05_l26_s11$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s12',
'Extracting nested values',
'worked_example',
$m05_l26_s12$
Accessing a nested score requires traversing object keys and array positions.
$m05_l26_s12$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s13',
'Schema variability',
'theory',
$m05_l26_s13$
Different records may contain different keys or nested shapes.
$m05_l26_s13$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s14',
'Normalising nested records',
'application',
$m05_l26_s14$
Nested structures can sometimes be flattened into tables, but the appropriate result depends on observational meaning.
$m05_l26_s14$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s15',
'Flattening can destroy hierarchy',
'misconception',
$m05_l26_s15$
Repeated nested observations may require separate linked tables rather than one extremely wide row.
$m05_l26_s15$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s16',
'JSON formatting versus meaning',
'theory',
$m05_l26_s16$
Whitespace and key ordering usually do not define semantic equivalence.
$m05_l26_s16$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s17',
'Round-trip JSON',
'worked_example',
$m05_l26_s17$
Serialise an object to JSON text, parse it back and inspect whether intended information survives.
$m05_l26_s17$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'ds-ug-101-l26-s18',
'Lesson synthesis',
'application',
$m05_l26_s18$
JSON programming requires understanding hierarchical structure before translating it into analytical objects.
$m05_l26_s18$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s01',
'In-memory state disappears when a process ends',
'orientation',
$m05_l27_s1$
Persistence stores a representation of an object so that it can be recovered or shared later.

![Serialisation & Object Persistence](/academic/ds-ug-101/m05/serialization-lifecycle.svg)
$m05_l27_s1$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s02',
'Representation versus object',
'prerequisite_check',
$m05_l27_s2$
A stored file is an encoded representation, not the live in-memory object itself.
$m05_l27_s2$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s03',
'Serialisation',
'theory',
$m05_l27_s3$
Serialisation converts an object into a storable representation.
$m05_l27_s3$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s04',
'Deserialisation',
'theory',
$m05_l27_s4$
Deserialisation reconstructs an object or equivalent structure from stored data.
$m05_l27_s4$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s05',
'Python pickle',
'theory',
$m05_l27_s5$
Pickle can persist many Python objects but is Python-specific and unsafe for untrusted input.
$m05_l27_s5$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s06',
'R RDS',
'theory',
$m05_l27_s6$
RDS stores individual R objects and can preserve R-specific structure.
$m05_l27_s6$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s07',
'Save and restore a simple object',
'worked_example',
$m05_l27_s7$
A small list or data object can be serialised, reloaded and compared with its original structure.
$m05_l27_s7$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s08',
'Interoperable formats',
'theory',
$m05_l27_s8$
CSV, JSON, Parquet and other formats trade some language-specific fidelity for broader interoperability.
$m05_l27_s8$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s09',
'Binary persistence is not automatically portable',
'misconception',
$m05_l27_s9$
Library versions, language versions or custom classes may affect compatibility.
$m05_l27_s9$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s10',
'Security',
'theory',
$m05_l27_s10$
Deserialising untrusted formats that can execute code is dangerous.
$m05_l27_s10$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s11',
'Intermediate computational artefacts',
'application',
$m05_l27_s11$
Persisting expensive intermediate results can reduce repeated computation.
$m05_l27_s11$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s12',
'Cache-like workflow',
'worked_example',
$m05_l27_s12$
A pipeline can compute an object once, save it, then reload it when the underlying inputs have not changed.
$m05_l27_s12$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s13',
'Metadata and provenance',
'theory',
$m05_l27_s13$
Persisted results should be linked to code version, input data and configuration where possible.
$m05_l27_s13$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s14',
'Version compatibility',
'application',
$m05_l27_s14$
Long-lived analytical artefacts should use formats with explicit compatibility expectations.
$m05_l27_s14$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s15',
'Saving an object does not preserve the whole environment',
'misconception',
$m05_l27_s15$
External files, package versions and hidden dependencies may still be required.
$m05_l27_s15$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s16',
'Compression',
'theory',
$m05_l27_s16$
Persistence formats may compress data to reduce storage at the cost of additional processing.
$m05_l27_s16$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s17',
'Choosing a format',
'worked_example',
$m05_l27_s17$
Use JSON for interoperable nested metadata, CSV for simple tables, and language-specific formats when object fidelity is necessary.
$m05_l27_s17$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'ds-ug-101-l27-s18',
'Lesson synthesis',
'application',
$m05_l27_s18$
Persistence design balances fidelity, interoperability, security, size and reproducibility.
$m05_l27_s18$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s01',
'Never assume imported data are correct',
'orientation',
$m05_l28_s1$
External data should be treated as untrusted input until structural and semantic assumptions are checked.

![Defensive Data Import & Validation](/academic/ds-ug-101/m05/validation-pipeline.svg)
$m05_l28_s1$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s02',
'Define the expected schema',
'prerequisite_check',
$m05_l28_s2$
Validation begins by specifying expected columns, types, ranges, uniqueness and missingness rules.
$m05_l28_s2$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s03',
'Structural validation',
'theory',
$m05_l28_s3$
Check required columns, dimensions and naming conventions before downstream analysis.
$m05_l28_s3$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s04',
'Type validation',
'theory',
$m05_l28_s4$
Verify that columns have the intended computational types after parsing.
$m05_l28_s4$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s05',
'Range validation',
'theory',
$m05_l28_s5$
Numerical variables may require domain-specific lower and upper bounds.
$m05_l28_s5$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s06',
'Category validation',
'theory',
$m05_l28_s6$
Categorical variables should contain only recognised levels unless new levels are explicitly permitted.
$m05_l28_s6$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s07',
'Required-column check',
'worked_example',
$m05_l28_s7$
A validation step can fail immediately when an expected identifier column is absent.
$m05_l28_s7$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s08',
'Uniqueness constraints',
'theory',
$m05_l28_s8$
Identifiers expected to be unique should be tested explicitly.
$m05_l28_s8$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s09',
'Duplicate rows and duplicate identifiers are not the same problem',
'misconception',
$m05_l28_s9$
Two records can differ while still incorrectly sharing an identifier.
$m05_l28_s9$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s10',
'Cross-field rules',
'theory',
$m05_l28_s10$
Some validity conditions involve relationships between columns rather than one variable alone.
$m05_l28_s10$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s11',
'Date ordering',
'application',
$m05_l28_s11$
A discharge date occurring before admission may violate a domain constraint even when both values are valid dates.
$m05_l28_s11$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s12',
'Validated import function',
'worked_example',
$m05_l28_s12$
A wrapper can read a file, inspect schema and raise a meaningful error when assumptions fail.
$m05_l28_s12$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s13',
'Fail fast',
'theory',
$m05_l28_s13$
Early validation prevents incorrect state from propagating into later analyses.
$m05_l28_s13$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s14',
'Error messages as interfaces',
'application',
$m05_l28_s14$
Validation errors should tell the user which assumption failed and what was observed.
$m05_l28_s14$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s15',
'Cleaning is not the same as validation',
'misconception',
$m05_l28_s15$
Validation detects whether assumptions hold; cleaning changes data according to defined rules.
$m05_l28_s15$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s16',
'Audit summaries',
'theory',
$m05_l28_s16$
Validation can produce counts of missing, duplicated, invalid or out-of-range observations.
$m05_l28_s16$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s17',
'Schema-plus-value audit',
'worked_example',
$m05_l28_s17$
Combine structural checks with type, range and uniqueness checks before accepting the dataset.
$m05_l28_s17$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'ds-ug-101-l28-s18',
'Module synthesis',
'application',
$m05_l28_s18$
Defensive I/O turns file handling into a reproducible contract between external data and analytical code.
$m05_l28_s18$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'teaching_strategy',
'M05 · L24 · Teaching progression',
$m05_l24_ti1$
Teach Paths, Files & Working Directories as a reproducibility and data-integrity problem, not merely as file syntax.
$m05_l24_ti1$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'explanation_variant',
'M05 · L24 · Alternative explanation',
$m05_l24_ti2$
Use one clean example and one deliberately malformed example to contrast successful and defensive handling in Paths, Files & Working Directories.
$m05_l24_ti2$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'misconception',
'M05 · L24 · Misconception diagnostic',
$m05_l24_ti3$
Diagnose whether the learner can identify hidden assumptions about paths, formats, schemas or values.
$m05_l24_ti3$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'diagnostic_question',
'M05 · L24 · Diagnostic question',
$m05_l24_ti4$
Ask the learner to predict the parsed structure, type or failure mode before executing the import.
$m05_l24_ti4$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'intervention_strategy',
'M05 · L24 · Intervention strategy',
$m05_l24_ti5$
If reasoning fails, reduce the source to a tiny example and inspect each parsing assumption explicitly.
$m05_l24_ti5$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'socratic_sequence',
'M05 · L24 · Socratic sequence',
$m05_l24_ti6$
Ask: Where is the file? What format is it? What structure should result? What could be malformed? How will failure be detected?
$m05_l24_ti6$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'example_ladder',
'M05 · L24 · Example ladder',
$m05_l24_ti7$
Progress from ordinary input to missing fields, incorrect types, malformed records and explicit validation.
$m05_l24_ti7$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'diagnostic_question',
'M05 · L24 · Execution diagnostic',
$m05_l24_ti8$
Require comparable Python and R workflows and ask which differences belong to libraries versus underlying data semantics.
$m05_l24_ti8$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'teaching_strategy',
'M05 · L24 · Live-console protocol',
$m05_l24_ti9$
Use live execution to test assumptions about paths, parsing and validation rather than trusting displayed file contents.
$m05_l24_ti9$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
'mastery_criterion',
'M05 · L24 · Mastery criterion',
$m05_l24_ti10$
Mastery requires importing or persisting data reproducibly, validating assumptions and explaining one realistic failure mode in Paths, Files & Working Directories.
$m05_l24_ti10$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'teaching_strategy',
'M05 · L25 · Teaching progression',
$m05_l25_ti1$
Teach CSV, TSV & Text Data as a reproducibility and data-integrity problem, not merely as file syntax.
$m05_l25_ti1$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'explanation_variant',
'M05 · L25 · Alternative explanation',
$m05_l25_ti2$
Use one clean example and one deliberately malformed example to contrast successful and defensive handling in CSV, TSV & Text Data.
$m05_l25_ti2$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'misconception',
'M05 · L25 · Misconception diagnostic',
$m05_l25_ti3$
Diagnose whether the learner can identify hidden assumptions about paths, formats, schemas or values.
$m05_l25_ti3$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'diagnostic_question',
'M05 · L25 · Diagnostic question',
$m05_l25_ti4$
Ask the learner to predict the parsed structure, type or failure mode before executing the import.
$m05_l25_ti4$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'intervention_strategy',
'M05 · L25 · Intervention strategy',
$m05_l25_ti5$
If reasoning fails, reduce the source to a tiny example and inspect each parsing assumption explicitly.
$m05_l25_ti5$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'socratic_sequence',
'M05 · L25 · Socratic sequence',
$m05_l25_ti6$
Ask: Where is the file? What format is it? What structure should result? What could be malformed? How will failure be detected?
$m05_l25_ti6$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'example_ladder',
'M05 · L25 · Example ladder',
$m05_l25_ti7$
Progress from ordinary input to missing fields, incorrect types, malformed records and explicit validation.
$m05_l25_ti7$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'diagnostic_question',
'M05 · L25 · Execution diagnostic',
$m05_l25_ti8$
Require comparable Python and R workflows and ask which differences belong to libraries versus underlying data semantics.
$m05_l25_ti8$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'teaching_strategy',
'M05 · L25 · Live-console protocol',
$m05_l25_ti9$
Use live execution to test assumptions about paths, parsing and validation rather than trusting displayed file contents.
$m05_l25_ti9$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
'mastery_criterion',
'M05 · L25 · Mastery criterion',
$m05_l25_ti10$
Mastery requires importing or persisting data reproducibly, validating assumptions and explaining one realistic failure mode in CSV, TSV & Text Data.
$m05_l25_ti10$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'teaching_strategy',
'M05 · L26 · Teaching progression',
$m05_l26_ti1$
Teach JSON & Structured Data as a reproducibility and data-integrity problem, not merely as file syntax.
$m05_l26_ti1$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'explanation_variant',
'M05 · L26 · Alternative explanation',
$m05_l26_ti2$
Use one clean example and one deliberately malformed example to contrast successful and defensive handling in JSON & Structured Data.
$m05_l26_ti2$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'misconception',
'M05 · L26 · Misconception diagnostic',
$m05_l26_ti3$
Diagnose whether the learner can identify hidden assumptions about paths, formats, schemas or values.
$m05_l26_ti3$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'diagnostic_question',
'M05 · L26 · Diagnostic question',
$m05_l26_ti4$
Ask the learner to predict the parsed structure, type or failure mode before executing the import.
$m05_l26_ti4$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'intervention_strategy',
'M05 · L26 · Intervention strategy',
$m05_l26_ti5$
If reasoning fails, reduce the source to a tiny example and inspect each parsing assumption explicitly.
$m05_l26_ti5$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'socratic_sequence',
'M05 · L26 · Socratic sequence',
$m05_l26_ti6$
Ask: Where is the file? What format is it? What structure should result? What could be malformed? How will failure be detected?
$m05_l26_ti6$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'example_ladder',
'M05 · L26 · Example ladder',
$m05_l26_ti7$
Progress from ordinary input to missing fields, incorrect types, malformed records and explicit validation.
$m05_l26_ti7$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'diagnostic_question',
'M05 · L26 · Execution diagnostic',
$m05_l26_ti8$
Require comparable Python and R workflows and ask which differences belong to libraries versus underlying data semantics.
$m05_l26_ti8$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'teaching_strategy',
'M05 · L26 · Live-console protocol',
$m05_l26_ti9$
Use live execution to test assumptions about paths, parsing and validation rather than trusting displayed file contents.
$m05_l26_ti9$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
'mastery_criterion',
'M05 · L26 · Mastery criterion',
$m05_l26_ti10$
Mastery requires importing or persisting data reproducibly, validating assumptions and explaining one realistic failure mode in JSON & Structured Data.
$m05_l26_ti10$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'teaching_strategy',
'M05 · L27 · Teaching progression',
$m05_l27_ti1$
Teach Serialisation & Object Persistence as a reproducibility and data-integrity problem, not merely as file syntax.
$m05_l27_ti1$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'explanation_variant',
'M05 · L27 · Alternative explanation',
$m05_l27_ti2$
Use one clean example and one deliberately malformed example to contrast successful and defensive handling in Serialisation & Object Persistence.
$m05_l27_ti2$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'misconception',
'M05 · L27 · Misconception diagnostic',
$m05_l27_ti3$
Diagnose whether the learner can identify hidden assumptions about paths, formats, schemas or values.
$m05_l27_ti3$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'diagnostic_question',
'M05 · L27 · Diagnostic question',
$m05_l27_ti4$
Ask the learner to predict the parsed structure, type or failure mode before executing the import.
$m05_l27_ti4$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'intervention_strategy',
'M05 · L27 · Intervention strategy',
$m05_l27_ti5$
If reasoning fails, reduce the source to a tiny example and inspect each parsing assumption explicitly.
$m05_l27_ti5$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'socratic_sequence',
'M05 · L27 · Socratic sequence',
$m05_l27_ti6$
Ask: Where is the file? What format is it? What structure should result? What could be malformed? How will failure be detected?
$m05_l27_ti6$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'example_ladder',
'M05 · L27 · Example ladder',
$m05_l27_ti7$
Progress from ordinary input to missing fields, incorrect types, malformed records and explicit validation.
$m05_l27_ti7$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'diagnostic_question',
'M05 · L27 · Execution diagnostic',
$m05_l27_ti8$
Require comparable Python and R workflows and ask which differences belong to libraries versus underlying data semantics.
$m05_l27_ti8$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'teaching_strategy',
'M05 · L27 · Live-console protocol',
$m05_l27_ti9$
Use live execution to test assumptions about paths, parsing and validation rather than trusting displayed file contents.
$m05_l27_ti9$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
'mastery_criterion',
'M05 · L27 · Mastery criterion',
$m05_l27_ti10$
Mastery requires importing or persisting data reproducibly, validating assumptions and explaining one realistic failure mode in Serialisation & Object Persistence.
$m05_l27_ti10$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'teaching_strategy',
'M05 · L28 · Teaching progression',
$m05_l28_ti1$
Teach Defensive Data Import & Validation as a reproducibility and data-integrity problem, not merely as file syntax.
$m05_l28_ti1$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'explanation_variant',
'M05 · L28 · Alternative explanation',
$m05_l28_ti2$
Use one clean example and one deliberately malformed example to contrast successful and defensive handling in Defensive Data Import & Validation.
$m05_l28_ti2$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'misconception',
'M05 · L28 · Misconception diagnostic',
$m05_l28_ti3$
Diagnose whether the learner can identify hidden assumptions about paths, formats, schemas or values.
$m05_l28_ti3$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'diagnostic_question',
'M05 · L28 · Diagnostic question',
$m05_l28_ti4$
Ask the learner to predict the parsed structure, type or failure mode before executing the import.
$m05_l28_ti4$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'intervention_strategy',
'M05 · L28 · Intervention strategy',
$m05_l28_ti5$
If reasoning fails, reduce the source to a tiny example and inspect each parsing assumption explicitly.
$m05_l28_ti5$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'socratic_sequence',
'M05 · L28 · Socratic sequence',
$m05_l28_ti6$
Ask: Where is the file? What format is it? What structure should result? What could be malformed? How will failure be detected?
$m05_l28_ti6$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'example_ladder',
'M05 · L28 · Example ladder',
$m05_l28_ti7$
Progress from ordinary input to missing fields, incorrect types, malformed records and explicit validation.
$m05_l28_ti7$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'diagnostic_question',
'M05 · L28 · Execution diagnostic',
$m05_l28_ti8$
Require comparable Python and R workflows and ask which differences belong to libraries versus underlying data semantics.
$m05_l28_ti8$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'teaching_strategy',
'M05 · L28 · Live-console protocol',
$m05_l28_ti9$
Use live execution to test assumptions about paths, parsing and validation rather than trusting displayed file contents.
$m05_l28_ti9$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
'mastery_criterion',
'M05 · L28 · Mastery criterion',
$m05_l28_ti10$
Mastery requires importing or persisting data reproducibly, validating assumptions and explaining one realistic failure mode in Defensive Data Import & Validation.
$m05_l28_ti10$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=24
   and s.section_key='ds-ug-101-l24-s07'
),
'portable-paths',
'Build portable paths',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_24_1_py$
from pathlib import Path

project = Path("project")
data_path = project / "data" / "raw" / "input.csv"

print(data_path)
print(data_path.parent)

$m05_ex_24_1_py$,
$m05_ex_24_1_r$
project <- "project"
data_path <- file.path(project, "data", "raw", "input.csv")

print(data_path)
print(dirname(data_path))

$m05_ex_24_1_r$,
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
   and m.module_key='M05'
   and l.lesson_number=24
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=24
   and s.section_key='ds-ug-101-l24-s12'
),
'path-existence',
'Check path assumptions',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_24_2_py$
from pathlib import Path

path = Path("data") / "input.csv"

print("exists:", path.exists())
print("parent:", path.parent)

$m05_ex_24_2_py$,
$m05_ex_24_2_r$
path <- file.path("data", "input.csv")

print(file.exists(path))
print(dirname(path))

$m05_ex_24_2_r$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=25
   and s.section_key='ds-ug-101-l25-s07'
),
'read-csv-text',
'Parse CSV text',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_25_1_py$
import pandas as pd
from io import StringIO

text = '''id,age,score
A1,28,81.5
A2,,74.2
'''

df = pd.read_csv(StringIO(text))
print(df)
print(df.dtypes)

$m05_ex_25_1_py$,
$m05_ex_25_1_r$
text <- "id,age,score
A1,28,81.5
A2,,74.2"

df <- read.csv(textConnection(text))
print(df)
str(df)

$m05_ex_25_1_r$,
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
   and m.module_key='M05'
   and l.lesson_number=25
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=25
   and s.section_key='ds-ug-101-l25-s12'
),
'preserve-identifiers',
'Preserve identifier text',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_25_2_py$
import pandas as pd
from io import StringIO

text = '''id,value
0012,4.5
0031,7.2
'''

df = pd.read_csv(
    StringIO(text),
    dtype={"id": "string"}
)

print(df)
print(df.dtypes)

$m05_ex_25_2_py$,
$m05_ex_25_2_r$
text <- "id,value
0012,4.5
0031,7.2"

df <- read.csv(
  textConnection(text),
  colClasses=c(id="character", value="numeric")
)

print(df)
str(df)

$m05_ex_25_2_r$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=26
   and s.section_key='ds-ug-101-l26-s07'
),
'parse-json',
'Parse nested JSON',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_26_1_py$
import json

text = '''
{
  "id": "A12",
  "active": true,
  "scores": [72, 81, 90]
}
'''

obj = json.loads(text)

print(obj["id"])
print(obj["scores"][1])

$m05_ex_26_1_py$,
$m05_ex_26_1_r$
library(jsonlite)

text <- '{
  "id": "A12",
  "active": true,
  "scores": [72, 81, 90]
}'

obj <- fromJSON(text)

print(obj$id)
print(obj$scores[2])

$m05_ex_26_1_r$,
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
   and m.module_key='M05'
   and l.lesson_number=26
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=26
   and s.section_key='ds-ug-101-l26-s12'
),
'json-roundtrip',
'Serialise and parse JSON',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_26_2_py$
import json

obj = {
    "group": "A",
    "values": [2, 4, 6]
}

text = json.dumps(obj)
restored = json.loads(text)

print(text)
print(restored)

$m05_ex_26_2_py$,
$m05_ex_26_2_r$
library(jsonlite)

obj <- list(
  group="A",
  values=c(2,4,6)
)

text <- toJSON(obj, auto_unbox=TRUE)
restored <- fromJSON(text)

print(text)
print(restored)

$m05_ex_26_2_r$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=27
   and s.section_key='ds-ug-101-l27-s07'
),
'serialize-object',
'Persist and restore an object',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_27_1_py$
import pickle

obj = {
    "scores": [10, 20, 30],
    "label": "demo"
}

payload = pickle.dumps(obj)
restored = pickle.loads(payload)

print(restored)

$m05_ex_27_1_py$,
$m05_ex_27_1_r$
obj <- list(
  scores=c(10,20,30),
  label="demo"
)

tmp <- tempfile(fileext=".rds")
saveRDS(obj, tmp)
restored <- readRDS(tmp)

print(restored)

$m05_ex_27_1_r$,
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
   and m.module_key='M05'
   and l.lesson_number=27
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=27
   and s.section_key='ds-ug-101-l27-s12'
),
'format-choice',
'Compare interoperable representation',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_27_2_py$
import json

obj = {
    "id": "A1",
    "values": [1.2, 3.4]
}

text = json.dumps(obj, indent=2)
print(text)

$m05_ex_27_2_py$,
$m05_ex_27_2_r$
library(jsonlite)

obj <- list(
  id="A1",
  values=c(1.2,3.4)
)

text <- toJSON(obj, pretty=TRUE, auto_unbox=TRUE)
cat(text)

$m05_ex_27_2_r$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=28
   and s.section_key='ds-ug-101-l28-s07'
),
'required-columns',
'Validate required columns',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_28_1_py$
import pandas as pd

df = pd.DataFrame({
    "id": ["A1", "A2"],
    "score": [70, 82]
})

required = {"id", "score", "group"}
missing = required - set(df.columns)

if missing:
    raise ValueError(f"Missing columns: {sorted(missing)}")

print("schema valid")

$m05_ex_28_1_py$,
$m05_ex_28_1_r$
df <- data.frame(
  id=c("A1","A2"),
  score=c(70,82)
)

required <- c("id","score","group")
missing <- setdiff(required, names(df))

if (length(missing) > 0) {
  stop(paste("Missing columns:", paste(missing, collapse=", ")))
}

print("schema valid")

$m05_ex_28_1_r$,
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
   and m.module_key='M05'
   and l.lesson_number=28
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M05'
   and l.lesson_number=28
   and s.section_key='ds-ug-101-l28-s12'
),
'value-validation',
'Validate ranges and uniqueness',
'Predict the structure or failure before execution. Run both language versions, then alter one path, token, type or validation rule and explain what changes.',
true,
true,
'python',
$m05_ex_28_2_py$
import pandas as pd

df = pd.DataFrame({
    "id": ["A1", "A2", "A2"],
    "age": [28, 31, -4]
})

print("duplicate ids:", df["id"].duplicated().sum())
print("invalid ages:", ((df["age"] < 0) | (df["age"] > 120)).sum())

$m05_ex_28_2_py$,
$m05_ex_28_2_r$
df <- data.frame(
  id=c("A1","A2","A2"),
  age=c(28,31,-4)
)

print(sum(duplicated(df$id)))
print(sum(df$age < 0 | df$age > 120))

$m05_ex_28_2_r$,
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
    and m.module_key='M05';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M05';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M05';

  if v_sections<>90 then
    raise exception 'DS M05 expected 90 sections, found %',v_sections;
  end if;

  if v_ti<>50 then
    raise exception 'DS M05 expected 50 TI records, found %',v_ti;
  end if;

  if v_exercises<>10 then
    raise exception 'DS M05 expected 10 coding exercises, found %',v_exercises;
  end if;

  if exists(
    select 1 from(
      select l.id,count(s.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M05'
      group by l.id
    ) q
    where q.n<>18
  ) then
    raise exception 'DS M05 section distribution must be 18 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(ti.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M05'
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'DS M05 TI distribution must be 10 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(e.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_code_exercises e on e.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M05'
      group by l.id
    ) q
    where q.n<>2
  ) then
    raise exception 'DS M05 exercise distribution must be 2 per lesson.';
  end if;

end;
$verify$;

commit;
