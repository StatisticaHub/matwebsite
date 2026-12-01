-- ============================================================
-- MATH-UG-101 · Calculus & Analysis Foundations
-- Course architecture v1
--
-- 14 learning outcomes
-- 9 modules
-- 48 lessons
-- 8 assessment containers
--
-- All academic lifecycle states remain draft.
-- No tutor-training, AI Tutor, student-learning or public delivery
-- target is enabled by this migration.
--
-- Progression:
-- computational calculus -> theorem use -> proof -> analysis
-- ============================================================

begin;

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
    where id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid
      and code='MATH-UG-101'
      and lifecycle_status='draft'
  ) then
    raise exception 'MATH-UG-101 draft shell not found.';
  end if;

  select count(*) into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid;

  select count(*) into v_modules
  from public.academic_course_modules
  where course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid;

  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid;

  select count(*) into v_assessments
  from public.academic_course_assessments
  where course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid;

  if v_outcomes <> 0
     or v_modules <> 0
     or v_lessons <> 0
     or v_assessments <> 0
  then
    raise exception
      'MATH-UG-101 architecture install requires empty shell. outcomes=%, modules=%, lessons=%, assessments=%',
      v_outcomes,v_modules,v_lessons,v_assessments;
  end if;
end;
$preflight$;

update public.academic_courses
set
  description =
    'Single-variable calculus and foundational real analysis: functions, limits, continuity, differentiation, integration, sequences, series, Taylor approximation and rigorous proof.',
  minimum_lessons = 40,
  target_min_lessons = 48,
  target_max_lessons = 48,
  prerequisites_note =
    'Strong secondary-school algebra, functions and trigonometry are recommended. Prior calculus is helpful but not required.',
  audience_note =
    'Designed for undergraduate learners in mathematics, statistics, data science, economics, physics, engineering and related quantitative disciplines who need both computational calculus and a rigorous transition to analysis.',
  benchmark_note =
    'Independently developed against the breadth of university single-variable calculus and introductory real-analysis pathways, with explicit progression from computation to formal definitions, theorem use, proof and counterexample.',
  authoring_standard =
    'MAT Calculus & Analysis Foundations Course Standard v1'
where id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid
  and code='MATH-UG-101';

insert into public.academic_course_learning_outcomes
(
  course_id,
  outcome,
  outcome_type,
  sort_order
)
select
  '56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,
  v.outcome,
  (
    select o.outcome_type
    from public.academic_course_learning_outcomes o
    join public.academic_courses c on c.id=o.course_id
    where c.code='MEDSTAT-UG-101'
    order by o.sort_order
    limit 1
  ),
  v.sort_order
from (
  values
('Analyse functions using domain, range, composition, inverse structure, graphical behaviour and the major elementary function families used in calculus.',10),
('Compute and interpret limits using algebraic, graphical and asymptotic reasoning, while distinguishing heuristic evidence from proof.',20),
('Use the epsilon-delta definition to prove elementary limits and explain how formal quantifiers encode rigorous limiting behaviour.',30),
('Analyse continuity and apply the Intermediate Value Theorem, Extreme Value Theorem and related consequences on intervals.',40),
('Define the derivative as a limit and derive the principal differentiation rules from first principles or previously established theorems.',50),
('Apply differentiation to approximation, monotonicity, extrema, concavity, optimisation, related rates and elementary mathematical models.',60),
('State, prove and apply Rolle''s Theorem and the Mean Value Theorem, and use them to justify key consequences of differential calculus.',70),
('Construct definite integrals from Riemann sums and explain the conceptual relationship among accumulation, area, antiderivatives and the Fundamental Theorem of Calculus.',80),
('Evaluate integrals using substitution, integration by parts, partial fractions and other standard techniques, and apply integration to geometric and modelling problems.',90),
('Determine convergence of improper integrals, sequences and infinite series using definitions, comparison arguments and standard convergence tests.',100),
('Distinguish absolute from conditional convergence and reason correctly about rearrangement, approximation and convergence of infinite processes.',110),
('Analyse power series and Taylor expansions, determine intervals or radii of convergence and quantify approximation error using remainder estimates.',120),
('Use completeness, subsequences, Cauchy sequences, compact-interval arguments and rigorous definitions to transition from computational calculus to real analysis.',130),
('Construct proofs, identify invalid arguments, produce counterexamples and synthesise calculus and analysis results in unfamiliar problems.',140)
) as v(outcome,sort_order);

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
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M01','Functions, Real Numbers & Mathematical Reasoning','Build the algebraic, functional and logical language required for university calculus and the later transition to proof.','Establish precise function language, mathematical notation and proof habits before limits are formalised.','Strong secondary-school algebra and trigonometry are recommended.','draft',10),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M02','Limits & Continuity','Develop limits from graphical and computational intuition through formal epsilon-delta reasoning and the principal theorems of continuity.','Move deliberately from calculation to definition, proof and theorem-based reasoning.','M01.','draft',20),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M03','Differentiation: Definition, Rules & Theorems','Develop the derivative from its limit definition, establish differentiation rules and prove the central mean-value theorems.','Connect computational differentiation with local linear structure and rigorous justification.','M01-M02.','draft',30),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M04','Applications of Differentiation','Use derivatives to analyse functions, approximate change and solve optimisation, rate and modelling problems.','Turn derivative calculations into disciplined mathematical conclusions about behaviour and models.','M03.','draft',40),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M05','Integration & the Fundamental Theorem','Develop integration from accumulation and Riemann sums through the Fundamental Theorem and major integration techniques.','Unify geometric, analytic and antiderivative interpretations of the integral.','M02-M04.','draft',50),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M06','Improper Integrals, Sequences & Infinite Series','Study convergence of improper integrals, sequences and series and develop systematic criteria for infinite processes.','Build the convergence language needed for rigorous analysis and approximation.','M02 and M05.','draft',60),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M07','Power Series & Taylor Analysis','Develop power series, Taylor polynomials, Taylor series and quantitative approximation with remainder control.','Connect local derivatives, infinite series and approximation theory.','M03 and M06.','draft',70),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M08','Rigorous Real Analysis Foundations','Strengthen calculus through completeness, subsequences, Cauchy convergence, rigorous continuity, differentiability and Riemann integration.','Make the transition from using calculus theorems to understanding why they are true and when they apply.','M02-M07 plus increasing proof maturity.','draft',80),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,'M09','Synthesis, Counterexamples & Transition to Analysis','Consolidate the course through function-sequence convergence, counterexamples and integrated proof-based problem solving.','Prepare learners for a dedicated real-analysis course by emphasising theorem hypotheses, failure modes and proof construction.','M01-M08.','draft',90);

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
('M01','math-ug-101-l01',1,'Functions, Domains, Ranges & Representations','Define functions precisely and move fluently among formulas, graphs, tables and verbal descriptions.','core',2,115,'Secondary-school algebra.','Separate a function from a formula and emphasise domain/codomain choices.','Identify functions, domains, ranges and equivalent representations.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',10),
('M01','math-ug-101-l02',2,'Polynomial, Rational, Exponential, Logarithmic & Trigonometric Functions','Review the elementary function families that form the computational language of calculus.','core',2,125,'Lesson 1.','Emphasise structural features, not formula memorisation.','Recognise growth, symmetry, zeros, periodicity and domain restrictions.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',20),
('M01','math-ug-101-l03',3,'Composition, Inverse Functions & Transformations','Develop composition, inverses and graph transformations with attention to domain restrictions.','core',2,120,'Lessons 1-2.','Prevent confusion between reciprocal and inverse function.','Construct compositions and inverses and interpret transformed graphs.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',30),
('M01','math-ug-101-l04',4,'Mathematical Statements, Quantifiers & Proof Strategies','Introduce implication, equivalence, quantifiers, direct proof, contradiction, contrapositive and counterexample.','core',3,135,'Lessons 1-3.','Establish proof language before epsilon-delta work.','Translate mathematical statements and construct short elementary proofs.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',40),
('M01','math-ug-101-l05',5,'The Real Number Line, Bounds, Supremum & Infimum','Develop order, intervals, boundedness and the least-upper-bound language that later supports rigorous analysis.','core',3,135,'Lessons 1-4.','Introduce completeness conceptually without front-loading advanced proof.','Distinguish maximum from supremum and minimum from infimum.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',50),
('M02','math-ug-101-l06',6,'What Does It Mean to Approach a Limit?','Develop one-variable limits through tables, graphs, local behaviour and limiting processes.','core',2,120,'M01.','Separate function value from limiting value.','Explain limits and diagnose removable, jump and divergent behaviour.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',60),
('M02','math-ug-101-l07',7,'Limit Laws & Algebraic Evaluation','Establish and apply limit laws, factorisation, rationalisation, squeeze reasoning and standard trigonometric limits.','core',3,140,'Lesson 6.','Require justification for algebraic transformations and theorem use.','Evaluate nontrivial limits using appropriate methods.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',70),
('M02','math-ug-101-l08',8,'One-Sided, Infinite Limits & Asymptotic Behaviour','Study one-sided limits, vertical asymptotes, limits at infinity and horizontal or oblique asymptotic behaviour.','core',3,135,'Lessons 6-7.','Distinguish an infinite limit from a finite real limit.','Analyse endpoint and long-run behaviour precisely.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',80),
('M02','math-ug-101-l09',9,'The Epsilon-Delta Definition of a Limit','Introduce the formal definition of a function limit and construct elementary epsilon-delta proofs.','core',5,165,'Lessons 4,6-8.','Make the quantifier order explicit and connect proof bounds to graphical intuition.','Prove simple linear and quadratic limits using epsilon-delta arguments.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',90),
('M02','math-ug-101-l10',10,'Continuity: Definitions, Algebra & Composition','Define continuity pointwise and on intervals and establish closure under algebraic operations and composition.','core',4,145,'Lessons 6-9.','Link continuity to limits rather than visual smoothness alone.','Determine continuity and classify discontinuities.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',100),
('M02','math-ug-101-l11',11,'Intermediate & Extreme Value Theorems','State, interpret and apply the Intermediate Value and Extreme Value Theorems with careful attention to hypotheses.','core',4,150,'Lesson 10.','Train theorem-hypothesis checking before application.','Use continuity on intervals to prove existence and extrema statements.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',110),
('M03','math-ug-101-l12',12,'Derivative as a Limit & Local Linear Change','Define the derivative from a difference quotient and interpret it as slope, rate and local linear response.','core',3,135,'M02.','Connect derivative existence to a limiting process.','Compute derivatives from first principles and interpret units.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',120),
('M03','math-ug-101-l13',13,'Derivative Rules from Structure','Develop sum, constant-multiple, product and quotient rules and justify them from limit algebra.','core',4,145,'Lesson 12.','Show why rules are true before routine use.','Derive and apply principal differentiation rules.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',130),
('M03','math-ug-101-l14',14,'Chain Rule & Differentiation of Compositions','Develop the chain rule conceptually, algebraically and through nested-function problems.','core',4,145,'Lessons 12-13.','Avoid purely mnemonic ''outside-inside'' teaching.','Differentiate compositions and explain dependency structure.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',140),
('M03','math-ug-101-l15',15,'Inverse, Implicit & Logarithmic Differentiation','Differentiate inverse relations, implicitly defined curves and products or powers using logarithmic methods.','core',4,145,'Lessons 12-14.','Track local solvability and domain assumptions.','Differentiate implicit and inverse relationships accurately.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',150),
('M03','math-ug-101-l16',16,'Derivatives of Trigonometric, Exponential & Logarithmic Functions','Develop the derivative formulas for major transcendental functions and connect them to prior limit results.','core',4,140,'M01-M03.','Relate formulas to defining limits and inverse-function reasoning.','Differentiate and interpret transcendental functions.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',160),
('M03','math-ug-101-l17',17,'Rolle''s Theorem, Mean Value Theorem & Consequences','Prove and apply Rolle''s Theorem and the Mean Value Theorem, including monotonicity and constancy consequences.','core',5,165,'Lessons 10-16.','Emphasise hypotheses and proof architecture.','Use MVT arguments rather than unsupported geometric intuition.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',170),
('M04','math-ug-101-l18',18,'Linearisation, Differentials & Local Approximation','Use tangent-line approximation, differentials and first-order error reasoning.','core',3,130,'M03.','Connect approximation quality to local derivative information.','Construct and interpret linear approximations.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',180),
('M04','math-ug-101-l19',19,'Monotonicity, Critical Points & Extrema','Use derivative sign information to analyse local and global extrema and monotonic intervals.','core',3,135,'M03.','Separate critical points from guaranteed extrema.','Build rigorous sign-chart arguments.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',190),
('M04','math-ug-101-l20',20,'Concavity, Inflection & Second-Derivative Analysis','Use second derivatives to study concavity, inflection and refined curve behaviour.','core',3,130,'Lessons 18-19.','Avoid treating every zero of the second derivative as an inflection point.','Analyse shape using derivative evidence.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',200),
('M04','math-ug-101-l21',21,'Optimisation with Mathematical Models','Formulate and solve constrained single-variable optimisation problems from geometry, economics and science.','core',4,145,'Lessons 18-20.','Prioritise modelling assumptions and feasible domains before differentiation.','Translate verbal constraints into optimisation models.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',210),
('M04','math-ug-101-l22',22,'Related Rates, Growth Models & Elementary Differential Equations','Connect derivative rates to related-rate problems, exponential growth/decay and simple separable differential equations.','core',4,150,'M03-M04.','Keep variable dependence and units explicit.','Model changing quantities and solve elementary first-order problems.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',220),
('M05','math-ug-101-l23',23,'Accumulation, Area & Riemann Sums','Develop definite integration from finite sums, partitions and accumulated change.','core',3,140,'M02-M04.','Make the passage from finite approximation to limiting integral explicit.','Construct left, right and midpoint sums and interpret their limits.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',230),
('M05','math-ug-101-l24',24,'The Definite Integral & Integrability','Define the definite integral conceptually through Riemann sums and study basic properties of integrable functions.','core',4,145,'Lesson 23.','Distinguish an integral from an antiderivative.','Reason about signed area, bounds and integrability.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',240),
('M05','math-ug-101-l25',25,'Fundamental Theorem of Calculus','Develop both parts of the Fundamental Theorem and explain why differentiation and integration are inverse processes under suitable conditions.','core',5,165,'Lessons 12-24.','Treat the theorem as a structural result, not merely a computational shortcut.','Apply and explain both directions of the FTC.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',250),
('M05','math-ug-101-l26',26,'Substitution & Change of Variable','Develop substitution as a reverse-chain-rule argument and as a change of variable in definite integrals.','core',4,145,'Lessons 14,25.','Make transformed bounds and differential structure explicit.','Choose and execute substitutions correctly.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',260),
('M05','math-ug-101-l27',27,'Integration by Parts, Partial Fractions & Standard Techniques','Develop integration by parts, rational-function decomposition and selected trigonometric integration techniques.','core',4,155,'Lessons 25-26.','Teach method selection rather than pattern memorisation.','Evaluate integrals using structurally appropriate techniques.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',270),
('M05','math-ug-101-l28',28,'Applications of Integration: Area, Volume, Arc Length & Parametric Curves','Apply integration to areas between curves, solids, arc length, average value and selected parametric settings.','core',4,155,'Lessons 23-27.','Require geometric setup before symbolic integration.','Construct integrals from geometry and interpret the resulting quantities.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',280),
('M06','math-ug-101-l29',29,'Improper Integrals & Convergence','Define improper integrals using limits and determine convergence or divergence using direct evaluation and comparison.','core',4,145,'M02 and M05.','Prevent manipulation of divergent expressions as ordinary integrals.','Evaluate and compare improper integrals rigorously.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',290),
('M06','math-ug-101-l30',30,'Sequences & Limits','Define sequence convergence and develop algebraic rules, squeeze arguments and asymptotic examples.','core',4,145,'M02.','Connect sequence limits to function-limit ideas while preserving definition differences.','Prove and calculate limits of sequences.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',300),
('M06','math-ug-101-l31',31,'Monotone Sequences, Boundedness & Recursive Limits','Study monotone convergence, boundedness and recursively defined sequences.','core',5,155,'Lessons 5,30.','Use monotone-convergence reasoning as a first major completeness consequence.','Establish convergence before solving for a candidate limit.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',310),
('M06','math-ug-101-l32',32,'Infinite Series, Partial Sums, Geometric & Telescoping Series','Define convergence of a series through partial sums and analyse geometric and telescoping structures.','core',4,145,'Lessons 30-31.','Keep sequence terms distinct from partial sums.','Determine convergence and exact sums where possible.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',320),
('M06','math-ug-101-l33',33,'Positive-Series Convergence Tests','Develop comparison, limit comparison, integral, ratio and root tests with attention to what each test can conclude.','core',4,155,'Lessons 29-32.','Teach test selection and inconclusive cases explicitly.','Choose and justify convergence tests.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',330),
('M06','math-ug-101-l34',34,'Absolute, Conditional & Alternating Convergence','Distinguish absolute and conditional convergence and apply the alternating-series criterion and error bound.','core',5,155,'Lessons 32-33.','Connect convergence type to stability under algebraic manipulation.','Classify convergence and control alternating-series error.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',340),
('M07','math-ug-101-l35',35,'Power Series & Radius of Convergence','Treat power series as functions defined by infinite series and determine their radius and interval of convergence.','core',4,150,'M06.','Separate endpoint analysis from radius determination.','Find convergence regions for power series.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',350),
('M07','math-ug-101-l36',36,'Differentiating & Integrating Power Series','Develop term-by-term differentiation and integration inside the interval of convergence and interpret the resulting series.','core',5,155,'Lesson 35.','State where termwise operations are valid.','Generate new series and evaluate related sums.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',360),
('M07','math-ug-101-l37',37,'Taylor Polynomials & Taylor''s Theorem','Construct Taylor polynomials and develop Taylor''s theorem with a remainder term.','core',5,165,'M03 and M07.','Distinguish polynomial approximation from equality with an infinite Taylor series.','Compute approximations and bound remainder.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',370),
('M07','math-ug-101-l38',38,'Taylor & Maclaurin Series Representations','Develop standard series for exponential, trigonometric, logarithmic and rational functions and manipulate them appropriately.','core',5,155,'Lessons 35-37.','Require convergence and representation conditions.','Construct and use Taylor series representations.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',380),
('M07','math-ug-101-l39',39,'Approximation, Error & Asymptotic Reasoning','Use Taylor methods for quantitative approximation, local asymptotics and controlled error analysis.','core',5,155,'Lessons 37-38.','Connect symbolic expansions to numerical accuracy and assumptions.','Choose approximation order and justify error tolerance.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',390),
('M08','math-ug-101-l40',40,'Completeness & the Least-Upper-Bound Property','Study completeness of the real numbers through supremum arguments and contrast it with the rationals.','core',5,165,'Lessons 5,30-31.','Make explicit which convergence theorems ultimately depend on completeness.','Use least-upper-bound arguments in elementary proofs.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',400),
('M08','math-ug-101-l41',41,'Subsequences & Bolzano-Weierstrass','Develop subsequences, accumulation behaviour and the Bolzano-Weierstrass theorem for bounded sequences.','core',5,160,'Lessons 30-31,40.','Use subsequences to diagnose convergence and divergence.','Construct subsequences and apply compactness-style reasoning.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',410),
('M08','math-ug-101-l42',42,'Cauchy Sequences & Completeness','Define Cauchy sequences and prove their relationship with convergence in the real numbers.','core',5,160,'Lessons 30-31,40-41.','Distinguish internal closeness of sequence terms from proximity to a known limit.','Prove Cauchy properties and use completeness.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',420),
('M08','math-ug-101-l43',43,'Rigorous Continuity & Compact-Interval Theorems','Revisit continuity through epsilon-delta proofs and establish major consequences on closed bounded intervals.','core',5,165,'M02 and M08.','Connect local definitions to global compact-interval consequences.','Prove continuity statements and deploy IVT/EVT rigorously.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',430),
('M08','math-ug-101-l44',44,'Rigorous Differentiability & Mean-Value Arguments','Revisit differentiability through theorem proofs and use MVT-style arguments to establish uniqueness, monotonicity and error bounds.','core',5,165,'M03 and M08.','Shift from derivative computation to proof using derivative hypotheses.','Construct proofs whose engine is Rolle/MVT.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',440),
('M08','math-ug-101-l45',45,'Riemann Integrability & Rigorous Integration','Develop upper and lower sums, integrability criteria and rigorous properties of the Riemann integral.','core',5,170,'M05 and M08.','Show how computational integration rests on a precise limiting definition.','Test elementary integrability and justify integral properties.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',450),
('M09','math-ug-101-l46',46,'Pointwise & Uniform Convergence: A First Look','Introduce sequences of functions and distinguish pointwise from uniform convergence through examples and consequences.','core',5,160,'M06-M08.','Use counterexamples to show why exchanging limits with continuity or integration needs stronger hypotheses.','Distinguish convergence modes and interpret their consequences.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',460),
('M09','math-ug-101-l47',47,'Counterexamples, Pathologies & Theorem Hypotheses','Use carefully chosen examples to test theorem hypotheses and expose common false generalisations in calculus and analysis.','core',5,165,'M01-M08.','Train the habit of asking which hypothesis fails.','Construct counterexamples and repair invalid statements.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',470),
('M09','math-ug-101-l48',48,'Integrated Calculus & Analysis Synthesis Problem Class','Integrate limits, derivatives, integrals, sequences, series, Taylor methods and proof in a capstone problem class.','problem_class',5,180,'Lessons 1-47.','Assess mathematical maturity through multi-step reasoning rather than isolated technique.','Solve unfamiliar problems and justify every theorem used.','Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',480)
) as l(
  module_key,slug,lesson_number,title,summary,lesson_role,rigor_level,
  estimated_minutes,prerequisites_note,tutor_focus,student_focus,
  ai_teaching_note,sort_order
)
join public.academic_course_modules m
  on m.course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid
 and m.module_key=l.module_key;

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
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,null,'calculus-analysis-foundations-diagnostic','Calculus & Analysis Foundations Diagnostic','diagnostic','Diagnostic assessment of algebraic fluency, functions, trigonometry, basic limit intuition and proof readiness.',35,45,'draft',10),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,null,'problem-set-1-functions-limits-continuity','Problem Set 1: Functions, Limits & Continuity','problem_set','Rigorous and computational problems on functions, formal limits, epsilon-delta reasoning, continuity and existence theorems.',60,150,'draft',20),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,null,'problem-set-2-differentiation-applications','Problem Set 2: Differentiation & Applications','problem_set','Problems on derivative definitions, differentiation rules, Mean Value Theorem, approximation, optimisation and modelling.',70,180,'draft',30),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,null,'proof-counterexample-portfolio','Proof & Counterexample Portfolio','extended_project','A structured portfolio of short proofs, theorem-hypothesis checks, counterexamples and repaired false statements across calculus and early analysis.',60,180,'draft',40),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,null,'midterm-examination','Midterm Examination','midterm','Integrated examination covering functions, limits, continuity, differentiation and applications.',100,120,'draft',50),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,null,'problem-set-3-integration-series-taylor','Problem Set 3: Integration, Series & Taylor Analysis','problem_set','Problems on the Fundamental Theorem, integration techniques, improper integrals, sequences, series, power series and Taylor error.',70,180,'draft',60),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,null,'final-examination','Final Examination','final_exam','Comprehensive examination integrating computational calculus, convergence, theorem use and proof-based analysis across the full course.',100,180,'draft',70),
('56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid,null,'tutor-mastery-oral-viva','Tutor Mastery Oral Viva','oral_viva','Oral defence of core calculus and analysis concepts, proofs, misconceptions, counterexamples and teaching decisions.',40,45,'draft',80);

do $verify$
declare
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
  v_non_draft_modules integer;
  v_non_draft_lessons integer;
  v_non_draft_assessments integer;
  v_min_lesson integer;
  v_max_lesson integer;
begin
  select count(*) into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid;

  select count(*) into v_modules
  from public.academic_course_modules
  where course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid;

  select count(*),min(l.lesson_number),max(l.lesson_number)
  into v_lessons,v_min_lesson,v_max_lesson
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid;

  select count(*) into v_assessments
  from public.academic_course_assessments
  where course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid;

  select count(*) into v_non_draft_modules
  from public.academic_course_modules
  where course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid
    and lifecycle_status<>'draft';

  select count(*) into v_non_draft_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid
    and l.lifecycle_status<>'draft';

  select count(*) into v_non_draft_assessments
  from public.academic_course_assessments
  where course_id='56f37e5c-dc70-4460-8cec-06a7fa89f464'::uuid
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
      'MATH-UG-101 architecture verification failed: outcomes=%, modules=%, lessons=%, assessments=%, min_lesson=%, max_lesson=%, non_draft_modules=%, non_draft_lessons=%, non_draft_assessments=%',
      v_outcomes,v_modules,v_lessons,v_assessments,v_min_lesson,v_max_lesson,
      v_non_draft_modules,v_non_draft_lessons,v_non_draft_assessments;
  end if;
end;
$verify$;

commit;
