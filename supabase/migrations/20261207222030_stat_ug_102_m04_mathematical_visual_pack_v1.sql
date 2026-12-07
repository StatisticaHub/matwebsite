-- ============================================================
-- STAT-UG-102
-- M04 · Information, Sufficiency & Optimal Estimation
-- Mathematical Visual Pack v1
-- 18 SVG visuals
-- ============================================================

begin;

do $preflight$
declare
  v_targets integer;
begin

  select count(*)
  into v_targets
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M04'
    and s.section_key in (

      'stat-ug-102-l18-s06-cr-proof',
      'stat-ug-102-l18-s09-bernoulli',
      'stat-ug-102-l18-s17-uniform-failure',

      'stat-ug-102-l19-s02-equality-cs',
      'stat-ug-102-l19-s04-efficient-form',
      'stat-ug-102-l19-s15-nuisance-cost',

      'stat-ug-102-l20-s04-factor-theorem',
      'stat-ug-102-l20-s10-normal-both',
      'stat-ug-102-l20-s11-uniform',

      'stat-ug-102-l21-s03-ratio-criterion',
      'stat-ug-102-l21-s13-partition',
      'stat-ug-102-l21-s16-support',

      'stat-ug-102-l22-s04-rb-variance',
      'stat-ug-102-l22-s10-binomial-complete',
      'stat-ug-102-l22-s13-ls-proof',

      'stat-ug-102-l23-s02-canonical',
      'stat-ug-102-l23-s07-variance',
      'stat-ug-102-l23-s16-moment-match'
    );

  if v_targets <> 18 then
    raise exception
      'M04 visual preflight expected 18 target sections, found %',
      v_targets;
  end if;

end;
$preflight$;

with visual_map(section_key,alt_text,asset_path) as (
values

(
'stat-ug-102-l18-s06-cr-proof',
'Cramer-Rao information inequality proof chain',
'/academic/stat-ug-102/m04/cramer-rao-proof-chain.svg'
),

(
'stat-ug-102-l18-s09-bernoulli',
'Bernoulli sample proportion attaining the Cramer-Rao lower bound',
'/academic/stat-ug-102/m04/bernoulli-crlb-attainment.svg'
),

(
'stat-ug-102-l18-s17-uniform-failure',
'Uniform model with parameter-dependent support',
'/academic/stat-ug-102/m04/uniform-irregular-boundary.svg'
),

(
'stat-ug-102-l19-s02-equality-cs',
'Cauchy-Schwarz equality condition for efficient estimators',
'/academic/stat-ug-102/m04/cr-equality-condition.svg'
),

(
'stat-ug-102-l19-s04-efficient-form',
'Efficient estimator structural score representation',
'/academic/stat-ug-102/m04/efficient-estimator-score-form.svg'
),

(
'stat-ug-102-l19-s15-nuisance-cost',
'Nuisance parameter information geometry',
'/academic/stat-ug-102/m04/nuisance-information-ellipse.svg'
),

(
'stat-ug-102-l20-s04-factor-theorem',
'Neyman-Fisher factorisation theorem',
'/academic/stat-ug-102/m04/factorization-theorem-flow.svg'
),

(
'stat-ug-102-l20-s10-normal-both',
'Normal sufficient statistics for unknown mean and variance',
'/academic/stat-ug-102/m04/normal-sufficient-statistics.svg'
),

(
'stat-ug-102-l20-s11-uniform',
'Uniform sample maximum as sufficient statistic',
'/academic/stat-ug-102/m04/uniform-max-sufficiency.svg'
),

(
'stat-ug-102-l21-s03-ratio-criterion',
'Likelihood-ratio criterion for minimal sufficiency',
'/academic/stat-ug-102/m04/minimal-sufficiency-ratio.svg'
),

(
'stat-ug-102-l21-s13-partition',
'Minimal sufficient partition of the sample space',
'/academic/stat-ug-102/m04/sample-space-partition.svg'
),

(
'stat-ug-102-l21-s16-support',
'Support-sensitive likelihood-ratio comparison',
'/academic/stat-ug-102/m04/support-sensitive-ratio.svg'
),

(
'stat-ug-102-l22-s04-rb-variance',
'Rao-Blackwell variance decomposition',
'/academic/stat-ug-102/m04/rao-blackwell-variance-decomposition.svg'
),

(
'stat-ug-102-l22-s10-binomial-complete',
'Polynomial proof of Binomial completeness',
'/academic/stat-ug-102/m04/binomial-completeness-polynomial.svg'
),

(
'stat-ug-102-l22-s13-ls-proof',
'Lehmann-Scheffe theorem proof pipeline',
'/academic/stat-ug-102/m04/lehmann-scheffe-pipeline.svg'
),

(
'stat-ug-102-l23-s02-canonical',
'Canonical exponential-family structure',
'/academic/stat-ug-102/m04/exponential-family-anatomy.svg'
),

(
'stat-ug-102-l23-s07-variance',
'Log-partition derivatives produce moments and information',
'/academic/stat-ug-102/m04/log-partition-moments.svg'
),

(
'stat-ug-102-l23-s16-moment-match',
'Exponential-family maximum-likelihood moment matching',
'/academic/stat-ug-102/m04/exponential-family-moment-matching.svg'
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
  updated_at=now()
from visual_map v
where s.section_key=v.section_key
  and s.body not like '%' || v.asset_path || '%';

do $verify$
declare
  v_sections integer;
  v_refs integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M04'
    and s.body like '%/academic/stat-ug-102/m04/%';

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m04/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m04/')
  ),0)
  into v_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M04';

  if v_sections <> 18 then
    raise exception
      'M04 expected 18 visual sections, found %',
      v_sections;
  end if;

  if v_refs <> 18 then
    raise exception
      'M04 expected 18 visual references, found %',
      v_refs;
  end if;

end;
$verify$;

commit;
