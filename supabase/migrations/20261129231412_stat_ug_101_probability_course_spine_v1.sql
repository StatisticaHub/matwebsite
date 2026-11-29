-- ============================================================
-- MAT STAT-UG-101 COURSE SPINE v1
-- Probability & Random Variables
--
-- 9 modules
-- 48 substantial lessons
-- 12 course outcomes
-- 8 assessment containers
--
-- All records remain draft pending academic review.
-- No AI Tutor, Student Learning or Public Learn delivery is enabled.
-- ============================================================

begin;

-- Strengthen course metadata without changing lifecycle.
update public.academic_courses
set
  prerequisites_note =
    'Secondary-school algebra and functions; confidence manipulating equations; introductory calculus is helpful and becomes important for continuous distributions.',
  audience_note =
    'Undergraduate statistics, mathematics, data science, medical statistics and quantitative-science learners; MAT tutors preparing to teach probability rigorously.',
  updated_at = now()
where code = 'STAT-UG-101';

-- ============================================================
-- COURSE OUTCOMES
-- ============================================================

with course_row as (
  select id
  from public.academic_courses
  where code = 'STAT-UG-101'
),
outcome_seed (outcome_type, outcome, sort_order) as (
  values
    ('understand', 'Formulate probability models using sample spaces, events and axioms.', 10),
    ('apply', 'Use combinatorial reasoning, conditional probability and Bayes'' theorem to solve non-trivial probability problems.', 20),
    ('understand', 'Define discrete and continuous random variables through PMFs, PDFs and CDFs.', 30),
    ('apply', 'Compute expectations, variances, moments and probabilities for standard distribution families.', 40),
    ('analyse', 'Analyse joint, marginal and conditional distributions and distinguish different forms of dependence.', 50),
    ('apply', 'Derive distributions of transformed variables and sums using transformation and convolution methods.', 60),
    ('analyse', 'Use covariance, conditional expectation and generating functions to simplify complex probability calculations.', 70),
    ('understand', 'Explain and distinguish key modes of probabilistic convergence.', 80),
    ('analyse', 'Apply the law of large numbers and central limit theorem to justify large-sample approximations.', 90),
    ('create', 'Design reproducible simulations in R or Python to investigate probability models and validate theoretical results.', 100),
    ('teach', 'Explain major probability ideas at intuitive, mathematical and computational levels suitable for different learners.', 110),
    ('diagnose', 'Identify common probability misconceptions involving conditioning, independence, expectation and convergence.', 120)
)
insert into public.academic_course_learning_outcomes (
  course_id,
  outcome_type,
  outcome,
  sort_order
)
select
  course_row.id,
  seed.outcome_type,
  seed.outcome,
  seed.sort_order
from course_row
cross join outcome_seed seed
on conflict (course_id, outcome) do update
set
  outcome_type = excluded.outcome_type,
  sort_order = excluded.sort_order;

-- ============================================================
-- MODULES
-- ============================================================

with course_row as (
  select id
  from public.academic_courses
  where code = 'STAT-UG-101'
),
module_seed (
  module_key,
  title,
  description,
  learning_purpose,
  sort_order
) as (
  values
    ('M01', 'Foundations, Sets & Counting', 'Build the mathematical language of probability: sets, events, sample spaces and combinatorial counting.', 'Establish the formal and intuitive foundation needed before probability laws and random variables.', 10),
    ('M02', 'Probability Laws, Conditioning & Independence', 'Develop axiomatic probability, conditional probability, Bayes'' rule and independence.', 'Move from informal chance reasoning to rigorous probability calculation and structural reasoning.', 20),
    ('M03', 'Discrete Random Variables', 'Introduce discrete random variables, PMFs, expectation, variance and the major discrete families.', 'Connect probability models to count-valued data and repeated-trial mechanisms.', 30),
    ('M04', 'Continuous Random Variables', 'Develop density functions, distribution functions, expectation and major continuous families.', 'Build fluency with continuous probability models and interpretation of probability through integration.', 40),
    ('M05', 'Joint Distributions & Dependence', 'Study multiple random variables, joint/marginal/conditional distributions, covariance and dependence.', 'Prepare learners for multivariate statistics, regression and stochastic modelling.', 50),
    ('M06', 'Transformations & Distributional Tools', 'Develop transformations, convolution and generating-function methods for deriving distributions.', 'Build the algebraic toolkit used throughout advanced probability and statistical theory.', 60),
    ('M07', 'Expectation, Inequalities & Convergence', 'Deepen understanding of expectation, conditional expectation, inequalities and modes of convergence.', 'Bridge elementary probability to rigorous statistical inference and asymptotic reasoning.', 70),
    ('M08', 'Law of Large Numbers, CLT & Approximation', 'Develop the central asymptotic results that explain stability of averages and normal approximation.', 'Show why large-sample statistical procedures work and when approximations are reliable.', 80),
    ('M09', 'Simulation, Modelling & Synthesis', 'Use computation to simulate probability models, validate theory and solve integrated modelling problems.', 'Consolidate conceptual, mathematical and computational mastery of the full course.', 90)
)
insert into public.academic_course_modules (
  course_id,
  module_key,
  title,
  description,
  learning_purpose,
  lifecycle_status,
  sort_order
)
select
  course_row.id,
  seed.module_key,
  seed.title,
  seed.description,
  seed.learning_purpose,
  'draft',
  seed.sort_order
from course_row
cross join module_seed seed
on conflict (course_id, module_key) do update
set
  title = excluded.title,
  description = excluded.description,
  learning_purpose = excluded.learning_purpose,
  sort_order = excluded.sort_order,
  updated_at = now();

-- ============================================================
-- LESSONS
-- ============================================================

with course_row as (
  select id
  from public.academic_courses
  where code = 'STAT-UG-101'
),
lesson_seed (
  module_key,
  lesson_number,
  slug,
  title,
  lesson_role,
  estimated_minutes,
  rigor_level,
  sort_order
) as (
  values
    ('M01', 1, 'sample-spaces-events', 'Sample Spaces, Outcomes & Events', 'core', 70, 2, 10),
    ('M01', 2, 'set-operations-probability', 'Set Operations for Probability', 'core', 70, 2, 20),
    ('M01', 3, 'counting-principles', 'Counting Principles: Product, Permutations & Combinations', 'core', 80, 3, 30),
    ('M01', 4, 'combinatorial-probability', 'Combinatorial Probability', 'core', 80, 3, 40),
    ('M01', 5, 'foundations-problem-class', 'Foundations Problem Class & Diagnostic Review', 'problem_class', 90, 3, 50),
    ('M02', 6, 'axioms-probability', 'Axioms of Probability', 'core', 75, 3, 60),
    ('M02', 7, 'addition-rules-inclusion-exclusion', 'Addition Rules & Inclusion–Exclusion', 'core', 75, 3, 70),
    ('M02', 8, 'conditional-probability', 'Conditional Probability', 'core', 80, 3, 80),
    ('M02', 9, 'law-total-probability', 'Law of Total Probability', 'core', 75, 3, 90),
    ('M02', 10, 'bayes-theorem', 'Bayes'' Theorem & Diagnostic Reasoning', 'core', 85, 4, 100),
    ('M02', 11, 'independence', 'Independence: Pairwise, Mutual & Conditional', 'core', 85, 4, 110),
    ('M03', 12, 'random-variables-discrete', 'Random Variables & Probability Mass Functions', 'core', 75, 3, 120),
    ('M03', 13, 'expectation-discrete', 'Expectation of Discrete Random Variables', 'core', 80, 3, 130),
    ('M03', 14, 'variance-discrete', 'Variance, Moments & Standardisation', 'core', 80, 3, 140),
    ('M03', 15, 'bernoulli-binomial', 'Bernoulli & Binomial Distributions', 'core', 85, 3, 150),
    ('M03', 16, 'geometric-negative-binomial', 'Geometric & Negative Binomial Distributions', 'core', 85, 3, 160),
    ('M03', 17, 'poisson-hypergeometric', 'Poisson & Hypergeometric Distributions', 'core', 90, 4, 170),
    ('M04', 18, 'continuous-random-variables', 'Continuous Random Variables, PDFs & CDFs', 'core', 80, 3, 180),
    ('M04', 19, 'expectation-continuous', 'Expectation & Variance for Continuous Variables', 'core', 85, 3, 190),
    ('M04', 20, 'uniform-exponential', 'Uniform & Exponential Distributions', 'core', 85, 3, 200),
    ('M04', 21, 'gamma-erlang', 'Gamma & Erlang Distributions', 'core', 90, 4, 210),
    ('M04', 22, 'normal-distribution', 'Normal Distribution & Standardisation', 'core', 90, 4, 220),
    ('M04', 23, 'beta-and-other-continuous', 'Beta Distribution & Other Continuous Families', 'core', 85, 4, 230),
    ('M05', 24, 'joint-distributions', 'Joint Distributions', 'core', 85, 4, 240),
    ('M05', 25, 'marginal-conditional-distributions', 'Marginal & Conditional Distributions', 'core', 85, 4, 250),
    ('M05', 26, 'independence-random-variables', 'Independence of Random Variables', 'core', 80, 4, 260),
    ('M05', 27, 'covariance-correlation', 'Covariance & Correlation', 'core', 90, 4, 270),
    ('M05', 28, 'sums-random-variables', 'Sums of Random Variables', 'core', 90, 4, 280),
    ('M05', 29, 'multivariate-problem-class', 'Joint Distribution Problem Class', 'problem_class', 95, 4, 290),
    ('M06', 30, 'transformations-discrete', 'Transformations of Discrete Random Variables', 'core', 80, 4, 300),
    ('M06', 31, 'transformations-continuous', 'Transformations of Continuous Random Variables', 'core', 90, 4, 310),
    ('M06', 32, 'jacobian-method', 'Jacobian Method for Multivariate Transformations', 'core', 95, 5, 320),
    ('M06', 33, 'convolution', 'Convolution & Distribution of Sums', 'core', 90, 4, 330),
    ('M06', 34, 'generating-functions', 'Probability & Moment Generating Functions', 'core', 95, 5, 340),
    ('M07', 35, 'linearity-expectation', 'Linearity of Expectation & Indicator Methods', 'core', 85, 4, 350),
    ('M07', 36, 'conditional-expectation', 'Conditional Expectation', 'core', 95, 5, 360),
    ('M07', 37, 'law-total-expectation-variance', 'Laws of Total Expectation & Variance', 'core', 95, 5, 370),
    ('M07', 38, 'probability-inequalities', 'Markov, Chebyshev & Jensen Inequalities', 'core', 95, 5, 380),
    ('M07', 39, 'modes-convergence', 'Modes of Convergence', 'core', 100, 5, 390),
    ('M08', 40, 'weak-law-large-numbers', 'Weak Law of Large Numbers', 'core', 90, 5, 400),
    ('M08', 41, 'strong-law-intuition', 'Strong Law: Meaning, Intuition & Scope', 'core', 90, 5, 410),
    ('M08', 42, 'central-limit-theorem', 'Central Limit Theorem', 'core', 100, 5, 420),
    ('M08', 43, 'normal-approximations', 'Normal Approximations to Discrete Distributions', 'core', 90, 4, 430),
    ('M08', 44, 'asymptotic-problem-class', 'Asymptotic Probability Problem Class', 'problem_class', 100, 5, 440),
    ('M09', 45, 'simulation-random-sampling', 'Random Sampling & Monte Carlo Simulation', 'lab', 100, 4, 450),
    ('M09', 46, 'simulation-r-python', 'Probability Simulation in R & Python', 'lab', 110, 4, 460),
    ('M09', 47, 'modelling-case-studies', 'Probability Modelling Case Studies', 'case_study', 110, 5, 470),
    ('M09', 48, 'course-synthesis-viva', 'Course Synthesis, Proof Defence & Oral Viva', 'viva', 120, 5, 480)
)
insert into public.academic_lessons (
  module_id,
  slug,
  lesson_number,
  title,
  lesson_role,
  rigor_level,
  estimated_minutes,
  tutor_focus,
  student_focus,
  ai_teaching_note,
  lifecycle_status,
  sort_order
)
select
  module_row.id,
  seed.slug,
  seed.lesson_number,
  seed.title,
  seed.lesson_role,
  seed.rigor_level,
  seed.estimated_minutes,
  'Teach for conceptual understanding first, then mathematical fluency, then transfer to unfamiliar problems.',
  'Build intuition, formal reasoning, calculation skill and interpretation; use retrieval practice and cumulative problem solving.',
  'Do not treat this draft lesson as trusted AI teaching material until academic review and explicit AI Tutor delivery approval.',
  'draft',
  seed.sort_order
from lesson_seed seed
join course_row
  on true
join public.academic_course_modules module_row
  on module_row.course_id = course_row.id
 and module_row.module_key = seed.module_key
on conflict (module_id, slug) do update
set
  lesson_number = excluded.lesson_number,
  title = excluded.title,
  lesson_role = excluded.lesson_role,
  rigor_level = excluded.rigor_level,
  estimated_minutes = excluded.estimated_minutes,
  tutor_focus = excluded.tutor_focus,
  student_focus = excluded.student_focus,
  ai_teaching_note = excluded.ai_teaching_note,
  sort_order = excluded.sort_order,
  updated_at = now();

-- ============================================================
-- ASSESSMENT CONTAINERS
-- Question-bank items are linked later after each assessment
-- blueprint is academically authored.
-- ============================================================

with course_row as (
  select id
  from public.academic_courses
  where code = 'STAT-UG-101'
),
assessment_seed (
  slug,
  title,
  assessment_type,
  marks,
  estimated_minutes,
  sort_order
) as (
  values
    ('diagnostic-foundations', 'Probability Foundations Diagnostic', 'diagnostic', null, 35, 10),
    ('problem-set-1', 'Problem Set 1: Foundations & Conditioning', 'problem_set', 50, 120, 20),
    ('problem-set-2', 'Problem Set 2: Random Variables & Distributions', 'problem_set', 60, 150, 30),
    ('computational-lab', 'Computational Probability Lab', 'coding_lab', 40, 180, 40),
    ('midterm', 'Midterm Examination', 'midterm', 100, 120, 50),
    ('problem-set-3', 'Problem Set 3: Joint Laws, Transformations & Convergence', 'problem_set', 70, 180, 60),
    ('final-exam', 'Final Examination', 'final_exam', 100, 180, 70),
    ('oral-viva', 'Tutor Mastery Oral Viva', 'oral_viva', 40, 45, 80)
)
insert into public.academic_course_assessments (
  course_id,
  slug,
  title,
  assessment_type,
  marks,
  estimated_minutes,
  lifecycle_status,
  sort_order
)
select
  course_row.id,
  seed.slug,
  seed.title,
  seed.assessment_type,
  seed.marks,
  seed.estimated_minutes,
  'draft',
  seed.sort_order
from course_row
cross join assessment_seed seed
on conflict (course_id, slug) do update
set
  title = excluded.title,
  assessment_type = excluded.assessment_type,
  marks = excluded.marks,
  estimated_minutes = excluded.estimated_minutes,
  sort_order = excluded.sort_order,
  updated_at = now();

-- ============================================================
-- VERIFICATION GATE
-- ============================================================

do $verify$
declare
  v_course uuid;
  v_modules integer;
  v_lessons integer;
  v_outcomes integer;
  v_assessments integer;
  v_non_draft integer;
  v_delivery integer;
begin
  select id
  into v_course
  from public.academic_courses
  where code = 'STAT-UG-101';

  if v_course is null then
    raise exception 'STAT-UG-101 not found.';
  end if;

  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id = v_course;

  if v_modules <> 9 then
    raise exception
      'STAT-UG-101 verification failed: expected 9 modules, found %.',
      v_modules;
  end if;

  select count(*)
  into v_lessons
  from public.academic_lessons lesson
  join public.academic_course_modules module
    on module.id = lesson.module_id
  where module.course_id = v_course;

  if v_lessons <> 48 then
    raise exception
      'STAT-UG-101 verification failed: expected 48 lessons, found %.',
      v_lessons;
  end if;

  select count(*)
  into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id = v_course;

  if v_outcomes <> 12 then
    raise exception
      'STAT-UG-101 verification failed: expected 12 outcomes, found %.',
      v_outcomes;
  end if;

  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id = v_course;

  if v_assessments <> 8 then
    raise exception
      'STAT-UG-101 verification failed: expected 8 assessments, found %.',
      v_assessments;
  end if;

  select count(*)
  into v_non_draft
  from public.academic_lessons lesson
  join public.academic_course_modules module
    on module.id = lesson.module_id
  where module.course_id = v_course
    and lesson.lifecycle_status <> 'draft';

  if v_non_draft <> 0 then
    raise exception
      'STAT-UG-101 verification failed: expected all lessons draft, found % non-draft.',
      v_non_draft;
  end if;

  select count(*)
  into v_delivery
  from public.academic_delivery_bindings
  where course_id = v_course
    and enabled = true;

  if v_delivery <> 0 then
    raise exception
      'STAT-UG-101 verification failed: delivery unexpectedly enabled for % target(s).',
      v_delivery;
  end if;
end;
$verify$;

commit;
