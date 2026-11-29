begin;

-- ============================================================
-- MAT QUESTION BANK v4 · LEAST SQUARES · MULTIPART PACK
-- Questions 025–029
-- All questions remain draft pending human academic review.
-- ============================================================

-- ============================================================
-- PARENT QUESTIONS
-- ============================================================

insert into public.academic_questions (
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note,
  academic_level, assessment_mode, response_mode, rigor_level,
  research_notes, authoring_standard
)
select * from (
  values
  (
    'mat-qbv4-least-squares-025',
    'Numerical stability of least-squares computation',
    $q025$
A research team fits the same linear model using three computational strategies:

1. explicit normal equations,
2. QR factorisation, and
3. SVD-based least squares.

The design matrix is highly but not exactly collinear.

Work through Parts (a)–(d), distinguishing the mathematical least-squares problem
from the numerical algorithm used to solve it.
$q025$,
    'extended_response', 5, 'evaluate', 40, 20, 'draft',
    'MAT Question Bank v4 — independently authored university-standard Least Squares multipart assessment; draft pending human academic review.',
    'masters', 'multi_part_exam', 'mixed', 5,
    'Multipart assessment of numerical stability, conditioning, solver choice and interpretation.',
    'MAT Question Bank v4 · concept-specific university assessment standard'
  ),
  (
    'mat-qbv4-least-squares-026',
    'Rank deficiency, estimability and pseudoinverse solutions',
    $q026$
A linear model has a rank-deficient design matrix.

Analyse the consequences for coefficient uniqueness, fitted values,
estimable linear functions and pseudoinverse-based solutions in Parts (a)–(d).
$q026$,
    'extended_response', 5, 'evaluate', 45, 24, 'draft',
    'MAT Question Bank v4 — independently authored university-standard Least Squares multipart assessment; draft pending human academic review.',
    'advanced_masters', 'multi_part_exam', 'mixed', 5,
    'Multipart assessment of rank deficiency, estimability and scientific interpretation.',
    'MAT Question Bank v4 · concept-specific university assessment standard'
  ),
  (
    'mat-qbv4-least-squares-027',
    'Weighted least squares: geometry, estimation and misuse',
    $q027$
Consider a weighted least-squares analysis with positive-definite weight matrix $W$.

Work through Parts (a)–(d), moving from transformed least-squares geometry to
practical interpretation and the consequences of inappropriate weighting.
$q027$,
    'extended_response', 5, 'evaluate', 45, 24, 'draft',
    'MAT Question Bank v4 — independently authored university-standard Least Squares multipart assessment; draft pending human academic review.',
    'masters', 'multi_part_exam', 'mixed', 5,
    'Multipart assessment of WLS derivation, geometry, weighting assumptions and robust-inference distinctions.',
    'MAT Question Bank v4 · concept-specific university assessment standard'
  ),
  (
    'mat-qbv4-least-squares-028',
    'Frisch–Waugh–Lovell theorem and partial regression',
    $q028$
Partition the design matrix as

$$
X=[X_1\ X_2].
$$

Use Parts (a)–(d) to derive, interpret and critique the
Frisch–Waugh–Lovell theorem from least-squares geometry.
$q028$,
    'extended_response', 5, 'evaluate', 45, 24, 'draft',
    'MAT Question Bank v4 — independently authored university-standard Least Squares multipart assessment; draft pending human academic review.',
    'advanced_masters', 'multi_part_exam', 'mixed', 5,
    'Multipart assessment of partial regression, projection geometry and interpretation boundaries.',
    'MAT Question Bank v4 · concept-specific university assessment standard'
  ),
  (
    'mat-qbv4-least-squares-029',
    'Simulation study of ill-conditioned least squares',
    $q029$
Design and interpret a reproducible simulation study comparing least-squares
algorithms when the design matrix becomes increasingly ill-conditioned.

Complete Parts (a)–(e). Your answer should separate numerical instability,
statistical variability and substantive identifiability.
$q029$,
    'extended_response', 5, 'create', 60, 30, 'draft',
    'MAT Question Bank v4 — independently authored university-standard Least Squares multipart assessment; draft pending human academic review.',
    'research', 'simulation', 'mixed', 5,
    'Research-level simulation design requiring reproducible computation, diagnostics and methodological judgement.',
    'MAT Question Bank v4 · concept-specific university assessment standard'
  )
) as v(
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note,
  academic_level, assessment_mode, response_mode, rigor_level,
  research_notes, authoring_standard
)
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = v.slug
);


-- ============================================================
-- PARENT CONCEPT MAPPINGS
-- ============================================================

insert into public.academic_question_concepts (
  question_id, concept_id, is_primary, sort_order
)
select q.id, c.id, true, 0
from public.academic_questions q
join public.academic_concepts c
  on c.slug = 'least-squares'
where q.slug between
  'mat-qbv4-least-squares-025'
  and
  'mat-qbv4-least-squares-029'
on conflict do nothing;


-- ============================================================
-- PARENT OBJECTIVE MAPPINGS
-- ============================================================

with desired(question_slug, objective_type) as (
  values
    ('mat-qbv4-least-squares-025','evaluate'),
    ('mat-qbv4-least-squares-026','evaluate'),
    ('mat-qbv4-least-squares-027','evaluate'),
    ('mat-qbv4-least-squares-028','analyse'),
    ('mat-qbv4-least-squares-029','evaluate')
)
insert into public.academic_question_objectives (
  question_id, learning_objective_id
)
select q.id, chosen.id
from desired d
join public.academic_questions q
  on q.slug = d.question_slug
join public.academic_concepts c
  on c.slug = 'least-squares'
join lateral (
  select o.id
  from public.academic_learning_objectives o
  where o.concept_id = c.id
  order by
    case when o.objective_type = d.objective_type then 0 else 1 end,
    o.sort_order,
    o.id
  limit 1
) chosen on true
on conflict do nothing;


-- ============================================================
-- PARENT HINTS
-- ============================================================

insert into public.academic_question_hints (
  question_id, hint_text, hint_level, sort_order
)
select q.id, v.hint_text, v.hint_level, v.sort_order
from public.academic_questions q
join (
  values
    ('mat-qbv4-least-squares-025','Treat conditioning, algorithm choice and model interpretation as separate layers.',1,10),
    ('mat-qbv4-least-squares-025','Use singular values to connect the geometry of X to the behaviour of numerical solvers.',2,20),

    ('mat-qbv4-least-squares-026','Start from the null space of X before discussing coefficient uniqueness.',1,10),
    ('mat-qbv4-least-squares-026','Separate uniqueness of fitted values from estimability of coefficient contrasts.',2,20),

    ('mat-qbv4-least-squares-027','Factor W as C^T C and work with transformed data first.',1,10),
    ('mat-qbv4-least-squares-027','Do not confuse changing the estimator with changing only the covariance estimator.',2,20),

    ('mat-qbv4-least-squares-028','Define the projector onto col(X1) and its residual-maker.',1,10),
    ('mat-qbv4-least-squares-028','Residualise both the outcome and X2 before comparing with the full regression.',2,20),

    ('mat-qbv4-least-squares-029','Pre-specify the data-generating process, conditioning levels and evaluation metrics.',1,10),
    ('mat-qbv4-least-squares-029','Track coefficient error and prediction error separately as conditioning deteriorates.',2,20)
) as v(question_slug, hint_text, hint_level, sort_order)
  on q.slug = v.question_slug
on conflict (question_id, sort_order) do nothing;


-- ============================================================
-- PARENT CANONICAL SOLUTIONS
-- ============================================================

insert into public.academic_question_solutions (
  question_id, final_answer, solution_text, marking_guidance, common_errors
)
select q.id, v.final_answer, v.solution_text, v.marking_guidance, v.common_errors
from public.academic_questions q
join (
  values
  (
    'mat-qbv4-least-squares-025',
    'QR and SVD solve the same least-squares criterion as the normal equations but are generally preferable when conditioning is poor.',
    'A complete answer should connect singular values, condition numbers, normal-equation squaring of the condition number, QR/SVD computation and the limits of numerical stabilisation.',
    '20 marks distributed across four 5-mark parts.',
    'Common errors include treating numerical instability as statistical bias, assuming QR changes the estimand, and interpreting a small RSS as evidence of stable coefficients.'
  ),
  (
    'mat-qbv4-least-squares-026',
    'Rank deficiency can make coefficient coordinates non-unique while fitted values remain unique; estimability concerns linear functions invariant across the solution set.',
    'A complete answer should use the null space, projection geometry, estimable contrasts and the Moore–Penrose minimum-norm solution while distinguishing mathematical selection from scientific identification.',
    '24 marks distributed across four 6-mark parts.',
    'Common errors include equating non-unique coefficients with non-unique predictions and claiming the pseudoinverse restores scientific identification.'
  ),
  (
    'mat-qbv4-least-squares-027',
    'Weighted least squares is ordinary least squares in a transformed metric; appropriate efficiency claims depend on the relation between W and the error covariance.',
    'A complete answer should derive the transformed problem and weighted normal equations, interpret the geometry and distinguish WLS from heteroskedasticity-robust covariance estimation.',
    '24 marks distributed across four 6-mark parts.',
    'Common errors include using arbitrary weights, confusing inverse-variance weighting with robust standard errors, and assuming weighting always improves efficiency.'
  ),
  (
    'mat-qbv4-least-squares-028',
    'FWL obtains the coefficient on X2 by regressing M1y on M1X2, where M1 removes the component explained by X1.',
    'A complete answer should derive the theorem algebraically and geometrically, interpret the residualised regression and state clearly that FWL alone is not a causal-identification theorem.',
    '24 marks distributed across four 6-mark parts.',
    'Common errors include residualising only the outcome, omitting rank conditions and interpreting partial regression as automatic causal adjustment.'
  ),
  (
    'mat-qbv4-least-squares-029',
    'A rigorous simulation should vary conditioning systematically, compare algorithms under identical data, and distinguish coefficient instability, prediction behaviour and scientific identification.',
    'A complete answer should specify a reproducible DGP, compare normal equations with QR/SVD, define diagnostics and performance metrics, interpret results and state limitations.',
    '30 marks distributed across five 6-mark parts.',
    'Common errors include changing multiple design features at once, evaluating only RSS, failing to control random seeds and treating numerical stability as proof of parameter identification.'
  )
) as v(question_slug, final_answer, solution_text, marking_guidance, common_errors)
  on q.slug = v.question_slug
on conflict (question_id) do nothing;


-- ============================================================
-- PARTS
-- ============================================================

insert into public.academic_question_parts (
  question_id, part_key, title, prompt, question_type,
  academic_level, difficulty, cognitive_level, response_mode,
  marks, estimated_minutes, sort_order, source_note
)
select
  q.id,
  v.part_key,
  v.title,
  v.prompt,
  v.question_type,
  v.academic_level,
  v.difficulty,
  v.cognitive_level,
  v.response_mode,
  v.marks,
  v.estimated_minutes,
  v.sort_order,
  'MAT Question Bank v4 — Least Squares multipart pack; draft pending human academic review.'
from public.academic_questions q
join (
  values

  -- 025 · Numerical stability
  ('mat-qbv4-least-squares-025','a','Conditioning from singular values',
   $p025a$
Suppose the singular values of $X$ are

$$
10,\ 1,\ 10^{-4}.
$$

Compute $\kappa_2(X)$ and $\kappa_2(X^\top X)$.
Interpret the result for least-squares computation.
$p025a$,
   'calculation','masters',5,'analyse','structured_working',5,8,10),

  ('mat-qbv4-least-squares-025','b','Normal equations versus QR',
   $p025b$
Explain why solving the normal equations can lose substantially more numerical
accuracy than a QR-based solution for this design, even though both target the
same least-squares minimiser.
$p025b$,
   'interpretation','masters',5,'analyse','extended_written',5,10,20),

  ('mat-qbv4-least-squares-025','c','When SVD adds value',
   $p025c$
Explain what additional diagnostic information an SVD-based solver provides
when the design is close to rank deficient. Discuss the role of a numerical
rank tolerance.
$p025c$,
   'interpretation','masters',5,'evaluate','extended_written',5,10,30),

  ('mat-qbv4-least-squares-025','d','Code review and recommendation',
   $p025d$
A colleague proposes:

```python
beta = np.linalg.inv(X.T @ X) @ X.T @ y
```

Critique the implementation and give a defensible production-level alternative.
$p025d$,
   'code','masters',5,'evaluate','code',5,12,40),

  -- 026 · Rank deficiency
  ('mat-qbv4-least-squares-026','a','Null-space family of solutions',
   $p026a$
Let $\hat\beta$ solve the least-squares problem and let
$a\neq0$ satisfy $Xa=0$.

Show that $\hat\beta+ta$ gives the same fitted values for every scalar $t$.
$p026a$,
   'proof','advanced_masters',5,'analyse','structured_working',6,10,10),

  ('mat-qbv4-least-squares-026','b','Unique projection despite non-unique coefficients',
   $p026b$
Prove that the fitted vector is unique even when the coefficient vector is not.
State the geometric theorem you are using.
$p026b$,
   'proof','advanced_masters',5,'analyse','structured_working',6,10,20),

  ('mat-qbv4-least-squares-026','c','Estimable linear functions',
   $p026c$
A linear functional $c^\top\beta$ is called estimable if it has the same value
for every coefficient vector producing the same mean vector $X\beta$.

Give a condition on $c$ in terms of the row space or null space of $X$ and
justify it.
$p026c$,
   'proof','advanced_masters',5,'evaluate','structured_working',6,12,30),

  ('mat-qbv4-least-squares-026','d','Pseudoinverse and scientific interpretation',
   $p026d$
Explain why $X^+y$ is a mathematically distinguished solution but does not,
by itself, make non-identifiable scientific parameters identifiable.
$p026d$,
   'extended_response','advanced_masters',5,'evaluate','extended_written',6,13,40),

  -- 027 · WLS
  ('mat-qbv4-least-squares-027','a','Transforming the weighted criterion',
   $p027a$
Given

$$
Q(\beta)=(y-X\beta)^\top W(y-X\beta),
$$

with $W=C^\top C$, derive the transformed ordinary least-squares problem.
$p027a$,
   'proof','masters',4,'analyse','structured_working',6,10,10),

  ('mat-qbv4-least-squares-027','b','Weighted normal equations',
   $p027b$
Derive the weighted normal equations and the full-rank WLS estimator.
$p027b$,
   'proof','masters',4,'analyse','structured_working',6,10,20),

  ('mat-qbv4-least-squares-027','c','Choosing weights',
   $p027c$
Suppose $\operatorname{Var}(\varepsilon\mid X)=\Sigma$.
Explain the efficiency rationale for choosing weights proportional to
$\Sigma^{-1}$, and state what can go wrong when the working weights are badly
misspecified.
$p027c$,
   'interpretation','masters',5,'evaluate','extended_written',6,12,30),

  ('mat-qbv4-least-squares-027','d','WLS versus robust standard errors',
   $p027d$
A researcher says: “I used heteroskedasticity-robust standard errors, so this is
equivalent to weighted least squares.”

Critique the statement precisely.
$p027d$,
   'extended_response','masters',5,'evaluate','extended_written',6,13,40),

  -- 028 · FWL
  ('mat-qbv4-least-squares-028','a','Residual-maker construction',
   $p028a$
Define the projection matrix $P_1$ onto $\operatorname{col}(X_1)$ and the
residual-maker $M_1$. State their key symmetry and idempotence properties.
$p028a$,
   'proof','advanced_masters',4,'analyse','structured_working',6,9,10),

  ('mat-qbv4-least-squares-028','b','Deriving the partial-regression estimator',
   $p028b$
Show that the coefficient on $X_2$ in the full regression can be written as

$$
\hat\beta_2
=
(X_2^\top M_1 X_2)^{-1}X_2^\top M_1 y.
$$
$p028b$,
   'proof','advanced_masters',5,'analyse','structured_working',6,12,20),

  ('mat-qbv4-least-squares-028','c','Geometric interpretation',
   $p028c$
Explain geometrically why regressing $M_1y$ on $M_1X_2$ recovers the same
coefficient on $X_2$ as the full regression.
$p028c$,
   'interpretation','advanced_masters',5,'analyse','extended_written',6,11,30),

  ('mat-qbv4-least-squares-028','d','Interpretation boundary',
   $p028d$
A paper describes the FWL coefficient as “the causal effect of $X_2$ after
removing $X_1$.”

Explain why the theorem alone does not justify that causal interpretation.
$p028d$,
   'extended_response','advanced_masters',5,'evaluate','extended_written',6,13,40),

  -- 029 · Research simulation
  ('mat-qbv4-least-squares-029','a','Simulation design',
   $p029a$
Specify a reproducible data-generating process in which the condition number of
the design can be increased systematically without changing the nominal sample
size or error variance.
$p029a$,
   'extended_response','research',5,'create','extended_written',6,12,10),

  ('mat-qbv4-least-squares-029','b','Algorithms and implementation',
   $p029b$
Specify how you would implement and compare normal-equation, QR and SVD
least-squares solvers under exactly the same simulated datasets.
$p029b$,
   'code','research',5,'create','code',6,12,20),

  ('mat-qbv4-least-squares-029','c','Evaluation metrics',
   $p029c$
Define at least four metrics that distinguish numerical coefficient error,
statistical coefficient variability, prediction performance and rank/conditioning
diagnostics.
$p029c$,
   'extended_response','research',5,'evaluate','extended_written',6,12,30),

  ('mat-qbv4-least-squares-029','d','Expected results and interpretation',
   $p029d$
State the patterns you would expect as the smallest singular value approaches
zero. Explain why coefficient instability and prediction instability need not
deteriorate at the same rate.
$p029d$,
   'interpretation','research',5,'evaluate','extended_written',6,12,40),

  ('mat-qbv4-least-squares-029','e','Research limitations and reporting',
   $p029e$
Give a publication-quality interpretation framework for the simulation,
including at least three limitations and the distinction between numerical
stability and scientific identification.
$p029e$,
   'extended_response','research',5,'evaluate','extended_written',6,12,50)

) as v(
  question_slug, part_key, title, prompt, question_type,
  academic_level, difficulty, cognitive_level, response_mode,
  marks, estimated_minutes, sort_order
)
  on q.slug = v.question_slug
on conflict (question_id, part_key) do nothing;


-- ============================================================
-- PART OBJECTIVE MAPPINGS
-- ============================================================

with desired(question_slug, part_key, objective_type) as (
  values
    ('mat-qbv4-least-squares-025','a','analyse'),
    ('mat-qbv4-least-squares-025','b','analyse'),
    ('mat-qbv4-least-squares-025','c','evaluate'),
    ('mat-qbv4-least-squares-025','d','evaluate'),

    ('mat-qbv4-least-squares-026','a','analyse'),
    ('mat-qbv4-least-squares-026','b','analyse'),
    ('mat-qbv4-least-squares-026','c','evaluate'),
    ('mat-qbv4-least-squares-026','d','evaluate'),

    ('mat-qbv4-least-squares-027','a','analyse'),
    ('mat-qbv4-least-squares-027','b','analyse'),
    ('mat-qbv4-least-squares-027','c','evaluate'),
    ('mat-qbv4-least-squares-027','d','evaluate'),

    ('mat-qbv4-least-squares-028','a','analyse'),
    ('mat-qbv4-least-squares-028','b','analyse'),
    ('mat-qbv4-least-squares-028','c','analyse'),
    ('mat-qbv4-least-squares-028','d','evaluate'),

    ('mat-qbv4-least-squares-029','a','evaluate'),
    ('mat-qbv4-least-squares-029','b','evaluate'),
    ('mat-qbv4-least-squares-029','c','evaluate'),
    ('mat-qbv4-least-squares-029','d','evaluate'),
    ('mat-qbv4-least-squares-029','e','evaluate')
)
insert into public.academic_question_part_objectives (
  part_id, learning_objective_id, is_primary, evidence_weight
)
select p.id, chosen.id, true, 1
from desired d
join public.academic_questions q
  on q.slug = d.question_slug
join public.academic_question_parts p
  on p.question_id = q.id
 and p.part_key = d.part_key
join public.academic_concepts c
  on c.slug = 'least-squares'
join lateral (
  select o.id
  from public.academic_learning_objectives o
  where o.concept_id = c.id
  order by
    case when o.objective_type = d.objective_type then 0 else 1 end,
    o.sort_order,
    o.id
  limit 1
) chosen on true
on conflict (part_id, learning_objective_id) do nothing;


-- ============================================================
-- PART HINTS · TWO PROGRESSIVE HINTS PER PART
-- ============================================================

insert into public.academic_question_part_hints (
  part_id, hint_text, hint_level, sort_order
)
select p.id, v.hint_text, v.hint_level, v.sort_order
from public.academic_questions q
join public.academic_question_parts p
  on p.question_id = q.id
join (
  values
  ('mat-qbv4-least-squares-025','a','Condition number in the 2-norm is the ratio of the largest to smallest singular value.',1,10),
  ('mat-qbv4-least-squares-025','a','For the normal equations, square that ratio.',2,20),
  ('mat-qbv4-least-squares-025','b','Both methods solve the same optimisation problem.',1,10),
  ('mat-qbv4-least-squares-025','b','The numerical distinction is that forming X^T X squares the conditioning.',2,20),
  ('mat-qbv4-least-squares-025','c','Inspect the entire singular-value spectrum rather than only an inverse.',1,10),
  ('mat-qbv4-least-squares-025','c','Numerical rank depends on a tolerance relative to scale and machine precision.',2,20),
  ('mat-qbv4-least-squares-025','d','Avoid both explicit inversion and unnecessary formation of X^T X.',1,10),
  ('mat-qbv4-least-squares-025','d','Use a dedicated least-squares solver that reports rank or singular values.',2,20),

  ('mat-qbv4-least-squares-026','a','Use Xa=0 directly.',1,10),
  ('mat-qbv4-least-squares-026','a','Expand X(beta_hat + ta).',2,20),
  ('mat-qbv4-least-squares-026','b','Project y onto col(X).',1,10),
  ('mat-qbv4-least-squares-026','b','Orthogonal projection onto a fixed subspace is unique.',2,20),
  ('mat-qbv4-least-squares-026','c','An estimable contrast must be unchanged after adding any null-space vector.',1,10),
  ('mat-qbv4-least-squares-026','c','Require c^T a=0 for every a in null(X).',2,20),
  ('mat-qbv4-least-squares-026','d','The pseudoinverse imposes a minimum-norm selection rule.',1,10),
  ('mat-qbv4-least-squares-026','d','A unique numerical representative is not the same as a scientifically identified parameter.',2,20),

  ('mat-qbv4-least-squares-027','a','Use W=C^T C.',1,10),
  ('mat-qbv4-least-squares-027','a','Rewrite the criterion as ||Cy-CX beta||^2.',2,20),
  ('mat-qbv4-least-squares-027','b','Differentiate the weighted quadratic criterion.',1,10),
  ('mat-qbv4-least-squares-027','b','The resulting system contains X^T W X and X^T W y.',2,20),
  ('mat-qbv4-least-squares-027','c','Think of GLS/WLS as changing the metric to account for unequal covariance structure.',1,10),
  ('mat-qbv4-least-squares-027','c','Efficiency depends on how well the working weights approximate the relevant covariance structure.',2,20),
  ('mat-qbv4-least-squares-027','d','Robust standard errors can leave the OLS point estimate unchanged.',1,10),
  ('mat-qbv4-least-squares-027','d','WLS generally changes the coefficient estimator itself by changing the loss weighting.',2,20),

  ('mat-qbv4-least-squares-028','a','Use P1=X1(X1^T X1)^(-1)X1^T under full rank.',1,10),
  ('mat-qbv4-least-squares-028','a','Then M1=I-P1 and inherits symmetry and idempotence.',2,20),
  ('mat-qbv4-least-squares-028','b','Use the block normal equations or partial out X1.',1,10),
  ('mat-qbv4-least-squares-028','b','Substitute the residual-maker M1 into the equation for beta2.',2,20),
  ('mat-qbv4-least-squares-028','c','M1 removes components lying in col(X1).',1,10),
  ('mat-qbv4-least-squares-028','c','Both the target regressor and outcome are compared only in the orthogonal complement of col(X1).',2,20),
  ('mat-qbv4-least-squares-028','d','FWL is an algebraic identity.',1,10),
  ('mat-qbv4-least-squares-028','d','Causal interpretation requires separate identification assumptions about the study design and adjustment set.',2,20),

  ('mat-qbv4-least-squares-029','a','Construct one predictor as an increasingly close linear combination of another.',1,10),
  ('mat-qbv4-least-squares-029','a','Hold n, beta and the error distribution fixed while varying only the collinearity parameter.',2,20),
  ('mat-qbv4-least-squares-029','b','Feed each solver the exact same X and y in each replicate.',1,10),
  ('mat-qbv4-least-squares-029','b','Record rank and singular-value diagnostics as part of the computation.',2,20),
  ('mat-qbv4-least-squares-029','c','Use metrics from more than one layer: coefficients, predictions, numerical residuals and conditioning.',1,10),
  ('mat-qbv4-least-squares-029','c','Separate Monte Carlo variability from disagreement between numerical algorithms.',2,20),
  ('mat-qbv4-least-squares-029','d','Weak singular directions can explode coefficient variance.',1,10),
  ('mat-qbv4-least-squares-029','d','Predictions may remain comparatively stable when unstable coefficients move along nearly redundant directions.',2,20),
  ('mat-qbv4-least-squares-029','e','State what the simulation can demonstrate and what it cannot identify scientifically.',1,10),
  ('mat-qbv4-least-squares-029','e','Discuss finite precision, chosen DGP, tolerance rules and generalisability.',2,20)

) as v(question_slug, part_key, hint_text, hint_level, sort_order)
  on q.slug = v.question_slug
 and p.part_key = v.part_key
on conflict (part_id, sort_order) do nothing;


-- ============================================================
-- PART SOLUTION STEPS
-- One substantive worked step per part; marks_supported = part marks.
-- ============================================================

insert into public.academic_question_solution_steps (
  question_id, part_id, step_key, title, body, marks_supported, sort_order
)
select q.id, p.id, 'worked-solution', 'Worked solution', v.body, p.marks, 10
from public.academic_questions q
join public.academic_question_parts p
  on p.question_id = q.id
join (
  values
  ('mat-qbv4-least-squares-025','a',
   $s025a$
$$
\kappa_2(X)=\frac{10}{10^{-4}}=10^5.
$$

For full-column-rank $X$,

$$
\kappa_2(X^\top X)=\kappa_2(X)^2=10^{10}.
$$

Thus the normal-equation matrix is vastly more ill-conditioned than the original
design, making floating-point error more consequential.
$s025a$),
  ('mat-qbv4-least-squares-025','b',
   $s025b$
Both approaches minimise the same squared residual norm. QR avoids explicitly
forming $X^\top X$, so it does not square the condition number as an intermediate
computational step. Hence QR usually preserves more numerical accuracy for an
ill-conditioned design.
$s025b$),
  ('mat-qbv4-least-squares-025','c',
   $s025c$
SVD exposes each singular value and therefore the weak directions of the design.
A numerical rank rule treats sufficiently small singular values as effectively
zero relative to matrix scale and floating-point precision. Different tolerances
can therefore change the reported numerical rank in borderline cases.
$s025c$),
  ('mat-qbv4-least-squares-025','d',
   $s025d$
The code forms $X^\top X$ and then explicitly inverts it. Prefer a dedicated QR-
or SVD-based least-squares routine, for example `np.linalg.lstsq`, and inspect
reported rank, singular values and coefficient sensitivity before interpretation.
$s025d$),

  ('mat-qbv4-least-squares-026','a',
   $s026a$
If $Xa=0$, then

$$
X(\hat\beta+ta)=X\hat\beta+tXa=X\hat\beta.
$$

Thus every vector in the affine family $\hat\beta+t a$ produces the same fitted
response and therefore the same residual sum of squares.
$s026a$),
  ('mat-qbv4-least-squares-026','b',
   $s026b$
Least squares chooses the orthogonal projection of $y$ onto
$\operatorname{col}(X)$. Orthogonal projection onto a fixed finite-dimensional
subspace is unique, so $\hat y$ is unique even though multiple coefficient
coordinate vectors can represent it.
$s026b$),
  ('mat-qbv4-least-squares-026','c',
   $s026c$
The contrast $c^\top\beta$ is estimable precisely when it is unchanged under all
null-space perturbations. Therefore

$$
c^\top a=0
\quad\text{for every }a\in\operatorname{null}(X).
$$

Equivalently, $c$ lies in the row space of $X$.
$s026c$),
  ('mat-qbv4-least-squares-026','d',
   $s026d$
The Moore–Penrose solution $X^+y$ is the minimum-Euclidean-norm member of the
least-squares solution set. This makes the numerical representation unique, but
it does not add experimental information or identifying assumptions. Scientific
identification remains a separate question.
$s026d$),

  ('mat-qbv4-least-squares-027','a',
   $s027a$
Since $W=C^\top C$,

$$
(y-X\beta)^\top W(y-X\beta)
=
\|Cy-CX\beta\|_2^2.
$$

Thus WLS is ordinary least squares on transformed response $Cy$ and design $CX$.
$s027a$),
  ('mat-qbv4-least-squares-027','b',
   $s027b$
Differentiation gives

$$
X^\top W X\hat\beta=X^\top W y.
$$

When $X^\top W X$ is nonsingular,

$$
\hat\beta=(X^\top W X)^{-1}X^\top W y.
$$
$s027b$),
  ('mat-qbv4-least-squares-027','c',
   $s027c$
When the conditional covariance is $\Sigma$, inverse-covariance weighting
incorporates that covariance geometry and can improve efficiency under the
working model. Poor weights can sacrifice efficiency and can make the estimator
sensitive to observations receiving excessive weight.
$s027c$),
  ('mat-qbv4-least-squares-027','d',
   $s027d$
Heteroskedasticity-robust standard errors typically retain the OLS coefficient
estimate and modify its estimated covariance. WLS changes the objective function
and usually changes the point estimate itself. Therefore the two procedures are
not equivalent.
$s027d$),

  ('mat-qbv4-least-squares-028','a',
   $s028a$
Under the relevant rank condition,

$$
P_1=X_1(X_1^\top X_1)^{-1}X_1^\top,
\qquad
M_1=I-P_1.
$$

Both are symmetric and idempotent. $P_1$ projects onto $\operatorname{col}(X_1)$
and $M_1$ projects onto its orthogonal complement.
$s028a$),
  ('mat-qbv4-least-squares-028','b',
   $s028b$
Partialling out $X_1$ from both sides gives

$$
M_1y=M_1X_2\beta_2+M_1e.
$$

Least squares on the residualised variables yields

$$
\hat\beta_2=(X_2^\top M_1X_2)^{-1}X_2^\top M_1y.
$$
$s028b$),
  ('mat-qbv4-least-squares-028','c',
   $s028c$
$M_1$ removes every component explainable by $X_1$. The residualised outcome and
residualised $X_2$ therefore live in the orthogonal complement of
$\operatorname{col}(X_1)$. Their least-squares relation is exactly the remaining
coefficient contribution from $X_2$ in the full model.
$s028c$),
  ('mat-qbv4-least-squares-028','d',
   $s028d$
FWL is a deterministic algebraic identity for regression coefficients. It does
not establish exchangeability, no unmeasured confounding, consistency,
positivity or any other causal-identification condition. Those requirements must
come from the scientific design and estimand.
$s028d$),

  ('mat-qbv4-least-squares-029','a',
   $s029a$
For example generate $x_1\sim N(0,1)$ and

$$
x_2=x_1+\delta z,\qquad z\sim N(0,1),
$$

with a grid of decreasing $\delta$. Hold sample size, coefficient vector and
error variance fixed. As $\delta\to0$, the design becomes increasingly
ill-conditioned while the nominal experiment is otherwise controlled.
$s029a$),
  ('mat-qbv4-least-squares-029','b',
   $s029b$
Within each Monte Carlo replicate, fit the identical $(X,y)$ using an explicit
normal-equation implementation, a QR solver and an SVD solver. Use fixed seeds,
store solver metadata, and ensure preprocessing is identical so that any
difference is computational rather than data-driven.
$s029b$),
  ('mat-qbv4-least-squares-029','c',
   $s029c$
Useful metrics include coefficient error $\|\hat\beta-\beta\|$, Monte Carlo
coefficient variance, prediction MSE on a common test distribution, residual
norm, condition number, smallest singular value, reported numerical rank and
cross-solver disagreement.
$s029c$),
  ('mat-qbv4-least-squares-029','d',
   $s029d$
As the smallest singular value shrinks, coefficient estimates along the weak
singular direction become highly sensitive. Yet fitted values can remain
comparatively stable because large coefficient movements can occur in directions
that barely change $X\beta$. Prediction and coefficient stability therefore need
not deteriorate together.
$s029d$),
  ('mat-qbv4-least-squares-029','e',
   $s029e$
Report the conditioning regime, solver/tolerance rules, Monte Carlo uncertainty
and all performance metrics. Limitations include dependence on the chosen DGP,
finite-precision environment, tolerance definition and restricted predictor
structure. Numerical stability does not establish that the scientific
coefficients are identified or causally interpretable.
$s029e$)
) as v(question_slug, part_key, body)
  on q.slug = v.question_slug
 and p.part_key = v.part_key;


-- ============================================================
-- ANALYTIC RUBRICS
-- Two criteria per part. Totals exactly equal part and parent marks.
-- ============================================================

insert into public.academic_question_rubric_criteria (
  question_id, part_id, criterion_key, criterion_type,
  criterion, marks, required, sort_order
)
select q.id, p.id, v.criterion_key, v.criterion_type,
       v.criterion, v.marks, true, v.sort_order
from public.academic_questions q
join public.academic_question_parts p
  on p.question_id = q.id
join (
  values

  -- 025, 5 marks each: 3 + 2
  ('mat-qbv4-least-squares-025','a','a-method','method','Correctly computes both condition numbers.',3,10),
  ('mat-qbv4-least-squares-025','a','a-interpretation','interpretation','Explains the numerical implication of condition-number squaring.',2,20),
  ('mat-qbv4-least-squares-025','b','b-reasoning','reasoning','Explains why QR and normal equations target the same minimiser.',2,10),
  ('mat-qbv4-least-squares-025','b','b-diagnostic','diagnostic','Correctly identifies the conditioning disadvantage of forming X^T X.',3,20),
  ('mat-qbv4-least-squares-025','c','c-diagnostic','diagnostic','Uses singular values to discuss rank and weak directions.',3,10),
  ('mat-qbv4-least-squares-025','c','c-reasoning','reasoning','Explains the role and consequences of a numerical-rank tolerance.',2,20),
  ('mat-qbv4-least-squares-025','d','d-code','code','Critiques explicit inversion and normal-equation implementation.',3,10),
  ('mat-qbv4-least-squares-025','d','d-judgement','research_judgement','Recommends and justifies a robust solver/diagnostic workflow.',2,20),

  -- 026, 6 marks each: 3 + 3
  ('mat-qbv4-least-squares-026','a','a-derivation','derivation','Correct null-space derivation of the solution family.',3,10),
  ('mat-qbv4-least-squares-026','a','a-interpretation','interpretation','Correctly connects the family to identical fitted values and RSS.',3,20),
  ('mat-qbv4-least-squares-026','b','b-reasoning','reasoning','Uses uniqueness of orthogonal projection correctly.',3,10),
  ('mat-qbv4-least-squares-026','b','b-interpretation','interpretation','Separates coefficient nonuniqueness from fitted-value uniqueness.',3,20),
  ('mat-qbv4-least-squares-026','c','c-derivation','derivation','Derives c^T a=0 for every null-space vector.',3,10),
  ('mat-qbv4-least-squares-026','c','c-reasoning','reasoning','Gives the equivalent row-space characterisation and interpretation.',3,20),
  ('mat-qbv4-least-squares-026','d','d-method','method','States the minimum-norm role of the Moore–Penrose solution.',3,10),
  ('mat-qbv4-least-squares-026','d','d-judgement','research_judgement','Distinguishes numerical selection from scientific identification.',3,20),

  -- 027
  ('mat-qbv4-least-squares-027','a','a-derivation','derivation','Correctly rewrites WLS as OLS on transformed data.',3,10),
  ('mat-qbv4-least-squares-027','a','a-interpretation','interpretation','Explains the induced weighted geometry.',3,20),
  ('mat-qbv4-least-squares-027','b','b-derivation','derivation','Correct weighted normal equations.',3,10),
  ('mat-qbv4-least-squares-027','b','b-answer','answer','Correct full-rank coefficient solution.',3,20),
  ('mat-qbv4-least-squares-027','c','c-assumption','assumption','Connects weights to the conditional covariance structure.',3,10),
  ('mat-qbv4-least-squares-027','c','c-judgement','research_judgement','Evaluates consequences of weight misspecification.',3,20),
  ('mat-qbv4-least-squares-027','d','d-reasoning','reasoning','Correctly separates coefficient estimation from covariance estimation.',3,10),
  ('mat-qbv4-least-squares-027','d','d-interpretation','interpretation','Explains why robust SE and WLS are not equivalent.',3,20),

  -- 028
  ('mat-qbv4-least-squares-028','a','a-method','method','Defines P1 and M1 correctly with required rank condition.',3,10),
  ('mat-qbv4-least-squares-028','a','a-reasoning','reasoning','States symmetry, idempotence and geometric roles.',3,20),
  ('mat-qbv4-least-squares-028','b','b-derivation','derivation','Correctly derives the FWL coefficient expression.',4,10),
  ('mat-qbv4-least-squares-028','b','b-method','method','Shows the residualisation logic clearly.',2,20),
  ('mat-qbv4-least-squares-028','c','c-interpretation','interpretation','Explains the orthogonal-complement geometry.',3,10),
  ('mat-qbv4-least-squares-028','c','c-reasoning','reasoning','Connects residualised and full-regression coefficients.',3,20),
  ('mat-qbv4-least-squares-028','d','d-assumption','assumption','Identifies causal assumptions not supplied by FWL.',3,10),
  ('mat-qbv4-least-squares-028','d','d-judgement','research_judgement','Provides a precise interpretation boundary.',3,20),

  -- 029
  ('mat-qbv4-least-squares-029','a','a-method','method','Specifies a controlled DGP with tunable conditioning.',3,10),
  ('mat-qbv4-least-squares-029','a','a-judgement','research_judgement','Controls competing design features and ensures reproducibility.',3,20),
  ('mat-qbv4-least-squares-029','b','b-code','code','Specifies fair implementation of all three solvers.',3,10),
  ('mat-qbv4-least-squares-029','b','b-method','method','Ensures common datasets, seeds and diagnostics.',3,20),
  ('mat-qbv4-least-squares-029','c','c-diagnostic','diagnostic','Defines metrics spanning conditioning, coefficients and predictions.',3,10),
  ('mat-qbv4-least-squares-029','c','c-reasoning','reasoning','Separates numerical disagreement from Monte Carlo variability.',3,20),
  ('mat-qbv4-least-squares-029','d','d-interpretation','interpretation','Correctly predicts coefficient instability as singular values shrink.',3,10),
  ('mat-qbv4-least-squares-029','d','d-reasoning','reasoning','Explains why prediction stability may differ from coefficient stability.',3,20),
  ('mat-qbv4-least-squares-029','e','e-communication','communication','Provides a transparent publication-quality reporting framework.',3,10),
  ('mat-qbv4-least-squares-029','e','e-judgement','research_judgement','States meaningful limitations and identification boundaries.',3,20)

) as v(
  question_slug, part_key, criterion_key, criterion_type,
  criterion, marks, sort_order
)
  on q.slug = v.question_slug
 and p.part_key = v.part_key;


-- ============================================================
-- RESEARCH SIMULATION CODE ASSET
-- ============================================================

insert into public.academic_question_assets (
  question_id, part_id, asset_type, title, body_markdown, metadata, sort_order
)
select
  q.id,
  null,
  'code',
  'Suggested simulation scaffold',
  $asset029$
```python
for delta in deltas:
    for rep in range(R):
        # generate one dataset
        # fit normal-equation, QR and SVD solvers to the same X, y
        # record singular values, rank, coefficient error and prediction error
        pass
```

The scaffold is intentionally incomplete: students must specify the DGP,
solver implementations, diagnostics and reproducibility strategy.
$asset029$,
  '{"language":"python","purpose":"simulation_scaffold"}'::jsonb,
  10
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-029';


-- ============================================================
-- DATABASE-SIDE QA
-- ============================================================

do $least_squares_multipart_qa$
declare
  v_questions integer;
  v_parts integer;
  v_part_hints integer;
  v_part_objectives integer;
  v_solution_parts integer;
  v_rubric_parts integer;
  v_bad_part_marks integer;
  v_bad_rubric_marks integer;
  v_bad_hint_sequences integer;
  v_quality_errors integer;
begin

  select count(*)
  into v_questions
  from public.academic_questions q
  where q.slug between
    'mat-qbv4-least-squares-025'
    and
    'mat-qbv4-least-squares-029';

  if v_questions <> 5 then
    raise exception
      'Least Squares multipart QA: expected 5 parents, found %.',
      v_questions;
  end if;


  select count(*)
  into v_parts
  from public.academic_question_parts p
  join public.academic_questions q
    on q.id = p.question_id
  where q.slug between
    'mat-qbv4-least-squares-025'
    and
    'mat-qbv4-least-squares-029';

  if v_parts <> 21 then
    raise exception
      'Least Squares multipart QA: expected 21 parts, found %.',
      v_parts;
  end if;


  select count(*)
  into v_part_hints
  from public.academic_question_part_hints h
  join public.academic_question_parts p
    on p.id = h.part_id
  join public.academic_questions q
    on q.id = p.question_id
  where q.slug between
    'mat-qbv4-least-squares-025'
    and
    'mat-qbv4-least-squares-029';

  if v_part_hints <> 42 then
    raise exception
      'Least Squares multipart QA: expected 42 part hints, found %.',
      v_part_hints;
  end if;


  select count(distinct po.part_id)
  into v_part_objectives
  from public.academic_question_part_objectives po
  join public.academic_question_parts p
    on p.id = po.part_id
  join public.academic_questions q
    on q.id = p.question_id
  where q.slug between
    'mat-qbv4-least-squares-025'
    and
    'mat-qbv4-least-squares-029';

  if v_part_objectives <> 21 then
    raise exception
      'Least Squares multipart QA: expected objective mapping for 21 parts, found %.',
      v_part_objectives;
  end if;


  select count(distinct s.part_id)
  into v_solution_parts
  from public.academic_question_solution_steps s
  join public.academic_questions q
    on q.id = s.question_id
  where q.slug between
    'mat-qbv4-least-squares-025'
    and
    'mat-qbv4-least-squares-029'
    and s.part_id is not null;

  if v_solution_parts <> 21 then
    raise exception
      'Least Squares multipart QA: expected solution steps for 21 parts, found %.',
      v_solution_parts;
  end if;


  select count(distinct r.part_id)
  into v_rubric_parts
  from public.academic_question_rubric_criteria r
  join public.academic_questions q
    on q.id = r.question_id
  where q.slug between
    'mat-qbv4-least-squares-025'
    and
    'mat-qbv4-least-squares-029'
    and r.part_id is not null;

  if v_rubric_parts <> 21 then
    raise exception
      'Least Squares multipart QA: expected rubrics for 21 parts, found %.',
      v_rubric_parts;
  end if;


  select count(*)
  into v_bad_part_marks
  from (
    select q.id, q.marks as parent_marks, sum(p.marks) as part_marks
    from public.academic_questions q
    join public.academic_question_parts p
      on p.question_id = q.id
    where q.slug between
      'mat-qbv4-least-squares-025'
      and
      'mat-qbv4-least-squares-029'
    group by q.id, q.marks
    having sum(p.marks) <> q.marks
  ) x;

  if v_bad_part_marks <> 0 then
    raise exception
      'Least Squares multipart QA: % parent(s) have part-mark mismatch.',
      v_bad_part_marks;
  end if;


  select count(*)
  into v_bad_rubric_marks
  from (
    select q.id, q.marks as parent_marks, sum(r.marks) as rubric_marks
    from public.academic_questions q
    join public.academic_question_rubric_criteria r
      on r.question_id = q.id
    where q.slug between
      'mat-qbv4-least-squares-025'
      and
      'mat-qbv4-least-squares-029'
    group by q.id, q.marks
    having sum(r.marks) <> q.marks
  ) x;

  if v_bad_rubric_marks <> 0 then
    raise exception
      'Least Squares multipart QA: % parent(s) have rubric-mark mismatch.',
      v_bad_rubric_marks;
  end if;


  select count(*)
  into v_bad_hint_sequences
  from (
    select
      p.id,
      min(h.hint_level) as min_level,
      max(h.hint_level) as max_level,
      count(*) as hint_count
    from public.academic_question_parts p
    join public.academic_questions q
      on q.id = p.question_id
    left join public.academic_question_part_hints h
      on h.part_id = p.id
    where q.slug between
      'mat-qbv4-least-squares-025'
      and
      'mat-qbv4-least-squares-029'
    group by p.id
    having min(h.hint_level) <> 1
        or max(h.hint_level) <> 2
        or count(*) <> 2
  ) x;

  if v_bad_hint_sequences <> 0 then
    raise exception
      'Least Squares multipart QA: % part(s) have invalid hint progression.',
      v_bad_hint_sequences;
  end if;


  select count(*)
  into v_quality_errors
  from public.academic_questions q
  cross join lateral (
    select public.mat_academic_question_quality_report(q.id) as report
  ) r
  where q.slug between
      'mat-qbv4-least-squares-025'
      and
      'mat-qbv4-least-squares-029'
    and coalesce((r.report ->> 'error_count')::integer, 1) > 0;

  if v_quality_errors <> 0 then
    raise exception
      'Least Squares multipart QA: % parent question(s) have blocking quality errors.',
      v_quality_errors;
  end if;

end
$least_squares_multipart_qa$;

commit;
