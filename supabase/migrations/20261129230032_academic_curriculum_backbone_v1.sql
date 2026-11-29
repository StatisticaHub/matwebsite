-- ============================================================
-- MAT ACADEMIC CURRICULUM BACKBONE v1
-- Subjects -> Courses -> Modules -> Lessons -> Canonical Knowledge
-- + Teaching Intelligence + Assessments + Delivery Targets
--
-- Non-destructive.
-- Existing approved academic_subjects rows are not overwritten.
-- New curriculum records remain draft until human academic review.
-- ============================================================

begin;

-- ============================================================
-- 1. SUBJECT FAMILIES
-- Preserve existing Statistics row/status.
-- Add missing canonical families as draft.
-- ============================================================

with subject_seed (
  slug,
  name,
  description,
  lifecycle_status,
  sort_order
) as (
  values
    (
      'medical-statistics',
      'Medical Statistics',
      'Biostatistics, epidemiology, clinical research methodology and quantitative health-data science.',
      'draft',
      20
    ),
    (
      'mathematics',
      'Mathematics',
      'Pure and applied mathematical foundations supporting rigorous quantitative teaching, statistics and data science.',
      'draft',
      30
    ),
    (
      'bioinformatics',
      'Bioinformatics',
      'Computational biology, genomics, transcriptomics, omics analysis and reproducible biological data science.',
      'draft',
      40
    ),
    (
      'data-science',
      'Data Science',
      'Statistical computing, machine learning, data systems and responsible data-driven modelling.',
      'draft',
      50
    )
)
insert into public.academic_subjects (
  slug,
  name,
  description,
  lifecycle_status,
  sort_order
)
select
  s.slug,
  s.name,
  s.description,
  s.lifecycle_status,
  s.sort_order
from subject_seed s
where not exists (
  select 1
  from public.academic_subjects existing
  where existing.slug = s.slug
);


-- ============================================================
-- 2. COURSES
-- A full MAT university-level course has >= 30 substantial lessons.
-- ============================================================

create table if not exists public.academic_courses (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  subject_id uuid not null
    references public.academic_subjects(id)
    on delete restrict,

  slug text not null,
  code text not null,
  title text not null,
  description text,

  academic_level text not null
    check (
      academic_level in (
        'undergraduate',
        'postgraduate'
      )
    ),

  minimum_lessons integer not null default 30
    check (minimum_lessons >= 30),

  target_min_lessons integer not null default 36
    check (target_min_lessons >= 30),

  target_max_lessons integer not null default 48
    check (target_max_lessons >= target_min_lessons),

  prerequisites_note text,
  audience_note text,
  benchmark_note text,

  authoring_standard text not null
    default 'MAT University Course Standard v1',

  lifecycle_status text not null default 'draft'
    check (
      lifecycle_status in (
        'draft',
        'review',
        'approved',
        'published',
        'archived'
      )
    ),

  sort_order integer not null default 0,

  reviewed_at timestamptz,
  review_notes text,

  version_number integer not null default 1
    check (version_number > 0),

  supersedes_course_id uuid
    references public.academic_courses(id)
    on delete set null,

  unique (subject_id, slug),
  unique (code)
);

create index if not exists academic_courses_subject_level_idx
  on public.academic_courses(
    subject_id,
    academic_level,
    sort_order
  );

create index if not exists academic_courses_lifecycle_idx
  on public.academic_courses(
    lifecycle_status,
    updated_at desc
  );


-- ============================================================
-- 3. COURSE LEARNING OUTCOMES
-- ============================================================

create table if not exists public.academic_course_learning_outcomes (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),

  course_id uuid not null
    references public.academic_courses(id)
    on delete cascade,

  outcome text not null,

  outcome_type text not null default 'understand'
    check (
      outcome_type in (
        'understand',
        'apply',
        'analyse',
        'evaluate',
        'create',
        'teach',
        'diagnose'
      )
    ),

  sort_order integer not null default 0,

  unique (course_id, outcome)
);

create index if not exists academic_course_outcomes_course_idx
  on public.academic_course_learning_outcomes(
    course_id,
    sort_order
  );


-- ============================================================
-- 4. COURSE PREREQUISITES
-- ============================================================

create table if not exists public.academic_course_prerequisites (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),

  course_id uuid not null
    references public.academic_courses(id)
    on delete cascade,

  prerequisite_course_id uuid not null
    references public.academic_courses(id)
    on delete restrict,

  requirement_type text not null default 'recommended'
    check (
      requirement_type in (
        'required',
        'recommended',
        'helpful'
      )
    ),

  note text,

  sort_order integer not null default 0,

  check (course_id <> prerequisite_course_id),

  unique (course_id, prerequisite_course_id)
);


-- ============================================================
-- 5. COURSE MODULES
-- ============================================================

create table if not exists public.academic_course_modules (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  course_id uuid not null
    references public.academic_courses(id)
    on delete cascade,

  module_key text not null,
  title text not null,
  description text,

  learning_purpose text,
  prerequisites_note text,

  lifecycle_status text not null default 'draft'
    check (
      lifecycle_status in (
        'draft',
        'review',
        'approved',
        'published',
        'archived'
      )
    ),

  sort_order integer not null default 0,

  reviewed_at timestamptz,
  review_notes text,

  unique (course_id, module_key)
);

create index if not exists academic_course_modules_course_idx
  on public.academic_course_modules(
    course_id,
    sort_order
  );


-- ============================================================
-- 6. LESSONS
-- ============================================================

create table if not exists public.academic_lessons (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  module_id uuid not null
    references public.academic_course_modules(id)
    on delete cascade,

  slug text not null,
  lesson_number integer,
  title text not null,
  summary text,

  lesson_role text not null default 'core'
    check (
      lesson_role in (
        'core',
        'lab',
        'workshop',
        'problem_class',
        'case_study',
        'review',
        'viva',
        'project'
      )
    ),

  rigor_level smallint
    check (
      rigor_level is null
      or rigor_level between 1 and 5
    ),

  estimated_minutes integer
    check (
      estimated_minutes is null
      or estimated_minutes > 0
    ),

  prerequisites_note text,
  tutor_focus text,
  student_focus text,
  ai_teaching_note text,

  lifecycle_status text not null default 'draft'
    check (
      lifecycle_status in (
        'draft',
        'review',
        'approved',
        'published',
        'archived'
      )
    ),

  sort_order integer not null default 0,

  reviewed_at timestamptz,
  review_notes text,

  unique (module_id, slug),
  unique (module_id, lesson_number)
);

create index if not exists academic_lessons_module_idx
  on public.academic_lessons(
    module_id,
    sort_order
  );

create index if not exists academic_lessons_lifecycle_idx
  on public.academic_lessons(
    lifecycle_status,
    updated_at desc
  );


-- ============================================================
-- 7. LESSON -> CANONICAL CONCEPTS
-- ============================================================

create table if not exists public.academic_lesson_concepts (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),

  lesson_id uuid not null
    references public.academic_lessons(id)
    on delete cascade,

  concept_id uuid not null
    references public.academic_concepts(id)
    on delete restrict,

  is_primary boolean not null default false,
  sort_order integer not null default 0,

  unique (lesson_id, concept_id)
);

create unique index if not exists
  academic_lesson_one_primary_concept_idx
on public.academic_lesson_concepts(lesson_id)
where is_primary = true;

create index if not exists academic_lesson_concepts_concept_idx
  on public.academic_lesson_concepts(
    concept_id,
    lesson_id
  );


-- ============================================================
-- 8. LESSON -> EXISTING LEARNING OBJECTIVES
-- ============================================================

create table if not exists public.academic_lesson_objectives (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),

  lesson_id uuid not null
    references public.academic_lessons(id)
    on delete cascade,

  learning_objective_id uuid not null
    references public.academic_learning_objectives(id)
    on delete restrict,

  sort_order integer not null default 0,

  unique (lesson_id, learning_objective_id)
);

create index if not exists academic_lesson_objectives_lesson_idx
  on public.academic_lesson_objectives(
    lesson_id,
    sort_order
  );


-- ============================================================
-- 9. LESSON -> CANONICAL CONTENT BLOCKS
-- Reuses Knowledge Engine content instead of copying it.
-- ============================================================

create table if not exists public.academic_lesson_content_blocks (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),

  lesson_id uuid not null
    references public.academic_lessons(id)
    on delete cascade,

  content_block_id uuid not null
    references public.academic_content_blocks(id)
    on delete restrict,

  placement_role text not null default 'core'
    check (
      placement_role in (
        'core',
        'prerequisite',
        'worked_example',
        'proof',
        'computation',
        'practice',
        'extension',
        'further_reading'
      )
    ),

  sort_order integer not null default 0,

  note text,

  unique (lesson_id, content_block_id)
);

create index if not exists academic_lesson_blocks_lesson_idx
  on public.academic_lesson_content_blocks(
    lesson_id,
    sort_order
  );


-- ============================================================
-- 10. LESSON-SPECIFIC SECTIONS
-- Allows pedagogical sequencing / bridging content without
-- duplicating the canonical concept block itself.
-- ============================================================

create table if not exists public.academic_lesson_sections (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  lesson_id uuid not null
    references public.academic_lessons(id)
    on delete cascade,

  section_key text not null,
  section_type text not null
    check (
      section_type in (
        'orientation',
        'prerequisite_check',
        'motivation',
        'intuition',
        'theory',
        'derivation',
        'proof',
        'worked_example',
        'application',
        'computation',
        'misconception',
        'practice',
        'mastery_check',
        'summary',
        'extension',
        'reading'
      )
    ),

  title text,
  body text,

  linked_content_block_id uuid
    references public.academic_content_blocks(id)
    on delete set null,

  sort_order integer not null default 0,

  lifecycle_status text not null default 'draft'
    check (
      lifecycle_status in (
        'draft',
        'review',
        'approved',
        'published',
        'archived'
      )
    ),

  unique (lesson_id, section_key),

  check (
    nullif(btrim(coalesce(body, '')), '') is not null
    or linked_content_block_id is not null
  )
);

create index if not exists academic_lesson_sections_lesson_idx
  on public.academic_lesson_sections(
    lesson_id,
    sort_order
  );


-- ============================================================
-- 11. TEACHING INTELLIGENCE
-- One record is scoped to exactly one course/module/lesson/concept.
-- ============================================================

create table if not exists public.academic_teaching_intelligence (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  course_id uuid
    references public.academic_courses(id)
    on delete cascade,

  module_id uuid
    references public.academic_course_modules(id)
    on delete cascade,

  lesson_id uuid
    references public.academic_lessons(id)
    on delete cascade,

  concept_id uuid
    references public.academic_concepts(id)
    on delete cascade,

  intelligence_type text not null
    check (
      intelligence_type in (
        'teaching_strategy',
        'explanation_variant',
        'misconception',
        'diagnostic_question',
        'intervention_strategy',
        'socratic_sequence',
        'example_ladder',
        'mastery_criterion',
        'tutor_calibration',
        'ai_policy_note'
      )
    ),

  title text,
  body text not null,

  intended_for text not null default 'tutor_and_ai'
    check (
      intended_for in (
        'tutor',
        'ai',
        'tutor_and_ai'
      )
    ),

  learner_level text,
  trigger_note text,
  response_note text,

  rigor_level smallint
    check (
      rigor_level is null
      or rigor_level between 1 and 5
    ),

  lifecycle_status text not null default 'draft'
    check (
      lifecycle_status in (
        'draft',
        'review',
        'approved',
        'published',
        'archived'
      )
    ),

  sort_order integer not null default 0,

  reviewed_at timestamptz,
  review_notes text,

  check (
    num_nonnulls(
      course_id,
      module_id,
      lesson_id,
      concept_id
    ) = 1
  )
);

create index if not exists academic_teaching_intelligence_course_idx
  on public.academic_teaching_intelligence(course_id)
  where course_id is not null;

create index if not exists academic_teaching_intelligence_module_idx
  on public.academic_teaching_intelligence(module_id)
  where module_id is not null;

create index if not exists academic_teaching_intelligence_lesson_idx
  on public.academic_teaching_intelligence(lesson_id)
  where lesson_id is not null;

create index if not exists academic_teaching_intelligence_concept_idx
  on public.academic_teaching_intelligence(concept_id)
  where concept_id is not null;


-- ============================================================
-- 12. COURSE / MODULE ASSESSMENTS
-- ============================================================

create table if not exists public.academic_course_assessments (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  course_id uuid not null
    references public.academic_courses(id)
    on delete cascade,

  module_id uuid
    references public.academic_course_modules(id)
    on delete cascade,

  slug text not null,
  title text not null,

  assessment_type text not null
    check (
      assessment_type in (
        'diagnostic',
        'lesson_mastery',
        'problem_set',
        'coding_lab',
        'case_study',
        'midterm',
        'final_exam',
        'oral_viva',
        'extended_project',
        'research_critique',
        'replication'
      )
    ),

  description text,

  marks numeric
    check (
      marks is null
      or marks >= 0
    ),

  estimated_minutes integer
    check (
      estimated_minutes is null
      or estimated_minutes > 0
    ),

  lifecycle_status text not null default 'draft'
    check (
      lifecycle_status in (
        'draft',
        'review',
        'approved',
        'published',
        'archived'
      )
    ),

  sort_order integer not null default 0,

  reviewed_at timestamptz,
  review_notes text,

  unique (course_id, slug)
);

-- PostgreSQL CHECK constraints cannot contain subqueries.
-- Replace the cross-course module guard with a trigger-free composite FK.

alter table public.academic_course_modules
  add constraint academic_course_modules_id_course_unique
  unique (id, course_id);

alter table public.academic_course_assessments
  drop constraint if exists academic_course_assessments_module_course_fkey;

alter table public.academic_course_assessments
  add constraint academic_course_assessments_module_course_fkey
  foreign key (module_id, course_id)
  references public.academic_course_modules(id, course_id)
  on delete cascade;

create index if not exists academic_course_assessments_course_idx
  on public.academic_course_assessments(
    course_id,
    sort_order
  );


-- ============================================================
-- 13. ASSESSMENT -> EXISTING QUESTION BANK
-- ============================================================

create table if not exists public.academic_course_assessment_questions (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),

  assessment_id uuid not null
    references public.academic_course_assessments(id)
    on delete cascade,

  question_id uuid not null
    references public.academic_questions(id)
    on delete restrict,

  section_label text,
  required boolean not null default true,

  marks_override numeric
    check (
      marks_override is null
      or marks_override >= 0
    ),

  sort_order integer not null default 0,

  unique (assessment_id, question_id)
);

create index if not exists academic_course_assessment_questions_idx
  on public.academic_course_assessment_questions(
    assessment_id,
    sort_order
  );


-- ============================================================
-- 14. DELIVERY TARGETS
-- Governance status and audience deployment are separate.
-- ============================================================

create table if not exists public.academic_delivery_targets (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),

  key text not null unique
    check (
      key in (
        'tutor_training',
        'ai_tutor',
        'student_learning',
        'public_learn'
      )
    ),

  name text not null,
  description text,
  sort_order integer not null default 0,
  active boolean not null default true
);

insert into public.academic_delivery_targets (
  key,
  name,
  description,
  sort_order,
  active
)
values
  (
    'tutor_training',
    'Tutor training',
    'Internal human-tutor subject mastery, pedagogy, diagnostics and certification.',
    10,
    true
  ),
  (
    'ai_tutor',
    'AI Tutor',
    'Approved knowledge and teaching intelligence available to the AI tutoring runtime.',
    20,
    true
  ),
  (
    'student_learning',
    'Student learning',
    'Authenticated learner-facing course lessons, examples, practice and assessments.',
    30,
    true
  ),
  (
    'public_learn',
    'Public Learn',
    'Selected approved educational material available through the public learning experience.',
    40,
    true
  )
on conflict (key) do update
set
  name = excluded.name,
  description = excluded.description,
  sort_order = excluded.sort_order,
  active = excluded.active;


-- ============================================================
-- 15. DELIVERY BINDINGS
-- Exactly one asset per row, with real foreign keys.
-- ============================================================

create table if not exists public.academic_delivery_bindings (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  target_id uuid not null
    references public.academic_delivery_targets(id)
    on delete cascade,

  course_id uuid
    references public.academic_courses(id)
    on delete cascade,

  module_id uuid
    references public.academic_course_modules(id)
    on delete cascade,

  lesson_id uuid
    references public.academic_lessons(id)
    on delete cascade,

  content_block_id uuid
    references public.academic_content_blocks(id)
    on delete cascade,

  question_id uuid
    references public.academic_questions(id)
    on delete cascade,

  assessment_id uuid
    references public.academic_course_assessments(id)
    on delete cascade,

  teaching_intelligence_id uuid
    references public.academic_teaching_intelligence(id)
    on delete cascade,

  enabled boolean not null default true,
  note text,

  check (
    num_nonnulls(
      course_id,
      module_id,
      lesson_id,
      content_block_id,
      question_id,
      assessment_id,
      teaching_intelligence_id
    ) = 1
  )
);

create unique index if not exists
  academic_delivery_binding_course_unique
on public.academic_delivery_bindings(target_id, course_id)
where course_id is not null;

create unique index if not exists
  academic_delivery_binding_module_unique
on public.academic_delivery_bindings(target_id, module_id)
where module_id is not null;

create unique index if not exists
  academic_delivery_binding_lesson_unique
on public.academic_delivery_bindings(target_id, lesson_id)
where lesson_id is not null;

create unique index if not exists
  academic_delivery_binding_block_unique
on public.academic_delivery_bindings(target_id, content_block_id)
where content_block_id is not null;

create unique index if not exists
  academic_delivery_binding_question_unique
on public.academic_delivery_bindings(target_id, question_id)
where question_id is not null;

create unique index if not exists
  academic_delivery_binding_assessment_unique
on public.academic_delivery_bindings(target_id, assessment_id)
where assessment_id is not null;

create unique index if not exists
  academic_delivery_binding_teaching_unique
on public.academic_delivery_bindings(target_id, teaching_intelligence_id)
where teaching_intelligence_id is not null;


-- ============================================================
-- 16. RLS + PRIVILEGES
-- Internal/admin-only at v1.
-- Student/public access will be introduced through explicit
-- delivery endpoints/policies in a later reviewed migration.
-- ============================================================

alter table public.academic_courses enable row level security;
alter table public.academic_course_learning_outcomes enable row level security;
alter table public.academic_course_prerequisites enable row level security;
alter table public.academic_course_modules enable row level security;
alter table public.academic_lessons enable row level security;
alter table public.academic_lesson_concepts enable row level security;
alter table public.academic_lesson_objectives enable row level security;
alter table public.academic_lesson_content_blocks enable row level security;
alter table public.academic_lesson_sections enable row level security;
alter table public.academic_teaching_intelligence enable row level security;
alter table public.academic_course_assessments enable row level security;
alter table public.academic_course_assessment_questions enable row level security;
alter table public.academic_delivery_targets enable row level security;
alter table public.academic_delivery_bindings enable row level security;

revoke all on table
  public.academic_courses,
  public.academic_course_learning_outcomes,
  public.academic_course_prerequisites,
  public.academic_course_modules,
  public.academic_lessons,
  public.academic_lesson_concepts,
  public.academic_lesson_objectives,
  public.academic_lesson_content_blocks,
  public.academic_lesson_sections,
  public.academic_teaching_intelligence,
  public.academic_course_assessments,
  public.academic_course_assessment_questions,
  public.academic_delivery_targets,
  public.academic_delivery_bindings
from anon, authenticated;

grant select, insert, update, delete on table
  public.academic_courses,
  public.academic_course_learning_outcomes,
  public.academic_course_prerequisites,
  public.academic_course_modules,
  public.academic_lessons,
  public.academic_lesson_concepts,
  public.academic_lesson_objectives,
  public.academic_lesson_content_blocks,
  public.academic_lesson_sections,
  public.academic_teaching_intelligence,
  public.academic_course_assessments,
  public.academic_course_assessment_questions,
  public.academic_delivery_targets,
  public.academic_delivery_bindings
to service_role;


-- ============================================================
-- 17. COMMENTS
-- ============================================================

comment on table public.academic_courses is
  'MAT university-level UG/PG course catalogue. Full courses require at least 30 substantial lessons and are reusable for tutor training, AI teaching and learner delivery.';

comment on table public.academic_course_modules is
  'Ordered modules within a MAT academic course.';

comment on table public.academic_lessons is
  'Substantial course lessons used to train MAT tutors, guide AI teaching and support future student learning.';

comment on table public.academic_lesson_concepts is
  'Maps course lessons to canonical Knowledge Engine concepts without duplicating subject knowledge.';

comment on table public.academic_lesson_content_blocks is
  'Maps course lessons to canonical scholarly content blocks in the MAT Knowledge Engine.';

comment on table public.academic_lesson_sections is
  'Course-specific pedagogical sequencing and bridging sections around canonical academic content.';

comment on table public.academic_teaching_intelligence is
  'Structured pedagogy for human tutors and AI Tutor: explanations, misconceptions, diagnostics, interventions, Socratic sequences and mastery criteria.';

comment on table public.academic_course_assessments is
  'Course/module assessment containers that assemble canonical Question Bank questions into diagnostics, problem sets, exams, vivas and projects.';

comment on table public.academic_delivery_targets is
  'Canonical MAT academic delivery destinations: tutor training, AI Tutor, student learning and Public Learn.';

comment on table public.academic_delivery_bindings is
  'Independent delivery permissions binding one academic asset to one delivery target.';


-- ============================================================
-- 18. VERIFICATION GATE
-- ============================================================

do $verify$
declare
  v_subjects integer;
  v_targets integer;
  v_tables integer;
  v_rls integer;
begin
  select count(*)
  into v_subjects
  from public.academic_subjects
  where slug in (
    'statistics',
    'medical-statistics',
    'mathematics',
    'bioinformatics',
    'data-science'
  );

  if v_subjects <> 5 then
    raise exception
      'Academic curriculum verification failed: expected 5 canonical subject families, found %.',
      v_subjects;
  end if;

  select count(*)
  into v_targets
  from public.academic_delivery_targets
  where key in (
    'tutor_training',
    'ai_tutor',
    'student_learning',
    'public_learn'
  );

  if v_targets <> 4 then
    raise exception
      'Academic curriculum verification failed: expected 4 delivery targets, found %.',
      v_targets;
  end if;

  select count(*)
  into v_tables
  from information_schema.tables
  where table_schema = 'public'
    and table_name in (
      'academic_courses',
      'academic_course_learning_outcomes',
      'academic_course_prerequisites',
      'academic_course_modules',
      'academic_lessons',
      'academic_lesson_concepts',
      'academic_lesson_objectives',
      'academic_lesson_content_blocks',
      'academic_lesson_sections',
      'academic_teaching_intelligence',
      'academic_course_assessments',
      'academic_course_assessment_questions',
      'academic_delivery_targets',
      'academic_delivery_bindings'
    );

  if v_tables <> 14 then
    raise exception
      'Academic curriculum verification failed: expected 14 curriculum tables, found %.',
      v_tables;
  end if;

  select count(*)
  into v_rls
  from pg_tables
  where schemaname = 'public'
    and tablename in (
      'academic_courses',
      'academic_course_learning_outcomes',
      'academic_course_prerequisites',
      'academic_course_modules',
      'academic_lessons',
      'academic_lesson_concepts',
      'academic_lesson_objectives',
      'academic_lesson_content_blocks',
      'academic_lesson_sections',
      'academic_teaching_intelligence',
      'academic_course_assessments',
      'academic_course_assessment_questions',
      'academic_delivery_targets',
      'academic_delivery_bindings'
    )
    and rowsecurity = true;

  if v_rls <> 14 then
    raise exception
      'Academic curriculum verification failed: expected RLS on 14 tables, found %.',
      v_rls;
  end if;
end;
$verify$;

commit;
