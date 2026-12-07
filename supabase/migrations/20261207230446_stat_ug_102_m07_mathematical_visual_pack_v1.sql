-- ============================================================
-- STAT-UG-102
-- M07 · Optimal & Likelihood-Based Tests
-- Mathematical Visual Pack v1
-- 15 mathematical SVG visuals
-- 3 visuals per lesson · L36-L40
-- ============================================================

begin;

do $preflight$
declare
  v_targets integer;
  v_existing_refs integer;
begin

  select count(*)
  into v_targets
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and s.section_key in (

      'stat-ug-102-l36-s03-lr',
      'stat-ug-102-l36-s06-pointwise',
      'stat-ug-102-l36-s13-calibration',

      'stat-ug-102-l37-s05-mlr',
      'stat-ug-102-l37-s12-two-sided',
      'stat-ug-102-l37-s17-power-order',

      'stat-ug-102-l38-s02-definition',
      'stat-ug-102-l38-s11-wilks',
      'stat-ug-102-l38-s14-boundary',

      'stat-ug-102-l39-s02-overview',
      'stat-ug-102-l39-s06-quadratic',
      'stat-ug-102-l39-s14-finite',

      'stat-ug-102-l40-s03-profile',
      'stat-ug-102-l40-s08-efficient-info',
      'stat-ug-102-l40-s17-ci'
    );

  if v_targets <> 15 then
    raise exception
      'STAT-UG-102 M07 visual preflight expected 15 targets, found %',
      v_targets;
  end if;

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m07/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m07/')
  ),0)
  into v_existing_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07';

  if v_existing_refs <> 0 then
    raise exception
      'STAT-UG-102 M07 expected zero existing visual references, found %',
      v_existing_refs;
  end if;

end;
$preflight$;

with visual_map(
  section_key,
  alt_text,
  asset_path
) as (
values

(
  'stat-ug-102-l36-s03-lr',
  'Likelihood-ratio ordering of sample outcomes for a Neyman-Pearson test',
  '/academic/stat-ug-102/m07/likelihood-ratio-ordering.svg'
),

(
  'stat-ug-102-l36-s06-pointwise',
  'Pointwise sign argument underlying the Neyman-Pearson optimality proof',
  '/academic/stat-ug-102/m07/neyman-pearson-pointwise-proof.svg'
),

(
  'stat-ug-102-l36-s13-calibration',
  'Null-distribution calibration of a Neyman-Pearson rejection threshold',
  '/academic/stat-ug-102/m07/np-null-calibration.svg'
),

(
  'stat-ug-102-l37-s05-mlr',
  'Monotone likelihood ratio producing a common evidence ordering',
  '/academic/stat-ug-102/m07/monotone-likelihood-ratio.svg'
),

(
  'stat-ug-102-l37-s12-two-sided',
  'Conflict between lower-tail and upper-tail optimal rejection regions in a two-sided test',
  '/academic/stat-ug-102/m07/ump-two-sided-conflict.svg'
),

(
  'stat-ug-102-l37-s17-power-order',
  'Uniform dominance comparison of complete power functions',
  '/academic/stat-ug-102/m07/power-function-dominance.svg'
),

(
  'stat-ug-102-l38-s02-definition',
  'Generalised likelihood-ratio comparison of constrained and unrestricted maximum likelihood fits',
  '/academic/stat-ug-102/m07/glrt-constrained-vs-full.svg'
),

(
  'stat-ug-102-l38-s11-wilks',
  'Wilks theorem showing the asymptotic chi-square reference distribution',
  '/academic/stat-ug-102/m07/wilks-chi-square.svg'
),

(
  'stat-ug-102-l38-s14-boundary',
  'Boundary null hypothesis leading to nonstandard likelihood-ratio asymptotics',
  '/academic/stat-ug-102/m07/glrt-boundary-mixture.svg'
),

(
  'stat-ug-102-l39-s02-overview',
  'Likelihood geometry comparing Wald distance, score slope and likelihood-ratio height loss',
  '/academic/stat-ug-102/m07/wald-score-lr-geometry.svg'
),

(
  'stat-ug-102-l39-s06-quadratic',
  'Local quadratic log-likelihood approximation explaining asymptotic test equivalence',
  '/academic/stat-ug-102/m07/quadratic-likelihood-equivalence.svg'
),

(
  'stat-ug-102-l39-s14-finite',
  'Finite-sample divergence of Wald, score and likelihood-ratio procedures',
  '/academic/stat-ug-102/m07/finite-sample-test-divergence.svg'
),

(
  'stat-ug-102-l40-s03-profile',
  'Profile likelihood following the nuisance-optimised likelihood ridge',
  '/academic/stat-ug-102/m07/profile-likelihood-path.svg'
),

(
  'stat-ug-102-l40-s08-efficient-info',
  'Efficient information obtained from the Schur complement after nuisance adjustment',
  '/academic/stat-ug-102/m07/efficient-information-schur.svg'
),

(
  'stat-ug-102-l40-s17-ci',
  'Profile likelihood confidence interval obtained by likelihood-ratio inversion',
  '/academic/stat-ug-102/m07/profile-likelihood-confidence-interval.svg'
)

)

update public.academic_lesson_sections s
set
  body =
    rtrim(s.body)
    ||
    E'\n\n!['
    ||
    v.alt_text
    ||
    ']('
    ||
    v.asset_path
    ||
    ')',
  updated_at = now()
from visual_map v
where s.section_key = v.section_key
  and s.body not like '%' || v.asset_path || '%';

do $verify$
declare
  v_sections integer;
  v_refs integer;
  v_l36 integer;
  v_l37 integer;
  v_l38 integer;
  v_l39 integer;
  v_l40 integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and s.body like '%/academic/stat-ug-102/m07/%';

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m07/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m07/')
  ),0)
  into v_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07';

  select count(*)
  into v_l36
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and l.lesson_number=36
    and s.body like '%/academic/stat-ug-102/m07/%';

  select count(*)
  into v_l37
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and l.lesson_number=37
    and s.body like '%/academic/stat-ug-102/m07/%';

  select count(*)
  into v_l38
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and l.lesson_number=38
    and s.body like '%/academic/stat-ug-102/m07/%';

  select count(*)
  into v_l39
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and l.lesson_number=39
    and s.body like '%/academic/stat-ug-102/m07/%';

  select count(*)
  into v_l40
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and l.lesson_number=40
    and s.body like '%/academic/stat-ug-102/m07/%';

  if v_sections <> 15 then
    raise exception
      'M07 expected 15 visual sections, found %',
      v_sections;
  end if;

  if v_refs <> 15 then
    raise exception
      'M07 expected 15 visual references, found %',
      v_refs;
  end if;

  if v_l36 <> 3
     or v_l37 <> 3
     or v_l38 <> 3
     or v_l39 <> 3
     or v_l40 <> 3
  then
    raise exception
      'M07 expected 3 visual sections per lesson. L36=%, L37=%, L38=%, L39=%, L40=%',
      v_l36,
      v_l37,
      v_l38,
      v_l39,
      v_l40;
  end if;

end;
$verify$;

commit;
