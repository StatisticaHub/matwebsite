begin;

-- ============================================================
-- LEAST SQUARES v4 MULTIPART · OBJECTIVE ALIGNMENT CLEANUP
-- ============================================================

-- ------------------------------------------------------------
-- 028 · Parent cognitive level is evaluate.
-- Replace its mismatched parent objective mapping with an
-- evaluate objective from the same least-squares concept.
-- ------------------------------------------------------------

delete from public.academic_question_objectives qo
using public.academic_questions q
where qo.question_id = q.id
  and q.slug = 'mat-qbv4-least-squares-028';

insert into public.academic_question_objectives (
  question_id,
  learning_objective_id
)
select
  q.id,
  o.id
from public.academic_questions q
join public.academic_concepts c
  on c.slug = 'least-squares'
join lateral (
  select alo.id
  from public.academic_learning_objectives alo
  where alo.concept_id = c.id
    and alo.objective_type = 'evaluate'
  order by alo.sort_order, alo.id
  limit 1
) o on true
where q.slug = 'mat-qbv4-least-squares-028'
on conflict do nothing;


-- ------------------------------------------------------------
-- 029 · Parent-level classification.
--
-- The multipart research task still contains create-level parts,
-- but the parent is a synthesis/evaluation of simulation design,
-- diagnostics, expected behaviour and research limitations.
-- MAT learning-objective types currently align through evaluate,
-- so classify the parent at evaluate while retaining:
--   academic_level = research
--   assessment_mode = simulation
--   rigor_level = 5
--   create-level parts where appropriate.
-- ------------------------------------------------------------

update public.academic_questions
set cognitive_level = 'evaluate'
where slug = 'mat-qbv4-least-squares-029'
  and cognitive_level = 'create';


-- ------------------------------------------------------------
-- QA · both parents must now be warning/error clean.
-- ------------------------------------------------------------

do $least_squares_multipart_alignment_qa$
declare
  v_bad integer;
begin
  select count(*)
  into v_bad
  from public.academic_questions q
  cross join lateral (
    select public.mat_academic_question_quality_report(q.id) as report
  ) r
  where q.slug in (
      'mat-qbv4-least-squares-028',
      'mat-qbv4-least-squares-029'
    )
    and (
      coalesce((r.report ->> 'error_count')::integer, 1) <> 0
      or
      coalesce((r.report ->> 'warning_count')::integer, 1) <> 0
    );

  if v_bad <> 0 then
    raise exception
      'Least Squares multipart alignment QA: % parent question(s) still have errors or warnings.',
      v_bad;
  end if;
end
$least_squares_multipart_alignment_qa$;

commit;
