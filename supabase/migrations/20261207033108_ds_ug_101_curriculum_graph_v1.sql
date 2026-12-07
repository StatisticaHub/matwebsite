
-- ============================================================
-- DS-UG-101 curriculum graph v1
-- Canonical Programming for Data Science domain, topics,
-- concepts, learning objectives and lesson/question mappings.
-- ============================================================

do $graph$
declare
  v_course uuid := '7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;
  v_subject uuid;
  v_domain uuid;
begin

  -- Prefer the course's own subject when the course table exposes it.
  if exists (
    select 1
    from information_schema.columns
    where table_schema='public'
      and table_name='academic_courses'
      and column_name='subject_id'
  ) then
    execute
      'select subject_id from public.academic_courses where id=$1'
      into v_subject
      using v_course;
  end if;

  -- Safe fallback: inherit the subject that owns the existing
  -- Statistical Practice & Reproducibility domain.
  if v_subject is null then
    select d.subject_id
    into v_subject
    from public.academic_domains d
    where d.slug='statistical-practice'
    limit 1;
  end if;

  if v_subject is null then
    raise exception
      'Could not determine parent academic subject for DS-UG-101.';
  end if;

  insert into public.academic_domains (
    subject_id,
    slug,
    name,
    description,
    lifecycle_status,
    sort_order
  )
  select
    v_subject,
    'programming-data-science',
    'Programming for Data Science',
    'Programming languages, computational reasoning, reliable code, data workflows and reproducible analytical software.',
    'review',
    130
  where not exists (
    select 1
    from public.academic_domains d
    where d.subject_id=v_subject
      and d.slug='programming-data-science'
  );

  select d.id
  into v_domain
  from public.academic_domains d
  where d.subject_id=v_subject
    and d.slug='programming-data-science'
  limit 1;

  if v_domain is null then
    raise exception 'Programming for Data Science domain was not resolved.';
  end if;


  -- ----------------------------------------------------------
  -- Topics
  -- ----------------------------------------------------------

  with src(slug,name,sort_order) as (
    values
('computational-foundations','Computational Foundations',10),
('python-r-data-structures','Python & R Data Structures',20),
('program-design','Control Flow & Program Design',30),
('tabular-programming','Tabular Data Programming',40),
('files-validation','Files, Data Formats & Validation',50),
('reliable-programming','Reliable Programming & Testing',60),
('literate-computing','Notebooks & Literate Computing',70),
('reproducible-workflows','Reproducible Computational Workflows',80),
('programming-synthesis','Applied Programming Synthesis',90)
  )
  insert into public.academic_topics (
    domain_id,
    slug,
    name,
    description,
    lifecycle_status,
    sort_order
  )
  select
    v_domain,
    src.slug,
    src.name,
    src.name || ' within undergraduate programming for data science.',
    'review',
    src.sort_order
  from src
  where not exists (
    select 1
    from public.academic_topics t
    where t.domain_id=v_domain
      and t.slug=src.slug
  );


  -- ----------------------------------------------------------
  -- Concepts
  -- ----------------------------------------------------------

  with src(slug,name,topic_slug,sort_order) as (
    values
('computational-thinking','Computational Thinking','computational-foundations',10),
('execution-environments','Execution Environments','computational-foundations',20),
('variables-assignment-state','Variables, Assignment & State','computational-foundations',30),
('types-objects-mutability','Types, Objects & Mutability','computational-foundations',40),
('debugging-errors','Debugging & Error Interpretation','computational-foundations',50),
('python-sequences','Python Sequences','python-r-data-structures',10),
('python-mappings-sets','Python Mappings & Sets','python-r-data-structures',20),
('numpy-vectorisation','NumPy Arrays & Vectorisation','python-r-data-structures',30),
('r-vectors-types','R Vectors & Atomic Types','python-r-data-structures',40),
('r-lists-matrices-factors','R Lists, Matrices & Factors','python-r-data-structures',50),
('cross-language-data-structures','Cross-Language Data Structures','python-r-data-structures',60),
('boolean-conditionals','Boolean Logic & Conditionals','program-design',10),
('iteration-loops','Iteration & Loop Control','program-design',20),
('vectorisation-and-loops','Vectorisation & Loop Trade-offs','program-design',30),
('functions-interfaces','Functions & Interfaces','program-design',40),
('scope-side-effects','Scope, Arguments & Side Effects','program-design',50),
('functional-programming','Functional Programming','program-design',60),
('pandas-dataframes','pandas DataFrames','tabular-programming',10),
('r-dataframes-tibbles','R Data Frames & Tibbles','tabular-programming',20),
('missing-data-type-conversion','Missing Data & Type Conversion','tabular-programming',30),
('grouped-computation','Grouped Computation','tabular-programming',40),
('tabular-data-semantics','Tabular Data Semantics','tabular-programming',50),
('cross-language-tabular-workflows','Cross-Language Tabular Workflows','tabular-programming',60),
('file-paths-io','Paths, Files & Working Directories','files-validation',10),
('structured-data-formats','Structured Data Formats','files-validation',20),
('serialization-persistence','Serialisation & Persistence','files-validation',30),
('data-validation','Data Validation','files-validation',40),
('data-transformation-workflows','Data Transformation Workflows','files-validation',50),
('exceptions-error-handling','Exceptions & Error Handling','reliable-programming',10),
('assertions-defensive-programming','Assertions & Defensive Programming','reliable-programming',20),
('unit-testing','Unit & Property Testing','reliable-programming',30),
('refactoring-modularity','Refactoring & Modularity','reliable-programming',40),
('notebooks-literate-computing','Notebooks & Literate Computing','literate-computing',10),
('programmatic-output','Programmatic Tables & Graphics','literate-computing',20),
('reproducible-projects','Reproducible Project Organisation','reproducible-workflows',10),
('environments-dependencies','Environments & Dependencies','reproducible-workflows',20),
('git-version-control','Git & Version Control','reproducible-workflows',30),
('determinism-configuration','Determinism, Seeds & Configuration','reproducible-workflows',40),
('logging-provenance','Logging, Documentation & Provenance','reproducible-workflows',50),
('end-to-end-workflows','End-to-End Data Workflows','programming-synthesis',10)
  )
  insert into public.academic_concepts (
    topic_id,
    slug,
    name,
    summary,
    difficulty,
    estimated_learning_minutes,
    lifecycle_status,
    sort_order
  )
  select
    t.id,
    src.slug,
    src.name,
    'Develop principled understanding and practical competence in ' ||
      lower(src.name) || ' for reproducible data science.',
    2,
    45,
    'review',
    src.sort_order
  from src
  join public.academic_topics t
    on t.domain_id=v_domain
   and t.slug=src.topic_slug
  where not exists (
    select 1
    from public.academic_concepts c
    where c.topic_id=t.id
      and c.slug=src.slug
  );


  -- ----------------------------------------------------------
  -- Canonical objectives
  --
  -- Every DS concept receives the cognitive levels used by
  -- DS assessment questions plus understand for lesson mapping.
  -- ----------------------------------------------------------

  insert into public.academic_learning_objectives (
    concept_id,
    objective,
    objective_type,
    sort_order
  )
  select
    c.id,
    case ot.objective_type

      when 'understand' then
        'Explain the core principles and semantics of ' ||
        lower(c.name) || ' in data-science programming.'

      when 'apply' then
        'Apply ' || lower(c.name) ||
        ' correctly to a concrete data-science programming task.'

      when 'analyse' then
        'Analyse code, data or workflow behaviour involving ' ||
        lower(c.name) || ' and justify the observed result.'

      when 'evaluate' then
        'Evaluate alternative implementation or workflow choices involving ' ||
        lower(c.name) || ' for correctness, reliability and reproducibility.'

      when 'create' then
        'Design and implement a defensible data-science solution using ' ||
        lower(c.name) || '.'

    end,
    ot.objective_type,
    ot.sort_order
  from public.academic_concepts c
  join public.academic_topics t
    on t.id=c.topic_id
  cross join (
    values
      ('understand',10),
      ('apply',20),
      ('analyse',30),
      ('evaluate',40),
      ('create',50)
  ) as ot(objective_type,sort_order)
  where t.domain_id=v_domain
    and not exists (
      select 1
      from public.academic_learning_objectives o
      where o.concept_id=c.id
        and o.objective_type=ot.objective_type
    );


  -- ----------------------------------------------------------
  -- Lesson primary concepts
  -- ----------------------------------------------------------

  with lm(lesson_number,concept_slug) as (
    values
(1,'computational-thinking'),
(2,'execution-environments'),
(3,'variables-assignment-state'),
(4,'types-objects-mutability'),
(5,'debugging-errors'),
(6,'python-sequences'),
(7,'python-mappings-sets'),
(8,'numpy-vectorisation'),
(9,'r-vectors-types'),
(10,'r-lists-matrices-factors'),
(11,'cross-language-data-structures'),
(12,'boolean-conditionals'),
(13,'iteration-loops'),
(14,'vectorisation-and-loops'),
(15,'functions-interfaces'),
(16,'scope-side-effects'),
(17,'functional-programming'),
(18,'pandas-dataframes'),
(19,'pandas-dataframes'),
(20,'r-dataframes-tibbles'),
(21,'missing-data-type-conversion'),
(22,'grouped-computation'),
(23,'cross-language-tabular-workflows'),
(24,'file-paths-io'),
(25,'structured-data-formats'),
(26,'structured-data-formats'),
(27,'serialization-persistence'),
(28,'data-validation'),
(29,'exceptions-error-handling'),
(30,'assertions-defensive-programming'),
(31,'unit-testing'),
(32,'unit-testing'),
(33,'refactoring-modularity'),
(34,'notebooks-literate-computing'),
(35,'notebooks-literate-computing'),
(36,'programmatic-output'),
(37,'programmatic-output'),
(38,'notebooks-literate-computing'),
(39,'reproducible-projects'),
(40,'environments-dependencies'),
(41,'git-version-control'),
(42,'determinism-configuration'),
(43,'logging-provenance'),
(44,'end-to-end-workflows'),
(45,'end-to-end-workflows'),
(46,'end-to-end-workflows')
  ),
  resolved as (
    select
      l.id as lesson_id,
      c.id as concept_id
    from lm
    join public.academic_course_modules m
      on m.course_id=v_course
    join public.academic_lessons l
      on l.module_id=m.id
     and l.lesson_number=lm.lesson_number
    join public.academic_concepts c
      on c.slug=lm.concept_slug
    join public.academic_topics t
      on t.id=c.topic_id
     and t.domain_id=v_domain
  )
  insert into public.academic_lesson_concepts (
    lesson_id,
    concept_id,
    is_primary,
    sort_order
  )
  select
    r.lesson_id,
    r.concept_id,
    true,
    10
  from resolved r
  where not exists (
    select 1
    from public.academic_lesson_concepts lc
    where lc.lesson_id=r.lesson_id
      and lc.concept_id=r.concept_id
  );


  -- Lesson objectives use the canonical APPLY objective.
  insert into public.academic_lesson_objectives (
    lesson_id,
    learning_objective_id,
    sort_order
  )
  select
    lc.lesson_id,
    o.id,
    10
  from public.academic_lesson_concepts lc
  join public.academic_lessons l
    on l.id=lc.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
   and m.course_id=v_course
  join public.academic_learning_objectives o
    on o.concept_id=lc.concept_id
   and o.objective_type='apply'
  where lc.is_primary=true
    and not exists (
      select 1
      from public.academic_lesson_objectives lo
      where lo.lesson_id=lc.lesson_id
        and lo.learning_objective_id=o.id
    );


  -- ----------------------------------------------------------
  -- Assessment question primary concepts
  -- ----------------------------------------------------------

  with qm(question_slug,concept_slug) as (
    values
('ds-ug-101-assessment-diag-q01','variables-assignment-state'),
('ds-ug-101-assessment-diag-q02','cross-language-data-structures'),
('ds-ug-101-assessment-diag-q03','boolean-conditionals'),
('ds-ug-101-assessment-diag-q04','iteration-loops'),
('ds-ug-101-assessment-diag-q05','functions-interfaces'),
('ds-ug-101-assessment-diag-q06','tabular-data-semantics'),
('ds-ug-101-assessment-diag-q07','missing-data-type-conversion'),
('ds-ug-101-assessment-diag-q08','file-paths-io'),
('ds-ug-101-assessment-diag-q09','unit-testing'),
('ds-ug-101-assessment-diag-q10','notebooks-literate-computing'),
('ds-ug-101-assessment-python-lab-q01','python-sequences'),
('ds-ug-101-assessment-python-lab-q02','python-mappings-sets'),
('ds-ug-101-assessment-python-lab-q03','numpy-vectorisation'),
('ds-ug-101-assessment-python-lab-q04','pandas-dataframes'),
('ds-ug-101-assessment-python-lab-q05','boolean-conditionals'),
('ds-ug-101-assessment-python-lab-q06','iteration-loops'),
('ds-ug-101-assessment-python-lab-q07','pandas-dataframes'),
('ds-ug-101-assessment-python-lab-q08','data-validation'),
('ds-ug-101-assessment-r-lab-q01','r-vectors-types'),
('ds-ug-101-assessment-r-lab-q02','r-vectors-types'),
('ds-ug-101-assessment-r-lab-q03','r-lists-matrices-factors'),
('ds-ug-101-assessment-r-lab-q04','r-lists-matrices-factors'),
('ds-ug-101-assessment-r-lab-q05','boolean-conditionals'),
('ds-ug-101-assessment-r-lab-q06','data-validation'),
('ds-ug-101-assessment-r-lab-q07','grouped-computation'),
('ds-ug-101-assessment-r-lab-q08','determinism-configuration'),
('ds-ug-101-assessment-functions-testing-q01','scope-side-effects'),
('ds-ug-101-assessment-functions-testing-q02','scope-side-effects'),
('ds-ug-101-assessment-functions-testing-q03','scope-side-effects'),
('ds-ug-101-assessment-functions-testing-q04','exceptions-error-handling'),
('ds-ug-101-assessment-functions-testing-q05','assertions-defensive-programming'),
('ds-ug-101-assessment-functions-testing-q06','unit-testing'),
('ds-ug-101-assessment-functions-testing-q07','unit-testing'),
('ds-ug-101-assessment-functions-testing-q08','refactoring-modularity'),
('ds-ug-101-assessment-midterm-q01','cross-language-data-structures'),
('ds-ug-101-assessment-midterm-q02','types-objects-mutability'),
('ds-ug-101-assessment-midterm-q03','boolean-conditionals'),
('ds-ug-101-assessment-midterm-q04','vectorisation-and-loops'),
('ds-ug-101-assessment-midterm-q05','functions-interfaces'),
('ds-ug-101-assessment-midterm-q06','pandas-dataframes'),
('ds-ug-101-assessment-midterm-q07','missing-data-type-conversion'),
('ds-ug-101-assessment-midterm-q08','structured-data-formats'),
('ds-ug-101-assessment-midterm-q09','unit-testing'),
('ds-ug-101-assessment-midterm-q10','notebooks-literate-computing'),
('ds-ug-101-assessment-workflow-project-q01','structured-data-formats'),
('ds-ug-101-assessment-workflow-project-q02','data-validation'),
('ds-ug-101-assessment-workflow-project-q03','data-transformation-workflows'),
('ds-ug-101-assessment-workflow-project-q04','grouped-computation'),
('ds-ug-101-assessment-workflow-project-q05','functions-interfaces'),
('ds-ug-101-assessment-workflow-project-q06','unit-testing'),
('ds-ug-101-assessment-workflow-project-q07','determinism-configuration'),
('ds-ug-101-assessment-workflow-project-q08','logging-provenance'),
('ds-ug-101-assessment-workflow-project-q09','environments-dependencies'),
('ds-ug-101-assessment-workflow-project-q10','logging-provenance'),
('ds-ug-101-assessment-final-q01','types-objects-mutability'),
('ds-ug-101-assessment-final-q02','cross-language-data-structures'),
('ds-ug-101-assessment-final-q03','vectorisation-and-loops'),
('ds-ug-101-assessment-final-q04','assertions-defensive-programming'),
('ds-ug-101-assessment-final-q05','tabular-data-semantics'),
('ds-ug-101-assessment-final-q06','structured-data-formats'),
('ds-ug-101-assessment-final-q07','exceptions-error-handling'),
('ds-ug-101-assessment-final-q08','unit-testing'),
('ds-ug-101-assessment-final-q09','reproducible-projects'),
('ds-ug-101-assessment-final-q10','reproducible-projects'),
('ds-ug-101-assessment-capstone-q01','reproducible-projects'),
('ds-ug-101-assessment-capstone-q02','end-to-end-workflows'),
('ds-ug-101-assessment-capstone-q03','end-to-end-workflows'),
('ds-ug-101-assessment-capstone-q04','end-to-end-workflows'),
('ds-ug-101-assessment-capstone-q05','cross-language-data-structures'),
('ds-ug-101-assessment-capstone-q06','unit-testing'),
('ds-ug-101-assessment-capstone-q07','determinism-configuration'),
('ds-ug-101-assessment-capstone-q08','git-version-control'),
('ds-ug-101-assessment-capstone-q09','logging-provenance'),
('ds-ug-101-assessment-capstone-q10','reproducible-projects')
  ),
  resolved as (
    select
      q.id as question_id,
      c.id as concept_id
    from qm
    join public.academic_questions q
      on q.slug=qm.question_slug
    join public.academic_concepts c
      on c.slug=qm.concept_slug
    join public.academic_topics t
      on t.id=c.topic_id
     and t.domain_id=v_domain
  )
  insert into public.academic_question_concepts (
    question_id,
    concept_id,
    is_primary,
    sort_order
  )
  select
    r.question_id,
    r.concept_id,
    true,
    10
  from resolved r
  where not exists (
    select 1
    from public.academic_question_concepts qc
    where qc.question_id=r.question_id
      and qc.concept_id=r.concept_id
  );


  -- Question objectives must align to each question's
  -- cognitive_level. DS uses apply/analyse/evaluate/create,
  -- all of which are canonical objective types.
  insert into public.academic_question_objectives (
    question_id,
    learning_objective_id
  )
  select
    q.id,
    o.id
  from public.academic_questions q
  join public.academic_question_concepts qc
    on qc.question_id=q.id
   and qc.is_primary=true
  join public.academic_concepts c
    on c.id=qc.concept_id
  join public.academic_topics t
    on t.id=c.topic_id
   and t.domain_id=v_domain
  join public.academic_learning_objectives o
    on o.concept_id=c.id
   and o.objective_type=q.cognitive_level
  where q.slug like 'ds-ug-101-assessment-%'
    and not exists (
      select 1
      from public.academic_question_objectives qo
      where qo.question_id=q.id
        and qo.learning_objective_id=o.id
    );


  -- ----------------------------------------------------------
  -- Integrity assertions
  -- ----------------------------------------------------------

  if (
    select count(distinct lc.lesson_id)
    from public.academic_lesson_concepts lc
    join public.academic_lessons l
      on l.id=lc.lesson_id
    join public.academic_course_modules m
      on m.id=l.module_id
    where m.course_id=v_course
      and lc.is_primary=true
  ) <> 46 then
    raise exception
      'DS curriculum graph expected 46 lessons with primary concepts.';
  end if;

  if (
    select count(distinct qc.question_id)
    from public.academic_question_concepts qc
    join public.academic_questions q
      on q.id=qc.question_id
    where q.slug like 'ds-ug-101-assessment-%'
      and qc.is_primary=true
  ) <> 74 then
    raise exception
      'DS curriculum graph expected 74 questions with primary concepts.';
  end if;

  if (
    select count(distinct qo.question_id)
    from public.academic_question_objectives qo
    join public.academic_questions q
      on q.id=qo.question_id
    where q.slug like 'ds-ug-101-assessment-%'
  ) <> 74 then
    raise exception
      'DS curriculum graph expected 74 questions with objectives.';
  end if;

end
$graph$;
