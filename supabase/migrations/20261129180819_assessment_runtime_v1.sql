-- MAT Assessment & Mastery Engine v1
-- Layer 2: reusable assessments, assignments, attempts, immutable presentation snapshots,
-- responses and event telemetry.
-- The runtime is deliberately reusable across tutoring, Academy and AI Tutor surfaces.

begin;

create table if not exists public.academic_assessments (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  slug text not null unique,
  title text not null,
  description text,
  instructions text,

  assessment_type text not null default 'practice'
    check (assessment_type in (
      'diagnostic','practice','quiz','homework','checkpoint',
      'mock_exam','exam','adaptive','ai_tutor_check'
    )),

  delivery_mode text not null default 'fixed'
    check (delivery_mode in ('fixed','random','adaptive','generated')),

  lifecycle_status text not null default 'draft'
    check (lifecycle_status in ('draft','review','approved','published','archived')),

  subject text,
  academic_level text,
  definition_version integer not null default 1
    check (definition_version > 0),

  time_limit_minutes integer
    check (time_limit_minutes is null or time_limit_minutes > 0),

  max_attempts integer
    check (max_attempts is null or max_attempts > 0),

  pass_threshold numeric(5,2)
    check (pass_threshold is null or pass_threshold between 0 and 100),

  randomise_questions boolean not null default false,
  randomise_options boolean not null default false,
  allow_hints boolean not null default true,

  solution_release_policy text not null default 'after_attempt'
    check (solution_release_policy in ('never','after_question','after_attempt','after_due','always')),

  feedback_policy text not null default 'full'
    check (feedback_policy in ('none','score_only','summary','full')),

  created_by_user_id uuid
    references auth.users(id)
    on delete set null,

  source_note text,
  config jsonb not null default '{}'::jsonb
);

create index if not exists academic_assessments_status_idx
  on public.academic_assessments(lifecycle_status, assessment_type, updated_at desc);

comment on table public.academic_assessments is
  'Reusable MAT assessment definitions. Designed for tutoring assignments, Academy courses, diagnostics, adaptive testing and AI Tutor checks.';


create table if not exists public.academic_assessment_sections (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),

  assessment_id uuid not null
    references public.academic_assessments(id)
    on delete cascade,

  title text not null,
  instructions text,
  sort_order integer not null default 0,

  marks_target numeric(10,2)
    check (marks_target is null or marks_target >= 0),

  question_count_target integer
    check (question_count_target is null or question_count_target > 0),

  selection_strategy text not null default 'fixed'
    check (selection_strategy in ('fixed','random','adaptive')),

  difficulty_min smallint
    check (difficulty_min is null or difficulty_min between 1 and 5),

  difficulty_max smallint
    check (difficulty_max is null or difficulty_max between 1 and 5),

  config jsonb not null default '{}'::jsonb,

  check (
    difficulty_min is null
    or difficulty_max is null
    or difficulty_min <= difficulty_max
  ),

  unique (assessment_id, sort_order),
  unique (id, assessment_id)
);


create table if not exists public.academic_assessment_items (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),

  assessment_id uuid not null
    references public.academic_assessments(id)
    on delete cascade,

  section_id uuid,

  question_id uuid not null
    references public.academic_questions(id)
    on delete restrict,

  sort_order integer not null default 0,

  marks_override numeric(10,2)
    check (marks_override is null or marks_override > 0),

  required boolean not null default true,

  selection_weight numeric(10,4) not null default 1
    check (selection_weight > 0),

  item_role text not null default 'core'
    check (item_role in ('core','optional','anchor','challenge','diagnostic')),

  config jsonb not null default '{}'::jsonb,

  constraint academic_assessment_items_section_fk
    foreign key (section_id, assessment_id)
    references public.academic_assessment_sections(id, assessment_id)
    on delete cascade,

  unique (assessment_id, question_id)
);

create index if not exists academic_assessment_items_order_idx
  on public.academic_assessment_items(assessment_id, section_id, sort_order);

create index if not exists academic_assessment_items_question_idx
  on public.academic_assessment_items(question_id, assessment_id);


create table if not exists public.learner_assessment_assignments (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  assessment_id uuid not null
    references public.academic_assessments(id)
    on delete restrict,

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  context_id uuid
    references public.learning_contexts(id)
    on delete set null,

  homework_id uuid
    references public.homework(id)
    on delete set null,

  assigned_by_tutor_id uuid
    references public.tutors(id)
    on delete set null,

  assigned_by_user_id uuid
    references auth.users(id)
    on delete set null,

  source_kind text not null default 'admin'
    check (source_kind in ('admin','tutor','homework','academy','ai_tutor','system','self')),

  assigned_at timestamptz not null default now(),
  available_from timestamptz,
  due_at timestamptz,

  status text not null default 'assigned'
    check (status in ('assigned','available','started','submitted','completed','expired','cancelled')),

  attempt_limit_override integer
    check (attempt_limit_override is null or attempt_limit_override > 0),

  config jsonb not null default '{}'::jsonb,

  check (due_at is null or available_from is null or due_at >= available_from)
);

create index if not exists learner_assessment_assignments_learner_idx
  on public.learner_assessment_assignments(learner_id, status, due_at, assigned_at desc);

create index if not exists learner_assessment_assignments_context_idx
  on public.learner_assessment_assignments(context_id, status)
  where context_id is not null;


create table if not exists public.learner_assessment_attempts (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  assignment_id uuid
    references public.learner_assessment_assignments(id)
    on delete set null,

  assessment_id uuid not null
    references public.academic_assessments(id)
    on delete restrict,

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  context_id uuid
    references public.learning_contexts(id)
    on delete set null,

  assessment_version integer not null default 1
    check (assessment_version > 0),

  attempt_number integer not null default 1
    check (attempt_number > 0),

  status text not null default 'in_progress'
    check (status in ('in_progress','submitted','scored','reviewed','abandoned','invalidated')),

  grading_status text not null default 'ungraded'
    check (grading_status in ('ungraded','auto_scored','needs_review','scored')),

  started_at timestamptz not null default now(),
  submitted_at timestamptz,
  scored_at timestamptz,
  duration_seconds integer
    check (duration_seconds is null or duration_seconds >= 0),

  raw_score numeric(12,4)
    check (raw_score is null or raw_score >= 0),
  max_score numeric(12,4)
    check (max_score is null or max_score >= 0),

  percent_score numeric(6,3)
    check (percent_score is null or percent_score between 0 and 100),

  passed boolean,

  question_order jsonb not null default '[]'::jsonb,
  adaptive_state jsonb not null default '{}'::jsonb,
  delivery_context jsonb not null default '{}'::jsonb,
  integrity_flags jsonb not null default '[]'::jsonb,

  unique (id, learner_id),
  unique (id, assessment_id),

  check (submitted_at is null or submitted_at >= started_at),
  check (scored_at is null or scored_at >= started_at)
);

create unique index if not exists learner_assessment_attempts_assignment_number_uidx
  on public.learner_assessment_attempts(assignment_id, attempt_number)
  where assignment_id is not null;

create index if not exists learner_assessment_attempts_learner_idx
  on public.learner_assessment_attempts(learner_id, started_at desc);

create index if not exists learner_assessment_attempts_status_idx
  on public.learner_assessment_attempts(status, grading_status, started_at desc);


create table if not exists public.learner_assessment_attempt_items (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),

  attempt_id uuid not null,

  assessment_id uuid not null
    references public.academic_assessments(id)
    on delete restrict,

  section_id uuid,

  question_id uuid
    references public.academic_questions(id)
    on delete set null,

  source_kind text not null default 'question_bank'
    check (source_kind in ('question_bank','generated','manual')),

  sequence_number integer not null
    check (sequence_number > 0),

  marks_available numeric(10,2) not null default 1
    check (marks_available > 0),

  difficulty_snapshot smallint
    check (difficulty_snapshot is null or difficulty_snapshot between 1 and 5),

  question_type_snapshot text not null,
  prompt_snapshot text not null,
  options_snapshot jsonb not null default '[]'::jsonb,

  variant_key text,
  variant_parameters jsonb not null default '{}'::jsonb,

  selection_reason text,
  selection_score numeric(12,6),
  selector_version text,

  presented_at timestamptz,
  answered_at timestamptz,
  metadata jsonb not null default '{}'::jsonb,

  constraint learner_assessment_attempt_items_attempt_fk
    foreign key (attempt_id, assessment_id)
    references public.learner_assessment_attempts(id, assessment_id)
    on delete cascade,

  constraint learner_assessment_attempt_items_section_fk
    foreign key (section_id, assessment_id)
    references public.academic_assessment_sections(id, assessment_id)
    on delete restrict,

  unique (attempt_id, sequence_number),
  unique (attempt_id, question_id),
  unique (id, attempt_id)
);

create index if not exists learner_assessment_attempt_items_question_idx
  on public.learner_assessment_attempt_items(question_id, attempt_id)
  where question_id is not null;


-- Snapshot mappings preserve exactly what skill the item tested at presentation time,
-- even if canonical question mappings evolve later. They also support generated AI items.
create table if not exists public.learner_assessment_attempt_item_concepts (
  attempt_item_id uuid not null
    references public.learner_assessment_attempt_items(id)
    on delete cascade,

  concept_id uuid not null
    references public.academic_concepts(id)
    on delete restrict,

  is_primary boolean not null default false,
  sort_order integer not null default 0,

  primary key (attempt_item_id, concept_id)
);

create unique index if not exists learner_attempt_item_one_primary_concept_idx
  on public.learner_assessment_attempt_item_concepts(attempt_item_id)
  where is_primary = true;


create table if not exists public.learner_assessment_attempt_item_objectives (
  attempt_item_id uuid not null
    references public.learner_assessment_attempt_items(id)
    on delete cascade,

  learning_objective_id uuid not null
    references public.academic_learning_objectives(id)
    on delete restrict,

  sort_order integer not null default 0,

  primary key (attempt_item_id, learning_objective_id)
);

create index if not exists learner_attempt_item_objective_idx
  on public.learner_assessment_attempt_item_objectives(learning_objective_id, attempt_item_id);


create table if not exists public.learner_assessment_responses (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  attempt_item_id uuid not null unique,
  attempt_id uuid not null,
  learner_id uuid not null,

  response_text text,
  response_json jsonb not null default '{}'::jsonb,
  selected_option_keys text[] not null default '{}',
  numeric_response numeric,

  submitted_at timestamptz,
  is_final boolean not null default true,

  time_spent_seconds integer
    check (time_spent_seconds is null or time_spent_seconds >= 0),

  score_awarded numeric(10,4)
    check (score_awarded is null or score_awarded >= 0),
  max_score numeric(10,4)
    check (max_score is null or max_score > 0),

  is_correct boolean,

  confidence_rating smallint
    check (confidence_rating is null or confidence_rating between 1 and 5),

  perceived_difficulty smallint
    check (perceived_difficulty is null or perceived_difficulty between 1 and 5),

  hints_used integer not null default 0
    check (hints_used >= 0),

  solution_viewed boolean not null default false,

  assistance_level numeric(5,4) not null default 0
    check (assistance_level between 0 and 1),

  grading_method text
    check (grading_method is null or grading_method in ('auto','human','hybrid','ai_assisted')),

  grading_status text not null default 'ungraded'
    check (grading_status in ('ungraded','auto_scored','needs_review','scored')),

  grader_user_id uuid
    references auth.users(id)
    on delete set null,

  grader_notes text,
  rubric_evidence jsonb not null default '{}'::jsonb,
  feedback jsonb not null default '{}'::jsonb,
  graded_at timestamptz,

  constraint learner_assessment_responses_attempt_item_fk
    foreign key (attempt_item_id, attempt_id)
    references public.learner_assessment_attempt_items(id, attempt_id)
    on delete cascade,

  constraint learner_assessment_responses_attempt_learner_fk
    foreign key (attempt_id, learner_id)
    references public.learner_assessment_attempts(id, learner_id)
    on delete cascade,

  check (
    score_awarded is null
    or max_score is null
    or (score_awarded >= 0 and score_awarded <= max_score)
  )
);

create index if not exists learner_assessment_responses_learner_idx
  on public.learner_assessment_responses(learner_id, submitted_at desc);

create index if not exists learner_assessment_responses_grading_idx
  on public.learner_assessment_responses(grading_status, updated_at desc);


create table if not exists public.learner_assessment_response_events (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),

  response_id uuid not null
    references public.learner_assessment_responses(id)
    on delete cascade,

  attempt_id uuid not null
    references public.learner_assessment_attempts(id)
    on delete cascade,

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  event_type text not null
    check (event_type in (
      'response_started','answer_changed','hint_requested','hint_viewed',
      'solution_viewed','submitted','graded','feedback_viewed'
    )),

  event_at timestamptz not null default now(),
  payload jsonb not null default '{}'::jsonb
);

create index if not exists learner_assessment_response_events_response_idx
  on public.learner_assessment_response_events(response_id, event_at);

create index if not exists learner_assessment_response_events_learner_idx
  on public.learner_assessment_response_events(learner_id, event_at desc);


-- Server-side helper: snapshot canonical concept/objective mappings onto an attempt item.
-- Generated/manual items can instead be mapped explicitly by application code.
create or replace function public.mat_snapshot_attempt_item_mappings(
  p_attempt_item_id uuid
)
returns void
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_question_id uuid;
begin
  select question_id
  into v_question_id
  from public.learner_assessment_attempt_items
  where id = p_attempt_item_id;

  if v_question_id is null then
    return;
  end if;

  insert into public.learner_assessment_attempt_item_concepts (
    attempt_item_id,
    concept_id,
    is_primary,
    sort_order
  )
  select
    p_attempt_item_id,
    aqc.concept_id,
    aqc.is_primary,
    aqc.sort_order
  from public.academic_question_concepts aqc
  where aqc.question_id = v_question_id
  on conflict (attempt_item_id, concept_id) do nothing;

  insert into public.learner_assessment_attempt_item_objectives (
    attempt_item_id,
    learning_objective_id,
    sort_order
  )
  select
    p_attempt_item_id,
    aqo.learning_objective_id,
    (row_number() over (order by aqo.learning_objective_id))::integer
  from public.academic_question_objectives aqo
  where aqo.question_id = v_question_id
  on conflict (attempt_item_id, learning_objective_id) do nothing;
end
$$;

revoke all on function public.mat_snapshot_attempt_item_mappings(uuid) from PUBLIC, anon, authenticated;
grant execute on function public.mat_snapshot_attempt_item_mappings(uuid) to service_role;


-- Initial security posture mirrors the existing Knowledge Engine and delivery layer:
-- server/service-role only. Student-facing access can later be exposed through carefully
-- tested RLS policies or trusted server actions without weakening the data model.
alter table public.academic_assessments enable row level security;
alter table public.academic_assessment_sections enable row level security;
alter table public.academic_assessment_items enable row level security;
alter table public.learner_assessment_assignments enable row level security;
alter table public.learner_assessment_attempts enable row level security;
alter table public.learner_assessment_attempt_items enable row level security;
alter table public.learner_assessment_attempt_item_concepts enable row level security;
alter table public.learner_assessment_attempt_item_objectives enable row level security;
alter table public.learner_assessment_responses enable row level security;
alter table public.learner_assessment_response_events enable row level security;

revoke all on table public.academic_assessments from anon, authenticated;
revoke all on table public.academic_assessment_sections from anon, authenticated;
revoke all on table public.academic_assessment_items from anon, authenticated;
revoke all on table public.learner_assessment_assignments from anon, authenticated;
revoke all on table public.learner_assessment_attempts from anon, authenticated;
revoke all on table public.learner_assessment_attempt_items from anon, authenticated;
revoke all on table public.learner_assessment_attempt_item_concepts from anon, authenticated;
revoke all on table public.learner_assessment_attempt_item_objectives from anon, authenticated;
revoke all on table public.learner_assessment_responses from anon, authenticated;
revoke all on table public.learner_assessment_response_events from anon, authenticated;

grant select, insert, update, delete on table public.academic_assessments to service_role;
grant select, insert, update, delete on table public.academic_assessment_sections to service_role;
grant select, insert, update, delete on table public.academic_assessment_items to service_role;
grant select, insert, update, delete on table public.learner_assessment_assignments to service_role;
grant select, insert, update, delete on table public.learner_assessment_attempts to service_role;
grant select, insert, update, delete on table public.learner_assessment_attempt_items to service_role;
grant select, insert, update, delete on table public.learner_assessment_attempt_item_concepts to service_role;
grant select, insert, update, delete on table public.learner_assessment_attempt_item_objectives to service_role;
grant select, insert, update, delete on table public.learner_assessment_responses to service_role;
grant select, insert, update, delete on table public.learner_assessment_response_events to service_role;

comment on table public.learner_assessment_attempt_items is
  'Immutable-at-presentation assessment item snapshot. Preserves question text, type, difficulty, variants and selection provenance for reproducibility and future adaptive/AI delivery.';

comment on table public.learner_assessment_attempt_item_objectives is
  'Objective snapshot for each presented item. This is the historical skill contract used by the mastery engine and also supports runtime-generated AI questions.';

comment on table public.learner_assessment_response_events is
  'Fine-grained learning interaction telemetry such as hint use and answer changes. Intended to improve future adaptive selection and AI Tutor reasoning without changing canonical question content.';


do $$
begin
  if to_regclass('public.academic_assessments') is null then
    raise exception 'academic_assessments was not created';
  end if;
  if to_regclass('public.learner_assessment_attempts') is null then
    raise exception 'learner_assessment_attempts was not created';
  end if;
  if to_regclass('public.learner_assessment_responses') is null then
    raise exception 'learner_assessment_responses was not created';
  end if;
end
$$;

commit;
