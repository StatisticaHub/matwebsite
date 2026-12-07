-- ============================================================
-- DS-UG-101
-- M01 · Computational Thinking & Programming Environments
-- Scholarly Teaching Pack v1
--
-- 5 lessons
-- 90 scholarly sections
-- 50 teaching-intelligence records
-- 10 live coding activities in module after install
--   (9 here + existing Lesson 2 runtime smoke exercise)
-- 5 teaching visuals
--
-- Lifecycle remains draft.
-- No approval or publication occurs here.
-- ============================================================

begin;

do $preflight$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
  v_existing_exercises integer;
begin

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M01';

  if v_lessons <> 5 then
    raise exception
      'DS M01 expected 5 lesson shells, found %',
      v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M01';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M01';

  select count(*)
  into v_existing_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M01';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'DS M01 requires empty scholarly shell. sections=%, TI=%',
      v_sections,
      v_ti;
  end if;

  if v_existing_exercises <> 1 then
    raise exception
      'DS M01 expected exactly the existing Lesson 2 smoke exercise, found % exercises',
      v_existing_exercises;
  end if;

end;
$preflight$;


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s01',
  'Programming as executable reasoning',
  'orientation',
  $ds_l1_s1$
A data-science program is a sequence of explicit operations that transforms inputs into outputs. Programming is therefore not merely writing syntax: it is expressing a computational argument precisely enough that a machine can execute it and another person can inspect it.

A strong programmer can explain what information exists before a step, what transformation is performed, and what state exists afterward.

![How Data Scientists Program visual](/academic/ds-ug-101/m01/program-execution-model.svg)
$ds_l1_s1$,
  'draft',
  10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s02',
  'From mathematical procedure to algorithm',
  'prerequisite_check',
  $ds_l1_s2$
Many familiar mathematical procedures already have an algorithmic structure. Computing a mean requires identifying observations, summing them, counting them and dividing. Programming makes those steps explicit.

The important transition is from knowing that a result exists to specifying a finite sequence of operations that produces it.
$ds_l1_s2$,
  'draft',
  20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s03',
  'What a program actually is',
  'theory',
  $ds_l1_s3$
A program is source code interpreted according to the rules of a programming language. The language defines valid syntax and semantics; the runtime determines how expressions are evaluated and how state changes.

Two visually similar statements may therefore behave differently in different languages because their semantic rules differ.
$ds_l1_s3$,
  'draft',
  30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s04',
  'Inputs, transformations and outputs',
  'theory',
  $ds_l1_s4$
A useful computational model separates inputs, transformations and outputs. Inputs can include values typed by a user, files, database records, function arguments or random numbers. Transformations manipulate those values. Outputs include printed text, returned objects, plots, tables and files.

This decomposition is a powerful debugging and reproducibility tool.
$ds_l1_s4$,
  'draft',
  40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s05',
  'Program state',
  'theory',
  $ds_l1_s5$
Program state is the collection of values and bindings that exist at a particular moment during execution. Assignment changes state. Function calls may create temporary local state. Mutable objects can change without changing their name.

Understanding state is essential because many programming errors arise when the programmer's mental model of current state differs from the actual state.
$ds_l1_s5$,
  'draft',
  50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s06',
  'Determinism and reproducibility',
  'theory',
  $ds_l1_s6$
A deterministic computation returns the same result when given the same inputs and environment. Data-science workflows may also depend on random numbers, package versions, operating systems, external files or remote services.

Reproducibility therefore requires more than saving code: relevant inputs, dependencies and configuration must also be controlled.
$ds_l1_s6$,
  'draft',
  60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s07',
  'Data analysis as a computational pipeline',
  'application',
  $ds_l1_s7$
A typical analytical workflow reads data, validates structure, transforms variables, computes summaries or models, and produces outputs. Each stage should be encoded explicitly enough that the complete pipeline can be rerun.

Manual spreadsheet edits inside an otherwise scripted analysis break this chain because they introduce undocumented transformations.
$ds_l1_s7$,
  'draft',
  70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s08',
  'Tracing a simple mean calculation',
  'worked_example',
  $ds_l1_s8$
Consider four observations: 2, 4, 6 and 8. A computational trace is: create the sequence; compute its length; compute its sum; divide the sum by the length; expose the result.

The answer 5 matters less here than the explicit sequence of state transitions that makes the computation inspectable.
$ds_l1_s8$,
  'draft',
  80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s09',
  'Abstraction and decomposition',
  'theory',
  $ds_l1_s9$
Large computational tasks become manageable when decomposed into smaller operations with clear responsibilities. Later in the course these operations become functions, modules and reusable workflow components.

Good decomposition reduces cognitive load and allows each step to be tested independently.
$ds_l1_s9$,
  'draft',
  90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s10',
  'Programming is not memorising commands',
  'misconception',
  $ds_l1_s10$
Beginners often assume progress means remembering more functions. In practice, strong programmers routinely consult documentation. The durable skill is recognising the computational structure of a problem and knowing how to verify the behaviour of tools.

Syntax lookup is normal; unexamined copying is not.
$ds_l1_s10$,
  'draft',
  100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s11',
  'Correctness has several levels',
  'theory',
  $ds_l1_s11$
Code can be syntactically valid yet scientifically wrong. It can also produce the expected numerical answer for one dataset while failing on missing values, unusual types or different sample sizes.

Programming correctness therefore includes syntactic correctness, runtime correctness, logical correctness and domain correctness.
$ds_l1_s11$,
  'draft',
  110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s12',
  'Scientific meaning must survive computation',
  'application',
  $ds_l1_s12$
When data are transformed, the unit of analysis and meaning of variables must remain clear. A grouped mean, for example, changes the observational unit from individual rows to groups.

A technically valid computation can still destroy scientific meaning if aggregation, filtering or recoding is misunderstood.
$ds_l1_s12$,
  'draft',
  120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s13',
  'A reproducibility failure',
  'worked_example',
  $ds_l1_s13$
Suppose a dataset is manually filtered in a spreadsheet and then analysed in Python. The analysis script cannot regenerate the filtered dataset from the original source.

A reproducible solution places the filtering rule in code and retains the original data unchanged.
$ds_l1_s13$,
  'draft',
  130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s14',
  'Readable code as communication',
  'theory',
  $ds_l1_s14$
Code is read far more often than it is written. Naming, formatting and decomposition communicate assumptions to future readers, including the original author.

Readable code is not cosmetic: it supports review, debugging and scientific audit.
$ds_l1_s14$,
  'draft',
  140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s15',
  'Computational thinking beyond one language',
  'application',
  $ds_l1_s15$
Python and R differ in syntax, object systems and conventions, but core ideas recur: values, expressions, state, control flow, functions, data structures and errors.

Learning these underlying ideas makes it easier to transfer knowledge between languages.
$ds_l1_s15$,
  'draft',
  150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s16',
  'Interactive execution and feedback',
  'theory',
  $ds_l1_s16$
Programming provides rapid feedback. A learner can propose an expression, execute it, inspect the result and revise the hypothesis. This short feedback loop is valuable when used deliberately.

Random trial-and-error, by contrast, can obscure causal understanding.
$ds_l1_s16$,
  'draft',
  160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s17',
  'A successful run is not proof of correctness',
  'misconception',
  $ds_l1_s17$
One successful execution demonstrates only that the program completed for that particular state and input. Testing requires intentionally checking multiple cases, including boundaries and failures.

Later modules formalise this idea through assertions and unit tests.
$ds_l1_s17$,
  'draft',
  170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'ds-ug-101-l01-s18',
  'Lesson synthesis',
  'application',
  $ds_l1_s18$
Programming for data science is best understood as disciplined executable reasoning. The core questions are: what is the input, what state exists now, what operation occurs next, what output is produced, and could another person reproduce the computation?

These questions will recur throughout every module of the course.
$ds_l1_s18$,
  'draft',
  180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s01',
  'Two languages, shared computational ideas',
  'orientation',
  $ds_l2_s1$
Python and R are both high-level interpreted languages widely used in data science. Their syntax differs, but both provide interactive execution, scripts, functions, package ecosystems and rich data-analysis libraries.

This course uses both so that learners separate transferable programming ideas from language-specific conventions.

![Python & R: Consoles, Scripts and Execution visual](/academic/ds-ug-101/m01/console-script-notebook.svg)
$ds_l2_s1$,
  'draft',
  10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s02',
  'Expression evaluation',
  'prerequisite_check',
  $ds_l2_s2$
Before comparing environments, verify the basic execution model: source text is parsed, evaluated under language rules, and may return a value or modify state.

The console makes this process visible because each submitted expression produces immediate feedback.
$ds_l2_s2$,
  'draft',
  20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s03',
  'The interactive console',
  'theory',
  $ds_l2_s3$
A console or REPL supports read-evaluate-print interaction. It is ideal for checking syntax, probing an object, testing a small operation or exploring a new library.

Its weakness is persistence: an important sequence of commands can disappear into history or become impossible to reconstruct.
$ds_l2_s3$,
  'draft',
  30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s04',
  'Scripts as persistent source',
  'theory',
  $ds_l2_s4$
A script stores source code in a file and can be rerun from the beginning. Scripts provide an explicit computational record that can be reviewed, version controlled and automated.

A central habit in this course is moving successful exploratory work into persistent source.
$ds_l2_s4$,
  'draft',
  40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s05',
  'Notebook execution',
  'theory',
  $ds_l2_s5$
Notebooks combine executable cells with narrative and rich output. They are useful for explanation and exploratory analysis, but execution order can diverge from visual order.

A notebook that works only because cells were run in an undocumented sequence is not reproducible.
$ds_l2_s5$,
  'draft',
  50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s06',
  'Python execution conventions',
  'theory',
  $ds_l2_s6$
Python commonly uses `.py` scripts and interactive interpreters or Jupyter kernels. Blocks are defined by indentation, assignment uses `=`, and functions such as `print()` create visible output.

The last expression in some interactive environments may also be displayed without an explicit print call.
$ds_l2_s6$,
  'draft',
  60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s07',
  'R execution conventions',
  'theory',
  $ds_l2_s7$
R commonly uses `.R` scripts, the R console and R Markdown or Quarto documents. Assignment often uses `<-`, although `=` is legal in many contexts. Vectorised operations are central to idiomatic R.

Printed output and returned values should still be distinguished conceptually.
$ds_l2_s7$,
  'draft',
  70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s08',
  'Equivalent arithmetic in Python and R',
  'worked_example',
  $ds_l2_s8$
The expressions `2 + 3 * 4` in Python and R evaluate according to conventional operator precedence and return 14.

The important observation is not that both languages agree here, but that each parser constructs an expression whose operations are evaluated in a defined order.
$ds_l2_s8$,
  'draft',
  80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s09',
  'Choosing an execution environment',
  'application',
  $ds_l2_s9$
Use a console for a tiny experiment, a script for a durable sequence of operations, and a notebook when code must be interleaved with narrative or rich output.

The choice should follow the computational purpose rather than personal habit.
$ds_l2_s9$,
  'draft',
  90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s10',
  'Console history is not a workflow',
  'misconception',
  $ds_l2_s10$
A sequence that exists only in console history cannot reliably serve as the canonical analytical method. Commands may have been omitted, rerun or executed under hidden state.

Persistent source should become the authoritative representation.
$ds_l2_s10$,
  'draft',
  100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s11',
  'Working directory and environment state',
  'theory',
  $ds_l2_s11$
Execution occurs within an environment that includes variables, loaded packages, working directory and process-level configuration. Two identical scripts can behave differently when those surrounding conditions differ.

This is why environment management becomes part of reproducibility.
$ds_l2_s11$,
  'draft',
  110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s12',
  'Fresh-session reasoning',
  'worked_example',
  $ds_l2_s12$
Suppose a script uses an object called `df` but never creates it. It may appear to work in an interactive session where `df` already exists, then fail in a fresh session.

A robust script explicitly creates or imports every required object.
$ds_l2_s12$,
  'draft',
  120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s13',
  'Running equivalent code in both languages',
  'application',
  $ds_l2_s13$
Executing the same conceptual task in Python and R exposes differences in syntax while reinforcing shared structure: construct data, apply an operation, bind the result, inspect output.

Cross-language comparison is most useful when focused on semantics rather than symbol substitution.
$ds_l2_s13$,
  'draft',
  130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s14',
  'Standard output and returned values',
  'theory',
  $ds_l2_s14$
Printed output is a side effect directed to an output stream. A returned value is a computational object that can be stored or used by another expression.

Confusing these ideas becomes problematic when writing functions.
$ds_l2_s14$,
  'draft',
  140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s15',
  'Errors belong to the execution model',
  'theory',
  $ds_l2_s15$
Syntax errors occur before a valid expression can execute. Runtime errors occur during evaluation. Warnings report suspicious conditions without necessarily halting execution.

The environment reports evidence; debugging begins by reading that evidence.
$ds_l2_s15$,
  'draft',
  150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s16',
  'Notebooks do not automatically guarantee reproducibility',
  'misconception',
  $ds_l2_s16$
A notebook may contain stale output from earlier code or rely on hidden state. Reproducibility requires that restarting the kernel and running the document in order regenerates the result.
$ds_l2_s16$,
  'draft',
  160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s17',
  'From exploration to durable code',
  'application',
  $ds_l2_s17$
A practical workflow is: investigate interactively, understand the operation, move the durable version into a script or reproducible document, then rerun from a clean state.

This preserves the speed of exploration without sacrificing traceability.
$ds_l2_s17$,
  'draft',
  170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'ds-ug-101-l02-s18',
  'Lesson synthesis',
  'application',
  $ds_l2_s18$
Console, script and notebook are execution interfaces rather than different kinds of programming logic. Skilled use means choosing the interface deliberately and understanding how state, persistence and execution order affect the result.
$ds_l2_s18$,
  'draft',
  180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s01',
  'Expressions create computational meaning',
  'orientation',
  $ds_l3_s1$
An expression is code that can be evaluated to produce a value. Literals, names, operators and function calls can all participate in expressions.

Understanding expression evaluation is the foundation for predicting program behaviour.

![Expressions, Variables & Assignment visual](/academic/ds-ug-101/m01/names-objects-state.svg)
$ds_l3_s1$,
  'draft',
  10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s02',
  'Arithmetic and precedence',
  'prerequisite_check',
  $ds_l3_s2$
Programming languages define operator precedence so that expressions such as `2 + 3 * 4` have an unambiguous interpretation. Parentheses should be used when they improve clarity even when precedence already determines the result.
$ds_l3_s2$,
  'draft',
  20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s03',
  'Literals and values',
  'theory',
  $ds_l3_s3$
A literal writes a value directly in source code: numbers, strings and logical values are common examples. The same conceptual value may have different literal syntax across Python and R.
$ds_l3_s3$,
  'draft',
  30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s04',
  'Names and bindings',
  'theory',
  $ds_l3_s4$
A variable name is an identifier bound to a value or object in program state. The name is not the value itself; it is a way of referring to that value.
$ds_l3_s4$,
  'draft',
  40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s05',
  'Assignment changes state',
  'theory',
  $ds_l3_s5$
Assignment evaluates the right-hand expression and binds the resulting value to a name. In Python, `x = 12` binds `x` to 12. In R, `x <- 12` conventionally performs the analogous operation.
$ds_l3_s5$,
  'draft',
  50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s06',
  'Assignment is not mathematical equality',
  'misconception',
  $ds_l3_s6$
The statement `x = x + 1` is impossible as an algebraic equality but meaningful as assignment: evaluate the old value of `x`, add one, then bind the new result back to `x`.

Programming state evolves through time; algebraic equations describe simultaneous relationships.
$ds_l3_s6$,
  'draft',
  60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s07',
  'Evaluation order',
  'theory',
  $ds_l3_s7$
Complex expressions are evaluated according to syntax and operator rules. Function arguments must themselves be evaluated before the call can use their resulting values, subject to language-specific evaluation semantics.
$ds_l3_s7$,
  'draft',
  70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s08',
  'Tracing sequential assignment',
  'worked_example',
  $ds_l3_s8$
Start with `x = 4`; then compute `y = x * 3`; then change `x = 10`. The stored `y` remains 12 because its value was computed when `x` was 4.

Tracing statement order prevents the mistaken assumption that `y` automatically tracks future changes to `x`.
$ds_l3_s8$,
  'draft',
  80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s09',
  'Derived variables in data science',
  'application',
  $ds_l3_s9$
Analytical workflows frequently create derived values such as body-mass index, log-transformed measurements, rates or standardized scores. Each derived variable should have a clear definition and provenance.
$ds_l3_s9$,
  'draft',
  90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s10',
  'Naming conventions',
  'theory',
  $ds_l3_s10$
Names should communicate meaning and follow language rules. `mean_age` is generally more useful than `x1` when the object genuinely represents mean age.

Names should not falsely imply meaning that the computation does not support.
$ds_l3_s10$,
  'draft',
  100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s11',
  'Reassignment and overwriting',
  'theory',
  $ds_l3_s11$
Reusing a name replaces its binding. This is sometimes convenient but can erase an intermediate value that would have been useful for interpretation or debugging.
$ds_l3_s11$,
  'draft',
  110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s12',
  'More variables are not always clearer',
  'misconception',
  $ds_l3_s12$
Creating a name for every trivial subexpression can make code noisy. Good naming introduces abstractions at meaningful conceptual boundaries.
$ds_l3_s12$,
  'draft',
  120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s13',
  'Unit conversion',
  'worked_example',
  $ds_l3_s13$
If `height_cm = 175`, then `height_m = height_cm / 100` encodes a unit conversion explicitly. A descriptive name preserves information that the raw number 1.75 does not carry by itself.
$ds_l3_s13$,
  'draft',
  130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s14',
  'Intermediate state for debugging',
  'application',
  $ds_l3_s14$
Intermediate variables can expose stages of a calculation. When a final result is wrong, inspecting each stage can identify the earliest point where actual state diverges from expectation.
$ds_l3_s14$,
  'draft',
  140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s15',
  'Augmented assignment',
  'theory',
  $ds_l3_s15$
Languages often provide shorthand such as Python's `x += 1`. Shorthand is useful only when the learner already understands the equivalent state transition.
$ds_l3_s15$,
  'draft',
  150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s16',
  'Expressions with function calls',
  'theory',
  $ds_l3_s16$
A function call such as `len(values)` or `mean(values)` is itself an expression. Its returned value can be embedded in a larger expression or assigned to a name.
$ds_l3_s16$,
  'draft',
  160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s17',
  'Cross-language translation',
  'application',
  $ds_l3_s17$
Python and R may use different operators or function names, but the semantic questions remain: what expression is evaluated, what value is produced, and where is that value stored?
$ds_l3_s17$,
  'draft',
  170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'ds-ug-101-l03-s18',
  'Lesson synthesis',
  'application',
  $ds_l3_s18$
Expressions produce values; names refer to values; assignment changes bindings; statement order changes state. These four ideas form the core mental model for later control flow and functions.
$ds_l3_s18$,
  'draft',
  180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s01',
  'Values have types',
  'orientation',
  $ds_l4_s1$
A type determines how a programming language represents a value and which operations are meaningful. Numeric addition, string concatenation and logical comparison are different operations even when their syntax appears related.

![Types, Objects & Computational State visual](/academic/ds-ug-101/m01/type-coercion-map.svg)
$ds_l4_s1$,
  'draft',
  10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s02',
  'Inspect before assuming',
  'prerequisite_check',
  $ds_l4_s2$
A reliable debugging habit is to inspect an object's type and value before reasoning from appearance. Values read from files often have unexpected types.
$ds_l4_s2$,
  'draft',
  20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s03',
  'Numeric types',
  'theory',
  $ds_l4_s3$
Python distinguishes integers and floating-point numbers. R's default numeric literals are typically double precision unless explicitly created as integers.

The implementation detail matters when precision, memory or type checking becomes important.
$ds_l4_s3$,
  'draft',
  30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s04',
  'Logical values',
  'theory',
  $ds_l4_s4$
Boolean or logical values represent truth conditions. Python uses `True` and `False`; R uses `TRUE` and `FALSE`.

Logical values later control conditional execution and filtering.
$ds_l4_s4$,
  'draft',
  40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s05',
  'Text values',
  'theory',
  $ds_l4_s5$
Strings represent text. Quoting conventions, escaping and encoding determine how characters are represented and interpreted.
$ds_l4_s5$,
  'draft',
  50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s06',
  'Missing and null-like values',
  'theory',
  $ds_l4_s6$
Python commonly uses `None` for absence of an object and NumPy/pandas introduce additional missing-value representations. R uses `NA` for missing values and also has `NULL` with different semantics.

These values must not be treated as interchangeable.
$ds_l4_s6$,
  'draft',
  60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s07',
  'Objects and identity',
  'theory',
  $ds_l4_s7$
Programming languages operate on objects that have type, value and sometimes identity. Names bind to objects; multiple names may refer to the same mutable object.
$ds_l4_s7$,
  'draft',
  70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s08',
  'Aliasing a mutable object',
  'worked_example',
  $ds_l4_s8$
In Python, if `a = [1,2]` and `b = a`, both names refer to the same list. Mutating through `b` also changes what is observed through `a`.

This is fundamentally different from merely copying an independent scalar value.
$ds_l4_s8$,
  'draft',
  80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s09',
  'Mutability',
  'theory',
  $ds_l4_s9$
Mutable objects can change internally after creation; immutable objects cannot. Mutation affects reasoning because program state may change without rebinding the variable name.
$ds_l4_s9$,
  'draft',
  90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s10',
  'Type coercion',
  'theory',
  $ds_l4_s10$
Coercion converts a value from one type to another. Conversion may be explicit, such as `float('3.5')`, or implicit under language-specific rules.

Implicit coercion is convenient but can obscure meaning.
$ds_l4_s10$,
  'draft',
  100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s11',
  'A value that looks numeric may be text',
  'misconception',
  $ds_l4_s11$
The string `'12'` visually resembles the number 12 but has different semantics. Adding numbers and concatenating strings are different operations.
$ds_l4_s11$,
  'draft',
  110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s12',
  'Safe numeric conversion',
  'worked_example',
  $ds_l4_s12$
Suppose an imported field contains `'19.4'`. Converting it to a numeric type makes arithmetic meaningful, but conversion should be validated because values such as `'unknown'` cannot be interpreted as ordinary numbers.
$ds_l4_s12$,
  'draft',
  120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s13',
  'Data types encode analytical assumptions',
  'application',
  $ds_l4_s13$
A variable representing treatment group, measurement value or identifier should have a type compatible with its meaning. Incorrect types can silently change sorting, aggregation or modelling behaviour.
$ds_l4_s13$,
  'draft',
  130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s14',
  'Floating-point approximation',
  'theory',
  $ds_l4_s14$
Many decimal fractions cannot be represented exactly in binary floating point. Therefore computations such as `0.1 + 0.2` may not equal the exact decimal representation expected by a beginner.

Numerical comparison sometimes requires tolerance rather than exact equality.
$ds_l4_s14$,
  'draft',
  140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s15',
  'Type conversion does not create meaning',
  'misconception',
  $ds_l4_s15$
Converting an identifier such as `'00123'` to integer 123 may destroy meaningful leading zeros. A technically successful conversion can still be conceptually wrong.
$ds_l4_s15$,
  'draft',
  150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s16',
  'State inspection as a debugging method',
  'application',
  $ds_l4_s16$
Inspecting type, shape, length and representative values is often the fastest way to test whether program state matches expectations.
$ds_l4_s16$,
  'draft',
  160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s17',
  'Python and R type systems differ',
  'theory',
  $ds_l4_s17$
The languages share broad categories but differ in details such as vector homogeneity, scalar treatment, missing values and implicit coercion. Cross-language fluency requires learning semantics rather than assuming perfect equivalence.
$ds_l4_s17$,
  'draft',
  170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'ds-ug-101-l04-s18',
  'Lesson synthesis',
  'application',
  $ds_l4_s18$
Types constrain operations; objects carry values and behaviour; names bind to objects; mutation and coercion change state in ways that must be understood explicitly.
$ds_l4_s18$,
  'draft',
  180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s01',
  'Errors are evidence',
  'orientation',
  $ds_l5_s1$
An error message is information about the point where program execution could no longer continue under the language's rules. Effective debugging begins by reading the message rather than immediately editing random lines.

![Reading Errors & Debugging Fundamentals visual](/academic/ds-ug-101/m01/debugging-loop.svg)
$ds_l5_s1$,
  'draft',
  10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s02',
  'Separate expectation from observation',
  'prerequisite_check',
  $ds_l5_s2$
Before debugging, state what you expected the code to do and what actually happened. Without this distinction, debugging becomes uncontrolled experimentation.
$ds_l5_s2$,
  'draft',
  20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s03',
  'Syntax errors',
  'theory',
  $ds_l5_s3$
A syntax error means the source cannot be parsed as a valid program. Common causes include unmatched delimiters, malformed indentation and incomplete expressions.
$ds_l5_s3$,
  'draft',
  30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s04',
  'Runtime errors',
  'theory',
  $ds_l5_s4$
Runtime errors occur after valid code begins executing. Examples include referencing an undefined name, indexing beyond valid bounds or applying an unsupported operation to a type.
$ds_l5_s4$,
  'draft',
  40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s05',
  'Warnings',
  'theory',
  $ds_l5_s5$
Warnings report conditions that may be suspicious but do not necessarily stop execution. Ignoring warnings by default is dangerous because they can signal coercion, numerical problems or deprecated behaviour.
$ds_l5_s5$,
  'draft',
  50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s06',
  'Tracebacks and call stacks',
  'theory',
  $ds_l5_s6$
A traceback records the chain of calls leading to an error. The most useful first step is usually to identify the failing operation and the values involved there.
$ds_l5_s6$,
  'draft',
  60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s07',
  'Undefined name',
  'worked_example',
  $ds_l5_s7$
If Python reports `NameError` for `total`, ask where `total` should have been created, whether the relevant assignment executed, and whether the spelling matches exactly.

The error is not an instruction to define an arbitrary placeholder.
$ds_l5_s7$,
  'draft',
  70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s08',
  'Type mismatch',
  'worked_example',
  $ds_l5_s8$
Attempting to add a number and incompatible text reveals a mismatch between actual and expected types. The correct fix depends on meaning: convert the text if it represents a number, or change the operation if concatenation was intended.
$ds_l5_s8$,
  'draft',
  80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s09',
  'Minimal reproducible examples',
  'theory',
  $ds_l5_s9$
Reducing failing code to the smallest example that still produces the problem isolates causal structure. Removing unrelated steps helps distinguish the true cause from surrounding complexity.
$ds_l5_s9$,
  'draft',
  90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s10',
  'Hypothesis-driven debugging',
  'theory',
  $ds_l5_s10$
A debugging change should test a hypothesis. If you suspect an object is text, inspect its type. If you suspect a branch did not execute, inspect the condition.

Each test should produce information.
$ds_l5_s10$,
  'draft',
  100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s11',
  'Print and inspect strategically',
  'application',
  $ds_l5_s11$
Temporary inspection statements can reveal state at critical points. The goal is not to flood the console, but to check values that discriminate between competing hypotheses.
$ds_l5_s11$,
  'draft',
  110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s12',
  'Changing several things at once slows debugging',
  'misconception',
  $ds_l5_s12$
Multiple simultaneous edits make it impossible to know which change affected the outcome. Controlled debugging changes one relevant factor at a time.
$ds_l5_s12$,
  'draft',
  120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s13',
  'Errors close to the cause',
  'theory',
  $ds_l5_s13$
The line where an error appears is not always the line where the underlying bad state originated. A malformed value may have been created much earlier and only fail when later code uses it.
$ds_l5_s13$,
  'draft',
  130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s14',
  'Fresh-session debugging',
  'application',
  $ds_l5_s14$
Restarting the runtime removes hidden state. If code works only after previous interactive commands, that is evidence that required setup is missing from the reproducible source.
$ds_l5_s14$,
  'draft',
  140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s15',
  'Boundary-case thinking',
  'worked_example',
  $ds_l5_s15$
Code that works for a list of four values may fail for an empty list. Testing empty, single-element and unusual inputs reveals assumptions that ordinary examples do not expose.
$ds_l5_s15$,
  'draft',
  150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s16',
  'Read documentation after localising the issue',
  'theory',
  $ds_l5_s16$
Documentation is most useful after the failing concept has been identified. Searching a complete error message without understanding local state often produces irrelevant fixes.
$ds_l5_s16$,
  'draft',
  160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s17',
  'Successful suppression is not a fix',
  'misconception',
  $ds_l5_s17$
Catching every exception or suppressing every warning can hide evidence while leaving incorrect behaviour intact. Handle only failures whose meaning and recovery strategy are understood.
$ds_l5_s17$,
  'draft',
  170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'ds-ug-101-l05-s18',
  'Lesson synthesis',
  'application',
  $ds_l5_s18$
A disciplined debugging loop is: read the evidence, locate the failing operation, inspect relevant state, form a hypothesis, test one change, and rerun. This turns debugging from guessing into reasoning.
$ds_l5_s18$,
  'draft',
  180
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'teaching_strategy',
  'M01 · L1 · Teaching progression',
  $ds_l1_ti1$
Teach program execution, state, reproducibility and computational reasoning from observable execution before introducing terminology. Require learners to predict state before running code.
$ds_l1_ti1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'explanation_variant',
  'M01 · L1 · Alternative explanation',
  $ds_l1_ti2$
Explain program execution, state, reproducibility and computational reasoning using both a conceptual model and a short executable example. Ask the learner to narrate what changes after each statement.
$ds_l1_ti2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'misconception',
  'M01 · L1 · Misconception diagnostic',
  $ds_l1_ti3$
Watch for learners who can reproduce syntax but cannot explain the underlying state transition in program execution, state, reproducibility and computational reasoning.
$ds_l1_ti3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'diagnostic_question',
  'M01 · L1 · Diagnostic question',
  $ds_l1_ti4$
Ask the learner to predict the next value or error before execution, then compare the prediction with the runtime result.
$ds_l1_ti4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'intervention_strategy',
  'M01 · L1 · Intervention strategy',
  $ds_l1_ti5$
If the learner is guessing, reduce the program to one expression or one state change and rebuild the reasoning step by step.
$ds_l1_ti5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'socratic_sequence',
  'M01 · L1 · Socratic sequence',
  $ds_l1_ti6$
Use a sequence of questions: What exists now? What expression executes next? What value is produced? What state changes? What evidence confirms that?
$ds_l1_ti6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'example_ladder',
  'M01 · L1 · Example ladder',
  $ds_l1_ti7$
Progress from a literal example, to a named variable, to a multi-step transformation, then to a deliberately broken example involving program execution, state, reproducibility and computational reasoning.
$ds_l1_ti7$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  70
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'diagnostic_question',
  'M01 · L1 · Execution diagnostic',
  $ds_l1_ti8$
Have the learner run one Python example and one R example, then explain which differences are syntactic and which are semantic.
$ds_l1_ti8$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  80
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'teaching_strategy',
  'M01 · L1 · Live-console protocol',
  $ds_l1_ti9$
Use the live console only after prediction. The console is a reasoning instrument, not a substitute for forming a hypothesis.
$ds_l1_ti9$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  90
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  'mastery_criterion',
  'M01 · L1 · Mastery criterion',
  $ds_l1_ti10$
Mastery requires the learner to explain program execution, state, reproducibility and computational reasoning, predict simple execution without running it, execute equivalent examples in Python and R, and diagnose one deliberately incorrect program.
$ds_l1_ti10$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  100
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'teaching_strategy',
  'M01 · L2 · Teaching progression',
  $ds_l2_ti1$
Teach console, script and notebook execution across Python and R from observable execution before introducing terminology. Require learners to predict state before running code.
$ds_l2_ti1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'explanation_variant',
  'M01 · L2 · Alternative explanation',
  $ds_l2_ti2$
Explain console, script and notebook execution across Python and R using both a conceptual model and a short executable example. Ask the learner to narrate what changes after each statement.
$ds_l2_ti2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'misconception',
  'M01 · L2 · Misconception diagnostic',
  $ds_l2_ti3$
Watch for learners who can reproduce syntax but cannot explain the underlying state transition in console, script and notebook execution across Python and R.
$ds_l2_ti3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'diagnostic_question',
  'M01 · L2 · Diagnostic question',
  $ds_l2_ti4$
Ask the learner to predict the next value or error before execution, then compare the prediction with the runtime result.
$ds_l2_ti4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'intervention_strategy',
  'M01 · L2 · Intervention strategy',
  $ds_l2_ti5$
If the learner is guessing, reduce the program to one expression or one state change and rebuild the reasoning step by step.
$ds_l2_ti5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'socratic_sequence',
  'M01 · L2 · Socratic sequence',
  $ds_l2_ti6$
Use a sequence of questions: What exists now? What expression executes next? What value is produced? What state changes? What evidence confirms that?
$ds_l2_ti6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'example_ladder',
  'M01 · L2 · Example ladder',
  $ds_l2_ti7$
Progress from a literal example, to a named variable, to a multi-step transformation, then to a deliberately broken example involving console, script and notebook execution across Python and R.
$ds_l2_ti7$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  70
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'diagnostic_question',
  'M01 · L2 · Execution diagnostic',
  $ds_l2_ti8$
Have the learner run one Python example and one R example, then explain which differences are syntactic and which are semantic.
$ds_l2_ti8$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  80
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'teaching_strategy',
  'M01 · L2 · Live-console protocol',
  $ds_l2_ti9$
Use the live console only after prediction. The console is a reasoning instrument, not a substitute for forming a hypothesis.
$ds_l2_ti9$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  90
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  'mastery_criterion',
  'M01 · L2 · Mastery criterion',
  $ds_l2_ti10$
Mastery requires the learner to explain console, script and notebook execution across Python and R, predict simple execution without running it, execute equivalent examples in Python and R, and diagnose one deliberately incorrect program.
$ds_l2_ti10$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  100
);


insert into public.academic_teaching_intelligence
(
  lesson_id,intelligence_type,title,body,intended_for,
  learner_level,rigor_level,lifecycle_status,sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'teaching_strategy',
  'M01 · L3 · Teaching progression',
  $ds_l3_ti1$
Teach expressions, names, assignment and sequential state from observable execution before introducing terminology. Require learners to predict state before running code.
$ds_l3_ti1$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'explanation_variant',
  'M01 · L3 · Alternative explanation',
  $ds_l3_ti2$
Explain expressions, names, assignment and sequential state using both a conceptual model and a short executable example. Ask the learner to narrate what changes after each statement.
$ds_l3_ti2$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'misconception',
  'M01 · L3 · Misconception diagnostic',
  $ds_l3_ti3$
Watch for learners who can reproduce syntax but cannot explain the underlying state transition in expressions, names, assignment and sequential state.
$ds_l3_ti3$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'diagnostic_question',
  'M01 · L3 · Diagnostic question',
  $ds_l3_ti4$
Ask the learner to predict the next value or error before execution, then compare the prediction with the runtime result.
$ds_l3_ti4$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'intervention_strategy',
  'M01 · L3 · Intervention strategy',
  $ds_l3_ti5$
If the learner is guessing, reduce the program to one expression or one state change and rebuild the reasoning step by step.
$ds_l3_ti5$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'socratic_sequence',
  'M01 · L3 · Socratic sequence',
  $ds_l3_ti6$
Use a sequence of questions: What exists now? What expression executes next? What value is produced? What state changes? What evidence confirms that?
$ds_l3_ti6$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'example_ladder',
  'M01 · L3 · Example ladder',
  $ds_l3_ti7$
Progress from a literal example, to a named variable, to a multi-step transformation, then to a deliberately broken example involving expressions, names, assignment and sequential state.
$ds_l3_ti7$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'diagnostic_question',
  'M01 · L3 · Execution diagnostic',
  $ds_l3_ti8$
Have the learner run one Python example and one R example, then explain which differences are syntactic and which are semantic.
$ds_l3_ti8$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'teaching_strategy',
  'M01 · L3 · Live-console protocol',
  $ds_l3_ti9$
Use the live console only after prediction. The console is a reasoning instrument, not a substitute for forming a hypothesis.
$ds_l3_ti9$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  'mastery_criterion',
  'M01 · L3 · Mastery criterion',
  $ds_l3_ti10$
Mastery requires the learner to explain expressions, names, assignment and sequential state, predict simple execution without running it, execute equivalent examples in Python and R, and diagnose one deliberately incorrect program.
$ds_l3_ti10$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'teaching_strategy',
  'M01 · L4 · Teaching progression',
  $ds_l4_ti1$
Teach types, objects, coercion, mutability and state inspection from observable execution before introducing terminology. Require learners to predict state before running code.
$ds_l4_ti1$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'explanation_variant',
  'M01 · L4 · Alternative explanation',
  $ds_l4_ti2$
Explain types, objects, coercion, mutability and state inspection using both a conceptual model and a short executable example. Ask the learner to narrate what changes after each statement.
$ds_l4_ti2$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'misconception',
  'M01 · L4 · Misconception diagnostic',
  $ds_l4_ti3$
Watch for learners who can reproduce syntax but cannot explain the underlying state transition in types, objects, coercion, mutability and state inspection.
$ds_l4_ti3$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'diagnostic_question',
  'M01 · L4 · Diagnostic question',
  $ds_l4_ti4$
Ask the learner to predict the next value or error before execution, then compare the prediction with the runtime result.
$ds_l4_ti4$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'intervention_strategy',
  'M01 · L4 · Intervention strategy',
  $ds_l4_ti5$
If the learner is guessing, reduce the program to one expression or one state change and rebuild the reasoning step by step.
$ds_l4_ti5$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'socratic_sequence',
  'M01 · L4 · Socratic sequence',
  $ds_l4_ti6$
Use a sequence of questions: What exists now? What expression executes next? What value is produced? What state changes? What evidence confirms that?
$ds_l4_ti6$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'example_ladder',
  'M01 · L4 · Example ladder',
  $ds_l4_ti7$
Progress from a literal example, to a named variable, to a multi-step transformation, then to a deliberately broken example involving types, objects, coercion, mutability and state inspection.
$ds_l4_ti7$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'diagnostic_question',
  'M01 · L4 · Execution diagnostic',
  $ds_l4_ti8$
Have the learner run one Python example and one R example, then explain which differences are syntactic and which are semantic.
$ds_l4_ti8$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'teaching_strategy',
  'M01 · L4 · Live-console protocol',
  $ds_l4_ti9$
Use the live console only after prediction. The console is a reasoning instrument, not a substitute for forming a hypothesis.
$ds_l4_ti9$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  'mastery_criterion',
  'M01 · L4 · Mastery criterion',
  $ds_l4_ti10$
Mastery requires the learner to explain types, objects, coercion, mutability and state inspection, predict simple execution without running it, execute equivalent examples in Python and R, and diagnose one deliberately incorrect program.
$ds_l4_ti10$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'teaching_strategy',
  'M01 · L5 · Teaching progression',
  $ds_l5_ti1$
Teach error evidence, tracebacks and hypothesis-driven debugging from observable execution before introducing terminology. Require learners to predict state before running code.
$ds_l5_ti1$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'explanation_variant',
  'M01 · L5 · Alternative explanation',
  $ds_l5_ti2$
Explain error evidence, tracebacks and hypothesis-driven debugging using both a conceptual model and a short executable example. Ask the learner to narrate what changes after each statement.
$ds_l5_ti2$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'misconception',
  'M01 · L5 · Misconception diagnostic',
  $ds_l5_ti3$
Watch for learners who can reproduce syntax but cannot explain the underlying state transition in error evidence, tracebacks and hypothesis-driven debugging.
$ds_l5_ti3$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'diagnostic_question',
  'M01 · L5 · Diagnostic question',
  $ds_l5_ti4$
Ask the learner to predict the next value or error before execution, then compare the prediction with the runtime result.
$ds_l5_ti4$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'intervention_strategy',
  'M01 · L5 · Intervention strategy',
  $ds_l5_ti5$
If the learner is guessing, reduce the program to one expression or one state change and rebuild the reasoning step by step.
$ds_l5_ti5$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'socratic_sequence',
  'M01 · L5 · Socratic sequence',
  $ds_l5_ti6$
Use a sequence of questions: What exists now? What expression executes next? What value is produced? What state changes? What evidence confirms that?
$ds_l5_ti6$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'example_ladder',
  'M01 · L5 · Example ladder',
  $ds_l5_ti7$
Progress from a literal example, to a named variable, to a multi-step transformation, then to a deliberately broken example involving error evidence, tracebacks and hypothesis-driven debugging.
$ds_l5_ti7$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'diagnostic_question',
  'M01 · L5 · Execution diagnostic',
  $ds_l5_ti8$
Have the learner run one Python example and one R example, then explain which differences are syntactic and which are semantic.
$ds_l5_ti8$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'teaching_strategy',
  'M01 · L5 · Live-console protocol',
  $ds_l5_ti9$
Use the live console only after prediction. The console is a reasoning instrument, not a substitute for forming a hypothesis.
$ds_l5_ti9$,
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
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  'mastery_criterion',
  'M01 · L5 · Mastery criterion',
  $ds_l5_ti10$
Mastery requires the learner to explain error evidence, tracebacks and hypothesis-driven debugging, predict simple execution without running it, execute equivalent examples in Python and R, and diagnose one deliberately incorrect program.
$ds_l5_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
      and s.section_key='ds-ug-101-l01-s08'
  ),
  'trace-program-state',
  'Trace program state',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l1_1_py$
x = 4
y = x * 3
x = 10

print("x =", x)
print("y =", y)

$ds_ex_l1_1_py$,
  $ds_ex_l1_1_r$
x <- 4
y <- x * 3
x <- 10

print(paste("x =", x))
print(paste("y =", y))

$ds_ex_l1_1_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  110
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=1
      and s.section_key='ds-ug-101-l01-s13'
  ),
  'reproducible-mean',
  'Build a reproducible mean calculation',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l1_2_py$
values = [3, 7, 8, 12]
total = sum(values)
n = len(values)
mean_value = total / n

print(mean_value)

$ds_ex_l1_2_py$,
  $ds_ex_l1_2_r$
values <- c(3, 7, 8, 12)
total <- sum(values)
n <- length(values)
mean_value <- total / n

print(mean_value)

$ds_ex_l1_2_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  120
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=2
      and s.section_key='ds-ug-101-l02-s08'
  ),
  'fresh-session-check',
  'Identify hidden session state',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l2_1_py$
# Run this exactly as written.
# Why does it fail in a fresh runtime?

result = dataset_mean * 2
print(result)

$ds_ex_l2_1_py$,
  $ds_ex_l2_1_r$
# Run this exactly as written.
# Why does it fail in a fresh runtime?

result <- dataset_mean * 2
print(result)

$ds_ex_l2_1_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  110
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
      and s.section_key='ds-ug-101-l03-s08'
  ),
  'assignment-trace',
  'Trace sequential assignment',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l3_1_py$
x = 5
y = x + 2
x = x * 3

print("x:", x)
print("y:", y)

$ds_ex_l3_1_py$,
  $ds_ex_l3_1_r$
x <- 5
y <- x + 2
x <- x * 3

print(paste("x:", x))
print(paste("y:", y))

$ds_ex_l3_1_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  110
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=3
      and s.section_key='ds-ug-101-l03-s13'
  ),
  'derived-variable',
  'Create a derived variable',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l3_2_py$
height_cm = 172
height_m = height_cm / 100

print(height_m)

$ds_ex_l3_2_py$,
  $ds_ex_l3_2_r$
height_cm <- 172
height_m <- height_cm / 100

print(height_m)

$ds_ex_l3_2_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  120
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
      and s.section_key='ds-ug-101-l04-s08'
  ),
  'inspect-types',
  'Inspect object types',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l4_1_py$
values = [12, 12.5, "12.5", True]

for value in values:
    print(repr(value), type(value))

$ds_ex_l4_1_py$,
  $ds_ex_l4_1_r$
values <- list(12, 12.5, "12.5", TRUE)

for (value in values) {
  print(value)
  print(typeof(value))
}

$ds_ex_l4_1_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  110
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=4
      and s.section_key='ds-ug-101-l04-s13'
  ),
  'coercion-experiment',
  'Experiment with coercion',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l4_2_py$
text_value = "19.4"
number_value = float(text_value)

print(number_value)
print(type(number_value))

$ds_ex_l4_2_py$,
  $ds_ex_l4_2_r$
text_value <- "19.4"
number_value <- as.numeric(text_value)

print(number_value)
print(typeof(number_value))

$ds_ex_l4_2_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  120
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
      and s.section_key='ds-ug-101-l05-s08'
  ),
  'read-an-error',
  'Read an error before fixing it',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l5_1_py$
values = [2, 4, 6]

print(total / len(values))

$ds_ex_l5_1_py$,
  $ds_ex_l5_1_r$
values <- c(2, 4, 6)

print(total / length(values))

$ds_ex_l5_1_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  110
);


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
values (
  (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
  ),
  (
    select s.id
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and m.module_key='M01'
      and l.lesson_number=5
      and s.section_key='ds-ug-101-l05-s13'
  ),
  'debug-type-mismatch',
  'Diagnose a type mismatch',
  'Predict what will happen before pressing Run. Then execute the code, inspect the output or error, modify one element and explain the resulting change.',
  true,
  true,
  'python',
  $ds_ex_l5_2_py$
age = "28"

# Run first. Then repair the program deliberately.
next_year = age + 1
print(next_year)

$ds_ex_l5_2_py$,
  $ds_ex_l5_2_r$
age <- "28"

# Run first. Then repair the program deliberately.
next_year <- age + 1
print(next_year)

$ds_ex_l5_2_r$,
  null,
  '{}'::jsonb,
  15000,
  'draft',
  120
);


do $verify$
declare
  v_sections integer;
  v_ti integer;
  v_exercises integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M01';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M01';

  select count(*)
  into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M01';

  if v_sections <> 90 then
    raise exception
      'DS M01 expected 90 sections, found %',
      v_sections;
  end if;

  if v_ti <> 50 then
    raise exception
      'DS M01 expected 50 TI records, found %',
      v_ti;
  end if;

  if v_exercises <> 10 then
    raise exception
      'DS M01 expected 10 coding exercises including smoke test, found %',
      v_exercises;
  end if;

  if exists (
    select 1
    from (
      select
        l.id,
        count(s.*) as n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M01'
      group by l.id
    ) q
    where q.n <> 18
  ) then
    raise exception
      'DS M01 section distribution must be exactly 18 per lesson.';
  end if;

  if exists (
    select 1
    from (
      select
        l.id,
        count(ti.*) as n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M01'
      group by l.id
    ) q
    where q.n <> 10
  ) then
    raise exception
      'DS M01 TI distribution must be exactly 10 per lesson.';
  end if;

end;
$verify$;

commit;
