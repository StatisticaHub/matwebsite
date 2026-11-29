-- MAT Assessment & Mastery Engine v1
-- Layer 3: evidence ledger, derived mastery state, prerequisite graph and recommendations.
-- The evidence ledger is the durable source of truth; mastery scores are recomputable state.

begin;

create table if not exists public.learner_evidence_events (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  context_id uuid
    references public.learning_contexts(id)
    on delete set null,

  occurred_at timestamptz not null default now(),

  source_kind text not null
    check (source_kind in (
      'assessment_response','tutor_observation','homework','ai_tutor',
      'academy_activity','self_report','manual_adjustment','import'
    )),

  source_id uuid,

  question_id uuid
    references public.academic_questions(id)
    on delete set null,

  concept_id uuid
    references public.academic_concepts(id)
    on delete restrict,

  objective_id uuid
    references public.academic_learning_objectives(id)
    on delete restrict,

  evidence_type text not null
    check (evidence_type in (
      'correct','incorrect','partial','demonstrated','assisted',
      'struggled','reviewed','self_reported'
    )),

  evidence_score numeric(6,5) not null
    check (evidence_score between 0 and 1),

  weight numeric(8,4) not null default 1
    check (weight > 0 and weight <= 20),

  assistance_level numeric(6,5) not null default 0
    check (assistance_level between 0 and 1),

  confidence numeric(6,5) not null default 1
    check (confidence between 0 and 1),

  difficulty smallint
    check (difficulty is null or difficulty between 1 and 5),

  decay_half_life_days numeric(8,2) not null default 90
    check (decay_half_life_days > 0),

  independent boolean not null default true,
  algorithm_version text not null default 'evidence-v1',
  metadata jsonb not null default '{}'::jsonb,

  check (objective_id is not null or concept_id is not null),
  unique (source_kind, source_id, objective_id)
);

create index if not exists learner_evidence_learner_objective_idx
  on public.learner_evidence_events(learner_id, objective_id, occurred_at desc)
  where objective_id is not null;

create index if not exists learner_evidence_learner_concept_idx
  on public.learner_evidence_events(learner_id, concept_id, occurred_at desc)
  where concept_id is not null;

comment on table public.learner_evidence_events is
  'Append-style MAT learning evidence ledger. Assessment answers, tutor observations, Academy activity and AI Tutor interactions become comparable evidence from which mastery can be recomputed.';


create table if not exists public.learner_objective_mastery (
  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  objective_id uuid not null
    references public.academic_learning_objectives(id)
    on delete restrict,

  concept_id uuid not null
    references public.academic_concepts(id)
    on delete restrict,

  mastery_score numeric(6,5) not null default 0
    check (mastery_score between 0 and 1),

  confidence numeric(6,5) not null default 0
    check (confidence between 0 and 1),

  mastery_state text not null default 'unseen'
    check (mastery_state in ('unseen','introduced','developing','secure','mastered','needs_review')),

  evidence_count integer not null default 0
    check (evidence_count >= 0),

  independent_evidence_count integer not null default 0
    check (independent_evidence_count >= 0),

  effective_evidence_weight numeric(12,6) not null default 0
    check (effective_evidence_weight >= 0),

  last_evidence_at timestamptz,
  last_independent_success_at timestamptz,
  next_review_at timestamptz,
  algorithm_version text not null default 'mastery-v1',
  updated_at timestamptz not null default now(),
  metadata jsonb not null default '{}'::jsonb,

  primary key (learner_id, objective_id)
);

create index if not exists learner_objective_mastery_state_idx
  on public.learner_objective_mastery(learner_id, mastery_state, mastery_score, updated_at desc);

create index if not exists learner_objective_mastery_review_idx
  on public.learner_objective_mastery(learner_id, next_review_at)
  where next_review_at is not null;


create table if not exists public.learner_concept_mastery (
  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  concept_id uuid not null
    references public.academic_concepts(id)
    on delete restrict,

  mastery_score numeric(6,5) not null default 0
    check (mastery_score between 0 and 1),

  confidence numeric(6,5) not null default 0
    check (confidence between 0 and 1),

  mastery_state text not null default 'unseen'
    check (mastery_state in ('unseen','introduced','developing','secure','mastered','needs_review')),

  objective_count integer not null default 0
    check (objective_count >= 0),

  covered_objective_count integer not null default 0
    check (covered_objective_count >= 0),

  mastered_objective_count integer not null default 0
    check (mastered_objective_count >= 0),

  evidence_count integer not null default 0
    check (evidence_count >= 0),

  last_evidence_at timestamptz,
  next_review_at timestamptz,
  algorithm_version text not null default 'mastery-v1',
  updated_at timestamptz not null default now(),
  metadata jsonb not null default '{}'::jsonb,

  primary key (learner_id, concept_id)
);

create index if not exists learner_concept_mastery_state_idx
  on public.learner_concept_mastery(learner_id, mastery_state, mastery_score, updated_at desc);


create table if not exists public.learner_mastery_snapshots (
  id uuid primary key default gen_random_uuid(),
  captured_at timestamptz not null default now(),

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  objective_id uuid
    references public.academic_learning_objectives(id)
    on delete restrict,

  concept_id uuid
    references public.academic_concepts(id)
    on delete restrict,

  mastery_score numeric(6,5) not null
    check (mastery_score between 0 and 1),

  confidence numeric(6,5) not null
    check (confidence between 0 and 1),

  mastery_state text not null
    check (mastery_state in ('unseen','introduced','developing','secure','mastered','needs_review')),

  evidence_count integer not null default 0
    check (evidence_count >= 0),

  reason text,
  algorithm_version text not null,
  metadata jsonb not null default '{}'::jsonb,

  check ((objective_id is not null) <> (concept_id is not null))
);

create index if not exists learner_mastery_snapshots_objective_idx
  on public.learner_mastery_snapshots(learner_id, objective_id, captured_at desc)
  where objective_id is not null;

create index if not exists learner_mastery_snapshots_concept_idx
  on public.learner_mastery_snapshots(learner_id, concept_id, captured_at desc)
  where concept_id is not null;


create table if not exists public.academic_concept_prerequisites (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),

  concept_id uuid not null
    references public.academic_concepts(id)
    on delete cascade,

  prerequisite_concept_id uuid not null
    references public.academic_concepts(id)
    on delete cascade,

  relationship_type text not null default 'required'
    check (relationship_type in ('required','recommended','helpful')),

  strength numeric(5,4) not null default 1
    check (strength > 0 and strength <= 1),

  rationale text,
  lifecycle_status text not null default 'draft'
    check (lifecycle_status in ('draft','review','approved','published','archived')),

  metadata jsonb not null default '{}'::jsonb,

  check (concept_id <> prerequisite_concept_id),
  unique (concept_id, prerequisite_concept_id)
);

create index if not exists academic_concept_prerequisites_reverse_idx
  on public.academic_concept_prerequisites(prerequisite_concept_id, concept_id);


create table if not exists public.academic_objective_prerequisites (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),

  objective_id uuid not null
    references public.academic_learning_objectives(id)
    on delete cascade,

  prerequisite_objective_id uuid not null
    references public.academic_learning_objectives(id)
    on delete cascade,

  relationship_type text not null default 'required'
    check (relationship_type in ('required','recommended','helpful')),

  strength numeric(5,4) not null default 1
    check (strength > 0 and strength <= 1),

  rationale text,
  lifecycle_status text not null default 'draft'
    check (lifecycle_status in ('draft','review','approved','published','archived')),

  metadata jsonb not null default '{}'::jsonb,

  check (objective_id <> prerequisite_objective_id),
  unique (objective_id, prerequisite_objective_id)
);

create index if not exists academic_objective_prerequisites_reverse_idx
  on public.academic_objective_prerequisites(prerequisite_objective_id, objective_id);


create table if not exists public.learner_learning_recommendations (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  learner_id uuid not null
    references public.learner_profiles(id)
    on delete restrict,

  context_id uuid
    references public.learning_contexts(id)
    on delete set null,

  recommendation_type text not null
    check (recommendation_type in (
      'learn','review','practice','diagnostic','assessment','prerequisite','challenge'
    )),

  concept_id uuid
    references public.academic_concepts(id)
    on delete set null,

  objective_id uuid
    references public.academic_learning_objectives(id)
    on delete set null,

  question_id uuid
    references public.academic_questions(id)
    on delete set null,

  assessment_id uuid
    references public.academic_assessments(id)
    on delete set null,

  priority smallint not null default 50
    check (priority between 0 and 100),

  reason_code text not null,
  rationale text,

  generated_by text not null default 'mastery_engine'
    check (generated_by in ('rules','mastery_engine','ai_tutor','tutor','admin')),

  model_version text,

  status text not null default 'active'
    check (status in ('active','accepted','completed','dismissed','expired')),

  expires_at timestamptz,
  metadata jsonb not null default '{}'::jsonb,

  check (
    concept_id is not null
    or objective_id is not null
    or question_id is not null
    or assessment_id is not null
  )
);

create index if not exists learner_learning_recommendations_active_idx
  on public.learner_learning_recommendations(learner_id, status, priority desc, created_at desc);


-- Recalculate one objective from its evidence ledger.
-- v1 deliberately uses transparent, versioned heuristics instead of an opaque model.
create or replace function public.mat_recalculate_objective_mastery(
  p_learner_id uuid,
  p_objective_id uuid
)
returns void
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_concept_id uuid;
  v_score numeric;
  v_effective_weight numeric;
  v_confidence numeric;
  v_evidence_count integer;
  v_independent_count integer;
  v_last_evidence timestamptz;
  v_last_independent_success timestamptz;
  v_state text;
  v_next_review timestamptz;
begin
  select alo.concept_id
  into v_concept_id
  from public.academic_learning_objectives alo
  where alo.id = p_objective_id;

  if v_concept_id is null then
    raise exception 'Unknown learning objective: %', p_objective_id;
  end if;

  with evidence as (
    select
      e.*,
      e.weight
      * power(
          0.5::numeric,
          greatest(extract(epoch from (now() - e.occurred_at)) / 86400.0, 0)
          / e.decay_half_life_days
        )
      * case when e.independent then 1.0 else 0.75 end
      * (1.0 - 0.5 * e.assistance_level)
      * greatest(e.confidence, 0.10) as effective_weight
    from public.learner_evidence_events e
    where e.learner_id = p_learner_id
      and e.objective_id = p_objective_id
  )
  select
    coalesce(sum(evidence_score * effective_weight) / nullif(sum(effective_weight), 0), 0),
    coalesce(sum(effective_weight), 0),
    coalesce(1 - exp((-coalesce(sum(effective_weight),0) / 3.0)::double precision), 0),
    count(*)::integer,
    count(*) filter (where independent)::integer,
    max(occurred_at),
    max(occurred_at) filter (where independent and evidence_score >= 0.80)
  into
    v_score,
    v_effective_weight,
    v_confidence,
    v_evidence_count,
    v_independent_count,
    v_last_evidence,
    v_last_independent_success
  from evidence;

  if v_evidence_count = 0 then
    v_state := 'unseen';
    v_next_review := null;
  elsif v_score >= 0.85 and v_confidence >= 0.60 then
    v_state := 'mastered';
    v_next_review := v_last_evidence + interval '60 days';
  elsif v_score >= 0.70 then
    v_state := 'secure';
    v_next_review := v_last_evidence + interval '30 days';
  elsif v_score >= 0.45 then
    v_state := 'developing';
    v_next_review := v_last_evidence + interval '14 days';
  else
    v_state := 'introduced';
    v_next_review := v_last_evidence + interval '7 days';
  end if;

  if v_next_review is not null
     and v_next_review < now()
     and v_state in ('secure','mastered') then
    v_state := 'needs_review';
  end if;

  insert into public.learner_objective_mastery (
    learner_id,
    objective_id,
    concept_id,
    mastery_score,
    confidence,
    mastery_state,
    evidence_count,
    independent_evidence_count,
    effective_evidence_weight,
    last_evidence_at,
    last_independent_success_at,
    next_review_at,
    algorithm_version,
    updated_at
  )
  values (
    p_learner_id,
    p_objective_id,
    v_concept_id,
    least(greatest(v_score,0),1),
    least(greatest(v_confidence,0),1),
    v_state,
    v_evidence_count,
    v_independent_count,
    v_effective_weight,
    v_last_evidence,
    v_last_independent_success,
    v_next_review,
    'mastery-v1',
    now()
  )
  on conflict (learner_id, objective_id) do update
  set
    concept_id = excluded.concept_id,
    mastery_score = excluded.mastery_score,
    confidence = excluded.confidence,
    mastery_state = excluded.mastery_state,
    evidence_count = excluded.evidence_count,
    independent_evidence_count = excluded.independent_evidence_count,
    effective_evidence_weight = excluded.effective_evidence_weight,
    last_evidence_at = excluded.last_evidence_at,
    last_independent_success_at = excluded.last_independent_success_at,
    next_review_at = excluded.next_review_at,
    algorithm_version = excluded.algorithm_version,
    updated_at = now();
end
$$;


create or replace function public.mat_recalculate_concept_mastery(
  p_learner_id uuid,
  p_concept_id uuid
)
returns void
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_objective_count integer;
  v_covered integer;
  v_mastered integer;
  v_score numeric;
  v_confidence numeric;
  v_evidence_count integer;
  v_last_evidence timestamptz;
  v_next_review timestamptz;
  v_state text;
begin
  select count(*)::integer
  into v_objective_count
  from public.academic_learning_objectives alo
  where alo.concept_id = p_concept_id;

  select
    count(*) filter (where lom.evidence_count > 0)::integer,
    count(*) filter (where lom.mastery_state = 'mastered')::integer,
    coalesce(
      sum(lom.mastery_score * greatest(lom.confidence, 0.25))
      / nullif(sum(greatest(lom.confidence, 0.25)), 0),
      0
    ),
    coalesce(avg(lom.confidence), 0),
    coalesce(sum(lom.evidence_count), 0)::integer,
    max(lom.last_evidence_at),
    min(lom.next_review_at) filter (where lom.next_review_at is not null)
  into
    v_covered,
    v_mastered,
    v_score,
    v_confidence,
    v_evidence_count,
    v_last_evidence,
    v_next_review
  from public.learner_objective_mastery lom
  where lom.learner_id = p_learner_id
    and lom.concept_id = p_concept_id;

  if coalesce(v_covered,0) = 0 then
    v_state := 'unseen';
  elsif v_next_review is not null and v_next_review < now() and v_score >= 0.70 then
    v_state := 'needs_review';
  elsif v_score >= 0.85
        and v_confidence >= 0.60
        and v_covered >= greatest(1, ceil(v_objective_count * 0.60)::integer) then
    v_state := 'mastered';
  elsif v_score >= 0.70 then
    v_state := 'secure';
  elsif v_score >= 0.45 then
    v_state := 'developing';
  else
    v_state := 'introduced';
  end if;

  insert into public.learner_concept_mastery (
    learner_id,
    concept_id,
    mastery_score,
    confidence,
    mastery_state,
    objective_count,
    covered_objective_count,
    mastered_objective_count,
    evidence_count,
    last_evidence_at,
    next_review_at,
    algorithm_version,
    updated_at
  )
  values (
    p_learner_id,
    p_concept_id,
    least(greatest(coalesce(v_score,0),0),1),
    least(greatest(coalesce(v_confidence,0),0),1),
    v_state,
    coalesce(v_objective_count,0),
    coalesce(v_covered,0),
    coalesce(v_mastered,0),
    coalesce(v_evidence_count,0),
    v_last_evidence,
    v_next_review,
    'mastery-v1',
    now()
  )
  on conflict (learner_id, concept_id) do update
  set
    mastery_score = excluded.mastery_score,
    confidence = excluded.confidence,
    mastery_state = excluded.mastery_state,
    objective_count = excluded.objective_count,
    covered_objective_count = excluded.covered_objective_count,
    mastered_objective_count = excluded.mastered_objective_count,
    evidence_count = excluded.evidence_count,
    last_evidence_at = excluded.last_evidence_at,
    next_review_at = excluded.next_review_at,
    algorithm_version = excluded.algorithm_version,
    updated_at = now();
end
$$;


-- Convert one scored assessment response into objective-level evidence and refresh
-- the corresponding objective/concept mastery states. Re-running is idempotent for
-- that response/objective pair because the evidence source key is unique.
create or replace function public.mat_refresh_mastery_from_response(
  p_response_id uuid
)
returns void
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_response public.learner_assessment_responses%rowtype;
  v_item public.learner_assessment_attempt_items%rowtype;
  v_attempt public.learner_assessment_attempts%rowtype;
  v_context_id uuid;
  v_score numeric;
  v_weight numeric;
  v_evidence_type text;
  v_independent boolean;
  r record;
begin
  select *
  into v_response
  from public.learner_assessment_responses
  where id = p_response_id;

  if not found then
    raise exception 'Unknown response: %', p_response_id;
  end if;

  if v_response.grading_status not in ('auto_scored','scored') then
    raise exception 'Response % is not scored yet', p_response_id;
  end if;

  select *
  into v_item
  from public.learner_assessment_attempt_items
  where id = v_response.attempt_item_id;

  select *
  into v_attempt
  from public.learner_assessment_attempts
  where id = v_response.attempt_id;

  v_context_id := v_attempt.context_id;

  if not exists (
    select 1
    from public.learner_assessment_attempt_item_objectives aio
    where aio.attempt_item_id = v_item.id
  ) and v_item.question_id is not null then
    perform public.mat_snapshot_attempt_item_mappings(v_item.id);
  end if;

  if not exists (
    select 1
    from public.learner_assessment_attempt_item_objectives aio
    where aio.attempt_item_id = v_item.id
  ) then
    raise exception 'Attempt item % has no learning-objective snapshot', v_item.id;
  end if;

  if v_response.max_score is not null and v_response.max_score > 0 and v_response.score_awarded is not null then
    v_score := least(greatest(v_response.score_awarded / v_response.max_score, 0), 1);
  elsif v_response.is_correct is true then
    v_score := 1;
  elsif v_response.is_correct is false then
    v_score := 0;
  else
    raise exception 'Response % has no usable score', p_response_id;
  end if;

  v_weight := least(greatest(coalesce(v_item.marks_available,1),0.25),5);
  v_independent := v_response.assistance_level < 0.25
                   and v_response.hints_used = 0
                   and not v_response.solution_viewed;

  v_evidence_type := case
    when v_score >= 0.999 and v_independent then 'correct'
    when v_score >= 0.80 then 'demonstrated'
    when v_score >= 0.40 then 'partial'
    else 'incorrect'
  end;

  for r in
    select
      aio.learning_objective_id as objective_id,
      alo.concept_id
    from public.learner_assessment_attempt_item_objectives aio
    join public.academic_learning_objectives alo
      on alo.id = aio.learning_objective_id
    where aio.attempt_item_id = v_item.id
  loop
    insert into public.learner_evidence_events (
      learner_id,
      context_id,
      occurred_at,
      source_kind,
      source_id,
      question_id,
      concept_id,
      objective_id,
      evidence_type,
      evidence_score,
      weight,
      assistance_level,
      confidence,
      difficulty,
      decay_half_life_days,
      independent,
      algorithm_version,
      metadata
    )
    values (
      v_response.learner_id,
      v_context_id,
      coalesce(v_response.submitted_at, v_response.graded_at, now()),
      'assessment_response',
      v_response.id,
      v_item.question_id,
      r.concept_id,
      r.objective_id,
      v_evidence_type,
      v_score,
      v_weight,
      v_response.assistance_level,
      1,
      v_item.difficulty_snapshot,
      90,
      v_independent,
      'evidence-v1',
      jsonb_build_object(
        'attempt_id', v_response.attempt_id,
        'attempt_item_id', v_response.attempt_item_id,
        'grading_method', v_response.grading_method,
        'hints_used', v_response.hints_used,
        'solution_viewed', v_response.solution_viewed
      )
    )
    on conflict (source_kind, source_id, objective_id) do update
    set
      occurred_at = excluded.occurred_at,
      concept_id = excluded.concept_id,
      evidence_type = excluded.evidence_type,
      evidence_score = excluded.evidence_score,
      weight = excluded.weight,
      assistance_level = excluded.assistance_level,
      difficulty = excluded.difficulty,
      independent = excluded.independent,
      metadata = excluded.metadata;

    perform public.mat_recalculate_objective_mastery(
      v_response.learner_id,
      r.objective_id
    );

    perform public.mat_recalculate_concept_mastery(
      v_response.learner_id,
      r.concept_id
    );
  end loop;
end
$$;


revoke all on function public.mat_recalculate_objective_mastery(uuid,uuid) from PUBLIC, anon, authenticated;
revoke all on function public.mat_recalculate_concept_mastery(uuid,uuid) from PUBLIC, anon, authenticated;
revoke all on function public.mat_refresh_mastery_from_response(uuid) from PUBLIC, anon, authenticated;

grant execute on function public.mat_recalculate_objective_mastery(uuid,uuid) to service_role;
grant execute on function public.mat_recalculate_concept_mastery(uuid,uuid) to service_role;
grant execute on function public.mat_refresh_mastery_from_response(uuid) to service_role;


alter table public.learner_evidence_events enable row level security;
alter table public.learner_objective_mastery enable row level security;
alter table public.learner_concept_mastery enable row level security;
alter table public.learner_mastery_snapshots enable row level security;
alter table public.academic_concept_prerequisites enable row level security;
alter table public.academic_objective_prerequisites enable row level security;
alter table public.learner_learning_recommendations enable row level security;

revoke all on table public.learner_evidence_events from anon, authenticated;
revoke all on table public.learner_objective_mastery from anon, authenticated;
revoke all on table public.learner_concept_mastery from anon, authenticated;
revoke all on table public.learner_mastery_snapshots from anon, authenticated;
revoke all on table public.academic_concept_prerequisites from anon, authenticated;
revoke all on table public.academic_objective_prerequisites from anon, authenticated;
revoke all on table public.learner_learning_recommendations from anon, authenticated;

grant select, insert, update, delete on table public.learner_evidence_events to service_role;
grant select, insert, update, delete on table public.learner_objective_mastery to service_role;
grant select, insert, update, delete on table public.learner_concept_mastery to service_role;
grant select, insert, update, delete on table public.learner_mastery_snapshots to service_role;
grant select, insert, update, delete on table public.academic_concept_prerequisites to service_role;
grant select, insert, update, delete on table public.academic_objective_prerequisites to service_role;
grant select, insert, update, delete on table public.learner_learning_recommendations to service_role;

comment on table public.learner_objective_mastery is
  'Current recomputable mastery state at learning-objective resolution. Used by diagnostics, adaptive testing, Academy progression and future AI Tutor planning.';

comment on table public.academic_concept_prerequisites is
  'Directed concept prerequisite graph. This lets future MAT systems reason about why a learner is stuck and what should be taught before a target concept.';

comment on table public.learner_learning_recommendations is
  'Action layer generated from mastery and prerequisite evidence. Can be produced by deterministic rules, tutors, or future AI Tutor models while retaining provenance.';


do $$
begin
  if to_regclass('public.learner_evidence_events') is null then
    raise exception 'learner_evidence_events was not created';
  end if;
  if to_regclass('public.learner_objective_mastery') is null then
    raise exception 'learner_objective_mastery was not created';
  end if;
  if to_regclass('public.academic_concept_prerequisites') is null then
    raise exception 'academic_concept_prerequisites was not created';
  end if;
end
$$;

commit;
