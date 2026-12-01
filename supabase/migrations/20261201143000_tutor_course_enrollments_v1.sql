-- ============================================================
-- MAT Tutor Training course enrollments v1
--
-- Purpose
-- -------
-- Assign academic courses directly to tutors for training.
--
-- This is intentionally separate from:
--   learner_course_enrollments
--   tutoring_engagements.academic_course_id
--
-- Architecture
--
-- tutors
--   ↓
-- tutor_course_enrollments
--   ↓
-- academic_courses
--   ↓
-- academic_course_modules
--   ↓
-- academic_lessons
-- ============================================================

create table if not exists public.tutor_course_enrollments (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  tutor_id uuid not null
    references public.tutors(id)
    on delete cascade,

  course_id uuid not null
    references public.academic_courses(id)
    on delete cascade,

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

  source_kind text not null default 'admin',

  assigned_at timestamptz not null default now(),
  started_at timestamptz,
  completed_at timestamptz,

  assigned_by_user_id uuid
    references auth.users(id)
    on delete set null,

  notes text,

  metadata jsonb not null default '{}'::jsonb
);


-- ============================================================
-- One enrollment per tutor/course
-- ============================================================

create unique index if not exists
  tutor_course_enrollments_tutor_course_uidx
on public.tutor_course_enrollments(
  tutor_id,
  course_id
);


-- ============================================================
-- Query indexes
-- ============================================================

create index if not exists
  tutor_course_enrollments_tutor_idx
on public.tutor_course_enrollments(
  tutor_id,
  status
);

create index if not exists
  tutor_course_enrollments_course_idx
on public.tutor_course_enrollments(
  course_id,
  status
);

create index if not exists
  tutor_course_enrollments_current_lesson_idx
on public.tutor_course_enrollments(
  current_lesson_id
)
where current_lesson_id is not null;


-- ============================================================
-- RLS
-- ============================================================

alter table public.tutor_course_enrollments
  enable row level security;

revoke all
  on public.tutor_course_enrollments
  from anon, authenticated;

grant select, insert, update, delete
  on public.tutor_course_enrollments
  to service_role;


-- ============================================================
-- Documentation
-- ============================================================

comment on table public.tutor_course_enrollments is
  'Academic-course assignments for MAT tutor training. Separate from learner course enrollment and tutoring delivery.';

comment on column public.tutor_course_enrollments.current_lesson_id is
  'Optional current lesson marker for tutor training navigation.';

comment on column public.tutor_course_enrollments.status is
  'Tutor training enrollment state: assigned, active, paused, completed or withdrawn.';

comment on column public.tutor_course_enrollments.source_kind is
  'Origin of tutor training assignment, normally admin.';

