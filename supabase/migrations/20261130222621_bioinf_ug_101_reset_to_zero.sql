begin;

do $bioinf_reset$
declare
  v_course_id constant uuid :=
    '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  v_code text;
  v_title text;
  v_status text;

  v_modules integer;
  v_lessons integer;
  v_outcomes integer;
  v_assessments integer;
  v_release_checks integer;
  v_sections integer;
  v_ti integer;
  v_question_links integer;
  v_external_prereq_refs integer;
  v_deleted integer;
begin

  -- ----------------------------------------------------------
  -- Guard 1 · exact course identity
  -- ----------------------------------------------------------

  select
    code,
    title,
    lifecycle_status
  into
    v_code,
    v_title,
    v_status
  from public.academic_courses
  where id = v_course_id;

  if not found then
    raise exception
      'BIOINF reset aborted: target course % does not exist',
      v_course_id;
  end if;

  if v_code <> 'BIOINF-UG-101' then
    raise exception
      'BIOINF reset aborted: expected BIOINF-UG-101, found %',
      v_code;
  end if;

  if v_title <> 'Molecular Biology for Bioinformatics' then
    raise exception
      'BIOINF reset aborted: unexpected course title %',
      v_title;
  end if;

  if v_status <> 'draft' then
    raise exception
      'BIOINF reset aborted: course is %, not draft',
      v_status;
  end if;


  -- ----------------------------------------------------------
  -- Guard 2 · no other course may depend on BIOINF-UG-101
  -- ----------------------------------------------------------

  select count(*)
  into v_external_prereq_refs
  from public.academic_course_prerequisites
  where prerequisite_course_id = v_course_id
    and course_id <> v_course_id;

  if v_external_prereq_refs <> 0 then
    raise exception
      'BIOINF reset aborted: % external prerequisite references exist',
      v_external_prereq_refs;
  end if;


  -- ----------------------------------------------------------
  -- Guard 3 · verify audited architecture
  -- ----------------------------------------------------------

  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id = v_course_id;

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = v_course_id;

  select count(*)
  into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id = v_course_id;

  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id = v_course_id;

  select count(*)
  into v_release_checks
  from public.academic_course_release_checks
  where course_id = v_course_id;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id = s.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = v_course_id;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id = ti.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = v_course_id;

  select count(*)
  into v_question_links
  from public.academic_course_assessment_questions aq
  join public.academic_course_assessments a
    on a.id = aq.assessment_id
  where a.course_id = v_course_id;


  if v_modules <> 8 then
    raise exception
      'BIOINF reset aborted: expected 8 modules, found %',
      v_modules;
  end if;

  if v_lessons <> 42 then
    raise exception
      'BIOINF reset aborted: expected 42 lessons, found %',
      v_lessons;
  end if;

  if v_outcomes <> 12 then
    raise exception
      'BIOINF reset aborted: expected 12 outcomes, found %',
      v_outcomes;
  end if;

  if v_assessments <> 8 then
    raise exception
      'BIOINF reset aborted: expected 8 assessments, found %',
      v_assessments;
  end if;

  if v_release_checks <> 2 then
    raise exception
      'BIOINF reset aborted: expected 2 release checks, found %',
      v_release_checks;
  end if;

  if v_sections <> 80 then
    raise exception
      'BIOINF reset aborted: expected 80 sections, found %',
      v_sections;
  end if;

  if v_ti <> 50 then
    raise exception
      'BIOINF reset aborted: expected 50 TI rows, found %',
      v_ti;
  end if;

  if v_question_links <> 0 then
    raise exception
      'BIOINF reset aborted: expected 0 assessment-question links, found %',
      v_question_links;
  end if;


  -- ----------------------------------------------------------
  -- RESET
  --
  -- Dependent course/module/lesson/assessment/release/TI rows
  -- cascade from academic_courses according to production FKs.
  -- ----------------------------------------------------------

  delete from public.academic_courses
  where id = v_course_id;

  get diagnostics v_deleted = row_count;

  if v_deleted <> 1 then
    raise exception
      'BIOINF reset aborted: expected one course deletion, deleted %',
      v_deleted;
  end if;


  -- ----------------------------------------------------------
  -- Post-delete assertion
  -- ----------------------------------------------------------

  if exists (
    select 1
    from public.academic_courses
    where id = v_course_id
       or code = 'BIOINF-UG-101'
  ) then
    raise exception
      'BIOINF reset verification failed: BIOINF-UG-101 still exists';
  end if;

end;
$bioinf_reset$;

commit;
