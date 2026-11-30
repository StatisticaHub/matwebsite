begin;

-- ============================================================
-- 1. Make the release report stage-aware.
--
-- Before approval:
--   review rows count as release-ready.
--
-- After approval:
--   approved rows continue to count as release-ready so the
--   cockpit does not turn red after successful approval.
-- ============================================================

create or replace function
public.mat_academic_course_release_report(
  p_course_id uuid
)
returns jsonb
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_code text;
  v_course_status text;

  v_modules integer := 0;
  v_modules_ready integer := 0;

  v_lessons integer := 0;
  v_lessons_ready integer := 0;

  v_sections integer := 0;
  v_sections_ready integer := 0;
  v_lessons_missing_sections integer := 0;

  v_ti integer := 0;
  v_ti_ready integer := 0;
  v_lessons_missing_ti integer := 0;

  v_assessments integer := 0;
  v_assessments_ready integer := 0;
  v_assessments_missing_questions integer := 0;

  v_questions integer := 0;
  v_questions_ready integer := 0;

  v_solutions integer := 0;
  v_quality_ready integer := 0;

  v_academic_qa boolean := false;
  v_mobile_rendering boolean := false;

  v_all_gates boolean := false;
  v_ready_to_approve boolean := false;
begin

  select
    c.code,
    c.lifecycle_status
  into
    v_code,
    v_course_status
  from public.academic_courses c
  where c.id = p_course_id;

  if v_code is null then
    raise exception 'Academic course not found.';
  end if;


  select
    count(*),
    count(*) filter (
      where m.lifecycle_status in (
        'review',
        'approved'
      )
    )
  into
    v_modules,
    v_modules_ready
  from public.academic_course_modules m
  where m.course_id = p_course_id;


  select
    count(*),
    count(*) filter (
      where l.lifecycle_status in (
        'review',
        'approved'
      )
    )
  into
    v_lessons,
    v_lessons_ready
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id;


  select
    count(*),
    count(*) filter (
      where s.lifecycle_status in (
        'review',
        'approved'
      )
    )
  into
    v_sections,
    v_sections_ready
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id = s.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id;


  select count(*)
  into v_lessons_missing_sections
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id
    and not exists (
      select 1
      from public.academic_lesson_sections s
      where s.lesson_id = l.id
    );


  select
    count(*),
    count(*) filter (
      where ti.lifecycle_status in (
        'review',
        'approved'
      )
    )
  into
    v_ti,
    v_ti_ready
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id = ti.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id;


  select count(*)
  into v_lessons_missing_ti
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id
    and not exists (
      select 1
      from public.academic_teaching_intelligence ti
      where ti.lesson_id = l.id
    );


  select
    count(*),
    count(*) filter (
      where a.lifecycle_status in (
        'review',
        'approved'
      )
    )
  into
    v_assessments,
    v_assessments_ready
  from public.academic_course_assessments a
  where a.course_id = p_course_id;


  select count(*)
  into v_assessments_missing_questions
  from public.academic_course_assessments a
  where a.course_id = p_course_id
    and not exists (
      select 1
      from public.academic_course_assessment_questions aq
      where aq.assessment_id = a.id
    );


  select
    count(distinct q.id),
    count(distinct q.id) filter (
      where q.lifecycle_status in (
        'review',
        'approved'
      )
    )
  into
    v_questions,
    v_questions_ready
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_questions q
    on q.id = aq.question_id
  where a.course_id = p_course_id;


  select count(
    distinct s.question_id
  )
  into v_solutions
  from public.academic_question_solutions s
  where s.question_id in (
    select distinct
      aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id = p_course_id
  );


  select count(
    distinct q.id
  )
  into v_quality_ready
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_questions q
    on q.id = aq.question_id
  where a.course_id = p_course_id
    and coalesce(
      (
        public.mat_academic_question_quality_report(
          q.id
        )
        ->> 'ready'
      )::boolean,
      false
    );


  select exists (
    select 1
    from public.academic_course_release_checks r
    where r.course_id = p_course_id
      and r.check_key = 'academic_qa'
      and r.status = 'passed'
  )
  into v_academic_qa;


  select exists (
    select 1
    from public.academic_course_release_checks r
    where r.course_id = p_course_id
      and r.check_key = 'mobile_rendering'
      and r.status = 'passed'
  )
  into v_mobile_rendering;


  v_all_gates :=
       v_course_status in (
         'review',
         'approved'
       )

   and v_modules > 0
   and v_modules_ready = v_modules

   and v_lessons > 0
   and v_lessons_ready = v_lessons

   and v_sections > 0
   and v_sections_ready = v_sections
   and v_lessons_missing_sections = 0

   and v_ti > 0
   and v_ti_ready = v_ti
   and v_lessons_missing_ti = 0

   and v_assessments > 0
   and v_assessments_ready = v_assessments
   and v_assessments_missing_questions = 0

   and v_questions > 0
   and v_questions_ready = v_questions

   and v_solutions = v_questions
   and v_quality_ready = v_questions

   and v_academic_qa
   and v_mobile_rendering;


  -- Only a course that is CURRENTLY in review can be approved.
  v_ready_to_approve :=
    v_course_status = 'review'
    and v_all_gates;


  return jsonb_build_object(

    'course_id',
    p_course_id,

    'code',
    v_code,

    'lifecycle_status',
    v_course_status,

    'counts',
    jsonb_build_object(

      'modules',
      v_modules,

      'modules_review',
      v_modules_ready,

      'lessons',
      v_lessons,

      'lessons_review',
      v_lessons_ready,

      'sections',
      v_sections,

      'sections_review',
      v_sections_ready,

      'lessons_missing_sections',
      v_lessons_missing_sections,

      'teaching_intelligence',
      v_ti,

      'teaching_intelligence_review',
      v_ti_ready,

      'lessons_missing_teaching_intelligence',
      v_lessons_missing_ti,

      'assessments',
      v_assessments,

      'assessments_review',
      v_assessments_ready,

      'assessments_missing_questions',
      v_assessments_missing_questions,

      'questions',
      v_questions,

      'questions_review',
      v_questions_ready,

      'solutions',
      v_solutions,

      'quality_ready_questions',
      v_quality_ready
    ),

    'gates',
    jsonb_build_object(

      'course_review',
      v_course_status in (
        'review',
        'approved'
      ),

      'modules_review',
      v_modules > 0
      and v_modules_ready = v_modules,

      'lessons_review',
      v_lessons > 0
      and v_lessons_ready = v_lessons,

      'sections_complete',
      v_sections > 0
      and v_sections_ready = v_sections
      and v_lessons_missing_sections = 0,

      'teaching_intelligence_complete',
      v_ti > 0
      and v_ti_ready = v_ti
      and v_lessons_missing_ti = 0,

      'assessments_review',
      v_assessments > 0
      and v_assessments_ready = v_assessments
      and v_assessments_missing_questions = 0,

      'questions_review',
      v_questions > 0
      and v_questions_ready = v_questions,

      'solutions_complete',
      v_questions > 0
      and v_solutions = v_questions,

      'quality_ready',
      v_questions > 0
      and v_quality_ready = v_questions,

      'academic_qa',
      v_academic_qa,

      'mobile_rendering',
      v_mobile_rendering
    ),

    'all_release_gates_passed',
    v_all_gates,

    'ready_to_approve',
    v_ready_to_approve
  );

end;
$$;


revoke execute
on function
  public.mat_academic_course_release_report(uuid)
from public, anon, authenticated;

grant execute
on function
  public.mat_academic_course_release_report(uuid)
to service_role;


-- ============================================================
-- 2. Guarded course approval.
--
-- IMPORTANT:
-- - Locks the course row.
-- - Re-runs every release gate server-side.
-- - Requires current lifecycle = review.
-- - Uses canonical question lifecycle transition function.
-- - Does NOT publish the course.
-- ============================================================

create or replace function
public.mat_approve_academic_course(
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
  v_status text;
  v_report jsonb;
  v_question record;
begin

  if nullif(
    btrim(p_reviewer_email),
    ''
  ) is null then
    raise exception
      'Reviewer email is required.';
  end if;


  select
    c.code,
    c.lifecycle_status
  into
    v_code,
    v_status
  from public.academic_courses c
  where c.id = p_course_id
  for update;


  if v_code is null then
    raise exception
      'Academic course not found.';
  end if;


  if v_status <> 'review' then
    raise exception
      'Course % must be in review before approval. Current status: %.',
      v_code,
      v_status;
  end if;


  v_report :=
    public.mat_academic_course_release_report(
      p_course_id
    );


  if not coalesce(
    (
      v_report
      ->> 'ready_to_approve'
    )::boolean,
    false
  ) then
    raise exception
      'Course % is not ready for approval. All release gates must pass.',
      v_code;
  end if;


  -- Questions use the canonical lifecycle transition so
  -- question review history and quality enforcement are preserved.
  for v_question in
    select distinct
      aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id = p_course_id
    order by aq.question_id
  loop

    perform
      public.mat_transition_academic_question(
        p_question_id =>
          v_question.question_id,

        p_next_status =>
          'approved',

        p_reviewer_user_id =>
          p_reviewer_user_id,

        p_reviewer_email =>
          p_reviewer_email,

        p_note =>
          'Approved through MAT Academic Course Review Cockpit.'
      );

  end loop;


  update public.academic_course_assessments a
  set
    lifecycle_status = 'approved',
    reviewed_at = coalesce(
      a.reviewed_at,
      now()
    )
  where a.course_id = p_course_id
    and a.lifecycle_status = 'review';


  update public.academic_teaching_intelligence ti
  set lifecycle_status = 'approved'
  where ti.lifecycle_status = 'review'
    and exists (
      select 1
      from public.academic_lessons l
      join public.academic_course_modules m
        on m.id = l.module_id
      where l.id = ti.lesson_id
        and m.course_id = p_course_id
    );


  update public.academic_lesson_sections s
  set lifecycle_status = 'approved'
  where s.lifecycle_status = 'review'
    and exists (
      select 1
      from public.academic_lessons l
      join public.academic_course_modules m
        on m.id = l.module_id
      where l.id = s.lesson_id
        and m.course_id = p_course_id
    );


  update public.academic_lessons l
  set lifecycle_status = 'approved'
  where l.lifecycle_status = 'review'
    and exists (
      select 1
      from public.academic_course_modules m
      where m.id = l.module_id
        and m.course_id = p_course_id
    );


  update public.academic_course_modules m
  set lifecycle_status = 'approved'
  where m.course_id = p_course_id
    and m.lifecycle_status = 'review';


  update public.academic_courses c
  set
    lifecycle_status = 'approved',
    reviewed_at = coalesce(
      c.reviewed_at,
      now()
    ),
    review_notes = coalesce(
      c.review_notes,
      'Approved through MAT Academic Course Review Cockpit.'
    )
  where c.id = p_course_id
    and c.lifecycle_status = 'review';


  return jsonb_build_object(
    'course_id',
    p_course_id,
    'code',
    v_code,
    'lifecycle_status',
    'approved',
    'approved_by',
    p_reviewer_email,
    'approved_at',
    now()
  );

end;
$$;


revoke execute
on function
  public.mat_approve_academic_course(
    uuid,
    uuid,
    text
  )
from public, anon, authenticated;


grant execute
on function
  public.mat_approve_academic_course(
    uuid,
    uuid,
    text
  )
to service_role;


comment on function
  public.mat_approve_academic_course(
    uuid,
    uuid,
    text
  )
is
  'Atomically approves a MAT academic course after re-checking every automatic and manual release gate. Does not publish.';


commit;
