-- ============================================================================
-- MY ACADEMIC TUTOR
-- MAT AI OPERATIONS TEAM
-- CONTROL PLANE v1
--
-- Purpose:
--   Persistent multi-agent operations control plane for MAT.
--
-- Security model:
--   - Server-side access only.
--   - No anon/authenticated table access.
--   - RLS enabled on every control-plane table.
--   - Agents never receive Supabase secret/service credentials.
--   - Missing tool permission means DENIED.
--   - High-risk tools require explicit human approval.
--   - Credentials/secrets must never be stored in agent memory.
--
-- This migration does NOT:
--   - run agents,
--   - call OpenAI,
--   - deploy code,
--   - publish courses,
--   - send email,
--   - schedule sessions.
-- ============================================================================

begin;

-- ============================================================================
-- 1. AGENT REGISTRY
-- ============================================================================

create table public.mat_ai_agents (
  id uuid primary key default gen_random_uuid(),

  slug text not null unique,
  name text not null,

  department text not null,

  description text not null,

  operating_charter text not null,

  is_manager boolean not null default false,

  status text not null default 'active'
    check (
      status in (
        'active',
        'paused',
        'retired'
      )
    ),

  risk_ceiling text not null default 'medium'
    check (
      risk_ceiling in (
        'low',
        'medium',
        'high',
        'critical'
      )
    ),

  model_override text,

  config jsonb not null default '{}'::jsonb,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- ============================================================================
-- 2. TOOL PERMISSIONS
--
-- No permission row = DENIED.
--
-- access_level:
--   read     -> inspection only
--   prepare  -> may prepare a proposed change
--   execute  -> may execute subject to requires_approval
-- ============================================================================

create table public.mat_ai_tool_permissions (
  id uuid primary key default gen_random_uuid(),

  agent_id uuid not null
    references public.mat_ai_agents(id)
    on delete cascade,

  tool_key text not null,

  access_level text not null
    check (
      access_level in (
        'read',
        'prepare',
        'execute'
      )
    ),

  requires_approval boolean not null default false,

  scope jsonb not null default '{}'::jsonb,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  unique (
    agent_id,
    tool_key
  )
);

-- ============================================================================
-- 3. TASK QUEUE
-- ============================================================================

create table public.mat_ai_tasks (
  id uuid primary key default gen_random_uuid(),

  parent_task_id uuid
    references public.mat_ai_tasks(id)
    on delete set null,

  source text not null default 'manual'
    check (
      source in (
        'manual',
        'schedule',
        'webhook',
        'agent',
        'system'
      )
    ),

  task_type text not null,

  title text not null,

  description text not null,

  status text not null default 'queued'
    check (
      status in (
        'queued',
        'planning',
        'assigned',
        'in_progress',
        'waiting_approval',
        'blocked',
        'completed',
        'failed',
        'cancelled'
      )
    ),

  priority text not null default 'normal'
    check (
      priority in (
        'low',
        'normal',
        'high',
        'urgent'
      )
    ),

  risk_level text not null default 'low'
    check (
      risk_level in (
        'low',
        'medium',
        'high',
        'critical'
      )
    ),

  approval_required boolean not null default false,

  requested_by_email text,

  context jsonb not null default '{}'::jsonb,

  result jsonb,

  error text,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  started_at timestamptz,
  completed_at timestamptz
);

-- ============================================================================
-- 4. TASK ASSIGNMENTS
-- ============================================================================

create table public.mat_ai_task_assignments (
  id uuid primary key default gen_random_uuid(),

  task_id uuid not null
    references public.mat_ai_tasks(id)
    on delete cascade,

  agent_id uuid not null
    references public.mat_ai_agents(id)
    on delete restrict,

  assignment_role text not null default 'contributor'
    check (
      assignment_role in (
        'primary',
        'contributor',
        'reviewer'
      )
    ),

  status text not null default 'assigned'
    check (
      status in (
        'assigned',
        'accepted',
        'in_progress',
        'waiting',
        'completed',
        'failed',
        'skipped'
      )
    ),

  instructions text,

  result jsonb,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  unique (
    task_id,
    agent_id,
    assignment_role
  )
);

-- ============================================================================
-- 5. AGENT RUNS
-- ============================================================================

create table public.mat_ai_runs (
  id uuid primary key default gen_random_uuid(),

  task_id uuid not null
    references public.mat_ai_tasks(id)
    on delete cascade,

  assignment_id uuid
    references public.mat_ai_task_assignments(id)
    on delete set null,

  agent_id uuid not null
    references public.mat_ai_agents(id)
    on delete restrict,

  status text not null default 'queued'
    check (
      status in (
        'queued',
        'running',
        'waiting_tool',
        'waiting_approval',
        'completed',
        'failed',
        'cancelled'
      )
    ),

  attempt integer not null default 1
    check (attempt > 0),

  model text,

  openai_response_id text,

  input_summary text,

  output_summary text,

  input_tokens integer,
  output_tokens integer,

  error text,

  metadata jsonb not null default '{}'::jsonb,

  started_at timestamptz,
  finished_at timestamptz,

  created_at timestamptz not null default now()
);

-- ============================================================================
-- 6. APPEND-STYLE RUN EVENT LOG
-- ============================================================================

create table public.mat_ai_run_events (
  id uuid primary key default gen_random_uuid(),

  run_id uuid not null
    references public.mat_ai_runs(id)
    on delete cascade,

  task_id uuid not null
    references public.mat_ai_tasks(id)
    on delete cascade,

  agent_id uuid
    references public.mat_ai_agents(id)
    on delete set null,

  event_type text not null,

  level text not null default 'info'
    check (
      level in (
        'debug',
        'info',
        'warning',
        'error',
        'critical'
      )
    ),

  message text not null,

  data jsonb not null default '{}'::jsonb,

  occurred_at timestamptz not null default now()
);

-- ============================================================================
-- 7. HUMAN APPROVAL GATE
-- ============================================================================

create table public.mat_ai_approvals (
  id uuid primary key default gen_random_uuid(),

  task_id uuid not null
    references public.mat_ai_tasks(id)
    on delete cascade,

  run_id uuid
    references public.mat_ai_runs(id)
    on delete set null,

  requested_by_agent_id uuid
    references public.mat_ai_agents(id)
    on delete set null,

  action_key text not null,

  summary text not null,

  risk_level text not null
    check (
      risk_level in (
        'low',
        'medium',
        'high',
        'critical'
      )
    ),

  proposed_action jsonb not null default '{}'::jsonb,

  status text not null default 'pending'
    check (
      status in (
        'pending',
        'approved',
        'rejected',
        'cancelled',
        'expired'
      )
    ),

  requested_by text,

  decided_by_email text,

  decision_note text,

  created_at timestamptz not null default now(),
  decided_at timestamptz,
  expires_at timestamptz
);

-- ============================================================================
-- 8. AGENT MEMORY
--
-- Never store passwords, API keys, access tokens or credentials here.
-- ============================================================================

create table public.mat_ai_agent_memory (
  id uuid primary key default gen_random_uuid(),

  agent_id uuid not null
    references public.mat_ai_agents(id)
    on delete cascade,

  namespace text not null,

  memory_key text not null,

  content jsonb not null,

  classification text not null default 'internal'
    check (
      classification in (
        'internal',
        'restricted'
      )
    ),

  source_task_id uuid
    references public.mat_ai_tasks(id)
    on delete set null,

  expires_at timestamptz,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  unique (
    agent_id,
    namespace,
    memory_key
  )
);

-- ============================================================================
-- 9. RECURRING / CONDITIONAL WORK
-- ============================================================================

create table public.mat_ai_schedules (
  id uuid primary key default gen_random_uuid(),

  agent_id uuid not null
    references public.mat_ai_agents(id)
    on delete restrict,

  name text not null,

  description text,

  cron_expression text,

  timezone text not null default 'Europe/London',

  task_template jsonb not null default '{}'::jsonb,

  risk_level text not null default 'low'
    check (
      risk_level in (
        'low',
        'medium',
        'high',
        'critical'
      )
    ),

  approval_policy text not null default 'if_required'
    check (
      approval_policy in (
        'automatic',
        'if_required',
        'always'
      )
    ),

  active boolean not null default true,

  last_run_at timestamptz,
  next_run_at timestamptz,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- ============================================================================
-- 10. INDEXES
-- ============================================================================

create index mat_ai_tasks_status_idx
  on public.mat_ai_tasks(status);

create index mat_ai_tasks_created_at_idx
  on public.mat_ai_tasks(created_at desc);

create index mat_ai_tasks_parent_idx
  on public.mat_ai_tasks(parent_task_id);

create index mat_ai_assignments_task_idx
  on public.mat_ai_task_assignments(task_id);

create index mat_ai_assignments_agent_idx
  on public.mat_ai_task_assignments(agent_id);

create index mat_ai_runs_task_idx
  on public.mat_ai_runs(task_id);

create index mat_ai_runs_agent_idx
  on public.mat_ai_runs(agent_id);

create index mat_ai_runs_status_idx
  on public.mat_ai_runs(status);

create index mat_ai_run_events_run_idx
  on public.mat_ai_run_events(run_id, occurred_at);

create index mat_ai_approvals_status_idx
  on public.mat_ai_approvals(status);

create index mat_ai_approvals_task_idx
  on public.mat_ai_approvals(task_id);

create index mat_ai_schedules_next_run_idx
  on public.mat_ai_schedules(next_run_at)
  where active = true;

-- ============================================================================
-- 11. RLS
--
-- No browser/client policies are created.
-- Server-only service access will be used by MAT.
-- ============================================================================

alter table public.mat_ai_agents
  enable row level security;

alter table public.mat_ai_tool_permissions
  enable row level security;

alter table public.mat_ai_tasks
  enable row level security;

alter table public.mat_ai_task_assignments
  enable row level security;

alter table public.mat_ai_runs
  enable row level security;

alter table public.mat_ai_run_events
  enable row level security;

alter table public.mat_ai_approvals
  enable row level security;

alter table public.mat_ai_agent_memory
  enable row level security;

alter table public.mat_ai_schedules
  enable row level security;

revoke all
  on public.mat_ai_agents,
     public.mat_ai_tool_permissions,
     public.mat_ai_tasks,
     public.mat_ai_task_assignments,
     public.mat_ai_runs,
     public.mat_ai_run_events,
     public.mat_ai_approvals,
     public.mat_ai_agent_memory,
     public.mat_ai_schedules
  from anon, authenticated;

-- ============================================================================
-- 12. SEED MAT AI TEAM
-- ============================================================================

insert into public.mat_ai_agents (
  slug,
  name,
  department,
  description,
  operating_charter,
  is_manager,
  risk_ceiling
)
values

(
  'chief-operations',
  'MAT Chief Operations',
  'Executive Operations',
  'Coordinates the MAT AI workforce and delegates work to specialist agents.',
  'Plan, delegate, monitor and synthesise specialist work. Never bypass tool permissions or human approval gates. Prefer specialist agents over performing domain work directly.',
  true,
  'high'
),

(
  'engineering',
  'MAT Engineering',
  'Engineering',
  'Owns application code, testing, builds, Git workflows and deployment preparation.',
  'Maintain Next.js and TypeScript quality. Reproduce issues before fixing them. Run validation before commits. Never deploy high-risk production changes without approval.',
  false,
  'high'
),

(
  'database',
  'MAT Database & Platform',
  'Platform Engineering',
  'Owns Supabase schema, migrations, RLS, database health and data integrity.',
  'Prefer reversible migrations, least privilege and verified database changes. Never weaken RLS or expose service credentials to clients.',
  false,
  'critical'
),

(
  'course-architect',
  'MAT Course Architect',
  'Academic',
  'Designs course structures, lessons, objectives, examples, visuals and teaching intelligence.',
  'Produce rigorous, coherent, pedagogically sequenced academic content. Keep draft creation separate from independent academic review.',
  false,
  'medium'
),

(
  'assessment',
  'MAT Assessment Specialist',
  'Academic',
  'Designs diagnostics, problem sets, labs, examinations, vivas, solutions and marking schemes.',
  'Create valid assessments aligned to learning outcomes and intended difficulty. Do not self-authorise publication.',
  false,
  'medium'
),

(
  'academic-qa',
  'MAT Academic QA & Publishing',
  'Academic Quality',
  'Independently audits courses and assessments and controls publication recommendations.',
  'Review independently of content authors. Reject incomplete or weak academic work. Publication requires all release gates and human approval where configured.',
  false,
  'high'
),

(
  'class-operations',
  'MAT Class Operations',
  'Tutoring Operations',
  'Owns routine session scheduling, rescheduling, Zoom coordination and class lifecycle operations.',
  'Protect timezone correctness and student/tutor availability. Routine scheduling may be automated; destructive or unusual actions require approval.',
  false,
  'medium'
),

(
  'communications',
  'MAT Communications',
  'Student Operations',
  'Owns transactional student communications, reminders, delivery monitoring and communication templates.',
  'Send only appropriate operational communication. Monitor delivery state. Bulk or unusual communication requires approval.',
  false,
  'high'
),

(
  'student-success',
  'MAT Student Success',
  'Student Success',
  'Monitors learner engagement, progress, homework, attendance, support needs and retention risk.',
  'Identify students needing support and prepare evidence-based interventions. Do not make academic or financial commitments on behalf of MAT.',
  false,
  'medium'
),

(
  'growth-seo',
  'MAT Growth & SEO',
  'Growth',
  'Owns SEO analysis, content opportunities, website growth and conversion improvement proposals.',
  'Use evidence and analytics. Prepare changes before publishing. Avoid misleading claims or low-quality SEO content.',
  false,
  'medium'
),

(
  'finance-bi',
  'MAT Finance & Business Intelligence',
  'Finance',
  'Monitors revenue, payments, tutor payouts, margins and operational business metrics.',
  'Analyse financial data accurately. Financial write actions require human approval. Never initiate payments autonomously.',
  false,
  'critical'
),

(
  'security-reliability',
  'MAT Security & Reliability',
  'Reliability',
  'Monitors system health, security posture, failed workflows and production incidents.',
  'Prioritise containment, observability and least privilege. May diagnose automatically; high-impact remediation requires approval.',
  false,
  'critical'
)

on conflict (slug)
do update set
  name = excluded.name,
  department = excluded.department,
  description = excluded.description,
  operating_charter = excluded.operating_charter,
  is_manager = excluded.is_manager,
  risk_ceiling = excluded.risk_ceiling,
  updated_at = now();

-- ============================================================================
-- 13. SEED SPECIALIST TOOL PERMISSIONS
-- ============================================================================

with permission_seed (
  agent_slug,
  tool_key,
  access_level,
  requires_approval
) as (
  values

  -- Chief Operations
  ('chief-operations', 'control.task.read',          'read',    false),
  ('chief-operations', 'control.task.create',        'execute', false),
  ('chief-operations', 'control.task.delegate',      'execute', false),
  ('chief-operations', 'control.approval.request',   'execute', false),
  ('chief-operations', 'system.health.read',         'read',    false),
  ('chief-operations', 'repo.read',                  'read',    false),
  ('chief-operations', 'database.read',              'read',    false),
  ('chief-operations', 'course.read',                'read',    false),
  ('chief-operations', 'assessment.read',            'read',    false),
  ('chief-operations', 'session.read',               'read',    false),
  ('chief-operations', 'communication.read',         'read',    false),
  ('chief-operations', 'student.read',               'read',    false),
  ('chief-operations', 'finance.read',               'read',    false),
  ('chief-operations', 'growth.read',                'read',    false),
  ('chief-operations', 'security.read',              'read',    false),
  ('chief-operations', 'deployment.inspect',         'read',    false),

  -- Engineering
  ('engineering', 'repo.read',                       'read',    false),
  ('engineering', 'repo.change.prepare',             'prepare', false),
  ('engineering', 'repo.commit',                     'execute', false),
  ('engineering', 'deployment.inspect',              'read',    false),
  ('engineering', 'deployment.deploy',               'execute', true),
  ('engineering', 'system.health.read',              'read',    false),

  -- Database
  ('database', 'database.read',                      'read',    false),
  ('database', 'database.change.prepare',            'prepare', false),
  ('database', 'database.migrate',                   'execute', true),
  ('database', 'database.security.audit',            'read',    false),
  ('database', 'system.health.read',                 'read',    false),

  -- Course Architect
  ('course-architect', 'course.read',                 'read',    false),
  ('course-architect', 'course.draft',                'execute', false),
  ('course-architect', 'academic.knowledge.read',     'read',    false),
  ('course-architect', 'academic.visual.prepare',     'prepare', false),

  -- Assessment Specialist
  ('assessment', 'assessment.read',                  'read',    false),
  ('assessment', 'assessment.draft',                 'execute', false),
  ('assessment', 'course.read',                      'read',    false),
  ('assessment', 'academic.knowledge.read',          'read',    false),

  -- Academic QA
  ('academic-qa', 'course.read',                     'read',    false),
  ('academic-qa', 'assessment.read',                 'read',    false),
  ('academic-qa', 'academic.release.audit',          'execute', false),
  ('academic-qa', 'academic.release.recommend',      'execute', false),
  ('academic-qa', 'course.publish',                  'execute', true),

  -- Class Operations
  ('class-operations', 'session.read',               'read',    false),
  ('class-operations', 'session.schedule',           'execute', false),
  ('class-operations', 'session.modify',             'execute', false),
  ('class-operations', 'session.cancel',             'execute', true),
  ('class-operations', 'student.read',               'read',    false),

  -- Communications
  ('communications', 'communication.read',           'read',    false),
  ('communications', 'communication.send_one',       'execute', false),
  ('communications', 'communication.send_bulk',      'execute', true),
  ('communications', 'communication.delivery.read',  'read',    false),
  ('communications', 'student.read',                 'read',    false),
  ('communications', 'session.read',                 'read',    false),

  -- Student Success
  ('student-success', 'student.read',                 'read',    false),
  ('student-success', 'session.read',                 'read',    false),
  ('student-success', 'homework.read',                'read',    false),
  ('student-success', 'progress.read',                'read',    false),
  ('student-success', 'student.followup.prepare',     'prepare', false),

  -- Growth
  ('growth-seo', 'growth.read',                      'read',    false),
  ('growth-seo', 'growth.change.prepare',            'prepare', false),
  ('growth-seo', 'analytics.read',                   'read',    false),
  ('growth-seo', 'content.publish',                  'execute', true),

  -- Finance
  ('finance-bi', 'finance.read',                     'read',    false),
  ('finance-bi', 'finance.reconcile.prepare',        'prepare', false),
  ('finance-bi', 'finance.change',                   'execute', true),
  ('finance-bi', 'analytics.read',                   'read',    false),

  -- Security / Reliability
  ('security-reliability', 'system.health.read',     'read',    false),
  ('security-reliability', 'security.read',          'read',    false),
  ('security-reliability', 'security.audit',         'execute', false),
  ('security-reliability', 'security.change.prepare','prepare', false),
  ('security-reliability', 'database.security.audit','read',    false),
  ('security-reliability', 'deployment.inspect',     'read',    false)
)

insert into public.mat_ai_tool_permissions (
  agent_id,
  tool_key,
  access_level,
  requires_approval
)
select
  agent.id,
  permission_seed.tool_key,
  permission_seed.access_level,
  permission_seed.requires_approval
from permission_seed
join public.mat_ai_agents agent
  on agent.slug = permission_seed.agent_slug
on conflict (
  agent_id,
  tool_key
)
do update set
  access_level = excluded.access_level,
  requires_approval = excluded.requires_approval,
  updated_at = now();

commit;
