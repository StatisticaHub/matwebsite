-- MAT MEDSTAT-UG-101 Assessment & Question Bank v1
-- 8 existing assessment containers · 76 questions · 76 solutions · 228 solution steps · 228 rubric criteria
begin;


do $identity$
declare
  v_course uuid;
  v_assessments integer;
begin
  select id into v_course
  from public.academic_courses
  where code='MEDSTAT-UG-101';

  if v_course is null then
    raise exception 'MEDSTAT-UG-101 course not found.';
  end if;

  select count(*) into v_assessments
  from public.academic_course_assessments
  where course_id=v_course;

  if v_assessments <> 8 then
    raise exception 'Expected exactly 8 MEDSTAT assessment containers, found %.', v_assessments;
  end if;
end;
$identity$;


update public.academic_course_assessments a
set description='Diagnostic assessment of health-data structure, descriptive reasoning, uncertainty, effect measures, diagnostic accuracy, bias, survival concepts and method selection.',
    updated_at=now()
from public.academic_courses c
where a.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic';


update public.academic_course_assessments a
set description='Structured problems covering health-data measurement, descriptive statistics, probability, Bayes reasoning, probability models, sampling distributions, CLT and simulation.',
    updated_at=now()
from public.academic_courses c
where a.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling';


update public.academic_course_assessments a
set description='Problems covering estimator quality, confidence intervals, paired/independent comparisons, clinical effect measures, categorical/rank methods, power and multiplicity.',
    updated_at=now()
from public.academic_courses c
where a.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing';


update public.academic_course_assessments a
set description='Reproducible R/Python laboratory covering data audit, descriptive tables, confidence intervals, paired analysis, 2×2 effects and executable reporting.',
    updated_at=now()
from public.academic_courses c
where a.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and a.slug='computational-medical-statistics-lab';


update public.academic_course_assessments a
set description='Integrated examination across Modules M01-M05 with calculation, interpretation, method selection, effect estimation and multiplicity.',
    updated_at=now()
from public.academic_courses c
where a.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination';


update public.academic_course_assessments a
set description='Applied case study on risk/rate measures, NNT, diagnostic accuracy, predictive values, likelihood ratios, ROC thresholds and clinical interpretation.',
    updated_at=now()
from public.academic_courses c
where a.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study';


update public.academic_course_assessments a
set description='Comprehensive examination integrating regression, interactions, diagnostics, logistic models, study design, missing data, survival, competing risks and reproducibility.',
    updated_at=now()
from public.academic_courses c
where a.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and a.slug='final-examination';


update public.academic_course_assessments a
set description='Oral defence of foundational and advanced medical-statistical reasoning, assumptions, interpretation, diagnostics and teaching decisions.',
    updated_at=now()
from public.academic_courses c
where a.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva';


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q01',
  'Variable types in a clinical dataset',
  $medqa_diag_01_prompt$
Classify age in years, blood group, disease status, pain score 0–10 and serum sodium as quantitative/categorical and state the most suitable measurement scale.
$medqa_diag_01_prompt$,
  1,
  1,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  1,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q01'
);


update public.academic_questions
set
  title='Variable types in a clinical dataset',
  prompt=$medqa_diag_01_prompt_u$
Classify age in years, blood group, disease status, pain score 0–10 and serum sodium as quantitative/categorical and state the most suitable measurement scale.
$medqa_diag_01_prompt_u$,
  marks=1,
  difficulty=1,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=1,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q01';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Data & measurement',
  true,
  1,
  10
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q01'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q02',
  'Mean versus median with an outlier',
  $medqa_diag_02_prompt$
Hospital stays are 2, 3, 3, 4 and 28 days. Calculate mean and median and identify the better single summary of a typical stay.
$medqa_diag_02_prompt$,
  1,
  1,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  1,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q02'
);


update public.academic_questions
set
  title='Mean versus median with an outlier',
  prompt=$medqa_diag_02_prompt_u$
Hospital stays are 2, 3, 3, 4 and 28 days. Calculate mean and median and identify the better single summary of a typical stay.
$medqa_diag_02_prompt_u$,
  marks=1,
  difficulty=1,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=1,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q02';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Description',
  true,
  1,
  20
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q02'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q03',
  'Risk versus incidence rate',
  $medqa_diag_03_prompt$
Among 500 initially disease-free people, 40 develop infection over one year and total follow-up is 460 person-years. Calculate cumulative risk and incidence rate.
$medqa_diag_03_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  4,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q03'
);


update public.academic_questions
set
  title='Risk versus incidence rate',
  prompt=$medqa_diag_03_prompt_u$
Among 500 initially disease-free people, 40 develop infection over one year and total follow-up is 460 person-years. Calculate cumulative risk and incidence rate.
$medqa_diag_03_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=4,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q03';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Frequency measures',
  true,
  1,
  30
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q03'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q04',
  'Meaning of standard error',
  $medqa_diag_04_prompt$
A sample mean has estimated standard error 2.4 units. Explain what that standard error represents.
$medqa_diag_04_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q04'
);


update public.academic_questions
set
  title='Meaning of standard error',
  prompt=$medqa_diag_04_prompt_u$
A sample mean has estimated standard error 2.4 units. Explain what that standard error represents.
$medqa_diag_04_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q04';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Sampling uncertainty',
  true,
  1,
  40
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q04'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q05',
  'Interpret a 95% confidence interval',
  $medqa_diag_05_prompt$
A treatment effect is −4.0 mmHg with 95% CI [−6.5, −1.5]. Give a correct frequentist interpretation.
$medqa_diag_05_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q05'
);


update public.academic_questions
set
  title='Interpret a 95% confidence interval',
  prompt=$medqa_diag_05_prompt_u$
A treatment effect is −4.0 mmHg with 95% CI [−6.5, −1.5]. Give a correct frequentist interpretation.
$medqa_diag_05_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q05';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Confidence intervals',
  true,
  1,
  50
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q05'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q06',
  'Interpret a p-value',
  $medqa_diag_06_prompt$
A two-sided test of no treatment effect gives p=0.03. Explain what p=0.03 means.
$medqa_diag_06_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q06'
);


update public.academic_questions
set
  title='Interpret a p-value',
  prompt=$medqa_diag_06_prompt_u$
A two-sided test of no treatment effect gives p=0.03. Explain what p=0.03 means.
$medqa_diag_06_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q06';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Hypothesis testing',
  true,
  1,
  60
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q06'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q07',
  'Calculate a risk ratio',
  $medqa_diag_07_prompt$
Adverse events occur in 18/300 treated patients and 30/300 controls. Calculate the treatment-versus-control risk ratio.
$medqa_diag_07_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q07'
);


update public.academic_questions
set
  title='Calculate a risk ratio',
  prompt=$medqa_diag_07_prompt_u$
Adverse events occur in 18/300 treated patients and 30/300 controls. Calculate the treatment-versus-control risk ratio.
$medqa_diag_07_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q07';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Clinical effects',
  true,
  1,
  70
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q07'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q08',
  'Sensitivity and specificity',
  $medqa_diag_08_prompt$
Among 100 diseased patients, 85 test positive. Among 200 non-diseased patients, 160 test negative. Calculate sensitivity and specificity.
$medqa_diag_08_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q08'
);


update public.academic_questions
set
  title='Sensitivity and specificity',
  prompt=$medqa_diag_08_prompt_u$
Among 100 diseased patients, 85 test positive. Among 200 non-diseased patients, 160 test negative. Calculate sensitivity and specificity.
$medqa_diag_08_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q08';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Diagnostic accuracy',
  true,
  1,
  80
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q08'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q09',
  'Recognising confounding',
  $medqa_diag_09_prompt$
Older patients are more likely to receive treatment A and are also at higher mortality risk. Explain why age can confound the crude treatment–mortality association.
$medqa_diag_09_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q09'
);


update public.academic_questions
set
  title='Recognising confounding',
  prompt=$medqa_diag_09_prompt_u$
Older patients are more likely to receive treatment A and are also at higher mortality risk. Explain why age can confound the crude treatment–mortality association.
$medqa_diag_09_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q09';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Bias',
  true,
  1,
  90
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q09'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q10',
  'Correlation is not causation',
  $medqa_diag_10_prompt$
A biomarker has Pearson correlation r=0.72 with disease severity. State what can and cannot be concluded.
$medqa_diag_10_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q10'
);


update public.academic_questions
set
  title='Correlation is not causation',
  prompt=$medqa_diag_10_prompt_u$
A biomarker has Pearson correlation r=0.72 with disease severity. State what can and cannot be concluded.
$medqa_diag_10_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q10';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Association',
  true,
  1,
  100
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q10'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q11',
  'Right censoring',
  $medqa_diag_11_prompt$
A participant is event-free at 24 months and then lost to follow-up. How should this be represented in standard right-censored survival data?
$medqa_diag_11_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  3,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q11'
);


update public.academic_questions
set
  title='Right censoring',
  prompt=$medqa_diag_11_prompt_u$
A participant is event-free at 24 months and then lost to follow-up. How should this be represented in standard right-censored survival data?
$medqa_diag_11_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=3,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q11';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Survival',
  true,
  1,
  110
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q11'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-diag-q12',
  'Choose model families',
  $medqa_diag_12_prompt$
Choose the natural primary model family for (i) systolic BP, (ii) 30-day death yes/no, (iii) number of admissions during fixed follow-up, and (iv) time to relapse with censoring.
$medqa_diag_12_prompt$,
  1,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  4,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-diag-q12'
);


update public.academic_questions
set
  title='Choose model families',
  prompt=$medqa_diag_12_prompt_u$
Choose the natural primary model family for (i) systolic BP, (ii) 30-day death yes/no, (iii) number of admissions during fixed follow-up, and (iv) time to relapse with censoring.
$medqa_diag_12_prompt_u$,
  marks=1,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=4,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-diag-q12';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Method selection',
  true,
  1,
  120
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-diag-q12'
where c.code='MEDSTAT-UG-101'
  and a.slug='medical-statistics-foundations-diagnostic'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q01',
  'Clinical variable audit',
  $medqa_ps1_01_prompt$
A trial records age, sex, treatment arm, baseline CRP, 6-month CRP, hospital site and dropout indicator. Classify variables, identify the experimental unit and give two pre-analysis validation checks.
$medqa_ps1_01_prompt$,
  5,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  12,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q01'
);


update public.academic_questions
set
  title='Clinical variable audit',
  prompt=$medqa_ps1_01_prompt_u$
A trial records age, sex, treatment arm, baseline CRP, 6-month CRP, hospital site and dropout indicator. Classify variables, identify the experimental unit and give two pre-analysis validation checks.
$medqa_ps1_01_prompt_u$,
  marks=5,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=12,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q01';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Health data',
  true,
  5,
  10
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q01'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q02',
  'Descriptive statistics from heart rates',
  $medqa_ps1_02_prompt$
Heart rates are 62, 68, 70, 70, 75, 85. Calculate mean, median, sample variance and sample SD, then comment briefly on shape.
$medqa_ps1_02_prompt$,
  5,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  15,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q02'
);


update public.academic_questions
set
  title='Descriptive statistics from heart rates',
  prompt=$medqa_ps1_02_prompt_u$
Heart rates are 62, 68, 70, 70, 75, 85. Calculate mean, median, sample variance and sample SD, then comment briefly on shape.
$medqa_ps1_02_prompt_u$,
  marks=5,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=15,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q02';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Description',
  true,
  5,
  20
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q02'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q03',
  'Z-score and percentile',
  $medqa_ps1_03_prompt$
A biomarker has population mean 50 and SD 8. A patient has value 66. Calculate the z-score, estimate the Normal percentile and explain why a large z-score is not automatically clinical abnormality.
$medqa_ps1_03_prompt$,
  6,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  15,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q03'
);


update public.academic_questions
set
  title='Z-score and percentile',
  prompt=$medqa_ps1_03_prompt_u$
A biomarker has population mean 50 and SD 8. A patient has value 66. Calculate the z-score, estimate the Normal percentile and explain why a large z-score is not automatically clinical abnormality.
$medqa_ps1_03_prompt_u$,
  marks=6,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=15,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q03';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Standardisation',
  true,
  6,
  30
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q03'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q04',
  'Bayes theorem in screening',
  $medqa_ps1_04_prompt$
Disease prevalence is 5%; sensitivity 90%; specificity 92%. Calculate PPV.
$medqa_ps1_04_prompt$,
  6,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q04'
);


update public.academic_questions
set
  title='Bayes theorem in screening',
  prompt=$medqa_ps1_04_prompt_u$
Disease prevalence is 5%; sensitivity 90%; specificity 92%. Calculate PPV.
$medqa_ps1_04_prompt_u$,
  marks=6,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q04';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Probability',
  true,
  6,
  40
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q04'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q05',
  'Adverse-event counts',
  $medqa_ps1_05_prompt$
Each patient independently has adverse-event probability 0.08. For 20 patients, state the distribution of X, find P(X=0), E[X] and Var(X).
$medqa_ps1_05_prompt$,
  6,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  15,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q05'
);


update public.academic_questions
set
  title='Adverse-event counts',
  prompt=$medqa_ps1_05_prompt_u$
Each patient independently has adverse-event probability 0.08. For 20 patients, state the distribution of X, find P(X=0), E[X] and Var(X).
$medqa_ps1_05_prompt_u$,
  marks=6,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=15,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q05';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Binomial',
  true,
  6,
  50
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q05'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q06',
  'Person-time event rate',
  $medqa_ps1_06_prompt$
A clinic observes 12 infections in 240 person-months. Calculate the rate per 100 person-months and the expected count in 60 person-months under a constant-rate Poisson model. Give one failure mode.
$medqa_ps1_06_prompt$,
  6,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  15,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q06'
);


update public.academic_questions
set
  title='Person-time event rate',
  prompt=$medqa_ps1_06_prompt_u$
A clinic observes 12 infections in 240 person-months. Calculate the rate per 100 person-months and the expected count in 60 person-months under a constant-rate Poisson model. Give one failure mode.
$medqa_ps1_06_prompt_u$,
  marks=6,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=15,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q06';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Poisson',
  true,
  6,
  60
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q06'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q07',
  'Normal reference probability',
  $medqa_ps1_07_prompt$
Haemoglobin is approximately Normal with mean 145 g/L and SD 15. Find P(Hb<115) and the central 95% population reference interval using ±1.96 SD.
$medqa_ps1_07_prompt$,
  6,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  15,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q07'
);


update public.academic_questions
set
  title='Normal reference probability',
  prompt=$medqa_ps1_07_prompt_u$
Haemoglobin is approximately Normal with mean 145 g/L and SD 15. Find P(Hb<115) and the central 95% population reference interval using ±1.96 SD.
$medqa_ps1_07_prompt_u$,
  marks=6,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=15,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q07';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Normal',
  true,
  6,
  70
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q07'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q08',
  'Sampling distribution of a mean',
  $medqa_ps1_08_prompt$
Population mean systolic BP is 130 with SD 18. For n=81, find E[Xbar], SE(Xbar) and approximate P(Xbar>134).
$medqa_ps1_08_prompt$,
  6,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q08'
);


update public.academic_questions
set
  title='Sampling distribution of a mean',
  prompt=$medqa_ps1_08_prompt_u$
Population mean systolic BP is 130 with SD 18. For n=81, find E[Xbar], SE(Xbar) and approximate P(Xbar>134).
$medqa_ps1_08_prompt_u$,
  marks=6,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q08';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Sampling',
  true,
  6,
  80
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q08'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q09',
  'CLT with skewed hospital cost',
  $medqa_ps1_09_prompt$
Hospital cost has mean £2,000 and SD £1,200 and is strongly right-skewed. For n=100, approximate the distribution of Xbar and P(Xbar>£2,240). Explain what CLT does not imply.
$medqa_ps1_09_prompt$,
  7,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  20,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q09'
);


update public.academic_questions
set
  title='CLT with skewed hospital cost',
  prompt=$medqa_ps1_09_prompt_u$
Hospital cost has mean £2,000 and SD £1,200 and is strongly right-skewed. For n=100, approximate the distribution of Xbar and P(Xbar>£2,240). Explain what CLT does not imply.
$medqa_ps1_09_prompt_u$,
  marks=7,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=20,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q09';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'CLT',
  true,
  7,
  90
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q09'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps1-q10',
  'Monte Carlo verification',
  $medqa_ps1_10_prompt$
Design R/Python simulation to verify P(X≥2) for X~Binomial(10,0.1). Give the exact probability and explain how Monte Carlo SE changes with simulations B.
$medqa_ps1_10_prompt$,
  7,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  20,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps1-q10'
);


update public.academic_questions
set
  title='Monte Carlo verification',
  prompt=$medqa_ps1_10_prompt_u$
Design R/Python simulation to verify P(X≥2) for X~Binomial(10,0.1). Give the exact probability and explain how Monte Carlo SE changes with simulations B.
$medqa_ps1_10_prompt_u$,
  marks=7,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=20,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps1-q10';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Simulation',
  true,
  7,
  100
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps1-q10'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-1-data-description-sampling'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q01',
  'Bias, variance and MSE',
  $medqa_ps2_01_prompt$
Estimator A has bias 1 and variance 4. Estimator B is unbiased with variance 5. Calculate both MSEs and compare.
$medqa_ps2_01_prompt$,
  6,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  15,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q01'
);


update public.academic_questions
set
  title='Bias, variance and MSE',
  prompt=$medqa_ps2_01_prompt_u$
Estimator A has bias 1 and variance 4. Estimator B is unbiased with variance 5. Calculate both MSEs and compare.
$medqa_ps2_01_prompt_u$,
  marks=6,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=15,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q01';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Estimation',
  true,
  6,
  10
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q01'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q02',
  'One-sample t interval',
  $medqa_ps2_02_prompt$
n=25, sample mean LDL reduction=12 mg/dL, SD=10. Using t24=2.064, construct a 95% CI.
$medqa_ps2_02_prompt$,
  6,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  15,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q02'
);


update public.academic_questions
set
  title='One-sample t interval',
  prompt=$medqa_ps2_02_prompt_u$
n=25, sample mean LDL reduction=12 mg/dL, SD=10. Using t24=2.064, construct a 95% CI.
$medqa_ps2_02_prompt_u$,
  marks=6,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=15,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q02';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Confidence intervals',
  true,
  6,
  20
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q02'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q03',
  'Wald CI and Wilson motivation',
  $medqa_ps2_03_prompt$
Among 200 patients, 36 experience an event. Estimate the risk, calculate the simple Wald 95% CI and state why Wilson is often preferred.
$medqa_ps2_03_prompt$,
  6,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q03'
);


update public.academic_questions
set
  title='Wald CI and Wilson motivation',
  prompt=$medqa_ps2_03_prompt_u$
Among 200 patients, 36 experience an event. Estimate the risk, calculate the simple Wald 95% CI and state why Wilson is often preferred.
$medqa_ps2_03_prompt_u$,
  marks=6,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q03';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Proportions',
  true,
  6,
  30
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q03'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q04',
  'Welch mean-difference interval',
  $medqa_ps2_04_prompt$
Group A: n=40, mean=118, SD=16. Group B: n=35, mean=126, SD=20. Estimate A−B, Welch SE and approximate 95% CI using 1.96.
$medqa_ps2_04_prompt$,
  6,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q04'
);


update public.academic_questions
set
  title='Welch mean-difference interval',
  prompt=$medqa_ps2_04_prompt_u$
Group A: n=40, mean=118, SD=16. Group B: n=35, mean=126, SD=20. Estimate A−B, Welch SE and approximate 95% CI using 1.96.
$medqa_ps2_04_prompt_u$,
  marks=6,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q04';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Two means',
  true,
  6,
  40
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q04'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q05',
  'Paired confidence interval',
  $medqa_ps2_05_prompt$
Ten patients have post−pre differences with mean −5 and SD 6. Using t9=2.262, construct a 95% CI and explain why independent analysis is wrong.
$medqa_ps2_05_prompt$,
  7,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q05'
);


update public.academic_questions
set
  title='Paired confidence interval',
  prompt=$medqa_ps2_05_prompt_u$
Ten patients have post−pre differences with mean −5 and SD 6. Using t9=2.262, construct a 95% CI and explain why independent analysis is wrong.
$medqa_ps2_05_prompt_u$,
  marks=7,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q05';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Paired',
  true,
  7,
  50
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q05'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q06',
  'RD, RR, RRR and NNT',
  $medqa_ps2_06_prompt$
Outcome occurs in 24/300 treated and 45/300 controls. Calculate RD, RR, relative risk reduction and point-estimate NNT.
$medqa_ps2_06_prompt$,
  7,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  20,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q06'
);


update public.academic_questions
set
  title='RD, RR, RRR and NNT',
  prompt=$medqa_ps2_06_prompt_u$
Outcome occurs in 24/300 treated and 45/300 controls. Calculate RD, RR, relative risk reduction and point-estimate NNT.
$medqa_ps2_06_prompt_u$,
  marks=7,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=20,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q06';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Effect measures',
  true,
  7,
  60
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q06'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q07',
  'CI–test duality',
  $medqa_ps2_07_prompt$
Adjusted mean difference=3.2 with 95% CI [0.6,5.8]. What does this imply for a two-sided 5% test of H0: difference=0, and does it establish clinical importance?
$medqa_ps2_07_prompt$,
  7,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  16,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q07'
);


update public.academic_questions
set
  title='CI–test duality',
  prompt=$medqa_ps2_07_prompt_u$
Adjusted mean difference=3.2 with 95% CI [0.6,5.8]. What does this imply for a two-sided 5% test of H0: difference=0, and does it establish clinical importance?
$medqa_ps2_07_prompt_u$,
  marks=7,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=16,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q07';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Testing',
  true,
  7,
  70
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q07'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q08',
  'Chi-square versus Fisher exact',
  $medqa_ps2_08_prompt$
A 2×2 table has expected counts 1.8, 8.2, 4.2 and 19.8. Explain why Pearson chi-square may be questionable, name an exact alternative and state effect measures to report.
$medqa_ps2_08_prompt$,
  7,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  16,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q08'
);


update public.academic_questions
set
  title='Chi-square versus Fisher exact',
  prompt=$medqa_ps2_08_prompt_u$
A 2×2 table has expected counts 1.8, 8.2, 4.2 and 19.8. Explain why Pearson chi-square may be questionable, name an exact alternative and state effect measures to report.
$medqa_ps2_08_prompt_u$,
  marks=7,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=16,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q08';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Categorical',
  true,
  7,
  80
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q08'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q09',
  'Mann–Whitney interpretation',
  $medqa_ps2_09_prompt$
Two independent groups have severely skewed biomarker values. Explain what Mann–Whitney broadly tests and why it is not generally a pure median test.
$medqa_ps2_09_prompt$,
  9,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  22,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q09'
);


update public.academic_questions
set
  title='Mann–Whitney interpretation',
  prompt=$medqa_ps2_09_prompt_u$
Two independent groups have severely skewed biomarker values. Explain what Mann–Whitney broadly tests and why it is not generally a pure median test.
$medqa_ps2_09_prompt_u$,
  marks=9,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=22,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q09';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Nonparametric',
  true,
  9,
  90
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q09'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-ps2-q10',
  'Holm correction and power',
  $medqa_ps2_10_prompt$
Ordered p-values are 0.006, 0.018, 0.031, 0.20 for four outcomes. Apply Holm at alpha=0.05 and explain why observed post-hoc power adds little.
$medqa_ps2_10_prompt$,
  9,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  25,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-ps2-q10'
);


update public.academic_questions
set
  title='Holm correction and power',
  prompt=$medqa_ps2_10_prompt_u$
Ordered p-values are 0.006, 0.018, 0.031, 0.20 for four outcomes. Apply Holm at alpha=0.05 and explain why observed post-hoc power adds little.
$medqa_ps2_10_prompt_u$,
  marks=9,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=25,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-ps2-q10';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Power & multiplicity',
  true,
  9,
  100
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-ps2-q10'
where c.code='MEDSTAT-UG-101'
  and a.slug='problem-set-2-estimation-testing'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-lab-q01',
  'Reproducible import and validation',
  $medqa_lab_01_prompt$
Write R or Python code to import a biomedical CSV, check duplicate patient IDs, summarise missingness, verify age is 0–110, and create a clean derived dataset without editing raw data.
$medqa_lab_01_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  25,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-lab-q01'
);


update public.academic_questions
set
  title='Reproducible import and validation',
  prompt=$medqa_lab_01_prompt_u$
Write R or Python code to import a biomedical CSV, check duplicate patient IDs, summarise missingness, verify age is 0–110, and create a clean derived dataset without editing raw data.
$medqa_lab_01_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=25,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-lab-q01';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Data audit',
  true,
  8,
  10
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-lab-q01'
where c.code='MEDSTAT-UG-101'
  and a.slug='computational-medical-statistics-lab'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-lab-q02',
  'Programmatic descriptive table',
  $medqa_lab_02_prompt$
Generate by-treatment summaries of age, BMI and a binary outcome including n, missing n, suitable continuous summaries and outcome count/percentage. State two QA checks.
$medqa_lab_02_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  25,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-lab-q02'
);


update public.academic_questions
set
  title='Programmatic descriptive table',
  prompt=$medqa_lab_02_prompt_u$
Generate by-treatment summaries of age, BMI and a binary outcome including n, missing n, suitable continuous summaries and outcome count/percentage. State two QA checks.
$medqa_lab_02_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=25,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-lab-q02';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Description',
  true,
  8,
  20
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-lab-q02'
where c.code='MEDSTAT-UG-101'
  and a.slug='computational-medical-statistics-lab'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-lab-q03',
  'CI and hypothesis-test code',
  $medqa_lab_03_prompt$
Write code to estimate a population mean with 95% CI and test H0: mean=50. Return estimate, SE, CI, test statistic and p-value, then interpret them correctly.
$medqa_lab_03_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  25,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-lab-q03'
);


update public.academic_questions
set
  title='CI and hypothesis-test code',
  prompt=$medqa_lab_03_prompt_u$
Write code to estimate a population mean with 95% CI and test H0: mean=50. Return estimate, SE, CI, test statistic and p-value, then interpret them correctly.
$medqa_lab_03_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=25,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-lab-q03';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Estimation',
  true,
  8,
  30
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-lab-q03'
where c.code='MEDSTAT-UG-101'
  and a.slug='computational-medical-statistics-lab'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-lab-q04',
  'Paired pre/post workflow',
  $medqa_lab_04_prompt$
Using ID, pre-score and post-score, write code for a paired comparison, visualise within-person change and explain how you would detect mispairing.
$medqa_lab_04_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  25,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-lab-q04'
);


update public.academic_questions
set
  title='Paired pre/post workflow',
  prompt=$medqa_lab_04_prompt_u$
Using ID, pre-score and post-score, write code for a paired comparison, visualise within-person change and explain how you would detect mispairing.
$medqa_lab_04_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=25,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-lab-q04';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Paired analysis',
  true,
  8,
  40
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-lab-q04'
where c.code='MEDSTAT-UG-101'
  and a.slug='computational-medical-statistics-lab'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-lab-q05',
  '2×2 effect measures and exact test',
  $medqa_lab_05_prompt$
Write code that creates a treatment-by-outcome 2×2 table, computes risks, RD, RR and OR, checks expected counts and uses Fisher exact when appropriate.
$medqa_lab_05_prompt$,
  9,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  30,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-lab-q05'
);


update public.academic_questions
set
  title='2×2 effect measures and exact test',
  prompt=$medqa_lab_05_prompt_u$
Write code that creates a treatment-by-outcome 2×2 table, computes risks, RD, RR and OR, checks expected counts and uses Fisher exact when appropriate.
$medqa_lab_05_prompt_u$,
  marks=9,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=30,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-lab-q05';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Categorical',
  true,
  9,
  50
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-lab-q05'
where c.code='MEDSTAT-UG-101'
  and a.slug='computational-medical-statistics-lab'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-lab-q06',
  'Executable analysis report',
  $medqa_lab_06_prompt$
Create a minimal Quarto/R Markdown/notebook-style report that imports raw data, validates it, generates one table and one figure, records package versions and rebuilds from a clean session.
$medqa_lab_06_prompt$,
  9,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  50,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-lab-q06'
);


update public.academic_questions
set
  title='Executable analysis report',
  prompt=$medqa_lab_06_prompt_u$
Create a minimal Quarto/R Markdown/notebook-style report that imports raw data, validates it, generates one table and one figure, records package versions and rebuilds from a clean session.
$medqa_lab_06_prompt_u$,
  marks=9,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=50,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-lab-q06';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Reproducibility',
  true,
  9,
  60
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-lab-q06'
where c.code='MEDSTAT-UG-101'
  and a.slug='computational-medical-statistics-lab'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q01',
  'Measurement and clustering',
  $medqa_mid_01_prompt$
A multicentre cohort records age, treatment, hospital, repeated CRP and 30-day death. Identify the unit, variable roles and two consequences of ignoring repeated/centre dependence.
$medqa_mid_01_prompt$,
  6,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  8,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q01'
);


update public.academic_questions
set
  title='Measurement and clustering',
  prompt=$medqa_mid_01_prompt_u$
A multicentre cohort records age, treatment, hospital, repeated CRP and 30-day death. Identify the unit, variable roles and two consequences of ignoring repeated/centre dependence.
$medqa_mid_01_prompt_u$,
  marks=6,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=8,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q01';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Data',
  true,
  6,
  10
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q01'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q02',
  'Skewed length of stay',
  $medqa_mid_02_prompt$
Length of stay has mean 9.8, median 5, IQR 3–8 and maximum 94. Interpret the distribution and propose a descriptive strategy.
$medqa_mid_02_prompt$,
  6,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  7,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q02'
);


update public.academic_questions
set
  title='Skewed length of stay',
  prompt=$medqa_mid_02_prompt_u$
Length of stay has mean 9.8, median 5, IQR 3–8 and maximum 94. Interpret the distribution and propose a descriptive strategy.
$medqa_mid_02_prompt_u$,
  marks=6,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=7,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q02';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Description',
  true,
  6,
  20
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q02'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q03',
  'Diagnostic Bayes update',
  $medqa_mid_03_prompt$
Prevalence=2%, sensitivity=95%, specificity=90%. Calculate PPV using a 10,000-person population.
$medqa_mid_03_prompt$,
  7,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  10,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q03'
);


update public.academic_questions
set
  title='Diagnostic Bayes update',
  prompt=$medqa_mid_03_prompt_u$
Prevalence=2%, sensitivity=95%, specificity=90%. Calculate PPV using a 10,000-person population.
$medqa_mid_03_prompt_u$,
  marks=7,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=10,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q03';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Probability',
  true,
  7,
  30
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q03'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q04',
  'Sampling mean probability',
  $medqa_mid_04_prompt$
Population SD=24. For n=64, find SE(Xbar). If mu=100, approximate P(94<Xbar<106).
$medqa_mid_04_prompt$,
  7,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  8,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q04'
);


update public.academic_questions
set
  title='Sampling mean probability',
  prompt=$medqa_mid_04_prompt_u$
Population SD=24. For n=64, find SE(Xbar). If mu=100, approximate P(94<Xbar<106).
$medqa_mid_04_prompt_u$,
  marks=7,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=8,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q04';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Sampling',
  true,
  7,
  40
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q04'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q05',
  'One-sample t interval',
  $medqa_mid_05_prompt$
n=16, mean=42, SD=8. Using t15=2.131, calculate the 95% CI.
$medqa_mid_05_prompt$,
  8,
  2,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  8,
  2,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q05'
);


update public.academic_questions
set
  title='One-sample t interval',
  prompt=$medqa_mid_05_prompt_u$
n=16, mean=42, SD=8. Using t15=2.131, calculate the 95% CI.
$medqa_mid_05_prompt_u$,
  marks=8,
  difficulty=2,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=8,
  rigor_level=2,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q05';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'CI',
  true,
  8,
  50
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q05'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q06',
  'Welch interval',
  $medqa_mid_06_prompt$
Group 1: n=50 mean=10 SD=5. Group 2: n=30 mean=13 SD=9. Estimate mean difference 1−2, Welch SE and approximate 95% CI using 1.96.
$medqa_mid_06_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  10,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q06'
);


update public.academic_questions
set
  title='Welch interval',
  prompt=$medqa_mid_06_prompt_u$
Group 1: n=50 mean=10 SD=5. Group 2: n=30 mean=13 SD=9. Estimate mean difference 1−2, Welch SE and approximate 95% CI using 1.96.
$medqa_mid_06_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=10,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q06';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Two groups',
  true,
  8,
  60
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q06'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q07',
  'Paired t statistic',
  $medqa_mid_07_prompt$
Mean within-person difference=−2.4, SD of differences=4.0, n=25. Test H0: mean difference=0.
$medqa_mid_07_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  10,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q07'
);


update public.academic_questions
set
  title='Paired t statistic',
  prompt=$medqa_mid_07_prompt_u$
Mean within-person difference=−2.4, SD of differences=4.0, n=25. Test H0: mean difference=0.
$medqa_mid_07_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=10,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q07';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Paired',
  true,
  8,
  70
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q07'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q08',
  'Treatment effect measures',
  $medqa_mid_08_prompt$
Treatment: 12/150 events. Control: 24/150. Calculate RD, RR and OR.
$medqa_mid_08_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  12,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q08'
);


update public.academic_questions
set
  title='Treatment effect measures',
  prompt=$medqa_mid_08_prompt_u$
Treatment: 12/150 events. Control: 24/150. Calculate RD, RR and OR.
$medqa_mid_08_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=12,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q08';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Categorical',
  true,
  8,
  80
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q08'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q09',
  'Borderline significance',
  $medqa_mid_09_prompt$
A two-sided test gives p=0.048 and 95% CI [0.01,4.20]. Explain what can be concluded and why 'borderline significant' is poor language.
$medqa_mid_09_prompt$,
  9,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  10,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q09'
);


update public.academic_questions
set
  title='Borderline significance',
  prompt=$medqa_mid_09_prompt_u$
A two-sided test gives p=0.048 and 95% CI [0.01,4.20]. Explain what can be concluded and why 'borderline significant' is poor language.
$medqa_mid_09_prompt_u$,
  marks=9,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=10,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q09';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Testing',
  true,
  9,
  90
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q09'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q10',
  'Rank-based comparison',
  $medqa_mid_10_prompt$
Two independent groups show severe skew and extreme outliers. State when Mann–Whitney is reasonable and what it does not automatically test.
$medqa_mid_10_prompt$,
  9,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  8,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q10'
);


update public.academic_questions
set
  title='Rank-based comparison',
  prompt=$medqa_mid_10_prompt_u$
Two independent groups show severe skew and extreme outliers. State when Mann–Whitney is reasonable and what it does not automatically test.
$medqa_mid_10_prompt_u$,
  marks=9,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=8,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q10';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Ranks',
  true,
  9,
  100
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q10'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q11',
  'Determinants of power',
  $medqa_mid_11_prompt$
Explain four determinants of power for comparing two means and distinguish power from clinical importance.
$medqa_mid_11_prompt$,
  12,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  14,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q11'
);


update public.academic_questions
set
  title='Determinants of power',
  prompt=$medqa_mid_11_prompt_u$
Explain four determinants of power for comparing two means and distinguish power from clinical importance.
$medqa_mid_11_prompt_u$,
  marks=12,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=14,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q11';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Power',
  true,
  12,
  110
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q11'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-mid-q12',
  'Holm procedure',
  $medqa_mid_12_prompt$
Ordered p-values are 0.004, 0.012, 0.021, 0.041, 0.20. Apply Holm at alpha=0.05.
$medqa_mid_12_prompt$,
  12,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  14,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-mid-q12'
);


update public.academic_questions
set
  title='Holm procedure',
  prompt=$medqa_mid_12_prompt_u$
Ordered p-values are 0.004, 0.012, 0.021, 0.041, 0.20. Apply Holm at alpha=0.05.
$medqa_mid_12_prompt_u$,
  marks=12,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=14,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-mid-q12';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Multiplicity',
  true,
  12,
  120
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-mid-q12'
where c.code='MEDSTAT-UG-101'
  and a.slug='midterm-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-case-q01',
  'Absolute and relative treatment effects',
  $medqa_case_01_prompt$
A 2-year event occurs in 48/400 controls and 30/400 treated. Calculate control risk, treatment risk, RD, RR, RRR and point-estimate NNT.
$medqa_case_01_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-case-q01'
);


update public.academic_questions
set
  title='Absolute and relative treatment effects',
  prompt=$medqa_case_01_prompt_u$
A 2-year event occurs in 48/400 controls and 30/400 treated. Calculate control risk, treatment risk, RD, RR, RRR and point-estimate NNT.
$medqa_case_01_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-case-q01';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Risk',
  true,
  8,
  10
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-case-q01'
where c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-case-q02',
  'Incidence-rate ratio',
  $medqa_case_02_prompt$
Group A has 25 events/500 person-years; group B 18/600 person-years. Calculate both rates per 100 person-years and IRR A/B.
$medqa_case_02_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  14,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-case-q02'
);


update public.academic_questions
set
  title='Incidence-rate ratio',
  prompt=$medqa_case_02_prompt_u$
Group A has 25 events/500 person-years; group B 18/600 person-years. Calculate both rates per 100 person-years and IRR A/B.
$medqa_case_02_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=14,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-case-q02';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Rates',
  true,
  8,
  20
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-case-q02'
where c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-case-q03',
  'NNT when RD CI crosses zero',
  $medqa_case_03_prompt$
RD treated−control=−0.04 with 95% CI [−0.09,0.01]. Explain why a single NNT=25 is incomplete.
$medqa_case_03_prompt$,
  8,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  16,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-case-q03'
);


update public.academic_questions
set
  title='NNT when RD CI crosses zero',
  prompt=$medqa_case_03_prompt_u$
RD treated−control=−0.04 with 95% CI [−0.09,0.01]. Explain why a single NNT=25 is incomplete.
$medqa_case_03_prompt_u$,
  marks=8,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=16,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-case-q03';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'NNT',
  true,
  8,
  30
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-case-q03'
where c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-case-q04',
  'Sensitivity, specificity, PPV and NPV',
  $medqa_case_04_prompt$
In 1,000 people, 100 have disease. Of these, 90 test positive. Among 900 without disease, 180 test positive. Calculate sensitivity, specificity, PPV and NPV.
$medqa_case_04_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-case-q04'
);


update public.academic_questions
set
  title='Sensitivity, specificity, PPV and NPV',
  prompt=$medqa_case_04_prompt_u$
In 1,000 people, 100 have disease. Of these, 90 test positive. Among 900 without disease, 180 test positive. Calculate sensitivity, specificity, PPV and NPV.
$medqa_case_04_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-case-q04';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Diagnostic table',
  true,
  8,
  40
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-case-q04'
where c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-case-q05',
  'Predictive value at low prevalence',
  $medqa_case_05_prompt$
Sensitivity=90% and specificity=80%, but prevalence is 1%. Using 10,000 people calculate PPV.
$medqa_case_05_prompt$,
  8,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-case-q05'
);


update public.academic_questions
set
  title='Predictive value at low prevalence',
  prompt=$medqa_case_05_prompt_u$
Sensitivity=90% and specificity=80%, but prevalence is 1%. Using 10,000 people calculate PPV.
$medqa_case_05_prompt_u$,
  marks=8,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-case-q05';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Prevalence',
  true,
  8,
  50
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-case-q05'
where c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-case-q06',
  'Bayes update using LR',
  $medqa_case_06_prompt$
Sensitivity=0.90 and specificity=0.80. Calculate LR+, LR− and post-test probability after a positive test when pre-test probability=10%.
$medqa_case_06_prompt$,
  10,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  22,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-case-q06'
);


update public.academic_questions
set
  title='Bayes update using LR',
  prompt=$medqa_case_06_prompt_u$
Sensitivity=0.90 and specificity=0.80. Calculate LR+, LR− and post-test probability after a positive test when pre-test probability=10%.
$medqa_case_06_prompt_u$,
  marks=10,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=22,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-case-q06';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Likelihood ratios',
  true,
  10,
  60
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-case-q06'
where c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-case-q07',
  'Threshold comparison',
  $medqa_case_07_prompt$
T1: sensitivity 0.90 specificity 0.60. T2: sensitivity 0.70 specificity 0.85. Give ROC coordinates, Youden J and discuss threshold choice.
$medqa_case_07_prompt$,
  10,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  22,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-case-q07'
);


update public.academic_questions
set
  title='Threshold comparison',
  prompt=$medqa_case_07_prompt_u$
T1: sensitivity 0.90 specificity 0.60. T2: sensitivity 0.70 specificity 0.85. Give ROC coordinates, Youden J and discuss threshold choice.
$medqa_case_07_prompt_u$,
  marks=10,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=22,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-case-q07';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'ROC',
  true,
  10,
  70
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-case-q07'
where c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-case-q08',
  'AUC versus PPV',
  $medqa_case_08_prompt$
A screening test has AUC=0.88 but PPV=12% in the target population. Explain how both can be true and what else is needed before recommending screening.
$medqa_case_08_prompt$,
  10,
  5,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  25,
  5,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-case-q08'
);


update public.academic_questions
set
  title='AUC versus PPV',
  prompt=$medqa_case_08_prompt_u$
A screening test has AUC=0.88 but PPV=12% in the target population. Explain how both can be true and what else is needed before recommending screening.
$medqa_case_08_prompt_u$,
  marks=10,
  difficulty=5,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=25,
  rigor_level=5,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-case-q08';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Decision synthesis',
  true,
  10,
  80
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-case-q08'
where c.code='MEDSTAT-UG-101'
  and a.slug='clinical-effect-diagnostic-case-study'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q01',
  'Simple OLS derivation',
  $medqa_final_01_prompt$
For centred data Sxy=240 and Sxx=300, with xbar=50 and ybar=128. Calculate OLS slope and intercept, interpret the slope for age→SBP, and state two assumptions for standard inference.
$medqa_final_01_prompt$,
  8,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  14,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q01'
);


update public.academic_questions
set
  title='Simple OLS derivation',
  prompt=$medqa_final_01_prompt_u$
For centred data Sxy=240 and Sxx=300, with xbar=50 and ybar=128. Calculate OLS slope and intercept, interpret the slope for age→SBP, and state two assumptions for standard inference.
$medqa_final_01_prompt_u$,
  marks=8,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=14,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q01';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Regression',
  true,
  8,
  10
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q01'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q02',
  'Confounding and adjusted coefficients',
  $medqa_final_02_prompt$
A crude treatment coefficient for hospital stay is −2.5 days; after adjustment for baseline severity it is −0.8. Give three possible explanations and explain why the change alone does not prove confounding.
$medqa_final_02_prompt$,
  8,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  14,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q02'
);


update public.academic_questions
set
  title='Confounding and adjusted coefficients',
  prompt=$medqa_final_02_prompt_u$
A crude treatment coefficient for hospital stay is −2.5 days; after adjustment for baseline severity it is −0.8. Give three possible explanations and explain why the change alone does not prove confounding.
$medqa_final_02_prompt_u$,
  marks=8,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=14,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q02';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Multiple regression',
  true,
  8,
  20
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q02'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q03',
  'Interpret an interaction model',
  $medqa_final_03_prompt$
Y=100+0.6X+5Z−0.25XZ with Z=1 treatment. Give X slopes in controls/treated and treatment contrast at X=20. Explain the treatment main effect.
$medqa_final_03_prompt$,
  8,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  16,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q03'
);


update public.academic_questions
set
  title='Interpret an interaction model',
  prompt=$medqa_final_03_prompt_u$
Y=100+0.6X+5Z−0.25XZ with Z=1 treatment. Give X slopes in controls/treated and treatment contrast at X=20. Explain the treatment main effect.
$medqa_final_03_prompt_u$,
  marks=8,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=16,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q03';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Interaction',
  true,
  8,
  30
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q03'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q04',
  'Leverage, residuals and robust SEs',
  $medqa_final_04_prompt$
Explain leverage, residual size and influence. Then state what heteroscedasticity-robust SEs can and cannot fix.
$medqa_final_04_prompt$,
  8,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  14,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q04'
);


update public.academic_questions
set
  title='Leverage, residuals and robust SEs',
  prompt=$medqa_final_04_prompt_u$
Explain leverage, residual size and influence. Then state what heteroscedasticity-robust SEs can and cannot fix.
$medqa_final_04_prompt_u$,
  marks=8,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=14,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q04';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Diagnostics',
  true,
  8,
  40
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q04'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q05',
  'Odds ratio and predicted probability',
  $medqa_final_05_prompt$
logit(p)=−3+0.05×age. Calculate the OR for a 10-year age difference, predicted probability at age 60 and explain why OR is not a constant risk ratio.
$medqa_final_05_prompt$,
  10,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q05'
);


update public.academic_questions
set
  title='Odds ratio and predicted probability',
  prompt=$medqa_final_05_prompt_u$
logit(p)=−3+0.05×age. Calculate the OR for a 10-year age difference, predicted probability at age 60 and explain why OR is not a constant risk ratio.
$medqa_final_05_prompt_u$,
  marks=10,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q05';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Logistic',
  true,
  10,
  50
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q05'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q06',
  'Immortal-time bias',
  $medqa_final_06_prompt$
Patients are labelled treated if therapy is received at any time in first 90 days, but follow-up starts at diagnosis. Explain immortal-time bias and two remedies.
$medqa_final_06_prompt$,
  10,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q06'
);


update public.academic_questions
set
  title='Immortal-time bias',
  prompt=$medqa_final_06_prompt_u$
Patients are labelled treated if therapy is received at any time in first 90 days, but follow-up starts at diagnosis. Explain immortal-time bias and two remedies.
$medqa_final_06_prompt_u$,
  marks=10,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q06';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Study design',
  true,
  10,
  60
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q06'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q07',
  'MAR and MNAR sensitivity',
  $medqa_final_07_prompt$
Outcome is complete but 20% of a baseline biomarker is missing, more often in older patients. Describe a defensible primary MAR analysis and one MNAR sensitivity analysis.
$medqa_final_07_prompt$,
  10,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  18,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q07'
);


update public.academic_questions
set
  title='MAR and MNAR sensitivity',
  prompt=$medqa_final_07_prompt_u$
Outcome is complete but 20% of a baseline biomarker is missing, more often in older patients. Describe a defensible primary MAR analysis and one MNAR sensitivity analysis.
$medqa_final_07_prompt_u$,
  marks=10,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=18,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q07';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Missing data',
  true,
  10,
  70
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q07'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q08',
  'Crossing KM curves',
  $medqa_final_08_prompt$
Two KM curves cross at 18 months; log-rank p=0.40 despite early benefit and later harm. Explain why log-rank can be uninformative and name two better summaries.
$medqa_final_08_prompt$,
  12,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  20,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q08'
);


update public.academic_questions
set
  title='Crossing KM curves',
  prompt=$medqa_final_08_prompt_u$
Two KM curves cross at 18 months; log-rank p=0.40 despite early benefit and later harm. Explain why log-rank can be uninformative and name two better summaries.
$medqa_final_08_prompt_u$,
  marks=12,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=20,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q08';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Survival',
  true,
  12,
  80
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q08'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q09',
  'Cause-specific versus cumulative incidence',
  $medqa_final_09_prompt$
Death without relapse prevents later relapse. Explain why ordinary 1−KM can overestimate relapse probability and distinguish cause-specific Cox from Fine–Gray.
$medqa_final_09_prompt$,
  12,
  5,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  22,
  5,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q09'
);


update public.academic_questions
set
  title='Cause-specific versus cumulative incidence',
  prompt=$medqa_final_09_prompt_u$
Death without relapse prevents later relapse. Explain why ordinary 1−KM can overestimate relapse probability and distinguish cause-specific Cox from Fine–Gray.
$medqa_final_09_prompt_u$,
  marks=12,
  difficulty=5,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=22,
  rigor_level=5,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q09';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Competing risks',
  true,
  12,
  90
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q09'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-final-q10',
  'End-to-end analysis critique',
  $medqa_final_10_prompt$
A paper manually copies adjusted ORs into Word, overwrites the raw CSV, records no package versions and performs exclusions interactively. Identify at least six problems and give a corrected workflow.
$medqa_final_10_prompt$,
  14,
  5,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  25,
  5,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-final-q10'
);


update public.academic_questions
set
  title='End-to-end analysis critique',
  prompt=$medqa_final_10_prompt_u$
A paper manually copies adjusted ORs into Word, overwrites the raw CSV, records no package versions and performs exclusions interactively. Identify at least six problems and give a corrected workflow.
$medqa_final_10_prompt_u$,
  marks=14,
  difficulty=5,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=25,
  rigor_level=5,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-final-q10';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Reproducibility',
  true,
  14,
  100
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-final-q10'
where c.code='MEDSTAT-UG-101'
  and a.slug='final-examination'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-viva-q01',
  'Teach SD versus SE',
  $medqa_viva_01_prompt$
Explain SD versus SE to an undergraduate using one formula and one medical example.
$medqa_viva_01_prompt$,
  5,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  5,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-viva-q01'
);


update public.academic_questions
set
  title='Teach SD versus SE',
  prompt=$medqa_viva_01_prompt_u$
Explain SD versus SE to an undergraduate using one formula and one medical example.
$medqa_viva_01_prompt_u$,
  marks=5,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=5,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-viva-q01';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Foundations',
  true,
  5,
  10
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-viva-q01'
where c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-viva-q02',
  'Defend CI interpretation',
  $medqa_viva_02_prompt$
A student says 'There is a 95% probability the true mean is inside this CI.' Correct the statement and explain long-run coverage.
$medqa_viva_02_prompt$,
  5,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  5,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-viva-q02'
);


update public.academic_questions
set
  title='Defend CI interpretation',
  prompt=$medqa_viva_02_prompt_u$
A student says 'There is a 95% probability the true mean is inside this CI.' Correct the statement and explain long-run coverage.
$medqa_viva_02_prompt_u$,
  marks=5,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=5,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-viva-q02';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Inference',
  true,
  5,
  20
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-viva-q02'
where c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-viva-q03',
  'Why 0.049 and 0.051 are not scientifically different',
  $medqa_viva_03_prompt$
Give a rigorous undergraduate explanation of why p=0.049 and p=0.051 should not lead to sharply different scientific conclusions.
$medqa_viva_03_prompt$,
  5,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  5,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-viva-q03'
);


update public.academic_questions
set
  title='Why 0.049 and 0.051 are not scientifically different',
  prompt=$medqa_viva_03_prompt_u$
Give a rigorous undergraduate explanation of why p=0.049 and p=0.051 should not lead to sharply different scientific conclusions.
$medqa_viva_03_prompt_u$,
  marks=5,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=5,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-viva-q03';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Testing',
  true,
  5,
  30
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-viva-q03'
where c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-viva-q04',
  'Teach adjusted regression without causality',
  $medqa_viva_04_prompt$
Explain what 'adjusted for age and BMI' means and why adjustment does not automatically estimate a causal effect.
$medqa_viva_04_prompt$,
  5,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  5,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-viva-q04'
);


update public.academic_questions
set
  title='Teach adjusted regression without causality',
  prompt=$medqa_viva_04_prompt_u$
Explain what 'adjusted for age and BMI' means and why adjustment does not automatically estimate a causal effect.
$medqa_viva_04_prompt_u$,
  marks=5,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=5,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-viva-q04';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Regression',
  true,
  5,
  40
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-viva-q04'
where c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-viva-q05',
  'Respond to curvature in residuals',
  $medqa_viva_05_prompt$
A residual-vs-fitted plot shows strong curvature after a linear model. Explain what you would do and what you would not do.
$medqa_viva_05_prompt$,
  5,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  5,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-viva-q05'
);


update public.academic_questions
set
  title='Respond to curvature in residuals',
  prompt=$medqa_viva_05_prompt_u$
A residual-vs-fitted plot shows strong curvature after a linear model. Explain what you would do and what you would not do.
$medqa_viva_05_prompt_u$,
  marks=5,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=5,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-viva-q05';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Diagnostics',
  true,
  5,
  50
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-viva-q05'
where c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-viva-q06',
  'Teach prevalence dependence of PPV',
  $medqa_viva_06_prompt$
Explain why the same test can have high PPV in a specialist clinic and low PPV in population screening.
$medqa_viva_06_prompt$,
  5,
  3,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  5,
  3,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-viva-q06'
);


update public.academic_questions
set
  title='Teach prevalence dependence of PPV',
  prompt=$medqa_viva_06_prompt_u$
Explain why the same test can have high PPV in a specialist clinic and low PPV in population screening.
$medqa_viva_06_prompt_u$,
  marks=5,
  difficulty=3,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=5,
  rigor_level=3,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-viva-q06';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Diagnostic accuracy',
  true,
  5,
  60
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-viva-q06'
where c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-viva-q07',
  'Hazard ratio versus risk ratio',
  $medqa_viva_07_prompt$
A clinician says HR=0.70 means 30% lower 5-year mortality risk. Correct the interpretation.
$medqa_viva_07_prompt$,
  5,
  4,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  5,
  4,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-viva-q07'
);


update public.academic_questions
set
  title='Hazard ratio versus risk ratio',
  prompt=$medqa_viva_07_prompt_u$
A clinician says HR=0.70 means 30% lower 5-year mortality risk. Correct the interpretation.
$medqa_viva_07_prompt_u$,
  marks=5,
  difficulty=4,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=5,
  rigor_level=4,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-viva-q07';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Survival',
  true,
  5,
  70
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-viva-q07'
where c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


insert into public.academic_questions
(
  slug,title,prompt,marks,difficulty,
  question_type,response_mode,academic_level,
  assessment_mode,cognitive_level,lifecycle_status,
  estimated_minutes,rigor_level,source_note,
  review_notes,research_notes,version_number,
  authoring_standard,supersedes_question_id,
  created_at,updated_at
)
select
  'medstat-ug-101-viva-q08',
  'Teach confounding',
  $medqa_viva_08_prompt$
Outline a 10-minute explanation of confounding using one causal diagram, one numerical example and one regression-adjustment example. Include one warning about overadjustment.
$medqa_viva_08_prompt$,
  5,
  5,
  'calculation',
  'mixed',
  'unclassified',
  'single_item',
  'apply',
  'draft',
  5,
  5,
  'MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  'Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  null,
  1,
  'MAT Medical Statistics Assessment Standard v1',
  null,
  now(),
  now()
where not exists (
  select 1
  from public.academic_questions
  where slug='medstat-ug-101-viva-q08'
);


update public.academic_questions
set
  title='Teach confounding',
  prompt=$medqa_viva_08_prompt_u$
Outline a 10-minute explanation of confounding using one causal diagram, one numerical example and one regression-adjustment example. Include one warning about overadjustment.
$medqa_viva_08_prompt_u$,
  marks=5,
  difficulty=5,
  question_type='calculation',
  response_mode='mixed',
  academic_level='unclassified',
  assessment_mode='single_item',
  cognitive_level='apply',
  lifecycle_status='draft',
  estimated_minutes=5,
  rigor_level=5,
  source_note='MAT MEDSTAT-UG-101 Assessment Architecture v1 · original canonical medical-statistics assessment item. Human academic review required before approval/publication.',
  review_notes='Draft assessment item. Validate statistical accuracy, clinical framing, notation, worked solution, rubric, accessibility and delivery conditions before approval.',
  authoring_standard='MAT Medical Statistics Assessment Standard v1',
  updated_at=now()
where slug='medstat-ug-101-viva-q08';


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  'Teaching synthesis',
  true,
  5,
  80
from public.academic_course_assessments a
join public.academic_courses c on c.id=a.course_id
join public.academic_questions q on q.slug='medstat-ug-101-viva-q08'
where c.code='MEDSTAT-UG-101'
  and a.slug='tutor-mastery-oral-viva'
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=true,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;


delete from public.academic_question_solution_steps s
using public.academic_questions q
where s.question_id=q.id
  and q.slug in ('medstat-ug-101-diag-q01',
'medstat-ug-101-diag-q02',
'medstat-ug-101-diag-q03',
'medstat-ug-101-diag-q04',
'medstat-ug-101-diag-q05',
'medstat-ug-101-diag-q06',
'medstat-ug-101-diag-q07',
'medstat-ug-101-diag-q08',
'medstat-ug-101-diag-q09',
'medstat-ug-101-diag-q10',
'medstat-ug-101-diag-q11',
'medstat-ug-101-diag-q12',
'medstat-ug-101-ps1-q01',
'medstat-ug-101-ps1-q02',
'medstat-ug-101-ps1-q03',
'medstat-ug-101-ps1-q04',
'medstat-ug-101-ps1-q05',
'medstat-ug-101-ps1-q06',
'medstat-ug-101-ps1-q07',
'medstat-ug-101-ps1-q08',
'medstat-ug-101-ps1-q09',
'medstat-ug-101-ps1-q10',
'medstat-ug-101-ps2-q01',
'medstat-ug-101-ps2-q02',
'medstat-ug-101-ps2-q03',
'medstat-ug-101-ps2-q04',
'medstat-ug-101-ps2-q05',
'medstat-ug-101-ps2-q06',
'medstat-ug-101-ps2-q07',
'medstat-ug-101-ps2-q08',
'medstat-ug-101-ps2-q09',
'medstat-ug-101-ps2-q10',
'medstat-ug-101-lab-q01',
'medstat-ug-101-lab-q02',
'medstat-ug-101-lab-q03',
'medstat-ug-101-lab-q04',
'medstat-ug-101-lab-q05',
'medstat-ug-101-lab-q06',
'medstat-ug-101-mid-q01',
'medstat-ug-101-mid-q02',
'medstat-ug-101-mid-q03',
'medstat-ug-101-mid-q04',
'medstat-ug-101-mid-q05',
'medstat-ug-101-mid-q06',
'medstat-ug-101-mid-q07',
'medstat-ug-101-mid-q08',
'medstat-ug-101-mid-q09',
'medstat-ug-101-mid-q10',
'medstat-ug-101-mid-q11',
'medstat-ug-101-mid-q12',
'medstat-ug-101-case-q01',
'medstat-ug-101-case-q02',
'medstat-ug-101-case-q03',
'medstat-ug-101-case-q04',
'medstat-ug-101-case-q05',
'medstat-ug-101-case-q06',
'medstat-ug-101-case-q07',
'medstat-ug-101-case-q08',
'medstat-ug-101-final-q01',
'medstat-ug-101-final-q02',
'medstat-ug-101-final-q03',
'medstat-ug-101-final-q04',
'medstat-ug-101-final-q05',
'medstat-ug-101-final-q06',
'medstat-ug-101-final-q07',
'medstat-ug-101-final-q08',
'medstat-ug-101-final-q09',
'medstat-ug-101-final-q10',
'medstat-ug-101-viva-q01',
'medstat-ug-101-viva-q02',
'medstat-ug-101-viva-q03',
'medstat-ug-101-viva-q04',
'medstat-ug-101-viva-q05',
'medstat-ug-101-viva-q06',
'medstat-ug-101-viva-q07',
'medstat-ug-101-viva-q08');

delete from public.academic_question_rubric_criteria r
using public.academic_questions q
where r.question_id=q.id
  and q.slug in ('medstat-ug-101-diag-q01',
'medstat-ug-101-diag-q02',
'medstat-ug-101-diag-q03',
'medstat-ug-101-diag-q04',
'medstat-ug-101-diag-q05',
'medstat-ug-101-diag-q06',
'medstat-ug-101-diag-q07',
'medstat-ug-101-diag-q08',
'medstat-ug-101-diag-q09',
'medstat-ug-101-diag-q10',
'medstat-ug-101-diag-q11',
'medstat-ug-101-diag-q12',
'medstat-ug-101-ps1-q01',
'medstat-ug-101-ps1-q02',
'medstat-ug-101-ps1-q03',
'medstat-ug-101-ps1-q04',
'medstat-ug-101-ps1-q05',
'medstat-ug-101-ps1-q06',
'medstat-ug-101-ps1-q07',
'medstat-ug-101-ps1-q08',
'medstat-ug-101-ps1-q09',
'medstat-ug-101-ps1-q10',
'medstat-ug-101-ps2-q01',
'medstat-ug-101-ps2-q02',
'medstat-ug-101-ps2-q03',
'medstat-ug-101-ps2-q04',
'medstat-ug-101-ps2-q05',
'medstat-ug-101-ps2-q06',
'medstat-ug-101-ps2-q07',
'medstat-ug-101-ps2-q08',
'medstat-ug-101-ps2-q09',
'medstat-ug-101-ps2-q10',
'medstat-ug-101-lab-q01',
'medstat-ug-101-lab-q02',
'medstat-ug-101-lab-q03',
'medstat-ug-101-lab-q04',
'medstat-ug-101-lab-q05',
'medstat-ug-101-lab-q06',
'medstat-ug-101-mid-q01',
'medstat-ug-101-mid-q02',
'medstat-ug-101-mid-q03',
'medstat-ug-101-mid-q04',
'medstat-ug-101-mid-q05',
'medstat-ug-101-mid-q06',
'medstat-ug-101-mid-q07',
'medstat-ug-101-mid-q08',
'medstat-ug-101-mid-q09',
'medstat-ug-101-mid-q10',
'medstat-ug-101-mid-q11',
'medstat-ug-101-mid-q12',
'medstat-ug-101-case-q01',
'medstat-ug-101-case-q02',
'medstat-ug-101-case-q03',
'medstat-ug-101-case-q04',
'medstat-ug-101-case-q05',
'medstat-ug-101-case-q06',
'medstat-ug-101-case-q07',
'medstat-ug-101-case-q08',
'medstat-ug-101-final-q01',
'medstat-ug-101-final-q02',
'medstat-ug-101-final-q03',
'medstat-ug-101-final-q04',
'medstat-ug-101-final-q05',
'medstat-ug-101-final-q06',
'medstat-ug-101-final-q07',
'medstat-ug-101-final-q08',
'medstat-ug-101-final-q09',
'medstat-ug-101-final-q10',
'medstat-ug-101-viva-q01',
'medstat-ug-101-viva-q02',
'medstat-ug-101-viva-q03',
'medstat-ug-101-viva-q04',
'medstat-ug-101-viva-q05',
'medstat-ug-101-viva-q06',
'medstat-ug-101-viva-q07',
'medstat-ug-101-viva-q08');

delete from public.academic_question_solutions s
using public.academic_questions q
where s.question_id=q.id
  and q.slug in ('medstat-ug-101-diag-q01',
'medstat-ug-101-diag-q02',
'medstat-ug-101-diag-q03',
'medstat-ug-101-diag-q04',
'medstat-ug-101-diag-q05',
'medstat-ug-101-diag-q06',
'medstat-ug-101-diag-q07',
'medstat-ug-101-diag-q08',
'medstat-ug-101-diag-q09',
'medstat-ug-101-diag-q10',
'medstat-ug-101-diag-q11',
'medstat-ug-101-diag-q12',
'medstat-ug-101-ps1-q01',
'medstat-ug-101-ps1-q02',
'medstat-ug-101-ps1-q03',
'medstat-ug-101-ps1-q04',
'medstat-ug-101-ps1-q05',
'medstat-ug-101-ps1-q06',
'medstat-ug-101-ps1-q07',
'medstat-ug-101-ps1-q08',
'medstat-ug-101-ps1-q09',
'medstat-ug-101-ps1-q10',
'medstat-ug-101-ps2-q01',
'medstat-ug-101-ps2-q02',
'medstat-ug-101-ps2-q03',
'medstat-ug-101-ps2-q04',
'medstat-ug-101-ps2-q05',
'medstat-ug-101-ps2-q06',
'medstat-ug-101-ps2-q07',
'medstat-ug-101-ps2-q08',
'medstat-ug-101-ps2-q09',
'medstat-ug-101-ps2-q10',
'medstat-ug-101-lab-q01',
'medstat-ug-101-lab-q02',
'medstat-ug-101-lab-q03',
'medstat-ug-101-lab-q04',
'medstat-ug-101-lab-q05',
'medstat-ug-101-lab-q06',
'medstat-ug-101-mid-q01',
'medstat-ug-101-mid-q02',
'medstat-ug-101-mid-q03',
'medstat-ug-101-mid-q04',
'medstat-ug-101-mid-q05',
'medstat-ug-101-mid-q06',
'medstat-ug-101-mid-q07',
'medstat-ug-101-mid-q08',
'medstat-ug-101-mid-q09',
'medstat-ug-101-mid-q10',
'medstat-ug-101-mid-q11',
'medstat-ug-101-mid-q12',
'medstat-ug-101-case-q01',
'medstat-ug-101-case-q02',
'medstat-ug-101-case-q03',
'medstat-ug-101-case-q04',
'medstat-ug-101-case-q05',
'medstat-ug-101-case-q06',
'medstat-ug-101-case-q07',
'medstat-ug-101-case-q08',
'medstat-ug-101-final-q01',
'medstat-ug-101-final-q02',
'medstat-ug-101-final-q03',
'medstat-ug-101-final-q04',
'medstat-ug-101-final-q05',
'medstat-ug-101-final-q06',
'medstat-ug-101-final-q07',
'medstat-ug-101-final-q08',
'medstat-ug-101-final-q09',
'medstat-ug-101-final-q10',
'medstat-ug-101-viva-q01',
'medstat-ug-101-viva-q02',
'medstat-ug-101-viva-q03',
'medstat-ug-101-viva-q04',
'medstat-ug-101-viva-q05',
'medstat-ug-101-viva-q06',
'medstat-ug-101-viva-q07',
'medstat-ug-101-viva-q08');


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_01_final$
Age: quantitative ratio; blood group: categorical nominal; disease status: binary nominal; pain score: ordinal; serum sodium: quantitative ratio.
$medqa_diag_01_final$,
  $medqa_diag_01_solution$
Classify each variable by whether numerical arithmetic is meaningful and whether categories possess order. Pain score is ordered but equal score gaps are not automatically equal clinical gaps.
$medqa_diag_01_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_01_errors$
Treating blood group as ordinal; treating pain score as unquestionably continuous.
$medqa_diag_01_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_01_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Variable types in a clinical dataset.
$medqa_diag_01_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_01_step2$
Classify each variable by whether numerical arithmetic is meaningful and whether categories possess order. Pain score is ordered but equal score gaps are not automatically equal clinical gaps.
$medqa_diag_01_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_01_step3$
Report the result on the correct scale and in context. Expected final conclusion: Age: quantitative ratio; blood group: categorical nominal; disease status: binary nominal; pain score: ordinal; serum sodium: quantitative ratio.
$medqa_diag_01_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q01';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_02_final$
Mean = 8 days; median = 3 days. Median is more representative of a typical stay because 28 days strongly pulls the mean upward.
$medqa_diag_02_final$,
  $medqa_diag_02_solution$
Sum the observations to obtain 40 and divide by 5. The ordered middle value is 3. The large right-tail observation makes the median more resistant.
$medqa_diag_02_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_02_errors$
Incorrect arithmetic; saying the median is always superior.
$medqa_diag_02_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_02_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Mean versus median with an outlier.
$medqa_diag_02_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_02_step2$
Sum the observations to obtain 40 and divide by 5. The ordered middle value is 3. The large right-tail observation makes the median more resistant.
$medqa_diag_02_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_02_step3$
Report the result on the correct scale and in context. Expected final conclusion: Mean = 8 days; median = 3 days. Median is more representative of a typical stay because 28 days strongly pulls the mean upward.
$medqa_diag_02_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q02';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_03_final$
Risk = 40/500 = 8%. Incidence rate = 40/460 = 0.0870 per person-year = 8.7 per 100 person-years.
$medqa_diag_03_final$,
  $medqa_diag_03_solution$
Risk uses people initially at risk; incidence rate uses accumulated person-time. They have different denominators and units.
$medqa_diag_03_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_03_errors$
Using person-time as the risk denominator; reporting a rate without time units.
$medqa_diag_03_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_03_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Risk versus incidence rate.
$medqa_diag_03_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_03_step2$
Risk uses people initially at risk; incidence rate uses accumulated person-time. They have different denominators and units.
$medqa_diag_03_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_03_step3$
Report the result on the correct scale and in context. Expected final conclusion: Risk = 40/500 = 8%. Incidence rate = 40/460 = 0.0870 per person-year = 8.7 per 100 person-years.
$medqa_diag_03_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q03';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_04_final$
It estimates the standard deviation of the sampling distribution of the sample mean across repeated comparable samples.
$medqa_diag_04_final$,
  $medqa_diag_04_solution$
SE measures uncertainty in an estimator, not spread among individual patient observations.
$medqa_diag_04_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_04_errors$
Calling SE the SD of individual values.
$medqa_diag_04_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_04_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Meaning of standard error.
$medqa_diag_04_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_04_step2$
SE measures uncertainty in an estimator, not spread among individual patient observations.
$medqa_diag_04_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_04_step3$
Report the result on the correct scale and in context. Expected final conclusion: It estimates the standard deviation of the sampling distribution of the sample mean across repeated comparable samples.
$medqa_diag_04_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q04';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_05_final$
The interval is produced by a procedure with 95% long-run coverage under its assumptions and contains effect values reasonably compatible with the observed data/model, all indicating a reduction.
$medqa_diag_05_final$,
  $medqa_diag_05_solution$
The parameter is fixed in frequentist inference; the repeated-sampling property belongs to the procedure.
$medqa_diag_05_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_05_errors$
Saying there is a 95% posterior probability that the true value lies inside.
$medqa_diag_05_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_05_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Interpret a 95% confidence interval.
$medqa_diag_05_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_05_step2$
The parameter is fixed in frequentist inference; the repeated-sampling property belongs to the procedure.
$medqa_diag_05_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_05_step3$
Report the result on the correct scale and in context. Expected final conclusion: The interval is produced by a procedure with 95% long-run coverage under its assumptions and contains effect values reasonably compatible with the observed data/model, all indicating a reduction.
$medqa_diag_05_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q05';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_06_final$
Under the null model and test assumptions, a test statistic at least as incompatible with the null as the observed one would occur with probability 0.03.
$medqa_diag_06_final$,
  $medqa_diag_06_solution$
The p-value is conditional on the null model. It is not the probability the null is true or the probability the result is due to chance.
$medqa_diag_06_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_06_errors$
Interpreting p as P(H0|data).
$medqa_diag_06_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_06_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Interpret a p-value.
$medqa_diag_06_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_06_step2$
The p-value is conditional on the null model. It is not the probability the null is true or the probability the result is due to chance.
$medqa_diag_06_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_06_step3$
Report the result on the correct scale and in context. Expected final conclusion: Under the null model and test assumptions, a test statistic at least as incompatible with the null as the observed one would occur with probability 0.03.
$medqa_diag_06_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q06';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_07_final$
Treatment risk=0.06, control risk=0.10, RR=0.60.
$medqa_diag_07_final$,
  $medqa_diag_07_solution$
Compute each group risk with its own denominator, then divide treatment risk by control risk.
$medqa_diag_07_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_07_errors$
Using odds instead of risks.
$medqa_diag_07_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_07_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Calculate a risk ratio.
$medqa_diag_07_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_07_step2$
Compute each group risk with its own denominator, then divide treatment risk by control risk.
$medqa_diag_07_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_07_step3$
Report the result on the correct scale and in context. Expected final conclusion: Treatment risk=0.06, control risk=0.10, RR=0.60.
$medqa_diag_07_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q07';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_08_final$
Sensitivity=85%; specificity=80%.
$medqa_diag_08_final$,
  $medqa_diag_08_solution$
Sensitivity conditions on disease; specificity conditions on absence of disease.
$medqa_diag_08_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_08_errors$
Using all participants as the denominator; confusing specificity with PPV.
$medqa_diag_08_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_08_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Sensitivity and specificity.
$medqa_diag_08_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_08_step2$
Sensitivity conditions on disease; specificity conditions on absence of disease.
$medqa_diag_08_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_08_step3$
Report the result on the correct scale and in context. Expected final conclusion: Sensitivity=85%; specificity=80%.
$medqa_diag_08_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q08';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_09_final$
Age is associated with treatment selection and independently predicts mortality, so treatment groups can differ in baseline outcome risk even without a treatment effect.
$medqa_diag_09_final$,
  $medqa_diag_09_solution$
Confounding mixes treatment contrast with pre-treatment prognostic differences. Adjustment can help only under appropriate causal assumptions.
$medqa_diag_09_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_09_errors$
Calling every prognostic variable a confounder.
$medqa_diag_09_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_09_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Recognising confounding.
$medqa_diag_09_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_09_step2$
Confounding mixes treatment contrast with pre-treatment prognostic differences. Adjustment can help only under appropriate causal assumptions.
$medqa_diag_09_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_09_step3$
Report the result on the correct scale and in context. Expected final conclusion: Age is associated with treatment selection and independently predicts mortality, so treatment groups can differ in baseline outcome risk even without a treatment effect.
$medqa_diag_09_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q09';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_10_final$
There is strong positive linear association in this sample; correlation alone does not show that changing the biomarker would change severity.
$medqa_diag_10_final$,
  $medqa_diag_10_solution$
Shared causes, reverse causation or confounding can generate strong correlation without a causal effect.
$medqa_diag_10_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_10_errors$
Saying 72% of severity is caused by the biomarker.
$medqa_diag_10_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_10_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Correlation is not causation.
$medqa_diag_10_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_10_step2$
Shared causes, reverse causation or confounding can generate strong correlation without a causal effect.
$medqa_diag_10_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_10_step3$
Report the result on the correct scale and in context. Expected final conclusion: There is strong positive linear association in this sample; correlation alone does not show that changing the biomarker would change severity.
$medqa_diag_10_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q10';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_11_final$
Observed time=24 months; event indicator=0; the true event time is known to exceed 24 months.
$medqa_diag_11_final$,
  $medqa_diag_11_solution$
Censoring contributes event-free follow-up information through 24 months and is not an event.
$medqa_diag_11_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_11_errors$
Coding censoring as an event or deleting the participant entirely.
$medqa_diag_11_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q11';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_11_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Right censoring.
$medqa_diag_11_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q11';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_11_step2$
Censoring contributes event-free follow-up information through 24 months and is not an event.
$medqa_diag_11_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q11';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_11_step3$
Report the result on the correct scale and in context. Expected final conclusion: Observed time=24 months; event indicator=0; the true event time is known to exceed 24 months.
$medqa_diag_11_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q11';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q11';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q11';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q11';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_diag_12_final$
(i) linear/continuous-outcome model; (ii) binomial/logistic; (iii) Poisson or related count/rate model; (iv) survival model.
$medqa_diag_12_final$,
  $medqa_diag_12_solution$
Match outcome support and observation process to the likelihood/model family; final choice also depends on dependence, overdispersion and estimand.
$medqa_diag_12_solution$,
  'Award up to 1 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_diag_12_errors$
Choosing methods solely from a normality test.
$medqa_diag_12_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q12';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_diag_12_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Choose model families.
$medqa_diag_12_step1$,
  0.35,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q12';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_diag_12_step2$
Match outcome support and observation process to the likelihood/model family; final choice also depends on dependence, overdispersion and estimand.
$medqa_diag_12_step2$,
  0.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q12';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_diag_12_step3$
Report the result on the correct scale and in context. Expected final conclusion: (i) linear/continuous-outcome model; (ii) binomial/logistic; (iii) Poisson or related count/rate model; (iv) survival model.
$medqa_diag_12_step3$,
  0.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q12';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  0.35,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q12';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  0.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q12';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  0.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-diag-q12';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_01_final$
Age/CRP quantitative; sex/treatment/site/dropout categorical; participant is the unit for individual randomisation. Valid checks include ID uniqueness, ranges/units, treatment coding, timing and missingness.
$medqa_ps1_01_final$,
  $medqa_ps1_01_solution$
Variable roles and sampling units must be distinguished from database rows. Repeated CRP does not create new independent participants.
$medqa_ps1_01_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_01_errors$
Treating site codes as quantitative; counting repeated rows as independent people.
$medqa_ps1_01_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_01_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Clinical variable audit.
$medqa_ps1_01_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_01_step2$
Variable roles and sampling units must be distinguished from database rows. Repeated CRP does not create new independent participants.
$medqa_ps1_01_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_01_step3$
Report the result on the correct scale and in context. Expected final conclusion: Age/CRP quantitative; sex/treatment/site/dropout categorical; participant is the unit for individual randomisation. Valid checks include ID uniqueness, ranges/units, treatment coding, timing and missingness.
$medqa_ps1_01_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q01';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_02_final$
Mean=71.67; median=70; sample variance≈59.47; sample SD≈7.71 beats/min; mild right-skew due to 85.
$medqa_ps1_02_final$,
  $medqa_ps1_02_solution$
The sum is 430. Use n−1 for the sample variance. Compare mean and median and inspect the upper tail.
$medqa_ps1_02_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_02_errors$
Using n for sample variance; omitting units.
$medqa_ps1_02_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_02_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Descriptive statistics from heart rates.
$medqa_ps1_02_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_02_step2$
The sum is 430. Use n−1 for the sample variance. Compare mean and median and inspect the upper tail.
$medqa_ps1_02_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_02_step3$
Report the result on the correct scale and in context. Expected final conclusion: Mean=71.67; median=70; sample variance≈59.47; sample SD≈7.71 beats/min; mild right-skew due to 85.
$medqa_ps1_02_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q02';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_03_final$
z=2.0; approximately the 97.7th percentile. Statistical rarity does not itself define clinical abnormality.
$medqa_ps1_03_final$,
  $medqa_ps1_03_solution$
Compute (66−50)/8. Under a standard Normal, P(Z≤2)≈0.977. Clinical meaning depends on reference population, assay and decision context.
$medqa_ps1_03_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_03_errors$
Using variance instead of SD; equating rarity with disease.
$medqa_ps1_03_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_03_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Z-score and percentile.
$medqa_ps1_03_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_03_step2$
Compute (66−50)/8. Under a standard Normal, P(Z≤2)≈0.977. Clinical meaning depends on reference population, assay and decision context.
$medqa_ps1_03_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_03_step3$
Report the result on the correct scale and in context. Expected final conclusion: z=2.0; approximately the 97.7th percentile. Statistical rarity does not itself define clinical abnormality.
$medqa_ps1_03_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q03';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_04_final$
PPV=(0.90×0.05)/[(0.90×0.05)+(0.08×0.95)]≈0.372=37.2%.
$medqa_ps1_04_final$,
  $medqa_ps1_04_solution$
In 10,000 people: 500 diseased gives 450 true positives; 9,500 non-diseased gives 760 false positives. PPV=450/(450+760).
$medqa_ps1_04_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_04_errors$
Using specificity rather than false-positive rate.
$medqa_ps1_04_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_04_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Bayes theorem in screening.
$medqa_ps1_04_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_04_step2$
In 10,000 people: 500 diseased gives 450 true positives; 9,500 non-diseased gives 760 false positives. PPV=450/(450+760).
$medqa_ps1_04_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_04_step3$
Report the result on the correct scale and in context. Expected final conclusion: PPV=(0.90×0.05)/[(0.90×0.05)+(0.08×0.95)]≈0.372=37.2%.
$medqa_ps1_04_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q04';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_05_final$
X~Binomial(20,0.08); P(X=0)=0.92^20≈0.1887; E[X]=1.6; Var(X)=1.472.
$medqa_ps1_05_final$,
  $medqa_ps1_05_solution$
Apply fixed-n Bernoulli-trial formulas: P(0)=(1−p)^n, E=np, Var=np(1−p).
$medqa_ps1_05_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_05_errors$
Using Var=np; switching to Poisson without justification.
$medqa_ps1_05_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_05_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Adverse-event counts.
$medqa_ps1_05_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_05_step2$
Apply fixed-n Bernoulli-trial formulas: P(0)=(1−p)^n, E=np, Var=np(1−p).
$medqa_ps1_05_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_05_step3$
Report the result on the correct scale and in context. Expected final conclusion: X~Binomial(20,0.08); P(X=0)=0.92^20≈0.1887; E[X]=1.6; Var(X)=1.472.
$medqa_ps1_05_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q05';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_06_final$
Rate=5 per 100 person-months; expected count in 60 person-months=3. Failure modes include overdispersion, clustering, changing rate or recurrent-event dependence.
$medqa_ps1_06_final$,
  $medqa_ps1_06_solution$
The estimated rate is 12/240=0.05 per person-month. Expected count over 60 person-months is 0.05×60.
$medqa_ps1_06_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_06_errors$
Reporting the rate as a risk percentage.
$medqa_ps1_06_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_06_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Person-time event rate.
$medqa_ps1_06_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_06_step2$
The estimated rate is 12/240=0.05 per person-month. Expected count over 60 person-months is 0.05×60.
$medqa_ps1_06_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_06_step3$
Report the result on the correct scale and in context. Expected final conclusion: Rate=5 per 100 person-months; expected count in 60 person-months=3. Failure modes include overdispersion, clustering, changing rate or recurrent-event dependence.
$medqa_ps1_06_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q06';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_07_final$
z=−2, probability≈0.0228. Central interval≈[115.6,174.4] g/L.
$medqa_ps1_07_final$,
  $medqa_ps1_07_solution$
Standardise the threshold. A reference interval uses individual-level SD, not the SE of the mean.
$medqa_ps1_07_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_07_errors$
Confusing a population reference interval with a CI for the mean.
$medqa_ps1_07_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_07_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Normal reference probability.
$medqa_ps1_07_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_07_step2$
Standardise the threshold. A reference interval uses individual-level SD, not the SE of the mean.
$medqa_ps1_07_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_07_step3$
Report the result on the correct scale and in context. Expected final conclusion: z=−2, probability≈0.0228. Central interval≈[115.6,174.4] g/L.
$medqa_ps1_07_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q07';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_08_final$
E[Xbar]=130; SE=2; z=2; probability≈0.0228.
$medqa_ps1_08_final$,
  $medqa_ps1_08_solution$
SE=18/sqrt(81)=2. Standardise 134 relative to the sampling distribution of the mean.
$medqa_ps1_08_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_08_errors$
Using SD=18 as the sampling-distribution SD.
$medqa_ps1_08_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_08_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Sampling distribution of a mean.
$medqa_ps1_08_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_08_step2$
SE=18/sqrt(81)=2. Standardise 134 relative to the sampling distribution of the mean.
$medqa_ps1_08_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_08_step3$
Report the result on the correct scale and in context. Expected final conclusion: E[Xbar]=130; SE=2; z=2; probability≈0.0228.
$medqa_ps1_08_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q08';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_09_final$
Xbar approximately Normal with mean 2000 and SE 120; z=2; probability≈0.0228. Individual costs remain skewed.
$medqa_ps1_09_final$,
  $medqa_ps1_09_solution$
The CLT concerns the sampling distribution of the sample mean under suitable conditions, not the original population distribution.
$medqa_ps1_09_solution$,
  'Award up to 7 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_09_errors$
Claiming the raw data become Normal.
$medqa_ps1_09_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_09_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: CLT with skewed hospital cost.
$medqa_ps1_09_step1$,
  2.45,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_09_step2$
The CLT concerns the sampling distribution of the sample mean under suitable conditions, not the original population distribution.
$medqa_ps1_09_step2$,
  2.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_09_step3$
Report the result on the correct scale and in context. Expected final conclusion: Xbar approximately Normal with mean 2000 and SE 120; z=2; probability≈0.0228. Individual costs remain skewed.
$medqa_ps1_09_step3$,
  1.75,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.45,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.75,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q09';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps1_10_final$
Exact probability=1−0.9^10−10(0.1)(0.9^9)≈0.2639. Simulate many Binomial(10,0.1) draws and average I(X≥2). Monte Carlo SE falls at order 1/sqrt(B).
$medqa_ps1_10_final$,
  $medqa_ps1_10_solution$
Calculate the exact complement, then verify by simulation. More simulations reduce Monte Carlo noise but cannot repair a wrong probability model.
$medqa_ps1_10_solution$,
  'Award up to 7 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps1_10_errors$
Simulating Bernoulli values without aggregating 10 trials correctly.
$medqa_ps1_10_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps1_10_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Monte Carlo verification.
$medqa_ps1_10_step1$,
  2.45,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps1_10_step2$
Calculate the exact complement, then verify by simulation. More simulations reduce Monte Carlo noise but cannot repair a wrong probability model.
$medqa_ps1_10_step2$,
  2.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps1_10_step3$
Report the result on the correct scale and in context. Expected final conclusion: Exact probability=1−0.9^10−10(0.1)(0.9^9)≈0.2639. Simulate many Binomial(10,0.1) draws and average I(X≥2). Monte Carlo SE falls at order 1/sqrt(B).
$medqa_ps1_10_step3$,
  1.75,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.45,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.75,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps1-q10';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_01_final$
MSE(A)=5; MSE(B)=5; equal MSE.
$medqa_ps2_01_final$,
  $medqa_ps2_01_solution$
Use MSE=Variance+Bias^2. Unbiasedness alone does not determine estimator quality.
$medqa_ps2_01_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_01_errors$
Forgetting to square bias.
$medqa_ps2_01_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_01_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Bias, variance and MSE.
$medqa_ps2_01_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_01_step2$
Use MSE=Variance+Bias^2. Unbiasedness alone does not determine estimator quality.
$medqa_ps2_01_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_01_step3$
Report the result on the correct scale and in context. Expected final conclusion: MSE(A)=5; MSE(B)=5; equal MSE.
$medqa_ps2_01_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q01';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_02_final$
SE=2; CI=[7.872,16.128] mg/dL.
$medqa_ps2_02_final$,
  $medqa_ps2_02_solution$
Use t because population SD is unknown: 12±2.064×(10/5).
$medqa_ps2_02_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_02_errors$
Using SD directly in the margin of error.
$medqa_ps2_02_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_02_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: One-sample t interval.
$medqa_ps2_02_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_02_step2$
Use t because population SD is unknown: 12±2.064×(10/5).
$medqa_ps2_02_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_02_step3$
Report the result on the correct scale and in context. Expected final conclusion: SE=2; CI=[7.872,16.128] mg/dL.
$medqa_ps2_02_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q02';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_03_final$
p-hat=0.18; SE≈0.02717; Wald CI≈[0.1267,0.2333]. Wilson often has better coverage, especially near 0/1 or with small n.
$medqa_ps2_03_final$,
  $medqa_ps2_03_solution$
Compute sqrt(p(1−p)/n), then p±1.96SE. The Wald interval is symmetric and can have poor finite-sample coverage.
$medqa_ps2_03_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_03_errors$
Calling Wald exact.
$medqa_ps2_03_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_03_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Wald CI and Wilson motivation.
$medqa_ps2_03_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_03_step2$
Compute sqrt(p(1−p)/n), then p±1.96SE. The Wald interval is symmetric and can have poor finite-sample coverage.
$medqa_ps2_03_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_03_step3$
Report the result on the correct scale and in context. Expected final conclusion: p-hat=0.18; SE≈0.02717; Wald CI≈[0.1267,0.2333]. Wilson often has better coverage, especially near 0/1 or with small n.
$medqa_ps2_03_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q03';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_04_final$
Difference=−8; SE≈4.224; CI≈[−16.28,0.28].
$medqa_ps2_04_final$,
  $medqa_ps2_04_solution$
Welch SE=sqrt(16^2/40+20^2/35). The interval includes zero and retains uncertainty about direction.
$medqa_ps2_04_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_04_errors$
Automatically pooling variances.
$medqa_ps2_04_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_04_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Welch mean-difference interval.
$medqa_ps2_04_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_04_step2$
Welch SE=sqrt(16^2/40+20^2/35). The interval includes zero and retains uncertainty about direction.
$medqa_ps2_04_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_04_step3$
Report the result on the correct scale and in context. Expected final conclusion: Difference=−8; SE≈4.224; CI≈[−16.28,0.28].
$medqa_ps2_04_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q04';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_05_final$
SE≈1.897; CI≈[−9.29,−0.71].
$medqa_ps2_05_final$,
  $medqa_ps2_05_solution$
Analyse within-person differences; pairing uses covariance and n=10 pairs, not 20 independent observations.
$medqa_ps2_05_solution$,
  'Award up to 7 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_05_errors$
Using n=20 or ignoring the sign convention.
$medqa_ps2_05_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_05_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Paired confidence interval.
$medqa_ps2_05_step1$,
  2.45,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_05_step2$
Analyse within-person differences; pairing uses covariance and n=10 pairs, not 20 independent observations.
$medqa_ps2_05_step2$,
  2.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_05_step3$
Report the result on the correct scale and in context. Expected final conclusion: SE≈1.897; CI≈[−9.29,−0.71].
$medqa_ps2_05_step3$,
  1.75,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.45,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.75,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q05';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_06_final$
Risks 0.08 vs 0.15; RD=−0.07; RR=0.5333; RRR≈46.7%; ARR=0.07; NNT≈14.29, conventionally 15.
$medqa_ps2_06_final$,
  $medqa_ps2_06_solution$
Use risks, not odds. NNT is the reciprocal of absolute risk reduction and depends on time horizon and baseline risk.
$medqa_ps2_06_solution$,
  'Award up to 7 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_06_errors$
Using 1/RR for NNT.
$medqa_ps2_06_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_06_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: RD, RR, RRR and NNT.
$medqa_ps2_06_step1$,
  2.45,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_06_step2$
Use risks, not odds. NNT is the reciprocal of absolute risk reduction and depends on time horizon and baseline risk.
$medqa_ps2_06_step2$,
  2.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_06_step3$
Report the result on the correct scale and in context. Expected final conclusion: Risks 0.08 vs 0.15; RD=−0.07; RR=0.5333; RRR≈46.7%; ARR=0.07; NNT≈14.29, conventionally 15.
$medqa_ps2_06_step3$,
  1.75,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.45,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.75,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q06';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_07_final$
Reject H0 at 5% because 0 is excluded. Clinical importance is not established by statistical significance.
$medqa_ps2_07_final$,
  $medqa_ps2_07_solution$
The 95% CI corresponds to values not rejected by the standard two-sided 5% procedure. Clinical relevance needs a meaningful effect threshold.
$medqa_ps2_07_solution$,
  'Award up to 7 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_07_errors$
Equating rejection with clinical importance.
$medqa_ps2_07_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_07_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: CI–test duality.
$medqa_ps2_07_step1$,
  2.45,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_07_step2$
The 95% CI corresponds to values not rejected by the standard two-sided 5% procedure. Clinical relevance needs a meaningful effect threshold.
$medqa_ps2_07_step2$,
  2.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_07_step3$
Report the result on the correct scale and in context. Expected final conclusion: Reject H0 at 5% because 0 is excluded. Clinical importance is not established by statistical significance.
$medqa_ps2_07_step3$,
  1.75,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.45,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.75,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q07';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_08_final$
Small expected counts weaken chi-square approximation; Fisher exact is suitable. Report risks and an effect such as RD, RR or OR with CI.
$medqa_ps2_08_final$,
  $medqa_ps2_08_solution$
Approximation quality depends on expected counts. Testing should be accompanied by estimation.
$medqa_ps2_08_solution$,
  'Award up to 7 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_08_errors$
Choosing Fisher because data are 'non-Normal'.
$medqa_ps2_08_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_08_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Chi-square versus Fisher exact.
$medqa_ps2_08_step1$,
  2.45,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_08_step2$
Approximation quality depends on expected counts. Testing should be accompanied by estimation.
$medqa_ps2_08_step2$,
  2.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_08_step3$
Report the result on the correct scale and in context. Expected final conclusion: Small expected counts weaken chi-square approximation; Fisher exact is suitable. Report risks and an effect such as RD, RR or OR with CI.
$medqa_ps2_08_step3$,
  1.75,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.45,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.75,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q08';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_09_final$
It compares rank/distributional ordering; a simple location-shift interpretation needs additional similarly-shaped-distribution assumptions. It is not generally only a median test.
$medqa_ps2_09_final$,
  $medqa_ps2_09_solution$
Different spread or shape can create rank separation even with equal medians.
$medqa_ps2_09_solution$,
  'Award up to 9 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_09_errors$
Calling the test assumption-free.
$medqa_ps2_09_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_09_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Mann–Whitney interpretation.
$medqa_ps2_09_step1$,
  3.15,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_09_step2$
Different spread or shape can create rank separation even with equal medians.
$medqa_ps2_09_step2$,
  3.6,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_09_step3$
Report the result on the correct scale and in context. Expected final conclusion: It compares rank/distributional ordering; a simple location-shift interpretation needs additional similarly-shaped-distribution assumptions. It is not generally only a median test.
$medqa_ps2_09_step3$,
  2.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.15,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.6,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q09';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_ps2_10_final$
Thresholds 0.0125, 0.0167, 0.025, 0.05. First passes; second fails, so reject only the first. Observed power is largely a transformation of observed effect/p-value and adds little beyond estimate and CI.
$medqa_ps2_10_final$,
  $medqa_ps2_10_solution$
Holm is step-down: stop at the first failure. Power is mainly a design concept under specified alternatives.
$medqa_ps2_10_solution$,
  'Award up to 9 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_ps2_10_errors$
Continuing Holm rejections after the first failure.
$medqa_ps2_10_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_ps2_10_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Holm correction and power.
$medqa_ps2_10_step1$,
  3.15,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_ps2_10_step2$
Holm is step-down: stop at the first failure. Power is mainly a design concept under specified alternatives.
$medqa_ps2_10_step2$,
  3.6,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_ps2_10_step3$
Report the result on the correct scale and in context. Expected final conclusion: Thresholds 0.0125, 0.0167, 0.025, 0.05. First passes; second fails, so reject only the first. Observed power is largely a transformation of observed effect/p-value and adds little beyond estimate and CI.
$medqa_ps2_10_step3$,
  2.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.15,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.6,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-ps2-q10';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_lab_01_final$
A correct solution uses scripted import, duplicate-ID checks, missingness summaries, explicit age validation, and preserves raw inputs while producing a derived dataset.
$medqa_lab_01_final$,
  $medqa_lab_01_solution$
The core criteria are provenance, reproducibility and visible failure when assumptions are violated.
$medqa_lab_01_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_lab_01_errors$
Manual spreadsheet edits; silently deleting invalid records.
$medqa_lab_01_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_lab_01_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Reproducible import and validation.
$medqa_lab_01_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_lab_01_step2$
The core criteria are provenance, reproducibility and visible failure when assumptions are violated.
$medqa_lab_01_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_lab_01_step3$
Report the result on the correct scale and in context. Expected final conclusion: A correct solution uses scripted import, duplicate-ID checks, missingness summaries, explicit age validation, and preserves raw inputs while producing a derived dataset.
$medqa_lab_01_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q01';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_lab_02_final$
A valid solution produces summaries directly from code with explicit denominators and missingness and checks group totals, units/coding and consistency with total N.
$medqa_lab_02_final$,
  $medqa_lab_02_solution$
Programmatic tables reduce transcription error and reveal analysis-specific denominators.
$medqa_lab_02_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_lab_02_errors$
Typing values manually; percentages without denominators.
$medqa_lab_02_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_lab_02_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Programmatic descriptive table.
$medqa_lab_02_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_lab_02_step2$
Programmatic tables reduce transcription error and reveal analysis-specific denominators.
$medqa_lab_02_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_lab_02_step3$
Report the result on the correct scale and in context. Expected final conclusion: A valid solution produces summaries directly from code with explicit denominators and missingness and checks group totals, units/coding and consistency with total N.
$medqa_lab_02_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q02';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_lab_03_final$
A valid solution uses a one-sample t procedure or equivalent, reports all requested quantities and gives correct frequentist interpretation.
$medqa_lab_03_final$,
  $medqa_lab_03_solution$
When population SD is unknown, use sample SD and t reference distribution under the method's assumptions.
$medqa_lab_03_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_lab_03_errors$
Using population-z formulas without justification.
$medqa_lab_03_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_lab_03_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: CI and hypothesis-test code.
$medqa_lab_03_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_lab_03_step2$
When population SD is unknown, use sample SD and t reference distribution under the method's assumptions.
$medqa_lab_03_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_lab_03_step3$
Report the result on the correct scale and in context. Expected final conclusion: A valid solution uses a one-sample t procedure or equivalent, reports all requested quantities and gives correct frequentist interpretation.
$medqa_lab_03_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q03';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_lab_04_final$
Compute within-ID differences or use a paired procedure, plot trajectories/differences, and verify one matched pre/post record per ID with no duplicate or misaligned merge.
$medqa_lab_04_final$,
  $medqa_lab_04_solution$
Pairing is a data-structure property and must be preserved through reshaping/merging.
$medqa_lab_04_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_lab_04_errors$
Running an independent test or pairing rows by order.
$medqa_lab_04_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_lab_04_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Paired pre/post workflow.
$medqa_lab_04_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_lab_04_step2$
Pairing is a data-structure property and must be preserved through reshaping/merging.
$medqa_lab_04_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_lab_04_step3$
Report the result on the correct scale and in context. Expected final conclusion: Compute within-ID differences or use a paired procedure, plot trajectories/differences, and verify one matched pre/post record per ID with no duplicate or misaligned merge.
$medqa_lab_04_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q04';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_lab_05_final$
A valid solution computes group-specific risks/effects with explicit orientation and selects chi-square or Fisher based on table conditions while reporting effect estimates.
$medqa_lab_05_final$,
  $medqa_lab_05_solution$
Testing and effect estimation are distinct; code should prevent silent reversal of treatment/control direction.
$medqa_lab_05_solution$,
  'Award up to 9 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_lab_05_errors$
Reporting only a p-value; confusing odds with risk.
$medqa_lab_05_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_lab_05_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: 2×2 effect measures and exact test.
$medqa_lab_05_step1$,
  3.15,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_lab_05_step2$
Testing and effect estimation are distinct; code should prevent silent reversal of treatment/control direction.
$medqa_lab_05_step2$,
  3.6,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_lab_05_step3$
Report the result on the correct scale and in context. Expected final conclusion: A valid solution computes group-specific risks/effects with explicit orientation and selects chi-square or Fisher based on table conditions while reporting effect estimates.
$medqa_lab_05_step3$,
  2.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.15,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.6,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q05';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_lab_06_final$
The report must contain executable import-to-output code, controlled paths, environment/version information, no manually transcribed estimates and a successful clean-session rebuild.
$medqa_lab_06_final$,
  $medqa_lab_06_solution$
A reproducible report has one computational source of truth and no hidden manual analysis steps.
$medqa_lab_06_solution$,
  'Award up to 9 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_lab_06_errors$
Hidden notebook state; absolute local paths; manually edited outputs.
$medqa_lab_06_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_lab_06_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Executable analysis report.
$medqa_lab_06_step1$,
  3.15,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_lab_06_step2$
A reproducible report has one computational source of truth and no hidden manual analysis steps.
$medqa_lab_06_step2$,
  3.6,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_lab_06_step3$
Report the result on the correct scale and in context. Expected final conclusion: The report must contain executable import-to-output code, controlled paths, environment/version information, no manually transcribed estimates and a successful clean-session rebuild.
$medqa_lab_06_step3$,
  2.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.15,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.6,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-lab-q06';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_01_final$
Patient is the primary unit; CRP is repeated within patient; hospital may cluster patients. Ignoring dependence can understate SEs and overstate effective information.
$medqa_mid_01_final$,
  $medqa_mid_01_solution$
Database rows are not automatically independent sampling units.
$medqa_mid_01_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_01_errors$
Counting repeated CRP rows as independent patients.
$medqa_mid_01_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_01_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Measurement and clustering.
$medqa_mid_01_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_01_step2$
Database rows are not automatically independent sampling units.
$medqa_mid_01_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_01_step3$
Report the result on the correct scale and in context. Expected final conclusion: Patient is the primary unit; CRP is repeated within patient; hospital may cluster patients. Ignoring dependence can understate SEs and overstate effective information.
$medqa_mid_01_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q01';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_02_final$
Strong right-skew with a long upper tail. Report median/IQR and a distribution plot; mean/SD may be complementary depending on purpose.
$medqa_mid_02_final$,
  $medqa_mid_02_solution$
Mean far above median plus extreme maximum signals a long right tail.
$medqa_mid_02_solution$,
  'Award up to 6 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_02_errors$
Declaring mean invalid solely because data are skewed.
$medqa_mid_02_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_02_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Skewed length of stay.
$medqa_mid_02_step1$,
  2.1,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_02_step2$
Mean far above median plus extreme maximum signals a long right tail.
$medqa_mid_02_step2$,
  2.4,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_02_step3$
Report the result on the correct scale and in context. Expected final conclusion: Strong right-skew with a long upper tail. Report median/IQR and a distribution plot; mean/SD may be complementary depending on purpose.
$medqa_mid_02_step3$,
  1.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.1,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.4,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q02';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_03_final$
190 true positives and 980 false positives; PPV=190/1170≈16.24%.
$medqa_mid_03_final$,
  $medqa_mid_03_solution$
Low prevalence creates many more non-diseased people, so false positives can dominate.
$medqa_mid_03_solution$,
  'Award up to 7 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_03_errors$
Using specificity as false-positive rate.
$medqa_mid_03_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_03_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Diagnostic Bayes update.
$medqa_mid_03_step1$,
  2.45,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_03_step2$
Low prevalence creates many more non-diseased people, so false positives can dominate.
$medqa_mid_03_step2$,
  2.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_03_step3$
Report the result on the correct scale and in context. Expected final conclusion: 190 true positives and 980 false positives; PPV=190/1170≈16.24%.
$medqa_mid_03_step3$,
  1.75,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.45,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.75,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q03';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_04_final$
SE=3. Bounds are z=−2 and z=2, so probability≈0.9545.
$medqa_mid_04_final$,
  $medqa_mid_04_solution$
SE=24/sqrt(64). Standardise the bounds in the sampling distribution.
$medqa_mid_04_solution$,
  'Award up to 7 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_04_errors$
Using SD=24 for Xbar.
$medqa_mid_04_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_04_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Sampling mean probability.
$medqa_mid_04_step1$,
  2.45,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_04_step2$
SE=24/sqrt(64). Standardise the bounds in the sampling distribution.
$medqa_mid_04_step2$,
  2.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_04_step3$
Report the result on the correct scale and in context. Expected final conclusion: SE=3. Bounds are z=−2 and z=2, so probability≈0.9545.
$medqa_mid_04_step3$,
  1.75,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.45,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.75,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q04';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_05_final$
SE=2; CI=[37.738,46.262].
$medqa_mid_05_final$,
  $medqa_mid_05_solution$
Margin=2.131×2=4.262.
$medqa_mid_05_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_05_errors$
Using SD directly.
$medqa_mid_05_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_05_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: One-sample t interval.
$medqa_mid_05_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_05_step2$
Margin=2.131×2=4.262.
$medqa_mid_05_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_05_step3$
Report the result on the correct scale and in context. Expected final conclusion: SE=2; CI=[37.738,46.262].
$medqa_mid_05_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q05';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_06_final$
Difference=−3; SE=sqrt(25/50+81/30)=sqrt(3.2)=1.789; CI≈[−6.506,0.506].
$medqa_mid_06_final$,
  $medqa_mid_06_solution$
Welch uncertainty adds separate variance/n components.
$medqa_mid_06_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_06_errors$
Automatically pooling variances.
$medqa_mid_06_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_06_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Welch interval.
$medqa_mid_06_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_06_step2$
Welch uncertainty adds separate variance/n components.
$medqa_mid_06_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_06_step3$
Report the result on the correct scale and in context. Expected final conclusion: Difference=−3; SE=sqrt(25/50+81/30)=sqrt(3.2)=1.789; CI≈[−6.506,0.506].
$medqa_mid_06_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q06';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_07_final$
SE=0.8; t=−3.0 with 24 df; two-sided p≈0.006.
$medqa_mid_07_final$,
  $medqa_mid_07_solution$
Use the SD of within-person differences and n=25 pairs.
$medqa_mid_07_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_07_errors$
Using separate pre/post SDs as independent groups.
$medqa_mid_07_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_07_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Paired t statistic.
$medqa_mid_07_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_07_step2$
Use the SD of within-person differences and n=25 pairs.
$medqa_mid_07_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_07_step3$
Report the result on the correct scale and in context. Expected final conclusion: SE=0.8; t=−3.0 with 24 df; two-sided p≈0.006.
$medqa_mid_07_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q07';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_08_final$
Risks 0.08 vs 0.16; RD=−0.08; RR=0.50; OR=(12/138)/(24/126)≈0.4565.
$medqa_mid_08_final$,
  $medqa_mid_08_solution$
RD compares risks by subtraction; RR by division; OR compares odds.
$medqa_mid_08_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_08_errors$
Calling OR the risk ratio.
$medqa_mid_08_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_08_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Treatment effect measures.
$medqa_mid_08_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_08_step2$
RD compares risks by subtraction; RR by division; OR compares odds.
$medqa_mid_08_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_08_step3$
Report the result on the correct scale and in context. Expected final conclusion: Risks 0.08 vs 0.16; RD=−0.08; RR=0.50; OR=(12/138)/(24/126)≈0.4565.
$medqa_mid_08_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q08';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_09_final$
The standard 5% test rejects H0 because 0 is excluded, but the interval remains wide and clinical importance is uncertain. 0.048 is not scientifically discontinuous from 0.052.
$medqa_mid_09_final$,
  $medqa_mid_09_solution$
Thresholds are conventions; evidence and uncertainty are continuous.
$medqa_mid_09_solution$,
  'Award up to 9 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_09_errors$
Calling the effect proven because p<0.05.
$medqa_mid_09_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_09_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Borderline significance.
$medqa_mid_09_step1$,
  3.15,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_09_step2$
Thresholds are conventions; evidence and uncertainty are continuous.
$medqa_mid_09_step2$,
  3.6,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_09_step3$
Report the result on the correct scale and in context. Expected final conclusion: The standard 5% test rejects H0 because 0 is excluded, but the interval remains wide and clinical importance is uncertain. 0.048 is not scientifically discontinuous from 0.052.
$medqa_mid_09_step3$,
  2.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.15,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.6,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q09';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_10_final$
It is reasonable when a rank-based distributional comparison is scientifically suitable; it is not generally a pure test of medians.
$medqa_mid_10_final$,
  $medqa_mid_10_solution$
Interpretation depends on distributional structure and the target comparison.
$medqa_mid_10_solution$,
  'Award up to 9 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_10_errors$
Calling it assumption-free.
$medqa_mid_10_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_10_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Rank-based comparison.
$medqa_mid_10_step1$,
  3.15,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_10_step2$
Interpretation depends on distributional structure and the target comparison.
$medqa_mid_10_step2$,
  3.6,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_10_step3$
Report the result on the correct scale and in context. Expected final conclusion: It is reasonable when a rank-based distributional comparison is scientifically suitable; it is not generally a pure test of medians.
$medqa_mid_10_step3$,
  2.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.15,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.6,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q10';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_11_final$
Power generally increases with larger true effect relative to noise, larger sample size, larger alpha, and more efficient design/allocation; clinical importance is about meaningful effect magnitude, not rejection probability.
$medqa_mid_11_final$,
  $medqa_mid_11_solution$
Power is a design probability under an assumed alternative; very large studies can have power for trivial effects.
$medqa_mid_11_solution$,
  'Award up to 12 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_11_errors$
Using the observed p-value as a direct measure of power.
$medqa_mid_11_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q11';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_11_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Determinants of power.
$medqa_mid_11_step1$,
  4.2,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q11';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_11_step2$
Power is a design probability under an assumed alternative; very large studies can have power for trivial effects.
$medqa_mid_11_step2$,
  4.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q11';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_11_step3$
Report the result on the correct scale and in context. Expected final conclusion: Power generally increases with larger true effect relative to noise, larger sample size, larger alpha, and more efficient design/allocation; clinical importance is about meaningful effect magnitude, not rejection probability.
$medqa_mid_11_step3$,
  3.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q11';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  4.2,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q11';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q11';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  3.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q11';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_mid_12_final$
Thresholds: 0.010, 0.0125, 0.0167, 0.025, 0.05. First two pass; third fails; reject first two only.
$medqa_mid_12_final$,
  $medqa_mid_12_solution$
Compare sorted p-values sequentially with alpha/(m−i+1) and stop at first failure.
$medqa_mid_12_solution$,
  'Award up to 12 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_mid_12_errors$
Continuing rejections after Holm failure.
$medqa_mid_12_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q12';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_mid_12_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Holm procedure.
$medqa_mid_12_step1$,
  4.2,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q12';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_mid_12_step2$
Compare sorted p-values sequentially with alpha/(m−i+1) and stop at first failure.
$medqa_mid_12_step2$,
  4.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q12';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_mid_12_step3$
Report the result on the correct scale and in context. Expected final conclusion: Thresholds: 0.010, 0.0125, 0.0167, 0.025, 0.05. First two pass; third fails; reject first two only.
$medqa_mid_12_step3$,
  3.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q12';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  4.2,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q12';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q12';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  3.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-mid-q12';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_case_01_final$
12% vs 7.5%; RD=−4.5 percentage points; RR=0.625; RRR=37.5%; ARR=4.5%; NNT≈22.22, conventionally 23.
$medqa_case_01_final$,
  $medqa_case_01_solution$
Absolute and relative measures answer different questions. NNT is tied to the 2-year horizon and baseline risk.
$medqa_case_01_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_case_01_errors$
Using OR as RR; rounding NNT downward.
$medqa_case_01_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_case_01_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Absolute and relative treatment effects.
$medqa_case_01_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_case_01_step2$
Absolute and relative measures answer different questions. NNT is tied to the 2-year horizon and baseline risk.
$medqa_case_01_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_case_01_step3$
Report the result on the correct scale and in context. Expected final conclusion: 12% vs 7.5%; RD=−4.5 percentage points; RR=0.625; RRR=37.5%; ARR=4.5%; NNT≈22.22, conventionally 23.
$medqa_case_01_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q01';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_case_02_final$
A=5.0/100 PY; B=3.0/100 PY; IRR=1.667.
$medqa_case_02_final$,
  $medqa_case_02_solution$
Rates use event counts divided by person-time, not participant counts.
$medqa_case_02_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_case_02_errors$
Reporting rates as percentages.
$medqa_case_02_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_case_02_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Incidence-rate ratio.
$medqa_case_02_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_case_02_step2$
Rates use event counts divided by person-time, not participant counts.
$medqa_case_02_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_case_02_step3$
Report the result on the correct scale and in context. Expected final conclusion: A=5.0/100 PY; B=3.0/100 PY; IRR=1.667.
$medqa_case_02_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q02';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_case_03_final$
Point ARR=0.04 gives NNT=25, but the CI crosses 0, so effects compatible with the data include benefit, no effect and harm; reciprocal transformation crosses infinity and changes from NNT to NNH.
$medqa_case_03_final$,
  $medqa_case_03_solution$
NNT is nonlinear in RD. Zero crossing makes a simple bounded NNT interval misleading.
$medqa_case_03_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_case_03_errors$
Taking reciprocals of endpoints and reporting an ordinary finite interval.
$medqa_case_03_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_case_03_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: NNT when RD CI crosses zero.
$medqa_case_03_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_case_03_step2$
NNT is nonlinear in RD. Zero crossing makes a simple bounded NNT interval misleading.
$medqa_case_03_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_case_03_step3$
Report the result on the correct scale and in context. Expected final conclusion: Point ARR=0.04 gives NNT=25, but the CI crosses 0, so effects compatible with the data include benefit, no effect and harm; reciprocal transformation crosses infinity and changes from NNT to NNH.
$medqa_case_03_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q03';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_case_04_final$
TP=90 FN=10 FP=180 TN=720; sensitivity=90%; specificity=80%; PPV=33.3%; NPV≈98.63%.
$medqa_case_04_final$,
  $medqa_case_04_solution$
Sensitivity/specificity condition on disease status; predictive values condition on test result.
$medqa_case_04_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_case_04_errors$
Using total sample as every denominator.
$medqa_case_04_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_case_04_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Sensitivity, specificity, PPV and NPV.
$medqa_case_04_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_case_04_step2$
Sensitivity/specificity condition on disease status; predictive values condition on test result.
$medqa_case_04_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_case_04_step3$
Report the result on the correct scale and in context. Expected final conclusion: TP=90 FN=10 FP=180 TN=720; sensitivity=90%; specificity=80%; PPV=33.3%; NPV≈98.63%.
$medqa_case_04_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q04';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_case_05_final$
90 true positives and 1,980 false positives; PPV=90/2070≈4.35%.
$medqa_case_05_final$,
  $medqa_case_05_solution$
Low prevalence sharply lowers PPV because false positives arise from the much larger non-diseased population.
$medqa_case_05_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_case_05_errors$
Treating PPV as an intrinsic fixed test property.
$medqa_case_05_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_case_05_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Predictive value at low prevalence.
$medqa_case_05_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_case_05_step2$
Low prevalence sharply lowers PPV because false positives arise from the much larger non-diseased population.
$medqa_case_05_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_case_05_step3$
Report the result on the correct scale and in context. Expected final conclusion: 90 true positives and 1,980 false positives; PPV=90/2070≈4.35%.
$medqa_case_05_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q05';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_case_06_final$
LR+=4.5; LR−=0.125; pre-test odds=0.1111; post-test odds=0.5; post-test probability=0.3333.
$medqa_case_06_final$,
  $medqa_case_06_solution$
Convert probability to odds, multiply by LR, then convert odds back to probability.
$medqa_case_06_solution$,
  'Award up to 10 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_case_06_errors$
Multiplying probability directly by LR.
$medqa_case_06_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_case_06_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Bayes update using LR.
$medqa_case_06_step1$,
  3.5,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_case_06_step2$
Convert probability to odds, multiply by LR, then convert odds back to probability.
$medqa_case_06_step2$,
  4.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_case_06_step3$
Report the result on the correct scale and in context. Expected final conclusion: LR+=4.5; LR−=0.125; pre-test odds=0.1111; post-test odds=0.5; post-test probability=0.3333.
$medqa_case_06_step3$,
  2.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.5,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q06';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_case_07_final$
T1=(0.40,0.90), J=0.50. T2=(0.15,0.70), J=0.55. T2 maximises J, but T1 may be preferred if false negatives are much more costly.
$medqa_case_07_final$,
  $medqa_case_07_solution$
ROC x-coordinate is FPR=1−specificity; y-coordinate is sensitivity. Clinical costs can override purely statistical J maximisation.
$medqa_case_07_solution$,
  'Award up to 10 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_case_07_errors$
Using specificity on the x-axis; treating J optimum as universally optimal.
$medqa_case_07_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_case_07_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Threshold comparison.
$medqa_case_07_step1$,
  3.5,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_case_07_step2$
ROC x-coordinate is FPR=1−specificity; y-coordinate is sensitivity. Clinical costs can override purely statistical J maximisation.
$medqa_case_07_step2$,
  4.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_case_07_step3$
Report the result on the correct scale and in context. Expected final conclusion: T1=(0.40,0.90), J=0.50. T2=(0.15,0.70), J=0.55. T2 maximises J, but T1 may be preferred if false negatives are much more costly.
$medqa_case_07_step3$,
  2.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.5,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q07';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_case_08_final$
AUC reflects discrimination/ranking across thresholds; PPV depends strongly on prevalence and chosen threshold. Decisions also require sensitivity/specificity at operating threshold, absolute risks, harms, downstream testing, costs and clinical thresholds.
$medqa_case_08_final$,
  $medqa_case_08_solution$
Good discrimination does not guarantee high post-test probability in a low-prevalence setting.
$medqa_case_08_solution$,
  'Award up to 10 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_case_08_errors$
Recommending screening from AUC alone.
$medqa_case_08_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_case_08_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: AUC versus PPV.
$medqa_case_08_step1$,
  3.5,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_case_08_step2$
Good discrimination does not guarantee high post-test probability in a low-prevalence setting.
$medqa_case_08_step2$,
  4.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_case_08_step3$
Report the result on the correct scale and in context. Expected final conclusion: AUC reflects discrimination/ranking across thresholds; PPV depends strongly on prevalence and chosen threshold. Decisions also require sensitivity/specificity at operating threshold, absolute risks, harms, downstream testing, costs and clinical thresholds.
$medqa_case_08_step3$,
  2.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.5,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-case-q08';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_01_final$
Slope=0.8; intercept=88. Mean SBP increases 0.8 mmHg per year of age in the fitted association. Relevant assumptions include correct conditional mean/exogeneity, independence and appropriate variance structure.
$medqa_final_01_final$,
  $medqa_final_01_solution$
Use beta1=Sxy/Sxx and beta0=ybar−beta1*xbar. The slope is an association unless stronger causal assumptions hold.
$medqa_final_01_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_01_errors$
Reversing Sxy/Sxx; causal wording.
$medqa_final_01_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_01_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Simple OLS derivation.
$medqa_final_01_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_01_step2$
Use beta1=Sxy/Sxx and beta0=ybar−beta1*xbar. The slope is an association unless stronger causal assumptions hold.
$medqa_final_01_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_01_step3$
Report the result on the correct scale and in context. Expected final conclusion: Slope=0.8; intercept=88. Mean SBP increases 0.8 mmHg per year of age in the fitted association. Relevant assumptions include correct conditional mean/exogeneity, independence and appropriate variance structure.
$medqa_final_01_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q01';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_02_final$
The change may reflect confounding control, covariate correlation/model reparameterisation, or scale/non-collapsibility issues in nonlinear settings. Confounding depends on causal structure and timing.
$medqa_final_02_final$,
  $medqa_final_02_solution$
Adjustment changes the conditional comparison; mediators/colliders can also alter estimates in undesirable ways.
$medqa_final_02_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_02_errors$
Using a change-in-estimate threshold as proof of confounding.
$medqa_final_02_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_02_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Confounding and adjusted coefficients.
$medqa_final_02_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_02_step2$
Adjustment changes the conditional comparison; mediators/colliders can also alter estimates in undesirable ways.
$medqa_final_02_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_02_step3$
Report the result on the correct scale and in context. Expected final conclusion: The change may reflect confounding control, covariate correlation/model reparameterisation, or scale/non-collapsibility issues in nonlinear settings. Confounding depends on causal structure and timing.
$medqa_final_02_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q02';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_03_final$
Control slope=0.6; treated slope=0.35; treatment contrast at X=20 is 0. Main effect 5 is treatment contrast at X=0, not an average treatment effect.
$medqa_final_03_final$,
  $medqa_final_03_solution$
Substitute Z=0 and Z=1. Interaction makes slopes and contrasts conditional.
$medqa_final_03_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_03_errors$
Ignoring interaction when interpreting main effects.
$medqa_final_03_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_03_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Interpret an interaction model.
$medqa_final_03_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_03_step2$
Substitute Z=0 and Z=1. Interaction makes slopes and contrasts conditional.
$medqa_final_03_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_03_step3$
Report the result on the correct scale and in context. Expected final conclusion: Control slope=0.6; treated slope=0.35; treatment contrast at X=20 is 0. Main effect 5 is treatment contrast at X=0, not an average treatment effect.
$medqa_final_03_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q03';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_04_final$
Leverage=unusual predictor position; residual size=outcome discrepancy; influence=effect on fitted results. Robust SEs address variance misspecification for inference but do not fix nonlinearity, confounding, dependence or bad data.
$medqa_final_04_final$,
  $medqa_final_04_solution$
Influence combines leverage and residual information. Robust SEs leave OLS point estimates unchanged.
$medqa_final_04_solution$,
  'Award up to 8 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_04_errors$
Deleting all high-leverage observations; claiming robust SEs fix every model problem.
$medqa_final_04_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_04_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Leverage, residuals and robust SEs.
$medqa_final_04_step1$,
  2.8,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_04_step2$
Influence combines leverage and residual information. Robust SEs leave OLS point estimates unchanged.
$medqa_final_04_step2$,
  3.2,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_04_step3$
Report the result on the correct scale and in context. Expected final conclusion: Leverage=unusual predictor position; residual size=outcome discrepancy; influence=effect on fitted results. Robust SEs address variance misspecification for inference but do not fix nonlinearity, confounding, dependence or bad data.
$medqa_final_04_step3$,
  2.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  2.8,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  3.2,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q04';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_05_final$
10-year OR=e^0.5≈1.6487; at age 60 eta=0 so p=0.5. A constant OR does not imply constant RR because probability change depends on baseline risk.
$medqa_final_05_final$,
  $medqa_final_05_solution$
Scale beta by the age contrast and apply inverse logit.
$medqa_final_05_solution$,
  'Award up to 10 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_05_errors$
Calling e^beta a risk ratio.
$medqa_final_05_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_05_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Odds ratio and predicted probability.
$medqa_final_05_step1$,
  3.5,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_05_step2$
Scale beta by the age contrast and apply inverse logit.
$medqa_final_05_step2$,
  4.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_05_step3$
Report the result on the correct scale and in context. Expected final conclusion: 10-year OR=e^0.5≈1.6487; at age 60 eta=0 so p=0.5. A constant OR does not imply constant RR because probability change depends on baseline risk.
$medqa_final_05_step3$,
  2.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.5,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q05';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_06_final$
Patients classified treated must survive event-free to receive therapy, so pre-treatment survival is wrongly credited to treatment. Remedies include aligned target-trial time zero or time-varying treatment coding with appropriate methods.
$medqa_final_06_final$,
  $medqa_final_06_solution$
Eligibility, treatment assignment and follow-up need temporal alignment.
$medqa_final_06_solution$,
  'Award up to 10 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_06_errors$
Trying to repair immortal time only by adjusting baseline covariates.
$medqa_final_06_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_06_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Immortal-time bias.
$medqa_final_06_step1$,
  3.5,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_06_step2$
Eligibility, treatment assignment and follow-up need temporal alignment.
$medqa_final_06_step2$,
  4.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_06_step3$
Report the result on the correct scale and in context. Expected final conclusion: Patients classified treated must survive event-free to receive therapy, so pre-treatment survival is wrongly credited to treatment. Remedies include aligned target-trial time zero or time-varying treatment coding with appropriate methods.
$medqa_final_06_step3$,
  2.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.5,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q06';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_07_final$
Use multiple imputation including age, outcome, treatment and other predictors of biomarker/missingness, then combine estimates. For MNAR, shift imputed values or use a pattern-mixture/delta sensitivity analysis.
$medqa_final_07_final$,
  $medqa_final_07_solution$
MAR may allow missingness to depend on observed age. MNAR departures cannot be identified from observed data and must be stress-tested.
$medqa_final_07_solution$,
  'Award up to 10 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_07_errors$
Single mean imputation; claiming MAR is proven.
$medqa_final_07_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_07_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: MAR and MNAR sensitivity.
$medqa_final_07_step1$,
  3.5,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_07_step2$
MAR may allow missingness to depend on observed age. MNAR departures cannot be identified from observed data and must be stress-tested.
$medqa_final_07_step2$,
  4.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_07_step3$
Report the result on the correct scale and in context. Expected final conclusion: Use multiple imputation including age, outcome, treatment and other predictors of biomarker/missingness, then combine estimates. For MNAR, shift imputed values or use a pattern-mixture/delta sensitivity analysis.
$medqa_final_07_step3$,
  2.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  3.5,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  2.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q07';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_08_final$
Opposite early/late effects can cancel in the global log-rank statistic. Use time-specific survival differences, RMST difference or explicit time-varying effects. Show numbers at risk.
$medqa_final_08_final$,
  $medqa_final_08_solution$
Crossing curves indicate non-proportional relative effects, making a single global test or HR incomplete.
$medqa_final_08_solution$,
  'Award up to 12 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_08_errors$
Concluding survival is equal because p=0.40.
$medqa_final_08_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_08_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Crossing KM curves.
$medqa_final_08_step1$,
  4.2,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_08_step2$
Crossing curves indicate non-proportional relative effects, making a single global test or HR incomplete.
$medqa_final_08_step2$,
  4.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_08_step3$
Report the result on the correct scale and in context. Expected final conclusion: Opposite early/late effects can cancel in the global log-rank statistic. Use time-specific survival differences, RMST difference or explicit time-varying effects. Show numbers at risk.
$medqa_final_08_step3$,
  3.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  4.2,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  3.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q08';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_09_final$
Competing deaths remove people who can no longer relapse; ordinary 1−KM treats them as if they remained potentially at risk. Cause-specific Cox models instantaneous cause-specific hazard; Fine–Gray models subdistribution hazard linked to cumulative incidence.
$medqa_final_09_final$,
  $medqa_final_09_solution$
Choose the estimand: etiologic cause-specific hazard versus absolute event probability in the presence of competing events.
$medqa_final_09_solution$,
  'Award up to 12 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_09_errors$
Calling a cause-specific HR a cumulative-risk ratio.
$medqa_final_09_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_09_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Cause-specific versus cumulative incidence.
$medqa_final_09_step1$,
  4.2,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_09_step2$
Choose the estimand: etiologic cause-specific hazard versus absolute event probability in the presence of competing events.
$medqa_final_09_step2$,
  4.8,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q09';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_09_step3$
Report the result on the correct scale and in context. Expected final conclusion: Competing deaths remove people who can no longer relapse; ordinary 1−KM treats them as if they remained potentially at risk. Cause-specific Cox models instantaneous cause-specific hazard; Fine–Gray models subdistribution hazard linked to cumulative incidence.
$medqa_final_09_step3$,
  3.0,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  4.2,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  4.8,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q09';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  3.0,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q09';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_final_10_final$
Problems include mutable raw data, undocumented exclusions, manual transcription, no provenance, no environment lock, no scripted validation and hidden state. Correct workflow: immutable raw→scripted validation/cleaning→derived data→versioned code/environment→model objects→programmatic tables/figures→executable report→clean rerun.
$medqa_final_10_final$,
  $medqa_final_10_solution$
Reproducibility is statistical quality control: every reported value should be traceable to code and inputs.
$medqa_final_10_solution$,
  'Award up to 14 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_final_10_errors$
Treating the problem as only formatting/documentation.
$medqa_final_10_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_final_10_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: End-to-end analysis critique.
$medqa_final_10_step1$,
  4.9,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_final_10_step2$
Reproducibility is statistical quality control: every reported value should be traceable to code and inputs.
$medqa_final_10_step2$,
  5.6,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q10';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_final_10_step3$
Report the result on the correct scale and in context. Expected final conclusion: Problems include mutable raw data, undocumented exclusions, manual transcription, no provenance, no environment lock, no scripted validation and hidden state. Correct workflow: immutable raw→scripted validation/cleaning→derived data→versioned code/environment→model objects→programmatic tables/figures→executable report→clean rerun.
$medqa_final_10_step3$,
  3.5,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  4.9,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  5.6,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q10';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  3.5,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-final-q10';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_viva_01_final$
SD describes variability among individual observations; SE describes sampling variability of an estimator. For an independent mean, SE=s/sqrt(n).
$medqa_viva_01_final$,
  $medqa_viva_01_solution$
Use repeated-sampling intuition and explain that increasing n reduces SE but not necessarily patient-to-patient SD.
$medqa_viva_01_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_viva_01_errors$
Calling SE merely a 'smaller SD'.
$medqa_viva_01_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_viva_01_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Teach SD versus SE.
$medqa_viva_01_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_viva_01_step2$
Use repeated-sampling intuition and explain that increasing n reduces SE but not necessarily patient-to-patient SD.
$medqa_viva_01_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q01';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_viva_01_step3$
Report the result on the correct scale and in context. Expected final conclusion: SD describes variability among individual observations; SE describes sampling variability of an estimator. For an independent mean, SE=s/sqrt(n).
$medqa_viva_01_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q01';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q01';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_viva_02_final$
The parameter is fixed; under assumptions, 95% of intervals generated by the procedure over repeated samples contain the true parameter.
$medqa_viva_02_final$,
  $medqa_viva_02_solution$
Distinguish procedure-level repeated-sampling coverage from a posterior probability statement.
$medqa_viva_02_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_viva_02_errors$
Replacing the statement with vague '95% confidence means likely'.
$medqa_viva_02_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_viva_02_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Defend CI interpretation.
$medqa_viva_02_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_viva_02_step2$
Distinguish procedure-level repeated-sampling coverage from a posterior probability statement.
$medqa_viva_02_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q02';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_viva_02_step3$
Report the result on the correct scale and in context. Expected final conclusion: The parameter is fixed; under assumptions, 95% of intervals generated by the procedure over repeated samples contain the true parameter.
$medqa_viva_02_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q02';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q02';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_viva_03_final$
The 0.05 threshold is conventional; p-values vary continuously. These values represent nearly identical evidence, and effect size, CI, design and context matter more than dichotomisation.
$medqa_viva_03_final$,
  $medqa_viva_03_solution$
Use the continuity of evidence and CI interpretation to avoid significance-threshold thinking.
$medqa_viva_03_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_viva_03_errors$
Saying p-values are entirely useless.
$medqa_viva_03_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_viva_03_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Why 0.049 and 0.051 are not scientifically different.
$medqa_viva_03_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_viva_03_step2$
Use the continuity of evidence and CI interpretation to avoid significance-threshold thinking.
$medqa_viva_03_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q03';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_viva_03_step3$
Report the result on the correct scale and in context. Expected final conclusion: The 0.05 threshold is conventional; p-values vary continuously. These values represent nearly identical evidence, and effect size, CI, design and context matter more than dichotomisation.
$medqa_viva_03_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q03';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q03';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_viva_04_final$
The coefficient is a conditional model contrast holding included covariates fixed. Causal interpretation also requires appropriate design/identification assumptions such as valid confounder control, positivity and consistency.
$medqa_viva_04_final$,
  $medqa_viva_04_solution$
Distinguish statistical conditioning from an intervention and mention mediator/collider risks.
$medqa_viva_04_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_viva_04_errors$
Saying adjusted means unbiased.
$medqa_viva_04_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_viva_04_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Teach adjusted regression without causality.
$medqa_viva_04_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_viva_04_step2$
Distinguish statistical conditioning from an intervention and mention mediator/collider risks.
$medqa_viva_04_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q04';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_viva_04_step3$
Report the result on the correct scale and in context. Expected final conclusion: The coefficient is a conditional model contrast holding included covariates fixed. Causal interpretation also requires appropriate design/identification assumptions such as valid confounder control, positivity and consistency.
$medqa_viva_04_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q04';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q04';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_viva_05_final$
Investigate functional form and data quality, consider splines/transformations or a different mean structure, refit and recheck. Do not expect robust SEs to fix curvature or delete observations to force significance.
$medqa_viva_05_final$,
  $medqa_viva_05_solution$
Curvature indicates mean-structure misspecification rather than primarily a variance problem.
$medqa_viva_05_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_viva_05_errors$
Using a normality test as the remedy.
$medqa_viva_05_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_viva_05_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Respond to curvature in residuals.
$medqa_viva_05_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_viva_05_step2$
Curvature indicates mean-structure misspecification rather than primarily a variance problem.
$medqa_viva_05_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q05';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_viva_05_step3$
Report the result on the correct scale and in context. Expected final conclusion: Investigate functional form and data quality, consider splines/transformations or a different mean structure, refit and recheck. Do not expect robust SEs to fix curvature or delete observations to force significance.
$medqa_viva_05_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q05';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q05';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_viva_06_final$
Sensitivity/specificity can be similar while prevalence changes. PPV incorporates pre-test probability; in low-prevalence populations false positives can outnumber true positives.
$medqa_viva_06_final$,
  $medqa_viva_06_solution$
Use Bayes theorem or a frequency-table example.
$medqa_viva_06_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_viva_06_errors$
Claiming sensitivity must have changed.
$medqa_viva_06_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_viva_06_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Teach prevalence dependence of PPV.
$medqa_viva_06_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_viva_06_step2$
Use Bayes theorem or a frequency-table example.
$medqa_viva_06_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q06';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_viva_06_step3$
Report the result on the correct scale and in context. Expected final conclusion: Sensitivity/specificity can be similar while prevalence changes. PPV incorporates pre-test probability; in low-prevalence populations false positives can outnumber true positives.
$medqa_viva_06_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q06';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q06';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_viva_07_final$
HR=0.70 indicates a 30% lower fitted instantaneous hazard at a given time among those still at risk under the model/PH interpretation; it does not generally imply 30% lower 5-year cumulative risk.
$medqa_viva_07_final$,
  $medqa_viva_07_solution$
Absolute 5-year risk requires survival-function estimates and can diverge from the HR interpretation.
$medqa_viva_07_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_viva_07_errors$
Equating hazard with probability.
$medqa_viva_07_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_viva_07_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Hazard ratio versus risk ratio.
$medqa_viva_07_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_viva_07_step2$
Absolute 5-year risk requires survival-function estimates and can diverge from the HR interpretation.
$medqa_viva_07_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q07';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_viva_07_step3$
Report the result on the correct scale and in context. Expected final conclusion: HR=0.70 indicates a 30% lower fitted instantaneous hazard at a given time among those still at risk under the model/PH interpretation; it does not generally imply 30% lower 5-year cumulative risk.
$medqa_viva_07_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q07';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q07';


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors,created_at,updated_at)
select
  q.id,
  $medqa_viva_08_final$
Define a pre-exposure common cause, draw exposure←confounder→outcome, show crude versus adjusted/stratified results, and warn that adjusting mediators/colliders can change or bias the target effect.
$medqa_viva_08_final$,
  $medqa_viva_08_solution$
Move from causal structure to numbers to regression and emphasise that confounding is not defined by p-values.
$medqa_viva_08_solution$,
  'Award up to 5 marks for correct setup, accurate reasoning/calculation and interpretation on the proper statistical/clinical scale. Equivalent valid methods receive full credit.',
  $medqa_viva_08_errors$
Defining a confounder only as a variable correlated with exposure and outcome.
$medqa_viva_08_errors$,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-1',
  'Set up the target',
  $medqa_viva_08_step1$
Identify the target quantity, denominator, comparison, model or assumption required by: Teach confounding.
$medqa_viva_08_step1$,
  1.75,
  10,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-2',
  'Carry out the reasoning',
  $medqa_viva_08_step2$
Move from causal structure to numbers to regression and emphasise that confounding is not defined by p-values.
$medqa_viva_08_step2$,
  2.0,
  20,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q08';


insert into public.academic_question_solution_steps
(question_id,part_id,step_key,title,body,marks_supported,sort_order,created_at,updated_at)
select
  q.id,
  null,
  'step-3',
  'Interpret the result',
  $medqa_viva_08_step3$
Report the result on the correct scale and in context. Expected final conclusion: Define a pre-exposure common cause, draw exposure←confounder→outcome, show crude versus adjusted/stratified results, and warn that adjusting mediators/colliders can change or bias the target effect.
$medqa_viva_08_step3$,
  1.25,
  30,
  now(),
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'method',
  'reasoning',
  'Correctly identifies the target estimand, formula, model, denominator or statistical method.',
  1.75,
  true,
  10,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'reasoning',
  'reasoning',
  'Carries out the statistical reasoning/calculation accurately with coherent intermediate work and appropriate assumptions.',
  2.0,
  true,
  20,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q08';


insert into public.academic_question_rubric_criteria
(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order,created_at)
select
  q.id,
  null,
  'interpretation',
  'reasoning',
  'Interprets the result in context with correct units/effect scale and avoids unsupported causal or significance claims.',
  1.25,
  true,
  30,
  now()
from public.academic_questions q
where q.slug='medstat-ug-101-viva-q08';


do $verify$
declare
  v_questions integer;
  v_solutions integer;
  v_steps integer;
  v_rubrics integer;
  v_assessment record;
begin
  select count(*) into v_questions
  from public.academic_questions
  where slug in ('medstat-ug-101-diag-q01',
'medstat-ug-101-diag-q02',
'medstat-ug-101-diag-q03',
'medstat-ug-101-diag-q04',
'medstat-ug-101-diag-q05',
'medstat-ug-101-diag-q06',
'medstat-ug-101-diag-q07',
'medstat-ug-101-diag-q08',
'medstat-ug-101-diag-q09',
'medstat-ug-101-diag-q10',
'medstat-ug-101-diag-q11',
'medstat-ug-101-diag-q12',
'medstat-ug-101-ps1-q01',
'medstat-ug-101-ps1-q02',
'medstat-ug-101-ps1-q03',
'medstat-ug-101-ps1-q04',
'medstat-ug-101-ps1-q05',
'medstat-ug-101-ps1-q06',
'medstat-ug-101-ps1-q07',
'medstat-ug-101-ps1-q08',
'medstat-ug-101-ps1-q09',
'medstat-ug-101-ps1-q10',
'medstat-ug-101-ps2-q01',
'medstat-ug-101-ps2-q02',
'medstat-ug-101-ps2-q03',
'medstat-ug-101-ps2-q04',
'medstat-ug-101-ps2-q05',
'medstat-ug-101-ps2-q06',
'medstat-ug-101-ps2-q07',
'medstat-ug-101-ps2-q08',
'medstat-ug-101-ps2-q09',
'medstat-ug-101-ps2-q10',
'medstat-ug-101-lab-q01',
'medstat-ug-101-lab-q02',
'medstat-ug-101-lab-q03',
'medstat-ug-101-lab-q04',
'medstat-ug-101-lab-q05',
'medstat-ug-101-lab-q06',
'medstat-ug-101-mid-q01',
'medstat-ug-101-mid-q02',
'medstat-ug-101-mid-q03',
'medstat-ug-101-mid-q04',
'medstat-ug-101-mid-q05',
'medstat-ug-101-mid-q06',
'medstat-ug-101-mid-q07',
'medstat-ug-101-mid-q08',
'medstat-ug-101-mid-q09',
'medstat-ug-101-mid-q10',
'medstat-ug-101-mid-q11',
'medstat-ug-101-mid-q12',
'medstat-ug-101-case-q01',
'medstat-ug-101-case-q02',
'medstat-ug-101-case-q03',
'medstat-ug-101-case-q04',
'medstat-ug-101-case-q05',
'medstat-ug-101-case-q06',
'medstat-ug-101-case-q07',
'medstat-ug-101-case-q08',
'medstat-ug-101-final-q01',
'medstat-ug-101-final-q02',
'medstat-ug-101-final-q03',
'medstat-ug-101-final-q04',
'medstat-ug-101-final-q05',
'medstat-ug-101-final-q06',
'medstat-ug-101-final-q07',
'medstat-ug-101-final-q08',
'medstat-ug-101-final-q09',
'medstat-ug-101-final-q10',
'medstat-ug-101-viva-q01',
'medstat-ug-101-viva-q02',
'medstat-ug-101-viva-q03',
'medstat-ug-101-viva-q04',
'medstat-ug-101-viva-q05',
'medstat-ug-101-viva-q06',
'medstat-ug-101-viva-q07',
'medstat-ug-101-viva-q08');

  if v_questions <> 76 then
    raise exception 'Expected 76 MEDSTAT questions, found %.',v_questions;
  end if;

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug in ('medstat-ug-101-diag-q01',
'medstat-ug-101-diag-q02',
'medstat-ug-101-diag-q03',
'medstat-ug-101-diag-q04',
'medstat-ug-101-diag-q05',
'medstat-ug-101-diag-q06',
'medstat-ug-101-diag-q07',
'medstat-ug-101-diag-q08',
'medstat-ug-101-diag-q09',
'medstat-ug-101-diag-q10',
'medstat-ug-101-diag-q11',
'medstat-ug-101-diag-q12',
'medstat-ug-101-ps1-q01',
'medstat-ug-101-ps1-q02',
'medstat-ug-101-ps1-q03',
'medstat-ug-101-ps1-q04',
'medstat-ug-101-ps1-q05',
'medstat-ug-101-ps1-q06',
'medstat-ug-101-ps1-q07',
'medstat-ug-101-ps1-q08',
'medstat-ug-101-ps1-q09',
'medstat-ug-101-ps1-q10',
'medstat-ug-101-ps2-q01',
'medstat-ug-101-ps2-q02',
'medstat-ug-101-ps2-q03',
'medstat-ug-101-ps2-q04',
'medstat-ug-101-ps2-q05',
'medstat-ug-101-ps2-q06',
'medstat-ug-101-ps2-q07',
'medstat-ug-101-ps2-q08',
'medstat-ug-101-ps2-q09',
'medstat-ug-101-ps2-q10',
'medstat-ug-101-lab-q01',
'medstat-ug-101-lab-q02',
'medstat-ug-101-lab-q03',
'medstat-ug-101-lab-q04',
'medstat-ug-101-lab-q05',
'medstat-ug-101-lab-q06',
'medstat-ug-101-mid-q01',
'medstat-ug-101-mid-q02',
'medstat-ug-101-mid-q03',
'medstat-ug-101-mid-q04',
'medstat-ug-101-mid-q05',
'medstat-ug-101-mid-q06',
'medstat-ug-101-mid-q07',
'medstat-ug-101-mid-q08',
'medstat-ug-101-mid-q09',
'medstat-ug-101-mid-q10',
'medstat-ug-101-mid-q11',
'medstat-ug-101-mid-q12',
'medstat-ug-101-case-q01',
'medstat-ug-101-case-q02',
'medstat-ug-101-case-q03',
'medstat-ug-101-case-q04',
'medstat-ug-101-case-q05',
'medstat-ug-101-case-q06',
'medstat-ug-101-case-q07',
'medstat-ug-101-case-q08',
'medstat-ug-101-final-q01',
'medstat-ug-101-final-q02',
'medstat-ug-101-final-q03',
'medstat-ug-101-final-q04',
'medstat-ug-101-final-q05',
'medstat-ug-101-final-q06',
'medstat-ug-101-final-q07',
'medstat-ug-101-final-q08',
'medstat-ug-101-final-q09',
'medstat-ug-101-final-q10',
'medstat-ug-101-viva-q01',
'medstat-ug-101-viva-q02',
'medstat-ug-101-viva-q03',
'medstat-ug-101-viva-q04',
'medstat-ug-101-viva-q05',
'medstat-ug-101-viva-q06',
'medstat-ug-101-viva-q07',
'medstat-ug-101-viva-q08');

  if v_solutions <> 76 then
    raise exception 'Expected 76 MEDSTAT solutions, found %.',v_solutions;
  end if;

  select count(*) into v_steps
  from public.academic_question_solution_steps s
  join public.academic_questions q on q.id=s.question_id
  where q.slug in ('medstat-ug-101-diag-q01',
'medstat-ug-101-diag-q02',
'medstat-ug-101-diag-q03',
'medstat-ug-101-diag-q04',
'medstat-ug-101-diag-q05',
'medstat-ug-101-diag-q06',
'medstat-ug-101-diag-q07',
'medstat-ug-101-diag-q08',
'medstat-ug-101-diag-q09',
'medstat-ug-101-diag-q10',
'medstat-ug-101-diag-q11',
'medstat-ug-101-diag-q12',
'medstat-ug-101-ps1-q01',
'medstat-ug-101-ps1-q02',
'medstat-ug-101-ps1-q03',
'medstat-ug-101-ps1-q04',
'medstat-ug-101-ps1-q05',
'medstat-ug-101-ps1-q06',
'medstat-ug-101-ps1-q07',
'medstat-ug-101-ps1-q08',
'medstat-ug-101-ps1-q09',
'medstat-ug-101-ps1-q10',
'medstat-ug-101-ps2-q01',
'medstat-ug-101-ps2-q02',
'medstat-ug-101-ps2-q03',
'medstat-ug-101-ps2-q04',
'medstat-ug-101-ps2-q05',
'medstat-ug-101-ps2-q06',
'medstat-ug-101-ps2-q07',
'medstat-ug-101-ps2-q08',
'medstat-ug-101-ps2-q09',
'medstat-ug-101-ps2-q10',
'medstat-ug-101-lab-q01',
'medstat-ug-101-lab-q02',
'medstat-ug-101-lab-q03',
'medstat-ug-101-lab-q04',
'medstat-ug-101-lab-q05',
'medstat-ug-101-lab-q06',
'medstat-ug-101-mid-q01',
'medstat-ug-101-mid-q02',
'medstat-ug-101-mid-q03',
'medstat-ug-101-mid-q04',
'medstat-ug-101-mid-q05',
'medstat-ug-101-mid-q06',
'medstat-ug-101-mid-q07',
'medstat-ug-101-mid-q08',
'medstat-ug-101-mid-q09',
'medstat-ug-101-mid-q10',
'medstat-ug-101-mid-q11',
'medstat-ug-101-mid-q12',
'medstat-ug-101-case-q01',
'medstat-ug-101-case-q02',
'medstat-ug-101-case-q03',
'medstat-ug-101-case-q04',
'medstat-ug-101-case-q05',
'medstat-ug-101-case-q06',
'medstat-ug-101-case-q07',
'medstat-ug-101-case-q08',
'medstat-ug-101-final-q01',
'medstat-ug-101-final-q02',
'medstat-ug-101-final-q03',
'medstat-ug-101-final-q04',
'medstat-ug-101-final-q05',
'medstat-ug-101-final-q06',
'medstat-ug-101-final-q07',
'medstat-ug-101-final-q08',
'medstat-ug-101-final-q09',
'medstat-ug-101-final-q10',
'medstat-ug-101-viva-q01',
'medstat-ug-101-viva-q02',
'medstat-ug-101-viva-q03',
'medstat-ug-101-viva-q04',
'medstat-ug-101-viva-q05',
'medstat-ug-101-viva-q06',
'medstat-ug-101-viva-q07',
'medstat-ug-101-viva-q08');

  if v_steps <> 228 then
    raise exception 'Expected 228 MEDSTAT solution steps, found %.',v_steps;
  end if;

  select count(*) into v_rubrics
  from public.academic_question_rubric_criteria r
  join public.academic_questions q on q.id=r.question_id
  where q.slug in ('medstat-ug-101-diag-q01',
'medstat-ug-101-diag-q02',
'medstat-ug-101-diag-q03',
'medstat-ug-101-diag-q04',
'medstat-ug-101-diag-q05',
'medstat-ug-101-diag-q06',
'medstat-ug-101-diag-q07',
'medstat-ug-101-diag-q08',
'medstat-ug-101-diag-q09',
'medstat-ug-101-diag-q10',
'medstat-ug-101-diag-q11',
'medstat-ug-101-diag-q12',
'medstat-ug-101-ps1-q01',
'medstat-ug-101-ps1-q02',
'medstat-ug-101-ps1-q03',
'medstat-ug-101-ps1-q04',
'medstat-ug-101-ps1-q05',
'medstat-ug-101-ps1-q06',
'medstat-ug-101-ps1-q07',
'medstat-ug-101-ps1-q08',
'medstat-ug-101-ps1-q09',
'medstat-ug-101-ps1-q10',
'medstat-ug-101-ps2-q01',
'medstat-ug-101-ps2-q02',
'medstat-ug-101-ps2-q03',
'medstat-ug-101-ps2-q04',
'medstat-ug-101-ps2-q05',
'medstat-ug-101-ps2-q06',
'medstat-ug-101-ps2-q07',
'medstat-ug-101-ps2-q08',
'medstat-ug-101-ps2-q09',
'medstat-ug-101-ps2-q10',
'medstat-ug-101-lab-q01',
'medstat-ug-101-lab-q02',
'medstat-ug-101-lab-q03',
'medstat-ug-101-lab-q04',
'medstat-ug-101-lab-q05',
'medstat-ug-101-lab-q06',
'medstat-ug-101-mid-q01',
'medstat-ug-101-mid-q02',
'medstat-ug-101-mid-q03',
'medstat-ug-101-mid-q04',
'medstat-ug-101-mid-q05',
'medstat-ug-101-mid-q06',
'medstat-ug-101-mid-q07',
'medstat-ug-101-mid-q08',
'medstat-ug-101-mid-q09',
'medstat-ug-101-mid-q10',
'medstat-ug-101-mid-q11',
'medstat-ug-101-mid-q12',
'medstat-ug-101-case-q01',
'medstat-ug-101-case-q02',
'medstat-ug-101-case-q03',
'medstat-ug-101-case-q04',
'medstat-ug-101-case-q05',
'medstat-ug-101-case-q06',
'medstat-ug-101-case-q07',
'medstat-ug-101-case-q08',
'medstat-ug-101-final-q01',
'medstat-ug-101-final-q02',
'medstat-ug-101-final-q03',
'medstat-ug-101-final-q04',
'medstat-ug-101-final-q05',
'medstat-ug-101-final-q06',
'medstat-ug-101-final-q07',
'medstat-ug-101-final-q08',
'medstat-ug-101-final-q09',
'medstat-ug-101-final-q10',
'medstat-ug-101-viva-q01',
'medstat-ug-101-viva-q02',
'medstat-ug-101-viva-q03',
'medstat-ug-101-viva-q04',
'medstat-ug-101-viva-q05',
'medstat-ug-101-viva-q06',
'medstat-ug-101-viva-q07',
'medstat-ug-101-viva-q08');

  if v_rubrics <> 228 then
    raise exception 'Expected 228 MEDSTAT rubric criteria, found %.',v_rubrics;
  end if;

  for v_assessment in
    with expected(slug,expected_n,expected_marks) as (
      values
      ('medical-statistics-foundations-diagnostic',12,12),
('problem-set-1-data-description-sampling',10,60),
('problem-set-2-estimation-testing',10,70),
('computational-medical-statistics-lab',6,50),
('midterm-examination',12,100),
('clinical-effect-diagnostic-case-study',8,70),
('final-examination',10,100),
('tutor-mastery-oral-viva',8,40)
    ),
    actual as (
      select
        a.slug,
        count(aq.id)::integer n,
        coalesce(sum(aq.marks_override),0)::numeric marks
      from public.academic_course_assessments a
      join public.academic_courses c on c.id=a.course_id
      left join public.academic_course_assessment_questions aq on aq.assessment_id=a.id
      where c.code='MEDSTAT-UG-101'
      group by a.slug
    )
    select e.slug,e.expected_n,e.expected_marks,a.n,a.marks
    from expected e
    join actual a using(slug)
  loop
    if v_assessment.n <> v_assessment.expected_n then
      raise exception 'Assessment % expected % questions, found %.',
        v_assessment.slug,v_assessment.expected_n,v_assessment.n;
    end if;
    if v_assessment.marks <> v_assessment.expected_marks then
      raise exception 'Assessment % expected % linked marks, found %.',
        v_assessment.slug,v_assessment.expected_marks,v_assessment.marks;
    end if;
  end loop;

  if exists (
    select 1
    from public.academic_questions
    where slug in ('medstat-ug-101-diag-q01',
'medstat-ug-101-diag-q02',
'medstat-ug-101-diag-q03',
'medstat-ug-101-diag-q04',
'medstat-ug-101-diag-q05',
'medstat-ug-101-diag-q06',
'medstat-ug-101-diag-q07',
'medstat-ug-101-diag-q08',
'medstat-ug-101-diag-q09',
'medstat-ug-101-diag-q10',
'medstat-ug-101-diag-q11',
'medstat-ug-101-diag-q12',
'medstat-ug-101-ps1-q01',
'medstat-ug-101-ps1-q02',
'medstat-ug-101-ps1-q03',
'medstat-ug-101-ps1-q04',
'medstat-ug-101-ps1-q05',
'medstat-ug-101-ps1-q06',
'medstat-ug-101-ps1-q07',
'medstat-ug-101-ps1-q08',
'medstat-ug-101-ps1-q09',
'medstat-ug-101-ps1-q10',
'medstat-ug-101-ps2-q01',
'medstat-ug-101-ps2-q02',
'medstat-ug-101-ps2-q03',
'medstat-ug-101-ps2-q04',
'medstat-ug-101-ps2-q05',
'medstat-ug-101-ps2-q06',
'medstat-ug-101-ps2-q07',
'medstat-ug-101-ps2-q08',
'medstat-ug-101-ps2-q09',
'medstat-ug-101-ps2-q10',
'medstat-ug-101-lab-q01',
'medstat-ug-101-lab-q02',
'medstat-ug-101-lab-q03',
'medstat-ug-101-lab-q04',
'medstat-ug-101-lab-q05',
'medstat-ug-101-lab-q06',
'medstat-ug-101-mid-q01',
'medstat-ug-101-mid-q02',
'medstat-ug-101-mid-q03',
'medstat-ug-101-mid-q04',
'medstat-ug-101-mid-q05',
'medstat-ug-101-mid-q06',
'medstat-ug-101-mid-q07',
'medstat-ug-101-mid-q08',
'medstat-ug-101-mid-q09',
'medstat-ug-101-mid-q10',
'medstat-ug-101-mid-q11',
'medstat-ug-101-mid-q12',
'medstat-ug-101-case-q01',
'medstat-ug-101-case-q02',
'medstat-ug-101-case-q03',
'medstat-ug-101-case-q04',
'medstat-ug-101-case-q05',
'medstat-ug-101-case-q06',
'medstat-ug-101-case-q07',
'medstat-ug-101-case-q08',
'medstat-ug-101-final-q01',
'medstat-ug-101-final-q02',
'medstat-ug-101-final-q03',
'medstat-ug-101-final-q04',
'medstat-ug-101-final-q05',
'medstat-ug-101-final-q06',
'medstat-ug-101-final-q07',
'medstat-ug-101-final-q08',
'medstat-ug-101-final-q09',
'medstat-ug-101-final-q10',
'medstat-ug-101-viva-q01',
'medstat-ug-101-viva-q02',
'medstat-ug-101-viva-q03',
'medstat-ug-101-viva-q04',
'medstat-ug-101-viva-q05',
'medstat-ug-101-viva-q06',
'medstat-ug-101-viva-q07',
'medstat-ug-101-viva-q08')
      and lifecycle_status <> 'draft'
  ) then
    raise exception 'All MEDSTAT questions must remain draft after authoring.';
  end if;
end;
$verify$;

commit;
