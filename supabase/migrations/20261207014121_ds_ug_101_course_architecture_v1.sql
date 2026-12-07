-- ============================================================
-- DS-UG-101 · Programming for Data Science
-- Course architecture v1
--
-- 14 outcomes
-- 9 modules
-- 46 lessons
-- 8 assessment containers
--
-- Draft only.
-- No delivery target is enabled.
-- Interactive coding runtime is installed separately.
-- ============================================================

begin;

do $preflight$
declare
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
begin
  if not exists (
    select 1
    from public.academic_courses
    where id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
      and code='DS-UG-101'
      and lifecycle_status='draft'
  ) then
    raise exception 'DS-UG-101 draft shell not found.';
  end if;

  select count(*) into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;

  select count(*) into v_modules
  from public.academic_course_modules
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;

  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;

  select count(*) into v_assessments
  from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;

  if v_outcomes<>0 or v_modules<>0 or v_lessons<>0 or v_assessments<>0 then
    raise exception
      'DS-UG-101 architecture requires empty shell. outcomes=%, modules=%, lessons=%, assessments=%',
      v_outcomes,v_modules,v_lessons,v_assessments;
  end if;
end;
$preflight$;


update public.academic_courses
set
  description =
    'Python and R programming for data science, including computational thinking, data structures, functions, tabular data, debugging, testing, notebooks and reproducible computational workflows.',
  minimum_lessons = 30,
  target_min_lessons = 38,
  target_max_lessons = 48,
  prerequisites_note =
    'Basic numerical literacy and confidence using a computer are recommended. No prior programming experience is required.',
  audience_note =
    'Designed for undergraduate learners entering data science, statistics, machine learning, bioinformatics, scientific computing and quantitative research.',
  benchmark_note =
    'Independently developed as a rigorous university-level programming foundation for data science, with dual-language Python and R practice, executable learning, software-quality habits and reproducible computational workflows.',
  authoring_standard =
    'MAT Programming for Data Science Course Standard v1'
where id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
  and code='DS-UG-101';


insert into public.academic_course_learning_outcomes
(course_id,outcome,outcome_type,sort_order)
values

('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Understand computational thinking, program execution, objects, expressions, state and the role of programming in reproducible data science.','understand',10),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Write, execute and debug foundational Python and R programs using variables, operators, control flow and standard language constructs.','apply',20),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Select and manipulate appropriate Python and R data structures including sequences, mappings, vectors, matrices, arrays, lists and tabular objects.','apply',30),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Design reusable functions with clear interfaces, appropriate scope, explicit return values and controlled side effects.','create',40),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Compare iteration, vectorisation and functional programming approaches and choose implementations appropriate to correctness, clarity and efficiency.','analyse',50),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Import, validate, transform and export common structured data formats while preserving types, missingness and data integrity.','apply',60),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Use pandas, NumPy, R data frames and related tabular abstractions to perform reproducible data-oriented computations.','apply',70),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Diagnose programming errors systematically using tracebacks, warnings, assertions, debugging strategies and minimal reproducible examples.','diagnose',80),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Design and execute unit tests for Python and R functions and use testing to support reliable analytical workflows.','create',90),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Use notebooks, scripts and literate-programming documents appropriately while recognising hidden state and reproducibility risks.','evaluate',100),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Create programmatic summaries, tables and graphics and distinguish computational exploration from reproducible analysis products.','create',110),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Organise data-science projects using explicit directory structures, dependency management, version control, configuration and deterministic seeds.','create',120),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Explain computational provenance, logging, documentation and reproducibility requirements for professional and research data science.','evaluate',130),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'Construct complete Python and R workflows from raw input through validation, transformation, analysis, testing and reproducible output.','create',140);

insert into public.academic_course_modules
(course_id,module_key,title,description,learning_purpose,prerequisites_note,lifecycle_status,sort_order)
values

('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M01','Computational Thinking & Programming Environments','Establish how programs execute, how Python and R represent computational state, and how data scientists interact with scripts, consoles and notebooks.','Build the mental model required to reason about code rather than memorise syntax.','No prior programming experience required.','draft',10),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M02','Core Data Structures in Python & R','Develop fluency with Python sequences and mappings, NumPy arrays, R vectors, matrices, lists and factors.','Teach learners to choose data structures based on computational meaning, mutability, dimensionality and intended operations.','M01.','draft',20),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M03','Control Flow, Functions & Program Design','Develop conditional execution, iteration, vectorisation, reusable functions, scope and introductory functional programming.','Move learners from isolated expressions to structured, reusable programs.','M01-M02.','draft',30),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M04','Tabular Data Programming','Introduce pandas Series/DataFrames, R data frames and tibbles, indexing, filtering, missingness and split-apply-combine workflows.','Connect programming constructs with the tabular data structures used throughout modern data science.','M01-M03.','draft',40),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M05','Files, Input, Output & Data Validation','Develop robust interaction with paths, text files, CSV/TSV, JSON, serialisation and defensive import workflows.','Teach learners to treat data ingestion as a reproducible computational process rather than manual preparation.','M01-M04.','draft',50),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M06','Reliable Programming, Debugging & Testing','Develop exceptions, assertions, testing, debugging, refactoring, modularity and code-quality reasoning.','Make correctness and maintainability explicit parts of programming practice.','M01-M05.','draft',60),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M07','Notebooks, Visual Output & Literate Computing','Develop Jupyter, R Markdown and Quarto workflows alongside programmatic tables, graphics and reproducibility safeguards.','Teach when notebooks support reasoning and when hidden state makes them dangerous.','M01-M06.','draft',70),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M08','Reproducible Computational Workflows','Develop project organisation, dependency management, Git, configuration, deterministic computation, documentation, logging and provenance.','Turn individual scripts into reproducible analytical systems.','M01-M07.','draft',80),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,'M09','Applied Programming Synthesis','Integrate the course through complete Python and R workflows and a dual-language reproducible data-science project.','Demonstrate independent programming competence across ingestion, transformation, computation, testing and reproducible output.','M01-M08.','draft',90);

insert into public.academic_lessons
(
  module_id,slug,lesson_number,title,summary,lesson_role,rigor_level,
  estimated_minutes,prerequisites_note,tutor_focus,student_focus,
  ai_teaching_note,lifecycle_status,sort_order
)
select
  m.id,
  l.slug,
  l.lesson_number,
  l.title,
  l.summary,
  l.lesson_role,
  l.rigor_level,
  l.estimated_minutes,
  l.prerequisites_note,
  l.tutor_focus,
  l.student_focus,
  l.ai_teaching_note,
  'draft',
  l.sort_order
from (
  values

('M01','ds-ug-101-l01',1,'How Data Scientists Program','Programming as executable reasoning: algorithms, state, data transformations, reproducibility and computational workflows.','core',3,120,'No prior programming required.','Emphasise reasoning and execution models rather than syntax memorisation.','Explain how a data-science question becomes a sequence of computational operations.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',10),
('M01','ds-ug-101-l02',2,'Python & R: Consoles, Scripts and Execution','Compare Python and R execution models, interactive consoles, scripts, notebooks and saved program files.','lab',3,125,'Lesson 1.','Use live Python and R consoles from the beginning.','Run equivalent expressions in Python and R and explain what the interpreter does.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',20),
('M01','ds-ug-101-l03',3,'Expressions, Variables & Assignment','Develop literals, operators, names, assignment, expression evaluation and mutable computational state.','core',3,125,'Lessons 1-2.','Explicitly distinguish assignment from mathematical equality.','Write and trace simple expressions and assignments in both languages.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',30),
('M01','ds-ug-101-l04',4,'Types, Objects & Computational State','Introduce numeric, logical, text and missing-value types, object identity, coercion and state.','lab',4,135,'Lessons 1-3.','Use console inspection extensively and compare Python and R semantics.','Inspect objects, identify types and predict results of coercion and operations.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',40),
('M01','ds-ug-101-l05',5,'Reading Errors & Debugging Fundamentals','Introduce syntax errors, runtime errors, tracebacks, warnings and systematic debugging habits.','workshop',4,140,'Lessons 1-4.','Teach learners to read errors before changing code.','Diagnose small broken programs and explain the evidence used.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',50),
('M02','ds-ug-101-l06',6,'Python Lists, Tuples & Sequence Semantics','Develop ordered sequences, indexing, slicing, mutability and nested structures in Python.','lab',3,135,'M01.','Use executable examples for every indexing and mutation rule.','Construct and manipulate Python sequences confidently.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',60),
('M02','ds-ug-101-l07',7,'Python Dictionaries, Sets & Mapping Structures','Develop mappings, keys, values, membership, uniqueness and lookup-oriented programming.','lab',3,135,'Lesson 6.','Connect structure choice with computational intent.','Choose and manipulate dictionaries and sets for data-oriented tasks.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',70),
('M02','ds-ug-101-l08',8,'NumPy Arrays & Vectorised Computation','Introduce homogeneous arrays, shape, dimension, broadcasting, indexing and vectorised arithmetic.','lab',4,150,'Lessons 6-7.','Contrast array computation with Python-loop approaches.','Construct multidimensional arrays and reason about shape and broadcasting.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',80),
('M02','ds-ug-101-l09',9,'R Vectors & Atomic Types','Develop R vectors, recycling, vectorised operations, indexing and atomic types.','lab',3,140,'M01.','Compare R vector semantics explicitly with Python sequences and NumPy arrays.','Create and manipulate vectors while predicting recycling and coercion.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',90),
('M02','ds-ug-101-l10',10,'R Lists, Matrices & Factors','Develop heterogeneous lists, matrices, dimensions, named structures and categorical factors.','lab',4,145,'Lesson 9.','Prevent confusion between vectors, lists, matrices and factors.','Choose appropriate R structures for heterogeneous, rectangular and categorical information.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',100),
('M02','ds-ug-101-l11',11,'Comparing Python & R Data Structures','Synthesize Python and R structures through translation exercises and computational design decisions.','workshop',4,150,'Lessons 6-10.','Ask learners to translate intent, not merely syntax.','Translate small data-structure tasks between Python and R while explaining semantic differences.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',110),
('M03','ds-ug-101-l12',12,'Boolean Logic & Conditional Execution','Develop comparisons, Boolean operators, truth conditions, if/elif/else and R if/else control flow.','lab',3,135,'M01-M02.','Use live branch tracing and edge cases.','Write conditional programs and reason about which branches execute.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',120),
('M03','ds-ug-101-l13',13,'Iteration with for & while','Develop iteration, loop state, counters, accumulators and termination conditions.','lab',3,145,'Lesson 12.','Teach trace tables before optimisation.','Construct and debug finite iteration in Python and R.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',130),
('M03','ds-ug-101-l14',14,'Vectorisation vs Explicit Loops','Compare loops with vectorised computation and identify trade-offs in clarity, correctness and efficiency.','workshop',4,150,'Lessons 8-13.','Avoid simplistic claims that loops are always bad.','Refactor suitable loop-based computations into vectorised forms.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',140),
('M03','ds-ug-101-l15',15,'Writing Functions','Develop function definitions, parameters, arguments, return values, documentation and reusable interfaces.','lab',4,150,'Lessons 12-14.','Require executable function tests throughout.','Write reusable Python and R functions with explicit inputs and outputs.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',150),
('M03','ds-ug-101-l16',16,'Scope, Arguments, Return Values & Side Effects','Develop local/global scope, default arguments, object mutation, return semantics and side-effect awareness.','core',4,155,'Lesson 15.','Use contrasting examples where hidden mutation causes bugs.','Predict scope behaviour and design functions with controlled side effects.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',160),
('M03','ds-ug-101-l17',17,'Functional Programming Foundations','Introduce map-style operations, anonymous functions, apply-family ideas and composable transformations.','lab',4,155,'Lessons 15-16.','Compare functional style with explicit iteration rather than privileging one style blindly.','Use functional patterns for repeated transformations in both languages.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',170),
('M04','ds-ug-101-l18',18,'pandas Series & DataFrames','Introduce pandas labelled one- and two-dimensional structures, columns, indices and construction.','lab',3,150,'M02-M03.','Keep focus on semantics rather than API memorisation.','Construct and inspect pandas objects from common Python structures.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',180),
('M04','ds-ug-101-l19',19,'Indexing, Filtering & Assignment in pandas','Develop loc/iloc reasoning, Boolean filtering, column selection, assignment and chained-operation risks.','lab',4,155,'Lesson 18.','Teach explicit row/column semantics and mutation risks.','Select, filter and modify tabular data safely.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',190),
('M04','ds-ug-101-l20',20,'R Data Frames & Tibbles','Develop R rectangular data, column access, row selection and tibble conventions.','lab',3,150,'M02-M03.','Compare base R and tidy representations conceptually without making this a tidyverse-only course.','Construct and manipulate tabular R objects.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',200),
('M04','ds-ug-101-l21',21,'Missing Values & Type Conversion','Develop NA/NaN/None semantics, missing-value propagation, coercion and defensive conversion.','lab',4,155,'Lessons 18-20.','Use deliberately messy examples.','Detect and handle missingness and unsafe type conversion.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',210),
('M04','ds-ug-101-l22',22,'Split–Apply–Combine','Develop grouping, aggregation, transformation and grouped computation in Python and R.','lab',4,165,'Lessons 18-21.','Connect operations to statistical units and grouping variables.','Implement grouped summaries and transformations reproducibly.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',220),
('M04','ds-ug-101-l23',23,'Translating Data Tasks Between Python & R','Synthesize tabular programming through matched pandas and R workflows.','workshop',4,165,'Lessons 18-22.','Assess conceptual translation rather than superficial syntax matching.','Implement equivalent tabular operations in both languages.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',230),
('M05','ds-ug-101-l24',24,'Paths, Files & Working Directories','Develop relative and absolute paths, directory structure and portable file references.','lab',3,135,'M01-M04.','Ban fragile hard-coded personal paths in assessed examples.','Construct portable paths and explain working-directory behaviour.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',240),
('M05','ds-ug-101-l25',25,'CSV, TSV & Text Data','Develop text-table import/export, separators, headers, encodings and type inference.','lab',3,145,'Lesson 24.','Use malformed files and import diagnostics.','Read and write delimited files while validating inferred structure.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',250),
('M05','ds-ug-101-l26',26,'JSON & Structured Data','Introduce nested structured data, JSON objects/arrays and conversion into analytical structures.','lab',4,145,'Lessons 24-25.','Connect nested JSON with dictionaries/lists and R lists.','Parse and restructure nested JSON programmatically.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',260),
('M05','ds-ug-101-l27',27,'Serialisation & Object Persistence','Develop saving/loading language objects and distinguish portable interchange formats from language-specific serialisation.','core',4,140,'Lessons 24-26.','Emphasise reproducibility and compatibility risks.','Choose appropriate persistence formats for different purposes.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',270),
('M05','ds-ug-101-l28',28,'Defensive Data Import & Validation','Develop schema checks, expected columns, ranges, uniqueness, missingness and fail-fast validation.','workshop',5,165,'Lessons 24-27.','Treat validation as part of analysis, not optional cleaning.','Build an import function that rejects structurally invalid data.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',280),
('M06','ds-ug-101-l29',29,'Exceptions & Error Handling','Develop try/except and R error-handling concepts, error propagation and responsible recovery.','lab',4,145,'M03-M05.','Distinguish handling expected failure from suppressing evidence.','Design code that fails informatively and recovers only where appropriate.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',290),
('M06','ds-ug-101-l30',30,'Assertions & Defensive Programming','Use assertions, invariants, preconditions and postconditions to make assumptions executable.','lab',4,145,'Lesson 29.','Connect assertions to data-validation logic.','Encode program assumptions explicitly.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',300),
('M06','ds-ug-101-l31',31,'Unit Testing in Python','Develop test cases, pytest-style thinking, fixtures, edge cases and regression protection.','lab',4,165,'Lessons 15-30.','Test behaviour rather than implementation trivia.','Write unit tests for reusable Python functions.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',310),
('M06','ds-ug-101-l32',32,'Testing in R','Develop testthat-style unit testing, expectations, fixtures and regression tests.','lab',4,165,'Lessons 15-31.','Mirror Python testing concepts while respecting R conventions.','Write unit tests for reusable R functions.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',320),
('M06','ds-ug-101-l33',33,'Refactoring, Modularity & Code Quality','Develop decomposition, naming, duplication reduction, modules/scripts and maintainability reasoning.','workshop',5,175,'Lessons 29-32.','Refactor working but poor-quality code without changing behaviour.','Improve program structure while preserving tested behaviour.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',330),
('M07','ds-ug-101-l34',34,'Jupyter & Notebook Thinking','Develop cells, kernels, state, Markdown, outputs and exploratory computational narratives.','lab',3,145,'M01-M06.','Explicitly expose execution-order hazards.','Use notebooks productively while recognising statefulness.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',340),
('M07','ds-ug-101-l35',35,'R Markdown & Quarto Foundations','Develop literate programming with prose, executable code and reproducible rendered output.','lab',4,155,'Lesson 34.','Teach source-to-output reproducibility.','Create a simple reproducible computational document.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',350),
('M07','ds-ug-101-l36',36,'Programmatic Tables & Summaries','Generate reproducible summary outputs from code rather than manually edited results.','lab',4,150,'M04 and M07.','Connect output generation to reproducibility.','Produce analytical summaries entirely from source data and code.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',360),
('M07','ds-ug-101-l37',37,'Programmatic Graphics','Develop plotting as a programmable transformation from data to graphical representation.','lab',4,165,'M04 and Lesson 36.','Focus on reproducible graphics rather than visual-design depth reserved for DS-UG-102.','Generate and update plots reproducibly from code.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',370),
('M07','ds-ug-101-l38',38,'When Notebooks Go Wrong','Analyse hidden state, out-of-order execution, stale output, manual intervention and reproducibility failures.','case_study',5,160,'Lessons 34-37.','Use deliberately corrupted notebook histories.','Diagnose and repair notebook reproducibility failures.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',380),
('M08','ds-ug-101-l39',39,'Project Organisation for Data Science','Develop predictable directory structures separating source, data, tests, outputs and documentation.','workshop',4,150,'M01-M07.','Prefer portable project-root reasoning.','Design a maintainable project structure.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',390),
('M08','ds-ug-101-l40',40,'Package & Environment Management','Develop dependencies, versions, isolated environments and reproducibility across machines.','core',4,155,'Lesson 39.','Explain concepts across Python and R without tying the course to one environment manager.','Describe and construct reproducible dependency specifications.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',400),
('M08','ds-ug-101-l41',41,'Git Fundamentals for Data Science','Develop repositories, commits, diffs, branches and version-history reasoning.','lab',4,165,'Lessons 39-40.','Use real file changes and commit history.','Track analytical code changes systematically with Git.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',410),
('M08','ds-ug-101-l42',42,'Configuration, Seeds & Deterministic Workflows','Develop configuration separation, random seeds, deterministic execution and environment-dependent behaviour.','lab',5,160,'Lessons 39-41.','Demonstrate that setting a seed is necessary but not always sufficient for reproducibility.','Control configurable and stochastic behaviour explicitly.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',420),
('M08','ds-ug-101-l43',43,'Documentation, Logging & Provenance','Develop docstrings, README files, logging, provenance records and computational audit trails.','workshop',5,170,'Lessons 39-42.','Treat documentation as part of the computational product.','Document how an analytical result was generated and reproduced.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',430),
('M09','ds-ug-101-l44',44,'End-to-End Python Data Workflow','Integrate import, validation, transformation, functions, testing, output and reproducibility in Python.','project',5,180,'M01-M08.','Require students to run the workflow from a clean state.','Construct and validate a complete Python analytical workflow.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',440),
('M09','ds-ug-101-l45',45,'End-to-End R Data Workflow','Integrate import, validation, transformation, functions, testing, output and reproducibility in R.','project',5,180,'M01-M08.','Mirror the Python workflow while preserving idiomatic R.','Construct and validate a complete R analytical workflow.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',450),
('M09','ds-ug-101-l46',46,'Dual-Language Reproducible Data Science Project','Synthesize Python and R programming through a complete reproducible project with documented inputs, tests and outputs.','project',5,210,'Lessons 1-45.','Assess computational reasoning, not merely whether final output appears correct.','Deliver a reproducible project that can be rerun from documented inputs to final outputs.','Draft MAT programming teaching material. Use executable Python/R examples only through the approved MAT Interactive Coding Runtime. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',460)

) as l(
  module_key,slug,lesson_number,title,summary,lesson_role,rigor_level,
  estimated_minutes,prerequisites_note,tutor_focus,student_focus,
  ai_teaching_note,sort_order
)
join public.academic_course_modules m
  on m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
 and m.module_key=l.module_key;


insert into public.academic_course_assessments
(
  course_id,module_id,slug,title,assessment_type,description,
  marks,estimated_minutes,lifecycle_status,sort_order
)
values

('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,null,'programming-for-data-science-diagnostic','Programming for Data Science Diagnostic','diagnostic','Diagnostic assessment covering computational thinking, basic logic, data structures and programming-readiness reasoning.',40,45,'draft',10),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,null,'python-foundations-lab','Python Foundations Lab','coding_lab','Executable Python assessment covering expressions, data structures, control flow, functions and debugging.',50,120,'draft',20),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,null,'r-foundations-lab','R Foundations Lab','coding_lab','Executable R assessment covering vectors, lists, matrices, control flow, functions and debugging.',50,120,'draft',30),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,null,'functions-testing-assignment','Functions & Testing Assignment','coding_lab','Programming assignment requiring reusable functions, defensive checks and automated tests in Python and R.',60,150,'draft',40),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,null,'midterm-programming-examination','Midterm Programming Examination','midterm','Integrated examination covering Modules M01-M05 with executable and reasoning-based programming tasks.',100,120,'draft',50),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,null,'data-workflow-coding-project','Data Workflow Coding Project','extended_project','End-to-end data-programming project covering import, validation, transformation, functions, testing and reproducible output.',70,180,'draft',60),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,null,'final-examination','Final Examination','final_exam','Comprehensive assessment of programming, debugging, testing, notebooks, reproducibility and workflow design.',100,180,'draft',70),
('7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,null,'reproducible-programming-capstone','Reproducible Programming Capstone','extended_project','Complete dual-language reproducible project with Python and R implementation, tests, documentation, version control and rerunnable outputs.',100,300,'draft',80);

do $verify$
declare
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
begin

  select count(*) into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;

  select count(*) into v_modules
  from public.academic_course_modules
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;

  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;

  select count(*) into v_assessments
  from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;

  if v_outcomes<>14 then
    raise exception 'DS-UG-101 expected 14 outcomes, found %',v_outcomes;
  end if;

  if v_modules<>9 then
    raise exception 'DS-UG-101 expected 9 modules, found %',v_modules;
  end if;

  if v_lessons<>46 then
    raise exception 'DS-UG-101 expected 46 lessons, found %',v_lessons;
  end if;

  if v_assessments<>8 then
    raise exception 'DS-UG-101 expected 8 assessments, found %',v_assessments;
  end if;

end;
$verify$;

commit;
