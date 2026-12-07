-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M02 · Point Estimation & Finite-Sample Properties
-- Mathematical Visual Pack v1
--
-- 15 mathematical SVG visuals
-- ============================================================

begin;

do $preflight$
declare
  v_found integer;
begin
  select count(*)
  into v_found
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M02'
    and s.section_key in (
      'stat-ug-102-l06-s01-orientation',
      'stat-ug-102-l06-s05-variance-n',

      'stat-ug-102-l07-s05-decomposition',
      'stat-ug-102-l07-s08-biased-shrink',
      'stat-ug-102-l07-s14-inverse-var',

      'stat-ug-102-l08-s01-orientation',
      'stat-ug-102-l08-s09-mse-route',
      'stat-ug-102-l08-s11-unbiased-not-consistent',

      'stat-ug-102-l09-s02-relative',
      'stat-ug-102-l09-s05-median',
      'stat-ug-102-l09-s11-crossing',

      'stat-ug-102-l10-s01-orientation',
      'stat-ug-102-l10-s08-estimating-eq',
      'stat-ug-102-l10-s15-consistency',

      'stat-ug-102-l11-s01-orientation'
    );

  if v_found <> 15 then
    raise exception
      'STAT-UG-102 M02 visual preflight expected 15 target sections, found %',
      v_found;
  end if;
end;
$preflight$;

with visual_map(section_key, alt_text, asset_path) as (
  values
    (
      'stat-ug-102-l06-s01-orientation',
      'Bias as displacement of the sampling distribution',
      '/academic/stat-ug-102/m02/bias-sampling-displacement.svg'
    ),
    (
      'stat-ug-102-l06-s05-variance-n',
      'Why the n minus 1 correction removes bias',
      '/academic/stat-ug-102/m02/variance-bessel-correction.svg'
    ),

    (
      'stat-ug-102-l07-s05-decomposition',
      'Mean squared error bias variance decomposition',
      '/academic/stat-ug-102/m02/mse-bias-variance-decomposition.svg'
    ),
    (
      'stat-ug-102-l07-s08-biased-shrink',
      'Bias variance trade-off under shrinkage',
      '/academic/stat-ug-102/m02/shrinkage-bias-variance-tradeoff.svg'
    ),
    (
      'stat-ug-102-l07-s14-inverse-var',
      'Inverse variance weighting of independent estimators',
      '/academic/stat-ug-102/m02/inverse-variance-weighting.svg'
    ),

    (
      'stat-ug-102-l08-s01-orientation',
      'Consistency as concentration around the target',
      '/academic/stat-ug-102/m02/consistency-concentration.svg'
    ),
    (
      'stat-ug-102-l08-s09-mse-route',
      'Vanishing mean squared error implies consistency',
      '/academic/stat-ug-102/m02/mse-implies-consistency.svg'
    ),
    (
      'stat-ug-102-l08-s11-unbiased-not-consistent',
      'Unbiasedness and consistency are logically distinct',
      '/academic/stat-ug-102/m02/unbiased-vs-consistent.svg'
    ),

    (
      'stat-ug-102-l09-s02-relative',
      'Relative efficiency comparison of sampling distributions',
      '/academic/stat-ug-102/m02/relative-efficiency.svg'
    ),
    (
      'stat-ug-102-l09-s05-median',
      'Normal model asymptotic efficiency of sample mean and median',
      '/academic/stat-ug-102/m02/mean-median-efficiency.svg'
    ),
    (
      'stat-ug-102-l09-s11-crossing',
      'Crossing estimator risk curves',
      '/academic/stat-ug-102/m02/crossing-risk-curves.svg'
    ),

    (
      'stat-ug-102-l10-s01-orientation',
      'Method of moments inverse mapping',
      '/academic/stat-ug-102/m02/method-of-moments-map.svg'
    ),
    (
      'stat-ug-102-l10-s08-estimating-eq',
      'Estimating equation root geometry',
      '/academic/stat-ug-102/m02/estimating-equation-roots.svg'
    ),
    (
      'stat-ug-102-l10-s15-consistency',
      'Method of moments consistency pipeline',
      '/academic/stat-ug-102/m02/mom-consistency-pipeline.svg'
    ),

    (
      'stat-ug-102-l11-s01-orientation',
      'Finite sample estimator comparison workflow',
      '/academic/stat-ug-102/m02/finite-sample-estimator-workflow.svg'
    )
)
update public.academic_lesson_sections s
set
  body =
    rtrim(s.body)
    ||
    E'\n\n!['
    || v.alt_text
    || ']('
    || v.asset_path
    || ')',
  updated_at = now()
from visual_map v
where s.section_key = v.section_key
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
    and m.module_key='M02'
    and s.body like '%/academic/stat-ug-102/m02/%';

  select coalesce(sum(
    (
      length(s.body)
      -
      length(replace(
        s.body,
        '/academic/stat-ug-102/m02/',
        ''
      ))
    )
    /
    length('/academic/stat-ug-102/m02/')
  ),0)
  into v_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M02';

  if v_sections <> 15 then
    raise exception
      'STAT-UG-102 M02 expected 15 sections with visuals, found %',
      v_sections;
  end if;

  if v_refs <> 15 then
    raise exception
      'STAT-UG-102 M02 expected exactly 15 visual references, found %',
      v_refs;
  end if;
end;
$verify$;

commit;
