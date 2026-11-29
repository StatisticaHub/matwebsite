-- ============================================================
-- MAT QUESTION AUTHORING v0.2
--
-- Transactional authoring of a complete canonical question
-- bundle:
--
--   question metadata
--   concept mappings
--   learning-objective mappings
--   answer options
--   progressive hints
--   canonical solution
--
-- Existing lifecycle governance remains authoritative through
-- mat_update_academic_question().
--
-- Drafts may omit options and/or a solution while being authored;
-- the existing academic quality gate remains responsible for
-- blocking review/approval/publish until academically complete.
-- ============================================================


create or replace function
  public.mat_save_academic_question_bundle(
    p_question_id uuid,
    p_bundle jsonb,
    p_reviewer_user_id uuid,
    p_reviewer_email text
  )
returns uuid
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_question_id uuid;

  v_slug text;
  v_title text;
  v_prompt text;
  v_question_type text;
  v_difficulty smallint;
  v_cognitive_level text;
  v_estimated_minutes integer;
  v_marks numeric;
  v_source_note text;
  v_review_notes text;

  v_concepts jsonb;
  v_objectives jsonb;
  v_options jsonb;
  v_hints jsonb;
  v_solution jsonb;

  v_count integer;
  v_distinct_count integer;
  v_primary_count integer;
  v_correct_count integer;

  v_existing public.academic_questions%rowtype;
begin
  -- ----------------------------------------------------------
  -- 1. BASIC REQUEST VALIDATION
  -- ----------------------------------------------------------

  if p_bundle is null
     or jsonb_typeof(p_bundle) <> 'object' then
    raise exception
      'Question authoring bundle must be a JSON object.';
  end if;

  if nullif(
       btrim(coalesce(p_reviewer_email, '')),
       ''
     ) is null then
    raise exception 'Reviewer email is required.';
  end if;


  -- ----------------------------------------------------------
  -- 2. ROOT QUESTION METADATA
  -- ----------------------------------------------------------

  v_slug :=
    nullif(
      btrim(coalesce(p_bundle ->> 'slug', '')),
      ''
    );

  v_title :=
    nullif(
      btrim(coalesce(p_bundle ->> 'title', '')),
      ''
    );

  v_prompt :=
    nullif(
      btrim(coalesce(p_bundle ->> 'prompt', '')),
      ''
    );

  v_question_type :=
    nullif(
      btrim(
        coalesce(
          p_bundle ->> 'question_type',
          ''
        )
      ),
      ''
    );

  v_cognitive_level :=
    nullif(
      btrim(
        coalesce(
          p_bundle ->> 'cognitive_level',
          ''
        )
      ),
      ''
    );

  v_source_note :=
    nullif(
      btrim(
        coalesce(
          p_bundle ->> 'source_note',
          ''
        )
      ),
      ''
    );

  v_review_notes :=
    nullif(
      btrim(
        coalesce(
          p_bundle ->> 'review_notes',
          ''
        )
      ),
      ''
    );


  if v_prompt is null then
    raise exception 'Question prompt is required.';
  end if;


  if v_question_type not in (
    'multiple_choice',
    'true_false',
    'short_answer',
    'numeric',
    'calculation',
    'interpretation',
    'proof',
    'code',
    'extended_response'
  ) then
    raise exception 'Invalid question type.';
  end if;


  if coalesce(
       p_bundle ->> 'difficulty',
       ''
     ) !~ '^[1-5]$' then
    raise exception
      'Difficulty must be an integer between 1 and 5.';
  end if;

  v_difficulty :=
    (p_bundle ->> 'difficulty')::smallint;


  if v_cognitive_level not in (
    'remember',
    'understand',
    'apply',
    'analyse',
    'evaluate',
    'create'
  ) then
    raise exception 'Invalid cognitive level.';
  end if;


  if nullif(
       btrim(
         coalesce(
           p_bundle ->> 'estimated_minutes',
           ''
         )
       ),
       ''
     ) is null then

    v_estimated_minutes := null;

  else

    if (p_bundle ->> 'estimated_minutes')
         !~ '^[1-9][0-9]*$' then
      raise exception
        'Estimated minutes must be a positive whole number.';
    end if;

    v_estimated_minutes :=
      (p_bundle ->> 'estimated_minutes')::integer;

  end if;


  if nullif(
       btrim(
         coalesce(
           p_bundle ->> 'marks',
           ''
         )
       ),
       ''
     ) is null then

    v_marks := null;

  else

    begin
      v_marks :=
        (p_bundle ->> 'marks')::numeric;
    exception
      when invalid_text_representation then
        raise exception 'Marks must be numeric.';
    end;

    if v_marks < 0 then
      raise exception 'Marks cannot be negative.';
    end if;

  end if;


  -- ----------------------------------------------------------
  -- 3. CHILD BUNDLE SHAPES
  -- ----------------------------------------------------------

  v_concepts :=
    coalesce(
      p_bundle -> 'concepts',
      '[]'::jsonb
    );

  v_objectives :=
    coalesce(
      p_bundle -> 'objectives',
      '[]'::jsonb
    );

  v_options :=
    coalesce(
      p_bundle -> 'options',
      '[]'::jsonb
    );

  v_hints :=
    coalesce(
      p_bundle -> 'hints',
      '[]'::jsonb
    );

  v_solution :=
    p_bundle -> 'solution';


  if jsonb_typeof(v_concepts) <> 'array' then
    raise exception 'Concepts must be a JSON array.';
  end if;

  if jsonb_typeof(v_objectives) <> 'array' then
    raise exception 'Objectives must be a JSON array.';
  end if;

  if jsonb_typeof(v_options) <> 'array' then
    raise exception 'Options must be a JSON array.';
  end if;

  if jsonb_typeof(v_hints) <> 'array' then
    raise exception 'Hints must be a JSON array.';
  end if;

  if v_solution is not null
     and jsonb_typeof(v_solution) not in (
       'object',
       'null'
     ) then
    raise exception
      'Solution must be a JSON object or null.';
  end if;


  -- ----------------------------------------------------------
  -- 4. CONCEPT VALIDATION
  --
  -- A canonical authored bundle must map to at least one
  -- Knowledge Engine concept and exactly one must be primary.
  -- ----------------------------------------------------------

  select count(*)
  into v_count
  from jsonb_array_elements(v_concepts);

  if v_count = 0 then
    raise exception
      'At least one concept mapping is required.';
  end if;


  begin
    select
      count(*),
      count(
        distinct (
          item ->> 'concept_id'
        )::uuid
      ),
      count(*) filter (
        where coalesce(
          (item ->> 'is_primary')::boolean,
          false
        )
      )
    into
      v_count,
      v_distinct_count,
      v_primary_count
    from jsonb_array_elements(v_concepts)
      as item;
  exception
    when invalid_text_representation then
      raise exception
        'Concept mappings contain an invalid UUID or boolean value.';
  end;


  if v_count <> v_distinct_count then
    raise exception
      'Duplicate concept mappings are not allowed.';
  end if;


  if v_primary_count <> 1 then
    raise exception
      'Exactly one primary concept is required.';
  end if;


  select count(*)
  into v_distinct_count
  from public.academic_concepts c
  where c.id in (
    select
      (item ->> 'concept_id')::uuid
    from jsonb_array_elements(v_concepts)
      as item
  );


  if v_distinct_count <> v_count then
    raise exception
      'One or more concept mappings do not exist.';
  end if;


  -- ----------------------------------------------------------
  -- 5. LEARNING OBJECTIVE VALIDATION
  --
  -- Every mapped objective must belong to one of the selected
  -- concepts.
  -- ----------------------------------------------------------

  begin
    select
      count(*),
      count(
        distinct (
          item ->> 'learning_objective_id'
        )::uuid
      )
    into
      v_count,
      v_distinct_count
    from jsonb_array_elements(v_objectives)
      as item;
  exception
    when invalid_text_representation then
      raise exception
        'Objective mappings contain an invalid UUID.';
  end;


  if v_count <> v_distinct_count then
    raise exception
      'Duplicate learning-objective mappings are not allowed.';
  end if;


  if v_count > 0 then

    select count(*)
    into v_distinct_count
    from public.academic_learning_objectives objective
    where objective.id in (
      select
        (item ->> 'learning_objective_id')::uuid
      from jsonb_array_elements(v_objectives)
        as item
    )
    and objective.concept_id in (
      select
        (item ->> 'concept_id')::uuid
      from jsonb_array_elements(v_concepts)
        as item
    );


    if v_distinct_count <> v_count then
      raise exception
        'Every mapped learning objective must exist and belong to a selected concept.';
    end if;

  end if;


  -- ----------------------------------------------------------
  -- 6. ANSWER OPTION VALIDATION
  -- ----------------------------------------------------------

  select count(*)
  into v_count
  from jsonb_array_elements(v_options);


  if exists (
    select 1
    from jsonb_array_elements(v_options)
      as item
    where nullif(
      btrim(
        coalesce(
          item ->> 'option_key',
          ''
        )
      ),
      ''
    ) is null
       or nullif(
         btrim(
           coalesce(
             item ->> 'option_text',
             ''
           )
         ),
         ''
       ) is null
  ) then
    raise exception
      'Every answer option requires a key and option text.';
  end if;


  select
    count(
      distinct lower(
        btrim(item ->> 'option_key')
      )
    )
  into v_distinct_count
  from jsonb_array_elements(v_options)
    as item;


  if v_count <> v_distinct_count then
    raise exception
      'Answer option keys must be unique.';
  end if;


  begin
    select count(*) filter (
      where coalesce(
        (item ->> 'is_correct')::boolean,
        false
      )
    )
    into v_correct_count
    from jsonb_array_elements(v_options)
      as item;
  exception
    when invalid_text_representation then
      raise exception
        'Answer options contain an invalid is_correct value.';
  end;


  if v_question_type = 'multiple_choice'
     and v_count > 0 then

    if v_count < 2 then
      raise exception
        'Multiple-choice questions need at least two options when options are supplied.';
    end if;

    if v_correct_count <> 1 then
      raise exception
        'Multiple-choice questions require exactly one correct option.';
    end if;

  end if;


  if v_question_type = 'true_false'
     and v_count > 0 then

    if v_count <> 2 then
      raise exception
        'True/false questions require exactly two options.';
    end if;

    if v_correct_count <> 1 then
      raise exception
        'True/false questions require exactly one correct option.';
    end if;

  end if;


  if v_question_type not in (
       'multiple_choice',
       'true_false'
     )
     and v_count > 0 then
    raise exception
      'Answer options are only valid for multiple-choice or true/false questions.';
  end if;


  -- ----------------------------------------------------------
  -- 7. HINT VALIDATION
  -- ----------------------------------------------------------

  if exists (
    select 1
    from jsonb_array_elements(v_hints)
      with ordinality as hint(item, position)
    where nullif(
      btrim(
        coalesce(
          item ->> 'hint_text',
          ''
        )
      ),
      ''
    ) is null
       or (
         nullif(
           btrim(
             coalesce(
               item ->> 'hint_level',
               ''
             )
           ),
           ''
         ) is not null
         and (
           item ->> 'hint_level'
         ) !~ '^[1-9][0-9]*$'
       )
  ) then
    raise exception
      'Every hint requires text and a positive hint level.';
  end if;


  -- ----------------------------------------------------------
  -- 8. SOLUTION VALIDATION
  -- ----------------------------------------------------------

  if v_solution is not null
     and jsonb_typeof(v_solution) = 'object'
     and nullif(
       btrim(
         coalesce(
           v_solution ->> 'solution_text',
           ''
         )
       ),
       ''
     ) is null then
    raise exception
      'A supplied canonical solution requires solution text.';
  end if;


  -- ----------------------------------------------------------
  -- 9. CREATE ROOT QUESTION WHEN NECESSARY
  -- ----------------------------------------------------------

  if p_question_id is null then

    if v_slug is null then
      raise exception
        'Slug is required when creating a question.';
    end if;


    if v_slug !~ '^[a-z0-9]+(-[a-z0-9]+)*$' then
      raise exception
        'Slug may contain lowercase letters, numbers and hyphens only.';
    end if;


    if exists (
      select 1
      from public.academic_questions
      where slug = v_slug
    ) then
      raise exception
        'An academic question with this slug already exists.';
    end if;


    insert into public.academic_questions (
      slug,
      title,
      prompt,
      question_type,
      difficulty,
      cognitive_level,
      estimated_minutes,
      marks,
      lifecycle_status,
      source_note,
      review_notes
    )
    values (
      v_slug,
      v_title,
      v_prompt,
      v_question_type,
      v_difficulty,
      v_cognitive_level,
      v_estimated_minutes,
      v_marks,
      'draft',
      v_source_note,
      v_review_notes
    )
    returning id
    into v_question_id;

  else

    v_question_id := p_question_id;


    select *
    into v_existing
    from public.academic_questions
    where id = v_question_id
    for update;


    if not found then
      raise exception 'Academic question not found.';
    end if;


    if v_existing.lifecycle_status = 'published' then
      raise exception
        'Published questions must be unpublished before editing.';
    end if;


    if v_existing.lifecycle_status = 'archived' then
      raise exception
        'Archived questions must be restored before editing.';
    end if;


    if v_slug is not null
       and v_slug <> v_existing.slug then
      raise exception
        'Question slug cannot be changed through bundle authoring.';
    end if;

  end if;


  -- ----------------------------------------------------------
  -- 10. GOVERNED ROOT UPDATE + AUDIT EVENT
  --
  -- Reuse the existing canonical update function so lifecycle
  -- invalidation and review-event behaviour stay centralized.
  --
  -- Because this function executes in the same transaction,
  -- any later child-write failure rolls this update back too.
  -- ----------------------------------------------------------

  perform public.mat_update_academic_question(
    v_question_id,
    v_title,
    v_prompt,
    v_question_type,
    v_difficulty,
    v_cognitive_level,
    v_estimated_minutes,
    v_marks,
    v_source_note,
    v_review_notes,
    p_reviewer_user_id,
    btrim(p_reviewer_email)
  );


  -- ----------------------------------------------------------
  -- 11. REPLACE CONCEPT MAPPINGS
  -- ----------------------------------------------------------

  delete from public.academic_question_concepts
  where question_id = v_question_id;


  insert into public.academic_question_concepts (
    question_id,
    concept_id,
    is_primary,
    sort_order
  )
  select
    v_question_id,
    (item ->> 'concept_id')::uuid,
    coalesce(
      (item ->> 'is_primary')::boolean,
      false
    ),
    (position - 1)::integer
  from jsonb_array_elements(v_concepts)
    with ordinality as concept(item, position);


  -- ----------------------------------------------------------
  -- 12. REPLACE OBJECTIVE MAPPINGS
  -- ----------------------------------------------------------

  delete from public.academic_question_objectives
  where question_id = v_question_id;


  insert into public.academic_question_objectives (
    question_id,
    learning_objective_id
  )
  select
    v_question_id,
    (item ->> 'learning_objective_id')::uuid
  from jsonb_array_elements(v_objectives)
    as objective(item);


  -- ----------------------------------------------------------
  -- 13. REPLACE ANSWER OPTIONS
  -- ----------------------------------------------------------

  delete from public.academic_question_options
  where question_id = v_question_id;


  insert into public.academic_question_options (
    question_id,
    option_key,
    option_text,
    is_correct,
    explanation,
    sort_order
  )
  select
    v_question_id,
    btrim(item ->> 'option_key'),
    btrim(item ->> 'option_text'),
    coalesce(
      (item ->> 'is_correct')::boolean,
      false
    ),
    nullif(
      btrim(
        coalesce(
          item ->> 'explanation',
          ''
        )
      ),
      ''
    ),
    (position - 1)::integer
  from jsonb_array_elements(v_options)
    with ordinality as option(item, position);


  -- ----------------------------------------------------------
  -- 14. REPLACE PROGRESSIVE HINTS
  -- ----------------------------------------------------------

  delete from public.academic_question_hints
  where question_id = v_question_id;


  insert into public.academic_question_hints (
    question_id,
    hint_text,
    hint_level,
    sort_order
  )
  select
    v_question_id,
    btrim(item ->> 'hint_text'),
    coalesce(
      nullif(
        btrim(
          coalesce(
            item ->> 'hint_level',
            ''
          )
        ),
        ''
      )::smallint,
      position::smallint
    ),
    (position - 1)::integer
  from jsonb_array_elements(v_hints)
    with ordinality as hint(item, position);


  -- ----------------------------------------------------------
  -- 15. REPLACE / REMOVE CANONICAL SOLUTION
  -- ----------------------------------------------------------

  delete from public.academic_question_solutions
  where question_id = v_question_id;


  if v_solution is not null
     and jsonb_typeof(v_solution) = 'object' then

    insert into public.academic_question_solutions (
      question_id,
      final_answer,
      solution_text,
      marking_guidance,
      common_errors
    )
    values (
      v_question_id,

      nullif(
        btrim(
          coalesce(
            v_solution ->> 'final_answer',
            ''
          )
        ),
        ''
      ),

      btrim(
        v_solution ->> 'solution_text'
      ),

      nullif(
        btrim(
          coalesce(
            v_solution ->> 'marking_guidance',
            ''
          )
        ),
        ''
      ),

      nullif(
        btrim(
          coalesce(
            v_solution ->> 'common_errors',
            ''
          )
        ),
        ''
      )
    );

  end if;


  -- ----------------------------------------------------------
  -- 16. RETURN CANONICAL QUESTION ID
  -- ----------------------------------------------------------

  return v_question_id;
end;
$$;


revoke execute on function
  public.mat_save_academic_question_bundle(
    uuid,
    jsonb,
    uuid,
    text
  )
from public, anon, authenticated;


grant execute on function
  public.mat_save_academic_question_bundle(
    uuid,
    jsonb,
    uuid,
    text
  )
to service_role;


comment on function
  public.mat_save_academic_question_bundle(
    uuid,
    jsonb,
    uuid,
    text
  )
is
  'Transactionally creates or updates a complete MAT canonical academic question bundle while preserving lifecycle governance and server-only authoring access.';
