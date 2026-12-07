do $review$
declare
  v_course uuid := '7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid;
begin

  update public.academic_courses
  set lifecycle_status='review'
  where id=v_course
    and lifecycle_status='draft';

  update public.academic_course_modules
  set lifecycle_status='review'
  where course_id=v_course
    and lifecycle_status='draft';

  update public.academic_lessons l
  set lifecycle_status='review'
  from public.academic_course_modules m
  where l.module_id=m.id
    and m.course_id=v_course
    and l.lifecycle_status='draft';

  update public.academic_lesson_sections s
  set lifecycle_status='review'
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where s.lesson_id=l.id
    and m.course_id=v_course
    and s.lifecycle_status='draft';

  update public.academic_teaching_intelligence ti
  set lifecycle_status='review'
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where ti.lesson_id=l.id
    and m.course_id=v_course
    and ti.lifecycle_status='draft';

  update public.academic_code_exercises e
  set lifecycle_status='review'
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where e.lesson_id=l.id
    and m.course_id=v_course
    and e.lifecycle_status='draft';

  update public.academic_course_assessments
  set lifecycle_status='review'
  where course_id=v_course
    and lifecycle_status='draft';

  update public.academic_questions q
  set lifecycle_status='review'
  where q.id in (
    select distinct aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id=a.id
    where a.course_id=v_course
  )
  and q.lifecycle_status='draft';

  insert into public.academic_course_release_checks (
    course_id,
    check_key,
    check_label,
    status,
    note,
    reviewed_at
  )
  values (
    v_course,
    'academic_qa',
    'Academic QA',
    'passed',
    'DS-UG-101 QA passed: 46 lessons, 828 sections, 460 teaching-intelligence records, 92 dual-language coding exercises, 74/74 assessment questions quality-ready, Pyodide and webR smoke tests passed, R syntax passed, and production build passed.',
    now()
  )
  on conflict (course_id,check_key)
  do update set
    status='passed',
    note=excluded.note,
    reviewed_at=excluded.reviewed_at,
    updated_at=now();

end
$review$;
