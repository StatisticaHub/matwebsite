-- ============================================================
-- STAT-UG-102 · M01
-- Mathematical visual integration v1
--
-- Links 13 authored SVG visuals into selected scholarly sections.
-- No lifecycle transition.
-- ============================================================

begin;

-- ============================================================
-- L01 · Statistical models
-- ============================================================

update public.academic_lesson_sections
set body = body || $visual$

![Statistical model family and parameter map](/academic/stat-ug-102/m01/model-family-map.svg)
$visual$
where lesson_id='e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid
  and section_key='stat-ug-102-l01-s05-family';


-- ============================================================
-- L02 · Sampling distributions and statistics
-- ============================================================

update public.academic_lesson_sections
set body = body || $visual$

![A sample vector transformed into a statistic](/academic/stat-ug-102/m01/sample-to-statistic.svg)
$visual$
where lesson_id='09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid
  and section_key='stat-ug-102-l02-s03-statistic';


update public.academic_lesson_sections
set body = body || $visual$

![Sampling distribution of the sample mean](/academic/stat-ug-102/m01/sampling-distribution-mean.svg)
$visual$
where lesson_id='09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid
  and section_key='stat-ug-102-l02-s06-mean-moments';


update public.academic_lesson_sections
set body = body || $visual$

![Order statistics and sample extremes](/academic/stat-ug-102/m01/order-statistic-geometry.svg)
$visual$
where lesson_id='09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid
  and section_key='stat-ug-102-l02-s09-order';


-- ============================================================
-- L03 · Estimands and estimators
-- ============================================================

update public.academic_lesson_sections
set body = body || $visual$

![Estimand, estimator and estimate distinction](/academic/stat-ug-102/m01/estimand-estimator-estimate.svg)
$visual$
where lesson_id='ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid
  and section_key='stat-ug-102-l03-s01-orientation';


-- ============================================================
-- L04 · Exact sampling theory
-- ============================================================

update public.academic_lesson_sections
set body = body || $visual$

![Gaussian decomposition into mean and residual components](/academic/stat-ug-102/m01/gaussian-mean-residual.svg)
$visual$
where lesson_id='54cf449f-604c-4223-8b04-85fd2281db87'::uuid
  and section_key='stat-ug-102-l04-s05-decomposition';


update public.academic_lesson_sections
set body = body || $visual$

![Chi-square distribution as squared Gaussian length](/academic/stat-ug-102/m01/chi-square-geometry.svg)
$visual$
where lesson_id='54cf449f-604c-4223-8b04-85fd2281db87'::uuid
  and section_key='stat-ug-102-l04-s08-chi-var';


update public.academic_lesson_sections
set body = body || $visual$

![Construction of Student's t distribution](/academic/stat-ug-102/m01/student-t-construction.svg)
$visual$
where lesson_id='54cf449f-604c-4223-8b04-85fd2281db87'::uuid
  and section_key='stat-ug-102-l04-s10-t-derive';


update public.academic_lesson_sections
set body = body || $visual$

![Exact sampling distribution of the sample proportion](/academic/stat-ug-102/m01/binomial-phat-sampling.svg)
$visual$
where lesson_id='54cf449f-604c-4223-8b04-85fd2281db87'::uuid
  and section_key='stat-ug-102-l04-s12-bernoulli';


-- ============================================================
-- L05 · Loss, risk and procedure comparison
-- ============================================================

update public.academic_lesson_sections
set body = body || $visual$

![Mean squared error decomposition into variance and squared bias](/academic/stat-ug-102/m01/mse-decomposition.svg)
$visual$
where lesson_id='a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid
  and section_key='stat-ug-102-l05-s06-mse';


update public.academic_lesson_sections
set body = body || $visual$

![Risk curves for competing statistical procedures](/academic/stat-ug-102/m01/risk-curves.svg)
$visual$
where lesson_id='a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid
  and section_key='stat-ug-102-l05-s17-risk-curves';


update public.academic_lesson_sections
set body = body || $visual$

![Dominance and crossing risk curves](/academic/stat-ug-102/m01/dominance-crossing-risk.svg)
$visual$
where lesson_id='a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid
  and section_key='stat-ug-102-l05-s09-dominance';


-- ============================================================
-- Forward-link visual: sufficiency
-- ============================================================

update public.academic_lesson_sections
set body = body || $visual$

![Sufficient statistic as information-preserving data reduction](/academic/stat-ug-102/m01/sufficient-statistic-map.svg)
$visual$
where lesson_id='ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid
  and section_key='stat-ug-102-l03-s20-mastery';


-- ============================================================
-- VERIFY
-- ============================================================

do $verify$
declare
  v_visual_refs integer;
  v_missing integer;
begin

  select count(*)
  into v_visual_refs
  from public.academic_lesson_sections s
  where s.lesson_id in (
    'e8ae52b1-1cd2-429a-a271-62d9a6a44066'::uuid,
    '09853411-cdd8-441f-a7af-b1c2002e32a3'::uuid,
    'ef9b8820-9379-4a23-a740-0df1c4f87502'::uuid,
    '54cf449f-604c-4223-8b04-85fd2281db87'::uuid,
    'a608ed1d-e71c-4ef9-8819-a13bd00d71bc'::uuid
  )
  and s.body like '%/academic/stat-ug-102/m01/%';

  if v_visual_refs <> 13 then
    raise exception
      'STAT-UG-102 M01 expected 13 sections with visual references, found %.',
      v_visual_refs;
  end if;

  select count(*)
  into v_missing
  from (
    values
      ('stat-ug-102-l01-s05-family'),
      ('stat-ug-102-l02-s03-statistic'),
      ('stat-ug-102-l02-s06-mean-moments'),
      ('stat-ug-102-l02-s09-order'),
      ('stat-ug-102-l03-s01-orientation'),
      ('stat-ug-102-l04-s05-decomposition'),
      ('stat-ug-102-l04-s08-chi-var'),
      ('stat-ug-102-l04-s10-t-derive'),
      ('stat-ug-102-l04-s12-bernoulli'),
      ('stat-ug-102-l05-s06-mse'),
      ('stat-ug-102-l05-s17-risk-curves'),
      ('stat-ug-102-l05-s09-dominance'),
      ('stat-ug-102-l03-s20-mastery')
  ) as expected(section_key)
  where not exists (
    select 1
    from public.academic_lesson_sections s
    where s.section_key=expected.section_key
      and s.body like '%/academic/stat-ug-102/m01/%'
  );

  if v_missing<>0 then
    raise exception
      'STAT-UG-102 M01 visual integration missing % expected references.',
      v_missing;
  end if;

end;
$verify$;

commit;
