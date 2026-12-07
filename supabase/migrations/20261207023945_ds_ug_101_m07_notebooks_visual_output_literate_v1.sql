-- ============================================================
-- DS-UG-101
-- M07 · Notebooks, Visual Output & Literate Computing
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
    and m.module_key='M07';

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M07';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M07';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M07';

  if v_lessons<>5 then
    raise exception 'DS M07 expected 5 lessons, found %',v_lessons;
  end if;

  if v_sections<>0 or v_ti<>0 or v_exercises<>0 then
    raise exception
      'DS M07 requires empty shell. sections=%, TI=%, exercises=%',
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s01',
'A notebook is an executable document',
'orientation',
$m07_l34_s1$
Jupyter combines code, prose and output in one interactive document, making exploratory work unusually immediate.

![Jupyter & Notebook Thinking](/academic/ds-ug-101/m07/notebook-state.svg)
$m07_l34_s1$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s02',
'Execution creates state',
'prerequisite_check',
$m07_l34_s2$
Each executed cell can create or modify objects that remain available in the active kernel.
$m07_l34_s2$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s03',
'Cells',
'theory',
$m07_l34_s3$
Notebook cells may contain executable code, Markdown prose or other content depending on the environment.
$m07_l34_s3$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s04',
'Kernel state',
'theory',
$m07_l34_s4$
The kernel stores runtime state independently of the visible order of cells.
$m07_l34_s4$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s05',
'Execution counts',
'theory',
$m07_l34_s5$
Execution counters provide evidence of the order in which cells were actually run.
$m07_l34_s5$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s06',
'Out-of-order execution',
'theory',
$m07_l34_s6$
Running later cells before earlier cells can create states that a top-to-bottom reader cannot reproduce.
$m07_l34_s6$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s07',
'State-dependent output',
'worked_example',
$m07_l34_s7$
A cell using `x` succeeds only when a prior executed cell has already created `x`.
$m07_l34_s7$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s08',
'Restarting kernels',
'theory',
$m07_l34_s8$
Restarting clears in-memory state and exposes hidden dependencies.
$m07_l34_s8$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s09',
'Notebook order equals execution order',
'misconception',
$m07_l34_s9$
The vertical arrangement of cells does not prove the sequence in which they were evaluated.
$m07_l34_s9$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s10',
'Exploratory analysis',
'application',
$m07_l34_s10$
Notebooks are useful for incremental inspection, visualisation and hypothesis development.
$m07_l34_s10$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s11',
'Markdown and narrative',
'theory',
$m07_l34_s11$
Narrative text should explain analytical intent, assumptions and interpretation rather than merely label code.
$m07_l34_s11$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s12',
'Prediction before execution',
'worked_example',
$m07_l34_s12$
Read three cells and predict which variables exist after a specified execution sequence.
$m07_l34_s12$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s13',
'Outputs as cached evidence',
'theory',
$m07_l34_s13$
Displayed output can remain visible even after underlying code or state has changed.
$m07_l34_s13$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s14',
'Restart and run all',
'application',
$m07_l34_s14$
A reproducible notebook should execute successfully from a fresh session in intended order.
$m07_l34_s14$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s15',
'Visible output proves current code generated it',
'misconception',
$m07_l34_s15$
Stale output may no longer correspond to the code displayed above it.
$m07_l34_s15$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s16',
'Notebook versus script',
'theory',
$m07_l34_s16$
Notebooks emphasise interactive narrative; scripts emphasise explicit sequential execution.
$m07_l34_s16$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s17',
'From exploration to durable code',
'worked_example',
$m07_l34_s17$
A repeated notebook transformation can be extracted into a tested function.
$m07_l34_s17$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'ds-ug-101-l34-s18',
'Lesson synthesis',
'application',
$m07_l34_s18$
Notebook fluency requires reasoning about state, execution history and the distinction between visible document order and runtime order.
$m07_l34_s18$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s01',
'Literate computing combines explanation and computation',
'orientation',
$m07_l35_s1$
R Markdown and Quarto allow prose, executable code and generated output to live in one source document.

![R Markdown & Quarto Foundations](/academic/ds-ug-101/m07/quarto-pipeline.svg)
$m07_l35_s1$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s02',
'Source and rendered output differ',
'prerequisite_check',
$m07_l35_s2$
The source contains instructions and code; rendering executes those instructions to produce a document.
$m07_l35_s2$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s03',
'Document structure',
'theory',
$m07_l35_s3$
Headings, paragraphs, code chunks and metadata organise a literate document.
$m07_l35_s3$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s04',
'Code chunks',
'theory',
$m07_l35_s4$
Chunks contain executable code whose results may be included in the rendered output.
$m07_l35_s4$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s05',
'Chunk options',
'theory',
$m07_l35_s5$
Options can control echoing, warnings, messages, figures and other rendering behaviour.
$m07_l35_s5$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s06',
'Quarto',
'theory',
$m07_l35_s6$
Quarto supports multiple languages and output formats through a general scientific publishing system.
$m07_l35_s6$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s07',
'Inline computation',
'worked_example',
$m07_l35_s7$
A calculated quantity can be inserted into prose so text updates when data or code change.
$m07_l35_s7$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s08',
'Parameters',
'theory',
$m07_l35_s8$
Parameterized documents can generate multiple reports from one analytical template.
$m07_l35_s8$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s09',
'Copying a result into prose is reproducible',
'misconception',
$m07_l35_s9$
Manually typed values can drift away from the computations that produced them.
$m07_l35_s9$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s10',
'Automated reporting',
'application',
$m07_l35_s10$
Literate documents can regenerate summaries, tables and figures when source data change.
$m07_l35_s10$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s11',
'Execution environment',
'theory',
$m07_l35_s11$
Rendering depends on packages, files and runtime configuration just as ordinary analysis does.
$m07_l35_s11$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s12',
'Code plus explanation',
'worked_example',
$m07_l35_s12$
A chunk computes a summary and nearby prose explains what that summary means.
$m07_l35_s12$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s13',
'Caching',
'theory',
$m07_l35_s13$
Caching can reduce repeated computation but introduces additional state that must be understood.
$m07_l35_s13$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s14',
'Multi-format output',
'application',
$m07_l35_s14$
The same source can often produce HTML, PDF or other formats with format-specific constraints.
$m07_l35_s14$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s15',
'A rendered document contains the entire reproducibility environment',
'misconception',
$m07_l35_s15$
The document may omit package versions, source data or external dependencies.
$m07_l35_s15$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s16',
'Separation of concerns',
'theory',
$m07_l35_s16$
Complex computational logic is often better placed in reusable functions or scripts called from the document.
$m07_l35_s16$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s17',
'Minimal report pipeline',
'worked_example',
$m07_l35_s17$
Import data, calculate a summary, generate a table and render the result.
$m07_l35_s17$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'ds-ug-101-l35-s18',
'Lesson synthesis',
'application',
$m07_l35_s18$
Literate computing makes analysis and narrative co-evolve while retaining executable provenance.
$m07_l35_s18$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s01',
'Tables should be generated from data',
'orientation',
$m07_l36_s1$
Programmatic tables reduce manual transcription and allow summaries to update automatically.

![Programmatic Tables & Summaries](/academic/ds-ug-101/m07/programmatic-table.svg)
$m07_l36_s1$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s02',
'Define the question first',
'prerequisite_check',
$m07_l36_s2$
A useful summary table begins with the population, grouping variables, statistics and denominator of interest.
$m07_l36_s2$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s03',
'Descriptive summaries',
'theory',
$m07_l36_s3$
Counts, means, medians, standard deviations, quantiles and proportions answer different descriptive questions.
$m07_l36_s3$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s04',
'Grouping',
'theory',
$m07_l36_s4$
Grouping variables determine the granularity of summary rows or columns.
$m07_l36_s4$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s05',
'Formatting versus calculation',
'theory',
$m07_l36_s5$
Numerical computation should be distinguished from display formatting such as rounding or percentage labels.
$m07_l36_s5$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s06',
'Wide and long summary layouts',
'theory',
$m07_l36_s6$
The same statistics may be represented in multiple table structures depending on reporting needs.
$m07_l36_s6$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s07',
'Group summary',
'worked_example',
$m07_l36_s7$
Compute count and mean score by group from a small table.
$m07_l36_s7$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s08',
'Missing data denominators',
'theory',
$m07_l36_s8$
Counts and percentages must make clear whether missing observations are included in denominators.
$m07_l36_s8$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s09',
'Rounding early is harmless',
'misconception',
$m07_l36_s9$
Premature rounding can distort later calculations and totals.
$m07_l36_s9$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s10',
'Reusable table functions',
'application',
$m07_l36_s10$
Repeated reporting logic can be wrapped in functions receiving data and grouping variables.
$m07_l36_s10$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s11',
'Total rows',
'theory',
$m07_l36_s11$
Overall summaries should be computed explicitly rather than inferred from already rounded subgroup values.
$m07_l36_s11$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s12',
'Count and percentage',
'worked_example',
$m07_l36_s12$
Generate category counts and calculate percentages using an explicit denominator.
$m07_l36_s12$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s13',
'Ordering categories',
'theory',
$m07_l36_s13$
Display order should reflect analytical meaning rather than accidental lexical sorting.
$m07_l36_s13$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s14',
'Report-ready formatting',
'application',
$m07_l36_s14$
Labels, units and decimal precision should support interpretation without changing underlying analytical values.
$m07_l36_s14$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s15',
'A pretty table guarantees a correct summary',
'misconception',
$m07_l36_s15$
Presentation quality cannot substitute for correct grouping, denominators and missing-data handling.
$m07_l36_s15$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s16',
'Validation',
'theory',
$m07_l36_s16$
Cross-check totals, row counts and known simple cases before publishing a summary table.
$m07_l36_s16$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s17',
'Programmatic audit',
'worked_example',
$m07_l36_s17$
Verify that grouped counts sum to the expected number of analysed observations.
$m07_l36_s17$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'ds-ug-101-l36-s18',
'Lesson synthesis',
'application',
$m07_l36_s18$
Reliable tables separate analytical computation, validation and presentation.
$m07_l36_s18$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s01',
'Graphics are executable analytical objects',
'orientation',
$m07_l37_s1$
Programmatic plotting maps variables to visual encodings through code that can be rerun and revised.

![Programmatic Graphics](/academic/ds-ug-101/m07/programmatic-graphics.svg)
$m07_l37_s1$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s02',
'Start with the analytical question',
'prerequisite_check',
$m07_l37_s2$
Plot choice should follow the comparison, distribution or relationship being investigated.
$m07_l37_s2$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s03',
'Data-to-encoding mapping',
'theory',
$m07_l37_s3$
Variables can be mapped to position, shape, grouping, facets and other visual properties.
$m07_l37_s3$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s04',
'Scatter plots',
'theory',
$m07_l37_s4$
Scatter plots display relationships between two quantitative variables.
$m07_l37_s4$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s05',
'Distribution graphics',
'theory',
$m07_l37_s5$
Histograms, density plots and boxplots summarise aspects of variable distributions.
$m07_l37_s5$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s06',
'Grouped graphics',
'theory',
$m07_l37_s6$
Grouping can distinguish categories but should not overwhelm the primary comparison.
$m07_l37_s6$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s07',
'Scatter plot from arrays',
'worked_example',
$m07_l37_s7$
Plot paired x and y values and inspect whether the visual pattern matches numerical expectations.
$m07_l37_s7$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s08',
'Axes and units',
'theory',
$m07_l37_s8$
Axis labels should name variables and communicate units when applicable.
$m07_l37_s8$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s09',
'A graph is objective because software produced it',
'misconception',
$m07_l37_s9$
Axis limits, aggregation, filtering and transformations influence visual interpretation.
$m07_l37_s9$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s10',
'Programmatic reproducibility',
'application',
$m07_l37_s10$
Plots generated from code can be rebuilt when upstream data change.
$m07_l37_s10$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s11',
'Layered plotting',
'theory',
$m07_l37_s11$
Modern plotting systems often separate data, mappings, geometry and annotations.
$m07_l37_s11$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s12',
'Group means as a plot',
'worked_example',
$m07_l37_s12$
Calculate means first, then plot the summary to distinguish computation from visual representation.
$m07_l37_s12$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s13',
'Faceting',
'theory',
$m07_l37_s13$
Facets display comparable panels for subsets while preserving a shared visual structure.
$m07_l37_s13$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s14',
'Saving graphics',
'application',
$m07_l37_s14$
Export settings such as dimensions, resolution and file format affect downstream presentation.
$m07_l37_s14$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s15',
'More visual decoration means more information',
'misconception',
$m07_l37_s15$
Unnecessary visual elements can obscure the data.
$m07_l37_s15$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s16',
'Validation against summaries',
'theory',
$m07_l37_s16$
Simple numerical summaries can help verify whether a plotted pattern is plausible.
$m07_l37_s16$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s17',
'Plot-and-check workflow',
'worked_example',
$m07_l37_s17$
Generate a graphic, then inspect row counts and ranges used to produce it.
$m07_l37_s17$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'ds-ug-101-l37-s18',
'Lesson synthesis',
'application',
$m07_l37_s18$
Programmatic graphics combine analytical intent, explicit mappings and reproducible generation.
$m07_l37_s18$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s01',
'Interactive convenience can hide dependencies',
'orientation',
$m07_l38_s1$
Notebook flexibility creates failure modes that are easy to miss during exploratory work.

![When Notebooks Go Wrong](/academic/ds-ug-101/m07/notebook-failure.svg)
$m07_l38_s1$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s02',
'Reproducibility means fresh execution',
'prerequisite_check',
$m07_l38_s2$
A notebook should not depend on undocumented state from earlier interactive activity.
$m07_l38_s2$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s03',
'Hidden state',
'theory',
$m07_l38_s3$
Objects may remain in memory after the cells that created them are deleted or changed.
$m07_l38_s3$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s04',
'Out-of-order execution',
'theory',
$m07_l38_s4$
Cells may be executed in a sequence different from the visible narrative.
$m07_l38_s4$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s05',
'Stale output',
'theory',
$m07_l38_s5$
Displayed results can survive after code modifications and misrepresent current behaviour.
$m07_l38_s5$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s06',
'Environment drift',
'theory',
$m07_l38_s6$
Package versions and configuration can change between notebook sessions.
$m07_l38_s6$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s07',
'Variable from nowhere',
'worked_example',
$m07_l38_s7$
A cell appears valid only because a variable exists from an earlier abandoned experiment.
$m07_l38_s7$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s08',
'File dependencies',
'theory',
$m07_l38_s8$
Relative paths and external files can break when the notebook is moved or run elsewhere.
$m07_l38_s8$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s09',
'It worked once means it is reproducible',
'misconception',
$m07_l38_s9$
Interactive success in one state says little about fresh-session execution.
$m07_l38_s9$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s10',
'Restart-and-run-all test',
'application',
$m07_l38_s10$
Restart the kernel and execute every cell in intended order to expose hidden dependencies.
$m07_l38_s10$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s11',
'Long notebooks',
'theory',
$m07_l38_s11$
Very large notebooks mix concerns and become difficult to test, review and maintain.
$m07_l38_s11$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s12',
'Extracting reusable logic',
'worked_example',
$m07_l38_s12$
Move a repeated data transformation into a function and call it from the notebook.
$m07_l38_s12$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s13',
'Version-control friction',
'theory',
$m07_l38_s13$
Notebook files may contain generated outputs and metadata that create noisy diffs.
$m07_l38_s13$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s14',
'Clean notebooks',
'application',
$m07_l38_s14$
Clearing unnecessary outputs and limiting stored state can improve reviewability.
$m07_l38_s14$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s15',
'Notebooks should replace packages and scripts',
'misconception',
$m07_l38_s15$
Notebooks are one interface in a larger reproducible project architecture.
$m07_l38_s15$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s16',
'Execution provenance',
'theory',
$m07_l38_s16$
Record environment, data sources, parameters and relevant versions when results matter.
$m07_l38_s16$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s17',
'Reproducibility checklist',
'worked_example',
$m07_l38_s17$
Check fresh execution, deterministic seeds, relative paths, package assumptions and output regeneration.
$m07_l38_s17$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'ds-ug-101-l38-s18',
'Module synthesis',
'application',
$m07_l38_s18$
Good notebook practice turns interactive exploration into a reproducible computational narrative.
$m07_l38_s18$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'teaching_strategy',
'M07 · L34 · Teaching progression',
$m07_l34_ti1$
Teach Jupyter & Notebook Thinking as part of a reproducible analytical narrative rather than as interface decoration.
$m07_l34_ti1$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'explanation_variant',
'M07 · L34 · Alternative explanation',
$m07_l34_ti2$
Contrast one clean top-to-bottom workflow with one state-dependent or manually edited workflow for Jupyter & Notebook Thinking.
$m07_l34_ti2$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'misconception',
'M07 · L34 · Misconception diagnostic',
$m07_l34_ti3$
Diagnose whether the learner understands provenance, execution state and generated output rather than only presentation syntax.
$m07_l34_ti3$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'diagnostic_question',
'M07 · L34 · Diagnostic question',
$m07_l34_ti4$
Ask the learner to predict the output and required state before execution.
$m07_l34_ti4$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'intervention_strategy',
'M07 · L34 · Intervention strategy',
$m07_l34_ti5$
If reasoning fails, reconstruct the workflow from a fresh session and expose every dependency explicitly.
$m07_l34_ti5$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'socratic_sequence',
'M07 · L34 · Socratic sequence',
$m07_l34_ti6$
Ask: What input created this result? Which code generated it? What state is required? Can it be regenerated from scratch?
$m07_l34_ti6$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'example_ladder',
'M07 · L34 · Example ladder',
$m07_l34_ti7$
Progress from interactive exploration to generated table or graphic and finally to a reproducible report-ready workflow.
$m07_l34_ti7$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'diagnostic_question',
'M07 · L34 · Execution diagnostic',
$m07_l34_ti8$
Require equivalent reasoning in Python and R while distinguishing notebook and document-system differences.
$m07_l34_ti8$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'teaching_strategy',
'M07 · L34 · Live-console protocol',
$m07_l34_ti9$
Use the live console to reveal state, recomputation and output generation rather than presenting static examples only.
$m07_l34_ti9$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
'mastery_criterion',
'M07 · L34 · Mastery criterion',
$m07_l34_ti10$
Mastery requires producing, checking and explaining Jupyter & Notebook Thinking from a fresh computational state.
$m07_l34_ti10$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'teaching_strategy',
'M07 · L35 · Teaching progression',
$m07_l35_ti1$
Teach R Markdown & Quarto Foundations as part of a reproducible analytical narrative rather than as interface decoration.
$m07_l35_ti1$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'explanation_variant',
'M07 · L35 · Alternative explanation',
$m07_l35_ti2$
Contrast one clean top-to-bottom workflow with one state-dependent or manually edited workflow for R Markdown & Quarto Foundations.
$m07_l35_ti2$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'misconception',
'M07 · L35 · Misconception diagnostic',
$m07_l35_ti3$
Diagnose whether the learner understands provenance, execution state and generated output rather than only presentation syntax.
$m07_l35_ti3$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'diagnostic_question',
'M07 · L35 · Diagnostic question',
$m07_l35_ti4$
Ask the learner to predict the output and required state before execution.
$m07_l35_ti4$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'intervention_strategy',
'M07 · L35 · Intervention strategy',
$m07_l35_ti5$
If reasoning fails, reconstruct the workflow from a fresh session and expose every dependency explicitly.
$m07_l35_ti5$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'socratic_sequence',
'M07 · L35 · Socratic sequence',
$m07_l35_ti6$
Ask: What input created this result? Which code generated it? What state is required? Can it be regenerated from scratch?
$m07_l35_ti6$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'example_ladder',
'M07 · L35 · Example ladder',
$m07_l35_ti7$
Progress from interactive exploration to generated table or graphic and finally to a reproducible report-ready workflow.
$m07_l35_ti7$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'diagnostic_question',
'M07 · L35 · Execution diagnostic',
$m07_l35_ti8$
Require equivalent reasoning in Python and R while distinguishing notebook and document-system differences.
$m07_l35_ti8$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'teaching_strategy',
'M07 · L35 · Live-console protocol',
$m07_l35_ti9$
Use the live console to reveal state, recomputation and output generation rather than presenting static examples only.
$m07_l35_ti9$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
'mastery_criterion',
'M07 · L35 · Mastery criterion',
$m07_l35_ti10$
Mastery requires producing, checking and explaining R Markdown & Quarto Foundations from a fresh computational state.
$m07_l35_ti10$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'teaching_strategy',
'M07 · L36 · Teaching progression',
$m07_l36_ti1$
Teach Programmatic Tables & Summaries as part of a reproducible analytical narrative rather than as interface decoration.
$m07_l36_ti1$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'explanation_variant',
'M07 · L36 · Alternative explanation',
$m07_l36_ti2$
Contrast one clean top-to-bottom workflow with one state-dependent or manually edited workflow for Programmatic Tables & Summaries.
$m07_l36_ti2$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'misconception',
'M07 · L36 · Misconception diagnostic',
$m07_l36_ti3$
Diagnose whether the learner understands provenance, execution state and generated output rather than only presentation syntax.
$m07_l36_ti3$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'diagnostic_question',
'M07 · L36 · Diagnostic question',
$m07_l36_ti4$
Ask the learner to predict the output and required state before execution.
$m07_l36_ti4$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'intervention_strategy',
'M07 · L36 · Intervention strategy',
$m07_l36_ti5$
If reasoning fails, reconstruct the workflow from a fresh session and expose every dependency explicitly.
$m07_l36_ti5$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'socratic_sequence',
'M07 · L36 · Socratic sequence',
$m07_l36_ti6$
Ask: What input created this result? Which code generated it? What state is required? Can it be regenerated from scratch?
$m07_l36_ti6$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'example_ladder',
'M07 · L36 · Example ladder',
$m07_l36_ti7$
Progress from interactive exploration to generated table or graphic and finally to a reproducible report-ready workflow.
$m07_l36_ti7$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'diagnostic_question',
'M07 · L36 · Execution diagnostic',
$m07_l36_ti8$
Require equivalent reasoning in Python and R while distinguishing notebook and document-system differences.
$m07_l36_ti8$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'teaching_strategy',
'M07 · L36 · Live-console protocol',
$m07_l36_ti9$
Use the live console to reveal state, recomputation and output generation rather than presenting static examples only.
$m07_l36_ti9$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
'mastery_criterion',
'M07 · L36 · Mastery criterion',
$m07_l36_ti10$
Mastery requires producing, checking and explaining Programmatic Tables & Summaries from a fresh computational state.
$m07_l36_ti10$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'teaching_strategy',
'M07 · L37 · Teaching progression',
$m07_l37_ti1$
Teach Programmatic Graphics as part of a reproducible analytical narrative rather than as interface decoration.
$m07_l37_ti1$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'explanation_variant',
'M07 · L37 · Alternative explanation',
$m07_l37_ti2$
Contrast one clean top-to-bottom workflow with one state-dependent or manually edited workflow for Programmatic Graphics.
$m07_l37_ti2$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'misconception',
'M07 · L37 · Misconception diagnostic',
$m07_l37_ti3$
Diagnose whether the learner understands provenance, execution state and generated output rather than only presentation syntax.
$m07_l37_ti3$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'diagnostic_question',
'M07 · L37 · Diagnostic question',
$m07_l37_ti4$
Ask the learner to predict the output and required state before execution.
$m07_l37_ti4$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'intervention_strategy',
'M07 · L37 · Intervention strategy',
$m07_l37_ti5$
If reasoning fails, reconstruct the workflow from a fresh session and expose every dependency explicitly.
$m07_l37_ti5$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'socratic_sequence',
'M07 · L37 · Socratic sequence',
$m07_l37_ti6$
Ask: What input created this result? Which code generated it? What state is required? Can it be regenerated from scratch?
$m07_l37_ti6$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'example_ladder',
'M07 · L37 · Example ladder',
$m07_l37_ti7$
Progress from interactive exploration to generated table or graphic and finally to a reproducible report-ready workflow.
$m07_l37_ti7$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'diagnostic_question',
'M07 · L37 · Execution diagnostic',
$m07_l37_ti8$
Require equivalent reasoning in Python and R while distinguishing notebook and document-system differences.
$m07_l37_ti8$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'teaching_strategy',
'M07 · L37 · Live-console protocol',
$m07_l37_ti9$
Use the live console to reveal state, recomputation and output generation rather than presenting static examples only.
$m07_l37_ti9$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
'mastery_criterion',
'M07 · L37 · Mastery criterion',
$m07_l37_ti10$
Mastery requires producing, checking and explaining Programmatic Graphics from a fresh computational state.
$m07_l37_ti10$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'teaching_strategy',
'M07 · L38 · Teaching progression',
$m07_l38_ti1$
Teach When Notebooks Go Wrong as part of a reproducible analytical narrative rather than as interface decoration.
$m07_l38_ti1$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'explanation_variant',
'M07 · L38 · Alternative explanation',
$m07_l38_ti2$
Contrast one clean top-to-bottom workflow with one state-dependent or manually edited workflow for When Notebooks Go Wrong.
$m07_l38_ti2$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'misconception',
'M07 · L38 · Misconception diagnostic',
$m07_l38_ti3$
Diagnose whether the learner understands provenance, execution state and generated output rather than only presentation syntax.
$m07_l38_ti3$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'diagnostic_question',
'M07 · L38 · Diagnostic question',
$m07_l38_ti4$
Ask the learner to predict the output and required state before execution.
$m07_l38_ti4$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'intervention_strategy',
'M07 · L38 · Intervention strategy',
$m07_l38_ti5$
If reasoning fails, reconstruct the workflow from a fresh session and expose every dependency explicitly.
$m07_l38_ti5$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'socratic_sequence',
'M07 · L38 · Socratic sequence',
$m07_l38_ti6$
Ask: What input created this result? Which code generated it? What state is required? Can it be regenerated from scratch?
$m07_l38_ti6$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'example_ladder',
'M07 · L38 · Example ladder',
$m07_l38_ti7$
Progress from interactive exploration to generated table or graphic and finally to a reproducible report-ready workflow.
$m07_l38_ti7$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'diagnostic_question',
'M07 · L38 · Execution diagnostic',
$m07_l38_ti8$
Require equivalent reasoning in Python and R while distinguishing notebook and document-system differences.
$m07_l38_ti8$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'teaching_strategy',
'M07 · L38 · Live-console protocol',
$m07_l38_ti9$
Use the live console to reveal state, recomputation and output generation rather than presenting static examples only.
$m07_l38_ti9$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
'mastery_criterion',
'M07 · L38 · Mastery criterion',
$m07_l38_ti10$
Mastery requires producing, checking and explaining When Notebooks Go Wrong from a fresh computational state.
$m07_l38_ti10$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=34
   and s.section_key='ds-ug-101-l34-s07'
),
'execution-state',
'Explore notebook-like state',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_34_1_py$
state = {}

state["x"] = 5
print("after first step:", state)

state["y"] = state["x"] + 1
print("after second step:", state)

state["x"] = 20
print("after changing x:", state)
print("stored y is still:", state["y"])

$m07_ex_34_1_py$,
$m07_ex_34_1_r$
state <- list()

state$x <- 5
print(state)

state$y <- state$x + 1
print(state)

state$x <- 20
print(state)
print(state$y)

$m07_ex_34_1_r$,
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
   and m.module_key='M07'
   and l.lesson_number=34
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=34
   and s.section_key='ds-ug-101-l34-s12'
),
'restart-thinking',
'Compare hidden and fresh state',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_34_2_py$
x = 10

def cell_using_x():
    return x * 2

print(cell_using_x())

# Imagine restarting the kernel:
del x

try:
    print(cell_using_x())
except NameError as e:
    print(type(e).__name__)

$m07_ex_34_2_py$,
$m07_ex_34_2_r$
x <- 10

cell_using_x <- function() {
  x * 2
}

print(cell_using_x())

rm(x)

result <- tryCatch(
  cell_using_x(),
  error=function(e) class(e)[1]
)

print(result)

$m07_ex_34_2_r$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=35
   and s.section_key='ds-ug-101-l35-s07'
),
'inline-summary',
'Generate narrative values programmatically',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_35_1_py$
values = [4, 6, 8, 10]

mean_value = sum(values) / len(values)
sentence = f"The mean value is {mean_value:.1f}."

print(sentence)

$m07_ex_35_1_py$,
$m07_ex_35_1_r$
values <- c(4,6,8,10)

mean_value <- mean(values)
sentence <- sprintf("The mean value is %.1f.", mean_value)

print(sentence)

$m07_ex_35_1_r$,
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
   and m.module_key='M07'
   and l.lesson_number=35
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=35
   and s.section_key='ds-ug-101-l35-s12'
),
'parameter-report',
'Use parameters in a report calculation',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_35_2_py$
scores = [70, 82, 91, 64]
pass_mark = 70

passed = sum(score >= pass_mark for score in scores)

print("pass mark:", pass_mark)
print("passed:", passed)

$m07_ex_35_2_py$,
$m07_ex_35_2_r$
scores <- c(70,82,91,64)
pass_mark <- 70

passed <- sum(scores >= pass_mark)

print(paste("pass mark:", pass_mark))
print(paste("passed:", passed))

$m07_ex_35_2_r$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=36
   and s.section_key='ds-ug-101-l36-s07'
),
'summary-table',
'Build a programmatic summary',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_36_1_py$
import pandas as pd

df = pd.DataFrame({
    "group": ["A", "A", "B", "B"],
    "score": [70, 90, 60, 80]
})

summary = (
    df.groupby("group", as_index=False)
      .agg(
          n=("score", "size"),
          mean_score=("score", "mean")
      )
)

print(summary)

$m07_ex_36_1_py$,
$m07_ex_36_1_r$
df <- data.frame(
  group=c("A","A","B","B"),
  score=c(70,90,60,80)
)

summary <- aggregate(
  score ~ group,
  data=df,
  FUN=function(x) c(n=length(x), mean=mean(x))
)

print(summary)

$m07_ex_36_1_r$,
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
   and m.module_key='M07'
   and l.lesson_number=36
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=36
   and s.section_key='ds-ug-101-l36-s12'
),
'count-percentage',
'Calculate counts and percentages',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_36_2_py$
import pandas as pd

values = pd.Series(["A", "A", "B", "A", "C"])

counts = values.value_counts().sort_index()
percent = counts / counts.sum() * 100

result = pd.DataFrame({
    "count": counts,
    "percent": percent
})

print(result)

$m07_ex_36_2_py$,
$m07_ex_36_2_r$
values <- c("A","A","B","A","C")

counts <- table(values)
percent <- prop.table(counts) * 100

result <- data.frame(
  category=names(counts),
  count=as.vector(counts),
  percent=as.vector(percent)
)

print(result)

$m07_ex_36_2_r$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=37
   and s.section_key='ds-ug-101-l37-s07'
),
'graphic-data',
'Prepare and inspect plotting data',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_37_1_py$
import numpy as np

x = np.array([1, 2, 3, 4, 5])
y = np.array([2, 4, 5, 8, 10])

print("x range:", x.min(), x.max())
print("y range:", y.min(), y.max())
print("pairs:", list(zip(x, y)))

$m07_ex_37_1_py$,
$m07_ex_37_1_r$
x <- c(1,2,3,4,5)
y <- c(2,4,5,8,10)

print(range(x))
print(range(y))
print(data.frame(x=x, y=y))

$m07_ex_37_1_r$,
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
   and m.module_key='M07'
   and l.lesson_number=37
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=37
   and s.section_key='ds-ug-101-l37-s12'
),
'group-plot-summary',
'Compute values for a grouped graphic',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_37_2_py$
import pandas as pd

df = pd.DataFrame({
    "group": ["A","A","B","B"],
    "value": [4,8,10,14]
})

plot_data = (
    df.groupby("group", as_index=False)
      .agg(mean_value=("value", "mean"))
)

print(plot_data)

$m07_ex_37_2_py$,
$m07_ex_37_2_r$
df <- data.frame(
  group=c("A","A","B","B"),
  value=c(4,8,10,14)
)

plot_data <- aggregate(
  value ~ group,
  data=df,
  FUN=mean
)

names(plot_data)[2] <- "mean_value"

print(plot_data)

$m07_ex_37_2_r$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=38
   and s.section_key='ds-ug-101-l38-s07'
),
'stale-state',
'Demonstrate stale state',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_38_1_py$
x = 5
y = x * 2

print("initial y:", y)

x = 100

print("new x:", x)
print("stale y:", y)

y = x * 2
print("recomputed y:", y)

$m07_ex_38_1_py$,
$m07_ex_38_1_r$
x <- 5
y <- x * 2

print(y)

x <- 100

print(x)
print(y)

y <- x * 2
print(y)

$m07_ex_38_1_r$,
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
   and m.module_key='M07'
   and l.lesson_number=38
),
(
 select s.id
 from public.academic_lesson_sections s
 join public.academic_lessons l on l.id=s.lesson_id
 join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and m.module_key='M07'
   and l.lesson_number=38
   and s.section_key='ds-ug-101-l38-s12'
),
'reproducibility-check',
'Simulate a fresh-run checklist',
'Predict the state and output before execution. Run both language versions, then change one value, execution assumption or summary rule and explain whether the result remains reproducible.',
true,
true,
'python',
$m07_ex_38_2_py$
requirements = {
    "fresh_state": True,
    "relative_paths": True,
    "seed_recorded": True,
    "hidden_manual_steps": False
}

for name, value in requirements.items():
    print(name, "=>", value)

reproducible = (
    requirements["fresh_state"]
    and requirements["relative_paths"]
    and requirements["seed_recorded"]
    and not requirements["hidden_manual_steps"]
)

print("reproducible:", reproducible)

$m07_ex_38_2_py$,
$m07_ex_38_2_r$
requirements <- list(
  fresh_state=TRUE,
  relative_paths=TRUE,
  seed_recorded=TRUE,
  hidden_manual_steps=FALSE
)

print(requirements)

reproducible <- (
  requirements$fresh_state &&
  requirements$relative_paths &&
  requirements$seed_recorded &&
  !requirements$hidden_manual_steps
)

print(reproducible)

$m07_ex_38_2_r$,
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
    and m.module_key='M07';

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M07';

  select count(*) into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M07';

  if v_sections<>90 then
    raise exception 'DS M07 expected 90 sections, found %',v_sections;
  end if;

  if v_ti<>50 then
    raise exception 'DS M07 expected 50 TI records, found %',v_ti;
  end if;

  if v_exercises<>10 then
    raise exception 'DS M07 expected 10 coding exercises, found %',v_exercises;
  end if;

  if exists(
    select 1 from(
      select l.id,count(s.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M07'
      group by l.id
    ) q
    where q.n<>18
  ) then
    raise exception 'DS M07 section distribution must be 18 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(ti.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M07'
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'DS M07 TI distribution must be 10 per lesson.';
  end if;

  if exists(
    select 1 from(
      select l.id,count(e.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_code_exercises e on e.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M07'
      group by l.id
    ) q
    where q.n<>2
  ) then
    raise exception 'DS M07 exercise distribution must be 2 per lesson.';
  end if;

end;
$verify$;

commit;
