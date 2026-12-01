-- ============================================================
-- MAT LEARNING OS
-- Learner Course Enrollments v1
--
-- Student-level assignment of canonical MAT academic courses.
-- Separate from tutoring engagements/workspaces.
-- ============================================================

create table if not exists public.learner_course_enrollments (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete cascade,

  course_id uuid not null
    references public.academic_courses(id)
    on delete restrict,

  current_lesson_id uuid
    references public.academic_lessons(id)
    on delete set null,

  status text not null default 'assigned'
    check (
      status in (
        'assigned',
        'active',
        'paused',
        'completed',
        'withdrawn'
      )
    ),

  source_kind text not null default 'admin'
    check (
      source_kind in (
        'admin',
        'tutor',
        'academy',
        'ai_tutor',
        'self_study',
        'system'
      )
    ),

  assigned_at timestamptz not null default now(),
  started_at timestamptz,
  completed_at timestamptz,

  assigned_by_tutor_id uuid
    references public.tutors(id)
    on delete set null,

  assigned_by_user_id uuid
    references auth.users(id)
    on delete set null,

  notes text,
  metadata jsonb not null default '{}'::jsonb
);

comment on table public.learner_course_enrollments is
  'Canonical MAT academic course assignments for Learning OS learners. Separate from tutoring engagements.';

comment on column public.learner_course_enrollments.current_lesson_id is
  'Current or next canonical academic lesson for this learner within the assigned MAT course.';


-- ============================================================
-- UNIQUENESS
--
-- A learner should have only one enrollment record for a given
-- canonical course. Status changes happen on that record rather
-- than creating duplicate enrollments.
-- ============================================================

create unique index if not exists
  learner_course_enrollments_learner_course_key
on public.learner_course_enrollments(
  learner_id,
  course_id
);


-- ============================================================
-- QUERY INDEXES
-- ============================================================

create index if not exists
  learner_course_enrollments_learner_status_idx
on public.learner_course_enrollments(
  learner_id,
  status,
  assigned_at desc
);

create index if not exists
  learner_course_enrollments_course_status_idx
on public.learner_course_enrollments(
  course_id,
  status
);

create index if not exists
  learner_course_enrollments_current_lesson_idx
on public.learner_course_enrollments(
  current_lesson_id
)
where current_lesson_id is not null;


-- ============================================================
-- SECURITY
--
-- This is an internal Learning OS table.
-- Admin/server clients use the server-side privileged client.
--
-- No direct anon/authenticated Data API access is granted yet.
-- ============================================================

alter table public.learner_course_enrollments
  enable row level security;

revoke all
on table public.learner_course_enrollments
from anon, authenticated;

grant select, insert, update, delete
on table public.learner_course_enrollments
to service_role;
