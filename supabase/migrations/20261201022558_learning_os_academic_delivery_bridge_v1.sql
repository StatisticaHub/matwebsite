-- ============================================================
-- MAT LEARNING OS
-- Academic Delivery Bridge v1
--
-- Connect canonical MAT academic courses and lessons to the
-- existing tutoring delivery system without replacing the
-- current engagement/session/homework/progress architecture.
-- ============================================================


-- ============================================================
-- 1. TUTORING ENGAGEMENT → ACADEMIC COURSE
-- ============================================================

alter table public.tutoring_engagements
  add column if not exists academic_course_id uuid
  references public.academic_courses(id)
  on delete set null;


create index if not exists
  tutoring_engagements_academic_course_idx
on public.tutoring_engagements(
  academic_course_id
)
where academic_course_id is not null;


comment on column
  public.tutoring_engagements.academic_course_id
is
  'Canonical MAT academic course used as the structured curriculum for this tutoring engagement.';


-- ============================================================
-- 2. TUTORING SESSION → ACADEMIC LESSON
-- ============================================================

alter table public.tutoring_sessions
  add column if not exists academic_lesson_id uuid
  references public.academic_lessons(id)
  on delete set null;


create index if not exists
  tutoring_sessions_academic_lesson_idx
on public.tutoring_sessions(
  academic_lesson_id
)
where academic_lesson_id is not null;


create index if not exists
  tutoring_sessions_engagement_academic_lesson_idx
on public.tutoring_sessions(
  engagement_id,
  academic_lesson_id
)
where academic_lesson_id is not null;


comment on column
  public.tutoring_sessions.academic_lesson_id
is
  'Canonical MAT academic lesson taught or primarily addressed during this tutoring session.';


-- ============================================================
-- 3. HOMEWORK → ACADEMIC LESSON
-- ============================================================

alter table public.homework
  add column if not exists academic_lesson_id uuid
  references public.academic_lessons(id)
  on delete set null;


create index if not exists
  homework_academic_lesson_idx
on public.homework(
  academic_lesson_id
)
where academic_lesson_id is not null;


create index if not exists
  homework_engagement_academic_lesson_idx
on public.homework(
  engagement_id,
  academic_lesson_id
)
where academic_lesson_id is not null;


comment on column
  public.homework.academic_lesson_id
is
  'Canonical MAT academic lesson that this homework primarily practises or reinforces.';


-- ============================================================
-- 4. LEARNING PLAN ITEM → ACADEMIC LESSON
--
-- concept_id already exists and remains the finer-grained
-- mastery connection.
--
-- lesson_id provides curriculum sequencing.
-- concept_id provides knowledge/mastery granularity.
-- ============================================================

alter table public.learning_plan_items
  add column if not exists academic_lesson_id uuid
  references public.academic_lessons(id)
  on delete set null;


create index if not exists
  learning_plan_items_academic_lesson_idx
on public.learning_plan_items(
  academic_lesson_id
)
where academic_lesson_id is not null;


create index if not exists
  learning_plan_items_engagement_lesson_idx
on public.learning_plan_items(
  engagement_id,
  academic_lesson_id,
  sort_order
)
where academic_lesson_id is not null;


comment on column
  public.learning_plan_items.academic_lesson_id
is
  'Canonical MAT lesson represented by this learner pathway or mastery item. concept_id remains available for finer-grained knowledge tracking.';


-- ============================================================
-- 5. SAFETY
--
-- No existing tutoring records are automatically mapped.
-- Legacy free-text topic/module names are intentionally retained.
--
-- Course and lesson assignment will be explicit through Admin /
-- Tutor tooling so ambiguous historical data is not misclassified.
-- ============================================================
