-- ============================================================
-- MAT Academic Course Guarded Publishing v1
--
-- Lifecycle:
--   draft -> review -> approved -> published
--
-- Publishing is intentionally separate from academic approval.
--
-- Public release requires:
-- - course already approved
-- - existing MAT release gates still pass
-- - public description present
-- - audience note present
-- - prerequisites note present
-- - at least one learning outcome
-- - minimum lesson threshold satisfied
-- - every module approved
-- - every lesson approved
--
-- Publishing promotes only:
-- - academic_courses
-- - academic_course_modules
-- - academic_lessons
--
-- Assessments, questions, solutions and teaching intelligence
-- remain academically approved and are not automatically exposed.
-- ============================================================

begin;


create or replace function
public.mat_publish_academic_course(
  p_course_id uuid,
  p_reviewer_user_id uuid,
  p_reviewer_email text
)
returns jsonb
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_code text;
  v_slug text;
  v_status text;

  v_description text;
  v_audience_note text;
  v_prerequisites_note text;
  v_minimum_lessons integer;

  v_report jsonb;

  v_outcomes integer := 0;
  v_modules integer := 0;
  v_lessons integer := 0;

  v_unapproved_modules integer := 0;
  v_unapproved_lessons integer := 0;

begin

  if nullif(
    btrim(p_reviewer_email),
    ''
  ) is null then
    raise exception
      'Reviewer email is required.';
  end if;


  -- Lock the canonical course row so approval/publication
  -- cannot race with another lifecycle transition.
  select
    c.code,
    c.slug,
    c.lifecycle_status,
    c.description,
    c.audience_note,
    c.prerequisites_note,
    c.minimum_lessons
  into
    v_code,
    v_slug,
    v_status,
    v_description,
    v_audience_note,
    v_prerequisites_note,
    v_minimum_lessons
  from public.academic_courses c
  where c.id = p_course_id
  for update;


  if v_code is null then
    raise exception
      'Academic course not found.';
  end if;


  if v_status <> 'approved' then
    raise exception
      'Course % must be approved before publication. Current status: %.',
      v_code,
      v_status;
  end if;


  -- Re-run the existing academic release report.
  --
  -- ready_to_approve is deliberately false once the course
  -- is no longer in review, so publication uses the underlying
  -- all_release_gates_passed value.
  v_report :=
    public.mat_academic_course_release_report(
      p_course_id
    );


  if not coalesce(
    (
      v_report
      ->> 'all_release_gates_passed'
    )::boolean,
    false
  ) then
    raise exception
      'Course % cannot be published because one or more academic release gates no longer pass.',
      v_code;
  end if;


  -- ----------------------------------------------------------
  -- Public catalogue metadata
  -- ----------------------------------------------------------

  if nullif(
    btrim(v_description),
    ''
  ) is null then
    raise exception
      'Course % cannot be published without a public description.',
      v_code;
  end if;


  if nullif(
    btrim(v_audience_note),
    ''
  ) is null then
    raise exception
      'Course % cannot be published without an audience note.',
      v_code;
  end if;


  if nullif(
    btrim(v_prerequisites_note),
    ''
  ) is null then
    raise exception
      'Course % cannot be published without a prerequisites note.',
      v_code;
  end if;


  select count(*)
  into v_outcomes
  from public.academic_course_learning_outcomes o
  where o.course_id = p_course_id;


  if v_outcomes = 0 then
    raise exception
      'Course % cannot be published without learning outcomes.',
      v_code;
  end if;


  -- ----------------------------------------------------------
  -- Curriculum hierarchy
  -- ----------------------------------------------------------

  select count(*)
  into v_modules
  from public.academic_course_modules m
  where m.course_id = p_course_id;


  if v_modules = 0 then
    raise exception
      'Course % cannot be published without modules.',
      v_code;
  end if;


  select count(*)
  into v_unapproved_modules
  from public.academic_course_modules m
  where m.course_id = p_course_id
    and m.lifecycle_status not in (
      'approved',
      'published'
    );


  if v_unapproved_modules > 0 then
    raise exception
      'Course % has % module(s) that are not approved.',
      v_code,
      v_unapproved_modules;
  end if;


  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id;


  if v_lessons < v_minimum_lessons then
    raise exception
      'Course % has % lessons but requires at least % before publication.',
      v_code,
      v_lessons,
      v_minimum_lessons;
  end if;


  select count(*)
  into v_unapproved_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id
    and l.lifecycle_status not in (
      'approved',
      'published'
    );


  if v_unapproved_lessons > 0 then
    raise exception
      'Course % has % lesson(s) that are not approved.',
      v_code,
      v_unapproved_lessons;
  end if;


  -- ----------------------------------------------------------
  -- Publish public curriculum hierarchy atomically
  -- ----------------------------------------------------------

  update public.academic_lessons l
  set lifecycle_status = 'published'
  where l.lifecycle_status = 'approved'
    and exists (
      select 1
      from public.academic_course_modules m
      where m.id = l.module_id
        and m.course_id = p_course_id
    );


  update public.academic_course_modules m
  set lifecycle_status = 'published'
  where m.course_id = p_course_id
    and m.lifecycle_status = 'approved';


  update public.academic_courses c
  set
    lifecycle_status = 'published',
    updated_at = now()
  where c.id = p_course_id
    and c.lifecycle_status = 'approved';


  if not found then
    raise exception
      'Course % publication failed because its lifecycle changed during publication.',
      v_code;
  end if;


  return jsonb_build_object(
    'course_id',
    p_course_id,

    'code',
    v_code,

    'slug',
    v_slug,

    'lifecycle_status',
    'published',

    'published_by',
    p_reviewer_email,

    'published_at',
    now(),

    'modules',
    v_modules,

    'lessons',
    v_lessons,

    'learning_outcomes',
    v_outcomes
  );

end;
$$;


revoke execute
on function
  public.mat_publish_academic_course(
    uuid,
    uuid,
    text
  )
from public, anon, authenticated;


grant execute
on function
  public.mat_publish_academic_course(
    uuid,
    uuid,
    text
  )
to service_role;


comment on function
  public.mat_publish_academic_course(
    uuid,
    uuid,
    text
  )
is
  'Publishes an already-approved MAT academic course after re-checking academic release gates, public metadata, learning outcomes, lesson capacity and approved curriculum hierarchy. Publishes the course, modules and lessons atomically.';


commit;
