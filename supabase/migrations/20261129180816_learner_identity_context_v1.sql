-- MAT Assessment & Mastery Engine v1
-- Layer 1: product-wide learner identity and learning contexts.
-- Designed so tutoring students, future MAT Academy learners and MAT AI Tutor users
-- can share one durable learning record without coupling mastery to tutoring CRM rows.

begin;

create table if not exists public.learner_profiles (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  student_id uuid unique
    references public.students(id)
    on delete set null,

  auth_user_id uuid unique
    references auth.users(id)
    on delete set null,

  email text,
  display_name text,

  status text not null default 'active'
    check (status in ('active','inactive','archived')),

  origin text not null default 'tutoring'
    check (origin in ('tutoring','academy','ai_tutor','self_study','admin','import')),

  timezone text,
  locale text not null default 'en-GB',
  preferences jsonb not null default '{}'::jsonb,
  metadata jsonb not null default '{}'::jsonb,

  check (
    student_id is not null
    or auth_user_id is not null
    or nullif(btrim(email), '') is not null
  )
);

create index if not exists learner_profiles_email_idx
  on public.learner_profiles(lower(email))
  where email is not null;

create index if not exists learner_profiles_status_idx
  on public.learner_profiles(status, created_at desc);

comment on table public.learner_profiles is
  'Durable MAT learner identity shared by tutoring, future Academy and AI Tutor products. A profile may link to an existing tutoring student but is not owned by the tutoring CRM model.';


create table if not exists public.learning_contexts (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  context_type text not null
    check (context_type in ('tutoring','academy','ai_tutor','self_study','diagnostic','admin')),

  title text not null,
  subject text,

  status text not null default 'active'
    check (status in ('active','paused','completed','archived')),

  tutoring_engagement_id uuid unique
    references public.tutoring_engagements(id)
    on delete set null,

  external_key text,
  started_at timestamptz,
  ended_at timestamptz,
  metadata jsonb not null default '{}'::jsonb,

  check (ended_at is null or started_at is null or ended_at >= started_at)
);

create index if not exists learning_contexts_learner_idx
  on public.learning_contexts(learner_id, status, created_at desc);

create index if not exists learning_contexts_type_idx
  on public.learning_contexts(context_type, status);

comment on table public.learning_contexts is
  'A learner-specific learning journey or container, such as a tutoring engagement, Academy enrolment, AI Tutor journey, diagnostic path or self-study track.';


-- Backfill durable learner identities for current tutoring students.
insert into public.learner_profiles (
  student_id,
  auth_user_id,
  email,
  display_name,
  status,
  origin,
  timezone,
  metadata
)
select
  s.id,
  s.auth_user_id,
  s.email,
  s.name,
  case when s.status = 'active' then 'active' else 'inactive' end,
  'tutoring',
  null,
  jsonb_build_object('backfilled_from', 'students')
from public.students s
on conflict (student_id) do update
set
  auth_user_id = coalesce(excluded.auth_user_id, public.learner_profiles.auth_user_id),
  email = coalesce(excluded.email, public.learner_profiles.email),
  display_name = coalesce(excluded.display_name, public.learner_profiles.display_name),
  updated_at = now();


-- Backfill tutoring contexts so current delivery data is immediately addressable
-- through the same context model future Academy and AI Tutor surfaces will use.
insert into public.learning_contexts (
  learner_id,
  context_type,
  title,
  subject,
  status,
  tutoring_engagement_id,
  started_at,
  ended_at,
  metadata
)
select
  lp.id,
  'tutoring',
  coalesce(nullif(btrim(te.title), ''), te.subject || ' tutoring'),
  te.subject,
  case
    when te.status = 'completed' then 'completed'
    when te.status = 'paused' then 'paused'
    else 'active'
  end,
  te.id,
  case when te.start_date is not null then te.start_date::timestamptz else null end,
  case when te.end_date is not null then te.end_date::timestamptz else null end,
  jsonb_build_object('backfilled_from', 'tutoring_engagements')
from public.tutoring_engagements te
join public.learner_profiles lp
  on lp.student_id = te.student_id
on conflict (tutoring_engagement_id) do nothing;


alter table public.learner_profiles enable row level security;
alter table public.learning_contexts enable row level security;

revoke all on table public.learner_profiles from anon, authenticated;
revoke all on table public.learning_contexts from anon, authenticated;

grant select, insert, update, delete on table public.learner_profiles to service_role;
grant select, insert, update, delete on table public.learning_contexts to service_role;

-- Fail the migration if the expected layer did not materialise.
do $$
begin
  if to_regclass('public.learner_profiles') is null then
    raise exception 'learner_profiles was not created';
  end if;
  if to_regclass('public.learning_contexts') is null then
    raise exception 'learning_contexts was not created';
  end if;
end
$$;

commit;
