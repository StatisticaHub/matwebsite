-- ============================================================
-- STAT-UG-102
-- M06 · Hypothesis Testing & Power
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
    and m.module_key='M06'
    and s.section_key in (

      'stat-ug-102-l30-s05-test-function',
      'stat-ug-102-l30-s07-critical-region',
      'stat-ug-102-l30-s15-size',

      'stat-ug-102-l31-s06-normal-power',
      'stat-ug-102-l31-s07-power-shift',
      'stat-ug-102-l31-s17-tradeoff',

      'stat-ug-102-l32-s06-binomial-exact',
      'stat-ug-102-l32-s07-randomized',
      'stat-ug-102-l32-s12-conditional',

      'stat-ug-102-l33-s06-uniform-proof',
      'stat-ug-102-l33-s07-discrete',
      'stat-ug-102-l33-s17-alt-distribution',

      'stat-ug-102-l34-s04-paired',
      'stat-ug-102-l34-s07-welch',
      'stat-ug-102-l34-s13-duality',

      'stat-ug-102-l35-s03-estimand',
      'stat-ug-102-l35-s09-size',
      'stat-ug-102-l35-s16-interpretation'
    );

  if v_targets <> 18 then
    raise exception
      'STAT-UG-102 M06 visual preflight expected 18 targets, found %',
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
  'stat-ug-102-l30-s05-test-function',
  'Test function mapping observed data to rejection probability',
  '/academic/stat-ug-102/m06/test-function-map.svg'
),

(
  'stat-ug-102-l30-s07-critical-region',
  'Critical and acceptance regions partitioning the sample space',
  '/academic/stat-ug-102/m06/critical-acceptance-regions.svg'
),

(
  'stat-ug-102-l30-s15-size',
  'Difference between test level and achieved size',
  '/academic/stat-ug-102/m06/test-level-vs-size.svg'
),

(
  'stat-ug-102-l31-s06-normal-power',
  'Power curve for a one-sided normal mean test',
  '/academic/stat-ug-102/m06/one-sided-power-curve.svg'
),

(
  'stat-ug-102-l31-s07-power-shift',
  'Effect of signal, sample size and noise on statistical power',
  '/academic/stat-ug-102/m06/power-signal-noise.svg'
),

(
  'stat-ug-102-l31-s17-tradeoff',
  'Trade-off between Type I and Type II errors',
  '/academic/stat-ug-102/m06/alpha-beta-tradeoff.svg'
),

(
  'stat-ug-102-l32-s06-binomial-exact',
  'Exact binomial critical region',
  '/academic/stat-ug-102/m06/exact-binomial-critical-region.svg'
),

(
  'stat-ug-102-l32-s07-randomized',
  'Randomised exact test at a discrete boundary',
  '/academic/stat-ug-102/m06/randomized-discrete-test.svg'
),

(
  'stat-ug-102-l32-s12-conditional',
  'Conditional exact test eliminating a nuisance parameter',
  '/academic/stat-ug-102/m06/conditional-exact-test.svg'
),

(
  'stat-ug-102-l33-s06-uniform-proof',
  'Uniform distribution of exact continuous-null p-values',
  '/academic/stat-ug-102/m06/uniform-null-pvalues.svg'
),

(
  'stat-ug-102-l33-s07-discrete',
  'Super-uniform distribution of discrete exact p-values',
  '/academic/stat-ug-102/m06/discrete-superuniform-pvalues.svg'
),

(
  'stat-ug-102-l33-s17-alt-distribution',
  'P-value distribution shifting toward zero under alternatives',
  '/academic/stat-ug-102/m06/pvalue-alternative-distribution.svg'
),

(
  'stat-ug-102-l34-s04-paired',
  'Paired t testing through within-pair differences',
  '/academic/stat-ug-102/m06/paired-test-differences.svg'
),

(
  'stat-ug-102-l34-s07-welch',
  'Welch standard error for unequal group variances',
  '/academic/stat-ug-102/m06/welch-standard-error.svg'
),

(
  'stat-ug-102-l34-s13-duality',
  'Duality between a two-sided test and confidence interval',
  '/academic/stat-ug-102/m06/test-confidence-duality.svg'
),

(
  'stat-ug-102-l35-s03-estimand',
  'Testing workflow beginning with the scientific estimand',
  '/academic/stat-ug-102/m06/testing-estimand-workflow.svg'
),

(
  'stat-ug-102-l35-s09-size',
  'Null size control and alternative power as two regions of a test',
  '/academic/stat-ug-102/m06/size-power-two-region.svg'
),

(
  'stat-ug-102-l35-s16-interpretation',
  'Complete end-to-end hypothesis-testing workflow',
  '/academic/stat-ug-102/m06/hypothesis-testing-full-workflow.svg'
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
    and m.module_key='M06'
    and s.body like '%/academic/stat-ug-102/m06/%';

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m06/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m06/')
  ),0)
  into v_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M06';

  if v_sections <> 18 then
    raise exception
      'M06 expected 18 visual sections, found %',
      v_sections;
  end if;

  if v_refs <> 18 then
    raise exception
      'M06 expected 18 visual references, found %',
      v_refs;
  end if;

end;
$verify$;

commit;
