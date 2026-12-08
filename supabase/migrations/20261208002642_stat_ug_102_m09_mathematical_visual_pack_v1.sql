-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M09 · Decision Theory, Multiplicity & Inferential Synthesis
-- Mathematical Visual Pack v1
--
-- L46-L48
-- 9 mathematical SVG visuals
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
    and m.module_key='M09'
    and s.section_key in (
      'stat-ug-102-l46-s04-risk',
      'stat-ug-102-l46-s08-posterior-loss',
      'stat-ug-102-l46-s13-minimax',
      'stat-ug-102-l47-s04-bonferroni',
      'stat-ug-102-l47-s13-bh',
      'stat-ug-102-l47-s16-dependence',
      'stat-ug-102-l48-s01-orientation',
      'stat-ug-102-l48-s07-assumptions',
      'stat-ug-102-l48-s17-case-study'
    );

  if v_targets <> 9 then
    raise exception
      'STAT-UG-102 M09 visual pack expected 9 target sections, found %',
      v_targets;
  end if;

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m09/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m09/')
  ),0)
  into v_existing_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09';

  if v_existing_refs <> 0 then
    raise exception
      'STAT-UG-102 M09 expected zero existing visual references, found %',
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
    'stat-ug-102-l46-s04-risk',
    'Comparison of decision-rule risk functions across the parameter space',
    '/academic/stat-ug-102/m09/risk-function-comparison.svg'
  ),

  (
    'stat-ug-102-l46-s08-posterior-loss',
    'Posterior expected loss curve showing the Bayes action at its minimum',
    '/academic/stat-ug-102/m09/posterior-expected-loss.svg'
  ),

  (
    'stat-ug-102-l46-s13-minimax',
    'Comparison of maximum risks illustrating the minimax decision criterion',
    '/academic/stat-ug-102/m09/minimax-risk-envelope.svg'
  ),

  (
    'stat-ug-102-l47-s04-bonferroni',
    'Bonferroni family-wise error control derived from the union bound',
    '/academic/stat-ug-102/m09/bonferroni-union-bound.svg'
  ),

  (
    'stat-ug-102-l47-s13-bh',
    'Benjamini-Hochberg step-up procedure comparing ordered p-values with rank-dependent thresholds',
    '/academic/stat-ug-102/m09/benjamini-hochberg-stepup.svg'
  ),

  (
    'stat-ug-102-l47-s16-dependence',
    'Comparison of false-discovery-rate procedures under different dependence structures',
    '/academic/stat-ug-102/m09/dependence-fdr-adjustment.svg'
  ),

  (
    'stat-ug-102-l48-s01-orientation',
    'End-to-end statistical inference chain from scientific question to defensible conclusion',
    '/academic/stat-ug-102/m09/inferential-chain.svg'
  ),

  (
    'stat-ug-102-l48-s07-assumptions',
    'Map linking statistical assumptions to identification, consistency, uncertainty and efficiency',
    '/academic/stat-ug-102/m09/assumption-consequence-map.svg'
  ),

  (
    'stat-ug-102-l48-s17-case-study',
    'Integrated treatment-effect workflow combining design, estimation, uncertainty and sensitivity analysis',
    '/academic/stat-ug-102/m09/treatment-effect-synthesis.svg'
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
where s.section_key=v.section_key
  and s.body not like '%' || v.asset_path || '%';

do $verify$
declare
  v_visual_sections integer;
  v_visual_refs integer;

  v_l46 integer;
  v_l47 integer;
  v_l48 integer;
begin

  select count(*)
  into v_visual_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and s.body like '%/academic/stat-ug-102/m09/%';

  select coalesce(sum(
    (
      length(s.body)
      -
      length(
        replace(
          s.body,
          '/academic/stat-ug-102/m09/',
          ''
        )
      )
    )
    /
    length('/academic/stat-ug-102/m09/')
  ),0)
  into v_visual_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09';

  select count(*)
  into v_l46
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=46
    and s.body like '%/academic/stat-ug-102/m09/%';

  select count(*)
  into v_l47
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=47
    and s.body like '%/academic/stat-ug-102/m09/%';

  select count(*)
  into v_l48
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M09'
    and l.lesson_number=48
    and s.body like '%/academic/stat-ug-102/m09/%';

  if v_visual_sections <> 9 then
    raise exception
      'M09 expected 9 visual sections, found %',
      v_visual_sections;
  end if;

  if v_visual_refs <> 9 then
    raise exception
      'M09 expected 9 visual references, found %',
      v_visual_refs;
  end if;

  if v_l46 <> 3
     or v_l47 <> 3
     or v_l48 <> 3
  then
    raise exception
      'M09 expected 3 visuals per lesson. L46=%, L47=%, L48=%',
      v_l46,
      v_l47,
      v_l48;
  end if;

end;
$verify$;

commit;
