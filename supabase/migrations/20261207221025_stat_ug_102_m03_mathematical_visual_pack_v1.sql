-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M03 · Likelihood, Score & Maximum Likelihood
-- Mathematical Visual Pack v1
--
-- 18 SVG mathematical visuals
-- 3 per lesson
-- ============================================================

begin;

do $preflight$
declare
  v_targets integer;
begin
  select count(*)
  into v_targets
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03'
    and s.section_key in (

      'stat-ug-102-l12-s02-prob-v-lik',
      'stat-ug-102-l12-s03-iid-product',
      'stat-ug-102-l12-s11-uniform',

      'stat-ug-102-l13-s01-orientation',
      'stat-ug-102-l13-s09-quadratic',
      'stat-ug-102-l13-s17-profile',

      'stat-ug-102-l14-s02-argmax',
      'stat-ug-102-l14-s05-bernoulli-boundary',
      'stat-ug-102-l14-s09-normal-joint',

      'stat-ug-102-l15-s01-orientation',
      'stat-ug-102-l15-s10-expected-zero-proof',
      'stat-ug-102-l15-s16-newton',

      'stat-ug-102-l16-s01-orientation',
      'stat-ug-102-l16-s05-identity-proof',
      'stat-ug-102-l16-s11-normal-matrix',

      'stat-ug-102-l17-s05-numeric',
      'stat-ug-102-l17-s12-ridge',
      'stat-ug-102-l17-s18-workflow'
    );

  if v_targets <> 18 then
    raise exception
      'STAT-UG-102 M03 visual preflight expected 18 targets, found %',
      v_targets;
  end if;
end;
$preflight$;

with visual_map(section_key, alt_text, asset_path) as (
  values

  (
    'stat-ug-102-l12-s02-prob-v-lik',
    'Probability versus likelihood',
    '/academic/stat-ug-102/m03/probability-vs-likelihood.svg'
  ),
  (
    'stat-ug-102-l12-s03-iid-product',
    'Independent observations multiply likelihood contributions',
    '/academic/stat-ug-102/m03/iid-likelihood-product.svg'
  ),
  (
    'stat-ug-102-l12-s11-uniform',
    'Uniform likelihood with parameter-dependent support',
    '/academic/stat-ug-102/m03/uniform-support-likelihood.svg'
  ),

  (
    'stat-ug-102-l13-s01-orientation',
    'Likelihood and log-likelihood share the same maximiser',
    '/academic/stat-ug-102/m03/likelihood-loglikelihood-same-max.svg'
  ),
  (
    'stat-ug-102-l13-s09-quadratic',
    'Local quadratic log-likelihood curvature',
    '/academic/stat-ug-102/m03/loglikelihood-curvature.svg'
  ),
  (
    'stat-ug-102-l13-s17-profile',
    'Profile likelihood along a nuisance-parameter ridge',
    '/academic/stat-ug-102/m03/profile-likelihood-ridge.svg'
  ),

  (
    'stat-ug-102-l14-s02-argmax',
    'Maximum-likelihood global argmax workflow',
    '/academic/stat-ug-102/m03/mle-argmax-workflow.svg'
  ),
  (
    'stat-ug-102-l14-s05-bernoulli-boundary',
    'Bernoulli boundary maximum-likelihood estimates',
    '/academic/stat-ug-102/m03/bernoulli-boundary-mle.svg'
  ),
  (
    'stat-ug-102-l14-s09-normal-joint',
    'Joint normal mean and variance likelihood contours',
    '/academic/stat-ug-102/m03/normal-joint-mle-contours.svg'
  ),

  (
    'stat-ug-102-l15-s01-orientation',
    'Score as the slope of log-likelihood',
    '/academic/stat-ug-102/m03/score-as-loglikelihood-slope.svg'
  ),
  (
    'stat-ug-102-l15-s10-expected-zero-proof',
    'Derivation of the zero expected score identity',
    '/academic/stat-ug-102/m03/expected-score-zero.svg'
  ),
  (
    'stat-ug-102-l15-s16-newton',
    'Newton-Raphson score and curvature update',
    '/academic/stat-ug-102/m03/newton-score-curvature-update.svg'
  ),

  (
    'stat-ug-102-l16-s01-orientation',
    'Likelihood curvature and Fisher information',
    '/academic/stat-ug-102/m03/information-curvature.svg'
  ),
  (
    'stat-ug-102-l16-s05-identity-proof',
    'Equivalent Fisher information identities',
    '/academic/stat-ug-102/m03/fisher-information-identity.svg'
  ),
  (
    'stat-ug-102-l16-s11-normal-matrix',
    'Information matrix and local uncertainty ellipse',
    '/academic/stat-ug-102/m03/information-matrix-ellipse.svg'
  ),

  (
    'stat-ug-102-l17-s05-numeric',
    'Numerical likelihood optimisation landscape',
    '/academic/stat-ug-102/m03/numerical-optimization-landscape.svg'
  ),
  (
    'stat-ug-102-l17-s12-ridge',
    'Likelihood ridge caused by non-identifiability',
    '/academic/stat-ug-102/m03/likelihood-ridge-nonidentifiability.svg'
  ),
  (
    'stat-ug-102-l17-s18-workflow',
    'Irregular maximum-likelihood pathologies',
    '/academic/stat-ug-102/m03/mle-irregular-pathologies.svg'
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
begin

  select count(*)
  into v_visual_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03'
    and s.body like '%/academic/stat-ug-102/m03/%';

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m03/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m03/')
  ),0)
  into v_visual_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M03';

  if v_visual_sections <> 18 then
    raise exception
      'M03 expected 18 visual sections, found %',
      v_visual_sections;
  end if;

  if v_visual_refs <> 18 then
    raise exception
      'M03 expected 18 visual references, found %',
      v_visual_refs;
  end if;

end;
$verify$;

commit;
