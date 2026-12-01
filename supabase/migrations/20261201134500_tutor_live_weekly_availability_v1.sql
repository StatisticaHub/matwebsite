-- ============================================================
-- MAT Tutor live weekly availability v1
--
-- Design
-- -------
-- tutors.timezone remains the canonical IANA timezone.
--
-- tutor_availability_rules
--   recurring weekly default availability
--
-- tutor_availability_overrides
--   date-specific availability/unavailability for real calendar dates
--
-- All start/end times are interpreted in the tutor's own timezone.
-- ============================================================

create table if not exists public.tutor_availability_rules (
  id uuid primary key default gen_random_uuid(),

  tutor_id uuid not null
    references public.tutors(id)
    on delete cascade,

  -- 0 = Monday ... 6 = Sunday
  weekday smallint not null
    check (weekday between 0 and 6),

  start_time time without time zone not null,
  end_time time without time zone not null,

  is_active boolean not null default true,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  constraint tutor_availability_rules_time_check
    check (end_time > start_time)
);

create index if not exists tutor_availability_rules_tutor_idx
  on public.tutor_availability_rules(tutor_id);

create index if not exists tutor_availability_rules_weekday_idx
  on public.tutor_availability_rules(tutor_id, weekday)
  where is_active = true;


-- ============================================================
-- Date-specific overrides
--
-- mode:
--   available   = add exact availability on this date
--   unavailable = block the whole date OR a specific interval
--
-- When mode='unavailable' and start/end are null,
-- the entire date is unavailable.
-- ============================================================

create table if not exists public.tutor_availability_overrides (
  id uuid primary key default gen_random_uuid(),

  tutor_id uuid not null
    references public.tutors(id)
    on delete cascade,

  availability_date date not null,

  mode text not null
    check (mode in ('available', 'unavailable')),

  start_time time without time zone,
  end_time time without time zone,

  note text,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  constraint tutor_availability_overrides_time_pair_check
    check (
      (start_time is null and end_time is null)
      or
      (
        start_time is not null
        and end_time is not null
        and end_time > start_time
      )
    ),

  constraint tutor_availability_available_requires_time_check
    check (
      mode <> 'available'
      or
      (
        start_time is not null
        and end_time is not null
      )
    )
);

create index if not exists tutor_availability_overrides_tutor_date_idx
  on public.tutor_availability_overrides(
    tutor_id,
    availability_date
  );


-- ============================================================
-- Prevent exact duplicate slots
-- ============================================================

create unique index if not exists tutor_availability_rules_unique_slot_idx
  on public.tutor_availability_rules(
    tutor_id,
    weekday,
    start_time,
    end_time
  )
  where is_active = true;

create unique index if not exists tutor_availability_overrides_unique_slot_idx
  on public.tutor_availability_overrides(
    tutor_id,
    availability_date,
    mode,
    start_time,
    end_time
  )
  where start_time is not null
    and end_time is not null;


-- Only one full-day unavailable override per tutor/date.
create unique index if not exists tutor_availability_overrides_full_day_unique_idx
  on public.tutor_availability_overrides(
    tutor_id,
    availability_date
  )
  where mode = 'unavailable'
    and start_time is null
    and end_time is null;


-- ============================================================
-- RLS
-- ============================================================

alter table public.tutor_availability_rules
  enable row level security;

alter table public.tutor_availability_overrides
  enable row level security;


-- The application currently performs tutor-portal operations
-- through trusted server-side Supabase access.
-- Explicit service_role access keeps this architecture intact.
grant select, insert, update, delete
  on public.tutor_availability_rules
  to service_role;

grant select, insert, update, delete
  on public.tutor_availability_overrides
  to service_role;


comment on table public.tutor_availability_rules is
  'Recurring weekly availability slots for MAT tutors. Times are interpreted using tutors.timezone.';

comment on table public.tutor_availability_overrides is
  'Date-specific tutor availability changes. Available slots can be added and whole dates or intervals can be blocked. Times are interpreted using tutors.timezone.';

comment on column public.tutor_availability_rules.weekday is
  'ISO-style weekday number: Monday=0 through Sunday=6.';

comment on column public.tutor_availability_overrides.mode is
  'available adds date-specific availability; unavailable blocks a date or time interval.';
