-- ============================================================
-- MAT Interactive Coding Runtime v1
--
-- Reusable executable coding activities for academic lessons.
--
-- Runtime execution occurs in-browser:
--   Python -> Pyodide
--   R      -> webR
--
-- This migration stores academic coding activity definitions.
-- It does not execute arbitrary code in PostgreSQL.
-- ============================================================

begin;


create table if not exists public.academic_code_exercises (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  lesson_id uuid not null
    references public.academic_lessons(id)
    on delete cascade,

  section_id uuid
    references public.academic_lesson_sections(id)
    on delete cascade,

  slug text not null,

  title text not null,

  instructions text,

  allow_python boolean not null default false,
  allow_r boolean not null default false,

  default_language text not null default 'python'
    check (
      default_language in (
        'python',
        'r'
      )
    ),

  python_starter_code text,
  r_starter_code text,

  expected_output text,

  python_test_code text,
  r_test_code text,

  package_manifest jsonb not null default '{}'::jsonb,

  execution_timeout_ms integer not null default 15000
    check (
      execution_timeout_ms between 1000 and 120000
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

  constraint academic_code_exercises_language_check
    check (
      allow_python = true
      or allow_r = true
    ),

  constraint academic_code_exercises_default_python_check
    check (
      default_language <> 'python'
      or allow_python = true
    ),

  constraint academic_code_exercises_default_r_check
    check (
      default_language <> 'r'
      or allow_r = true
    ),

  unique (lesson_id, slug)
);


create index if not exists
  academic_code_exercises_lesson_idx
on public.academic_code_exercises(
  lesson_id,
  sort_order
);


create index if not exists
  academic_code_exercises_section_idx
on public.academic_code_exercises(
  section_id,
  sort_order
)
where section_id is not null;


comment on table public.academic_code_exercises is
  'Executable Python/R learning activities attached to canonical MAT academic lessons. Runtime execution occurs client-side through approved browser runtimes.';


comment on column public.academic_code_exercises.section_id is
  'Optional scholarly lesson section after which the coding activity should be displayed. NULL places the exercise after the lesson sections.';


comment on column public.academic_code_exercises.package_manifest is
  'Declarative package/runtime requirements for the exercise. This field does not execute package installation commands directly.';


-- ------------------------------------------------------------
-- Security
--
-- Student delivery is server-rendered through MAT portal logic.
-- No direct browser Data API access is granted here.
-- ------------------------------------------------------------

alter table public.academic_code_exercises
  enable row level security;


-- Explicitly remove direct Data API table access.
revoke all
on table public.academic_code_exercises
from anon, authenticated;


-- ------------------------------------------------------------
-- updated_at
-- ------------------------------------------------------------

create or replace function public.mat_set_academic_code_exercise_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = public
as $function$
begin
  new.updated_at = now();
  return new;
end;
$function$;


drop trigger if exists
  academic_code_exercises_set_updated_at
on public.academic_code_exercises;


create trigger
  academic_code_exercises_set_updated_at
before update
on public.academic_code_exercises
for each row
execute function
  public.mat_set_academic_code_exercise_updated_at();


-- ------------------------------------------------------------
-- Prevent accidental section / lesson mismatch.
-- ------------------------------------------------------------

create or replace function public.mat_validate_code_exercise_section()
returns trigger
language plpgsql
security invoker
set search_path = public
as $function$
begin
  if new.section_id is not null
     and not exists (
       select 1
       from public.academic_lesson_sections s
       where s.id = new.section_id
         and s.lesson_id = new.lesson_id
     )
  then
    raise exception
      'Coding exercise section must belong to the same lesson.';
  end if;

  return new;
end;
$function$;


drop trigger if exists
  academic_code_exercises_validate_section
on public.academic_code_exercises;


create trigger
  academic_code_exercises_validate_section
before insert or update
on public.academic_code_exercises
for each row
execute function
  public.mat_validate_code_exercise_section();


commit;
