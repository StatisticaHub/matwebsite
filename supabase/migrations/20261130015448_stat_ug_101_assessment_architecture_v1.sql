-- MAT STAT-UG-101 Assessment Architecture v1
-- 8 canonical course assessments · 73 canonical questions/prompts
-- Quality-ready: concepts, objectives, hints, solutions, marking guidance and MCQ option explanations
-- Draft only. This migration does NOT publish assessments or create learner delivery assignments.
begin;

-- ============================================================
-- 1. IDENTITY / SCHEMA CONTRACT GATE
-- ============================================================

do $assessment_identity$
declare
  v_count integer;
begin
  with expected(id,slug,title,assessment_type,marks,estimated_minutes,sort_order) as (
    values
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'diagnostic-foundations','Probability Foundations Diagnostic','diagnostic',null::numeric,35,10),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'problem-set-1','Problem Set 1: Foundations & Conditioning','problem_set',50::numeric,120,20),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'problem-set-2','Problem Set 2: Random Variables & Distributions','problem_set',60::numeric,150,30),
    ('7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,'computational-lab','Computational Probability Lab','coding_lab',40::numeric,180,40),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'midterm','Midterm Examination','midterm',100::numeric,120,50),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'problem-set-3','Problem Set 3: Joint Laws, Transformations & Convergence','problem_set',70::numeric,180,60),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'final-exam','Final Examination','final_exam',100::numeric,180,70),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'oral-viva','Tutor Mastery Oral Viva','oral_viva',40::numeric,45,80)
  )
  select count(*) into v_count
  from expected e
  join public.academic_course_assessments a on a.id=e.id
  join public.academic_courses c on c.id=a.course_id
  where c.code='STAT-UG-101'
    and a.slug=e.slug
    and a.title=e.title
    and a.assessment_type=e.assessment_type
    and a.marks is not distinct from e.marks
    and a.estimated_minutes=e.estimated_minutes
    and a.sort_order=e.sort_order;

  if v_count <> 8 then
    raise exception 'STAT-UG-101 assessment identity gate failed: expected 8 exact canonical assessment shells, found %.', v_count;
  end if;
end
$assessment_identity$;

-- ============================================================
-- 2. COURSE-ASSESSMENT METADATA
-- ============================================================

with assessment_updates(id,description) as (
  values
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,$desc_diag$Ungraded diagnostic of prerequisite probability reasoning before substantive course assessment. Covers event algebra, conditional probability, independence, Bayes, random-variable recognition, expectation/variance, core distributions, CLT interpretation and reproducible simulation. Twelve one-mark canonical questions are retained in the question bank for quality governance, but course-level marks and assessment mapping marks remain null so the diagnostic is not treated as summative.$desc_diag$),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,$desc_ps1$50-mark problem set covering M01–M02 foundations, counting, inclusion–exclusion, conditional probability, multiplication rules, independence, total probability and Bayes. Full working and interpretation are required. Canonical hints and solutions are authoring/remediation assets and should be released only according to tutor policy.$desc_ps1$),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,$desc_ps2$60-mark problem set covering M03–M04 discrete and continuous random variables, expectation and variance, Binomial and Poisson models, PDFs/CDFs, Exponential memorylessness, Normal calculations and distribution-family choice. Learners must justify support, parameterisation and model assumptions.$desc_ps2$),
    ('7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,$desc_lab$40-mark reproducible R/Python lab connecting M09 computation to course theory: inverse-transform sampling, Monte Carlo estimation and MCSE, LLN/CLT simulation, exact-versus-Normal approximation and an integrated model-validation report. Code, numerical output and concise technical interpretation are all assessed.$desc_lab$),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,$desc_mid$100-mark closed-book-style written midterm covering M01–M04: probability laws and proofs, conditioning/Bayes, discrete random variables, expectation/variance, Binomial/Poisson reasoning, continuous densities/CDFs, Gamma waiting times and Normal transformations. Canonical hints exist only to satisfy authoring/quality governance and must not be exposed during summative delivery.$desc_mid$),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,$desc_ps3$70-mark advanced problem set covering M05–M07 joint laws, marginals/conditionals, dependence and covariance, discrete/continuous transformations, convolution, conditional expectation, total variance, inequalities and convergence in probability. Emphasis is on support geometry, derivation and mathematical justification.$desc_ps3$),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,$desc_final$Comprehensive 100-mark final examination spanning M01–M08 and integrating M09 modelling judgement: probability rules and Bayes, discrete/continuous distributions, expectation/variance, joint laws, transformations, sums/generating functions, conditional expectation, inequalities, LLN/CLT, approximation and modelling validation. Canonical hints are authoring-only and must not be exposed during the examination.$desc_final$),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,$desc_viva$40-mark tutor-mastery oral viva using ten four-mark defence prompts plus approximately five minutes for opening, transitions and follow-up probing. Tests conceptual precision, proof defence, method selection, counterexamples, approximation judgement and computational validation across M01–M09. Canonical hints are examiner-only prompts and must not be shown to the candidate during delivery.$desc_viva$)
)
update public.academic_course_assessments a
set description=u.description,
    lifecycle_status='draft',
    reviewed_at=null,
    review_notes='MAT STAT-UG-101 Assessment Architecture v1. Human academic review required before approval or publication. Canonical hints are authoring/remediation metadata and must follow assessment delivery policy.',
    updated_at=now()
from assessment_updates u
where a.id=u.id;

-- ============================================================
-- 3. REUSABLE LEARNING OBJECTIVES FOR ASSESSMENT ALIGNMENT
-- ============================================================

with objective_specs(concept_slug,objective_type,objective,sort_order) as (
  values
    ('addition-rule','analyse','Analyse multi-step problems involving Addition Rule, including assumptions, support and derivation.',940),
    ('addition-rule','apply','Apply Addition Rule correctly to solve structured probability problems.',930),
    ('addition-rule','understand','Explain and interpret Addition Rule in probability and statistical reasoning.',920),
    ('bayes-theorem','analyse','Analyse multi-step problems involving Bayes Theorem, including assumptions, support and derivation.',940),
    ('bayes-theorem','apply','Apply Bayes Theorem correctly to solve structured probability problems.',930),
    ('bayes-theorem','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Bayes Theorem.',950),
    ('binomial-distribution','apply','Apply Binomial Distribution correctly to solve structured probability problems.',930),
    ('binomial-distribution','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Binomial Distribution.',950),
    ('binomial-distribution','understand','Explain and interpret Binomial Distribution in probability and statistical reasoning.',920),
    ('central-limit-theorem','analyse','Analyse multi-step problems involving Central Limit Theorem, including assumptions, support and derivation.',940),
    ('central-limit-theorem','apply','Apply Central Limit Theorem correctly to solve structured probability problems.',930),
    ('central-limit-theorem','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Central Limit Theorem.',950),
    ('central-limit-theorem','understand','Explain and interpret Central Limit Theorem in probability and statistical reasoning.',920),
    ('conditional-probability','analyse','Analyse multi-step problems involving Conditional Probability, including assumptions, support and derivation.',940),
    ('conditional-probability','apply','Apply Conditional Probability correctly to solve structured probability problems.',930),
    ('continuous-random-variable','analyse','Analyse multi-step problems involving Continuous Random Variable, including assumptions, support and derivation.',940),
    ('continuous-random-variable','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Continuous Random Variable.',950),
    ('continuous-random-variable','understand','Explain and interpret Continuous Random Variable in probability and statistical reasoning.',920),
    ('discrete-random-variable','analyse','Analyse multi-step problems involving Discrete Random Variable, including assumptions, support and derivation.',940),
    ('discrete-random-variable','apply','Apply Discrete Random Variable correctly to solve structured probability problems.',930),
    ('discrete-random-variable','understand','Explain and interpret Discrete Random Variable in probability and statistical reasoning.',920),
    ('estimator-consistency','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Consistency.',950),
    ('expected-value','analyse','Analyse multi-step problems involving Expected Value, including assumptions, support and derivation.',940),
    ('expected-value','apply','Apply Expected Value correctly to solve structured probability problems.',930),
    ('exponential-distribution','analyse','Analyse multi-step problems involving Exponential Distribution, including assumptions, support and derivation.',940),
    ('exponential-distribution','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Exponential Distribution.',950),
    ('gamma-distribution','apply','Apply Gamma Distribution correctly to solve structured probability problems.',930),
    ('gamma-distribution','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Gamma Distribution.',950),
    ('independence','analyse','Analyse multi-step problems involving Statistical Independence, including assumptions, support and derivation.',940),
    ('independence','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Statistical Independence.',950),
    ('independence','understand','Explain and interpret Statistical Independence in probability and statistical reasoning.',920),
    ('multiplication-rule','apply','Apply Multiplication Rule correctly to solve structured probability problems.',930),
    ('normal-distribution','analyse','Analyse multi-step problems involving Normal Distribution, including assumptions, support and derivation.',940),
    ('normal-distribution','apply','Apply Normal Distribution correctly to solve structured probability problems.',930),
    ('poisson-distribution','analyse','Analyse multi-step problems involving Poisson Distribution, including assumptions, support and derivation.',940),
    ('reproducible-workflow','analyse','Analyse multi-step problems involving Reproducible Analysis Workflow, including assumptions, support and derivation.',940),
    ('reproducible-workflow','create','Construct and defend a rigorous analytical or computational solution using Reproducible Analysis Workflow.',960),
    ('reproducible-workflow','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Reproducible Analysis Workflow.',950),
    ('reproducible-workflow','understand','Explain and interpret Reproducible Analysis Workflow in probability and statistical reasoning.',920),
    ('variance-random-variable','analyse','Analyse multi-step problems involving Variance of a Random Variable, including assumptions, support and derivation.',940),
    ('variance-random-variable','apply','Apply Variance of a Random Variable correctly to solve structured probability problems.',930),
    ('variance-random-variable','evaluate','Evaluate the validity of reasoning, approximations or modelling choices involving Variance of a Random Variable.',950)
)
insert into public.academic_learning_objectives
(concept_id,objective,objective_type,sort_order)
select c.id,s.objective,s.objective_type,s.sort_order
from objective_specs s
join public.academic_concepts c on c.slug=s.concept_slug
on conflict (concept_id,objective) do update
set objective_type=excluded.objective_type,
    sort_order=excluded.sort_order;

-- ============================================================
-- 4. CANONICAL QUESTIONS / PROMPTS
-- ============================================================

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q01',
  'Events and complements',
  $q001_prompt$A fair six-sided die is rolled once. Let A = {2,4,6}. Which set is Aᶜ?$q001_prompt$,
  'multiple_choice',1,'understand',2,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q02',
  'Addition rule with overlap',
  $q002_prompt$If P(A)=0.55, P(B)=0.40 and P(A∩B)=0.20, calculate P(A∪B).$q002_prompt$,
  'calculation',2,'apply',3,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q03',
  'Conditional probability denominator',
  $q003_prompt$In a group of 200 students, 80 study statistics, 50 study programming and 30 study both. Find P(programming | statistics).$q003_prompt$,
  'calculation',2,'apply',3,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q04',
  'Independence criterion',
  $q004_prompt$Which equality is sufficient to establish independence of events A and B when both have positive probability?$q004_prompt$,
  'multiple_choice',2,'understand',2,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q05',
  'Bayes update',
  $q005_prompt$A disease has prevalence 0.10. A test has sensitivity 0.90 and false-positive rate 0.20. Find P(D | +).$q005_prompt$,
  'calculation',3,'apply',4,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q06',
  'Recognising a discrete random variable',
  $q006_prompt$Which variable is naturally modelled as a discrete random variable?$q006_prompt$,
  'multiple_choice',1,'understand',2,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q07',
  'Expected value from a PMF',
  $q007_prompt$X has P(X=0)=0.2, P(X=1)=0.5 and P(X=2)=0.3. Find E[X].$q007_prompt$,
  'calculation',2,'apply',3,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q08',
  'Variance from moments',
  $q008_prompt$Suppose E[X]=2 and E[X²]=6. Find Var(X).$q008_prompt$,
  'calculation',2,'apply',3,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q09',
  'Binomial model recognition',
  $q009_prompt$Which situation is best modelled by a Binomial distribution?$q009_prompt$,
  'multiple_choice',2,'understand',2,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q10',
  'Normal standardisation',
  $q010_prompt$If X ~ N(100,15²), calculate the z-score for X=130.$q010_prompt$,
  'calculation',2,'apply',3,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q11',
  'Meaning of the CLT',
  $q011_prompt$Which statement best captures the classical Central Limit Theorem for iid observations with finite variance?$q011_prompt$,
  'multiple_choice',2,'understand',3,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-diag-q12',
  'Reproducible simulation',
  $q012_prompt$What is the main reason to set a random seed before a Monte Carlo simulation used for teaching or validation?$q012_prompt$,
  'multiple_choice',1,'understand',3,1,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Probability Foundations Diagnostic. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps1-q01',
  'Set algebra and inclusion–exclusion',
  $q013_prompt$In a cohort P(A)=0.48, P(B)=0.35 and P(A∩B)=0.18. Find (i) P(A∪B), (ii) P(Aᶜ∩B), and (iii) P((A∪B)ᶜ).$q013_prompt$,
  'calculation',2,'apply',12,5,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: Foundations & Conditioning. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps1-q02',
  'Counting without replacement',
  $q014_prompt$A committee of 4 is selected uniformly from 7 statisticians and 5 programmers. Find the probability that exactly 2 statisticians and 2 programmers are selected.$q014_prompt$,
  'calculation',3,'apply',15,5,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: Foundations & Conditioning. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps1-q03',
  'Conditional probability from a table',
  $q015_prompt$A screening study records 48 diseased and 152 non-diseased people. Among them, 42 diseased and 30 non-diseased people test positive. Find P(D|+), P(+|D), and P(Dᶜ|+).$q015_prompt$,
  'calculation',3,'apply',14,6,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: Foundations & Conditioning. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps1-q04',
  'Multiplication rule along a path',
  $q016_prompt$A component passes stage 1 with probability 0.95. Conditional on passing stage 1, it passes stage 2 with probability 0.92. Conditional on passing both, it passes stage 3 with probability 0.90. Find the probability it passes all three stages.$q016_prompt$,
  'calculation',3,'apply',14,6,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: Foundations & Conditioning. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps1-q05',
  'Testing independence',
  $q017_prompt$Events A and B satisfy P(A)=0.40, P(B)=0.30 and P(A∩B)=0.15. Determine whether A and B are independent. Also determine whether A and B are mutually exclusive, and explain why these are different concepts.$q017_prompt$,
  'extended_response',3,'analyse',15,7,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: Foundations & Conditioning. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps1-q06',
  'Bayes theorem in screening',
  $q018_prompt$A condition has prevalence 0.04. A test has sensitivity 0.95 and specificity 0.90. Find the positive predictive value P(D|+).$q018_prompt$,
  'calculation',4,'apply',18,7,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: Foundations & Conditioning. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps1-q07',
  'Law of total probability',
  $q019_prompt$A factory has three lines producing 25%, 35% and 40% of output. Their defect rates are 1%, 2% and 4% respectively. Find the overall defect probability and the probability that a randomly selected defective item came from line 3.$q019_prompt$,
  'calculation',4,'analyse',16,7,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: Foundations & Conditioning. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps1-q08',
  'Sequential evidence and Bayes',
  $q020_prompt$A prior probability of a hypothesis is 0.20. Evidence E has likelihood P(E|H)=0.80 and P(E|Hᶜ)=0.25. (i) Compute P(H|E). (ii) Explain how the posterior would change if E were less discriminating, with P(E|H)=0.55 and P(E|Hᶜ)=0.45, without doing all arithmetic.$q020_prompt$,
  'extended_response',5,'evaluate',16,7,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: Foundations & Conditioning. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps2-q01',
  'Valid PMF and normalising constant',
  $q021_prompt$For X∈{1,2,3,4}, let P(X=x)=c x. Find c and P(X≥3).$q021_prompt$,
  'calculation',3,'apply',15,6,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Random Variables & Distributions. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps2-q02',
  'Expectation and variance of a discrete law',
  $q022_prompt$Let P(X=0)=0.1, P(X=1)=0.3, P(X=2)=0.4, P(X=3)=0.2. Find E[X], E[X²], and Var(X).$q022_prompt$,
  'calculation',3,'apply',18,7,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Random Variables & Distributions. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps2-q03',
  'Binomial tail probability',
  $q023_prompt$A quality check has independent defect probability p=0.08 per item. For 20 items, find the probability of at most one defect.$q023_prompt$,
  'calculation',3,'apply',18,7,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Random Variables & Distributions. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps2-q04',
  'Poisson waiting-count relationship',
  $q024_prompt$Calls arrive according to a Poisson process at rate 3 per hour. Find (i) P(no calls in 30 minutes), (ii) P(at least 2 calls in 1 hour), and (iii) the expected number in 2.5 hours.$q024_prompt$,
  'calculation',4,'analyse',20,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Random Variables & Distributions. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps2-q05',
  'PDF to CDF and interval probability',
  $q025_prompt$A continuous variable has density f(x)=2x for 0<x<1 and 0 otherwise. Derive F(x) for all x and find P(0.25<X<0.75).$q025_prompt$,
  'calculation',4,'analyse',20,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Random Variables & Distributions. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps2-q06',
  'Exponential memorylessness',
  $q026_prompt$A lifetime T is Exponential with rate 0.2 per hour. Given that the item has survived 5 hours, find P(T>8 | T>5) and explain the memoryless property used.$q026_prompt$,
  'extended_response',4,'analyse',18,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Random Variables & Distributions. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps2-q07',
  'Normal probability and quantile',
  $q027_prompt$Scores are N(70,10²). Find P(X>85) and the 90th percentile in terms of the standard Normal quantile z0.90.$q027_prompt$,
  'calculation',4,'apply',20,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Random Variables & Distributions. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps2-q08',
  'Choosing a distributional family',
  $q028_prompt$Three positive continuous outcomes are described: (A) waiting time to one event under a constant rate, (B) waiting time to the fourth event in a Poisson process, and (C) a roughly symmetric measurement on the whole real line. Propose an Exponential, Gamma/Erlang or Normal model for each and defend the choice.$q028_prompt$,
  'extended_response',5,'evaluate',21,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Random Variables & Distributions. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-lab-q01',
  'Inverse-transform exponential sampler',
  $q029_prompt$Write reproducible R or Python code that generates 10,000 draws from an Exponential distribution with rate 2 using inverse-transform sampling from Uniform(0,1) values. Report the empirical mean and compare it with theory.$q029_prompt$,
  'code',3,'create',30,6,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Computational Probability Lab. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-lab-q02',
  'Monte Carlo probability and MCSE',
  $q030_prompt$Use simulation to estimate P(Z>1.5) for Z~N(0,1) with at least 100,000 draws. Report the estimate, Monte Carlo standard error, a 95% Monte Carlo interval, and the theoretical value for comparison.$q030_prompt$,
  'code',4,'analyse',35,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Computational Probability Lab. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-lab-q03',
  'Simulating LLN and CLT',
  $q031_prompt$Simulate Exponential(rate=1) samples for n=5, 30 and 200. For each n, repeat the experiment 5,000 times and study the distribution of the sample mean. Demonstrate both the law of large numbers and the CLT using numerical summaries and at least one plot.$q031_prompt$,
  'code',4,'analyse',40,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Computational Probability Lab. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-lab-q04',
  'Exact versus Normal approximation',
  $q032_prompt$For X~Binomial(100,0.4), compare the exact P(X≤45) with a Normal approximation both with and without continuity correction. Compute absolute errors and state which approximation is better.$q032_prompt$,
  'code',4,'evaluate',35,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Computational Probability Lab. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-lab-q05',
  'Integrated simulation validation report',
  $q033_prompt$Choose one probability model from the course (Binomial, Poisson, Exponential, Gamma or Normal). Build a reproducible simulation study that validates at least two theoretical quantities, quantifies Monte Carlo uncertainty, deliberately changes one model parameter, and explains whether the observed changes agree with theory. Submit code plus a concise technical interpretation.$q033_prompt$,
  'code',5,'create',40,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Computational Probability Lab. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q01',
  'Probability axioms and derived rule',
  $q034_prompt$Starting from probability axioms, prove that P(Aᶜ)=1−P(A). State the disjoint decomposition used.$q034_prompt$,
  'proof',3,'analyse',10,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q02',
  'Conditional probability and independence',
  $q035_prompt$P(A)=0.6, P(B)=0.5 and P(A∪B)=0.8. Find P(A∩B), P(A|B), and determine whether A and B are independent.$q035_prompt$,
  'calculation',3,'analyse',10,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q03',
  'Bayes with unequal priors',
  $q036_prompt$Machines M1 and M2 produce 70% and 30% of items. Their defect rates are 2% and 5%. Given a defective item, find the probability it came from M2.$q036_prompt$,
  'calculation',4,'apply',12,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q04',
  'Derive a discrete PMF',
  $q037_prompt$Two fair dice are rolled and X is the maximum of the two scores. Derive P(X=k) for k=1,…,6.$q037_prompt$,
  'calculation',4,'analyse',12,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q05',
  'Expectation and variance under transformation',
  $q038_prompt$If E[X]=3 and Var(X)=5, define Y=4−2X. Find E[Y] and Var(Y), with justification.$q038_prompt$,
  'calculation',4,'apply',12,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q06',
  'Binomial and Poisson comparison',
  $q039_prompt$A count X~Binomial(200,0.02). Compute its mean and variance, propose a Poisson approximation, and explain why the approximation is plausible.$q039_prompt$,
  'extended_response',4,'evaluate',12,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q07',
  'Density, CDF and median',
  $q040_prompt$A variable has density f(x)=3x² for 0<x<1. Derive its CDF and find the median.$q040_prompt$,
  'calculation',4,'analyse',12,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q08',
  'Gamma waiting time',
  $q041_prompt$Events follow a Poisson process at rate 2 per hour. Let T be the waiting time to the third event. State the distribution of T, its mean and variance.$q041_prompt$,
  'calculation',4,'apply',12,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q09',
  'Normal quantile and linear transformation',
  $q042_prompt$X~N(50,8²). Define Y=3X−10. Find the distribution of Y and its 95th percentile in terms of z0.95, then give a numerical approximation using z0.95≈1.645.$q042_prompt$,
  'calculation',4,'analyse',14,12,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-mid-q10',
  'Mixture expectation',
  $q043_prompt$A service time is Exponential(rate=1) with probability 0.7 and Exponential(rate=0.25) with probability 0.3. Find E[T] and explain why the mixture is not itself generally Exponential.$q043_prompt$,
  'extended_response',5,'analyse',14,12,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps3-q01',
  'Joint PMF, marginals and conditioning',
  $q044_prompt$A joint PMF is proportional to x+y on x,y∈{0,1}. Find the normalising constant, both marginals, and P(X=1|Y=0).$q044_prompt$,
  'calculation',4,'analyse',20,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 3: Joint Laws, Transformations & Convergence. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps3-q02',
  'Joint density over a triangle',
  $q045_prompt$Let f(x,y)=2 on 0<y<x<1 and 0 otherwise. Find f_X(x), f_Y(y), E[X], and E[Y].$q045_prompt$,
  'calculation',4,'analyse',22,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 3: Joint Laws, Transformations & Convergence. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps3-q03',
  'Independence and covariance',
  $q046_prompt$Suppose X has mean 0 and a symmetric distribution about 0, and Y=X². Show that Cov(X,Y)=0 when the relevant moments exist, but explain why X and Y are not independent unless X is degenerate in a special way.$q046_prompt$,
  'extended_response',4,'evaluate',20,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 3: Joint Laws, Transformations & Convergence. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps3-q04',
  'Many-to-one discrete transformation',
  $q047_prompt$X is uniform on {−2,−1,0,1,2}. Let Y=X². Derive the PMF of Y.$q047_prompt$,
  'calculation',4,'analyse',20,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 3: Joint Laws, Transformations & Convergence. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps3-q05',
  'Continuous transformation with two roots',
  $q048_prompt$X~Uniform(−1,1) and Y=X². Derive the CDF and PDF of Y for 0<y<1.$q048_prompt$,
  'calculation',5,'analyse',25,9,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 3: Joint Laws, Transformations & Convergence. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps3-q06',
  'Convolution of independent uniforms',
  $q049_prompt$Let X and Y be independent Uniform(0,1). Derive the PDF of S=X+Y.$q049_prompt$,
  'calculation',5,'analyse',25,9,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 3: Joint Laws, Transformations & Convergence. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps3-q07',
  'Conditional expectation and total variance',
  $q050_prompt$Let E[X|Y]=2Y+1, Var(X|Y)=3, E[Y]=4 and Var(Y)=5. Find E[X] and Var(X).$q050_prompt$,
  'calculation',5,'analyse',25,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 3: Joint Laws, Transformations & Convergence. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-ps3-q08',
  'Chebyshev and convergence in probability',
  $q051_prompt$Let X1,X2,… be iid with mean μ and variance σ²<∞. Use Chebyshev's inequality to prove that X̄_n converges in probability to μ.$q051_prompt$,
  'proof',5,'evaluate',23,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 3: Joint Laws, Transformations & Convergence. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q01',
  'Probability rules under overlap',
  $q052_prompt$P(A)=0.62, P(B)=0.41 and P(A∩B)=0.25. Find P(A∪B), P(Aᶜ∩B) and P(Aᶜ∩Bᶜ).$q052_prompt$,
  'calculation',3,'apply',10,6,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q02',
  'Bayes posterior odds',
  $q053_prompt$Prior odds for H are 1:4. Evidence E has likelihood ratio P(E|H)/P(E|Hᶜ)=6. Find the posterior odds and posterior probability of H.$q053_prompt$,
  'calculation',4,'analyse',10,6,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q03',
  'Discrete distribution synthesis',
  $q054_prompt$A rare-event count has mean 5 and variance close to 5. Explain why a Poisson model is plausible, state its PMF, and give P(X=0) and P(X≥1).$q054_prompt$,
  'extended_response',4,'analyse',14,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q04',
  'Continuous family comparison',
  $q055_prompt$Compare Exponential, Gamma and Normal models for waiting-time or measurement data. Give one defining structural feature of each and one situation in which each would be inappropriate.$q055_prompt$,
  'extended_response',4,'evaluate',14,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q05',
  'Expectation, variance and indicators',
  $q056_prompt$Let I1,…,I20 be indicators of events with P(Ij=1)=0.3, not necessarily independent. Let N=ΣIj. Find E[N]. If the indicators are additionally independent, find Var(N).$q056_prompt$,
  'calculation',4,'analyse',14,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q06',
  'Joint law and independence',
  $q057_prompt$A joint density is f(x,y)=4xy on 0<x<1, 0<y<1. Find both marginals and determine whether X and Y are independent.$q057_prompt$,
  'calculation',4,'analyse',14,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q07',
  'Transformation of a continuous variable',
  $q058_prompt$X has density f_X(x)=e^(−x) for x>0. Let Y=e^(−X). Derive the distribution of Y.$q058_prompt$,
  'calculation',5,'analyse',15,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q08',
  'Sums and generating functions',
  $q059_prompt$Let X~Poisson(λ1) and Y~Poisson(λ2) independently. Show that X+Y is Poisson(λ1+λ2) using a generating-function argument or another rigorous derivation.$q059_prompt$,
  'extended_response',5,'analyse',15,8,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q09',
  'Conditional expectation and variance decomposition',
  $q060_prompt$Y has E[Y]=1 and Var(Y)=2. Conditional on Y, X has E[X|Y]=3Y and Var(X|Y)=Y²+1. Find E[X] and Var(X).$q060_prompt$,
  'calculation',5,'analyse',18,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q10',
  'Jensen, Markov and convergence reasoning',
  $q061_prompt$State Jensen's inequality for a convex function. Then explain why Markov's inequality can be applied to the nonnegative random variable (X−μ)² to obtain Chebyshev's inequality.$q061_prompt$,
  'extended_response',5,'evaluate',18,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q11',
  'LLN, CLT and continuity correction',
  $q062_prompt$For X~Binomial(400,0.3), approximate P(X≤130) using a Normal approximation with continuity correction. Also state what the LLN says about X/400 as the number of Bernoulli trials grows.$q062_prompt$,
  'calculation',5,'evaluate',18,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-final-q12',
  'Integrated modelling and simulation defence',
  $q063_prompt$You are given a positive right-skewed duration variable. Propose a probability-modelling workflow that uses theory and simulation to compare an Exponential and Gamma model. Include parameter interpretation, at least two diagnostics, and a reproducibility requirement.$q063_prompt$,
  'extended_response',5,'create',20,10,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q01',
  'Conditional probability versus independence',
  $q064_prompt$Explain the difference between conditional probability and independence. Give a numerical or conceptual example where conditioning changes a probability.$q064_prompt$,
  'extended_response',4,'understand',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q02',
  'Defend Bayes'' theorem',
  $q065_prompt$State Bayes' theorem, explain what each term represents, and defend why the denominator is needed.$q065_prompt$,
  'extended_response',4,'analyse',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q03',
  'PMF, PDF and CDF',
  $q066_prompt$Distinguish PMF, PDF and CDF. Explain why a continuous PDF value is not itself a point probability.$q066_prompt$,
  'extended_response',4,'understand',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q04',
  'Expectation and variance defence',
  $q067_prompt$Explain linearity of expectation and why Var(aX+b)=a²Var(X). State one common mistake students make with these rules.$q067_prompt$,
  'extended_response',4,'analyse',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q05',
  'Joint support and independence',
  $q068_prompt$Why must support geometry be checked when testing independence from a joint density? Give an example of a support shape that immediately prevents non-degenerate independence.$q068_prompt$,
  'extended_response',4,'evaluate',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q06',
  'Choosing transformation tools',
  $q069_prompt$Compare the CDF method, Jacobian method, convolution and generating functions. When would you choose each?$q069_prompt$,
  'extended_response',5,'evaluate',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q07',
  'Conditional expectation and total variance',
  $q070_prompt$Explain E[X|Y] as a random variable and interpret Var(X)=E[Var(X|Y)]+Var(E[X|Y]).$q070_prompt$,
  'extended_response',5,'analyse',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q08',
  'Modes of convergence, LLN and CLT',
  $q071_prompt$Distinguish convergence in probability from convergence in distribution. Then explain which idea is central to the WLLN and which to the classical CLT.$q071_prompt$,
  'extended_response',5,'evaluate',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q09',
  'Normal approximation and continuity correction',
  $q072_prompt$Explain continuity correction when approximating a Binomial probability by a Normal distribution. Give the boundary used for P(X≤k).$q072_prompt$,
  'extended_response',5,'apply',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,estimated_minutes,marks,lifecycle_status,source_note,review_notes)
values(
  'stat-ug-101-assessment-viva-q10',
  'Simulation as model checking',
  $q073_prompt$Explain how Monte Carlo simulation can validate a theoretical probability calculation without proving the theorem. Include Monte Carlo error and reproducibility.$q073_prompt$,
  'extended_response',5,'evaluate',4,4,'draft',
  'MAT STAT-UG-101 Assessment Architecture v1 · original canonical item for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
  'Draft assessment item. Validate mathematical accuracy, notation, rubric, accessibility and delivery conditions before approval.'
)
on conflict(slug) do update
set title=excluded.title,
    prompt=excluded.prompt,
    question_type=excluded.question_type,
    difficulty=excluded.difficulty,
    cognitive_level=excluded.cognitive_level,
    estimated_minutes=excluded.estimated_minutes,
    marks=excluded.marks,
    lifecycle_status='draft',
    source_note=excluded.source_note,
    review_notes=excluded.review_notes,
    reviewed_at=null,
    updated_at=now();

-- ============================================================
-- 5. CONCEPT + OBJECTIVE ALIGNMENT
-- ============================================================

delete from public.academic_question_objectives aqo
using public.academic_questions q
where aqo.question_id=q.id and q.slug like 'stat-ug-101-assessment-%';

delete from public.academic_question_concepts aqc
using public.academic_questions q
where aqc.question_id=q.id and q.slug like 'stat-ug-101-assessment-%';

with mappings(question_slug,concept_slug) as (
  values
    ('stat-ug-101-assessment-diag-q01','addition-rule'),
    ('stat-ug-101-assessment-diag-q02','addition-rule'),
    ('stat-ug-101-assessment-diag-q03','conditional-probability'),
    ('stat-ug-101-assessment-diag-q04','independence'),
    ('stat-ug-101-assessment-diag-q05','bayes-theorem'),
    ('stat-ug-101-assessment-diag-q06','discrete-random-variable'),
    ('stat-ug-101-assessment-diag-q07','expected-value'),
    ('stat-ug-101-assessment-diag-q08','variance-random-variable'),
    ('stat-ug-101-assessment-diag-q09','binomial-distribution'),
    ('stat-ug-101-assessment-diag-q10','normal-distribution'),
    ('stat-ug-101-assessment-diag-q11','central-limit-theorem'),
    ('stat-ug-101-assessment-diag-q12','reproducible-workflow'),
    ('stat-ug-101-assessment-ps1-q01','addition-rule'),
    ('stat-ug-101-assessment-ps1-q02','addition-rule'),
    ('stat-ug-101-assessment-ps1-q03','conditional-probability'),
    ('stat-ug-101-assessment-ps1-q04','multiplication-rule'),
    ('stat-ug-101-assessment-ps1-q05','independence'),
    ('stat-ug-101-assessment-ps1-q06','bayes-theorem'),
    ('stat-ug-101-assessment-ps1-q07','conditional-probability'),
    ('stat-ug-101-assessment-ps1-q08','bayes-theorem'),
    ('stat-ug-101-assessment-ps2-q01','discrete-random-variable'),
    ('stat-ug-101-assessment-ps2-q02','expected-value'),
    ('stat-ug-101-assessment-ps2-q03','binomial-distribution'),
    ('stat-ug-101-assessment-ps2-q04','poisson-distribution'),
    ('stat-ug-101-assessment-ps2-q05','continuous-random-variable'),
    ('stat-ug-101-assessment-ps2-q06','exponential-distribution'),
    ('stat-ug-101-assessment-ps2-q07','normal-distribution'),
    ('stat-ug-101-assessment-ps2-q08','gamma-distribution'),
    ('stat-ug-101-assessment-lab-q01','reproducible-workflow'),
    ('stat-ug-101-assessment-lab-q02','reproducible-workflow'),
    ('stat-ug-101-assessment-lab-q03','central-limit-theorem'),
    ('stat-ug-101-assessment-lab-q04','binomial-distribution'),
    ('stat-ug-101-assessment-lab-q05','reproducible-workflow'),
    ('stat-ug-101-assessment-mid-q01','addition-rule'),
    ('stat-ug-101-assessment-mid-q02','independence'),
    ('stat-ug-101-assessment-mid-q03','bayes-theorem'),
    ('stat-ug-101-assessment-mid-q04','discrete-random-variable'),
    ('stat-ug-101-assessment-mid-q05','variance-random-variable'),
    ('stat-ug-101-assessment-mid-q06','binomial-distribution'),
    ('stat-ug-101-assessment-mid-q07','continuous-random-variable'),
    ('stat-ug-101-assessment-mid-q08','gamma-distribution'),
    ('stat-ug-101-assessment-mid-q09','normal-distribution'),
    ('stat-ug-101-assessment-mid-q10','expected-value'),
    ('stat-ug-101-assessment-ps3-q01','independence'),
    ('stat-ug-101-assessment-ps3-q02','continuous-random-variable'),
    ('stat-ug-101-assessment-ps3-q03','independence'),
    ('stat-ug-101-assessment-ps3-q04','discrete-random-variable'),
    ('stat-ug-101-assessment-ps3-q05','continuous-random-variable'),
    ('stat-ug-101-assessment-ps3-q06','continuous-random-variable'),
    ('stat-ug-101-assessment-ps3-q07','expected-value'),
    ('stat-ug-101-assessment-ps3-q08','estimator-consistency'),
    ('stat-ug-101-assessment-final-q01','addition-rule'),
    ('stat-ug-101-assessment-final-q02','bayes-theorem'),
    ('stat-ug-101-assessment-final-q03','poisson-distribution'),
    ('stat-ug-101-assessment-final-q04','exponential-distribution'),
    ('stat-ug-101-assessment-final-q05','expected-value'),
    ('stat-ug-101-assessment-final-q06','independence'),
    ('stat-ug-101-assessment-final-q07','continuous-random-variable'),
    ('stat-ug-101-assessment-final-q08','expected-value'),
    ('stat-ug-101-assessment-final-q09','variance-random-variable'),
    ('stat-ug-101-assessment-final-q10','variance-random-variable'),
    ('stat-ug-101-assessment-final-q11','central-limit-theorem'),
    ('stat-ug-101-assessment-final-q12','reproducible-workflow'),
    ('stat-ug-101-assessment-viva-q01','independence'),
    ('stat-ug-101-assessment-viva-q02','bayes-theorem'),
    ('stat-ug-101-assessment-viva-q03','continuous-random-variable'),
    ('stat-ug-101-assessment-viva-q04','variance-random-variable'),
    ('stat-ug-101-assessment-viva-q05','independence'),
    ('stat-ug-101-assessment-viva-q06','continuous-random-variable'),
    ('stat-ug-101-assessment-viva-q07','expected-value'),
    ('stat-ug-101-assessment-viva-q08','central-limit-theorem'),
    ('stat-ug-101-assessment-viva-q09','central-limit-theorem'),
    ('stat-ug-101-assessment-viva-q10','reproducible-workflow')
)
insert into public.academic_question_concepts
(question_id,concept_id,is_primary,sort_order)
select q.id,c.id,true,10
from mappings m
join public.academic_questions q on q.slug=m.question_slug
join public.academic_concepts c on c.slug=m.concept_slug;

with mappings(question_slug,concept_slug,objective) as (
  values
    ('stat-ug-101-assessment-diag-q01','addition-rule','Explain and interpret Addition Rule in probability and statistical reasoning.'),
    ('stat-ug-101-assessment-diag-q02','addition-rule','Apply Addition Rule correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-diag-q03','conditional-probability','Apply Conditional Probability correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-diag-q04','independence','Explain and interpret Statistical Independence in probability and statistical reasoning.'),
    ('stat-ug-101-assessment-diag-q05','bayes-theorem','Apply Bayes Theorem correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-diag-q06','discrete-random-variable','Explain and interpret Discrete Random Variable in probability and statistical reasoning.'),
    ('stat-ug-101-assessment-diag-q07','expected-value','Apply Expected Value correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-diag-q08','variance-random-variable','Apply Variance of a Random Variable correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-diag-q09','binomial-distribution','Explain and interpret Binomial Distribution in probability and statistical reasoning.'),
    ('stat-ug-101-assessment-diag-q10','normal-distribution','Apply Normal Distribution correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-diag-q11','central-limit-theorem','Explain and interpret Central Limit Theorem in probability and statistical reasoning.'),
    ('stat-ug-101-assessment-diag-q12','reproducible-workflow','Explain and interpret Reproducible Analysis Workflow in probability and statistical reasoning.'),
    ('stat-ug-101-assessment-ps1-q01','addition-rule','Apply Addition Rule correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps1-q02','addition-rule','Apply Addition Rule correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps1-q03','conditional-probability','Apply Conditional Probability correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps1-q04','multiplication-rule','Apply Multiplication Rule correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps1-q05','independence','Analyse multi-step problems involving Statistical Independence, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps1-q06','bayes-theorem','Apply Bayes Theorem correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps1-q07','conditional-probability','Analyse multi-step problems involving Conditional Probability, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps1-q08','bayes-theorem','Evaluate the validity of reasoning, approximations or modelling choices involving Bayes Theorem.'),
    ('stat-ug-101-assessment-ps2-q01','discrete-random-variable','Apply Discrete Random Variable correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps2-q02','expected-value','Apply Expected Value correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps2-q03','binomial-distribution','Apply Binomial Distribution correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps2-q04','poisson-distribution','Analyse multi-step problems involving Poisson Distribution, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps2-q05','continuous-random-variable','Analyse multi-step problems involving Continuous Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps2-q06','exponential-distribution','Analyse multi-step problems involving Exponential Distribution, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps2-q07','normal-distribution','Apply Normal Distribution correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-ps2-q08','gamma-distribution','Evaluate the validity of reasoning, approximations or modelling choices involving Gamma Distribution.'),
    ('stat-ug-101-assessment-lab-q01','reproducible-workflow','Construct and defend a rigorous analytical or computational solution using Reproducible Analysis Workflow.'),
    ('stat-ug-101-assessment-lab-q02','reproducible-workflow','Analyse multi-step problems involving Reproducible Analysis Workflow, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-lab-q03','central-limit-theorem','Analyse multi-step problems involving Central Limit Theorem, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-lab-q04','binomial-distribution','Evaluate the validity of reasoning, approximations or modelling choices involving Binomial Distribution.'),
    ('stat-ug-101-assessment-lab-q05','reproducible-workflow','Construct and defend a rigorous analytical or computational solution using Reproducible Analysis Workflow.'),
    ('stat-ug-101-assessment-mid-q01','addition-rule','Analyse multi-step problems involving Addition Rule, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-mid-q02','independence','Analyse multi-step problems involving Statistical Independence, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-mid-q03','bayes-theorem','Apply Bayes Theorem correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-mid-q04','discrete-random-variable','Analyse multi-step problems involving Discrete Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-mid-q05','variance-random-variable','Apply Variance of a Random Variable correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-mid-q06','binomial-distribution','Evaluate the validity of reasoning, approximations or modelling choices involving Binomial Distribution.'),
    ('stat-ug-101-assessment-mid-q07','continuous-random-variable','Analyse multi-step problems involving Continuous Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-mid-q08','gamma-distribution','Apply Gamma Distribution correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-mid-q09','normal-distribution','Analyse multi-step problems involving Normal Distribution, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-mid-q10','expected-value','Analyse multi-step problems involving Expected Value, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps3-q01','independence','Analyse multi-step problems involving Statistical Independence, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps3-q02','continuous-random-variable','Analyse multi-step problems involving Continuous Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps3-q03','independence','Evaluate the validity of reasoning, approximations or modelling choices involving Statistical Independence.'),
    ('stat-ug-101-assessment-ps3-q04','discrete-random-variable','Analyse multi-step problems involving Discrete Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps3-q05','continuous-random-variable','Analyse multi-step problems involving Continuous Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps3-q06','continuous-random-variable','Analyse multi-step problems involving Continuous Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps3-q07','expected-value','Analyse multi-step problems involving Expected Value, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-ps3-q08','estimator-consistency','Evaluate the validity of reasoning, approximations or modelling choices involving Consistency.'),
    ('stat-ug-101-assessment-final-q01','addition-rule','Apply Addition Rule correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-final-q02','bayes-theorem','Analyse multi-step problems involving Bayes Theorem, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-final-q03','poisson-distribution','Analyse multi-step problems involving Poisson Distribution, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-final-q04','exponential-distribution','Evaluate the validity of reasoning, approximations or modelling choices involving Exponential Distribution.'),
    ('stat-ug-101-assessment-final-q05','expected-value','Analyse multi-step problems involving Expected Value, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-final-q06','independence','Analyse multi-step problems involving Statistical Independence, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-final-q07','continuous-random-variable','Analyse multi-step problems involving Continuous Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-final-q08','expected-value','Analyse multi-step problems involving Expected Value, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-final-q09','variance-random-variable','Analyse multi-step problems involving Variance of a Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-final-q10','variance-random-variable','Evaluate the validity of reasoning, approximations or modelling choices involving Variance of a Random Variable.'),
    ('stat-ug-101-assessment-final-q11','central-limit-theorem','Evaluate the validity of reasoning, approximations or modelling choices involving Central Limit Theorem.'),
    ('stat-ug-101-assessment-final-q12','reproducible-workflow','Construct and defend a rigorous analytical or computational solution using Reproducible Analysis Workflow.'),
    ('stat-ug-101-assessment-viva-q01','independence','Explain and interpret Statistical Independence in probability and statistical reasoning.'),
    ('stat-ug-101-assessment-viva-q02','bayes-theorem','Analyse multi-step problems involving Bayes Theorem, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-viva-q03','continuous-random-variable','Explain and interpret Continuous Random Variable in probability and statistical reasoning.'),
    ('stat-ug-101-assessment-viva-q04','variance-random-variable','Analyse multi-step problems involving Variance of a Random Variable, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-viva-q05','independence','Evaluate the validity of reasoning, approximations or modelling choices involving Statistical Independence.'),
    ('stat-ug-101-assessment-viva-q06','continuous-random-variable','Evaluate the validity of reasoning, approximations or modelling choices involving Continuous Random Variable.'),
    ('stat-ug-101-assessment-viva-q07','expected-value','Analyse multi-step problems involving Expected Value, including assumptions, support and derivation.'),
    ('stat-ug-101-assessment-viva-q08','central-limit-theorem','Evaluate the validity of reasoning, approximations or modelling choices involving Central Limit Theorem.'),
    ('stat-ug-101-assessment-viva-q09','central-limit-theorem','Apply Central Limit Theorem correctly to solve structured probability problems.'),
    ('stat-ug-101-assessment-viva-q10','reproducible-workflow','Evaluate the validity of reasoning, approximations or modelling choices involving Reproducible Analysis Workflow.')
)
insert into public.academic_question_objectives
(question_id,learning_objective_id)
select q.id,o.id
from mappings m
join public.academic_questions q on q.slug=m.question_slug
join public.academic_concepts c on c.slug=m.concept_slug
join public.academic_learning_objectives o on o.concept_id=c.id and o.objective=m.objective;

-- ============================================================
-- 6. MCQ OPTIONS WITH EXPLANATIONS
-- ============================================================

delete from public.academic_question_options o
using public.academic_questions q
where o.question_id=q.id and q.slug like 'stat-ug-101-assessment-%';

with options(question_slug,option_key,option_text,is_correct,explanation,sort_order) as (
  values
    ('stat-ug-101-assessment-diag-q01','A','{2,4,6}',false,'This is A, not Aᶜ.',10),
    ('stat-ug-101-assessment-diag-q01','B','{1,3,5}',true,'Correct complement.',20),
    ('stat-ug-101-assessment-diag-q01','C','{1,2,3}',false,'Not the complement.',30),
    ('stat-ug-101-assessment-diag-q01','D','{4,5,6}',false,'Contains outcomes in A.',40),
    ('stat-ug-101-assessment-diag-q04','A','P(A∩B)=0',false,'That is mutual exclusivity in general.',10),
    ('stat-ug-101-assessment-diag-q04','B','P(A∩B)=P(A)P(B)',true,'Correct.',20),
    ('stat-ug-101-assessment-diag-q04','C','P(A∪B)=1',false,'Not sufficient.',30),
    ('stat-ug-101-assessment-diag-q04','D','P(A|B)=0',false,'Usually indicates dependence if P(A)>0.',40),
    ('stat-ug-101-assessment-diag-q06','A','Exact waiting time in minutes',false,'Typically continuous.',10),
    ('stat-ug-101-assessment-diag-q06','B','Body temperature',false,'Typically continuous.',20),
    ('stat-ug-101-assessment-diag-q06','C','Number of calls arriving in one hour',true,'A count.',30),
    ('stat-ug-101-assessment-diag-q06','D','Battery lifetime',false,'Typically continuous.',40),
    ('stat-ug-101-assessment-diag-q09','A','Time until the first success',false,'Waiting-time model.',10),
    ('stat-ug-101-assessment-diag-q09','B','Number of events in a time interval at a constant rate',false,'Poisson-type model.',20),
    ('stat-ug-101-assessment-diag-q09','C','Number of successes in 20 independent trials with constant success probability',true,'Binomial.',30),
    ('stat-ug-101-assessment-diag-q09','D','Positive continuous lifetime with constant hazard',false,'Exponential-type model.',40),
    ('stat-ug-101-assessment-diag-q11','A','Every observation becomes normally distributed as n grows',false,'The observation distribution does not change.',10),
    ('stat-ug-101-assessment-diag-q11','B','The sample mean converges almost surely to zero',false,'Not the CLT.',20),
    ('stat-ug-101-assessment-diag-q11','C','The standardised sample mean converges in distribution to a standard Normal law',true,'Correct.',30),
    ('stat-ug-101-assessment-diag-q11','D','The sample variance must converge to one',false,'Unrelated.',40),
    ('stat-ug-101-assessment-diag-q12','A','To eliminate Monte Carlo error',false,'Sampling error remains.',10),
    ('stat-ug-101-assessment-diag-q12','B','To make the pseudo-random sequence reproducible',true,'Correct.',20),
    ('stat-ug-101-assessment-diag-q12','C','To force Normality',false,'The seed does not change the model.',30),
    ('stat-ug-101-assessment-diag-q12','D','To increase sample size',false,'Sample size is chosen separately.',40)
)
insert into public.academic_question_options
(question_id,option_key,option_text,is_correct,explanation,sort_order)
select q.id,o.option_key,o.option_text,o.is_correct,o.explanation,o.sort_order
from options o
join public.academic_questions q on q.slug=o.question_slug;

-- ============================================================
-- 7. CANONICAL HINTS (AUTHORING / REMEDIATION METADATA)
-- ============================================================

delete from public.academic_question_hints h
using public.academic_questions q
where h.question_id=q.id and q.slug like 'stat-ug-101-assessment-%';

with hints(question_slug,hint_text,hint_level,sort_order) as (
  values
    ('stat-ug-101-assessment-diag-q01',$h001$Write the full sample space first, then remove A.$h001$,1,10),
    ('stat-ug-101-assessment-diag-q02',$h002$Use inclusion–exclusion for two events.$h002$,1,10),
    ('stat-ug-101-assessment-diag-q03',$h003$The conditioning event supplies the denominator.$h003$,1,10),
    ('stat-ug-101-assessment-diag-q04',$h004$Independence is a product condition.$h004$,1,10),
    ('stat-ug-101-assessment-diag-q05',$h005$Compute the total probability of a positive test first.$h005$,1,10),
    ('stat-ug-101-assessment-diag-q06',$h006$Look for a countable support.$h006$,1,10),
    ('stat-ug-101-assessment-diag-q07',$h007$Use Σ x p(x).$h007$,1,10),
    ('stat-ug-101-assessment-diag-q08',$h008$Use the computational identity for variance.$h008$,1,10),
    ('stat-ug-101-assessment-diag-q09',$h009$Check fixed n, two outcomes, independence and constant p.$h009$,1,10),
    ('stat-ug-101-assessment-diag-q10',$h010$Subtract the mean and divide by the standard deviation.$h010$,1,10),
    ('stat-ug-101-assessment-diag-q11',$h011$Identify the random quantity being standardised.$h011$,1,10),
    ('stat-ug-101-assessment-diag-q12',$h012$Separate reproducibility from accuracy.$h012$,1,10),
    ('stat-ug-101-assessment-ps1-q01',$h013$Sketch a Venn diagram and label the overlap.$h013$,1,10),
    ('stat-ug-101-assessment-ps1-q02',$h014$Count unordered committees in numerator and denominator.$h014$,1,10),
    ('stat-ug-101-assessment-ps1-q03',$h015$Write the relevant conditioned subgroup total before each fraction.$h015$,1,10),
    ('stat-ug-101-assessment-ps1-q04',$h016$Follow one path through the probability tree and multiply along it.$h016$,1,10),
    ('stat-ug-101-assessment-ps1-q05',$h017$Check both P(A∩B)=P(A)P(B) and P(A∩B)=0 separately.$h017$,1,10),
    ('stat-ug-101-assessment-ps1-q06',$h018$Translate specificity into P(+|Dᶜ) before applying Bayes.$h018$,1,10),
    ('stat-ug-101-assessment-ps1-q07',$h019$Partition by production line, then update after observing a defect.$h019$,1,10),
    ('stat-ug-101-assessment-ps1-q08',$h020$Think in terms of how strongly the evidence separates H from Hᶜ.$h020$,1,10),
    ('stat-ug-101-assessment-ps2-q01',$h021$Normalise before calculating any event probability.$h021$,1,10),
    ('stat-ug-101-assessment-ps2-q02',$h022$Make separate columns for x, x² and probabilities.$h022$,1,10),
    ('stat-ug-101-assessment-ps2-q03',$h023$Write the two Binomial mass terms separately.$h023$,1,10),
    ('stat-ug-101-assessment-ps2-q04',$h024$Scale the Poisson mean by the interval length first.$h024$,1,10),
    ('stat-ug-101-assessment-ps2-q05',$h025$Integrate the density from the left edge of its support.$h025$,1,10),
    ('stat-ug-101-assessment-ps2-q06',$h026$Translate the condition into an additional 3 hours of survival.$h026$,1,10),
    ('stat-ug-101-assessment-ps2-q07',$h027$Keep probability and quantile calculations as inverse operations.$h027$,1,10),
    ('stat-ug-101-assessment-ps2-q08',$h028$Match the stochastic mechanism, not just the visual shape.$h028$,1,10),
    ('stat-ug-101-assessment-lab-q01',$h029$Start from F(x)=1−exp(−2x), set U=F(X), and solve for X.$h029$,1,10),
    ('stat-ug-101-assessment-lab-q02',$h030$Treat the simulated event indicators as Bernoulli observations.$h030$,1,10),
    ('stat-ug-101-assessment-lab-q03',$h031$Track both centre/spread of X̄_n and shape of sqrt(n)(X̄_n−1).$h031$,1,10),
    ('stat-ug-101-assessment-lab-q04',$h032$For X≤45, the continuity-corrected boundary is 45.5.$h032$,1,10),
    ('stat-ug-101-assessment-lab-q05',$h033$Write the theoretical expectations first, then design simulation outputs that can falsify or support them.$h033$,1,10),
    ('stat-ug-101-assessment-mid-q01',$h034$Express Ω as a disjoint union involving A.$h034$,1,10),
    ('stat-ug-101-assessment-mid-q02',$h035$Recover the intersection before checking factorisation.$h035$,1,10),
    ('stat-ug-101-assessment-mid-q03',$h036$Weight each defect rate by the corresponding production share.$h036$,1,10),
    ('stat-ug-101-assessment-mid-q04',$h037$Find the CDF of the maximum first.$h037$,1,10),
    ('stat-ug-101-assessment-mid-q05',$h038$Separate the location and scale effects.$h038$,1,10),
    ('stat-ug-101-assessment-mid-q06',$h039$Identify the rare-event regime and match the Binomial mean.$h039$,1,10),
    ('stat-ug-101-assessment-mid-q07',$h040$The median solves F(m)=0.5.$h040$,1,10),
    ('stat-ug-101-assessment-mid-q08',$h041$Count how many exponential inter-arrival times are summed.$h041$,1,10),
    ('stat-ug-101-assessment-mid-q09',$h042$Transform mean and standard deviation before taking the quantile.$h042$,1,10),
    ('stat-ug-101-assessment-mid-q10',$h043$Condition on which component generated the observation.$h043$,1,10),
    ('stat-ug-101-assessment-ps3-q01',$h044$Build the 2×2 joint table before marginalising.$h044$,1,10),
    ('stat-ug-101-assessment-ps3-q02',$h045$Sketch the support and read each marginal's integration limits from the sketch.$h045$,1,10),
    ('stat-ug-101-assessment-ps3-q03',$h046$Use symmetry for odd moments, then ask whether knowing X tells you Y.$h046$,1,10),
    ('stat-ug-101-assessment-ps3-q04',$h047$List the preimage of each possible Y value.$h047$,1,10),
    ('stat-ug-101-assessment-ps3-q05',$h048$For a square transformation, solve −√y≤X≤√y.$h048$,1,10),
    ('stat-ug-101-assessment-ps3-q06',$h049$Find the overlap of intervals 0<x<1 and s−1<x<s.$h049$,1,10),
    ('stat-ug-101-assessment-ps3-q07',$h050$Separate within-Y variance from variance of the conditional mean.$h050$,1,10),
    ('stat-ug-101-assessment-ps3-q08',$h051$Write the probability that defines convergence in probability and bound it.$h051$,1,10),
    ('stat-ug-101-assessment-final-q01',$h052$Partition the Venn diagram into disjoint regions.$h052$,1,10),
    ('stat-ug-101-assessment-final-q02',$h053$Bayes in odds form multiplies prior odds by the likelihood ratio.$h053$,1,10),
    ('stat-ug-101-assessment-final-q03',$h054$Use the process interpretation as well as the moment pattern.$h054$,1,10),
    ('stat-ug-101-assessment-final-q04',$h055$Compare support, mechanism and shape rather than memorising formulas.$h055$,1,10),
    ('stat-ug-101-assessment-final-q05',$h056$Linearity of expectation is unconditional; variance additivity is not.$h056$,1,10),
    ('stat-ug-101-assessment-final-q06',$h057$Independence requires both product factorisation and compatible support.$h057$,1,10),
    ('stat-ug-101-assessment-final-q07',$h058$Use a CDF method because the transformation is monotone decreasing.$h058$,1,10),
    ('stat-ug-101-assessment-final-q08',$h059$Use the fact that generating functions multiply for independent sums.$h059$,1,10),
    ('stat-ug-101-assessment-final-q09',$h060$Compute the within and between components separately.$h060$,1,10),
    ('stat-ug-101-assessment-final-q10',$h061$Choose a nonnegative transformation whose tail event equals the desired deviation event.$h061$,1,10),
    ('stat-ug-101-assessment-final-q11',$h062$Treat X as a sum of Bernoulli variables and separate approximation from convergence.$h062$,1,10),
    ('stat-ug-101-assessment-final-q12',$h063$List what each model structurally assumes before choosing diagnostics.$h063$,1,10),
    ('stat-ug-101-assessment-viva-q01',$h064$Define both ideas before giving the example.$h064$,1,10),
    ('stat-ug-101-assessment-viva-q02',$h065$Explain the numerator and denominator in words, not only symbols.$h065$,1,10),
    ('stat-ug-101-assessment-viva-q03',$h066$Include both discrete and continuous interpretations.$h066$,1,10),
    ('stat-ug-101-assessment-viva-q04',$h067$Derive variance from centred deviations rather than memorising.$h067$,1,10),
    ('stat-ug-101-assessment-viva-q05',$h068$Discuss both density factorisation and support.$h068$,1,10),
    ('stat-ug-101-assessment-viva-q06',$h069$Organise the answer by the mathematical object being transformed.$h069$,1,10),
    ('stat-ug-101-assessment-viva-q07',$h070$Use the within/between decomposition.$h070$,1,10),
    ('stat-ug-101-assessment-viva-q08',$h071$State the formal objects that converge.$h071$,1,10),
    ('stat-ug-101-assessment-viva-q09',$h072$Think of each integer mass as occupying a unit-width interval.$h072$,1,10),
    ('stat-ug-101-assessment-viva-q10',$h073$Separate mathematical truth, model assumptions and finite simulation error.$h073$,1,10)
)
insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order
from hints h
join public.academic_questions q on q.slug=h.question_slug;

-- ============================================================
-- 8. CANONICAL SOLUTIONS / MARKING GUIDANCE
-- ============================================================

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s001_final${1,3,5}$s001_final$,
  $s001_solution$The sample space is {1,2,3,4,5,6}. The complement contains every outcome not in A, so Aᶜ = {1,3,5}.$s001_solution$,
  $s001_marking$1 mark for selecting the exact complement.$s001_marking$,
  $s001_errors$Confusing the complement with A itself.$s001_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q01'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s002_final$0.75$s002_final$,
  $s002_solution$P(A∪B)=P(A)+P(B)-P(A∩B)=0.55+0.40-0.20=0.75.$s002_solution$,
  $s002_marking$1 mark for 0.75.$s002_marking$,
  $s002_errors$Failing to subtract the overlap once.$s002_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q02'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s003_final$0.375$s003_final$,
  $s003_solution$Condition on the 80 statistics students. Therefore P(programming | statistics)=30/80=0.375.$s003_solution$,
  $s003_marking$1 mark for 0.375 or 3/8.$s003_marking$,
  $s003_errors$Using 200 as the denominator; reversing the condition.$s003_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q03'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s004_final$P(A∩B)=P(A)P(B)$s004_final$,
  $s004_solution$Events A and B are independent exactly when their joint probability factorises as P(A∩B)=P(A)P(B).$s004_solution$,
  $s004_marking$1 mark for the factorisation criterion.$s004_marking$,
  $s004_errors$Confusing independence with mutual exclusivity.$s004_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q04'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s005_final$1/3$s005_final$,
  $s005_solution$P(+) = 0.90×0.10 + 0.20×0.90 = 0.27. Hence P(D | +)=0.09/0.27=1/3.$s005_solution$,
  $s005_marking$1 mark for 1/3 (about 0.333).$s005_marking$,
  $s005_errors$Using sensitivity as the posterior; omitting false positives.$s005_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q05'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s006_final$Number of calls arriving in one hour$s006_final$,
  $s006_solution$A count takes values 0,1,2,… and is therefore discrete.$s006_solution$,
  $s006_marking$1 mark for the count variable.$s006_marking$,
  $s006_errors$Selecting a continuously measured quantity.$s006_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q06'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s007_final$1.1$s007_final$,
  $s007_solution$E[X]=0×0.2+1×0.5+2×0.3=1.1.$s007_solution$,
  $s007_marking$1 mark for 1.1.$s007_marking$,
  $s007_errors$Averaging support values without probabilities.$s007_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q07'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s008_final$2$s008_final$,
  $s008_solution$Var(X)=E[X²]−(E[X])²=6−4=2.$s008_solution$,
  $s008_marking$1 mark for 2.$s008_marking$,
  $s008_errors$Subtracting E[X] instead of its square.$s008_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q08'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s009_final$Number of successes in 20 independent trials with constant success probability$s009_final$,
  $s009_solution$The Binomial model counts successes in a fixed number of independent Bernoulli trials with common success probability.$s009_solution$,
  $s009_marking$1 mark for the fixed-n, independent, constant-p setting.$s009_marking$,
  $s009_errors$Choosing a waiting-time or event-count-per-time model.$s009_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q09'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s010_final$2$s010_final$,
  $s010_solution$z=(130−100)/15=2.$s010_solution$,
  $s010_marking$1 mark for z=2.$s010_marking$,
  $s010_errors$Dividing by variance 225 rather than standard deviation 15.$s010_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q10'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s011_final$The standardised sample mean converges in distribution to a standard Normal law$s011_final$,
  $s011_solution$The CLT concerns the distribution of a properly centred and scaled sum or mean. It does not say that the original observations become Normal.$s011_solution$,
  $s011_marking$1 mark for the standardised-mean statement.$s011_marking$,
  $s011_errors$Confusing the CLT with an LLN or claiming raw data become Normal.$s011_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q11'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s012_final$To make the pseudo-random sequence reproducible$s012_final$,
  $s012_solution$A fixed seed makes the pseudo-random sequence repeatable for reruns, debugging and audit. It does not remove Monte Carlo error.$s012_solution$,
  $s012_marking$1 mark for reproducibility.$s012_marking$,
  $s012_errors$Thinking a seed removes simulation error.$s012_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-diag-q12'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s013_final$0.65; 0.17; 0.35$s013_final$,
  $s013_solution$P(A∪B)=0.48+0.35−0.18=0.65. P(Aᶜ∩B)=0.35−0.18=0.17. The complement of the union has probability 1−0.65=0.35.$s013_solution$,
  $s013_marking$2 marks union; 1 mark Aᶜ∩B; 1 mark complement; 1 mark coherent event reasoning.$s013_marking$,
  $s013_errors$Double-counting the overlap; using 1−P(A) for the last part.$s013_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps1-q01'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s014_final$14/33$s014_final$,
  $s014_solution$There are C(12,4)=495 committees. Favourable committees: C(7,2)C(5,2)=21×10=210. Probability=210/495=14/33.$s014_solution$,
  $s014_marking$2 marks denominator; 2 marks favourable count; 1 mark final probability.$s014_marking$,
  $s014_errors$Using permutations when order does not matter; adding instead of multiplying the independent selections of subgroup members.$s014_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps1-q02'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s015_final$P(D|+)=42/72=7/12; P(+|D)=42/48=7/8; P(Dᶜ|+)=30/72=5/12$s015_final$,
  $s015_solution$There are 72 positives. Thus P(D|+)=42/72=7/12, P(+|D)=42/48=7/8, and P(Dᶜ|+)=30/72=5/12.$s015_solution$,
  $s015_marking$2 marks each conditional probability with correct denominator.$s015_marking$,
  $s015_errors$Reversing conditions; using the grand total as every denominator.$s015_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps1-q03'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s016_final$0.7866$s016_final$,
  $s016_solution$Use the chain multiplication rule: 0.95×0.92×0.90=0.7866.$s016_solution$,
  $s016_marking$4 marks for the correct conditional product; 2 marks for the numerical result and interpretation.$s016_marking$,
  $s016_errors$Adding probabilities; assuming unconditional stage probabilities when conditional probabilities are supplied.$s016_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps1-q04'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s017_solution$P(A)P(B)=0.12, which is not 0.15, so the events are not independent. They are not mutually exclusive because P(A∩B)=0.15>0. Mutual exclusivity means the intersection is impossible; independence means knowledge of one event does not change the probability of the other.$s017_solution$,
  $s017_marking$2 marks factorisation check; 2 marks conclusion on independence; 1 mark mutual exclusivity; 2 marks conceptual distinction.$s017_marking$,
  $s017_errors$Calling non-zero overlap evidence of independence; treating mutual exclusivity and independence as synonyms.$s017_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps1-q05'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s018_final$0.2836 approximately$s018_final$,
  $s018_solution$P(+|D)=0.95 and P(+|Dᶜ)=0.10. P(+)=0.95×0.04+0.10×0.96=0.134. Hence P(D|+)=0.038/0.134≈0.2836.$s018_solution$,
  $s018_marking$2 marks translating specificity; 2 marks total positive probability; 2 marks Bayes numerator/denominator; 1 mark final interpretation.$s018_marking$,
  $s018_errors$Using specificity as the false-positive rate; ignoring prevalence.$s018_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps1-q06'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s019_final$P(defect)=0.0255; P(line 3|defect)=0.62745 approximately$s019_final$,
  $s019_solution$Total defect probability=0.25×0.01+0.35×0.02+0.40×0.04=0.0255. Bayes then gives 0.40×0.04/0.0255≈0.62745.$s019_solution$,
  $s019_marking$3 marks total probability; 3 marks posterior for line 3; 1 mark interpretation.$s019_marking$,
  $s019_errors$Averaging defect rates without production weights; forgetting to normalise Bayes.$s019_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps1-q07'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s020_solution$For (i), P(E)=0.8×0.2+0.25×0.8=0.36 and P(H|E)=0.16/0.36=4/9≈0.444. For (ii), likelihoods 0.55 and 0.45 are much closer, so the likelihood ratio is nearer 1; the evidence carries less information and the posterior remains closer to the prior 0.20.$s020_solution$,
  $s020_marking$4 marks exact Bayes calculation; 3 marks qualitative likelihood-ratio reasoning.$s020_marking$,
  $s020_errors$Reasoning only from the size of P(E|H); failing to compare both likelihoods.$s020_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps1-q08'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s021_final$c=0.1; P(X≥3)=0.7$s021_final$,
  $s021_solution$Normalisation gives c(1+2+3+4)=10c=1, so c=0.1. Then P(X≥3)=0.3+0.4=0.7.$s021_solution$,
  $s021_marking$3 marks normalisation; 3 marks tail probability.$s021_marking$,
  $s021_errors$Forgetting the PMF must sum to one; using c=1/4.$s021_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps2-q01'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s022_final$E[X]=1.7; E[X²]=3.7; Var(X)=0.81$s022_final$,
  $s022_solution$E[X]=0+0.3+0.8+0.6=1.7. E[X²]=0+0.3+1.6+1.8=3.7. Var(X)=3.7−1.7²=0.81.$s022_solution$,
  $s022_marking$2 marks E[X]; 2 marks E[X²]; 3 marks variance.$s022_marking$,
  $s022_errors$Computing E[X]² instead of E[X²]; arithmetic errors in weighted sums.$s022_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps2-q02'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s023_final$(0.92)^20 + 20(0.08)(0.92)^19$s023_final$,
  $s023_solution$If X~Binomial(20,0.08), then P(X≤1)=P(X=0)+P(X=1)=0.92^20+20(0.08)(0.92)^19.$s023_solution$,
  $s023_marking$2 marks model identification; 4 marks correct two terms; 1 mark final expression/numerical evaluation.$s023_marking$,
  $s023_errors$Using a Poisson formula without justification; forgetting the combinatorial factor for one defect.$s023_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps2-q03'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s024_final$(i) e^-1.5; (ii) 1−4e^-3; (iii) 7.5$s024_final$,
  $s024_solution$For 30 min λ=1.5, so P(0)=e^-1.5. For one hour λ=3, P(N≥2)=1−P(0)−P(1)=1−e^-3−3e^-3=1−4e^-3. Over 2.5 hours the mean is 3×2.5=7.5.$s024_solution$,
  $s024_marking$2 marks each probability and 2 marks mean/time scaling.$s024_marking$,
  $s024_errors$Using rate 3 for every time interval; forgetting P(1)=3e^-3.$s024_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps2-q04'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s025_final$F(x)=0 for x≤0, x² for 0<x<1, 1 for x≥1; interval probability=0.5$s025_final$,
  $s025_solution$For 0<x<1, F(x)=∫0^x 2t dt=x². Thus P(0.25<X<0.75)=0.75²−0.25²=0.5625−0.0625=0.5.$s025_solution$,
  $s025_marking$4 marks piecewise CDF; 3 marks interval calculation; 1 mark support handling.$s025_marking$,
  $s025_errors$Giving only the middle CDF formula; treating density height as probability.$s025_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps2-q05'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s026_final$e^-0.6$s026_final$,
  $s026_solution$Memorylessness gives P(T>8 | T>5)=P(T>3)=exp(−0.2×3)=e^-0.6. The remaining lifetime distribution is unchanged by the elapsed survival time.$s026_solution$,
  $s026_marking$4 marks conditional probability; 4 marks explanation of memorylessness and units.$s026_marking$,
  $s026_errors$Using exp(−0.2×8); claiming all lifetime distributions are memoryless.$s026_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps2-q06'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s027_final$P(X>85)=1−Φ(1.5); q0.90=70+10 z0.90 ≈82.82$s027_final$,
  $s027_solution$Standardise 85 to z=1.5, giving P(X>85)=1−Φ(1.5). A Normal quantile is q=μ+σz, so q0.90=70+10z0.90≈82.82.$s027_solution$,
  $s027_marking$3 marks standardisation/tail; 3 marks quantile formula; 2 marks interpretation.$s027_marking$,
  $s027_errors$Using variance instead of SD; using the lower tail for P(X>85).$s027_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps2-q07'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s028_solution$A: Exponential, because it is the waiting time to one event with constant hazard. B: Gamma/Erlang with shape 4, because it is the sum of four independent exponential waiting times under a Poisson process. C: Normal is plausible for an approximately symmetric unbounded measurement when its empirical shape supports that assumption.$s028_solution$,
  $s028_marking$2 marks per correct family and 2 marks for assumptions/limitations.$s028_marking$,
  $s028_errors$Choosing models only from variable positivity; ignoring process assumptions; assuming Normality from symmetry alone.$s028_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps2-q08'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s029_solution$If U~Uniform(0,1), then X=−log(1−U)/2 has Exponential(rate=2). Set a seed, generate 10,000 uniforms, transform them, and compute mean(X). The theoretical mean is 1/2=0.5; the empirical mean should be close, with ordinary Monte Carlo variation.$s029_solution$,
  $s029_marking$2 marks correct inverse transform; 1 seed/reproducibility; 1 code correctness; 1 empirical mean; 1 comparison with 0.5.$s029_marking$,
  $s029_errors$Using log(U)/2 without the minus sign; confusing rate and mean; omitting the seed.$s029_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-lab-q01'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s030_solution$With indicators I_i=1(Z_i>1.5), the estimate is p̂=mean(I). MCSE=sqrt[p̂(1−p̂)/N]. A simulation uncertainty interval is p̂±1.96×MCSE. Compare with 1−Φ(1.5)≈0.06681. The theoretical value should typically lie within a few MCSEs of the estimate.$s030_solution$,
  $s030_marking$2 marks reproducible simulation; 2 estimate; 2 MCSE/interval; 2 theory comparison and interpretation.$s030_marking$,
  $s030_errors$Reporting only a point estimate; confusing MCSE with the distribution SD of Z.$s030_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-lab-q02'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s031_solution$The population mean and variance are both 1. Across replications, mean( X̄_n ) should remain near 1 while SD(X̄_n) should be near 1/sqrt(n). The raw sample-mean distribution becomes increasingly concentrated around 1 (LLN) and the standardised quantity sqrt(n)(X̄_n−1) becomes approximately N(0,1) (CLT).$s031_solution$,
  $s031_marking$2 marks simulation design; 2 LLN evidence; 2 CLT standardisation/evidence; 2 interpretation distinguishing the two results.$s031_marking$,
  $s031_errors$Calling concentration alone the CLT; plotting raw means but never standardising; using one sample instead of many replications.$s031_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-lab-q03'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s032_solution$Exact probability comes from the Binomial CDF. For Y~N(40,24), the uncorrected approximation uses P(Y≤45), while the continuity-corrected approximation uses P(Y≤45.5). Compare both against the exact CDF; the continuity-corrected value should generally be closer here.$s032_solution$,
  $s032_marking$2 marks exact computation; 2 uncorrected approximation; 2 continuity-corrected approximation; 2 error comparison.$s032_marking$,
  $s032_errors$Using variance 24 as the Normal SD; applying the correction in the wrong direction.$s032_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-lab-q04'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s033_solution$A complete response states the model and parameterisation, fixes a seed, simulates enough independent draws/replications, computes two theory-versus-simulation targets, reports MCSE or repeated-run uncertainty where appropriate, changes one parameter, and interprets the resulting change using the model's mathematics. The response must separate Monte Carlo error from model assumptions.$s033_solution$,
  $s033_marking$2 marks design/reproducibility; 2 theoretical targets; 2 uncertainty quantification; 2 parameter sensitivity; 2 technical interpretation.$s033_marking$,
  $s033_errors$Producing plots without theoretical benchmarks; changing code and model simultaneously; treating one simulated dataset as proof of a theorem.$s033_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-lab-q05'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s034_solution$Because A and Aᶜ are disjoint and A∪Aᶜ=Ω, countable additivity gives P(Ω)=P(A)+P(Aᶜ). Since P(Ω)=1, rearrange to obtain P(Aᶜ)=1−P(A).$s034_solution$,
  $s034_marking$3 marks decomposition/disjointness; 3 marks axiom use; 2 marks conclusion.$s034_marking$,
  $s034_errors$Assuming the complement rule without deriving it; not stating why probabilities add.$s034_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q01'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s035_final$P(A∩B)=0.3; P(A|B)=0.6; independent$s035_final$,
  $s035_solution$Inclusion–exclusion gives intersection 0.6+0.5−0.8=0.3. Then P(A|B)=0.3/0.5=0.6=P(A). Also P(A)P(B)=0.3, so the events are independent.$s035_solution$,
  $s035_marking$3 marks intersection; 2 conditional probability; 3 independence justification.$s035_marking$,
  $s035_errors$Checking independence using P(A∪B); confusing equality P(A|B)=P(B).$s035_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q02'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s036_final$15/29 ≈ 0.5172$s036_final$,
  $s036_solution$P(D)=0.7×0.02+0.3×0.05=0.029. Hence P(M2|D)=0.3×0.05/0.029=0.015/0.029=15/29≈0.5172.$s036_solution$,
  $s036_marking$3 marks total defect probability; 4 Bayes calculation; 3 interpretation.$s036_marking$,
  $s036_errors$Ignoring production shares; comparing only defect rates.$s036_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q03'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s037_final$P(X=k)=(2k−1)/36$s037_final$,
  $s037_solution$P(X≤k)=(k/6)²=k²/36. Hence P(X=k)=P(X≤k)−P(X≤k−1)=[k²−(k−1)²]/36=(2k−1)/36.$s037_solution$,
  $s037_marking$4 marks CDF idea; 4 differencing; 2 support/normalisation.$s037_marking$,
  $s037_errors$Counting only ties; treating the maximum as uniform.$s037_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q04'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s038_final$E[Y]=−2; Var(Y)=20$s038_final$,
  $s038_solution$E[Y]=4−2E[X]=4−6=−2. Variance is invariant to shifts and scales quadratically: Var(Y)=(−2)²Var(X)=4×5=20.$s038_solution$,
  $s038_marking$4 marks expectation; 4 variance; 2 correct rules/explanation.$s038_marking$,
  $s038_errors$Adding the constant to variance; scaling variance by −2 instead of 4.$s038_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q05'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s039_solution$Mean=np=4 and variance=np(1−p)=3.92. A Poisson(λ=4) approximation is plausible because n is large, p is small, and np is moderate; the Binomial rare-event mechanism approaches a Poisson count under these conditions.$s039_solution$,
  $s039_marking$2 marks mean; 2 variance; 2 λ; 4 approximation rationale and limitation.$s039_marking$,
  $s039_errors$Setting λ=p; claiming the two distributions are identical.$s039_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q06'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s040_final$F(x)=x³ on (0,1); median=2^(-1/3) ≈0.7937$s040_final$,
  $s040_solution$For 0<x<1, F(x)=∫0^x 3t²dt=x³. The median m satisfies F(m)=0.5, so m³=0.5 and m=0.5^(1/3)=2^(-1/3).$s040_solution$,
  $s040_marking$5 marks piecewise CDF; 3 median equation; 2 final value.$s040_marking$,
  $s040_errors$Setting density equal to 0.5 instead of CDF; omitting support pieces.$s040_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q07'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s041_final$T~Gamma(shape=3, rate=2); E[T]=1.5 hours; Var(T)=0.75 hours²$s041_final$,
  $s041_solution$The third-arrival waiting time is the sum of three independent Exponential(rate=2) waiting times, so T~Gamma(shape 3, rate 2). Mean=3/2=1.5 and variance=3/2²=0.75.$s041_solution$,
  $s041_marking$4 marks distribution/parameterisation; 3 mean; 3 variance.$s041_marking$,
  $s041_errors$Using scale 2 instead of rate 2 without conversion; using shape 2.$s041_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q08'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s042_final$Y~N(140,24²); q0.95=140+24(1.645)=179.48$s042_final$,
  $s042_solution$A linear transformation of a Normal variable remains Normal. Mean=3×50−10=140 and SD=|3|×8=24. Thus q0.95=140+24z0.95≈179.48.$s042_solution$,
  $s042_marking$4 marks transformed mean/SD; 4 marks Normal closure; 4 marks quantile.$s042_marking$,
  $s042_errors$Scaling variance by 3 instead of 9; forgetting absolute value for SD.$s042_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q09'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s043_final$E[T]=1.9$s043_final$,
  $s043_solution$Use total expectation: E[T]=0.7×1+0.3×4=1.9. A mixture of exponentials with different rates has survival function 0.7e^(−t)+0.3e^(−0.25t), which is not a single exponential function and does not have a constant hazard in general.$s043_solution$,
  $s043_marking$5 marks expectation; 4 marks mixture-survival reasoning; 3 marks statement about non-Exponential form.$s043_marking$,
  $s043_errors$Averaging rates and inverting; assuming mixtures preserve the family.$s043_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-mid-q10'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s044_final$c=1/4; P(X=0)=1/4, P(X=1)=3/4; same for Y; P(X=1|Y=0)=1$s044_final$,
  $s044_solution$The four weights are 0,1,1,2 and sum to 4, so c=1/4. Marginals are (1/4,3/4) for each variable. Given Y=0, the only positive-probability state is X=1, so the conditional probability is 1.$s044_solution$,
  $s044_marking$2 marks constant; 2 each marginal; 2 conditional result/interpretation.$s044_marking$,
  $s044_errors$Treating the zero-weight cell as positive; conditioning using the joint probability without dividing by P(Y=0).$s044_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps3-q01'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s045_final$f_X(x)=2x; f_Y(y)=2(1−y); E[X]=2/3; E[Y]=1/3$s045_final$,
  $s045_solution$For fixed x, y ranges 0 to x, so f_X(x)=∫0^x2dy=2x. For fixed y, x ranges y to1, so f_Y(y)=2(1−y). Then E[X]=∫0^1 x(2x)dx=2/3 and E[Y]=∫0^1 y·2(1−y)dy=1/3.$s045_solution$,
  $s045_marking$2 marks each marginal; 2 marks each expectation.$s045_marking$,
  $s045_errors$Using rectangular limits; reversing the triangular support.$s045_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps3-q02'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s046_solution$Cov(X,Y)=E[X³]−E[X]E[X²]. Symmetry gives E[X]=0 and E[X³]=0, so covariance is zero. But Y is a deterministic function of X, so observing X determines Y; this is strong dependence. Zero covariance therefore does not imply independence.$s046_solution$,
  $s046_marking$4 marks covariance calculation; 4 marks dependence argument/counterexample significance.$s046_marking$,
  $s046_errors$Claiming zero covariance implies independence; ignoring the deterministic relation.$s046_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps3-q03'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s047_final$P(Y=0)=1/5; P(Y=1)=2/5; P(Y=4)=2/5$s047_final$,
  $s047_solution$Map each X value to its square. Y=0 has preimage {0}; Y=1 has {−1,1}; Y=4 has {−2,2}. Aggregate the probabilities over each preimage.$s047_solution$,
  $s047_marking$3 marks transformed support; 4 marks aggregated probabilities; 1 mark total=1.$s047_marking$,
  $s047_errors$Keeping duplicate transformed values as separate outcomes; forgetting to add probabilities over preimages.$s047_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps3-q04'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s048_final$F_Y(y)=√y; f_Y(y)=1/(2√y), 0<y<1$s048_final$,
  $s048_solution$For 0<y<1, F_Y(y)=P(X²≤y)=P(−√y≤X≤√y). The interval length is 2√y within a support of length 2, so F_Y(y)=√y. Differentiation gives f_Y(y)=1/(2√y).$s048_solution$,
  $s048_marking$5 marks CDF event and two roots; 2 marks CDF; 2 marks PDF/support.$s048_marking$,
  $s048_errors$Using only the positive root; applying a one-to-one formula without summing branches.$s048_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps3-q05'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s049_final$f_S(s)=s for 0<s<1; 2−s for 1≤s<2; 0 otherwise$s049_final$,
  $s049_solution$Convolution gives f_S(s)=∫ f_X(x)f_Y(s−x)dx over x constrained by 0<x<1 and 0<s−x<1. The overlap length is s for 0<s<1 and 2−s for 1≤s<2.$s049_solution$,
  $s049_marking$4 marks convolution setup/support; 3 marks first branch; 2 marks second branch.$s049_marking$,
  $s049_errors$Using fixed integration limits 0 to1 for all s; missing the triangular shape.$s049_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps3-q06'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s050_final$E[X]=9; Var(X)=23$s050_final$,
  $s050_solution$Total expectation: E[X]=E[2Y+1]=2×4+1=9. Total variance: Var(X)=E[Var(X|Y)]+Var(E[X|Y])=3+Var(2Y+1)=3+4×5=23.$s050_solution$,
  $s050_marking$4 marks total expectation; 4 total variance; 2 algebra/interpretation.$s050_marking$,
  $s050_errors$Omitting the between-group variance term; using Var(2Y)=2Var(Y).$s050_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps3-q07'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s051_solution$E[X̄_n]=μ and Var(X̄_n)=σ²/n. For ε>0, Chebyshev gives P(|X̄_n−μ|≥ε)≤σ²/(nε²), which tends to 0. This is exactly convergence in probability.$s051_solution$,
  $s051_marking$3 marks mean/variance of sample mean; 4 Chebyshev bound; 3 convergence conclusion.$s051_marking$,
  $s051_errors$Invoking the CLT instead of proving the WLLN; failing to quantify arbitrary ε.$s051_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-ps3-q08'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s052_final$0.78; 0.16; 0.22$s052_final$,
  $s052_solution$Union=0.62+0.41−0.25=0.78. The B-only region is 0.41−0.25=0.16. Neither event has probability 1−0.78=0.22.$s052_solution$,
  $s052_marking$2 marks each result.$s052_marking$,
  $s052_errors$Ignoring the overlap; confusing B-only with neither.$s052_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q01'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s053_final$Posterior odds 3:2; posterior probability 0.6$s053_final$,
  $s053_solution$Prior odds=1/4. Posterior odds=(1/4)×6=3/2. Therefore posterior probability=(3/2)/(1+3/2)=3/5=0.6.$s053_solution$,
  $s053_marking$3 marks odds update; 3 marks conversion to probability.$s053_marking$,
  $s053_errors$Multiplying prior probability rather than prior odds by the likelihood ratio.$s053_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q02'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s054_final$Poisson(5); P(X=0)=e^-5; P(X≥1)=1−e^-5$s054_final$,
  $s054_solution$A Poisson model is consistent with an event count generated by approximately independent events at a stable rate and has equal mean and variance λ. With λ=5, P(X=x)=e^-5 5^x/x!, P(0)=e^-5 and P(X≥1)=1−e^-5.$s054_solution$,
  $s054_marking$3 marks model justification; 3 PMF; 2 probabilities.$s054_marking$,
  $s054_errors$Using equal mean and variance as proof rather than supporting evidence; omitting mechanism assumptions.$s054_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q03'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s055_solution$Exponential is positive and memoryless with constant hazard; Gamma is positive and flexible, often modelling sums of exponential stages; Normal is symmetric on the real line and closed under linear combinations. Exponential/Gamma are inappropriate for variables that can be negative; Normal can be poor for strongly skewed positive data; Exponential is poor when hazard is not roughly constant.$s055_solution$,
  $s055_marking$2 marks per family feature; 2 marks limitations/comparison.$s055_marking$,
  $s055_errors$Describing only shapes; ignoring support and process assumptions.$s055_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q04'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s056_final$E[N]=6; Var(N)=4.2 under independence$s056_final$,
  $s056_solution$Linearity gives E[N]=ΣE[Ij]=20×0.3=6 without independence. Under independence, Var(N)=ΣVar(Ij)=20×0.3×0.7=4.2.$s056_solution$,
  $s056_marking$4 marks expectation and independence insight; 4 marks variance under independence.$s056_marking$,
  $s056_errors$Assuming independence is needed for expectation; omitting covariance terms when independence is absent.$s056_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q05'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s057_final$f_X(x)=2x; f_Y(y)=2y; independent$s057_final$,
  $s057_solution$Integrating over y gives f_X(x)=4x∫0^1 y dy=2x. Similarly f_Y(y)=2y. Their product is 4xy, equal to the joint density on the rectangular support, so X and Y are independent.$s057_solution$,
  $s057_marking$3 marks each marginal; 2 factorisation/support argument.$s057_marking$,
  $s057_errors$Checking factorisation but ignoring support; integrating to an incorrect constant.$s057_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q06'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s058_final$Y~Uniform(0,1)$s058_final$,
  $s058_solution$For 0<y<1, Y≤y means e^(−X)≤y, so X≥−ln y. Thus F_Y(y)=P(X≥−ln y)=e^{ln y}=y. Hence Y is Uniform(0,1).$s058_solution$,
  $s058_marking$5 marks transformed event/inequality; 2 CDF; 1 conclusion/support.$s058_marking$,
  $s058_errors$Failing to reverse the inequality because exp(−x) is decreasing; missing support 0<Y<1.$s058_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q07'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s059_final$X+Y~Poisson(λ1+λ2)$s059_final$,
  $s059_solution$The PGF of Poisson(λ) is G(s)=exp(λ(s−1)). Independence gives G_{X+Y}(s)=G_X(s)G_Y(s)=exp((λ1+λ2)(s−1)), the PGF of Poisson(λ1+λ2).$s059_solution$,
  $s059_marking$3 marks correct PGF; 3 independence/product step; 2 identification.$s059_marking$,
  $s059_errors$Multiplying rates; using the product rule without independence.$s059_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q08'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s060_final$E[X]=3; Var(X)=22$s060_final$,
  $s060_solution$E[X]=E[3Y]=3. E[Var(X|Y)]=E[Y²]+1=Var(Y)+(E[Y])²+1=2+1+1=4. Var(E[X|Y])=Var(3Y)=9×2=18. Total variance=4+18=22.$s060_solution$,
  $s060_marking$3 marks total expectation; 3 E[Y²]; 4 total variance.$s060_marking$,
  $s060_errors$Forgetting E[Y²]=Var(Y)+(E[Y])²; omitting either variance component.$s060_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q09'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s061_solution$Jensen: for convex φ and integrable X, φ(E[X])≤E[φ(X)] under suitable existence conditions. Markov applied to Y=(X−μ)²≥0 gives P((X−μ)²≥ε²)≤E[(X−μ)²]/ε²=Var(X)/ε². Since the event is |X−μ|≥ε, this is Chebyshev.$s061_solution$,
  $s061_marking$4 marks Jensen with conditions; 4 Markov-to-Chebyshev derivation; 2 event equivalence.$s061_marking$,
  $s061_errors$Applying Markov directly to a signed variable; using ε instead of ε² in the transformed event.$s061_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q10'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  $s062_final$Approximately Φ((130.5−120)/sqrt(84)); LLN: X/n converges in probability to 0.3$s062_final$,
  $s062_solution$Mean=120, variance=84. With continuity correction, P(X≤130)≈P(Y≤130.5) for Y~N(120,84), so use z=(130.5−120)/sqrt(84). The LLN states the sample proportion converges in probability to p=0.3.$s062_solution$,
  $s062_marking$5 marks Normal parameters/correction/z; 3 probability expression; 2 LLN statement.$s062_marking$,
  $s062_errors$Using 130 rather than 130.5; confusing the CLT distributional approximation with LLN convergence.$s062_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q11'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s063_solution$A strong workflow specifies parameterisations, estimates or sets plausible parameters, compares empirical and fitted distributional summaries (for example mean/variance, survival probabilities, QQ/PP or CDF comparisons), checks the Exponential constant-hazard/memoryless restriction against the more flexible Gamma shape, simulates from fitted models to assess whether observed features are typical, quantifies simulation uncertainty, and fixes seeds/code/environment information for reproducibility.$s063_solution$,
  $s063_marking$2 marks model assumptions/parameters; 3 diagnostics; 2 simulation validation; 2 reproducibility; 1 conclusion criteria.$s063_marking$,
  $s063_errors$Choosing a model solely by histogram appearance; failing to distinguish model fit from Monte Carlo error.$s063_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-final-q12'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s064_solution$Independence means P(A|B)=P(A) (when P(B)>0); conditional probability itself does not assume independence. A valid example should show a changed denominator and a changed probability.$s064_solution$,
  $s064_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s064_marking$,
  $s064_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s064_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q01'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s065_solution$Bayes reverses conditioning: posterior = likelihood×prior / evidence. The denominator is the total probability of the observed evidence and normalises the posterior.$s065_solution$,
  $s065_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s065_marking$,
  $s065_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s065_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q02'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s066_solution$A PMF assigns point masses; a PDF is a density whose integrals give probabilities; a CDF gives P(X≤x). For a continuous variable P(X=x)=0 even when f(x)>0.$s066_solution$,
  $s066_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s066_marking$,
  $s066_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s066_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q03'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s067_solution$Expectation is linear: E[aX+b]=aE[X]+b. Shifts do not affect variance and scaling by a scales squared deviations by a², so Var(aX+b)=a²Var(X).$s067_solution$,
  $s067_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s067_marking$,
  $s067_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s067_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q04'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s068_solution$Factorisation alone on an incompatible non-rectangular support can be misleading. A triangular support such as 0<y<x<1 couples possible values of X and Y and rules out ordinary product support for non-degenerate independent variables.$s068_solution$,
  $s068_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s068_marking$,
  $s068_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s068_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q05'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s069_solution$CDF methods are useful for one-dimensional transformations, especially non-monotone ones; Jacobians handle invertible multivariate transformations; convolution derives sums; generating functions encode moments and independent sums for suitable distributions.$s069_solution$,
  $s069_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s069_marking$,
  $s069_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s069_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q06'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s070_solution$E[X|Y] is a function of Y representing the mean of X given available Y-information. Total variance decomposes uncertainty into average within-Y variation plus between-Y variation of conditional means.$s070_solution$,
  $s070_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s070_marking$,
  $s070_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s070_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q07'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s071_solution$Convergence in probability controls P(|Xn−X|>ε)→0; convergence in distribution concerns CDFs at continuity points. WLLN gives convergence in probability of sample averages to μ; CLT gives distributional convergence of a standardised mean.$s071_solution$,
  $s071_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s071_marking$,
  $s071_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s071_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q08'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s072_solution$Discrete mass at integer k corresponds to an interval ending at k+0.5 in the continuous approximation, so P(X≤k) is approximated with the Normal boundary k+0.5.$s072_solution$,
  $s072_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s072_marking$,
  $s072_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s072_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q09'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,
  null,
  $s073_solution$Simulation can compare empirical frequencies/moments with theoretical targets and reveal coding or modelling errors, but finite simulation cannot prove a theorem. Monte Carlo error should be quantified, and seeds/code/environment should make the analysis reproducible.$s073_solution$,
  $s073_marking$4 marks: 1 precise definition/result, 1 correct reasoning, 1 example/implication, 1 clear defence under follow-up.$s073_marking$,
  $s073_errors$Giving memorised formulas without assumptions or interpretation; failing to respond to counterexamples.$s073_errors$
from public.academic_questions q
where q.slug='stat-ug-101-assessment-viva-q10'
on conflict(question_id) do update
set final_answer=excluded.final_answer,
    solution_text=excluded.solution_text,
    marking_guidance=excluded.marking_guidance,
    common_errors=excluded.common_errors,
    updated_at=now();

-- ============================================================
-- 9. MAP QUESTIONS TO THE 8 EXISTING COURSE ASSESSMENTS
-- ============================================================

delete from public.academic_course_assessment_questions aq
using public.academic_questions q
where aq.question_id=q.id
  and q.slug like 'stat-ug-101-assessment-%'
  and aq.assessment_id in (
  '723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,
  'f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,
  '8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,
  '7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,
  '1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,
  '87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,
  'ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,
  '6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid
  );

with mappings(assessment_id,question_slug,section_label,required,marks_override,sort_order) as (
  values
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q01','Foundations',true,null::numeric,10),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q02','Foundations',true,null::numeric,20),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q03','Conditioning',true,null::numeric,30),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q04','Conditioning',true,null::numeric,40),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q05','Conditioning',true,null::numeric,50),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q06','Random variables',true,null::numeric,60),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q07','Random variables',true,null::numeric,70),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q08','Random variables',true,null::numeric,80),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q09','Distributions',true,null::numeric,90),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q10','Distributions',true,null::numeric,100),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q11','Asymptotics',true,null::numeric,110),
    ('723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,'stat-ug-101-assessment-diag-q12','Computation',true,null::numeric,120),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'stat-ug-101-assessment-ps1-q01','A · Foundations',true,5::numeric,10),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'stat-ug-101-assessment-ps1-q02','A · Foundations',true,5::numeric,20),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'stat-ug-101-assessment-ps1-q03','B · Conditioning',true,6::numeric,30),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'stat-ug-101-assessment-ps1-q04','B · Conditioning',true,6::numeric,40),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'stat-ug-101-assessment-ps1-q05','C · Independence',true,7::numeric,50),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'stat-ug-101-assessment-ps1-q06','D · Bayes',true,7::numeric,60),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'stat-ug-101-assessment-ps1-q07','D · Bayes',true,7::numeric,70),
    ('f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,'stat-ug-101-assessment-ps1-q08','D · Bayes',true,7::numeric,80),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'stat-ug-101-assessment-ps2-q01','A · Discrete variables',true,6::numeric,10),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'stat-ug-101-assessment-ps2-q02','A · Discrete variables',true,7::numeric,20),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'stat-ug-101-assessment-ps2-q03','B · Discrete families',true,7::numeric,30),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'stat-ug-101-assessment-ps2-q04','B · Discrete families',true,8::numeric,40),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'stat-ug-101-assessment-ps2-q05','C · Continuous variables',true,8::numeric,50),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'stat-ug-101-assessment-ps2-q06','C · Continuous families',true,8::numeric,60),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'stat-ug-101-assessment-ps2-q07','C · Continuous families',true,8::numeric,70),
    ('8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,'stat-ug-101-assessment-ps2-q08','D · Model choice',true,8::numeric,80),
    ('7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,'stat-ug-101-assessment-lab-q01','A · Random sampling',true,6::numeric,10),
    ('7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,'stat-ug-101-assessment-lab-q02','B · Monte Carlo',true,8::numeric,20),
    ('7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,'stat-ug-101-assessment-lab-q03','C · Asymptotic validation',true,8::numeric,30),
    ('7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,'stat-ug-101-assessment-lab-q04','C · Approximation',true,8::numeric,40),
    ('7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,'stat-ug-101-assessment-lab-q05','D · Synthesis',true,10::numeric,50),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q01','A · Foundations',true,8::numeric,10),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q02','A · Foundations',true,8::numeric,20),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q03','A · Conditioning',true,10::numeric,30),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q04','B · Random variables',true,10::numeric,40),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q05','B · Random variables',true,10::numeric,50),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q06','B · Discrete families',true,10::numeric,60),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q07','C · Continuous variables',true,10::numeric,70),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q08','C · Continuous families',true,10::numeric,80),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q09','C · Continuous families',true,12::numeric,90),
    ('1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,'stat-ug-101-assessment-mid-q10','D · Integration',true,12::numeric,100),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'stat-ug-101-assessment-ps3-q01','A · Joint laws',true,8::numeric,10),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'stat-ug-101-assessment-ps3-q02','A · Joint laws',true,8::numeric,20),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'stat-ug-101-assessment-ps3-q03','B · Dependence',true,8::numeric,30),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'stat-ug-101-assessment-ps3-q04','C · Transformations',true,8::numeric,40),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'stat-ug-101-assessment-ps3-q05','C · Transformations',true,9::numeric,50),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'stat-ug-101-assessment-ps3-q06','C · Sums',true,9::numeric,60),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'stat-ug-101-assessment-ps3-q07','D · Expectation',true,10::numeric,70),
    ('87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,'stat-ug-101-assessment-ps3-q08','D · Convergence',true,10::numeric,80),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q01','A · Core probability',true,6::numeric,10),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q02','A · Core probability',true,6::numeric,20),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q03','B · Distributions',true,8::numeric,30),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q04','B · Distributions',true,8::numeric,40),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q05','C · Expectation',true,8::numeric,50),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q06','C · Joint laws',true,8::numeric,60),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q07','C · Transformations',true,8::numeric,70),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q08','C · Distributional tools',true,8::numeric,80),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q09','D · Conditional expectation',true,10::numeric,90),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q10','D · Inequalities',true,10::numeric,100),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q11','D · Asymptotics',true,10::numeric,110),
    ('ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,'stat-ug-101-assessment-final-q12','E · Modelling',true,10::numeric,120),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q01','Oral defence',true,4::numeric,10),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q02','Oral defence',true,4::numeric,20),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q03','Oral defence',true,4::numeric,30),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q04','Oral defence',true,4::numeric,40),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q05','Oral defence',true,4::numeric,50),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q06','Oral defence',true,4::numeric,60),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q07','Oral defence',true,4::numeric,70),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q08','Oral defence',true,4::numeric,80),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q09','Oral defence',true,4::numeric,90),
    ('6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid,'stat-ug-101-assessment-viva-q10','Oral defence',true,4::numeric,100)
)
insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select m.assessment_id,q.id,m.section_label,m.required,m.marks_override,m.sort_order
from mappings m
join public.academic_questions q on q.slug=m.question_slug
on conflict(assessment_id,question_id) do update
set section_label=excluded.section_label,
    required=excluded.required,
    marks_override=excluded.marks_override,
    sort_order=excluded.sort_order;

-- ============================================================
-- 10. VERIFICATION GATES
-- ============================================================

do $assessment_verify$
declare
  v_questions integer;
  v_bad_quality integer;
  v_primary integer;
  v_objectives integer;
  v_hints integer;
  v_solutions integer;
  v_mapped integer;
  v_count integer;
  v_marks numeric;
begin
  select count(*) into v_questions from public.academic_questions where slug like 'stat-ug-101-assessment-%';
  if v_questions <> 73 then
    raise exception 'Assessment pack verification failed: expected 73 canonical questions, found %.', v_questions;
  end if;

  select count(*) into v_primary
  from public.academic_questions q
  where q.slug like 'stat-ug-101-assessment-%'
    and 1 <> (select count(*) from public.academic_question_concepts qc where qc.question_id=q.id and qc.is_primary=true);
  if v_primary <> 0 then raise exception 'Assessment pack verification failed: % questions do not have exactly one primary concept.', v_primary; end if;

  select count(*) into v_objectives
  from public.academic_questions q
  where q.slug like 'stat-ug-101-assessment-%'
    and not exists (select 1 from public.academic_question_objectives qo where qo.question_id=q.id);
  if v_objectives <> 0 then raise exception 'Assessment pack verification failed: % questions have no learning-objective mapping.', v_objectives; end if;

  select count(*) into v_hints
  from public.academic_questions q
  where q.slug like 'stat-ug-101-assessment-%'
    and not exists (select 1 from public.academic_question_hints h where h.question_id=q.id and h.hint_level=1);
  if v_hints <> 0 then raise exception 'Assessment pack verification failed: % questions have no level-1 hint.', v_hints; end if;

  select count(*) into v_solutions
  from public.academic_questions q
  where q.slug like 'stat-ug-101-assessment-%'
    and 1 <> (select count(*) from public.academic_question_solutions s where s.question_id=q.id);
  if v_solutions <> 0 then raise exception 'Assessment pack verification failed: % questions do not have exactly one canonical solution.', v_solutions; end if;

  select count(*) into v_bad_quality
  from public.academic_questions q
  where q.slug like 'stat-ug-101-assessment-%'
    and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean,false)=false;
  if v_bad_quality <> 0 then
    raise exception 'Assessment pack quality gate failed: % canonical questions are not quality-ready.', v_bad_quality;
  end if;

  select count(*) into v_mapped
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where q.slug like 'stat-ug-101-assessment-%'
    and aq.assessment_id in (
      '723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,
  'f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,
  '8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,
  '7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,
  '1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,
  '87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,
  'ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,
  '6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid
    );
  if v_mapped <> 73 then raise exception 'Assessment mapping gate failed: expected 73 canonical mappings, found %.', v_mapped; end if;

  select count(*),coalesce(sum(aq.marks_override),0) into v_count,v_marks
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where aq.assessment_id='723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid
    and q.slug like 'stat-ug-101-assessment-%';
  if v_count <> 12 or v_marks <> 0 then
    raise exception 'diagnostic-foundations mapping gate failed: expected 12 questions / 0 mapped marks, found % / %.', v_count, v_marks;
  end if;

  select count(*),coalesce(sum(aq.marks_override),0) into v_count,v_marks
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where aq.assessment_id='f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid
    and q.slug like 'stat-ug-101-assessment-%';
  if v_count <> 8 or v_marks <> 50 then
    raise exception 'problem-set-1 mapping gate failed: expected 8 questions / 50 mapped marks, found % / %.', v_count, v_marks;
  end if;

  select count(*),coalesce(sum(aq.marks_override),0) into v_count,v_marks
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where aq.assessment_id='8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid
    and q.slug like 'stat-ug-101-assessment-%';
  if v_count <> 8 or v_marks <> 60 then
    raise exception 'problem-set-2 mapping gate failed: expected 8 questions / 60 mapped marks, found % / %.', v_count, v_marks;
  end if;

  select count(*),coalesce(sum(aq.marks_override),0) into v_count,v_marks
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where aq.assessment_id='7c91c88d-eb65-4205-a256-ec239f42855e'::uuid
    and q.slug like 'stat-ug-101-assessment-%';
  if v_count <> 5 or v_marks <> 40 then
    raise exception 'computational-lab mapping gate failed: expected 5 questions / 40 mapped marks, found % / %.', v_count, v_marks;
  end if;

  select count(*),coalesce(sum(aq.marks_override),0) into v_count,v_marks
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where aq.assessment_id='1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid
    and q.slug like 'stat-ug-101-assessment-%';
  if v_count <> 10 or v_marks <> 100 then
    raise exception 'midterm mapping gate failed: expected 10 questions / 100 mapped marks, found % / %.', v_count, v_marks;
  end if;

  select count(*),coalesce(sum(aq.marks_override),0) into v_count,v_marks
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where aq.assessment_id='87b7ead4-9298-40d5-857e-51e8293b617c'::uuid
    and q.slug like 'stat-ug-101-assessment-%';
  if v_count <> 8 or v_marks <> 70 then
    raise exception 'problem-set-3 mapping gate failed: expected 8 questions / 70 mapped marks, found % / %.', v_count, v_marks;
  end if;

  select count(*),coalesce(sum(aq.marks_override),0) into v_count,v_marks
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where aq.assessment_id='ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid
    and q.slug like 'stat-ug-101-assessment-%';
  if v_count <> 12 or v_marks <> 100 then
    raise exception 'final-exam mapping gate failed: expected 12 questions / 100 mapped marks, found % / %.', v_count, v_marks;
  end if;

  select count(*),coalesce(sum(aq.marks_override),0) into v_count,v_marks
  from public.academic_course_assessment_questions aq
  join public.academic_questions q on q.id=aq.question_id
  where aq.assessment_id='6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid
    and q.slug like 'stat-ug-101-assessment-%';
  if v_count <> 10 or v_marks <> 40 then
    raise exception 'oral-viva mapping gate failed: expected 10 questions / 40 mapped marks, found % / %.', v_count, v_marks;
  end if;

  if exists (
    select 1 from public.academic_course_assessments
    where id in (
      '723a7b62-4c65-47f4-829f-a8fc59a68ac9'::uuid,
  'f534d6da-d335-4e4d-b2f0-9047e856d687'::uuid,
  '8c172a44-aa45-45a2-95c9-5ed4a30c0b3f'::uuid,
  '7c91c88d-eb65-4205-a256-ec239f42855e'::uuid,
  '1ce304ef-e0e7-45a0-9d31-0d2d97c1c258'::uuid,
  '87b7ead4-9298-40d5-857e-51e8293b617c'::uuid,
  'ad4ab082-4e1d-477b-ab30-4b4931989c45'::uuid,
  '6ae2f57c-dec8-48b0-acf7-454bf5123550'::uuid
    )
      and lifecycle_status <> 'draft'
  ) then
    raise exception 'Assessment lifecycle gate failed: all eight course assessments must remain draft.';
  end if;

  if exists (
    select 1 from public.academic_questions
    where slug like 'stat-ug-101-assessment-%'
      and lifecycle_status <> 'draft'
  ) then
    raise exception 'Question lifecycle gate failed: all assessment-pack questions must remain draft.';
  end if;
end
$assessment_verify$;

commit;
