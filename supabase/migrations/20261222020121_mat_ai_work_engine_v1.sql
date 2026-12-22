-- ============================================================================
-- MAT AI WORK ENGINE V1
--
-- Persistent company backlog layered over the existing MAT AI task/run
-- control plane.
--
-- Work item = durable problem / objective / improvement.
-- Task       = one execution attempt against that work item.
--
-- This migration grants no new external-action authority.
-- ============================================================================


-- ============================================================================
-- 1. PERSISTENT WORK ITEMS
-- ============================================================================

create table public.mat_ai_work_items (
  id uuid primary key
    default gen_random_uuid(),

  parent_work_item_id uuid
    references public.mat_ai_work_items(id)
    on delete set null,

  originating_task_id uuid
    references public.mat_ai_tasks(id)
    on delete set null,

  execution_task_id uuid
    references public.mat_ai_tasks(id)
    on delete set null,

  assigned_agent_id uuid
    references public.mat_ai_agents(id)
    on delete set null,

  source text not null
    default 'system'
    check (
      source in (
        'manual',
        'schedule',
        'agent',
        'system',
        'signal'
      )
    ),

  source_key text,

  dedupe_key text,

  title text not null,

  description text not null,

  domain text not null
    default 'operations'
    check (
      domain in (
        'operations',
        'student_success',
        'teaching',
        'academics',
        'growth',
        'finance',
        'engineering',
        'platform',
        'reliability',
        'communications',
        'cross_functional'
      )
    ),

  status text not null
    default 'discovered'
    check (
      status in (
        'discovered',
        'planned',
        'assigned',
        'executing',
        'validating',
        'completed',
        'monitoring',
        'blocked',
        'cancelled'
      )
    ),

  priority text not null
    default 'normal'
    check (
      priority in (
        'low',
        'normal',
        'high',
        'urgent'
      )
    ),

  priority_score integer not null
    default 50
    check (
      priority_score
      between 0 and 100
    ),

  risk_level text not null
    default 'low'
    check (
      risk_level in (
        'low',
        'medium',
        'high',
        'critical'
      )
    ),

  approval_required boolean
    not null
    default false,

  blocked_reason text,

  evidence jsonb not null
    default '{}'::jsonb,

  context jsonb not null
    default '{}'::jsonb,

  result jsonb not null
    default '{}'::jsonb,

  discovered_at timestamptz
    not null
    default now(),

  planned_at timestamptz,

  assigned_at timestamptz,

  started_at timestamptz,

  validation_started_at timestamptz,

  completed_at timestamptz,

  monitoring_started_at timestamptz,

  next_review_at timestamptz,

  last_checked_at timestamptz,

  created_at timestamptz
    not null
    default now(),

  updated_at timestamptz
    not null
    default now(),

  check (
    length(trim(title)) > 0
  ),

  check (
    length(trim(description)) > 0
  )
);


-- ============================================================================
-- 2. APPEND-ONLY WORK ITEM HISTORY
-- ============================================================================

create table public.mat_ai_work_item_events (
  id uuid primary key
    default gen_random_uuid(),

  work_item_id uuid not null
    references public.mat_ai_work_items(id)
    on delete cascade,

  event_type text not null,

  from_status text,

  to_status text,

  actor_type text not null
    default 'system'
    check (
      actor_type in (
        'human',
        'agent',
        'schedule',
        'system'
      )
    ),

  actor_key text,

  note text,

  data jsonb not null
    default '{}'::jsonb,

  created_at timestamptz
    not null
    default now()
);


-- ============================================================================
-- 3. INDEXES
-- ============================================================================

create index mat_ai_work_items_status_priority_idx
  on public.mat_ai_work_items(
    status,
    priority_score desc,
    created_at
  );

create index mat_ai_work_items_agent_idx
  on public.mat_ai_work_items(
    assigned_agent_id,
    status
  );

create index mat_ai_work_items_parent_idx
  on public.mat_ai_work_items(
    parent_work_item_id
  );

create index mat_ai_work_items_execution_task_idx
  on public.mat_ai_work_items(
    execution_task_id
  );

create index mat_ai_work_items_next_review_idx
  on public.mat_ai_work_items(
    next_review_at
  )
  where
    status in (
      'monitoring',
      'blocked'
    );

create index mat_ai_work_item_events_work_idx
  on public.mat_ai_work_item_events(
    work_item_id,
    created_at
  );


-- ============================================================================
-- 4. ACTIVE-WORK DEDUPLICATION
--
-- One unresolved business problem should not create a new work item every time
-- the daily Chief cycle notices it.
-- ============================================================================

create unique index mat_ai_work_items_active_dedupe_uidx
  on public.mat_ai_work_items(
    dedupe_key
  )
  where
    dedupe_key is not null
    and status in (
      'discovered',
      'planned',
      'assigned',
      'executing',
      'validating',
      'monitoring',
      'blocked'
    );


-- ============================================================================
-- 5. ROW LEVEL SECURITY
-- ============================================================================

alter table public.mat_ai_work_items
  enable row level security;

alter table public.mat_ai_work_item_events
  enable row level security;


-- ============================================================================
-- 6. DATA API ACCESS
--
-- Internal server-only control-plane tables.
-- Browser roles receive no access.
-- ============================================================================

revoke all
  on table public.mat_ai_work_items
  from anon, authenticated;

revoke all
  on table public.mat_ai_work_item_events
  from anon, authenticated;

grant
  select,
  insert,
  update,
  delete
  on table public.mat_ai_work_items
  to service_role;

grant
  select,
  insert
  on table public.mat_ai_work_item_events
  to service_role;


-- ============================================================================
-- 7. COMMENTS
-- ============================================================================

comment on table public.mat_ai_work_items is
  'Persistent MAT autonomous-work backlog. Work items survive individual agent runs and move through discovery, planning, execution, validation and monitoring.';

comment on table public.mat_ai_work_item_events is
  'Append-only lifecycle history for persistent MAT autonomous work.';
