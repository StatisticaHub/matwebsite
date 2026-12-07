-- ============================================================
-- STAT-UG-102
-- M05 · Confidence Sets & Interval Estimation
-- Mathematical Visual Pack v1
-- 18 mathematical SVG visuals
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
    and m.module_key='M05'
    and s.section_key in (

      'stat-ug-102-l24-s01-orientation',
      'stat-ug-102-l24-s17-coverage-function',
      'stat-ug-102-l24-s12-sample-size',

      'stat-ug-102-l25-s03-inversion',
      'stat-ug-102-l25-s06-exp-gamma',
      'stat-ug-102-l25-s08-uniform-pivot',

      'stat-ug-102-l26-s05-t-construction',
      'stat-ug-102-l26-s09-unknown-cost',
      'stat-ug-102-l26-s11-variance-ci',

      'stat-ug-102-l27-s03-wald-failure',
      'stat-ug-102-l27-s10-rate-ratio',
      'stat-ug-102-l27-s11-linear-contrast',

      'stat-ug-102-l28-s03-duality',
      'stat-ug-102-l28-s08-lr-set',
      'stat-ug-102-l28-s10-profile',

      'stat-ug-102-l29-s04-algorithm',
      'stat-ug-102-l29-s07-basic',
      'stat-ug-102-l29-s17-coverage-sim'
    );

  if v_targets <> 18 then
    raise exception
      'STAT-UG-102 M05 visual preflight expected 18 targets, found %',
      v_targets;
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
  'stat-ug-102-l24-s01-orientation',
  'Repeated-sampling interpretation of confidence intervals',
  '/academic/stat-ug-102/m05/confidence-interval-repeated-sampling.svg'
),

(
  'stat-ug-102-l24-s17-coverage-function',
  'Coverage function across the parameter space',
  '/academic/stat-ug-102/m05/coverage-function.svg'
),

(
  'stat-ug-102-l24-s12-sample-size',
  'Confidence interval width as a function of sample size',
  '/academic/stat-ug-102/m05/confidence-width-sample-size.svg'
),

(
  'stat-ug-102-l25-s03-inversion',
  'Pivotal quantity inversion workflow',
  '/academic/stat-ug-102/m05/pivot-inversion-pipeline.svg'
),

(
  'stat-ug-102-l25-s06-exp-gamma',
  'Exponential rate chi-square pivotal quantity',
  '/academic/stat-ug-102/m05/exponential-rate-pivot.svg'
),

(
  'stat-ug-102-l25-s08-uniform-pivot',
  'Uniform endpoint pivotal quantity',
  '/academic/stat-ug-102/m05/uniform-endpoint-pivot.svg'
),

(
  'stat-ug-102-l26-s05-t-construction',
  'Construction of Student t from Normal and chi-square variables',
  '/academic/stat-ug-102/m05/student-t-construction-m05.svg'
),

(
  'stat-ug-102-l26-s09-unknown-cost',
  'Convergence of Student t critical values toward Normal critical values',
  '/academic/stat-ug-102/m05/t-critical-convergence.svg'
),

(
  'stat-ug-102-l26-s11-variance-ci',
  'Exact chi-square confidence interval for a normal variance',
  '/academic/stat-ug-102/m05/variance-ci-chi-square.svg'
),

(
  'stat-ug-102-l27-s03-wald-failure',
  'Wald versus Wilson interval near a probability boundary',
  '/academic/stat-ug-102/m05/wald-vs-wilson-boundary.svg'
),

(
  'stat-ug-102-l27-s10-rate-ratio',
  'Log-scale confidence interval for a positive rate ratio',
  '/academic/stat-ug-102/m05/log-scale-ratio-ci.svg'
),

(
  'stat-ug-102-l27-s11-linear-contrast',
  'Variance calculation for a linear contrast',
  '/academic/stat-ug-102/m05/linear-contrast-variance.svg'
),

(
  'stat-ug-102-l28-s03-duality',
  'Hypothesis-test inversion into a confidence set',
  '/academic/stat-ug-102/m05/test-inversion-confidence-set.svg'
),

(
  'stat-ug-102-l28-s08-lr-set',
  'Likelihood-ratio confidence set',
  '/academic/stat-ug-102/m05/likelihood-ratio-confidence-set.svg'
),

(
  'stat-ug-102-l28-s10-profile',
  'Profile-likelihood confidence interval geometry',
  '/academic/stat-ug-102/m05/profile-likelihood-confidence.svg'
),

(
  'stat-ug-102-l29-s04-algorithm',
  'Nonparametric bootstrap resampling from the empirical distribution',
  '/academic/stat-ug-102/m05/bootstrap-resampling.svg'
),

(
  'stat-ug-102-l29-s07-basic',
  'Percentile versus basic bootstrap confidence intervals',
  '/academic/stat-ug-102/m05/bootstrap-percentile-vs-basic.svg'
),

(
  'stat-ug-102-l29-s17-coverage-sim',
  'Simulation workflow for empirical confidence interval coverage',
  '/academic/stat-ug-102/m05/coverage-simulation-workflow.svg'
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
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M05'
    and s.body like '%/academic/stat-ug-102/m05/%';

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m05/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m05/')
  ),0)
  into v_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M05';

  if v_sections <> 18 then
    raise exception
      'M05 expected 18 visual sections, found %',
      v_sections;
  end if;

  if v_refs <> 18 then
    raise exception
      'M05 expected 18 visual references, found %',
      v_refs;
  end if;

end;
$verify$;

commit;
