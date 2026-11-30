begin;

-- ============================================================
-- STAT-UG-101 · COURSE CONTENT → REVIEW
--
-- Intentionally excludes academic_questions.
-- Questions retain their dedicated quality/review-history flow.
-- ============================================================


-- ------------------------------------------------------------
-- 1. IDENTITY / SAFETY GATE
-- ------------------------------------------------------------

do $gate$
declare
  v_courses integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
begin

  select count(*)
  into v_courses
  from public.academic_courses
  where code = 'STAT-UG-101';

  if v_courses <> 1 then
    raise exception
      'STAT-UG-101 review gate failed: expected 1 course, found %.',
      v_courses;
  end if;


  select count(*)
  into v_modules
  from public.academic_course_modules m
  join public.academic_courses c
    on c.id = m.course_id
  where c.code = 'STAT-UG-101';

  if v_modules <> 9 then
    raise exception
      'STAT-UG-101 review gate failed: expected 9 modules, found %.',
      v_modules;
  end if;


  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  join public.academic_courses c
    on c.id = m.course_id
  where c.code = 'STAT-UG-101';

  if v_lessons <> 48 then
    raise exception
      'STAT-UG-101 review gate failed: expected 48 lessons, found %.',
      v_lessons;
  end if;


  select count(*)
  into v_assessments
  from public.academic_course_assessments a
  join public.academic_courses c
    on c.id = a.course_id
  where c.code = 'STAT-UG-101';

  if v_assessments <> 8 then
    raise exception
      'STAT-UG-101 review gate failed: expected 8 assessments, found %.',
      v_assessments;
  end if;

end;
$gate$;


-- ------------------------------------------------------------
-- 2. COURSE
-- ------------------------------------------------------------

update public.academic_courses
set lifecycle_status = 'review'
where code = 'STAT-UG-101'
  and lifecycle_status = 'draft';


-- ------------------------------------------------------------
-- 3. MODULES
-- ------------------------------------------------------------

update public.academic_course_modules m
set lifecycle_status = 'review'
from public.academic_courses c
where c.id = m.course_id
  and c.code = 'STAT-UG-101'
  and m.lifecycle_status = 'draft';


-- ------------------------------------------------------------
-- 4. LESSONS
-- ------------------------------------------------------------

update public.academic_lessons l
set lifecycle_status = 'review'
from public.academic_course_modules m,
     public.academic_courses c
where m.id = l.module_id
  and c.id = m.course_id
  and c.code = 'STAT-UG-101'
  and l.lifecycle_status = 'draft';


-- ------------------------------------------------------------
-- 5. SCHOLARLY LESSON SECTIONS
-- ------------------------------------------------------------

update public.academic_lesson_sections s
set lifecycle_status = 'review'
where s.lesson_id in (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  join public.academic_courses c
    on c.id = m.course_id
  where c.code = 'STAT-UG-101'
)
and s.lifecycle_status = 'draft';


-- ------------------------------------------------------------
-- 6. TEACHING INTELLIGENCE
-- ------------------------------------------------------------

update public.academic_teaching_intelligence ti
set lifecycle_status = 'review'
where ti.lesson_id in (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  join public.academic_courses c
    on c.id = m.course_id
  where c.code = 'STAT-UG-101'
)
and ti.lifecycle_status = 'draft';


-- ------------------------------------------------------------
-- 7. COURSE ASSESSMENT SHELLS
-- ------------------------------------------------------------

update public.academic_course_assessments a
set
  lifecycle_status = 'review',
  reviewed_at = null,
  review_notes = coalesce(
    a.review_notes,
    'STAT-UG-101 course-wide academic review initiated.'
  )
from public.academic_courses c
where c.id = a.course_id
  and c.code = 'STAT-UG-101'
  and a.lifecycle_status = 'draft';


-- ------------------------------------------------------------
-- 8. VERIFICATION
-- ------------------------------------------------------------

do $verify$
declare
  v_course_review integer;
  v_module_review integer;
  v_lesson_review integer;
  v_non_review_sections integer;
  v_non_review_ti integer;
  v_assessment_review integer;
  v_questions integer;
  v_review_questions integer;
begin

  select count(*)
  into v_course_review
  from public.academic_courses
  where code = 'STAT-UG-101'
    and lifecycle_status = 'review';

  if v_course_review <> 1 then
    raise exception
      'Review verification failed: course is not in review.';
  end if;


  select count(*)
  into v_module_review
  from public.academic_course_modules m
  join public.academic_courses c
    on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.lifecycle_status = 'review';

  if v_module_review <> 9 then
    raise exception
      'Review verification failed: expected 9 review modules, found %.',
      v_module_review;
  end if;


  select count(*)
  into v_lesson_review
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  join public.academic_courses c
    on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and l.lifecycle_status = 'review';

  if v_lesson_review <> 48 then
    raise exception
      'Review verification failed: expected 48 review lessons, found %.',
      v_lesson_review;
  end if;


  select count(*)
  into v_non_review_sections
  from public.academic_lesson_sections s
  where s.lesson_id in (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id = l.module_id
    join public.academic_courses c
      on c.id = m.course_id
    where c.code = 'STAT-UG-101'
  )
  and s.lifecycle_status <> 'review';

  if v_non_review_sections <> 0 then
    raise exception
      'Review verification failed: % lesson sections are not in review.',
      v_non_review_sections;
  end if;


  select count(*)
  into v_non_review_ti
  from public.academic_teaching_intelligence ti
  where ti.lesson_id in (
    select l.id
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id = l.module_id
    join public.academic_courses c
      on c.id = m.course_id
    where c.code = 'STAT-UG-101'
  )
  and ti.lifecycle_status <> 'review';

  if v_non_review_ti <> 0 then
    raise exception
      'Review verification failed: % teaching-intelligence records are not in review.',
      v_non_review_ti;
  end if;


  select count(*)
  into v_assessment_review
  from public.academic_course_assessments a
  join public.academic_courses c
    on c.id = a.course_id
  where c.code = 'STAT-UG-101'
    and a.lifecycle_status = 'review';

  if v_assessment_review <> 8 then
    raise exception
      'Review verification failed: expected 8 review assessments, found %.',
      v_assessment_review;
  end if;


  -- Questions deliberately remain draft until they pass their
  -- dedicated question-review transition workflow.

  select count(distinct aq.question_id),
         count(distinct aq.question_id)
           filter (where q.lifecycle_status = 'review')
  into v_questions, v_review_questions
  from public.academic_course_assessments a
  join public.academic_courses c
    on c.id = a.course_id
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_questions q
    on q.id = aq.question_id
  where c.code = 'STAT-UG-101';

  if v_questions <> 73 then
    raise exception
      'Review verification failed: expected 73 assessment questions, found %.',
      v_questions;
  end if;

  if v_review_questions <> 0 then
    raise exception
      'Question lifecycle guard failed: % questions were unexpectedly moved to review.',
      v_review_questions;
  end if;

end;
$verify$;

commit;
