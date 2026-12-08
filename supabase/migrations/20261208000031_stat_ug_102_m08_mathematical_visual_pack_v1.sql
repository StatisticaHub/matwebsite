-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M08 · Asymptotic Statistical Inference
-- Mathematical Visual Pack v1
--
-- L41-L45
-- 15 SVG mathematical visuals
-- 3 visuals per lesson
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
    and m.module_key='M08'
    and s.section_key in (
      'stat-ug-102-l41-s07-hierarchy',
      'stat-ug-102-l41-s11-clt',
      'stat-ug-102-l41-s15-asymptotic-linear',
      'stat-ug-102-l42-s02-cmt',
      'stat-ug-102-l42-s08-studentization',
      'stat-ug-102-l42-s13-discontinuity',
      'stat-ug-102-l43-s03-taylor',
      'stat-ug-102-l43-s09-vector',
      'stat-ug-102-l43-s13-second-order',
      'stat-ug-102-l44-s05-taylor-score',
      'stat-ug-102-l44-s09-variance',
      'stat-ug-102-l44-s16-misspecification',
      'stat-ug-102-l45-s05-geometry',
      'stat-ug-102-l45-s08-noncentral',
      'stat-ug-102-l45-s10-boundary'
    );

  if v_targets <> 15 then
    raise exception
      'STAT-UG-102 M08 visual pack expected 15 target sections, found %',
      v_targets;
  end if;

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m08/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m08/')
  ),0)
  into v_existing_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08';

  if v_existing_refs <> 0 then
    raise exception
      'STAT-UG-102 M08 expected zero existing visual references, found %',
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
    'stat-ug-102-l41-s07-hierarchy',
    'Hierarchy of almost-sure, mean-square, probability and distributional convergence',
    '/academic/stat-ug-102/m08/convergence-hierarchy.svg'
  ),
  (
    'stat-ug-102-l41-s11-clt',
    'Law of large numbers concentration contrasted with central-limit fluctuation',
    '/academic/stat-ug-102/m08/lln-clt-refinement.svg'
  ),
  (
    'stat-ug-102-l41-s15-asymptotic-linear',
    'Asymptotic linear representation separating influence contributions from a negligible remainder',
    '/academic/stat-ug-102/m08/asymptotic-linear-decomposition.svg'
  ),
  (
    'stat-ug-102-l42-s02-cmt',
    'Continuous mapping theorem transforming a convergent statistic through a continuous function',
    '/academic/stat-ug-102/m08/continuous-mapping-flow.svg'
  ),
  (
    'stat-ug-102-l42-s08-studentization',
    'Studentisation using Slutsky theorem to replace an unknown scale by a consistent estimator',
    '/academic/stat-ug-102/m08/slutsky-studentization.svg'
  ),
  (
    'stat-ug-102-l42-s13-discontinuity',
    'Failure of continuous mapping at a discontinuity of an indicator transformation',
    '/academic/stat-ug-102/m08/continuous-mapping-discontinuity.svg'
  ),
  (
    'stat-ug-102-l43-s03-taylor',
    'Taylor linearisation underlying the scalar delta method',
    '/academic/stat-ug-102/m08/delta-taylor-linearization.svg'
  ),
  (
    'stat-ug-102-l43-s09-vector',
    'Multivariate delta-method propagation of covariance through a Jacobian',
    '/academic/stat-ug-102/m08/multivariate-delta-covariance.svg'
  ),
  (
    'stat-ug-102-l43-s13-second-order',
    'Second-order delta method when the first derivative vanishes',
    '/academic/stat-ug-102/m08/second-order-delta.svg'
  ),
  (
    'stat-ug-102-l44-s05-taylor-score',
    'Maximum-likelihood asymptotic normality derived from the score CLT and information LLN',
    '/academic/stat-ug-102/m08/mle-score-curvature.svg'
  ),
  (
    'stat-ug-102-l44-s09-variance',
    'Local quadratic likelihood yielding inverse-information asymptotic covariance',
    '/academic/stat-ug-102/m08/mle-asymptotic-normality.svg'
  ),
  (
    'stat-ug-102-l44-s16-misspecification',
    'Sandwich covariance showing different score variance and likelihood curvature under misspecification',
    '/academic/stat-ug-102/m08/sandwich-covariance.svg'
  ),
  (
    'stat-ug-102-l45-s05-geometry',
    'Geometric interpretation of Wilks theorem using projection onto the null tangent space',
    '/academic/stat-ug-102/m08/wilks-tangent-geometry.svg'
  ),
  (
    'stat-ug-102-l45-s08-noncentral',
    'Central and noncentral chi-square limits under null and local alternatives',
    '/academic/stat-ug-102/m08/noncentral-chi-square-power.svg'
  ),
  (
    'stat-ug-102-l45-s10-boundary',
    'Regular Wilks geometry contrasted with boundary and other irregular likelihood settings',
    '/academic/stat-ug-102/m08/regular-vs-irregular-wilks.svg'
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
  v_visual_sections integer;
  v_visual_refs integer;
  v_l41 integer;
  v_l42 integer;
  v_l43 integer;
  v_l44 integer;
  v_l45 integer;
begin

  select count(*)
  into v_visual_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08'
    and s.body like '%/academic/stat-ug-102/m08/%';

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m08/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m08/')
  ),0)
  into v_visual_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08';

  select count(*)
  into v_l41
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08'
    and l.lesson_number=41
    and s.body like '%/academic/stat-ug-102/m08/%';

  select count(*)
  into v_l42
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08'
    and l.lesson_number=42
    and s.body like '%/academic/stat-ug-102/m08/%';

  select count(*)
  into v_l43
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08'
    and l.lesson_number=43
    and s.body like '%/academic/stat-ug-102/m08/%';

  select count(*)
  into v_l44
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08'
    and l.lesson_number=44
    and s.body like '%/academic/stat-ug-102/m08/%';

  select count(*)
  into v_l45
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08'
    and l.lesson_number=45
    and s.body like '%/academic/stat-ug-102/m08/%';

  if v_visual_sections <> 15 then
    raise exception
      'M08 expected 15 visual sections, found %',
      v_visual_sections;
  end if;

  if v_visual_refs <> 15 then
    raise exception
      'M08 expected 15 visual references, found %',
      v_visual_refs;
  end if;

  if v_l41 <> 3
     or v_l42 <> 3
     or v_l43 <> 3
     or v_l44 <> 3
     or v_l45 <> 3
  then
    raise exception
      'M08 expected 3 visuals per lesson. L41=%, L42=%, L43=%, L44=%, L45=%',
      v_l41,
      v_l42,
      v_l43,
      v_l44,
      v_l45;
  end if;

end;
$verify$;

commit;
