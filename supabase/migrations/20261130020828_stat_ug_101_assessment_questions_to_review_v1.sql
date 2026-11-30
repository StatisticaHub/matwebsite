begin;

-- ============================================================
-- STAT-UG-101 · 73 ASSESSMENT QUESTIONS → REVIEW
--
-- Uses MAT's canonical question lifecycle function.
-- Therefore:
--   • quality gate is enforced
--   • review history is written
--   • no direct lifecycle UPDATE is performed
-- ============================================================


-- ------------------------------------------------------------
-- 1. PRE-TRANSITION GATE
-- ------------------------------------------------------------

do $gate$
declare
  v_total integer;
  v_draft integer;
  v_non_draft integer;
begin

  select
    count(distinct q.id),
    count(distinct q.id)
      filter (where q.lifecycle_status = 'draft'),
    count(distinct q.id)
      filter (where q.lifecycle_status <> 'draft')
  into
    v_total,
    v_draft,
    v_non_draft
  from public.academic_course_assessments a
  join public.academic_courses c
    on c.id = a.course_id
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_questions q
    on q.id = aq.question_id
  where c.code = 'STAT-UG-101';

  if v_total <> 73 then
    raise exception
      'STAT-UG-101 question review gate failed: expected 73 questions, found %.',
      v_total;
  end if;

  if v_draft <> 73 then
    raise exception
      'STAT-UG-101 question review gate failed: expected 73 draft questions, found %.',
      v_draft;
  end if;

  if v_non_draft <> 0 then
    raise exception
      'STAT-UG-101 question review gate failed: % questions are already non-draft.',
      v_non_draft;
  end if;

end;
$gate$;


-- ------------------------------------------------------------
-- 2. CANONICAL QUALITY-GATED TRANSITION
-- ------------------------------------------------------------

do $transition$
declare
  v_question record;
begin

  for v_question in

    select distinct
      q.id,
      q.slug

    from public.academic_course_assessments a

    join public.academic_courses c
      on c.id = a.course_id

    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id

    join public.academic_questions q
      on q.id = aq.question_id

    where c.code = 'STAT-UG-101'

    order by q.slug

  loop

    perform public.mat_transition_academic_question(
      p_question_id      => v_question.id,
      p_next_status      => 'review',
      p_reviewer_user_id => null,
      p_reviewer_email   => 'statisticahub@gmail.com',
      p_note             => 'STAT-UG-101 course-wide assessment review initiated after academic QA.'
    );

  end loop;

end;
$transition$;


-- ------------------------------------------------------------
-- 3. VERIFY LIFECYCLE
-- ------------------------------------------------------------

do $verify$
declare
  v_total integer;
  v_review integer;
  v_draft integer;
  v_with_review_event integer;
begin

  select
    count(distinct q.id),
    count(distinct q.id)
      filter (where q.lifecycle_status = 'review'),
    count(distinct q.id)
      filter (where q.lifecycle_status = 'draft')

  into
    v_total,
    v_review,
    v_draft

  from public.academic_course_assessments a

  join public.academic_courses c
    on c.id = a.course_id

  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id

  join public.academic_questions q
    on q.id = aq.question_id

  where c.code = 'STAT-UG-101';


  if v_total <> 73 then
    raise exception
      'Question review verification failed: expected 73 questions, found %.',
      v_total;
  end if;


  if v_review <> 73 then
    raise exception
      'Question review verification failed: expected 73 review questions, found %.',
      v_review;
  end if;


  if v_draft <> 0 then
    raise exception
      'Question review verification failed: % questions remain draft.',
      v_draft;
  end if;


  select count(distinct q.id)
  into v_with_review_event

  from public.academic_course_assessments a

  join public.academic_courses c
    on c.id = a.course_id

  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id

  join public.academic_questions q
    on q.id = aq.question_id

  where c.code = 'STAT-UG-101'

    and exists (
      select 1
      from public.academic_question_review_events e
      where e.question_id = q.id
        and e.to_status = 'review'
    );


  if v_with_review_event <> 73 then
    raise exception
      'Review-history verification failed: expected events for 73 questions, found %.',
      v_with_review_event;
  end if;

end;
$verify$;

commit;
