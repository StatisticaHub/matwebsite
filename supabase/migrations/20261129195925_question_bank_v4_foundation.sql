begin;

alter table public.academic_questions
  add column if not exists academic_level text not null default 'unclassified',
  add column if not exists assessment_mode text not null default 'single_item',
  add column if not exists response_mode text not null default 'mixed',
  add column if not exists rigor_level smallint,
  add column if not exists version_number integer not null default 1,
  add column if not exists supersedes_question_id uuid,
  add column if not exists research_notes text,
  add column if not exists authoring_standard text;

do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname='academic_questions_academic_level_check'
      and conrelid='public.academic_questions'::regclass
  ) then
    alter table public.academic_questions
      add constraint academic_questions_academic_level_check
      check (academic_level in (
        'unclassified','general','foundation','secondary',
        'introductory_undergraduate','intermediate_undergraduate',
        'advanced_undergraduate','masters','advanced_masters',
        'doctoral','research'
      ));
  end if;

  if not exists (
    select 1 from pg_constraint
    where conname='academic_questions_assessment_mode_check'
      and conrelid='public.academic_questions'::regclass
  ) then
    alter table public.academic_questions
      add constraint academic_questions_assessment_mode_check
      check (assessment_mode in (
        'single_item','multi_part_exam','derivation','proof','calculation',
        'interpretation','method_selection','model_critique','code_analysis',
        'simulation','research_design','replication','oral_viva','extended_project'
      ));
  end if;

  if not exists (
    select 1 from pg_constraint
    where conname='academic_questions_response_mode_check'
      and conrelid='public.academic_questions'::regclass
  ) then
    alter table public.academic_questions
      add constraint academic_questions_response_mode_check
      check (response_mode in (
        'mixed','single_select','multi_select','boolean','numeric',
        'short_text','structured_working','extended_written','code',
        'file_or_notebook','oral'
      ));
  end if;

  if not exists (
    select 1 from pg_constraint
    where conname='academic_questions_rigor_level_check'
      and conrelid='public.academic_questions'::regclass
  ) then
    alter table public.academic_questions
      add constraint academic_questions_rigor_level_check
      check (rigor_level is null or rigor_level between 1 and 5);
  end if;

  if not exists (
    select 1 from pg_constraint
    where conname='academic_questions_version_number_check'
      and conrelid='public.academic_questions'::regclass
  ) then
    alter table public.academic_questions
      add constraint academic_questions_version_number_check
      check (version_number > 0);
  end if;

  if not exists (
    select 1 from pg_constraint
    where conname='academic_questions_supersedes_question_id_fkey'
      and conrelid='public.academic_questions'::regclass
  ) then
    alter table public.academic_questions
      add constraint academic_questions_supersedes_question_id_fkey
      foreign key (supersedes_question_id)
      references public.academic_questions(id)
      on delete set null;
  end if;
end
$$;

create index if not exists academic_questions_academic_level_idx
  on public.academic_questions(academic_level,difficulty,cognitive_level);
create index if not exists academic_questions_assessment_mode_idx
  on public.academic_questions(assessment_mode,academic_level);
create index if not exists academic_questions_supersedes_idx
  on public.academic_questions(supersedes_question_id)
  where supersedes_question_id is not null;

create table if not exists public.academic_question_parts (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  question_id uuid not null references public.academic_questions(id) on delete cascade,
  part_key text not null,
  title text,
  prompt text not null,
  question_type text not null default 'extended_response'
    check (question_type in (
      'multiple_choice','true_false','short_answer','numeric','calculation',
      'interpretation','proof','code','extended_response'
    )),
  academic_level text check (
    academic_level is null or academic_level in (
      'general','foundation','secondary','introductory_undergraduate',
      'intermediate_undergraduate','advanced_undergraduate','masters',
      'advanced_masters','doctoral','research'
    )
  ),
  difficulty smallint check (difficulty is null or difficulty between 1 and 5),
  cognitive_level text check (
    cognitive_level is null or cognitive_level in (
      'remember','understand','apply','analyse','evaluate','create'
    )
  ),
  response_mode text not null default 'structured_working'
    check (response_mode in (
      'mixed','single_select','multi_select','boolean','numeric',
      'short_text','structured_working','extended_written','code',
      'file_or_notebook','oral'
    )),
  marks numeric check (marks is null or marks >= 0),
  estimated_minutes integer check (estimated_minutes is null or estimated_minutes > 0),
  sort_order integer not null default 0,
  source_note text,
  unique(question_id,part_key)
);
create index if not exists academic_question_parts_question_idx
  on public.academic_question_parts(question_id,sort_order);

create table if not exists public.academic_question_part_objectives (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  part_id uuid not null references public.academic_question_parts(id) on delete cascade,
  learning_objective_id uuid not null references public.academic_learning_objectives(id) on delete restrict,
  is_primary boolean not null default false,
  evidence_weight numeric not null default 1 check (evidence_weight > 0),
  unique(part_id,learning_objective_id)
);
create unique index if not exists academic_question_part_one_primary_objective_idx
  on public.academic_question_part_objectives(part_id) where is_primary=true;
create index if not exists academic_question_part_objectives_objective_idx
  on public.academic_question_part_objectives(learning_objective_id,part_id);

create table if not exists public.academic_question_part_options (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  part_id uuid not null references public.academic_question_parts(id) on delete cascade,
  option_key text not null,
  option_text text not null,
  is_correct boolean not null default false,
  explanation text,
  sort_order integer not null default 0,
  unique(part_id,option_key)
);
create index if not exists academic_question_part_options_order_idx
  on public.academic_question_part_options(part_id,sort_order);

create table if not exists public.academic_question_part_hints (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  part_id uuid not null references public.academic_question_parts(id) on delete cascade,
  hint_text text not null,
  hint_level smallint not null default 1 check (hint_level > 0),
  sort_order integer not null default 0,
  unique(part_id,sort_order)
);
create index if not exists academic_question_part_hints_level_idx
  on public.academic_question_part_hints(part_id,hint_level,sort_order);

create table if not exists public.academic_question_solution_steps (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  question_id uuid not null references public.academic_questions(id) on delete cascade,
  part_id uuid references public.academic_question_parts(id) on delete cascade,
  step_key text,
  title text,
  body text not null,
  marks_supported numeric check (marks_supported is null or marks_supported >= 0),
  sort_order integer not null default 0
);
create index if not exists academic_question_solution_steps_question_idx
  on public.academic_question_solution_steps(question_id,part_id,sort_order);

create table if not exists public.academic_question_rubric_criteria (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  question_id uuid not null references public.academic_questions(id) on delete cascade,
  part_id uuid references public.academic_question_parts(id) on delete cascade,
  criterion_key text,
  criterion_type text not null default 'reasoning'
    check (criterion_type in (
      'answer','method','derivation','reasoning','assumption','interpretation',
      'diagnostic','code','communication','research_judgement'
    )),
  criterion text not null,
  marks numeric not null default 0 check (marks >= 0),
  required boolean not null default true,
  sort_order integer not null default 0
);
create index if not exists academic_question_rubric_criteria_question_idx
  on public.academic_question_rubric_criteria(question_id,part_id,sort_order);

create table if not exists public.academic_question_assets (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  question_id uuid not null references public.academic_questions(id) on delete cascade,
  part_id uuid references public.academic_question_parts(id) on delete cascade,
  asset_type text not null check (asset_type in (
    'dataset','table','image','figure','code','output',
    'formula_sheet','reference_extract','other'
  )),
  title text,
  body_markdown text,
  asset_url text,
  metadata jsonb not null default '{}'::jsonb,
  sort_order integer not null default 0,
  check (body_markdown is not null or asset_url is not null)
);
create index if not exists academic_question_assets_question_idx
  on public.academic_question_assets(question_id,part_id,sort_order);

alter table public.academic_question_parts enable row level security;
alter table public.academic_question_part_objectives enable row level security;
alter table public.academic_question_part_options enable row level security;
alter table public.academic_question_part_hints enable row level security;
alter table public.academic_question_solution_steps enable row level security;
alter table public.academic_question_rubric_criteria enable row level security;
alter table public.academic_question_assets enable row level security;

revoke all on table public.academic_question_parts from anon,authenticated;
revoke all on table public.academic_question_part_objectives from anon,authenticated;
revoke all on table public.academic_question_part_options from anon,authenticated;
revoke all on table public.academic_question_part_hints from anon,authenticated;
revoke all on table public.academic_question_solution_steps from anon,authenticated;
revoke all on table public.academic_question_rubric_criteria from anon,authenticated;
revoke all on table public.academic_question_assets from anon,authenticated;

grant select,insert,update,delete on table public.academic_question_parts to service_role;
grant select,insert,update,delete on table public.academic_question_part_objectives to service_role;
grant select,insert,update,delete on table public.academic_question_part_options to service_role;
grant select,insert,update,delete on table public.academic_question_part_hints to service_role;
grant select,insert,update,delete on table public.academic_question_solution_steps to service_role;
grant select,insert,update,delete on table public.academic_question_rubric_criteria to service_role;
grant select,insert,update,delete on table public.academic_question_assets to service_role;

comment on column public.academic_questions.academic_level is
  'Explicit academic level. Legacy questions remain unclassified until academic QA; difficulty is not a substitute for academic level.';
comment on table public.academic_question_parts is
  'University-style subparts with their own marks, level, cognitive target and response mode.';
comment on table public.academic_question_part_objectives is
  'Maps a question part to exact learning objectives for part-level mastery evidence.';
comment on table public.academic_question_solution_steps is
  'Stepwise Markdown/LaTeX worked solutions for complete derivations and methods.';
comment on table public.academic_question_rubric_criteria is
  'Analytic question/part marking criteria for human and future AI-assisted assessment.';
comment on table public.academic_question_assets is
  'Structured datasets, tables, code, output, figures and other assessment assets.';

commit;
