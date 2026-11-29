-- ============================================================
-- MAT SCHOLARLY CONTENT MODEL v0.2
--
-- Extends the Academic Knowledge Engine for rigorous,
-- university-grade academic material.
--
-- Goals:
--
--   • deep level-specific treatments
--   • formal definitions / notation
--   • theorems / lemmas / propositions
--   • proofs and derivations
--   • worked examples / counterexamples
--   • computational laboratories
--   • applications / interpretation
--   • misconceptions / common errors
--   • research connections
--   • scholarly references and provenance
--
-- Existing content is preserved.
-- ============================================================


-- ============================================================
-- 1. EXPAND ACADEMIC CONTENT BLOCK TYPES
-- ============================================================

do $$
declare
  v_constraint record;
begin
  for v_constraint in
    select
      c.conname
    from pg_constraint c
    join pg_class t
      on t.oid = c.conrelid
    join pg_namespace n
      on n.oid = t.relnamespace
    where n.nspname = 'public'
      and t.relname = 'academic_content_blocks'
      and c.contype = 'c'
      and pg_get_constraintdef(c.oid)
        ilike '%block_type%'
  loop
    execute format(
      'alter table public.academic_content_blocks drop constraint %I',
      v_constraint.conname
    );
  end loop;
end
$$;


alter table public.academic_content_blocks
add constraint academic_content_blocks_block_type_check
check (
  block_type in (
    -- Existing v0.1 types
    'explanation',
    'intuition',
    'derivation',
    'worked_example',
    'misconception',
    'teaching_strategy',
    'summary',
    'note',

    -- Scholarly v0.2 types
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
  )
);


-- ============================================================
-- 2. ACADEMIC DEPTH / PEDAGOGICAL METADATA
--
-- "general" preserves existing material without pretending
-- that its level has already been classified.
-- ============================================================

alter table public.academic_content_blocks
add column if not exists academic_level text
not null default 'general';


alter table public.academic_content_blocks
drop constraint if exists
academic_content_blocks_academic_level_check;


alter table public.academic_content_blocks
add constraint
academic_content_blocks_academic_level_check
check (
  academic_level in (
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
  )
);


alter table public.academic_content_blocks
add column if not exists rigor_level smallint;


alter table public.academic_content_blocks
drop constraint if exists
academic_content_blocks_rigor_level_check;


alter table public.academic_content_blocks
add constraint
academic_content_blocks_rigor_level_check
check (
  rigor_level is null
  or rigor_level between 1 and 5
);


alter table public.academic_content_blocks
add column if not exists
estimated_reading_minutes integer;


alter table public.academic_content_blocks
drop constraint if exists
academic_content_blocks_reading_minutes_check;


alter table public.academic_content_blocks
add constraint
academic_content_blocks_reading_minutes_check
check (
  estimated_reading_minutes is null
  or estimated_reading_minutes > 0
);


alter table public.academic_content_blocks
add column if not exists
learning_purpose text;


alter table public.academic_content_blocks
add column if not exists
audience_note text;


alter table public.academic_content_blocks
add column if not exists
prerequisites_note text;


comment on column
  public.academic_content_blocks.academic_level
is
  'Academic depth of this treatment, allowing the same canonical concept to have level-specific explanations from foundation through research.';


comment on column
  public.academic_content_blocks.rigor_level
is
  'Optional scholarly rigor score from 1 to 5. Higher values indicate greater mathematical, theoretical or research depth.';


comment on column
  public.academic_content_blocks.learning_purpose
is
  'What this specific content block is intended to help the learner understand, derive, practise or connect.';


comment on column
  public.academic_content_blocks.audience_note
is
  'Optional author guidance describing the intended learner background or audience for this treatment.';


comment on column
  public.academic_content_blocks.prerequisites_note
is
  'Optional block-level prerequisite guidance in addition to canonical concept graph prerequisites.';


create index if not exists
  academic_content_blocks_level_idx
on public.academic_content_blocks(
  concept_id,
  academic_level,
  sort_order
);


create index if not exists
  academic_content_blocks_type_level_idx
on public.academic_content_blocks(
  block_type,
  academic_level
);


-- ============================================================
-- 3. SCHOLARLY REFERENCES
--
-- References are canonical reusable records rather than
-- citations embedded only inside free text.
-- ============================================================

create table if not exists
public.academic_references (
  id uuid primary key
    default gen_random_uuid(),

  created_at timestamptz
    not null default now(),

  updated_at timestamptz
    not null default now(),

  reference_type text
    not null default 'other'
    check (
      reference_type in (
        'textbook',
        'book',
        'journal_article',
        'conference_paper',
        'lecture_notes',
        'official_documentation',
        'dataset',
        'standard',
        'report',
        'thesis',
        'web_resource',
        'other'
      )
    ),

  title text not null,

  authors text,

  publication_year smallint,

  publisher text,

  journal text,

  volume text,

  issue text,

  pages text,

  doi text,

  isbn text,

  url text,

  citation_text text,

  source_note text,

  constraint academic_references_year_check
    check (
      publication_year is null
      or publication_year between 1000 and 2200
    )
);


create unique index if not exists
academic_references_doi_unique_idx
on public.academic_references(
  lower(doi)
)
where nullif(btrim(doi), '') is not null;


create index if not exists
academic_references_type_idx
on public.academic_references(
  reference_type,
  publication_year desc
);


comment on table public.academic_references is
  'Canonical scholarly references supporting MAT Academic Knowledge content, including books, journal articles, documentation, standards and research sources.';


-- ============================================================
-- 4. CONTENT BLOCK ↔ REFERENCE MAPPING
-- ============================================================

create table if not exists
public.academic_content_block_references (
  id uuid primary key
    default gen_random_uuid(),

  created_at timestamptz
    not null default now(),

  content_block_id uuid not null
    references public.academic_content_blocks(id)
    on delete cascade,

  reference_id uuid not null
    references public.academic_references(id)
    on delete restrict,

  citation_role text
    not null default 'supporting'
    check (
      citation_role in (
        'primary_source',
        'supporting',
        'verification',
        'further_reading',
        'historical',
        'computational',
        'data_source'
      )
    ),

  locator text,

  note text,

  sort_order integer
    not null default 0,

  unique(
    content_block_id,
    reference_id,
    citation_role
  )
);


create index if not exists
academic_content_block_references_block_idx
on public.academic_content_block_references(
  content_block_id,
  sort_order
);


create index if not exists
academic_content_block_references_reference_idx
on public.academic_content_block_references(
  reference_id
);


comment on table
  public.academic_content_block_references
is
  'Structured scholarly citations linking MAT academic content blocks to reusable academic references.';


-- ============================================================
-- 5. SECURITY
--
-- Scholarly authoring remains internal/server-side.
-- ============================================================

alter table public.academic_references
  enable row level security;

alter table public.academic_content_block_references
  enable row level security;


revoke all
on table public.academic_references
from anon, authenticated;


revoke all
on table public.academic_content_block_references
from anon, authenticated;


grant
  select,
  insert,
  update,
  delete
on table public.academic_references
to service_role;


grant
  select,
  insert,
  update,
  delete
on table public.academic_content_block_references
to service_role;


-- ============================================================
-- 6. DOCUMENT INTENDED ACADEMIC STANDARD
-- ============================================================

comment on table public.academic_content_blocks is
  'Canonical MAT Academic Knowledge blocks. Supports layered scholarly treatments including definitions, notation, assumptions, formal results, proofs, derivations, examples, computational laboratories, applications, misconceptions, teaching strategies and research connections across learner levels.';

