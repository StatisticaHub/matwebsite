-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- Course Architecture v1
--
-- 14 course outcomes
-- 9 modules
-- 48 lessons
-- 8 assessment containers
--
-- Mathematical emphasis:
-- finite-sample inference
-- likelihood
-- information bounds
-- sufficiency and completeness
-- exponential families
-- confidence procedures
-- Neyman-Pearson theory
-- likelihood-based testing
-- asymptotic inference
-- decision ideas
--
-- All lifecycle states remain draft.
-- No delivery target is enabled.
-- No approval/publication occurs here.
-- ============================================================

begin;


-- ============================================================
-- 1. PREFLIGHT
-- ============================================================

do $preflight$
declare
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
begin

  if not exists (
    select 1
    from public.academic_courses
    where id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and code='STAT-UG-102'
      and lifecycle_status='draft'
  ) then
    raise exception
      'STAT-UG-102 draft shell not found.';
  end if;

  select count(*)
  into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid;

  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid;

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid;

  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid;

  if v_outcomes<>0
     or v_modules<>0
     or v_lessons<>0
     or v_assessments<>0
  then
    raise exception
      'STAT-UG-102 architecture requires empty shell. outcomes=%, modules=%, lessons=%, assessments=%',
      v_outcomes,
      v_modules,
      v_lessons,
      v_assessments;
  end if;

end;
$preflight$;


-- ============================================================
-- 2. COURSE METADATA
-- ============================================================

update public.academic_courses
set
  description =
    'Mathematical statistical inference covering sampling theory, point estimation, likelihood, information, sufficiency, completeness, confidence procedures, hypothesis testing, optimality, likelihood-based methods, asymptotic theory and introductory decision ideas.',

  minimum_lessons = 40,

  target_min_lessons = 48,

  target_max_lessons = 48,

  prerequisites_note =
    'STAT-UG-101 Probability & Random Variables or equivalent preparation. Students should be comfortable with discrete and continuous random variables, expectation, variance, joint distributions, transformations, conditional expectation, LLN, CLT, algebra and introductory differential calculus.',

  audience_note =
    'Designed for undergraduate students in statistics, mathematics, data science, econometrics, medical statistics and quantitative sciences who require a rigorous mathematical foundation in statistical inference and preparation for advanced mathematical statistics.',

  benchmark_note =
    'Independently authored and benchmarked in scope and mathematical depth against rigorous undergraduate statistical-inference sequences including Harvard STAT 111, Stanford STATS 200, Oxford statistical-inference teaching and Cambridge principles of statistics. Emphasis is placed on derivation, theorem hypotheses, finite-sample reasoning, likelihood theory and asymptotic justification.',

  authoring_standard =
    'MAT University Course Standard v1'

where id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and code='STAT-UG-102';


-- ============================================================
-- 3. COURSE OUTCOMES
-- ============================================================

insert into public.academic_course_learning_outcomes
(
  course_id,
  outcome,
  outcome_type,
  sort_order
)
select
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  v.outcome,
  (
    select o.outcome_type
    from public.academic_course_learning_outcomes o
    join public.academic_courses c
      on c.id=o.course_id
    where c.code='STAT-UG-101'
    order by o.sort_order
    limit 1
  ),
  v.sort_order
from (
  values

  (
    'Formulate statistical models precisely using sample spaces, parameter spaces, random samples, statistics, estimands and estimators, while distinguishing mathematical randomness from observed numerical values.',
    10
  ),

  (
    'Derive sampling distributions and analyse repeated-sampling behaviour of statistics using exact probability arguments where possible.',
    20
  ),

  (
    'Compare estimators using bias, variance, mean squared error, consistency, asymptotic bias and relative efficiency.',
    30
  ),

  (
    'Construct estimators using method-of-moments, estimating-equation and likelihood-based principles.',
    40
  ),

  (
    'Construct and analyse likelihoods, log-likelihoods, score functions, observed information and Fisher information for regular parametric models.',
    50
  ),

  (
    'Derive maximum-likelihood estimators and establish important properties including invariance, consistency and asymptotic normality under stated regularity conditions.',
    60
  ),

  (
    'Use sufficiency, minimal sufficiency, completeness, Rao-Blackwellisation, Lehmann-Scheffe arguments and exponential-family structure to reason about optimal estimation.',
    70
  ),

  (
    'Derive and interpret information inequalities including the Cramer-Rao lower bound, recognising both their mathematical assumptions and their limitations.',
    80
  ),

  (
    'Construct exact and approximate confidence intervals and confidence sets using pivots, inversion, likelihood and asymptotic approximations, and analyse their coverage properties.',
    90
  ),

  (
    'Formulate hypothesis-testing problems using null and alternative parameter spaces, test functions, significance levels, Type I and Type II errors and power functions.',
    100
  ),

  (
    'Derive most-powerful tests using the Neyman-Pearson lemma and reason about uniformly most-powerful procedures for appropriate one-parameter families.',
    110
  ),

  (
    'Derive and compare likelihood-ratio, Wald and score tests, explaining their exact or asymptotic justification and the role of nuisance parameters.',
    120
  ),

  (
    'Apply LLN, CLT, Slutsky theorem, continuous-mapping arguments and the delta method to derive large-sample distributions for estimators and test statistics.',
    130
  ),

  (
    'Integrate estimation, testing, decision-theoretic ideas, multiplicity, simulation and computational verification into mathematically defensible inferential analyses.',
    140
  )

) as v(outcome,sort_order);


-- ============================================================
-- 4. MODULES
-- ============================================================

insert into public.academic_course_modules
(
  course_id,
  module_key,
  title,
  description,
  learning_purpose,
  prerequisites_note,
  lifecycle_status,
  sort_order
)
values

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M01',
  'Mathematical Foundations of Statistical Inference',
  'Formalise statistical experiments, models, parameter spaces, random samples, statistics and sampling distributions.',
  'Establish the mathematical language needed for all later inferential theory.',
  'STAT-UG-101 probability, random variables, expectation and distributions.',
  'draft',
  10
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M02',
  'Point Estimation & Finite-Sample Properties',
  'Develop estimator construction and finite-sample evaluation through bias, risk, MSE, consistency and efficiency.',
  'Treat estimation as a mathematical problem of constructing and comparing random functions of data.',
  'M01 and probability foundations.',
  'draft',
  20
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M03',
  'Likelihood, Score & Maximum Likelihood',
  'Develop likelihood as a function of parameters, maximum-likelihood estimation, score equations and curvature.',
  'Build the central likelihood framework used in modern parametric inference.',
  'M01-M02; differentiation and logarithms.',
  'draft',
  30
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M04',
  'Information, Sufficiency & Optimal Estimation',
  'Develop Fisher information, Cramer-Rao bounds, sufficient statistics, completeness and optimal unbiased estimation.',
  'Introduce the major finite-sample structural results of mathematical statistics.',
  'M01-M03; conditional expectation.',
  'draft',
  40
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M05',
  'Confidence Sets & Interval Estimation',
  'Construct exact and approximate confidence procedures using pivots, inversion, likelihood and asymptotic reasoning.',
  'Connect probability statements about random intervals to inferential statements about fixed parameters.',
  'M01-M04.',
  'draft',
  50
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M06',
  'Hypothesis Testing & Power',
  'Develop the mathematical framework of tests, errors, rejection regions, p-values and power functions.',
  'Move from informal testing recipes to formal decision rules with controlled error probabilities.',
  'M01-M05.',
  'draft',
  60
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M07',
  'Optimal & Likelihood-Based Tests',
  'Develop Neyman-Pearson theory, most-powerful tests and likelihood-based testing methods.',
  'Study principled construction and comparison of tests rather than isolated procedures.',
  'M03-M06.',
  'draft',
  70
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M08',
  'Asymptotic Statistical Inference',
  'Use convergence theory to justify large-sample estimation, confidence intervals and hypothesis tests.',
  'Connect probability limit theorems to modern statistical inference.',
  'STAT-UG-101 LLN/CLT; M01-M07.',
  'draft',
  80
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  'M09',
  'Decision Theory, Multiplicity & Inferential Synthesis',
  'Introduce loss, risk, multiple testing and integrated inferential reasoning.',
  'Provide a bridge from classical inference to modern statistical decision-making and advanced study.',
  'M01-M08.',
  'draft',
  90
);


-- ============================================================
-- 5. LESSONS
-- ============================================================

insert into public.academic_lessons
(
  module_id,
  slug,
  lesson_number,
  title,
  summary,
  lesson_role,
  rigor_level,
  estimated_minutes,
  prerequisites_note,
  tutor_focus,
  student_focus,
  ai_teaching_note,
  lifecycle_status,
  sort_order
)
select
  m.id,
  l.slug,
  l.lesson_number,
  l.title,
  l.summary,
  l.lesson_role,
  l.rigor_level,
  l.estimated_minutes,
  l.prerequisites_note,
  l.tutor_focus,
  l.student_focus,
  l.ai_teaching_note,
  'draft',
  l.sort_order
from (
  values

-- ============================================================
-- M01 · 1-5
-- ============================================================

(
'M01','stat-ug-102-l01',1,
'Statistical Experiments, Models & Parameter Spaces',
'Formalise a statistical experiment through a family of probability distributions indexed by an unknown parameter.',
'core',5,165,
'STAT-UG-101 probability models.',
'Emphasise the distinction between the observable random object, its distribution and the unknown parameter.',
'Write and interpret parametric models such as Bernoulli, Poisson, exponential and normal families.',
'Use explicit notation such as {P_theta: theta in Theta}; distinguish data space from parameter space.',
10
),

(
'M01','stat-ug-102-l02',2,
'Random Samples, Statistics & Sampling Distributions',
'Develop random samples, iid assumptions, statistics and the induced probability distribution of a statistic.',
'core',5,165,
'Lesson 1.',
'Make clear that a statistic is itself a random variable before observation.',
'Derive simple sampling distributions from first principles.',
'Prioritise derivation and repeated-sampling reasoning over memorised formulae.',
20
),

(
'M01','stat-ug-102-l03',3,
'Estimands, Estimators & Estimates',
'Distinguish population quantities, statistical functionals, estimands, estimators and realised estimates.',
'core',5,155,
'Lessons 1-2.',
'Prevent notation from concealing the random versus fixed distinction.',
'Translate scientific questions into formally defined estimands.',
'Use precise parameter/estimator/estimate language throughout.',
30
),

(
'M01','stat-ug-102-l04',4,
'Exact Sampling Theory for Means, Variances & Proportions',
'Derive key finite-sample distributions including normal means, chi-square variance statistics and binomial proportions.',
'core',5,180,
'Lessons 1-3; normal, binomial and chi-square distributions.',
'Derive rather than state classical pivots.',
'Work with exact finite-sample distributions that later generate intervals and tests.',
'Show assumptions explicitly, especially normality and independence.',
40
),

(
'M01','stat-ug-102-l05',5,
'Statistical Procedures, Loss & Criteria for Comparison',
'Frame estimation and testing as procedures whose quality depends on probability behaviour across parameter values.',
'core',5,160,
'Lessons 1-4.',
'Introduce risk and performance criteria without yet developing full decision theory.',
'Compare statistical procedures using mathematically defined criteria.',
'Prepare learners for bias, MSE, power and optimality.',
50
),


-- ============================================================
-- M02 · 6-11
-- ============================================================

(
'M02','stat-ug-102-l06',6,
'Bias & Unbiased Estimation',
'Define finite-sample bias and derive unbiased estimators in standard parametric models.',
'core',5,170,
'M01.',
'Distinguish unbiasedness from accuracy or optimality.',
'Calculate expectations of estimators and determine bias.',
'Include counterexamples showing why unbiasedness alone is insufficient.',
60
),

(
'M02','stat-ug-102-l07',7,
'Variance, Standard Error & Mean Squared Error',
'Derive estimator variance and the bias-variance decomposition of mean squared error.',
'core',5,170,
'Lesson 6.',
'Derive MSE = variance + squared bias carefully.',
'Compare estimators under quadratic loss.',
'Use both symbolic and numerical comparisons.',
70
),

(
'M02','stat-ug-102-l08',8,
'Consistency & Large-Sample Behaviour of Estimators',
'Define weak and strong consistency and connect them to probability convergence.',
'core',5,170,
'STAT-UG-101 convergence; Lessons 6-7.',
'Separate finite-sample quality from asymptotic quality.',
'Prove consistency for sample mean and selected estimators.',
'Use LLN explicitly and identify required assumptions.',
80
),

(
'M02','stat-ug-102-l09',9,
'Efficiency, Relative Efficiency & Estimator Comparison',
'Compare estimators through variance, MSE and asymptotic efficiency.',
'core',5,170,
'Lessons 6-8.',
'Avoid using efficiency without specifying the comparator or class.',
'Rank estimators under clearly stated criteria.',
'Distinguish finite-sample and asymptotic efficiency.',
90
),

(
'M02','stat-ug-102-l10',10,
'Method of Moments & Estimating Equations',
'Construct estimators by matching theoretical and empirical moments and introduce estimating-equation reasoning.',
'core',5,175,
'Lessons 6-9.',
'Derive rather than simply apply moment estimators.',
'Solve one- and multi-parameter moment equations.',
'Compare moment estimators to likelihood estimators later.',
100
),

(
'M02','stat-ug-102-l11',11,
'Finite-Sample Estimation Problem Class',
'Integrate unbiasedness, MSE, consistency, efficiency and method-of-moments reasoning.',
'problem_class',5,180,
'Lessons 6-10.',
'Require multi-step derivation and comparison.',
'Defend estimator choices mathematically.',
'Use exam-style proofs, counterexamples and derivations.',
110
),


-- ============================================================
-- M03 · 12-17
-- ============================================================

(
'M03','stat-ug-102-l12',12,
'Likelihood as a Function of the Parameter',
'Define likelihood formally for discrete and continuous models and distinguish it from probability in the data argument.',
'core',5,175,
'M01-M02.',
'Correct the common misconception that likelihood is a probability distribution over theta.',
'Construct likelihoods from iid models.',
'Use likelihood proportionality carefully.',
120
),

(
'M03','stat-ug-102-l13',13,
'Log-Likelihood, Likelihood Geometry & Reparameterisation',
'Study log-likelihoods, relative likelihood, parameter transformations and the geometry of likelihood surfaces.',
'core',5,175,
'Lesson 12.',
'Use derivatives and curvature to develop likelihood intuition.',
'Transform and compare likelihood representations.',
'Include one- and two-parameter examples.',
130
),

(
'M03','stat-ug-102-l14',14,
'Maximum-Likelihood Estimation',
'Derive maximum-likelihood estimators analytically and examine boundary and non-regular cases.',
'core',5,185,
'Lessons 12-13; calculus.',
'Check parameter-space constraints and second-order conditions.',
'Derive MLEs for Bernoulli, Poisson, exponential and normal models.',
'Include examples where the maximum occurs at a boundary.',
140
),

(
'M03','stat-ug-102-l15',15,
'Score Functions & Likelihood Equations',
'Define the score, derive score equations and examine zero-expectation properties under regularity conditions.',
'core',5,175,
'Lessons 12-14.',
'Keep sample score and individual score notation distinct.',
'Derive and solve score equations.',
'State exactly when E_theta[U(theta)] = 0 is valid.',
150
),

(
'M03','stat-ug-102-l16',16,
'Observed Information & Fisher Information',
'Develop observed curvature and expected Fisher information in scalar and multiparameter models.',
'core',5,180,
'Lessons 12-15; second derivatives.',
'Relate information to local likelihood concentration.',
'Calculate information directly and via score variance where justified.',
'Explicitly identify regularity assumptions.',
160
),

(
'M03','stat-ug-102-l17',17,
'Invariance, Numerical Optimisation & MLE Pathologies',
'Study invariance of the MLE, numerical maximisation and examples where standard likelihood theory behaves unusually.',
'core',5,180,
'Lessons 12-16.',
'Prevent blind use of MLE machinery.',
'Recognise non-identifiability, boundary maxima and unstable likelihoods.',
'Use computational likelihood profiling where helpful.',
170
),


-- ============================================================
-- M04 · 18-23
-- ============================================================

(
'M04','stat-ug-102-l18',18,
'The Cramer-Rao Information Inequality',
'Derive the scalar Cramer-Rao lower bound and examine the assumptions required for its validity.',
'core',5,190,
'M03.',
'Present the derivation using covariance with the score and Cauchy-Schwarz.',
'Compute lower bounds and test whether unbiased estimators attain them.',
'Do not present the bound without its regularity conditions.',
180
),

(
'M04','stat-ug-102-l19',19,
'Efficient Estimators & Equality in the Information Bound',
'Characterise equality conditions in the Cramer-Rao bound and connect information to estimator efficiency.',
'core',5,170,
'Lesson 18.',
'Develop exact efficiency as a finite-sample property.',
'Identify efficient estimators in standard families.',
'Compare attainability across models.',
190
),

(
'M04','stat-ug-102-l20',20,
'Sufficient Statistics & the Factorisation Theorem',
'Define sufficiency and prove/apply the Neyman-Fisher factorisation criterion.',
'core',5,190,
'Conditional probability and likelihood.',
'Explain sufficiency as preservation of parameter information.',
'Derive sufficient statistics for common models.',
'Include both discrete and density-based factorisation examples.',
200
),

(
'M04','stat-ug-102-l21',21,
'Minimal Sufficiency & Likelihood-Ratio Criteria',
'Develop minimal sufficiency and criteria based on likelihood ratios.',
'core',5,180,
'Lesson 20.',
'Distinguish sufficient from minimal sufficient statistics.',
'Prove minimal sufficiency in selected standard families.',
'Keep proofs within strong undergraduate scope.',
210
),

(
'M04','stat-ug-102-l22',22,
'Rao-Blackwellisation, Completeness & Lehmann-Scheffe',
'Use conditioning to improve estimators and introduce completeness as the route to unique UMVU estimation.',
'core',5,200,
'Conditional expectation; Lessons 20-21.',
'Derive Rao-Blackwell rather than merely state it.',
'Construct improved estimators and identify UMVU procedures.',
'Explain completeness carefully through expectation identities.',
220
),

(
'M04','stat-ug-102-l23',23,
'Exponential Families & Inferential Structure',
'Develop one-parameter and multiparameter exponential-family form and connect it to sufficiency, completeness and information.',
'core',5,190,
'Lessons 18-22.',
'Show how apparently different distributions share common inferential structure.',
'Identify natural statistics and natural parameters.',
'Use Bernoulli, Poisson, exponential and normal examples.',
230
),


-- ============================================================
-- M05 · 24-29
-- ============================================================

(
'M05','stat-ug-102-l24',24,
'Confidence Sets & Coverage Probability',
'Define confidence procedures as random sets and distinguish coverage from posterior probability.',
'core',5,175,
'M01-M04.',
'Emphasise repeated-sampling interpretation mathematically.',
'Calculate and interpret coverage probabilities.',
'Use explicit random-interval notation.',
240
),

(
'M05','stat-ug-102-l25',25,
'Pivotal Quantities & Exact Confidence Intervals',
'Construct confidence intervals by identifying statistics whose distributions do not depend on unknown parameters.',
'core',5,185,
'Lesson 24.',
'Derive intervals algebraically from probability statements.',
'Build exact pivots for normal means and variances.',
'Make inversion steps explicit.',
250
),

(
'M05','stat-ug-102-l26',26,
'Normal Mean, Variance & Student t Theory',
'Derive exact normal-theory confidence procedures using normal, chi-square and Student t distributions.',
'core',5,200,
'Lesson 25; exact sampling distributions.',
'Explain why the t distribution emerges from independent normal and chi-square components.',
'Derive one-sample mean and variance intervals.',
'Connect directly to Cochran-style decomposition where appropriate.',
260
),

(
'M05','stat-ug-102-l27',27,
'Confidence Intervals for Proportions, Rates & Contrasts',
'Develop exact and approximate intervals for binomial probabilities, Poisson rates and differences between parameters.',
'core',5,180,
'Lessons 24-26.',
'Contrast exact coverage with normal approximations.',
'Construct and critique commonly used interval procedures.',
'Include boundary and small-sample behaviour.',
270
),

(
'M05','stat-ug-102-l28',28,
'Confidence Sets by Test Inversion & Likelihood',
'Connect confidence procedures to hypothesis-test inversion and likelihood regions.',
'core',5,185,
'Lessons 24-27.',
'Develop duality between tests and confidence sets.',
'Invert acceptance regions and interpret likelihood support regions.',
'Prepare learners for likelihood-ratio tests.',
280
),

(
'M05','stat-ug-102-l29',29,
'Bootstrap & Computational Confidence Procedures',
'Introduce parametric and nonparametric bootstrap intervals and use simulation to assess coverage.',
'lab',5,180,
'Lessons 24-28; basic programming helpful.',
'Keep computational procedures tied to sampling distributions.',
'Simulate interval coverage and diagnose approximation failure.',
'Use R/Python demonstrations without replacing mathematical reasoning.',
290
),


-- ============================================================
-- M06 · 30-35
-- ============================================================

(
'M06','stat-ug-102-l30',30,
'Statistical Hypotheses, Tests & Test Functions',
'Formalise null and alternative parameter spaces and define deterministic and randomised tests.',
'core',5,175,
'M01-M05.',
'Present testing as a function of the observed sample.',
'Write formal rejection regions and test functions.',
'Distinguish simple and composite hypotheses.',
300
),

(
'M06','stat-ug-102-l31',31,
'Type I Error, Type II Error & Power Functions',
'Define size, level, Type II error and power as functions over the parameter space.',
'core',5,185,
'Lesson 30.',
'Make clear that power is a function, not a single number.',
'Derive power curves for elementary tests.',
'Use exact probability calculations.',
310
),

(
'M06','stat-ug-102-l32',32,
'Critical Regions, Significance Levels & Exact Tests',
'Construct rejection regions with controlled size and analyse discreteness and conservative tests.',
'core',5,180,
'Lessons 30-31.',
'Show how critical values arise from null distributions.',
'Construct exact binomial and normal-model tests.',
'Discuss inability to attain exact alpha in discrete settings.',
320
),

(
'M06','stat-ug-102-l33',33,
'p-values as Random Variables',
'Define p-values formally and study their distribution under null and alternative models.',
'core',5,180,
'Lessons 30-32.',
'Move beyond procedural interpretations of p-values.',
'Derive p-values and interpret them without probability-of-null fallacies.',
'Discuss uniformity under continuous simple null models.',
330
),

(
'M06','stat-ug-102-l34',34,
'One- and Two-Sample Parametric Tests',
'Derive classical z, t and variance procedures from exact sampling theory.',
'core',5,185,
'M05 and Lessons 30-33.',
'Connect formulas to pivots rather than treating them as recipes.',
'Derive and interpret classical parametric tests.',
'Distinguish paired and independent designs.',
340
),

(
'M06','stat-ug-102-l35',35,
'Hypothesis Testing Problem Class',
'Integrate significance, size, power, p-values, exact testing and confidence-test duality.',
'problem_class',5,190,
'Lessons 30-34.',
'Use derivation-heavy exam questions.',
'Construct, analyse and critique testing procedures.',
'Require explicit parameter spaces and assumptions.',
350
),


-- ============================================================
-- M07 · 36-40
-- ============================================================

(
'M07','stat-ug-102-l36',36,
'The Neyman-Pearson Lemma',
'State, prove and apply the Neyman-Pearson lemma for simple null versus simple alternative hypotheses.',
'core',5,205,
'M03 and M06.',
'Give a careful proof and distinguish necessity from sufficiency where relevant.',
'Derive likelihood-ratio rejection regions.',
'Use normal, exponential and Bernoulli examples.',
360
),

(
'M07','stat-ug-102-l37',37,
'Most-Powerful & Uniformly Most-Powerful Tests',
'Extend Neyman-Pearson reasoning to one-sided composite alternatives and monotone likelihood-ratio settings.',
'core',5,195,
'Lesson 36.',
'Clarify why UMP tests do not always exist.',
'Derive UMP procedures for suitable one-parameter families.',
'Introduce monotone likelihood ratio at an appropriate undergraduate level.',
370
),

(
'M07','stat-ug-102-l38',38,
'Generalised Likelihood-Ratio Tests',
'Derive the likelihood-ratio statistic for composite hypotheses and interpret constrained versus unconstrained maximisation.',
'core',5,190,
'M03 and Lessons 36-37.',
'Use exact finite-sample examples before asymptotic chi-square theory.',
'Construct likelihood-ratio tests from first principles.',
'Prepare for Wilks-type asymptotics.',
380
),

(
'M07','stat-ug-102-l39',39,
'Wald, Score & Likelihood-Ratio Tests',
'Develop the three classical likelihood-based testing paradigms and compare their local approximations.',
'core',5,195,
'M03, M06 and Lesson 38.',
'Show how all three arise from local likelihood geometry.',
'Calculate Wald, score and LR statistics in standard models.',
'Emphasise finite-sample non-equivalence and asymptotic equivalence.',
390
),

(
'M07','stat-ug-102-l40',40,
'Nuisance Parameters & Profile Likelihood',
'Develop nuisance-parameter reasoning, constrained estimation and profile likelihood.',
'core',5,185,
'Lessons 38-39.',
'Prevent incorrect treatment of nuisance parameters as fixed known quantities.',
'Construct profile likelihoods and likelihood-ratio statistics.',
'Use two-parameter normal examples.',
400
),


-- ============================================================
-- M08 · 41-45
-- ============================================================

(
'M08','stat-ug-102-l41',41,
'Probability Convergence Revisited for Inference',
'Revisit convergence in probability and distribution through the lens of estimator sequences.',
'core',5,175,
'STAT-UG-101 convergence theory.',
'Translate abstract convergence into inferential approximation.',
'Prove elementary convergence statements for estimators.',
'Use sequence-of-model notation carefully.',
410
),

(
'M08','stat-ug-102-l42',42,
'Slutsky Theorem & Continuous-Mapping Arguments',
'Use Slutsky and continuous-mapping results to derive limiting distributions involving estimated nuisance quantities.',
'core',5,185,
'Lesson 41; LLN and CLT.',
'Show each convergence step explicitly.',
'Derive studentisation-style approximations.',
'Keep stochastic and deterministic convergence distinct.',
420
),

(
'M08','stat-ug-102-l43',43,
'The Delta Method',
'Derive the univariate delta method from Taylor expansion and extend to multivariate transformations.',
'core',5,195,
'Lesson 42; differentiation.',
'Connect Taylor approximation to stochastic convergence.',
'Derive asymptotic variances for transformed estimators.',
'Include failure when the first derivative vanishes.',
430
),

(
'M08','stat-ug-102-l44',44,
'Asymptotic Normality of Maximum-Likelihood Estimators',
'Derive the standard asymptotic normality result for regular MLEs using a score expansion.',
'core',5,210,
'M03 and Lessons 41-43.',
'Make the Taylor expansion of the score explicit and identify regularity assumptions.',
'Understand why inverse Fisher information appears as asymptotic variance.',
'Do not present the theorem without conditions.',
440
),

(
'M08','stat-ug-102-l45',45,
'Wilks Phenomenon, Large-Sample Tests & Failure of Regularity',
'Develop chi-square likelihood-ratio asymptotics and examine boundary, weak-identification and non-regular failures.',
'core',5,200,
'Lessons 38-44.',
'Balance standard asymptotic theory with counterexamples.',
'Apply large-sample LR/Wald/score approximations critically.',
'Include examples where nominal asymptotics can mislead.',
450
),


-- ============================================================
-- M09 · 46-48
-- ============================================================

(
'M09','stat-ug-102-l46',46,
'Statistical Decision Theory: Loss, Risk & Bayes Rules',
'Introduce actions, loss functions, risk functions, Bayes risk and minimax ideas.',
'core',5,190,
'M01-M08.',
'Connect estimation and testing to a common decision-theoretic framework.',
'Compute risk functions for simple procedures.',
'Keep Bayesian material decision-theoretic rather than turning into a full Bayesian course.',
460
),

(
'M09','stat-ug-102-l47',47,
'Multiple Testing, Family-Wise Error & False Discovery',
'Develop multiplicity mathematically through family-wise error, Bonferroni control and false-discovery concepts.',
'core',5,180,
'M06-M08.',
'Show why repeated testing changes global error behaviour.',
'Calculate family-wise error and apply multiplicity corrections.',
'Distinguish confirmatory and exploratory goals.',
470
),

(
'M09','stat-ug-102-l48',48,
'Statistical Inference Synthesis: From Model to Defensible Conclusion',
'Integrate model specification, estimation, uncertainty, testing, asymptotics, computation and decision criteria in full inferential case studies.',
'case_study',5,210,
'Lessons 1-47.',
'Require learners to justify every inferential step and every assumption.',
'Construct complete mathematical analyses rather than isolated calculations.',
'Use synthesis problems suitable for advanced undergraduate examination and viva preparation.',
480
)

) as l(
  module_key,
  slug,
  lesson_number,
  title,
  summary,
  lesson_role,
  rigor_level,
  estimated_minutes,
  prerequisites_note,
  tutor_focus,
  student_focus,
  ai_teaching_note,
  sort_order
)
join public.academic_course_modules m
  on m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
 and m.module_key=l.module_key;


-- ============================================================
-- 6. ASSESSMENT CONTAINERS
-- ============================================================

insert into public.academic_course_assessments
(
  course_id,
  module_id,
  slug,
  title,
  assessment_type,
  description,
  marks,
  estimated_minutes,
  lifecycle_status,
  sort_order
)
values

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  null,
  'statistical-inference-diagnostic',
  'Statistical Inference Diagnostic',
  'diagnostic',
  'Diagnostic assessment of probability distributions, expectation, variance, transformations, conditional expectation, LLN, CLT, algebra and calculus prerequisites.',
  40,
  50,
  'draft',
  10
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  null,
  'problem-set-1-estimation-finite-sample-theory',
  'Problem Set 1: Estimation & Finite-Sample Theory',
  'problem_set',
  'Rigorous problems on sampling distributions, unbiasedness, variance, MSE, consistency, efficiency and method-of-moments estimation.',
  70,
  180,
  'draft',
  20
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  null,
  'problem-set-2-likelihood-information-sufficiency',
  'Problem Set 2: Likelihood, Information & Sufficiency',
  'problem_set',
  'Derivation-heavy problems on likelihood, score, Fisher information, maximum likelihood, Cramer-Rao bounds, sufficiency, completeness and exponential families.',
  80,
  210,
  'draft',
  30
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  null,
  'computational-inference-lab',
  'Computational Inference & Simulation Lab',
  'coding_lab',
  'R/Python investigation of estimator sampling distributions, likelihood surfaces, confidence coverage, power, bootstrap procedures and asymptotic approximations.',
  60,
  180,
  'draft',
  40
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  null,
  'midterm-examination',
  'Midterm Examination',
  'midterm',
  'Mathematical examination covering statistical models, estimation, likelihood, information, sufficiency and confidence procedures.',
  100,
  120,
  'draft',
  50
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  null,
  'problem-set-3-testing-asymptotics',
  'Problem Set 3: Optimal Testing & Asymptotic Inference',
  'problem_set',
  'Advanced problems on Neyman-Pearson theory, power, likelihood-ratio tests, Wald and score tests, Slutsky theorem, delta method and asymptotic MLE theory.',
  80,
  210,
  'draft',
  60
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  null,
  'final-examination',
  'Final Examination',
  'final_exam',
  'Comprehensive mathematical-statistics examination integrating finite-sample estimation, likelihood theory, confidence procedures, testing and asymptotics.',
  120,
  180,
  'draft',
  70
),

(
  '9496da24-3085-4e21-81d1-a56cf8b13116'::uuid,
  null,
  'statistical-inference-oral-viva',
  'Statistical Inference Oral Viva',
  'oral_viva',
  'Oral defence of proofs, regularity assumptions, estimator properties, likelihood arguments, testing optimality, asymptotic approximations and inferential interpretation.',
  50,
  60,
  'draft',
  80
);


-- ============================================================
-- 7. VERIFY ARCHITECTURE
-- ============================================================

do $verify$
declare
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
  v_min_lesson integer;
  v_max_lesson integer;
  v_non_draft_modules integer;
  v_non_draft_lessons integer;
  v_non_draft_assessments integer;
begin

  select count(*)
  into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid;

  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid;

  select
    count(*),
    min(l.lesson_number),
    max(l.lesson_number)
  into
    v_lessons,
    v_min_lesson,
    v_max_lesson
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid;

  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid;

  select count(*)
  into v_non_draft_modules
  from public.academic_course_modules
  where course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and lifecycle_status<>'draft';

  select count(*)
  into v_non_draft_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and l.lifecycle_status<>'draft';

  select count(*)
  into v_non_draft_assessments
  from public.academic_course_assessments
  where course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and lifecycle_status<>'draft';

  if v_outcomes<>14
     or v_modules<>9
     or v_lessons<>48
     or v_assessments<>8
     or v_min_lesson<>1
     or v_max_lesson<>48
     or v_non_draft_modules<>0
     or v_non_draft_lessons<>0
     or v_non_draft_assessments<>0
  then
    raise exception
      'STAT-UG-102 architecture verification failed. outcomes=%, modules=%, lessons=%, assessments=%, min=%, max=%, non_draft_modules=%, non_draft_lessons=%, non_draft_assessments=%',
      v_outcomes,
      v_modules,
      v_lessons,
      v_assessments,
      v_min_lesson,
      v_max_lesson,
      v_non_draft_modules,
      v_non_draft_lessons,
      v_non_draft_assessments;
  end if;

end;
$verify$;


commit;
