begin;

-- ============================================================
-- MAT QUESTION BANK v4 · LEAST SQUARES
-- Chunk 1 · Questions 001–004
-- All questions remain draft pending human academic review.
-- ============================================================


-- ============================================================
-- 001 · Least squares as optimisation and projection
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-001',
  'Least squares as optimisation and projection',
  $p001$
Which statement most accurately describes ordinary least squares when the
design matrix $X$ has full column rank?
$p001$,
  'multiple_choice',
  2,
  'understand',
  6,
  4,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'introductory_undergraduate',
  'single_item',
  'single_select',
  2,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-001'
);


insert into public.academic_question_options (
  question_id,
  option_key,
  option_text,
  is_correct,
  explanation,
  sort_order
)
select
  q.id,
  v.option_key,
  v.option_text,
  v.is_correct,
  v.explanation,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'A',
      'OLS minimises the sum of absolute residuals.',
      false,
      'That defines least absolute deviations, not least squares.',
      10
    ),
    (
      'B',
      'Normal errors are required before an OLS solution can be defined.',
      false,
      'Normality is not required to define the least-squares optimisation problem.',
      20
    ),
    (
      'C',
      $opt001c$With full column rank, the fitted vector is the orthogonal projection of $y$ onto $\operatorname{col}(X)$.$opt001c$,
      true,
      'Correct. Ordinary least squares projects the response vector onto the design column space.',
      30
    ),
    (
      'D',
      'OLS necessarily produces a causal effect estimate.',
      false,
      'Causal interpretation requires identification assumptions beyond least squares.',
      40
    )
) as v(
  option_key,
  option_text,
  is_correct,
  explanation,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-001'
on conflict (question_id, option_key) do nothing;


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'Identify the quantity that least squares actually minimises.',
      1,
      10
    ),
    (
      $h001b$Separate the coefficient vector $\hat\beta$ from the fitted vector $X\hat\beta$ and think geometrically.$h001b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-001'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa001$The fitted vector is the orthogonal projection of $y$ onto $\operatorname{col}(X)$.$fa001$,
  $sol001$
Ordinary least squares chooses $\hat\beta$ to minimise

$$
\|y-X\beta\|_2^2.
$$

When $X$ has full column rank,

$$
\hat\beta
=
(X^\top X)^{-1}X^\top y.
$$

The fitted vector is

$$
\hat y=X\hat\beta.
$$

It is the orthogonal projection of $y$ onto the column space of $X$.

Normality is not required to define or compute this optimisation problem.
$sol001$,
  '4 marks: identify squared-error minimisation and the projection interpretation.',
  'Common errors include confusing least squares with least absolute deviations, claiming normality is required to compute OLS, and confusing coefficients with fitted values.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-001'
on conflict (question_id) do nothing;



-- ============================================================
-- 002 · Simple least-squares fit by hand
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-002',
  'Simple least-squares fit by hand',
  $p002$
For the observations

$$
(1,2),\quad(2,3),\quad(3,5),
$$

fit the least-squares line

$$
\hat y=a+bx.
$$

Calculate $b$, $a$, and the fitted values.
$p002$,
  'calculation',
  2,
  'apply',
  10,
  7,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'introductory_undergraduate',
  'calculation',
  'structured_working',
  2,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-002'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      $h002a$Start with $\bar x$, $\bar y$, $S_{xx}$ and $S_{xy}$.$h002a$,
      1,
      10
    ),
    (
      $h002b$Use $b=S_{xy}/S_{xx}$ and then recover the intercept from $a=\bar y-b\bar x$.$h002b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-002'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa002$
$$
\hat y=\frac13+\frac32x.
$$
$fa002$,
  $sol002$
The sample means are

$$
\bar x=2,
\qquad
\bar y=\frac{10}{3}.
$$

Then

$$
S_{xx}
=
(-1)^2+0^2+1^2
=
2.
$$

Also,

$$
S_{xy}
=
(-1)\left(-\frac43\right)
+
0\left(-\frac13\right)
+
1\left(\frac53\right)
=
3.
$$

Therefore

$$
b
=
\frac{S_{xy}}{S_{xx}}
=
\frac32.
$$

The intercept is

$$
a
=
\bar y-b\bar x
=
\frac{10}{3}-3
=
\frac13.
$$

Hence

$$
\hat y
=
\frac13+\frac32x.
$$

The fitted values are

$$
\frac{11}{6},
\qquad
\frac{10}{3},
\qquad
\frac{29}{6}.
$$
$sol002$,
  '7 marks: means 1; centred sums 2; slope 1; intercept 1; fitted values 2.',
  'Common errors include using uncentred sums incorrectly, reversing the slope formula, and forgetting the intercept.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-002'
on conflict (question_id) do nothing;



-- ============================================================
-- 003 · Why residuals sum to zero
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-003',
  'Why residuals sum to zero with an intercept',
  $p003$
Suppose an ordinary least-squares model contains an intercept.

Prove that

$$
\sum_{i=1}^{n} e_i=0.
$$

State precisely why the result can fail when the model contains no
intercept.
$p003$,
  'proof',
  3,
  'analyse',
  12,
  8,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'introductory_undergraduate',
  'proof',
  'structured_working',
  3,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-003'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'Use the normal equations rather than expanding every residual individually.',
      1,
      10
    ),
    (
      $h003b$Ask which column of $X$ represents the intercept.$h003b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-003'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa003$
Because the intercept column is $\mathbf 1$, the normal equations imply

$$
\mathbf 1^\top e=0.
$$
$fa003$,
  $sol003$
At a least-squares solution,

$$
X^\top e=0,
\qquad
e=y-X\hat\beta.
$$

If the model contains an intercept, one column of $X$ is

$$
\mathbf 1=(1,\ldots,1)^\top.
$$

The corresponding normal equation is

$$
\mathbf 1^\top e=0,
$$

which is exactly

$$
\sum_{i=1}^n e_i=0.
$$

Without an intercept, $\mathbf 1$ need not belong to
$\operatorname{col}(X)$. Residual orthogonality to the columns of $X$
therefore does not imply orthogonality to $\mathbf 1$.
$sol003$,
  '8 marks: normal equations 2; intercept-column argument 3; conclusion 1; no-intercept qualification 2.',
  'Common errors include treating zero residual sum as a property of every regression and confusing fitted residuals with unobserved population errors.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-003'
on conflict (question_id) do nothing;



-- ============================================================
-- 004 · Regression line through the sample centroid
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-004',
  'The fitted simple-regression line passes through the centroid',
  $p004$
For simple linear regression with an intercept, prove that the fitted
least-squares line passes through

$$
(\bar x,\bar y).
$$
$p004$,
  'proof',
  3,
  'analyse',
  10,
  6,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'introductory_undergraduate',
  'proof',
  'structured_working',
  3,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-004'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'Use the intercept normal equation.',
      1,
      10
    ),
    (
      'Divide the residual-sum equation by the sample size.',
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-004'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa004$
$$
\bar y
=
\hat\beta_0+\hat\beta_1\bar x.
$$
$fa004$,
  $sol004$
The intercept normal equation gives

$$
\sum_{i=1}^{n}
\left(
y_i-\hat\beta_0-\hat\beta_1x_i
\right)
=
0.
$$

Divide by $n$:

$$
\bar y
-
\hat\beta_0
-
\hat\beta_1\bar x
=
0.
$$

Hence

$$
\bar y
=
\hat\beta_0+\hat\beta_1\bar x.
$$

The right-hand side is the fitted value evaluated at $x=\bar x$.
Therefore the fitted line passes through

$$
(\bar x,\bar y).
$$

The result relies on including an intercept.
$sol004$,
  '6 marks: intercept normal equation 2; algebra 2; centroid conclusion 2.',
  'Common errors include quoting the result without deriving it and assuming it remains true for regression through the origin.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-004'
on conflict (question_id) do nothing;



-- ============================================================
-- PRIMARY CONCEPT MAPPINGS · 001–004
-- ============================================================

insert into public.academic_question_concepts (
  question_id,
  concept_id,
  is_primary,
  sort_order
)
select
  q.id,
  c.id,
  true,
  0
from public.academic_questions q
join public.academic_concepts c
  on c.slug = 'least-squares'
where q.slug in (
  'mat-qbv4-least-squares-001',
  'mat-qbv4-least-squares-002',
  'mat-qbv4-least-squares-003',
  'mat-qbv4-least-squares-004'
)
on conflict do nothing;



-- ============================================================
-- LEARNING OBJECTIVE MAPPINGS · 001–004
--
-- Prefer an objective matching the cognitive intent.
-- ============================================================

with desired(question_slug, objective_type) as (
  values
    ('mat-qbv4-least-squares-001', 'understand'),
    ('mat-qbv4-least-squares-002', 'apply'),
    ('mat-qbv4-least-squares-003', 'analyse'),
    ('mat-qbv4-least-squares-004', 'analyse')
)
insert into public.academic_question_objectives (
  question_id,
  learning_objective_id
)
select
  q.id,
  chosen.id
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
    case
      when o.objective_type = d.objective_type
        then 0
      else 1
    end,
    o.sort_order,
    o.id
  limit 1
) chosen on true
on conflict do nothing;


-- ============================================================
-- 005 · Deriving the matrix normal equations
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-005',
  'Deriving the matrix normal equations',
  $p005$
Starting from

$$
S(\beta)
=
(y-X\beta)^\top(y-X\beta),
$$

derive the least-squares normal equations.

Then state the coefficient solution when $X$ has full column rank and
explain exactly why the rank condition matters.
$p005$,
  'proof',
  3,
  'analyse',
  14,
  9,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'intermediate_undergraduate',
  'derivation',
  'structured_working',
  3,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-005'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'Expand the quadratic form before differentiating.',
      1,
      10
    ),
    (
      $h005b$
Use the symmetry of $X^\top X$ when differentiating

$$
\beta^\top X^\top X\beta.
$$
$h005b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-005'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa005$
$$
X^\top X\hat\beta
=
X^\top y.
$$

If $X$ has full column rank,

$$
\hat\beta
=
(X^\top X)^{-1}X^\top y.
$$
$fa005$,
  $sol005$
Expand the least-squares criterion:

$$
S(\beta)
=
y^\top y
-
2\beta^\top X^\top y
+
\beta^\top X^\top X\beta.
$$

Because $X^\top X$ is symmetric,

$$
\nabla_\beta S(\beta)
=
-2X^\top y
+
2X^\top X\beta.
$$

At a stationary point,

$$
X^\top X\hat\beta
=
X^\top y.
$$

These are the **normal equations**.

If $X$ has full column rank, then for every non-zero vector $a$,

$$
a^\top X^\top Xa
=
\|Xa\|^2
>
0.
$$

Hence $X^\top X$ is positive definite and invertible.

Therefore

$$
\hat\beta
=
(X^\top X)^{-1}X^\top y.
$$

If $X$ is rank deficient, the normal equations still characterise
least-squares solutions, but the coefficient vector need not be unique.
$sol005$,
  '9 marks: expansion 2; gradient 2; normal equations 2; full-rank argument 1; inverse solution 2.',
  'Common errors include writing the inverse formula without stating full column rank, assuming normal errors are needed for the derivation, and confusing a least-squares optimum with a probabilistic assumption.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-005'
on conflict (question_id) do nothing;



-- ============================================================
-- 006 · Residual orthogonality
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-006',
  'Residual orthogonality and least-squares geometry',
  $p006$
Show that the least-squares residual vector

$$
e=y-X\hat\beta
$$

is orthogonal to every vector in the column space of $X$.

Explain carefully what this result means and what it does **not** imply
about the population errors.
$p006$,
  'proof',
  3,
  'analyse',
  12,
  8,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'intermediate_undergraduate',
  'proof',
  'structured_working',
  3,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-006'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      $h006a$
Begin with the normal-equation identity

$$
X^\top e=0.
$$
$h006a$,
      1,
      10
    ),
    (
      $h006b$
Represent an arbitrary vector in the design space as

$$
v=Xa.
$$
$h006b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-006'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa006$
$$
X^\top e=0
$$

implies

$$
v^\top e=0
$$

for every

$$
v\in\operatorname{col}(X).
$$
$fa006$,
  $sol006$
The normal equations imply

$$
X^\top
(y-X\hat\beta)
=
0.
$$

Since

$$
e=y-X\hat\beta,
$$

we have

$$
X^\top e=0.
$$

Now take any vector

$$
v\in\operatorname{col}(X).
$$

There exists a vector $a$ such that

$$
v=Xa.
$$

Therefore

$$
v^\top e
=
(Xa)^\top e
=
a^\top X^\top e
=
0.
$$

Hence the residual vector is orthogonal to the entire design column
space.

This means that, within the observed sample, no component of the
residual can be represented by another linear combination of the
included design columns.

It does **not** imply that the unobserved population error is independent
of the regressors, nor does it establish

$$
E(\varepsilon\mid X)=0.
$$

Those are separate stochastic assumptions.
$sol006$,
  '8 marks: normal-equation identity 2; arbitrary column-space vector 2; orthogonality proof 2; interpretation boundary 2.',
  'Common errors include interpreting fitted-residual orthogonality as independence, treating it as evidence of exogeneity, and confusing sample residuals with population errors.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-006'
on conflict (question_id) do nothing;



-- ============================================================
-- 007 · Hat matrix
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-007',
  'Hat matrix: symmetry, idempotence and projection',
  $p007$
Assume $X$ has full column rank and define

$$
H
=
X(X^\top X)^{-1}X^\top.
$$

Prove that $H$ is

1. symmetric, and
2. idempotent.

Use these properties to explain why $H$ is the orthogonal projection
matrix onto $\operatorname{col}(X)$.
$p007$,
  'proof',
  4,
  'analyse',
  16,
  10,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'intermediate_undergraduate',
  'proof',
  'structured_working',
  4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-007'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'For symmetry, transpose the complete matrix product in reverse order.',
      1,
      10
    ),
    (
      $h007b$
For idempotence, simplify

$$
(X^\top X)^{-1}
X^\top X
(X^\top X)^{-1}.
$$
$h007b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-007'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa007$
$$
H^\top=H,
\qquad
H^2=H.
$$

Therefore $H$ is the orthogonal projector onto
$\operatorname{col}(X)$.
$fa007$,
  $sol007$
Because $X^\top X$ is symmetric,

$$
\left[
(X^\top X)^{-1}
\right]^\top
=
(X^\top X)^{-1}.
$$

Therefore

$$
H^\top
=
\left[
X(X^\top X)^{-1}X^\top
\right]^\top
$$

becomes

$$
H^\top
=
X(X^\top X)^{-1}X^\top
=
H.
$$

So $H$ is symmetric.

Next,

$$
H^2
=
X(X^\top X)^{-1}
X^\top
X(X^\top X)^{-1}
X^\top.
$$

Using cancellation,

$$
H^2
=
X(X^\top X)^{-1}X^\top
=
H.
$$

Thus $H$ is idempotent.

A symmetric idempotent linear operator is an orthogonal projection.

Moreover,

$$
Hy
=
X\hat\beta
=
\hat y,
$$

so $H$ projects the response vector onto the column space of $X$.
$sol007$,
  '10 marks: symmetry 3; idempotence 3; projection interpretation 3; correct rank condition 1.',
  'Common errors include claiming idempotence alone implies orthogonal projection, forgetting the symmetry condition, and omitting the full-column-rank assumption behind the displayed inverse.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-007'
on conflict (question_id) do nothing;



-- ============================================================
-- 008 · Pythagorean sum-of-squares decomposition
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-008',
  'Pythagorean decomposition of the response',
  $p008$
Assume the regression design contains an intercept.

Derive

$$
\sum_{i=1}^{n}(y_i-\bar y)^2
=
\sum_{i=1}^{n}(\hat y_i-\bar y)^2
+
\sum_{i=1}^{n}e_i^2.
$$

Identify the geometric fact that makes the cross-product term vanish.
$p008$,
  'proof',
  4,
  'analyse',
  15,
  10,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'intermediate_undergraduate',
  'derivation',
  'structured_working',
  4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-008'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      $h008a$
Write

$$
y-\bar y\mathbf 1
=
(\hat y-\bar y\mathbf 1)+e.
$$
$h008a$,
      1,
      10
    ),
    (
      'Use residual orthogonality to remove the cross-product.',
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-008'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa008$
The centred fitted vector and residual vector are orthogonal, so the
decomposition follows from the Pythagorean theorem in Euclidean space.
$fa008$,
  $sol008$
Start from

$$
y
=
\hat y+e.
$$

Subtract

$$
\bar y\mathbf 1
$$

from both sides:

$$
y-\bar y\mathbf 1
=
(\hat y-\bar y\mathbf 1)+e.
$$

Because the model contains an intercept,

$$
\mathbf 1
\in
\operatorname{col}(X).
$$

Also,

$$
\hat y
\in
\operatorname{col}(X).
$$

Therefore

$$
\hat y-\bar y\mathbf 1
\in
\operatorname{col}(X).
$$

The residual vector is orthogonal to that column space, so

$$
(\hat y-\bar y\mathbf 1)^\top e
=
0.
$$

Hence, by the Pythagorean theorem,

$$
\|y-\bar y\mathbf 1\|^2
=
\|\hat y-\bar y\mathbf 1\|^2
+
\|e\|^2.
$$

Expanding the three squared norms gives

$$
\sum_{i=1}^{n}(y_i-\bar y)^2
=
\sum_{i=1}^{n}(\hat y_i-\bar y)^2
+
\sum_{i=1}^{n}e_i^2.
$$

Thus the familiar regression sum-of-squares identity is fundamentally a
projection-geometry result.
$sol008$,
  '10 marks: centred-vector decomposition 2; column-space argument 3; orthogonality 2; Pythagorean/norm result 3.',
  'Common errors include applying the centred decomposition without an intercept, memorising the scalar identity without understanding orthogonality, and assuming the decomposition proves model adequacy.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-008'
on conflict (question_id) do nothing;



-- ============================================================
-- PRIMARY CONCEPT MAPPINGS · 005–008
-- ============================================================

insert into public.academic_question_concepts (
  question_id,
  concept_id,
  is_primary,
  sort_order
)
select
  q.id,
  c.id,
  true,
  0
from public.academic_questions q
join public.academic_concepts c
  on c.slug = 'least-squares'
where q.slug in (
  'mat-qbv4-least-squares-005',
  'mat-qbv4-least-squares-006',
  'mat-qbv4-least-squares-007',
  'mat-qbv4-least-squares-008'
)
on conflict do nothing;



-- ============================================================
-- LEARNING OBJECTIVE MAPPINGS · 005–008
-- ============================================================

with desired(question_slug, objective_type) as (
  values
    ('mat-qbv4-least-squares-005', 'analyse'),
    ('mat-qbv4-least-squares-006', 'analyse'),
    ('mat-qbv4-least-squares-007', 'analyse'),
    ('mat-qbv4-least-squares-008', 'analyse')
)
insert into public.academic_question_objectives (
  question_id,
  learning_objective_id
)
select
  q.id,
  chosen.id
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
    case
      when o.objective_type = d.objective_type
        then 0
      else 1
    end,
    o.sort_order,
    o.id
  limit 1
) chosen on true
on conflict do nothing;


-- ============================================================
-- 009 · Centering predictors
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-009',
  'Centering predictors and the intercept',
  $p009$
Suppose a multiple linear regression contains an intercept.

Every predictor is replaced by its centred version

$$
x_{ij}^{*}
=
x_{ij}-\bar x_j.
$$

Explain exactly what happens to

1. the fitted values,
2. the slope coefficients,
3. the residuals,
4. the residual sum of squares, and
5. the intercept.

Give a geometric explanation rather than relying only on algebra.
$p009$,
  'interpretation',
  3,
  'analyse',
  14,
  9,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'intermediate_undergraduate',
  'interpretation',
  'extended_written',
  3,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-009'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'Ask whether centering changes the column space of a design matrix that already contains an intercept.',
      1,
      10
    ),
    (
      'Separate quantities determined by the projection from quantities determined by the chosen coefficient parameterisation.',
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-009'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa009$
Centering predictors leaves the design column space, fitted values,
residuals, residual sum of squares and slope coefficients unchanged.
It changes the intercept; under ordinary centering the new intercept is
the fitted response at the original predictor means.
$fa009$,
  $sol009$
Suppose the original design contains

$$
\mathbf 1,
x_1,\ldots,x_p.
$$

After centering,

$$
x_j^*
=
x_j-\bar x_j\mathbf 1.
$$

Because the intercept vector $\mathbf 1$ is already in the design space,

$$
x_j
=
x_j^*
+
\bar x_j\mathbf 1.
$$

Therefore the original and centred design matrices span exactly the same
column space.

Least-squares fitted values depend on the subspace onto which $y$ is
projected. Hence the fitted vector is unchanged.

Therefore the residual vector

$$
e=y-\hat y
$$

is unchanged, and so is

$$
RSS=e^\top e.
$$

For ordinary centering, the slope coefficients are unchanged. The
intercept changes because the zero point of each predictor has changed.

If every predictor is centred at its sample mean, then the centred-model
intercept represents the fitted response at the original predictor
means. In the standard additive model with an intercept,

$$
\hat\beta_0^*
=
\bar y.
$$

Thus centering changes the coordinate representation but not the fitted
least-squares subspace or fitted response.
$sol009$,
  '9 marks: column-space invariance 2; fitted values 2; residuals/RSS 1; slopes 2; intercept interpretation 2.',
  'Common errors include claiming centering improves model fit, claiming it generally removes multicollinearity, changing the slopes unnecessarily, and ignoring the role of the intercept.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-009'
on conflict (question_id) do nothing;



-- ============================================================
-- 010 · Rank deficiency
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-010',
  'Rank deficiency: non-unique coefficients but unique fitted values',
  $p010$
Suppose the columns of $X$ are linearly dependent.

A student claims:

> Because the least-squares coefficient vector is not unique, the fitted
> values and residuals are also not unique.

Diagnose the claim.

Use the null space of $X$ and the geometry of orthogonal projection in
your answer.
$p010$,
  'extended_response',
  4,
  'analyse',
  16,
  10,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_undergraduate',
  'model_critique',
  'extended_written',
  4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-010'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      $h010a$
If $X$ is rank deficient, identify a non-zero vector $a$ such that

$$
Xa=0.
$$
$h010a$,
      1,
      10
    ),
    (
      'Distinguish uniqueness of coefficient coordinates from uniqueness of the projected point in the design column space.',
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-010'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa010$
The claim is false.

Rank deficiency can make $\hat\beta$ non-unique while the fitted vector

$$
\hat y
$$

and residual vector remain unique.
$fa010$,
  $sol010$
If $X$ is rank deficient, there exists a non-zero vector $a$ satisfying

$$
Xa=0.
$$

Suppose $\hat\beta$ is one least-squares solution.

For any scalar $t$,

$$
X(\hat\beta+ta)
=
X\hat\beta+tXa
=
X\hat\beta.
$$

Hence infinitely many coefficient vectors may produce exactly the same
fitted vector.

The coefficient representation is therefore not unique.

However, least squares projects $y$ onto the fixed subspace

$$
\operatorname{col}(X).
$$

The orthogonal projection of a vector onto a closed finite-dimensional
subspace is unique.

Therefore

$$
\hat y
$$

is unique.

Since

$$
e=y-\hat y,
$$

the residual vector is also unique, as is the residual sum of squares.

Thus rank deficiency creates non-identifiability of some coefficient
coordinates without necessarily creating ambiguity in the fitted
response.
$sol010$,
  '10 marks: null-space argument 3; coefficient nonuniqueness 2; projection uniqueness 3; fitted/residual conclusion 2.',
  'Common errors include assuming rank deficiency makes predictions undefined, claiming software must always reject the model, and confusing non-unique coordinates with non-unique points in the fitted subspace.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-010'
on conflict (question_id) do nothing;



-- ============================================================
-- 011 · Moore–Penrose pseudoinverse
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-011',
  'Moore–Penrose pseudoinverse and minimum-norm least squares',
  $p011$
For a rank-deficient design matrix, explain the role of the
Moore–Penrose pseudoinverse $X^+$.

Why is

$$
\hat\beta^+=X^+y
$$

a distinguished least-squares solution?

Your answer must distinguish

1. minimising residual norm,
2. minimising coefficient norm, and
3. scientific identifiability.
$p011$,
  'extended_response',
  4,
  'analyse',
  20,
  12,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_undergraduate',
  'derivation',
  'extended_written',
  4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-011'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'Think about the family of least-squares solutions generated by adding vectors from the null space of the design matrix.',
      1,
      10
    ),
    (
      'The pseudoinverse chooses one solution using an additional minimum-Euclidean-norm criterion.',
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-011'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa011$
$X^+y$ is a least-squares solution and is the unique least-squares
solution with minimum Euclidean coefficient norm.
$fa011$,
  $sol011$
The Moore–Penrose pseudoinverse extends the idea of matrix inversion to
rectangular or rank-deficient matrices.

The vector

$$
\hat\beta^+
=
X^+y
$$

produces the projection

$$
X\hat\beta^+
=
XX^+y,
$$

where

$$
XX^+
$$

is the orthogonal projector onto

$$
\operatorname{col}(X).
$$

Therefore $\hat\beta^+$ minimises the residual norm

$$
\|y-X\beta\|_2.
$$

If the coefficient solution is not unique, all least-squares solutions
can be written as

$$
\hat\beta^+ + a,
\qquad
a\in\operatorname{null}(X),
$$

with the appropriate orthogonality decomposition.

The Moore–Penrose solution is orthogonal to the null space and has the
smallest Euclidean norm

$$
\|\beta\|_2
$$

among all least-squares coefficient solutions.

These are two different optimisation statements:

- least squares first minimises the residual norm;
- the pseudoinverse then selects the minimum-coefficient-norm member of
  the least-squares solution set.

This convention does **not** make scientifically non-identifiable
coefficients identifiable. It selects a mathematically unique
representation.
$sol011$,
  '12 marks: pseudoinverse/projection role 3; least-squares property 2; solution family 2; minimum-norm property 3; identifiability distinction 2.',
  'Common errors include claiming the pseudoinverse restores scientific identifiability, confusing minimum residual norm with minimum coefficient norm, and assuming the minimum-norm solution is always scientifically preferred.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-011'
on conflict (question_id) do nothing;



-- ============================================================
-- 012 · QR factorisation
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-012',
  'QR factorisation for least-squares computation',
  $p012$
Let $X$ have full column rank and suppose its thin QR factorisation is

$$
X=QR,
$$

where

$$
Q^\top Q=I
$$

and $R$ is upper triangular.

Derive a QR-based algorithm for solving the least-squares problem.

Then explain why solving through QR is generally preferable to explicitly
computing

$$
(X^\top X)^{-1}X^\top y.
$$
$p012$,
  'proof',
  4,
  'analyse',
  20,
  12,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_undergraduate',
  'derivation',
  'structured_working',
  4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-012'
);


insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      $h012a$
Substitute

$$
X=QR
$$

into the least-squares problem and use the orthonormality of $Q$.
$h012a$,
      1,
      10
    ),
    (
      $h012b$
At the solution, obtain a triangular system of the form

$$
R\hat\beta=Q^\top y.
$$
$h012b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-012'
on conflict (question_id, sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa012$
Compute

$$
z=Q^\top y
$$

and solve

$$
R\hat\beta=z
$$

by back-substitution.
$fa012$,
  $sol012$
With

$$
X=QR,
$$

the least-squares problem is

$$
\min_\beta
\|y-QR\beta\|_2^2.
$$

The fitted component in the column space of $Q$ must match the
orthogonal projection of $y$ onto that space.

Premultiplying by $Q^\top$ gives

$$
Q^\top y
=
Q^\top QR\hat\beta.
$$

Since

$$
Q^\top Q=I,
$$

we obtain

$$
R\hat\beta
=
Q^\top y.
$$

Thus the computational procedure is:

1. compute the QR factorisation of $X$;
2. compute

$$
z=Q^\top y;
$$

3. solve

$$
R\hat\beta=z
$$

by triangular back-substitution.

There is no need to explicitly construct

$$
(X^\top X)^{-1}.
$$

This matters numerically because forming $X^\top X$ can substantially
worsen conditioning. In the 2-norm,

$$
\kappa_2(X^\top X)
=
\kappa_2(X)^2
$$

when $X$ has full column rank.

QR therefore works more directly with the original design geometry and
is usually more numerically stable than explicit normal-equation
inversion.

A stable numerical algorithm does not, however, repair substantive
model misspecification or scientific non-identifiability.
$sol012$,
  '12 marks: QR reduction 3; triangular system 3; computational procedure 2; conditioning argument 3; interpretation boundary 1.',
  'Common errors include explicitly computing the inverse of R instead of solving the triangular system, claiming QR changes the statistical estimand, and assuming numerical stability solves rank or scientific-identification problems.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-012'
on conflict (question_id) do nothing;



-- ============================================================
-- PRIMARY CONCEPT MAPPINGS · 009–012
-- ============================================================

insert into public.academic_question_concepts (
  question_id,
  concept_id,
  is_primary,
  sort_order
)
select
  q.id,
  c.id,
  true,
  0
from public.academic_questions q
join public.academic_concepts c
  on c.slug = 'least-squares'
where q.slug in (
  'mat-qbv4-least-squares-009',
  'mat-qbv4-least-squares-010',
  'mat-qbv4-least-squares-011',
  'mat-qbv4-least-squares-012'
)
on conflict do nothing;



-- ============================================================
-- LEARNING OBJECTIVE MAPPINGS · 009–012
-- ============================================================

with desired(question_slug, objective_type) as (
  values
    ('mat-qbv4-least-squares-009', 'analyse'),
    ('mat-qbv4-least-squares-010', 'analyse'),
    ('mat-qbv4-least-squares-011', 'analyse'),
    ('mat-qbv4-least-squares-012', 'analyse')
)
insert into public.academic_question_objectives (
  question_id,
  learning_objective_id
)
select
  q.id,
  chosen.id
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
    case
      when o.objective_type = d.objective_type
        then 0
      else 1
    end,
    o.sort_order,
    o.id
  limit 1
) chosen on true
on conflict do nothing;
-- ============================================================
-- 013 · SVD, singular values and rank diagnosis
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-013',
  'SVD, singular values and least-squares rank diagnosis',
  $p013$
Let

$$
X=U\Sigma V^\top
$$

be a singular value decomposition of a regression design matrix.

Explain how the singular values determine

1. the rank of $X$,
2. the numerical conditioning of the least-squares problem,
3. the Moore–Penrose pseudoinverse, and
4. the sensitivity of coefficient estimates to small perturbations.

Distinguish numerical instability from poor residual fit.
$p013$,
  'extended_response',
  4,
  'analyse',
  20,
  12,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_undergraduate',
  'interpretation',
  'extended_written',
  4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-013'
);

insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'Relate rank to the number of non-zero singular values.',
      1,
      10
    ),
    (
      $h013b$
Use

$$
X^+
=
V\Sigma^+U^\top
$$

and compare the largest and smallest retained singular values.
$h013b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-013'
on conflict (question_id, sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa013$
Non-zero singular values determine rank; the ratio of the largest to the
smallest retained singular value determines 2-norm conditioning; and
reciprocals of non-zero singular values define the pseudoinverse.
$fa013$,
  $sol013$
Write the singular values as

$$
\sigma_1\ge\sigma_2\ge\cdots\ge\sigma_r>0.
$$

The number of positive singular values is

$$
r=\operatorname{rank}(X).
$$

For a full-rank design,

$$
\kappa_2(X)
=
\frac{\sigma_{\max}}{\sigma_{\min}}.
$$

If the smallest singular value is very small relative to the largest,
there is a direction in coefficient space that changes the fitted vector
only weakly. Small perturbations in the data can therefore produce large
changes in the corresponding coefficient coordinates.

The Moore–Penrose pseudoinverse is

$$
X^+
=
V\Sigma^+U^\top,
$$

where each non-zero singular value is replaced by its reciprocal.

Hence a least-squares solution is

$$
\hat\beta
=
X^+y
$$

in the general pseudoinverse formulation.

Very small singular values lead to large reciprocal values and therefore
amplify numerical perturbations.

This is a conditioning issue. It is logically different from residual
fit: a model can achieve a very small residual sum of squares while its
coefficient vector remains highly unstable.
$sol013$,
  '12 marks: rank 2; condition number 3; pseudoinverse 3; perturbation sensitivity 2; distinction from residual fit 2.',
  'Common errors include equating small singular values with large residuals, treating numerical conditioning as a goodness-of-fit statistic, and assuming SVD itself creates scientific identifiability.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-013'
on conflict (question_id) do nothing;


-- ============================================================
-- 014 · Condition-number squaring in normal equations
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-014',
  'Why the normal equations square the condition number',
  $p014$
Assume $X$ has full column rank.

Show that

$$
\kappa_2(X^\top X)
=
\kappa_2(X)^2.
$$

Explain why this result matters when choosing between

- explicit normal-equation computation,
- QR factorisation, and
- SVD-based least-squares solvers.
$p014$,
  'proof',
  5,
  'analyse',
  18,
  11,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_undergraduate',
  'proof',
  'structured_working',
  5,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-014'
);

insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      $h014a$
Relate the eigenvalues of $X^\top X$ to the singular values of $X$.
$h014a$,
      1,
      10
    ),
    (
      'Square the largest and smallest singular values before taking their ratio.',
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-014'
on conflict (question_id, sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa014$
$$
\kappa_2(X^\top X)
=
\kappa_2(X)^2.
$$

Therefore normal-equation computation can magnify conditioning problems.
$fa014$,
  $sol014$
The eigenvalues of

$$
X^\top X
$$

are the squared singular values of $X$:

$$
\lambda_j(X^\top X)
=
\sigma_j(X)^2.
$$

For full-column-rank $X$,

$$
\kappa_2(X^\top X)
=
\frac{
\lambda_{\max}(X^\top X)
}{
\lambda_{\min}(X^\top X)
}.
$$

Therefore

$$
\kappa_2(X^\top X)
=
\frac{
\sigma_{\max}(X)^2
}{
\sigma_{\min}(X)^2
}.
$$

Hence

$$
\kappa_2(X^\top X)
=
\left(
\frac{\sigma_{\max}(X)}
{\sigma_{\min}(X)}
\right)^2
=
\kappa_2(X)^2.
$$

For example, if

$$
\kappa_2(X)=10^6,
$$

then approximately

$$
\kappa_2(X^\top X)=10^{12}.
$$

Thus forming the normal equations can substantially amplify
floating-point sensitivity.

QR factorisation avoids explicitly forming $X^\top X$ and is generally
more stable.

SVD is particularly useful when rank determination and conditioning
diagnostics are important.

The mathematical least-squares criterion is unchanged; the difference is
the numerical algorithm used to solve it.
$sol014$,
  '11 marks: eigenvalue/singular-value relationship 3; condition-number derivation 3; numerical implication 3; QR/SVD comparison 2.',
  'Common errors include claiming the statistical model changes when normal equations are used, confusing coefficient instability with bias, and stating the squared-condition result without requiring the relevant rank conditions.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-014'
on conflict (question_id) do nothing;


-- ============================================================
-- 015 · Debugging unstable least-squares code
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-015',
  'Debugging an unstable least-squares implementation',
  $p015$
A researcher computes a regression coefficient vector in Python using

```python
beta = np.linalg.inv(X.T @ X) @ X.T @ y
```

The design matrix is nearly rank deficient and the resulting
coefficients change dramatically after tiny perturbations to the data.

Critique the implementation.

Provide a more reliable computational strategy and describe at least two
diagnostics you would inspect before interpreting the fitted
coefficients.
$p015$,
  'code',
  4,
  'evaluate',
  20,
  13,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'masters',
  'code_analysis',
  'code',
  4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-015'
);

insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      'Identify both the formation of the normal equations and the explicit matrix inverse as numerical concerns.',
      1,
      10
    ),
    (
      'Think about QR/SVD-based solvers, numerical rank, singular values and condition-number diagnostics.',
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-015'
on conflict (question_id, sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa015$
Use a direct least-squares solver based on QR or SVD rather than
explicitly computing

$$
(X^\top X)^{-1}X^\top y.
$$

Inspect numerical rank, singular values and/or a condition-number
diagnostic.
$fa015$,
  $sol015$
The implementation has two important numerical weaknesses.

First, it explicitly forms

$$
X^\top X.
$$

This can square the condition number:

$$
\kappa_2(X^\top X)
=
\kappa_2(X)^2.
$$

Second, it explicitly calculates a matrix inverse. Numerical linear
algebra generally prefers solving a linear system or using a dedicated
least-squares routine rather than forming an inverse.

A preferable Python strategy is, for example:

```python
beta, residuals, rank, singular_values = np.linalg.lstsq(
    X,
    y,
    rcond=None
)
```

This uses a numerically more appropriate least-squares algorithm.

Useful diagnostics include:

- the reported numerical rank;
- the singular values;
- the ratio of the largest to smallest retained singular value;
- sensitivity of coefficients to small perturbations or alternative
  tolerances.

A very small trailing singular value indicates a weakly determined
direction in coefficient space.

However, replacing the algorithm does not automatically solve a
scientific identification problem. A numerically stable solution can
still represent coefficients that are poorly identified substantively.
$sol015$,
  '13 marks: critique formation of XTX 3; critique explicit inverse 2; stable solver 3; diagnostics 3; scientific interpretation boundary 2.',
  'Common errors include merely replacing inv with pinv without discussing rank, assuming stable software output guarantees meaningful coefficients, and diagnosing instability solely from the residual sum of squares.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-015'
on conflict (question_id) do nothing;


-- ============================================================
-- 016 · Weighted least squares
-- ============================================================

insert into public.academic_questions (
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-016',
  'Weighted least squares as transformed least squares',
  $p016$
Let $W$ be a symmetric positive-definite matrix.

Consider the weighted least-squares criterion

$$
Q(\beta)
=
(y-X\beta)^\top
W
(y-X\beta).
$$

Show that this can be rewritten as ordinary least squares on transformed
data.

Then derive the weighted normal equations and the full-rank coefficient
solution.
$p016$,
  'proof',
  4,
  'analyse',
  22,
  14,
  'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'masters',
  'derivation',
  'structured_working',
  4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1
  from public.academic_questions q
  where q.slug = 'mat-qbv4-least-squares-016'
);

insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  v.hint_text,
  v.hint_level,
  v.sort_order
from public.academic_questions q
cross join (
  values
    (
      $h016a$
Because $W$ is positive definite, write

$$
W=C^\top C.
$$
$h016a$,
      1,
      10
    ),
    (
      $h016b$
Rewrite the criterion as

$$
\|Cy-CX\beta\|_2^2.
$$
$h016b$,
      2,
      20
    )
) as v(
  hint_text,
  hint_level,
  sort_order
)
where q.slug = 'mat-qbv4-least-squares-016'
on conflict (question_id, sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  $fa016$
If

$$
W=C^\top C,
$$

weighted least squares is ordinary least squares for

$$
y^*=Cy,
\qquad
X^*=CX.
$$

The normal equations are

$$
X^\top WX\hat\beta
=
X^\top Wy.
$$
$fa016$,
  $sol016$
Because $W$ is symmetric positive definite, choose a square-root
factorisation

$$
W=C^\top C.
$$

Then

$$
Q(\beta)
=
(y-X\beta)^\top
C^\top C
(y-X\beta)
=
\|Cy-CX\beta\|_2^2.
$$

Define

$$
y^*=Cy,
\qquad
X^*=CX.
$$

Weighted least squares is therefore ordinary least squares on transformed
data.

Differentiating gives

$$
X^\top WX\hat\beta
=
X^\top Wy.
$$

If $X^\top WX$ is nonsingular,

$$
\hat\beta
=
(X^\top WX)^{-1}X^\top Wy.
$$

The weighting changes the geometry: residual distance is measured using
the quadratic form induced by $W$ rather than the ordinary Euclidean
norm.

Appropriate weights require statistical or substantive justification.
Arbitrary weighting does not automatically improve an analysis.
$sol016$,
  '14 marks: factorisation 2; transformed-data equivalence 4; weighted normal equations 3; solution 2; interpretation 3.',
  'Common errors include confusing WLS with robust standard errors, assuming arbitrary weights increase efficiency, and ignoring the required weighting structure.'
from public.academic_questions q
where q.slug = 'mat-qbv4-least-squares-016'
on conflict (question_id) do nothing;


-- ============================================================
-- PRIMARY CONCEPT MAPPINGS · 013–016
-- ============================================================

insert into public.academic_question_concepts (
  question_id,
  concept_id,
  is_primary,
  sort_order
)
select
  q.id,
  c.id,
  true,
  0
from public.academic_questions q
join public.academic_concepts c
  on c.slug = 'least-squares'
where q.slug in (
  'mat-qbv4-least-squares-013',
  'mat-qbv4-least-squares-014',
  'mat-qbv4-least-squares-015',
  'mat-qbv4-least-squares-016'
)
on conflict do nothing;


-- ============================================================
-- LEARNING OBJECTIVE MAPPINGS · 013–016
-- ============================================================

with desired(question_slug, objective_type) as (
  values
    ('mat-qbv4-least-squares-013', 'analyse'),
    ('mat-qbv4-least-squares-014', 'analyse'),
    ('mat-qbv4-least-squares-015', 'evaluate'),
    ('mat-qbv4-least-squares-016', 'analyse')
)
insert into public.academic_question_objectives (
  question_id,
  learning_objective_id
)
select
  q.id,
  chosen.id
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
    case
      when o.objective_type = d.objective_type then 0
      else 1
    end,
    o.sort_order,
    o.id
  limit 1
) chosen on true
on conflict do nothing;
-- ============================================================
-- 017 · Least squares versus least absolute deviations
-- ============================================================

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-017',
  'Least squares versus least absolute deviations',
  $p017$
Compare ordinary least squares with least absolute deviations regression.

Discuss:
1. the two objective functions,
2. the population location target under standard conditional-location models,
3. sensitivity to large residuals,
4. computational differences, and
5. situations in which each method may be preferable.

Do not reduce the comparison to the claim that one method is always more robust.
$p017$,
  'extended_response',4,'evaluate',20,14,'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'masters','method_selection','extended_written',4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1 from public.academic_questions
  where slug='mat-qbv4-least-squares-017'
);

insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,v.hint_text,v.hint_level,v.sort_order
from public.academic_questions q
cross join (
  values
    ('Compare the loss functions before discussing robustness.',1,10),
    ('Connect squared loss with conditional means and absolute loss with conditional medians.',2,20)
) as v(hint_text,hint_level,sort_order)
where q.slug='mat-qbv4-least-squares-017'
on conflict (question_id,sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $fa017$
Least squares minimises squared residuals and naturally targets conditional means;
least absolute deviations minimises absolute residuals and naturally targets conditional medians.
$fa017$,
  $sol017$
Ordinary least squares minimises

$$
\sum_i e_i^2,
$$

whereas least absolute deviations minimises

$$
\sum_i |e_i|.
$$

Squared loss penalises large residuals more heavily and leads to a smooth quadratic
optimisation problem. Under full rank, OLS has a closed-form linear-algebra solution.

Absolute loss is less sensitive to extreme response residuals, but the objective is
not differentiable at zero and is typically solved using linear or convex optimisation.

Under standard conditional-location interpretations, squared loss is associated with
the conditional mean while absolute loss is associated with the conditional median.

Neither method is uniformly preferable. The choice depends on the target of inference,
error structure, robustness goals, predictor leverage, computational considerations,
and the scientific question.
$sol017$,
  '14 marks: objective functions 3; targets 3; robustness 3; computation 2; method-selection judgement 3.',
  'Common errors include claiming LAD is immune to outliers, confusing response-outlier robustness with leverage robustness, and treating robustness as the only basis for choosing a loss function.'
from public.academic_questions q
where q.slug='mat-qbv4-least-squares-017'
on conflict (question_id) do nothing;


-- ============================================================
-- 018 · Ridge as penalised least squares
-- ============================================================

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-018',
  'Ridge regression as penalised least squares',
  $p018$
Consider

$$
\min_\beta
\left\{
\|y-X\beta\|_2^2
+
\lambda\|\beta\|_2^2
\right\},
\qquad \lambda>0.
$$

Assume an intercept, if present, has been handled separately.

Derive the ridge estimator and explain how the penalty changes both
the geometry and the conditioning of the problem.
$p018$,
  'proof',4,'analyse',20,13,'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'masters','derivation','structured_working',4,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1 from public.academic_questions
  where slug='mat-qbv4-least-squares-018'
);

insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,v.hint_text,v.hint_level,v.sort_order
from public.academic_questions q
cross join (
  values
    ('Differentiate both the residual sum of squares and the quadratic penalty.',1,10),
    ('Interpret the matrix X^T X + lambda I spectrally.',2,20)
) as v(hint_text,hint_level,sort_order)
where q.slug='mat-qbv4-least-squares-018'
on conflict (question_id,sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $fa018$
$$
\hat\beta_\lambda
=
(X^\top X+\lambda I)^{-1}X^\top y.
$$
$fa018$,
  $sol018$
Differentiate the penalised criterion:

$$
-2X^\top(y-X\beta)+2\lambda\beta=0.
$$

Hence

$$
(X^\top X+\lambda I)\hat\beta_\lambda
=
X^\top y,
$$

so

$$
\hat\beta_\lambda
=
(X^\top X+\lambda I)^{-1}X^\top y.
$$

If the eigenvalues of $X^\top X$ are $\mu_j$, ridge replaces them by

$$
\mu_j+\lambda.
$$

Weak directions therefore become better conditioned and the penalised
system is nonsingular for $\lambda>0$.

But ridge changes the optimisation target. It introduces shrinkage bias and no longer
solves the unpenalised OLS problem. It is therefore more than a numerical trick.
$sol018$,
  '13 marks: first-order condition 3; estimator 3; spectral interpretation 3; conditioning 2; shrinkage/target distinction 2.',
  'Common errors include describing ridge only as a computational fix, assuming coefficients remain unbiased, and claiming ridge automatically performs variable selection.'
from public.academic_questions q
where q.slug='mat-qbv4-least-squares-018'
on conflict (question_id) do nothing;


-- ============================================================
-- 019 · Frisch–Waugh–Lovell
-- ============================================================

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-019',
  'Frisch–Waugh–Lovell as least-squares geometry',
  $p019$
Partition the design matrix as

$$
X=[X_1\ X_2].
$$

Using projection and residual-maker matrices, derive the Frisch–Waugh–Lovell
result for the coefficient on $X_2$.

Explain the geometry of residualising both the response and target regressors
with respect to $X_1$.
$p019$,
  'proof',5,'analyse',25,16,'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_masters','derivation','structured_working',5,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1 from public.academic_questions
  where slug='mat-qbv4-least-squares-019'
);

insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,v.hint_text,v.hint_level,v.sort_order
from public.academic_questions q
cross join (
  values
    ($h019a$Define the residual-maker

$$
M_1=I-P_1.
$$
$h019a$,1,10),
    ('Residualise both the response and X2 using the same projection onto the orthogonal complement of col(X1).',2,20)
) as v(hint_text,hint_level,sort_order)
where q.slug='mat-qbv4-least-squares-019'
on conflict (question_id,sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $fa019$
With

$$
M_1=I-P_1,
$$

the coefficient on $X_2$ is obtained by regressing $M_1y$ on $M_1X_2$.
$fa019$,
  $sol019$
Let

$$
P_1
=
X_1(X_1^\top X_1)^{-1}X_1^\top,
\qquad
M_1=I-P_1.
$$

Residualise the response and target regressors:

$$
\tilde y=M_1y,
\qquad
\tilde X_2=M_1X_2.
$$

Then the FWL coefficient is

$$
\hat\beta_2
=
(\tilde X_2^\top\tilde X_2)^{-1}
\tilde X_2^\top\tilde y.
$$

Since $M_1$ is symmetric and idempotent,

$$
\hat\beta_2
=
(X_2^\top M_1X_2)^{-1}X_2^\top M_1y.
$$

This equals the coefficient on $X_2$ from the full regression of $y$ on
$X_1$ and $X_2$.

Geometrically, FWL removes from both $y$ and $X_2$ the components lying
in the span of $X_1$, then performs least squares in the remaining orthogonal
subspace.

The theorem is an algebraic result about partial regression; it is not by itself
a causal-adjustment theorem.
$sol019$,
  '16 marks: projector/residual-maker 3; residualisation 3; estimator 4; equivalence 3; geometric interpretation 3.',
  'Common errors include residualising only the outcome, interpreting FWL as causal identification, and ignoring rank conditions.'
from public.academic_questions q
where q.slug='mat-qbv4-least-squares-019'
on conflict (question_id) do nothing;


-- ============================================================
-- 020 · Best linear approximation under misspecification
-- ============================================================

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-020',
  'Least squares under model misspecification',
  $p020$
Suppose the true conditional mean

$$
m(X)=E(Y\mid X)
$$

is not exactly linear.

Define the population quantity targeted by least squares and derive its
normal-equation characterisation.

Explain why the target depends on the distribution of the predictors.
$p020$,
  'extended_response',5,'analyse',24,15,'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_masters','derivation','extended_written',5,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1 from public.academic_questions
  where slug='mat-qbv4-least-squares-020'
);

insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,v.hint_text,v.hint_level,v.sort_order
from public.academic_questions q
cross join (
  values
    ('Define a population expected squared-error objective rather than assuming a true linear model.',1,10),
    ($h020b$Differentiate

$$
E[(Y-X^\top\beta)^2].
$$
$h020b$,2,20)
) as v(hint_text,hint_level,sort_order)
where q.slug='mat-qbv4-least-squares-020'
on conflict (question_id,sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $fa020$
The population least-squares target is

$$
\beta^*
=
\arg\min_\beta E[(Y-X^\top\beta)^2],
$$

and it satisfies

$$
E[X(Y-X^\top\beta^*)]=0.
$$
$fa020$,
  $sol020$
Define

$$
\beta^*
=
\arg\min_\beta
E[(Y-X^\top\beta)^2].
$$

Differentiate the population criterion:

$$
-2E[X(Y-X^\top\beta^*)]=0.
$$

Therefore

$$
E[X(Y-X^\top\beta^*)]=0.
$$

If

$$
E[XX^\top]
$$

is nonsingular, then

$$
\beta^*
=
E[XX^\top]^{-1}E[XY].
$$

If the true conditional mean is nonlinear, then

$$
X^\top\beta^*
$$

is the best linear approximation in the $L^2$ sense induced by the
distribution of $X$. It need not equal the true conditional mean pointwise.

Because the objective averages squared approximation error over the predictor
distribution, changing the distribution of $X$ can change the best linear
approximation even if the underlying nonlinear response surface is unchanged.
$sol020$,
  '15 marks: population objective 3; normal equation 3; closed form 2; best-linear-approximation interpretation 4; predictor-distribution dependence 3.',
  'Common errors include claiming OLS has no target under misspecification, assuming the best linear approximation equals the true conditional mean, and interpreting the coefficient automatically as causal.'
from public.academic_questions q
where q.slug='mat-qbv4-least-squares-020'
on conflict (question_id) do nothing;


-- ============================================================
-- PRIMARY CONCEPT MAPPINGS · 017–020
-- ============================================================

insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select q.id,c.id,true,0
from public.academic_questions q
join public.academic_concepts c
  on c.slug='least-squares'
where q.slug in (
  'mat-qbv4-least-squares-017',
  'mat-qbv4-least-squares-018',
  'mat-qbv4-least-squares-019',
  'mat-qbv4-least-squares-020'
)
on conflict do nothing;


-- ============================================================
-- LEARNING OBJECTIVE MAPPINGS · 017–020
-- ============================================================

with desired(question_slug,objective_type) as (
  values
    ('mat-qbv4-least-squares-017','evaluate'),
    ('mat-qbv4-least-squares-018','analyse'),
    ('mat-qbv4-least-squares-019','analyse'),
    ('mat-qbv4-least-squares-020','analyse')
)
insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,chosen.id
from desired d
join public.academic_questions q
  on q.slug=d.question_slug
join public.academic_concepts c
  on c.slug='least-squares'
join lateral (
  select o.id
  from public.academic_learning_objectives o
  where o.concept_id=c.id
  order by
    case when o.objective_type=d.objective_type then 0 else 1 end,
    o.sort_order,
    o.id
  limit 1
) chosen on true
on conflict do nothing;
-- ============================================================
-- 021 · Invariance under an invertible change of basis
-- ============================================================

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-021',
  'Invariance of fitted values under an invertible change of basis',
  $p021$
Let $A$ be an invertible $p\times p$ matrix and define

$$
Z=XA.
$$

Show that regressing $y$ on $Z$ produces the same fitted vector and
residual vector as regressing $y$ on $X$.

Explain what happens to the coefficient coordinates and why the result
depends on $A$ being invertible.
$p021$,
  'proof',5,'analyse',20,12,'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_masters','proof','structured_working',5,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1 from public.academic_questions
  where slug='mat-qbv4-least-squares-021'
);

insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,v.hint_text,v.hint_level,v.sort_order
from public.academic_questions q
cross join (
  values
    ('Prove first that col(XA)=col(X) when A is invertible.',1,10),
    ('Least-squares fitted values depend on the projection subspace, not on the particular basis used to represent that subspace.',2,20)
) as v(hint_text,hint_level,sort_order)
where q.slug='mat-qbv4-least-squares-021'
on conflict (question_id,sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $fa021$
Because

$$
\operatorname{col}(XA)=\operatorname{col}(X),
$$

both regressions project $y$ onto the same subspace. Thus fitted values
and residuals are identical, while coefficient coordinates change with
the chosen basis.
$fa021$,
  $sol021$
Since $A$ is invertible, every column of $XA$ is a linear combination of
the columns of $X$, so

$$
\operatorname{col}(XA)
\subseteq
\operatorname{col}(X).
$$

Conversely,

$$
X
=
(XA)A^{-1},
$$

so every column of $X$ is a linear combination of the columns of $XA$.
Therefore

$$
\operatorname{col}(XA)
=
\operatorname{col}(X).
$$

Least squares projects $y$ onto the design column space. Because the two
designs span the same space, their projection matrices are the same:

$$
P_Z=P_X.
$$

Hence

$$
\hat y_Z
=
\hat y_X
$$

and therefore

$$
e_Z=e_X.
$$

The residual sum of squares is also unchanged.

The coefficient vectors are coordinates in different bases. If

$$
X\hat\beta
=
XA\hat\gamma,
$$

then, under the invertible reparameterisation,

$$
\hat\beta
=
A\hat\gamma.
$$

The invertibility of $A$ is crucial. A non-invertible transformation can
change the dimension and therefore the column space of the design.
$sol021$,
  '12 marks: prove column-space equality 4; projection/fitted-value invariance 3; residual invariance 2; coefficient transformation and invertibility 3.',
  'Common errors include claiming the coefficients remain numerically unchanged, confusing a change of basis with adding or removing predictors, and omitting the invertibility requirement.'
from public.academic_questions q
where q.slug='mat-qbv4-least-squares-021'
on conflict (question_id) do nothing;


-- ============================================================
-- 022 · Constrained least squares
-- ============================================================

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
select
  'mat-qbv4-least-squares-022',
  'Constrained least squares and KKT equations',
  $p022$
Consider

$$
\min_\beta \|y-X\beta\|_2^2
$$

subject to the linear restriction

$$
R\beta=r.
$$

Derive the first-order Karush–Kuhn–Tucker system for the constrained
least-squares solution.

Then explain how the constraint changes the geometry of the ordinary
least-squares problem.
$p022$,
  'proof',5,'analyse',25,16,'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'advanced_masters','derivation','structured_working',5,
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1 from public.academic_questions
  where slug='mat-qbv4-least-squares-022'
);

insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,v.hint_text,v.hint_level,v.sort_order
from public.academic_questions q
cross join (
  values
    ('Introduce a Lagrange multiplier vector for the equality restriction.',1,10),
    ('Differentiate with respect to both beta and the multiplier, then write the resulting equations as one block linear system.',2,20)
) as v(hint_text,hint_level,sort_order)
where q.slug='mat-qbv4-least-squares-022'
on conflict (question_id,sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $fa022$
The KKT equations are

$$
X^\top X\beta+R^\top\lambda=X^\top y,
\qquad
R\beta=r.
$$
$fa022$,
  $sol022$
Use the Lagrangian

$$
L(\beta,\lambda)
=
(y-X\beta)^\top(y-X\beta)
+
2\lambda^\top(R\beta-r).
$$

Differentiate with respect to $\beta$:

$$
-2X^\top(y-X\beta)
+
2R^\top\lambda
=
0.
$$

Rearranging,

$$
X^\top X\beta
+
R^\top\lambda
=
X^\top y.
$$

Differentiating with respect to $\lambda$ recovers the feasibility
condition

$$
R\beta=r.
$$

Therefore the constrained solution satisfies

$$
\begin{pmatrix}
X^\top X & R^\top\\
R & 0
\end{pmatrix}
\begin{pmatrix}
\beta\\
\lambda
\end{pmatrix}
=
\begin{pmatrix}
X^\top y\\
r
\end{pmatrix}.
$$

Ordinary least squares searches over all fitted vectors generated by the
design. Constrained least squares restricts the allowable coefficient
vectors to the affine set

$$
\{\beta:R\beta=r\}.
$$

The fitted vector is therefore the best squared-error fit among this
restricted feasible family, not necessarily the unconstrained
projection.
$sol022$,
  '16 marks: Lagrangian 3; beta first-order condition 4; feasibility condition 2; block system 4; geometric interpretation 3.',
  'Common errors include omitting the multiplier term, treating the restriction as if it removed observations, ignoring feasibility, and assuming the constrained and unconstrained fits must coincide.'
from public.academic_questions q
where q.slug='mat-qbv4-least-squares-022'
on conflict (question_id) do nothing;


-- ============================================================
-- 023 · Underdetermined least squares and minimum norm
-- ============================================================

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  research_notes,authoring_standard
)
select
  'mat-qbv4-least-squares-023',
  'Underdetermined least squares and minimum-norm interpolation',
  $p023$
Consider an overparameterised linear system with

$$
p>n,
$$

and suppose the observed response can be interpolated exactly.

Explain the distinction between

1. an interpolating coefficient vector,
2. the minimum-Euclidean-norm interpolating solution, and
3. a substantively identifiable scientific parameter.

Relate your answer to the null space of $X$ and the Moore–Penrose
pseudoinverse.
$p023$,
  'extended_response',5,'evaluate',28,18,'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'doctoral','model_critique','extended_written',5,
  'Research-level judgement question connecting least-squares geometry, overparameterised linear models and scientific identifiability.',
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1 from public.academic_questions
  where slug='mat-qbv4-least-squares-023'
);

insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,v.hint_text,v.hint_level,v.sort_order
from public.academic_questions q
cross join (
  values
    ('Describe the affine family of interpolating solutions generated by the null space of X.',1,10),
    ('Then distinguish the minimum-norm mathematical selection rule from scientific identification of individual parameters.',2,20)
) as v(hint_text,hint_level,sort_order)
where q.slug='mat-qbv4-least-squares-023'
on conflict (question_id,sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $fa023$
The pseudoinverse selects the minimum-Euclidean-norm member of the
least-squares/interpolating solution set, but that convention does not
create scientific identifiability of otherwise non-identified
coefficient coordinates.
$fa023$,
  $sol023$
Suppose

$$
X\beta_0=y.
$$

If the null space of $X$ is non-trivial and

$$
a\in\operatorname{null}(X),
$$

then

$$
X(\beta_0+a)
=
X\beta_0+Xa
=
y.
$$

Therefore there are generally infinitely many interpolating coefficient
vectors.

The Moore–Penrose solution

$$
\beta^+
=
X^+y
$$

selects a unique representative. Among all least-squares solutions, it
has minimum Euclidean coefficient norm:

$$
\|\beta^+\|_2
=
\min_{\beta:\,\beta\text{ solves LS}}
\|\beta\|_2.
$$

If exact interpolation is possible, this is also the minimum-norm
interpolating solution.

That selection is mathematically well defined, but it does not imply
that each coordinate is substantively identifiable. Scientific
identification depends on the design, parameterisation, assumptions,
data-generating process and estimand.

Thus one must distinguish:

- exact training fit;
- a mathematical rule for choosing one solution;
- and identification of scientifically meaningful parameters.
$sol023$,
  '18 marks: interpolating family/null space 5; pseudoinverse 4; minimum-norm property 3; scientific-identification distinction 4; synthesis 2.',
  'Common errors include equating interpolation with identification, assuming the minimum-norm vector is the true coefficient vector, and treating the pseudoinverse as evidence that overparameterisation is scientifically harmless.'
from public.academic_questions q
where q.slug='mat-qbv4-least-squares-023'
on conflict (question_id) do nothing;


-- ============================================================
-- 024 · Research-level critique
-- ============================================================

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  research_notes,authoring_standard
)
select
  'mat-qbv4-least-squares-024',
  'Research critique: what least squares does and does not guarantee',
  $p024$
A paper states:

> We used ordinary least squares, which finds the best-fitting model and
> therefore produces unbiased, stable and interpretable coefficients.

Critique this statement at research-methods level.

Your answer must separately address

- optimisation,
- statistical target,
- coefficient identification,
- numerical conditioning,
- sampling properties,
- and scientific interpretation.

For each claim, state what follows from the least-squares criterion alone
and what requires additional assumptions.
$p024$,
  'extended_response',5,'evaluate',35,22,'draft',
  'MAT Question Bank v4 — independently authored university-standard Least Squares assessment; draft pending human academic review.',
  'research','model_critique','extended_written',5,
  'Research-level synthesis question separating optimisation, identification, computation, sampling theory and scientific interpretation.',
  'MAT Question Bank v4 · concept-specific university assessment standard'
where not exists (
  select 1 from public.academic_questions
  where slug='mat-qbv4-least-squares-024'
);

insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,v.hint_text,v.hint_level,v.sort_order
from public.academic_questions q
cross join (
  values
    ('Break the quoted statement into separate mathematical, numerical, statistical and scientific claims.',1,10),
    ('For every claimed property, ask whether it follows from minimising squared residuals or whether it needs additional assumptions, rank conditions, diagnostics or design arguments.',2,20)
) as v(hint_text,hint_level,sort_order)
where q.slug='mat-qbv4-least-squares-024'
on conflict (question_id,sort_order) do nothing;

insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $fa024$
Least squares guarantees minimisation of the chosen in-sample
squared-error criterion over the specified model class. Unbiasedness,
stability, identifiability, inferential validity and scientific
interpretability require additional conditions.
$fa024$,
  $sol024$
The statement combines several distinct issues.

### 1. Optimisation

Ordinary least squares guarantees that the fitted coefficients minimise

$$
\sum_i (y_i-x_i^\top\beta)^2
$$

over the specified linear model class, subject to any relevant
rank/solution conditions.

This is the central guarantee supplied by the least-squares criterion.

### 2. Statistical target

If the conditional mean is not exactly linear, least squares can still
target the best linear $L^2$ approximation. Thus "best fitting" does not
mean the linear model is literally the true conditional mean.

### 3. Identification

If the design is rank deficient, individual coefficient vectors may not
be unique even though fitted values are unique. Scientific
identifiability requires more than minimising squared residuals.

### 4. Numerical conditioning

Near linear dependence can make coefficient coordinates highly sensitive
to small perturbations. QR or SVD can improve numerical computation, but
a stable algorithm does not itself make a weakly identified scientific
parameter well identified.

### 5. Sampling properties

Unbiasedness, consistency, variance formulas, exact finite-sample
distributions and asymptotic inference require stochastic assumptions
that are separate from the optimisation criterion.

Least squares by itself does not establish those properties.

### 6. Scientific interpretation

A regression coefficient is not automatically causal or scientifically
meaningful. Interpretation depends on the estimand, variable coding,
functional form, adjustment set, study design and identification
assumptions.

Therefore the statement is valid only in the narrow sense that OLS finds
a minimum of the specified squared-error objective. The stronger claims
do not follow automatically.
$sol024$,
  '22 marks: optimisation 3; statistical target 3; identification 4; numerical conditioning 3; sampling properties 4; scientific interpretation 3; synthesis 2.',
  'Common errors include treating all limitations as the same assumption failure, claiming least squares is invalid whenever classical inference assumptions fail, and equating numerical instability with statistical bias.'
from public.academic_questions q
where q.slug='mat-qbv4-least-squares-024'
on conflict (question_id) do nothing;


-- ============================================================
-- PRIMARY CONCEPT MAPPINGS · 021–024
-- ============================================================

insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select q.id,c.id,true,0
from public.academic_questions q
join public.academic_concepts c
  on c.slug='least-squares'
where q.slug in (
  'mat-qbv4-least-squares-021',
  'mat-qbv4-least-squares-022',
  'mat-qbv4-least-squares-023',
  'mat-qbv4-least-squares-024'
)
on conflict do nothing;


-- ============================================================
-- LEARNING OBJECTIVE MAPPINGS · 021–024
-- ============================================================

with desired(question_slug,objective_type) as (
  values
    ('mat-qbv4-least-squares-021','analyse'),
    ('mat-qbv4-least-squares-022','analyse'),
    ('mat-qbv4-least-squares-023','evaluate'),
    ('mat-qbv4-least-squares-024','evaluate')
)
insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,chosen.id
from desired d
join public.academic_questions q
  on q.slug=d.question_slug
join public.academic_concepts c
  on c.slug='least-squares'
join lateral (
  select o.id
  from public.academic_learning_objectives o
  where o.concept_id=c.id
  order by
    case when o.objective_type=d.objective_type then 0 else 1 end,
    o.sort_order,
    o.id
  limit 1
) chosen on true
on conflict do nothing;
-- ============================================================
-- LEAST SQUARES v4 · FINAL DATABASE-SIDE QUALITY GUARD
-- ============================================================

do $least_squares_v4_qa$
declare
  v_questions integer;
  v_concepts integer;
  v_objectives integer;
  v_hints integer;
  v_solutions integer;
  v_options integer;
  v_non_draft integer;
  v_unclassified integer;
  v_quality_errors integer;
begin

  select count(*)
  into v_questions
  from public.academic_questions q
  where q.slug between
    'mat-qbv4-least-squares-001'
    and
    'mat-qbv4-least-squares-024';

  if v_questions <> 24 then
    raise exception
      'Least Squares v4 QA: expected 24 questions, found %.',
      v_questions;
  end if;


  select count(distinct qc.question_id)
  into v_concepts
  from public.academic_question_concepts qc
  join public.academic_questions q
    on q.id = qc.question_id
  join public.academic_concepts c
    on c.id = qc.concept_id
  where q.slug between
      'mat-qbv4-least-squares-001'
      and
      'mat-qbv4-least-squares-024'
    and qc.is_primary = true
    and c.slug = 'least-squares';

  if v_concepts <> 24 then
    raise exception
      'Least Squares v4 QA: expected 24 primary least-squares mappings, found %.',
      v_concepts;
  end if;


  select count(distinct qo.question_id)
  into v_objectives
  from public.academic_question_objectives qo
  join public.academic_questions q
    on q.id = qo.question_id
  where q.slug between
    'mat-qbv4-least-squares-001'
    and
    'mat-qbv4-least-squares-024';

  if v_objectives <> 24 then
    raise exception
      'Least Squares v4 QA: expected objective mapping for all 24 questions, found %.',
      v_objectives;
  end if;


  select count(*)
  into v_hints
  from public.academic_question_hints h
  join public.academic_questions q
    on q.id = h.question_id
  where q.slug between
    'mat-qbv4-least-squares-001'
    and
    'mat-qbv4-least-squares-024';

  if v_hints <> 48 then
    raise exception
      'Least Squares v4 QA: expected 48 parent hints, found %.',
      v_hints;
  end if;


  select count(*)
  into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q
    on q.id = s.question_id
  where q.slug between
    'mat-qbv4-least-squares-001'
    and
    'mat-qbv4-least-squares-024';

  if v_solutions <> 24 then
    raise exception
      'Least Squares v4 QA: expected 24 canonical solutions, found %.',
      v_solutions;
  end if;


  select count(*)
  into v_options
  from public.academic_question_options o
  join public.academic_questions q
    on q.id = o.question_id
  where q.slug = 'mat-qbv4-least-squares-001';

  if v_options <> 4 then
    raise exception
      'Least Squares v4 QA: expected 4 options for question 001, found %.',
      v_options;
  end if;


  select count(*)
  into v_non_draft
  from public.academic_questions q
  where q.slug between
      'mat-qbv4-least-squares-001'
      and
      'mat-qbv4-least-squares-024'
    and q.lifecycle_status <> 'draft';

  if v_non_draft <> 0 then
    raise exception
      'Least Squares v4 QA: all new questions must remain draft; found % non-draft.',
      v_non_draft;
  end if;


  select count(*)
  into v_unclassified
  from public.academic_questions q
  where q.slug between
      'mat-qbv4-least-squares-001'
      and
      'mat-qbv4-least-squares-024'
    and q.academic_level = 'unclassified';

  if v_unclassified <> 0 then
    raise exception
      'Least Squares v4 QA: explicit academic levels required; found % unclassified.',
      v_unclassified;
  end if;


  select count(*)
  into v_quality_errors
  from public.academic_questions q
  cross join lateral (
    select
      public.mat_academic_question_quality_report(q.id)
      as report
  ) quality
  where q.slug between
      'mat-qbv4-least-squares-001'
      and
      'mat-qbv4-least-squares-024'
    and coalesce(
      (quality.report ->> 'error_count')::integer,
      1
    ) > 0;

  if v_quality_errors <> 0 then
    raise exception
      'Least Squares v4 QA: % question(s) have blocking quality-gate errors.',
      v_quality_errors;
  end if;

end
$least_squares_v4_qa$;

commit;
