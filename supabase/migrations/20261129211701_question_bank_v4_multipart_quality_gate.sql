begin;

-- ============================================================
-- MAT QUESTION BANK v4
-- Multipart-aware academic quality gate
--
-- Preserve the proven v3 evaluator and wrap it with structural
-- checks for questions using academic_question_parts.
-- ============================================================


-- ------------------------------------------------------------
-- 1. Preserve the original v3 quality evaluator
-- ------------------------------------------------------------

do $bootstrap$
begin
  if to_regprocedure(
    'public.mat_academic_question_quality_report_v3(uuid)'
  ) is null then

    alter function
      public.mat_academic_question_quality_report(uuid)
    rename to
      mat_academic_question_quality_report_v3;

  end if;
end
$bootstrap$;


revoke execute on function
  public.mat_academic_question_quality_report_v3(uuid)
from public, anon, authenticated;

grant execute on function
  public.mat_academic_question_quality_report_v3(uuid)
to service_role;


-- ------------------------------------------------------------
-- 2. v4-aware canonical quality evaluator
-- ------------------------------------------------------------

create or replace function
public.mat_academic_question_quality_report(
  p_question_id uuid
)
returns jsonb
language plpgsql
security invoker
set search_path = ''
as $quality$
declare
  v_report jsonb;
  v_checks jsonb;

  v_question public.academic_questions%rowtype;

  v_errors text[] := array[]::text[];
  v_warnings text[] := array[]::text[];

  v_part_count integer := 0;

  v_part_hint_count integer := 0;
  v_parts_with_hints integer := 0;
  v_blank_part_hint_count integer := 0;
  v_hint_levels_valid boolean := false;

  v_solution_step_count integer := 0;
  v_parts_with_solution_steps integer := 0;
  v_blank_solution_step_count integer := 0;

  v_rubric_criteria_count integer := 0;
  v_parts_with_rubrics integer := 0;
  v_blank_rubric_count integer := 0;
  v_rubric_marks_total numeric := 0;

  v_part_objective_count integer := 0;
  v_parts_with_objectives integer := 0;
  v_invalid_part_objective_count integer := 0;

  v_null_part_marks integer := 0;
  v_part_marks_total numeric := 0;

  v_invalid_part_option_count integer := 0;

  v_hints_complete boolean := false;
  v_solutions_complete boolean := false;
  v_rubrics_complete boolean := false;
  v_objectives_complete boolean := false;
  v_part_marks_match boolean := false;
  v_rubric_marks_match boolean := false;

  v_common_error_warning text :=
    'Multipart v4 has no dedicated part-level common-error field; explicit misconception guidance should be reviewed academically.';
begin

  -- Start with the complete existing v3 quality logic.
  v_report :=
    public.mat_academic_question_quality_report_v3(
      p_question_id
    );

  select *
  into v_question
  from public.academic_questions
  where id = p_question_id;

  if not found then
    return v_report;
  end if;


  select count(*)
  into v_part_count
  from public.academic_question_parts
  where question_id = p_question_id;


  -- Normal / legacy / single-item questions retain v3 behaviour.
  if v_part_count = 0 then
    return v_report;
  end if;


  -- ----------------------------------------------------------
  -- Part-level hint coverage
  -- ----------------------------------------------------------

  select
    count(*),
    count(*) filter (
      where nullif(
        btrim(h.hint_text),
        ''
      ) is null
    ),
    count(distinct h.part_id) filter (
      where nullif(
        btrim(h.hint_text),
        ''
      ) is not null
    )
  into
    v_part_hint_count,
    v_blank_part_hint_count,
    v_parts_with_hints
  from public.academic_question_part_hints h
  join public.academic_question_parts p
    on p.id = h.part_id
  where p.question_id = p_question_id;


  select not exists (
    select 1
    from public.academic_question_parts p
    where p.question_id = p_question_id
      and (
        not exists (
          select 1
          from public.academic_question_part_hints h
          where h.part_id = p.id
        )
        or
        coalesce(
          (
            select min(h.hint_level)
            from public.academic_question_part_hints h
            where h.part_id = p.id
          ),
          0
        ) <> 1
        or
        coalesce(
          (
            select max(h.hint_level)
            from public.academic_question_part_hints h
            where h.part_id = p.id
          ),
          0
        ) <>
        coalesce(
          (
            select count(distinct h.hint_level)
            from public.academic_question_part_hints h
            where h.part_id = p.id
          ),
          0
        )
      )
  )
  into v_hint_levels_valid;


  -- ----------------------------------------------------------
  -- Worked-solution coverage
  -- ----------------------------------------------------------

  select
    count(*),
    count(*) filter (
      where nullif(
        btrim(s.body),
        ''
      ) is null
    ),
    count(distinct s.part_id) filter (
      where s.part_id is not null
        and nullif(
          btrim(s.body),
          ''
        ) is not null
    )
  into
    v_solution_step_count,
    v_blank_solution_step_count,
    v_parts_with_solution_steps
  from public.academic_question_solution_steps s
  where s.question_id = p_question_id;


  -- ----------------------------------------------------------
  -- Analytic marking-rubric coverage
  -- ----------------------------------------------------------

  select
    count(*),
    count(*) filter (
      where nullif(
        btrim(r.criterion),
        ''
      ) is null
    ),
    count(distinct r.part_id) filter (
      where r.part_id is not null
        and r.required = true
        and nullif(
          btrim(r.criterion),
          ''
        ) is not null
    ),
    coalesce(
      sum(r.marks),
      0
    )
  into
    v_rubric_criteria_count,
    v_blank_rubric_count,
    v_parts_with_rubrics,
    v_rubric_marks_total
  from public.academic_question_rubric_criteria r
  where r.question_id = p_question_id;


  -- ----------------------------------------------------------
  -- Part-to-objective alignment
  -- ----------------------------------------------------------

  select
    count(*),
    count(distinct po.part_id),
    count(*) filter (
      where not exists (
        select 1
        from public.academic_question_concepts qc
        where qc.question_id = p_question_id
          and qc.concept_id = alo.concept_id
      )
    )
  into
    v_part_objective_count,
    v_parts_with_objectives,
    v_invalid_part_objective_count
  from public.academic_question_part_objectives po
  join public.academic_question_parts p
    on p.id = po.part_id
  join public.academic_learning_objectives alo
    on alo.id = po.learning_objective_id
  where p.question_id = p_question_id;


  -- ----------------------------------------------------------
  -- Part marks
  -- ----------------------------------------------------------

  select
    count(*) filter (
      where p.marks is null
        or p.marks <= 0
    ),
    coalesce(
      sum(p.marks),
      0
    )
  into
    v_null_part_marks,
    v_part_marks_total
  from public.academic_question_parts p
  where p.question_id = p_question_id;


  -- ----------------------------------------------------------
  -- Part-level MCQ / true-false validation
  -- ----------------------------------------------------------

  select count(*)
  into v_invalid_part_option_count
  from public.academic_question_parts p
  where p.question_id = p_question_id
    and p.question_type in (
      'multiple_choice',
      'true_false'
    )
    and (
      (
        p.question_type = 'multiple_choice'
        and (
          (
            select count(*)
            from public.academic_question_part_options o
            where o.part_id = p.id
          ) < 2
          or
          (
            select count(*)
            from public.academic_question_part_options o
            where o.part_id = p.id
              and o.is_correct = true
          ) <> 1
        )
      )
      or
      (
        p.question_type = 'true_false'
        and (
          (
            select count(*)
            from public.academic_question_part_options o
            where o.part_id = p.id
          ) <> 2
          or
          (
            select count(*)
            from public.academic_question_part_options o
            where o.part_id = p.id
              and o.is_correct = true
          ) <> 1
        )
      )
      or exists (
        select 1
        from public.academic_question_part_options o
        where o.part_id = p.id
          and (
            nullif(
              btrim(o.option_text),
              ''
            ) is null
            or
            nullif(
              btrim(coalesce(
                o.explanation,
                ''
              )),
              ''
            ) is null
          )
      )
    );


  -- ----------------------------------------------------------
  -- Structural completeness
  -- ----------------------------------------------------------

  v_hints_complete :=
    v_parts_with_hints = v_part_count
    and v_blank_part_hint_count = 0
    and v_hint_levels_valid;

  v_solutions_complete :=
    v_parts_with_solution_steps = v_part_count
    and v_blank_solution_step_count = 0;

  v_rubrics_complete :=
    v_parts_with_rubrics = v_part_count
    and v_blank_rubric_count = 0;

  v_objectives_complete :=
    v_parts_with_objectives = v_part_count
    and v_invalid_part_objective_count = 0;

  v_part_marks_match :=
    v_null_part_marks = 0
    and (
      v_question.marks is null
      or v_part_marks_total = v_question.marks
    );

  v_rubric_marks_match :=
    v_question.marks is null
    or v_rubric_marks_total = v_question.marks;


  -- ----------------------------------------------------------
  -- Carry forward legacy errors/warnings
  -- ----------------------------------------------------------

  select coalesce(
    array_agg(value),
    array[]::text[]
  )
  into v_errors
  from jsonb_array_elements_text(
    coalesce(
      v_report -> 'errors',
      '[]'::jsonb
    )
  ) as existing(value);


  -- These five checks are structurally parent-level in v3.
  -- Multipart v4 evaluates their equivalents below.
  select coalesce(
    array_agg(error_text),
    array[]::text[]
  )
  into v_errors
  from unnest(v_errors)
    as current_errors(error_text)
  where error_text not in (
    'At least one progressive hint is required.',
    'A complete worked solution / reasoning explanation is required.',
    'Canonical marking guidance is required.',
    'Common-error guidance is required.'
  )
  and error_text not like
    'Exactly one canonical solution is required; found %.';


  select coalesce(
    array_agg(value),
    array[]::text[]
  )
  into v_warnings
  from jsonb_array_elements_text(
    coalesce(
      v_report -> 'warnings',
      '[]'::jsonb
    )
  ) as existing(value);


  -- ----------------------------------------------------------
  -- True v4 multipart blocking rules
  -- ----------------------------------------------------------

  if not v_hints_complete then
    v_errors := array_append(
      v_errors,
      'Every multipart question part requires non-blank progressive hints with levels beginning at 1.'
    );
  end if;


  if not v_solutions_complete then
    v_errors := array_append(
      v_errors,
      'Every multipart question part requires at least one non-blank worked solution step.'
    );
  end if;


  if not v_rubrics_complete then
    v_errors := array_append(
      v_errors,
      'Every multipart question part requires explicit analytic marking-rubric criteria.'
    );
  end if;


  if not v_objectives_complete then
    v_errors := array_append(
      v_errors,
      'Every multipart question part must map to a valid learning objective from a mapped question concept.'
    );
  end if;


  if not v_part_marks_match then
    v_errors := array_append(
      v_errors,
      format(
        'Multipart part marks must equal parent question marks: parts=%s, parent=%s.',
        v_part_marks_total,
        coalesce(
          v_question.marks::text,
          'null'
        )
      )
    );
  end if;


  if not v_rubric_marks_match then
    v_errors := array_append(
      v_errors,
      format(
        'Multipart rubric marks must equal parent question marks: rubric=%s, parent=%s.',
        v_rubric_marks_total,
        coalesce(
          v_question.marks::text,
          'null'
        )
      )
    );
  end if;


  if v_invalid_part_option_count > 0 then
    v_errors := array_append(
      v_errors,
      format(
        '%s multipart multiple-choice/true-false part(s) have invalid option structures.',
        v_invalid_part_option_count
      )
    );
  end if;


  -- v4 currently has no dedicated part-level common-error table.
  -- Do not falsely block an otherwise complete multipart question,
  -- but keep this visible for human academic review.
  if coalesce(
    (
      v_report
        -> 'checks'
        ->> 'common_errors_present'
    )::boolean,
    false
  ) = false
  and not (
    v_common_error_warning =
    any(v_warnings)
  ) then

    v_warnings := array_append(
      v_warnings,
      v_common_error_warning
    );

  end if;


  -- ----------------------------------------------------------
  -- Compatibility + v4 diagnostic checks
  -- ----------------------------------------------------------

  v_checks :=
    coalesce(
      v_report -> 'checks',
      '{}'::jsonb
    )
    ||
    jsonb_build_object(
      'multipart_v4',
      true,

      'part_count',
      v_part_count,

      'part_hint_count',
      v_part_hint_count,

      'parts_with_hints',
      v_parts_with_hints,

      'blank_part_hint_count',
      v_blank_part_hint_count,

      'solution_step_count',
      v_solution_step_count,

      'parts_with_solution_steps',
      v_parts_with_solution_steps,

      'blank_solution_step_count',
      v_blank_solution_step_count,

      'rubric_criteria_count',
      v_rubric_criteria_count,

      'parts_with_rubrics',
      v_parts_with_rubrics,

      'blank_rubric_count',
      v_blank_rubric_count,

      'rubric_marks_total',
      v_rubric_marks_total,

      'part_objective_count',
      v_part_objective_count,

      'parts_with_objectives',
      v_parts_with_objectives,

      'invalid_part_objective_count',
      v_invalid_part_objective_count,

      'part_marks_total',
      v_part_marks_total,

      'part_marks_match',
      v_part_marks_match,

      'rubric_marks_match',
      v_rubric_marks_match,

      'invalid_part_option_count',
      v_invalid_part_option_count,

      -- Compatibility values for the existing UI checklist.
      'hint_count',
      v_part_hint_count,

      'hint_levels_valid',
      v_hints_complete,

      'blank_hint_count',
      v_blank_part_hint_count,

      'solution_count',
      case
        when v_solutions_complete
          then 1
        else 0
      end,

      'solution_text_present',
      v_solutions_complete,

      'marking_guidance_present',
      v_rubrics_complete
    );


  v_report :=
    v_report
    ||
    jsonb_build_object(
      'ready',
      cardinality(v_errors) = 0,

      'error_count',
      cardinality(v_errors),

      'warning_count',
      cardinality(v_warnings),

      'errors',
      to_jsonb(v_errors),

      'warnings',
      to_jsonb(v_warnings),

      'checks',
      v_checks
    );


  return v_report;
end
$quality$;


revoke execute on function
  public.mat_academic_question_quality_report(uuid)
from public, anon, authenticated;

grant execute on function
  public.mat_academic_question_quality_report(uuid)
to service_role;


comment on function
  public.mat_academic_question_quality_report(uuid)
is
  'MAT canonical question-quality evaluator. Preserves the v3 single-item rules and applies v4 part-level hints, worked solutions, rubric, objective, option and mark-coherence checks to multipart questions.';


-- ------------------------------------------------------------
-- 3. Rebuild bulk report explicitly against the v4-aware gate
-- ------------------------------------------------------------

create or replace function
public.mat_academic_question_quality_reports()
returns table (
  question_id uuid,
  lifecycle_status text,
  ready boolean,
  error_count integer,
  warning_count integer,
  report jsonb
)
language sql
stable
security invoker
set search_path = ''
as $bulk$
  select
    q.id as question_id,

    q.lifecycle_status,

    coalesce(
      (
        evaluated.report
        ->> 'ready'
      )::boolean,
      false
    ) as ready,

    coalesce(
      (
        evaluated.report
        ->> 'error_count'
      )::integer,
      0
    ) as error_count,

    coalesce(
      (
        evaluated.report
        ->> 'warning_count'
      )::integer,
      0
    ) as warning_count,

    evaluated.report

  from public.academic_questions q

  cross join lateral (
    select
      public.mat_academic_question_quality_report(
        q.id
      ) as report
  ) evaluated

  order by
    q.updated_at desc,
    q.id;
$bulk$;


revoke execute on function
  public.mat_academic_question_quality_reports()
from public, anon, authenticated;

grant execute on function
  public.mat_academic_question_quality_reports()
to service_role;


comment on function
  public.mat_academic_question_quality_reports()
is
  'Bulk MAT academic quality dashboard using the canonical v4-aware question quality evaluator.';


commit;
