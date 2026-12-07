-- ============================================================
-- DS-UG-101
-- M04 · Tabular Data Programming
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
    and m.module_key='M04';

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M04';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M04';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M04';

  if v_lessons<>6 then
    raise exception 'DS M04 expected 6 lessons, found %',v_lessons;
  end if;

  if v_sections<>0 or v_ti<>0 or v_exercises<>0 then
    raise exception
      'DS M04 requires empty shell. sections=%, TI=%, exercises=%',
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s01',
'Tabular data as observations and variables',
'orientation',
$m04_l18_s1$
A tabular dataset represents observations in rows and variables in columns. pandas provides labelled structures for working with this pattern.

![pandas Series & DataFrames](/academic/ds-ug-101/m04/dataframe-anatomy.svg)
$m04_l18_s1$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s02',
'Structure before syntax',
'prerequisite_check',
$m04_l18_s2$
Before manipulating a table, identify the observational unit, variable meaning and expected type of every important column.
$m04_l18_s2$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s03',
'Series',
'theory',
$m04_l18_s3$
A pandas Series is a one-dimensional labelled array with values and an index.
$m04_l18_s3$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s04',
'DataFrame',
'theory',
$m04_l18_s4$
A DataFrame is a two-dimensional labelled table whose columns may have different dtypes.
$m04_l18_s4$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s05',
'Index semantics',
'theory',
$m04_l18_s5$
The pandas index labels rows and need not be identical to physical row positions.
$m04_l18_s5$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s06',
'Column labels',
'theory',
$m04_l18_s6$
Column names form part of the DataFrame schema and should represent meaningful variables.
$m04_l18_s6$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s07',
'Constructing a DataFrame',
'worked_example',
$m04_l18_s7$
A dictionary of equal-length columns can be used to create a simple DataFrame.
$m04_l18_s7$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s08',
'Inspection methods',
'theory',
$m04_l18_s8$
`head`, `shape`, `dtypes`, `info` and descriptive summaries reveal different structural properties.
$m04_l18_s8$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s09',
'Printed appearance is not the schema',
'misconception',
$m04_l18_s9$
A column that looks numeric in printed output may still have object or string dtype.
$m04_l18_s9$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s10',
'Observational units',
'application',
$m04_l18_s10$
One row should have a defined meaning such as one participant, one visit or one transaction.
$m04_l18_s10$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s11',
'Column selection',
'theory',
$m04_l18_s11$
Selecting one column usually returns a Series while selecting a list of columns returns a DataFrame.
$m04_l18_s11$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s12',
'Creating a derived column',
'worked_example',
$m04_l18_s12$
A new column can be computed from existing columns using vectorised expressions.
$m04_l18_s12$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s13',
'Alignment',
'theory',
$m04_l18_s13$
pandas aligns labelled objects by index during many operations, which can produce unexpected missing values when labels differ.
$m04_l18_s13$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s14',
'Schema thinking',
'application',
$m04_l18_s14$
Good tabular programming treats names, dtypes, uniqueness and missingness as explicit parts of the dataset's contract.
$m04_l18_s14$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s15',
'Row order is not always identity',
'misconception',
$m04_l18_s15$
An observation should not be identified only by current physical row position if a stable identifier exists.
$m04_l18_s15$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s16',
'Copying and views intuition',
'theory',
$m04_l18_s16$
Operations may produce new objects or references with nuanced behaviour; explicit assignment patterns are safer than relying on incidental memory semantics.
$m04_l18_s16$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s17',
'Inspecting a small table',
'worked_example',
$m04_l18_s17$
Use shape, dtypes and representative rows together rather than relying on one diagnostic.
$m04_l18_s17$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'ds-ug-101-l18-s18',
'Lesson synthesis',
'application',
$m04_l18_s18$
pandas tables require reasoning about rows, columns, labels, dtypes and observational meaning.
$m04_l18_s18$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s01',
'Most table work is selection plus transformation',
'orientation',
$m04_l19_s1$
Analytical workflows repeatedly select rows or columns, filter observations and create or modify variables.

![Indexing, Filtering & Assignment in pandas](/academic/ds-ug-101/m04/pandas-selection.svg)
$m04_l19_s1$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s02',
'Label versus position',
'prerequisite_check',
$m04_l19_s2$
pandas distinguishes label-based indexing from integer-position indexing.
$m04_l19_s2$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s03',
'Bracket selection',
'theory',
$m04_l19_s3$
Square brackets commonly select columns or apply boolean row filters.
$m04_l19_s3$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s04',
'loc',
'theory',
$m04_l19_s4$
`.loc` performs label-based row and column selection.
$m04_l19_s4$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s05',
'iloc',
'theory',
$m04_l19_s5$
`.iloc` performs integer-position-based selection.
$m04_l19_s5$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s06',
'Boolean masks',
'theory',
$m04_l19_s6$
Comparison expressions create boolean Series that can filter rows.
$m04_l19_s6$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s07',
'Filtering by threshold',
'worked_example',
$m04_l19_s7$
A mask such as `df['score'] > 80` selects observations satisfying the rule.
$m04_l19_s7$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s08',
'Combining conditions',
'theory',
$m04_l19_s8$
Multiple conditions require element-wise logical operators and appropriate parentheses.
$m04_l19_s8$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s09',
'Python and/or are not pandas vector operators',
'misconception',
$m04_l19_s9$
Use `&`, `|` and `~` for element-wise boolean combinations on Series.
$m04_l19_s9$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s10',
'Creating columns',
'theory',
$m04_l19_s10$
Assignment can create a derived column from existing columns.
$m04_l19_s10$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s11',
'Conditional assignment',
'application',
$m04_l19_s11$
`.loc` can update values only for rows satisfying a condition.
$m04_l19_s11$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s12',
'Recoding a group',
'worked_example',
$m04_l19_s12$
A conditional rule can construct a categorical label from a numerical threshold.
$m04_l19_s12$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s13',
'Chained assignment risk',
'theory',
$m04_l19_s13$
Ambiguous chained operations can create warnings or unintended behaviour.
$m04_l19_s13$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s14',
'Explicit mutation',
'application',
$m04_l19_s14$
Prefer a clear single indexing operation when updating a subset of a DataFrame.
$m04_l19_s14$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s15',
'Filtering does not necessarily preserve original indexing assumptions',
'misconception',
$m04_l19_s15$
After filtering, index labels may be non-consecutive even though displayed rows appear adjacent.
$m04_l19_s15$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s16',
'Sorting and resetting indexes',
'theory',
$m04_l19_s16$
Sorting changes order; resetting the index changes labels. These are different operations.
$m04_l19_s16$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s17',
'Select-filter-transform',
'worked_example',
$m04_l19_s17$
A typical workflow selects variables, filters observations and then constructs a derived column.
$m04_l19_s17$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'ds-ug-101-l19-s18',
'Lesson synthesis',
'application',
$m04_l19_s18$
Safe pandas manipulation depends on distinguishing labels, positions, masks and explicit assignment.
$m04_l19_s18$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s01',
'Rectangular data in R',
'orientation',
$m04_l20_s1$
Data frames store heterogeneous columns of equal length, making them the core base-R tabular structure.

![R Data Frames & Tibbles](/academic/ds-ug-101/m04/r-dataframe-tibble.svg)
$m04_l20_s1$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s02',
'Columns are vectors',
'prerequisite_check',
$m04_l20_s2$
Understanding vector semantics is essential because each ordinary data-frame column is a vector.
$m04_l20_s2$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s03',
'Creating data frames',
'theory',
$m04_l20_s3$
`data.frame()` combines compatible columns into a rectangular object.
$m04_l20_s3$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s04',
'Tibbles',
'theory',
$m04_l20_s4$
Tibbles provide a modern data-frame interface with restrained printing and stricter subsetting behaviour.
$m04_l20_s4$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s05',
'Column access',
'theory',
$m04_l20_s5$
`$`, `[[` and `[` have different extraction semantics.
$m04_l20_s5$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s06',
'Row and column indexing',
'theory',
$m04_l20_s6$
Two-dimensional indexing selects rows and columns using comma-separated positions or conditions.
$m04_l20_s6$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s07',
'Selecting a column',
'worked_example',
$m04_l20_s7$
`df$age` and `df[['age']]` extract a column vector, whereas `df['age']` retains a data-frame-like structure.
$m04_l20_s7$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s08',
'Inspecting structure',
'theory',
$m04_l20_s8$
`str`, `names`, `dim`, `summary` and tibble printing reveal complementary information.
$m04_l20_s8$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s09',
'A one-column table is not always the same as its vector',
'misconception',
$m04_l20_s9$
Subsetting can preserve or drop dimensions depending on structure and method.
$m04_l20_s9$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s10',
'Creating derived variables',
'application',
$m04_l20_s10$
Base R or tidyverse transformations can create columns from existing vectors.
$m04_l20_s10$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s11',
'Tidyverse verbs',
'theory',
$m04_l20_s11$
`select`, `filter`, `mutate`, `arrange` and `summarise` express common tabular operations.
$m04_l20_s11$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s12',
'A simple mutate',
'worked_example',
$m04_l20_s12$
A derived variable can be created while preserving the rest of the table.
$m04_l20_s12$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s13',
'Pipes',
'theory',
$m04_l20_s13$
The base pipe or magrittr pipe can express a sequence of transformations from left to right.
$m04_l20_s13$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s14',
'Readable analytical pipelines',
'application',
$m04_l20_s14$
A well-structured pipeline should make the sequence of data transformations inspectable.
$m04_l20_s14$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s15',
'Pipes do not remove intermediate state conceptually',
'misconception',
$m04_l20_s15$
Each stage still transforms one object into another even when temporary names are omitted.
$m04_l20_s15$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s16',
'Row names and identifiers',
'theory',
$m04_l20_s16$
Row names are not a substitute for an explicit identifier column in most analytical workflows.
$m04_l20_s16$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s17',
'Inspect-select-transform',
'worked_example',
$m04_l20_s17$
A robust workflow inspects structure before selecting and transforming variables.
$m04_l20_s17$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'ds-ug-101-l20-s18',
'Lesson synthesis',
'application',
$m04_l20_s18$
R tabular programming combines vector semantics with rectangular structure and clear transformation pipelines.
$m04_l20_s18$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s01',
'Real data are incomplete and messy',
'orientation',
$m04_l21_s1$
Missing values and incorrect types are normal features of data ingestion, not exceptional edge cases.

![Missing Values & Type Conversion](/academic/ds-ug-101/m04/missingness-types.svg)
$m04_l21_s1$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s02',
'Missing is not zero',
'prerequisite_check',
$m04_l21_s2$
Absence, zero, empty text and explicit category values have different meanings.
$m04_l21_s2$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s03',
'Missing values in pandas',
'theory',
$m04_l21_s3$
pandas may represent missing data using `NaN`, `None`, `pd.NA` or dtype-specific forms.
$m04_l21_s3$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s04',
'Missing values in R',
'theory',
$m04_l21_s4$
R commonly uses `NA`, with type-specific variants and `NaN` for undefined numeric results.
$m04_l21_s4$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s05',
'Detecting missingness',
'theory',
$m04_l21_s5$
Use explicit missing-value predicates rather than ordinary equality comparisons.
$m04_l21_s5$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s06',
'Counting missing values',
'worked_example',
$m04_l21_s6$
Column-wise missingness counts provide an immediate diagnostic of data quality.
$m04_l21_s6$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s07',
'Propagation',
'theory',
$m04_l21_s7$
Many operations propagate missing values unless missingness is explicitly handled.
$m04_l21_s7$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s08',
'Dropping values',
'theory',
$m04_l21_s8$
Removing incomplete observations changes the analysed population and should be scientifically justified.
$m04_l21_s8$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s09',
'Dropping missing rows is not neutral cleaning',
'misconception',
$m04_l21_s9$
Complete-case analysis can alter sample composition and induce bias.
$m04_l21_s9$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s10',
'Imputation versus conversion',
'theory',
$m04_l21_s10$
Replacing missing values and converting types solve different problems.
$m04_l21_s10$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s11',
'Parsing numeric text',
'application',
$m04_l21_s11$
Imported numbers stored as text should be parsed with explicit handling of invalid tokens.
$m04_l21_s11$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s12',
'Coercion failure',
'worked_example',
$m04_l21_s12$
Values such as `'unknown'` cannot be converted to ordinary numbers without a defined missingness or error policy.
$m04_l21_s12$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s13',
'Dates and categorical types',
'theory',
$m04_l21_s13$
Dates, factors and categorical dtypes often require deliberate parsing rather than generic string treatment.
$m04_l21_s13$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s14',
'Validation after conversion',
'application',
$m04_l21_s14$
Always inspect conversion results, including newly introduced missing values.
$m04_l21_s14$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s15',
'Successful conversion does not guarantee semantic correctness',
'misconception',
$m04_l21_s15$
Turning identifiers into numbers may destroy leading zeros or categorical meaning.
$m04_l21_s15$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s16',
'Sentinel values',
'theory',
$m04_l21_s16$
Values such as `-999` may encode missingness in source data and must be recognised before analysis.
$m04_l21_s16$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s17',
'Cleaning a mixed column',
'worked_example',
$m04_l21_s17$
A robust workflow standardises missing tokens, converts type and validates the resulting distribution.
$m04_l21_s17$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'ds-ug-101-l21-s18',
'Lesson synthesis',
'application',
$m04_l21_s18$
Missingness and type conversion require explicit semantic decisions, not merely technical coercion.
$m04_l21_s18$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s01',
'Group-wise analysis',
'orientation',
$m04_l22_s1$
Many analytical questions ask for summaries or transformations separately within groups.

![Split–Apply–Combine](/academic/ds-ug-101/m04/split-apply-combine.svg)
$m04_l22_s1$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s02',
'Define the grouping unit',
'prerequisite_check',
$m04_l22_s2$
Before grouping, identify which variable defines groups and what one output row should represent.
$m04_l22_s2$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s03',
'Split–apply–combine principle',
'theory',
$m04_l22_s3$
Data are partitioned into groups, a function is applied within each group, and results are combined.
$m04_l22_s3$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s04',
'pandas groupby',
'theory',
$m04_l22_s4$
`groupby` constructs grouped objects that support aggregation, transformation and filtering.
$m04_l22_s4$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s05',
'R grouped operations',
'theory',
$m04_l22_s5$
Base R and tidyverse tools provide multiple implementations of grouped computation.
$m04_l22_s5$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s06',
'Aggregation',
'theory',
$m04_l22_s6$
Aggregation reduces each group to one or more summary values.
$m04_l22_s6$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s07',
'Group means',
'worked_example',
$m04_l22_s7$
Computing a mean score by treatment group produces one summary result per group.
$m04_l22_s7$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s08',
'Multiple summaries',
'theory',
$m04_l22_s8$
Grouped operations can compute counts, means, standard deviations and other summaries together.
$m04_l22_s8$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s09',
'Transformation',
'theory',
$m04_l22_s9$
A grouped transformation returns values aligned back to original observations.
$m04_l22_s9$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s10',
'Aggregation and transformation are not interchangeable',
'misconception',
$m04_l22_s10$
Aggregation changes observational granularity; transformation preserves row-level alignment.
$m04_l22_s10$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s11',
'Within-group centering',
'application',
$m04_l22_s11$
Subtracting each group's mean from individual observations is a grouped transformation.
$m04_l22_s11$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s12',
'Group-specific proportions',
'worked_example',
$m04_l22_s12$
Counts within groups can be converted to proportions using group totals.
$m04_l22_s12$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s13',
'Grouping by multiple variables',
'theory',
$m04_l22_s13$
Multiple keys create combinations of grouping levels.
$m04_l22_s13$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s14',
'Hierarchical summaries',
'application',
$m04_l22_s14$
Nested grouping can answer questions such as summaries by site and treatment.
$m04_l22_s14$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s15',
'More grouping variables can accidentally fragment the data',
'misconception',
$m04_l22_s15$
Unexpectedly unique groups often signal that an identifier was included by mistake.
$m04_l22_s15$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s16',
'Missing group keys',
'theory',
$m04_l22_s16$
Software may handle missing grouping keys differently depending on configuration.
$m04_l22_s16$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s17',
'Audit grouped output',
'worked_example',
$m04_l22_s17$
Check row count, group labels and expected totals after aggregation.
$m04_l22_s17$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'ds-ug-101-l22-s18',
'Lesson synthesis',
'application',
$m04_l22_s18$
Split–apply–combine changes or preserves observational granularity depending on the operation chosen.
$m04_l22_s18$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s01',
'Translate the analytical task',
'orientation',
$m04_l23_s1$
Cross-language translation should begin with the intended data transformation, not with individual symbols.

![Translating Data Tasks Between Python & R](/academic/ds-ug-101/m04/python-r-tabular-map.svg)
$m04_l23_s1$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s02',
'Define input and output schema',
'prerequisite_check',
$m04_l23_s2$
Before translating code, specify columns, row meaning and expected output shape.
$m04_l23_s2$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s03',
'Column selection',
'theory',
$m04_l23_s3$
pandas bracket selection and R `$`, `[[`, `select` or base indexing can express related operations.
$m04_l23_s3$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s04',
'Row filtering',
'theory',
$m04_l23_s4$
Boolean masks in pandas correspond conceptually to logical indexing or `filter()` in R.
$m04_l23_s4$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s05',
'Derived columns',
'theory',
$m04_l23_s5$
pandas assignment and R `mutate()` both create variables while preserving tabular context.
$m04_l23_s5$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s06',
'Sorting',
'theory',
$m04_l23_s6$
`sort_values` and `arrange` express analogous ordering tasks.
$m04_l23_s6$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s07',
'Filter and select',
'worked_example',
$m04_l23_s7$
The same task can be implemented in both languages while retaining identical observational semantics.
$m04_l23_s7$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s08',
'Grouped summaries',
'theory',
$m04_l23_s8$
pandas `groupby` and R `group_by` plus `summarise` encode split–apply–combine workflows.
$m04_l23_s8$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s09',
'API equivalence is rarely one-to-one',
'misconception',
$m04_l23_s9$
One operation may require different idioms because library design differs.
$m04_l23_s9$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s10',
'Missing values',
'theory',
$m04_l23_s10$
Translation must preserve how missing values are detected, removed and propagated.
$m04_l23_s10$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s11',
'Type conversion',
'application',
$m04_l23_s11$
Equivalent cleaning requires matching semantic target types rather than merely choosing similarly named functions.
$m04_l23_s11$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s12',
'Mean by group',
'worked_example',
$m04_l23_s12$
Implement the same grouped mean in pandas and R and compare output schema.
$m04_l23_s12$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s13',
'Index versus row names',
'theory',
$m04_l23_s13$
pandas index semantics do not map cleanly onto ordinary R row names or tibble workflows.
$m04_l23_s13$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s14',
'Pipeline design',
'application',
$m04_l23_s14$
Both ecosystems support readable transformation chains, but method chaining and piping expose different syntactic styles.
$m04_l23_s14$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s15',
'Matching printed output is insufficient',
'misconception',
$m04_l23_s15$
Equivalent workflows should also preserve row count, column types, missingness and grouping semantics.
$m04_l23_s15$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s16',
'Validation across languages',
'theory',
$m04_l23_s16$
Compare dimensions, variable names, summary statistics and selected records after translation.
$m04_l23_s16$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s17',
'Translation checklist',
'worked_example',
$m04_l23_s17$
Record the operation, input schema, output schema, missingness rules, ordering and grouping assumptions.
$m04_l23_s17$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'ds-ug-101-l23-s18',
'Module synthesis',
'application',
$m04_l23_s18$
Tabular fluency means understanding data semantics deeply enough to implement the same transformation correctly in either ecosystem.
$m04_l23_s18$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'teaching_strategy',
'M04 · L18 · Teaching progression',
$m04_l18_ti1$
Teach pandas Series & DataFrames from the observational unit and table schema before demonstrating library syntax.
$m04_l18_ti1$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'explanation_variant',
'M04 · L18 · Alternative explanation',
$m04_l18_ti2$
Use a small table, a structural diagram and an executable transformation to explain pandas Series & DataFrames.
$m04_l18_ti2$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'misconception',
'M04 · L18 · Misconception diagnostic',
$m04_l18_ti3$
Diagnose whether the learner understands row meaning, column meaning and type behaviour rather than simply reproducing methods.
$m04_l18_ti3$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'diagnostic_question',
'M04 · L18 · Diagnostic question',
$m04_l18_ti4$
Ask the learner to predict row count, column count, types and selected records before execution.
$m04_l18_ti4$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'intervention_strategy',
'M04 · L18 · Intervention strategy',
$m04_l18_ti5$
If the learner is lost, reduce the table to three rows and two columns and trace the transformation manually.
$m04_l18_ti5$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'socratic_sequence',
'M04 · L18 · Socratic sequence',
$m04_l18_ti6$
Ask: What does one row mean? Which rows survive? Which columns change? Does observational granularity change?
$m04_l18_ti6$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'example_ladder',
'M04 · L18 · Example ladder',
$m04_l18_ti7$
Progress from inspection to selection, transformation, grouped operation and deliberately messy input.
$m04_l18_ti7$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'diagnostic_question',
'M04 · L18 · Execution diagnostic',
$m04_l18_ti8$
Require equivalent Python and R implementations and ask which differences are API-specific versus semantic.
$m04_l18_ti8$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'teaching_strategy',
'M04 · L18 · Live-console protocol',
$m04_l18_ti9$
Use the live console to validate predictions about schema, missingness and resulting values rather than merely displaying output.
$m04_l18_ti9$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
'mastery_criterion',
'M04 · L18 · Mastery criterion',
$m04_l18_ti10$
Mastery requires implementing pandas Series & DataFrames, explaining the resulting schema, translating the task between Python and R, and detecting one common data-quality failure.
$m04_l18_ti10$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'teaching_strategy',
'M04 · L19 · Teaching progression',
$m04_l19_ti1$
Teach Indexing, Filtering & Assignment in pandas from the observational unit and table schema before demonstrating library syntax.
$m04_l19_ti1$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'explanation_variant',
'M04 · L19 · Alternative explanation',
$m04_l19_ti2$
Use a small table, a structural diagram and an executable transformation to explain Indexing, Filtering & Assignment in pandas.
$m04_l19_ti2$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'misconception',
'M04 · L19 · Misconception diagnostic',
$m04_l19_ti3$
Diagnose whether the learner understands row meaning, column meaning and type behaviour rather than simply reproducing methods.
$m04_l19_ti3$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'diagnostic_question',
'M04 · L19 · Diagnostic question',
$m04_l19_ti4$
Ask the learner to predict row count, column count, types and selected records before execution.
$m04_l19_ti4$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'intervention_strategy',
'M04 · L19 · Intervention strategy',
$m04_l19_ti5$
If the learner is lost, reduce the table to three rows and two columns and trace the transformation manually.
$m04_l19_ti5$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'socratic_sequence',
'M04 · L19 · Socratic sequence',
$m04_l19_ti6$
Ask: What does one row mean? Which rows survive? Which columns change? Does observational granularity change?
$m04_l19_ti6$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'example_ladder',
'M04 · L19 · Example ladder',
$m04_l19_ti7$
Progress from inspection to selection, transformation, grouped operation and deliberately messy input.
$m04_l19_ti7$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'diagnostic_question',
'M04 · L19 · Execution diagnostic',
$m04_l19_ti8$
Require equivalent Python and R implementations and ask which differences are API-specific versus semantic.
$m04_l19_ti8$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'teaching_strategy',
'M04 · L19 · Live-console protocol',
$m04_l19_ti9$
Use the live console to validate predictions about schema, missingness and resulting values rather than merely displaying output.
$m04_l19_ti9$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
'mastery_criterion',
'M04 · L19 · Mastery criterion',
$m04_l19_ti10$
Mastery requires implementing Indexing, Filtering & Assignment in pandas, explaining the resulting schema, translating the task between Python and R, and detecting one common data-quality failure.
$m04_l19_ti10$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'teaching_strategy',
'M04 · L20 · Teaching progression',
$m04_l20_ti1$
Teach R Data Frames & Tibbles from the observational unit and table schema before demonstrating library syntax.
$m04_l20_ti1$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'explanation_variant',
'M04 · L20 · Alternative explanation',
$m04_l20_ti2$
Use a small table, a structural diagram and an executable transformation to explain R Data Frames & Tibbles.
$m04_l20_ti2$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'misconception',
'M04 · L20 · Misconception diagnostic',
$m04_l20_ti3$
Diagnose whether the learner understands row meaning, column meaning and type behaviour rather than simply reproducing methods.
$m04_l20_ti3$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'diagnostic_question',
'M04 · L20 · Diagnostic question',
$m04_l20_ti4$
Ask the learner to predict row count, column count, types and selected records before execution.
$m04_l20_ti4$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'intervention_strategy',
'M04 · L20 · Intervention strategy',
$m04_l20_ti5$
If the learner is lost, reduce the table to three rows and two columns and trace the transformation manually.
$m04_l20_ti5$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'socratic_sequence',
'M04 · L20 · Socratic sequence',
$m04_l20_ti6$
Ask: What does one row mean? Which rows survive? Which columns change? Does observational granularity change?
$m04_l20_ti6$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'example_ladder',
'M04 · L20 · Example ladder',
$m04_l20_ti7$
Progress from inspection to selection, transformation, grouped operation and deliberately messy input.
$m04_l20_ti7$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'diagnostic_question',
'M04 · L20 · Execution diagnostic',
$m04_l20_ti8$
Require equivalent Python and R implementations and ask which differences are API-specific versus semantic.
$m04_l20_ti8$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'teaching_strategy',
'M04 · L20 · Live-console protocol',
$m04_l20_ti9$
Use the live console to validate predictions about schema, missingness and resulting values rather than merely displaying output.
$m04_l20_ti9$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
'mastery_criterion',
'M04 · L20 · Mastery criterion',
$m04_l20_ti10$
Mastery requires implementing R Data Frames & Tibbles, explaining the resulting schema, translating the task between Python and R, and detecting one common data-quality failure.
$m04_l20_ti10$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'teaching_strategy',
'M04 · L21 · Teaching progression',
$m04_l21_ti1$
Teach Missing Values & Type Conversion from the observational unit and table schema before demonstrating library syntax.
$m04_l21_ti1$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'explanation_variant',
'M04 · L21 · Alternative explanation',
$m04_l21_ti2$
Use a small table, a structural diagram and an executable transformation to explain Missing Values & Type Conversion.
$m04_l21_ti2$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'misconception',
'M04 · L21 · Misconception diagnostic',
$m04_l21_ti3$
Diagnose whether the learner understands row meaning, column meaning and type behaviour rather than simply reproducing methods.
$m04_l21_ti3$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'diagnostic_question',
'M04 · L21 · Diagnostic question',
$m04_l21_ti4$
Ask the learner to predict row count, column count, types and selected records before execution.
$m04_l21_ti4$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'intervention_strategy',
'M04 · L21 · Intervention strategy',
$m04_l21_ti5$
If the learner is lost, reduce the table to three rows and two columns and trace the transformation manually.
$m04_l21_ti5$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'socratic_sequence',
'M04 · L21 · Socratic sequence',
$m04_l21_ti6$
Ask: What does one row mean? Which rows survive? Which columns change? Does observational granularity change?
$m04_l21_ti6$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'example_ladder',
'M04 · L21 · Example ladder',
$m04_l21_ti7$
Progress from inspection to selection, transformation, grouped operation and deliberately messy input.
$m04_l21_ti7$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'diagnostic_question',
'M04 · L21 · Execution diagnostic',
$m04_l21_ti8$
Require equivalent Python and R implementations and ask which differences are API-specific versus semantic.
$m04_l21_ti8$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'teaching_strategy',
'M04 · L21 · Live-console protocol',
$m04_l21_ti9$
Use the live console to validate predictions about schema, missingness and resulting values rather than merely displaying output.
$m04_l21_ti9$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
'mastery_criterion',
'M04 · L21 · Mastery criterion',
$m04_l21_ti10$
Mastery requires implementing Missing Values & Type Conversion, explaining the resulting schema, translating the task between Python and R, and detecting one common data-quality failure.
$m04_l21_ti10$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'teaching_strategy',
'M04 · L22 · Teaching progression',
$m04_l22_ti1$
Teach Split–Apply–Combine from the observational unit and table schema before demonstrating library syntax.
$m04_l22_ti1$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'explanation_variant',
'M04 · L22 · Alternative explanation',
$m04_l22_ti2$
Use a small table, a structural diagram and an executable transformation to explain Split–Apply–Combine.
$m04_l22_ti2$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'misconception',
'M04 · L22 · Misconception diagnostic',
$m04_l22_ti3$
Diagnose whether the learner understands row meaning, column meaning and type behaviour rather than simply reproducing methods.
$m04_l22_ti3$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'diagnostic_question',
'M04 · L22 · Diagnostic question',
$m04_l22_ti4$
Ask the learner to predict row count, column count, types and selected records before execution.
$m04_l22_ti4$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'intervention_strategy',
'M04 · L22 · Intervention strategy',
$m04_l22_ti5$
If the learner is lost, reduce the table to three rows and two columns and trace the transformation manually.
$m04_l22_ti5$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'socratic_sequence',
'M04 · L22 · Socratic sequence',
$m04_l22_ti6$
Ask: What does one row mean? Which rows survive? Which columns change? Does observational granularity change?
$m04_l22_ti6$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'example_ladder',
'M04 · L22 · Example ladder',
$m04_l22_ti7$
Progress from inspection to selection, transformation, grouped operation and deliberately messy input.
$m04_l22_ti7$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'diagnostic_question',
'M04 · L22 · Execution diagnostic',
$m04_l22_ti8$
Require equivalent Python and R implementations and ask which differences are API-specific versus semantic.
$m04_l22_ti8$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'teaching_strategy',
'M04 · L22 · Live-console protocol',
$m04_l22_ti9$
Use the live console to validate predictions about schema, missingness and resulting values rather than merely displaying output.
$m04_l22_ti9$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
'mastery_criterion',
'M04 · L22 · Mastery criterion',
$m04_l22_ti10$
Mastery requires implementing Split–Apply–Combine, explaining the resulting schema, translating the task between Python and R, and detecting one common data-quality failure.
$m04_l22_ti10$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'teaching_strategy',
'M04 · L23 · Teaching progression',
$m04_l23_ti1$
Teach Translating Data Tasks Between Python & R from the observational unit and table schema before demonstrating library syntax.
$m04_l23_ti1$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'explanation_variant',
'M04 · L23 · Alternative explanation',
$m04_l23_ti2$
Use a small table, a structural diagram and an executable transformation to explain Translating Data Tasks Between Python & R.
$m04_l23_ti2$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'misconception',
'M04 · L23 · Misconception diagnostic',
$m04_l23_ti3$
Diagnose whether the learner understands row meaning, column meaning and type behaviour rather than simply reproducing methods.
$m04_l23_ti3$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'diagnostic_question',
'M04 · L23 · Diagnostic question',
$m04_l23_ti4$
Ask the learner to predict row count, column count, types and selected records before execution.
$m04_l23_ti4$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'intervention_strategy',
'M04 · L23 · Intervention strategy',
$m04_l23_ti5$
If the learner is lost, reduce the table to three rows and two columns and trace the transformation manually.
$m04_l23_ti5$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'socratic_sequence',
'M04 · L23 · Socratic sequence',
$m04_l23_ti6$
Ask: What does one row mean? Which rows survive? Which columns change? Does observational granularity change?
$m04_l23_ti6$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'example_ladder',
'M04 · L23 · Example ladder',
$m04_l23_ti7$
Progress from inspection to selection, transformation, grouped operation and deliberately messy input.
$m04_l23_ti7$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'diagnostic_question',
'M04 · L23 · Execution diagnostic',
$m04_l23_ti8$
Require equivalent Python and R implementations and ask which differences are API-specific versus semantic.
$m04_l23_ti8$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'teaching_strategy',
'M04 · L23 · Live-console protocol',
$m04_l23_ti9$
Use the live console to validate predictions about schema, missingness and resulting values rather than merely displaying output.
$m04_l23_ti9$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
'mastery_criterion',
'M04 · L23 · Mastery criterion',
$m04_l23_ti10$
Mastery requires implementing Translating Data Tasks Between Python & R, explaining the resulting schema, translating the task between Python and R, and detecting one common data-quality failure.
$m04_l23_ti10$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=18
   and s.section_key='ds-ug-101-l18-s07'
),
'build-dataframe',
'Construct and inspect a table',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_18_1_py$
import pandas as pd

df = pd.DataFrame({
    "age": [28, 31, 26],
    "group": ["A", "B", "A"],
    "score": [81.4, 76.2, 88.1]
})

print(df)
print(df.dtypes)
print(df.shape)

$m04_ex_18_1_py$,
$m04_ex_18_1_r$
df <- data.frame(
  age = c(28, 31, 26),
  group = c("A", "B", "A"),
  score = c(81.4, 76.2, 88.1)
)

print(df)
str(df)
print(dim(df))

$m04_ex_18_1_r$,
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
   and m.module_key='M04'
   and l.lesson_number=18
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=18
   and s.section_key='ds-ug-101-l18-s12'
),
'derived-column',
'Create a derived column',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_18_2_py$
import pandas as pd

df = pd.DataFrame({
    "height_cm": [170, 182, 165]
})

df["height_m"] = df["height_cm"] / 100
print(df)

$m04_ex_18_2_py$,
$m04_ex_18_2_r$
df <- data.frame(
  height_cm = c(170, 182, 165)
)

df$height_m <- df$height_cm / 100
print(df)

$m04_ex_18_2_r$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=19
   and s.section_key='ds-ug-101-l19-s07'
),
'filter-rows',
'Filter observations',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_19_1_py$
import pandas as pd

df = pd.DataFrame({
    "name": ["A", "B", "C", "D"],
    "score": [70, 85, 91, 64]
})

high = df.loc[df["score"] >= 80]
print(high)

$m04_ex_19_1_py$,
$m04_ex_19_1_r$
df <- data.frame(
  name = c("A", "B", "C", "D"),
  score = c(70, 85, 91, 64)
)

high <- df[df$score >= 80, ]
print(high)

$m04_ex_19_1_r$,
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
   and m.module_key='M04'
   and l.lesson_number=19
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=19
   and s.section_key='ds-ug-101-l19-s12'
),
'conditional-assignment',
'Assign using a condition',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_19_2_py$
import pandas as pd

df = pd.DataFrame({
    "score": [70, 85, 91, 64]
})

df["result"] = "pass"
df.loc[df["score"] < 70, "result"] = "review"

print(df)

$m04_ex_19_2_py$,
$m04_ex_19_2_r$
df <- data.frame(
  score = c(70, 85, 91, 64)
)

df$result <- "pass"
df$result[df$score < 70] <- "review"

print(df)

$m04_ex_19_2_r$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=20
   and s.section_key='ds-ug-101-l20-s07'
),
'r-table-access',
'Compare column access',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_20_1_py$
import pandas as pd

df = pd.DataFrame({
    "age": [20, 25, 30],
    "group": ["A", "B", "A"]
})

print(df["age"])
print(df[["age"]])

$m04_ex_20_1_py$,
$m04_ex_20_1_r$
df <- data.frame(
  age = c(20, 25, 30),
  group = c("A", "B", "A")
)

print(df$age)
print(df["age"])

$m04_ex_20_1_r$,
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
   and m.module_key='M04'
   and l.lesson_number=20
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=20
   and s.section_key='ds-ug-101-l20-s12'
),
'tabular-pipeline',
'Run a small tabular pipeline',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_20_2_py$
import pandas as pd

df = pd.DataFrame({
    "x": [1, 2, 3, 4],
    "group": ["A", "A", "B", "B"]
})

result = (
    df.assign(double=df["x"] * 2)
      .query("double > 4")
)

print(result)

$m04_ex_20_2_py$,
$m04_ex_20_2_r$
df <- data.frame(
  x = c(1,2,3,4),
  group = c("A","A","B","B")
)

df$double <- df$x * 2
result <- df[df$double > 4, ]

print(result)

$m04_ex_20_2_r$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=21
   and s.section_key='ds-ug-101-l21-s07'
),
'missing-values',
'Inspect missing values',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_21_1_py$
import pandas as pd
import numpy as np

df = pd.DataFrame({
    "x": [1, np.nan, 3],
    "y": [10, 20, np.nan]
})

print(df.isna())
print(df.isna().sum())

$m04_ex_21_1_py$,
$m04_ex_21_1_r$
df <- data.frame(
  x = c(1, NA, 3),
  y = c(10, 20, NA)
)

print(is.na(df))
print(colSums(is.na(df)))

$m04_ex_21_1_r$,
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
   and m.module_key='M04'
   and l.lesson_number=21
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=21
   and s.section_key='ds-ug-101-l21-s12'
),
'type-conversion',
'Convert messy numeric text',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_21_2_py$
import pandas as pd

values = pd.Series(["12.5", "unknown", "19.0"])

numeric = pd.to_numeric(values, errors="coerce")
print(numeric)
print(numeric.isna())

$m04_ex_21_2_py$,
$m04_ex_21_2_r$
values <- c("12.5", "unknown", "19.0")

numeric <- suppressWarnings(as.numeric(values))
print(numeric)
print(is.na(numeric))

$m04_ex_21_2_r$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=22
   and s.section_key='ds-ug-101-l22-s07'
),
'group-summary',
'Compute a grouped summary',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_22_1_py$
import pandas as pd

df = pd.DataFrame({
    "group": ["A", "A", "B", "B"],
    "score": [70, 90, 60, 80]
})

result = df.groupby("group", as_index=False)["score"].mean()
print(result)

$m04_ex_22_1_py$,
$m04_ex_22_1_r$
df <- data.frame(
  group = c("A","A","B","B"),
  score = c(70,90,60,80)
)

result <- aggregate(score ~ group, data=df, FUN=mean)
print(result)

$m04_ex_22_1_r$,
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
   and m.module_key='M04'
   and l.lesson_number=22
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=22
   and s.section_key='ds-ug-101-l22-s12'
),
'within-group-centering',
'Perform a grouped transformation',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_22_2_py$
import pandas as pd

df = pd.DataFrame({
    "group": ["A", "A", "B", "B"],
    "score": [70, 90, 60, 80]
})

df["group_mean"] = df.groupby("group")["score"].transform("mean")
df["centred"] = df["score"] - df["group_mean"]

print(df)

$m04_ex_22_2_py$,
$m04_ex_22_2_r$
df <- data.frame(
  group = c("A","A","B","B"),
  score = c(70,90,60,80)
)

group_mean <- ave(df$score, df$group, FUN=mean)
df$group_mean <- group_mean
df$centred <- df$score - df$group_mean

print(df)

$m04_ex_22_2_r$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=23
   and s.section_key='ds-ug-101-l23-s07'
),
'translate-filter',
'Translate a filtering task',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_23_1_py$
import pandas as pd

df = pd.DataFrame({
    "age": [20, 35, 28, 41],
    "score": [50, 82, 77, 91]
})

result = df.loc[
    (df["age"] >= 30) & (df["score"] >= 80),
    ["age", "score"]
]

print(result)

$m04_ex_23_1_py$,
$m04_ex_23_1_r$
df <- data.frame(
  age = c(20,35,28,41),
  score = c(50,82,77,91)
)

result <- df[
  df$age >= 30 & df$score >= 80,
  c("age","score")
]

print(result)

$m04_ex_23_1_r$,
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
   and m.module_key='M04'
   and l.lesson_number=23
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M04'
   and l.lesson_number=23
   and s.section_key='ds-ug-101-l23-s12'
),
'translate-group-summary',
'Translate a grouped mean',
'Predict the output schema and values before execution. Run both language versions, then modify one row, type, condition or grouping rule and explain the changed result.',
true,
true,
'python',
$m04_ex_23_2_py$
import pandas as pd

df = pd.DataFrame({
    "group": ["A","A","B","B"],
    "value": [4,8,10,14]
})

result = (
    df.groupby("group", as_index=False)
      .agg(mean_value=("value", "mean"))
)

print(result)

$m04_ex_23_2_py$,
$m04_ex_23_2_r$
df <- data.frame(
  group = c("A","A","B","B"),
  value = c(4,8,10,14)
)

result <- aggregate(
  value ~ group,
  data=df,
  FUN=mean
)

names(result)[2] <- "mean_value"

print(result)

$m04_ex_23_2_r$,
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
    and m.module_key='M04';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M04';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M04';

  if v_sections<>108 then
    raise exception 'DS M04 expected 108 sections, found %',v_sections;
  end if;

  if v_ti<>60 then
    raise exception 'DS M04 expected 60 TI records, found %',v_ti;
  end if;

  if v_exercises<>12 then
    raise exception 'DS M04 expected 12 coding exercises, found %',v_exercises;
  end if;

  if exists(
    select 1 from(
      select l.id,count(s.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M04'
      group by l.id
    ) q
    where q.n<>18
  ) then
    raise exception 'DS M04 section distribution must be 18 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(ti.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M04'
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'DS M04 TI distribution must be 10 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(e.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_code_exercises e on e.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M04'
      group by l.id
    ) q
    where q.n<>2
  ) then
    raise exception 'DS M04 exercise distribution must be 2 per lesson.';
  end if;

end;
$verify$;

commit;
