begin;

-- ============================================================
-- MEDSTAT-UG-101
-- Move authored course content into academic review.
--
-- Scope:
--   course
--   modules
--   lessons
--   scholarly sections
--   teaching intelligence
--   assessments
--
-- Questions are intentionally NOT changed here.
-- They are already in review and use the canonical
-- mat_transition_academic_question lifecycle.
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

begin

  select
    id,
    lifecycle_status
  into
    v_course_id,
    v_course_status
  from public.academic_courses
  where code = 'MEDSTAT-UG-101';

  if v_course_id is null then
    raise exception
      'MEDSTAT-UG-101 course not found.';
  end if;

  if v_course_id <>
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  then
    raise exception
      'MEDSTAT-UG-101 course ID mismatch: %',
      v_course_id;
  end if;

  if v_course_status <> 'draft' then
    raise exception
      'MEDSTAT-UG-101 expected draft status, found %.',
      v_course_status;
  end if;


  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id = v_course_id;

  if v_modules <> 9 then
    raise exception
      'MEDSTAT-UG-101 expected 9 modules, found %.',
      v_modules;
  end if;


  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = v_course_id;

  if v_lessons <> 48 then
    raise exception
      'MEDSTAT-UG-101 expected 48 lessons, found %.',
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

  if v_sections <> 952 then
    raise exception
      'MEDSTAT-UG-101 expected 952 sections, found %.',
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

  if v_ti <> 664 then
    raise exception
      'MEDSTAT-UG-101 expected 664 teaching-intelligence records, found %.',
      v_ti;
  end if;


  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id = v_course_id;

  if v_assessments <> 8 then
    raise exception
      'MEDSTAT-UG-101 expected 8 assessments, found %.',
      v_assessments;
  end if;


  select count(distinct aq.question_id)
  into v_questions
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  where a.course_id = v_course_id;

  if v_questions <> 76 then
    raise exception
      'MEDSTAT-UG-101 expected 76 assessment questions, found %.',
      v_questions;
  end if;

end;
$guard$;


-- ============================================================
-- 1. SCHOLARLY SECTIONS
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
      '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
);


-- ============================================================
-- 2. TEACHING INTELLIGENCE
-- ============================================================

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
      '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
);


-- ============================================================
-- 3. LESSONS
-- ============================================================

update public.academic_lessons l
set lifecycle_status = 'review'
where l.lifecycle_status = 'draft'
and exists (
  select 1
  from public.academic_course_modules m
  where m.id = l.module_id
    and m.course_id =
      '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
);


-- ============================================================
-- 4. MODULES
-- ============================================================

update public.academic_course_modules
set lifecycle_status = 'review'
where course_id =
  '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
and lifecycle_status = 'draft';


-- ============================================================
-- 5. ASSESSMENTS
-- ============================================================

update public.academic_course_assessments
set lifecycle_status = 'review'
where course_id =
  '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
and lifecycle_status = 'draft';


-- ============================================================
-- 6. COURSE
-- ============================================================

update public.academic_courses
set
  lifecycle_status = 'review',
  updated_at = now()
where id =
  '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
and lifecycle_status = 'draft';


-- ============================================================
-- POST-TRANSITION VERIFICATION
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
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  and lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'MEDSTAT-UG-101 module review transition failed: % records outside review.',
      v_bad;
  end if;


  select count(*)
  into v_bad
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id =
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  and l.lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'MEDSTAT-UG-101 lesson review transition failed: % records outside review.',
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
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  and s.lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'MEDSTAT-UG-101 section review transition failed: % records outside review.',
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
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  and ti.lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'MEDSTAT-UG-101 teaching-intelligence review transition failed: % records outside review.',
      v_bad;
  end if;


  select count(*)
  into v_bad
  from public.academic_course_assessments
  where course_id =
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  and lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'MEDSTAT-UG-101 assessment review transition failed: % records outside review.',
      v_bad;
  end if;


  select count(*)
  into v_bad
  from public.academic_courses
  where id =
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  and lifecycle_status <> 'review';

  if v_bad <> 0 then
    raise exception
      'MEDSTAT-UG-101 course review transition failed.';
  end if;


  -- Questions must already be in review.
  -- This migration must not alter their lifecycle.
  select count(distinct q.id)
  into v_questions_review
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_questions q
    on q.id = aq.question_id
  where a.course_id =
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  and q.lifecycle_status = 'review';

  if v_questions_review <> 76 then
    raise exception
      'MEDSTAT-UG-101 question lifecycle guard failed: expected 76 review questions, found %.',
      v_questions_review;
  end if;

end;
$verify$;

commit;
