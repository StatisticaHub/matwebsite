begin;

do $fix$
declare
  v_question_id uuid;
  v_parent_marks numeric;
  v_part_marks numeric;
  v_rubric_marks numeric;
begin

  select id, marks
  into v_question_id, v_parent_marks
  from public.academic_questions
  where slug = 'mat-qbv4-spearman-correlation-015';

  if v_question_id is null then
    raise exception
      'Spearman v4 question 015 not found.';
  end if;

  select coalesce(sum(marks), 0)
  into v_part_marks
  from public.academic_question_parts
  where question_id = v_question_id;

  select coalesce(sum(marks), 0)
  into v_rubric_marks
  from public.academic_question_rubric_criteria
  where question_id = v_question_id;

  if v_part_marks <> 24 then
    raise exception
      'Unexpected part mark total: expected 24, found %.',
      v_part_marks;
  end if;

  if v_rubric_marks <> 24 then
    raise exception
      'Unexpected rubric mark total: expected 24, found %.',
      v_rubric_marks;
  end if;

  if v_parent_marks <> 30 then
    raise exception
      'Unexpected parent mark total: expected existing value 30, found %.',
      v_parent_marks;
  end if;

  update public.academic_questions
  set
    marks = 24,
    updated_at = now()
  where id = v_question_id;

end
$fix$;

commit;
