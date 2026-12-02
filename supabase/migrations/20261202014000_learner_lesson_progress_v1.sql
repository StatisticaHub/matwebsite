-- ============================================================
-- MAT LEARNING OS
-- Learner Lesson Progress v1
-- ============================================================

create table if not exists public.learner_lesson_progress (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete cascade,

  course_id uuid not null
    references public.academic_courses(id)
    on delete cascade,

  lesson_id uuid not null
    references public.academic_lessons(id)
    on delete cascade,

  completed_at timestamptz not null default now(),

  unique (learner_id, lesson_id)
);

comment on table public.learner_lesson_progress is
  'Lightweight completion record for MAT academic lessons.';

create index if not exists
  learner_lesson_progress_learner_course_idx
on public.learner_lesson_progress(
  learner_id,
  course_id,
  completed_at
);

alter table public.learner_lesson_progress
  enable row level security;

revoke all
on table public.learner_lesson_progress
from anon, authenticated;

grant select, insert, update, delete
on table public.learner_lesson_progress
to service_role;
