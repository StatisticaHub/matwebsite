-- ============================================================
-- MAT SCHOLARLY CONTENT GOVERNANCE v0.2
--
-- Adds:
--   1. Complete immutable scholarly snapshots
--   2. Governed scholarly-content update RPC
--
-- The existing mat_update_academic_content_block() remains
-- responsible for the established lifecycle/review workflow.
--
-- The new RPC calls it inside the same PostgreSQL transaction,
-- then saves the scholarly metadata and full version snapshot.
--
-- Therefore:
--   • published / archived protections remain intact
--   • editing approved content still invalidates approval
--   • existing review-history events remain intact
--   • scholarly metadata cannot bypass governance
--   • partial writes roll back atomically
-- ============================================================


-- ============================================================
-- 1. FULL SCHOLARLY VERSION SNAPSHOTS
-- ============================================================

create table if not exists
public.academic_content_scholarly_versions (
  id uuid primary key
    default gen_random_uuid(),

  created_at timestamptz
    not null default now(),

  content_block_id uuid not null
    references public.academic_content_blocks(id)
    on delete restrict,

  concept_id uuid not null
    references public.academic_concepts(id)
    on delete restrict,

  reviewer_user_id uuid,

  reviewer_email text,

  reason text
    not null default 'scholarly_edit',

  lifecycle_status_snapshot text not null,

  block_type_snapshot text not null,

  title_snapshot text,

  body_snapshot text not null,

  academic_level_snapshot text not null,

  rigor_level_snapshot smallint,

  estimated_reading_minutes_snapshot integer,

  learning_purpose_snapshot text,

  audience_note_snapshot text,

  prerequisites_note_snapshot text,

  source_note_snapshot text,

  review_notes_snapshot text
);


create index if not exists
academic_content_scholarly_versions_block_idx
on public.academic_content_scholarly_versions(
  content_block_id,
  created_at desc
);


create index if not exists
academic_content_scholarly_versions_concept_idx
on public.academic_content_scholarly_versions(
  concept_id,
  created_at desc
);


create index if not exists
academic_content_scholarly_versions_reviewer_idx
on public.academic_content_scholarly_versions(
  reviewer_user_id,
  created_at desc
);


alter table public.academic_content_scholarly_versions
  enable row level security;


revoke all
on table public.academic_content_scholarly_versions
from anon, authenticated;


grant
  select,
  insert,
  update,
  delete
on table public.academic_content_scholarly_versions
to service_role;


comment on table
  public.academic_content_scholarly_versions
is
  'Immutable-style complete scholarly snapshots of MAT Academic Knowledge content after governed authoring edits.';


-- ============================================================
-- 2. GOVERNED SCHOLARLY SAVE RPC
-- ============================================================

create or replace function
public.mat_update_scholarly_academic_content_block(
  p_block_id uuid,
  p_concept_id uuid,

  p_block_type text,
  p_title text,
  p_body text,

  p_academic_level text,
  p_rigor_level smallint,
  p_estimated_reading_minutes integer,

  p_learning_purpose text,
  p_audience_note text,
  p_prerequisites_note text,

  p_source_note text,
  p_review_notes text,

  p_reviewer_user_id uuid,
  p_reviewer_email text
)
returns uuid
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_existing public.academic_content_blocks%rowtype;
  v_updated public.academic_content_blocks%rowtype;
begin

  -- ----------------------------------------------------------
  -- Identity / required content
  -- ----------------------------------------------------------

  if nullif(
    btrim(coalesce(p_reviewer_email, '')),
    ''
  ) is null then
    raise exception
      'Reviewer email is required.';
  end if;


  if p_block_id is null then
    raise exception
      'Content block is required.';
  end if;


  if p_concept_id is null then
    raise exception
      'Concept is required.';
  end if;


  if nullif(
    btrim(coalesce(p_body, '')),
    ''
  ) is null then
    raise exception
      'Academic content body is required.';
  end if;


  -- ----------------------------------------------------------
  -- Scholarly content type
  -- ----------------------------------------------------------

  if p_block_type not in (
    'explanation',
    'intuition',
    'derivation',
    'worked_example',
    'misconception',
    'teaching_strategy',
    'summary',
    'note',

    'definition',
    'notation',
    'assumption',
    'theorem',
    'lemma',
    'proposition',
    'proof',
    'counterexample',
    'edge_case',
    'application',
    'interpretation',
    'common_error',
    'computational_example',
    'r_lab',
    'python_lab',
    'code_lab',
    'exam_strategy',
    'research_connection',
    'historical_note',
    'further_reading',
    'reference'
  ) then
    raise exception
      'Invalid scholarly content type.';
  end if;


  -- ----------------------------------------------------------
  -- Academic depth
  -- ----------------------------------------------------------

  if p_academic_level not in (
    'general',
    'foundation',
    'secondary',
    'introductory_undergraduate',
    'intermediate_undergraduate',
    'advanced_undergraduate',
    'masters',
    'advanced_masters',
    'doctoral',
    'research'
  ) then
    raise exception
      'Invalid academic level.';
  end if;


  if (
    p_rigor_level is not null
    and (
      p_rigor_level < 1
      or p_rigor_level > 5
    )
  ) then
    raise exception
      'Rigor level must be between 1 and 5.';
  end if;


  if (
    p_estimated_reading_minutes is not null
    and p_estimated_reading_minutes <= 0
  ) then
    raise exception
      'Estimated reading minutes must be positive.';
  end if;


  -- ----------------------------------------------------------
  -- Lock and validate canonical block
  -- ----------------------------------------------------------

  select *
  into v_existing
  from public.academic_content_blocks
  where id = p_block_id
    and concept_id = p_concept_id
  for update;


  if not found then
    raise exception
      'Academic content block not found for this concept.';
  end if;


  -- ----------------------------------------------------------
  -- Existing governance
  --
  -- This preserves the established rules:
  --
  -- approved -> review when edited
  -- published -> blocked
  -- archived  -> blocked
  --
  -- It also creates the normal review-history event.
  --
  -- If any later statement fails, PostgreSQL rolls this call
  -- back together with the rest of this function.
  -- ----------------------------------------------------------

  perform public.mat_update_academic_content_block(
    p_block_id,
    p_concept_id,
    p_title,
    p_body,
    p_review_notes,
    p_reviewer_user_id,
    p_reviewer_email
  );


  -- ----------------------------------------------------------
  -- Save scholarly metadata
  -- ----------------------------------------------------------

  update public.academic_content_blocks
  set
    block_type = p_block_type,

    academic_level = p_academic_level,

    rigor_level = p_rigor_level,

    estimated_reading_minutes =
      p_estimated_reading_minutes,

    learning_purpose =
      nullif(
        btrim(coalesce(
          p_learning_purpose,
          ''
        )),
        ''
      ),

    audience_note =
      nullif(
        btrim(coalesce(
          p_audience_note,
          ''
        )),
        ''
      ),

    prerequisites_note =
      nullif(
        btrim(coalesce(
          p_prerequisites_note,
          ''
        )),
        ''
      ),

    source_note =
      nullif(
        btrim(coalesce(
          p_source_note,
          ''
        )),
        ''
      ),

    updated_at = now()

  where id = p_block_id
    and concept_id = p_concept_id

  returning *
  into v_updated;


  if not found then
    raise exception
      'Academic content block disappeared during update.';
  end if;


  -- ----------------------------------------------------------
  -- Full scholarly snapshot
  -- ----------------------------------------------------------

  insert into
  public.academic_content_scholarly_versions (
    content_block_id,
    concept_id,

    reviewer_user_id,
    reviewer_email,

    reason,

    lifecycle_status_snapshot,

    block_type_snapshot,

    title_snapshot,
    body_snapshot,

    academic_level_snapshot,
    rigor_level_snapshot,

    estimated_reading_minutes_snapshot,

    learning_purpose_snapshot,
    audience_note_snapshot,
    prerequisites_note_snapshot,

    source_note_snapshot,
    review_notes_snapshot
  )
  values (
    v_updated.id,
    v_updated.concept_id,

    p_reviewer_user_id,
    btrim(p_reviewer_email),

    'scholarly_edit',

    v_updated.lifecycle_status,

    v_updated.block_type,

    v_updated.title,
    v_updated.body,

    v_updated.academic_level,
    v_updated.rigor_level,

    v_updated.estimated_reading_minutes,

    v_updated.learning_purpose,
    v_updated.audience_note,
    v_updated.prerequisites_note,

    v_updated.source_note,
    v_updated.review_notes
  );


  return v_updated.id;
end;
$$;


-- ============================================================
-- 3. FUNCTION SECURITY
-- ============================================================

revoke execute on function
public.mat_update_scholarly_academic_content_block(
  uuid,
  uuid,

  text,
  text,
  text,

  text,
  smallint,
  integer,

  text,
  text,
  text,

  text,
  text,

  uuid,
  text
)
from public, anon, authenticated;


grant execute on function
public.mat_update_scholarly_academic_content_block(
  uuid,
  uuid,

  text,
  text,
  text,

  text,
  smallint,
  integer,

  text,
  text,
  text,

  text,
  text,

  uuid,
  text
)
to service_role;


comment on function
public.mat_update_scholarly_academic_content_block(
  uuid,
  uuid,

  text,
  text,
  text,

  text,
  smallint,
  integer,

  text,
  text,
  text,

  text,
  text,

  uuid,
  text
)
is
  'Governed MAT scholarly content editor. Preserves the existing Academic Knowledge review lifecycle, saves academic-depth metadata atomically, and records a complete scholarly version snapshot.';

