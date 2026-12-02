begin;

-- ============================================================
-- BIOINF-UG-101
-- Move complete authored course architecture into review.
--
-- Course:
--   8 modules
--   42 lessons
--   886 scholarly sections
--   361 teaching-intelligence records
--   8 assessments
--   89 assessment questions
--
-- Questions are transitioned through the canonical governed
-- question lifecycle RPC rather than direct UPDATE.
-- ============================================================


-- ============================================================
-- 1. PRECONDITION GUARD
-- ============================================================

do $guard$
declare
  v_course_id uuid;
  v_course_status text;

  v_modules integer;
  v_lessons integer;
  v_sections integer;
  v_ti integer;
  v_assessments integer;
  v_questions integer;
  v_solutions integer;
begin

  select id, lifecycle_status
  into v_course_id, v_course_status
  from public.academic_courses
  where code = 'BIOINF-UG-101';

  if v_course_id is null then
    raise exception
      'BIOINF-UG-101 course not found.';
  end if;

  if v_course_id <>
    '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  then
    raise exception
      'BIOINF-UG-101 course ID mismatch: %.',
      v_course_id;
  end if;

  if v_course_status <> 'draft' then
    raise exception
      'BIOINF-UG-101 expected draft status, found %.',
      v_course_status;
  end if;


  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id = v_course_id;

  if v_modules <> 8 then
    raise exception
      'BIOINF-UG-101 expected 8 modules, found %.',
      v_modules;
  end if;


  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = v_course_id;

  if v_lessons <> 42 then
    raise exception
      'BIOINF-UG-101 expected 42 lessons, found %.',
      v_lessons;
  end if;


  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id = s.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = v_course_id;

  if v_sections <> 886 then
    raise exception
      'BIOINF-UG-101 expected 886 sections, found %.',
      v_sections;
  end if;


  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id = ti.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = v_course_id;

  if v_ti <> 361 then
    raise exception
      'BIOINF-UG-101 expected 361 teaching-intelligence records, found %.',
      v_ti;
  end if;


  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id = v_course_id;

  if v_assessments <> 8 then
    raise exception
      'BIOINF-UG-101 expected 8 assessments, found %.',
      v_assessments;
  end if;


  select count(distinct aq.question_id)
  into v_questions
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  where a.course_id = v_course_id;

  if v_questions <> 89 then
    raise exception
      'BIOINF-UG-101 expected 89 assessment questions, found %.',
      v_questions;
  end if;


  select count(distinct s.question_id)
  into v_solutions
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_question_solutions s
    on s.question_id = aq.question_id
  where a.course_id = v_course_id;

  if v_solutions <> 89 then
    raise exception
      'BIOINF-UG-101 expected 89 solutions, found %.',
      v_solutions;
  end if;


  if exists (
    select 1
    from public.academic_course_modules
    where course_id = v_course_id
      and lifecycle_status <> 'draft'
  ) then
    raise exception
      'BIOINF-UG-101 has module records outside draft.';
  end if;


  if exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id = l.module_id
    where m.course_id = v_course_id
      and l.lifecycle_status <> 'draft'
  ) then
    raise exception
      'BIOINF-UG-101 has lesson records outside draft.';
  end if;


  if exists (
    select 1
    from public.academic_lesson_sections s
    join public.academic_lessons l
      on l.id = s.lesson_id
    join public.academic_course_modules m
      on m.id = l.module_id
    where m.course_id = v_course_id
      and s.lifecycle_status <> 'draft'
  ) then
    raise exception
      'BIOINF-UG-101 has section records outside draft.';
  end if;


  if exists (
    select 1
    from public.academic_teaching_intelligence ti
    join public.academic_lessons l
      on l.id = ti.lesson_id
    join public.academic_course_modules m
      on m.id = l.module_id
    where m.course_id = v_course_id
      and ti.lifecycle_status <> 'draft'
  ) then
    raise exception
      'BIOINF-UG-101 has teaching-intelligence records outside draft.';
  end if;


  if exists (
    select 1
    from public.academic_course_assessments
    where course_id = v_course_id
      and lifecycle_status <> 'draft'
  ) then
    raise exception
      'BIOINF-UG-101 has assessments outside draft.';
  end if;


  if exists (
    select 1
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    join public.academic_questions q
      on q.id = aq.question_id
    where a.course_id = v_course_id
      and q.lifecycle_status <> 'draft'
  ) then
    raise exception
      'BIOINF-UG-101 has assessment questions outside draft.';
  end if;

end;
$guard$;


-- ============================================================
-- 2. CURRICULUM -> REVIEW
-- ============================================================

update public.academic_lesson_sections s
set lifecycle_status = 'review'
where s.lifecycle_status = 'draft'
  and exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id = l.module_id
    where l.id = s.lesson_id
      and m.course_id =
        '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );


update public.academic_teaching_intelligence ti
set lifecycle_status = 'review'
where ti.lifecycle_status = 'draft'
  and exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id = l.module_id
    where l.id = ti.lesson_id
      and m.course_id =
        '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );


update public.academic_lessons l
set lifecycle_status = 'review'
where l.lifecycle_status = 'draft'
  and exists (
    select 1
    from public.academic_course_modules m
    where m.id = l.module_id
      and m.course_id =
        '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );


update public.academic_course_modules
set lifecycle_status = 'review'
where course_id =
    '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and lifecycle_status = 'draft';


update public.academic_course_assessments
set lifecycle_status = 'review'
where course_id =
    '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and lifecycle_status = 'draft';


-- ============================================================
-- 3. QUESTIONS -> REVIEW
--
-- Use canonical governed transition function.
-- ============================================================

do $questions_to_review$
declare
  v_question record;
begin

  for v_question in
    select distinct q.id, q.slug
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    join public.academic_questions q
      on q.id = aq.question_id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    order by q.slug
  loop

    perform public.mat_transition_academic_question(
      v_question.id,
      'review',
      null,
      'contact@myacademictutor.com',
      'BIOINF-UG-101 assessment question moved to academic review.'
    );

  end loop;

end;
$questions_to_review$;


-- ============================================================
-- 4. COURSE -> REVIEW
-- ============================================================

update public.academic_courses
set
  lifecycle_status = 'review',
  updated_at = now()
where id =
    '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and lifecycle_status = 'draft';


-- ============================================================
-- 5. POST-TRANSITION VERIFICATION
-- ============================================================

do $verify$
declare
  v_bad integer;
  v_questions_review integer;
begin

  select count(*)
  into v_bad
  from public.academic_course_modules
  where course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'BIOINF module transition failed: % outside review.',
      v_bad;
  end if;


  select count(*)
  into v_bad
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and l.lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'BIOINF lesson transition failed: % outside review.',
      v_bad;
  end if;


  select count(*)
  into v_bad
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id = s.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and s.lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'BIOINF section transition failed: % outside review.',
      v_bad;
  end if;


  select count(*)
  into v_bad
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id = ti.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and ti.lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'BIOINF teaching-intelligence transition failed: % outside review.',
      v_bad;
  end if;


  select count(*)
  into v_bad
  from public.academic_course_assessments
  where course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'BIOINF assessment transition failed: % outside review.',
      v_bad;
  end if;


  select count(distinct q.id)
  into v_questions_review
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_questions q
    on q.id = aq.question_id
  where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and q.lifecycle_status = 'review';

  if v_questions_review <> 89 then
    raise exception
      'BIOINF question lifecycle transition failed: expected 89 review questions, found %.',
      v_questions_review;
  end if;


  select count(*)
  into v_bad
  from public.academic_courses
  where id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'BIOINF course lifecycle transition failed.';
  end if;

end;
$verify$;

commit;
