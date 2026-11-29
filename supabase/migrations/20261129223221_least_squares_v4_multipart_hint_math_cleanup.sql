-- MAT Least Squares v4 multipart hint math cleanup
-- Purpose:
--   1. Standardise all 42 multipart hints for Least Squares v4.
--   2. Use explicit Markdown/LaTeX math delimiters so AcademicMarkdown + KaTeX can render notation.
--   3. Correct minor wording/spacing issues without changing assessment intent.
--
-- Scope:
--   mat-qbv4-least-squares-025 through mat-qbv4-least-squares-029 only.

do $$
declare
  v_count integer;
begin
  select count(*)
  into v_count
  from public.academic_question_part_hints h
  join public.academic_question_parts p
    on p.id = h.part_id
  join public.academic_questions q
    on q.id = p.question_id
  where q.slug between
    'mat-qbv4-least-squares-025'
    and 'mat-qbv4-least-squares-029';

  if v_count <> 42 then
    raise exception
      'Least Squares multipart hint cleanup expected 42 rows, found %',
      v_count;
  end if;
end
$$;

with hint_updates (
  slug,
  part_key,
  hint_level,
  hint_text
) as (
  values
    -- 025 · Numerical stability of least-squares computation
    (
      'mat-qbv4-least-squares-025',
      'a',
      1,
      $hint$For the matrix 2-norm, use $\kappa_2(X)=\sigma_{\max}(X)/\sigma_{\min}(X)$.$hint$
    ),
    (
      'mat-qbv4-least-squares-025',
      'a',
      2,
      $hint$For the normal equations, use $\kappa_2(X^\top X)=\kappa_2(X)^2$ when $X$ has full column rank.$hint$
    ),
    (
      'mat-qbv4-least-squares-025',
      'b',
      1,
      $hint$Both approaches target the same least-squares optimisation problem; compare how they compute the solution.$hint$
    ),
    (
      'mat-qbv4-least-squares-025',
      'b',
      2,
      $hint$Forming $X^\top X$ squares the condition number, whereas a QR solver works with $X$ directly.$hint$
    ),
    (
      'mat-qbv4-least-squares-025',
      'c',
      1,
      $hint$Inspect the full singular-value spectrum $\sigma_1\ge\cdots\ge\sigma_p\ge0$, not merely whether an inverse can be formed.$hint$
    ),
    (
      'mat-qbv4-least-squares-025',
      'c',
      2,
      $hint$Numerical rank depends on a tolerance relative to matrix scale and machine precision; very small singular values may be treated as zero.$hint$
    ),
    (
      'mat-qbv4-least-squares-025',
      'd',
      1,
      $hint$Avoid both an explicit inverse and unnecessary formation of $X^\top X$.$hint$
    ),
    (
      'mat-qbv4-least-squares-025',
      'd',
      2,
      $hint$Prefer a dedicated least-squares routine based on QR or SVD that can report numerical rank or singular values.$hint$
    ),

    -- 026 · Rank deficiency, estimability and pseudoinverse solutions
    (
      'mat-qbv4-least-squares-026',
      'a',
      1,
      $hint$Use a non-zero vector $a\in\operatorname{null}(X)$, so $Xa=0$.$hint$
    ),
    (
      'mat-qbv4-least-squares-026',
      'a',
      2,
      $hint$Expand $X(\hat\beta+t a)$ and use $Xa=0$ to show why an entire family of coefficient vectors gives the same fitted values.$hint$
    ),
    (
      'mat-qbv4-least-squares-026',
      'b',
      1,
      $hint$Think of the fitted vector as the orthogonal projection of $y$ onto $\operatorname{col}(X)$.$hint$
    ),
    (
      'mat-qbv4-least-squares-026',
      'b',
      2,
      $hint$Although coefficient coordinates may be non-unique, orthogonal projection onto the fixed subspace $\operatorname{col}(X)$ is unique.$hint$
    ),
    (
      'mat-qbv4-least-squares-026',
      'c',
      1,
      $hint$An estimable contrast must be unchanged when any null-space vector is added to a least-squares solution.$hint$
    ),
    (
      'mat-qbv4-least-squares-026',
      'c',
      2,
      $hint$Require $c^\top a=0$ for every $a\in\operatorname{null}(X)$; equivalently, $c$ must lie in the row space of $X$.$hint$
    ),
    (
      'mat-qbv4-least-squares-026',
      'd',
      1,
      $hint$The Moore–Penrose pseudoinverse selects the minimum-Euclidean-norm solution $\hat\beta=X^+y$ from the least-squares solution set.$hint$
    ),
    (
      'mat-qbv4-least-squares-026',
      'd',
      2,
      $hint$A unique numerical representative produced by $X^+$ is not the same as scientific identification of every coefficient.$hint$
    ),

    -- 027 · Weighted least squares geometry, estimation and misuse
    (
      'mat-qbv4-least-squares-027',
      'a',
      1,
      $hint$Factor the positive-definite weight matrix as $W=C^\top C$.$hint$
    ),
    (
      'mat-qbv4-least-squares-027',
      'a',
      2,
      $hint$Rewrite the weighted criterion as $\lVert Cy-CX\beta\rVert_2^2$ and recognise an ordinary least-squares problem in transformed variables.$hint$
    ),
    (
      'mat-qbv4-least-squares-027',
      'b',
      1,
      $hint$Differentiate $(y-X\beta)^\top W(y-X\beta)$ with respect to $\beta$.$hint$
    ),
    (
      'mat-qbv4-least-squares-027',
      'b',
      2,
      $hint$The weighted normal equations are $X^\top W X\,\hat\beta_{\mathrm{WLS}}=X^\top W y$.$hint$
    ),
    (
      'mat-qbv4-least-squares-027',
      'c',
      1,
      $hint$Interpret WLS/GLS as changing the geometry: distances are measured using a metric induced by $W$ rather than the ordinary Euclidean metric.$hint$
    ),
    (
      'mat-qbv4-least-squares-027',
      'c',
      2,
      $hint$Efficiency gains depend on how well the working weight or covariance structure represents the actual error covariance.$hint$
    ),
    (
      'mat-qbv4-least-squares-027',
      'd',
      1,
      $hint$Heteroskedasticity-robust standard errors can leave the OLS point estimate $\hat\beta_{\mathrm{OLS}}$ unchanged.$hint$
    ),
    (
      'mat-qbv4-least-squares-027',
      'd',
      2,
      $hint$WLS generally changes the coefficient estimator itself because it minimises a differently weighted residual sum of squares.$hint$
    ),

    -- 028 · Frisch–Waugh–Lovell theorem and partial regression
    (
      'mat-qbv4-least-squares-028',
      'a',
      1,
      $hint$Under full column rank for $X_1$, write $P_1=X_1(X_1^\top X_1)^{-1}X_1^\top$.$hint$
    ),
    (
      'mat-qbv4-least-squares-028',
      'a',
      2,
      $hint$Then define $M_1=I-P_1$ and use the symmetry and idempotence of the projection matrix $P_1$.$hint$
    ),
    (
      'mat-qbv4-least-squares-028',
      'b',
      1,
      $hint$Either start from the block normal equations or partial out $X_1$ from both $y$ and $X_2$.$hint$
    ),
    (
      'mat-qbv4-least-squares-028',
      'b',
      2,
      $hint$After residualising with $M_1$, the partial-regression coefficient is $\hat\beta_2=(X_2^\top M_1X_2)^{-1}X_2^\top M_1y$ when the inverse exists.$hint$
    ),
    (
      'mat-qbv4-least-squares-028',
      'c',
      1,
      $hint$The residual-maker $M_1$ removes components lying in $\operatorname{col}(X_1)$.$hint$
    ),
    (
      'mat-qbv4-least-squares-028',
      'c',
      2,
      $hint$FWL compares the residualised outcome $M_1y$ with the residualised target regressors $M_1X_2$ inside the orthogonal complement of $\operatorname{col}(X_1)$.$hint$
    ),
    (
      'mat-qbv4-least-squares-028',
      'd',
      1,
      $hint$The Frisch–Waugh–Lovell result is an algebraic identity about regression coefficients.$hint$
    ),
    (
      'mat-qbv4-least-squares-028',
      'd',
      2,
      $hint$A causal interpretation of $\hat\beta_2$ requires separate identification assumptions concerning study design, confounding and the adjustment set; FWL alone does not supply them.$hint$
    ),

    -- 029 · Simulation study of ill-conditioned least squares
    (
      'mat-qbv4-least-squares-029',
      'a',
      1,
      $hint$Construct one predictor as an increasingly close linear combination of another so that $\kappa_2(X)$ grows as the collinearity parameter approaches its limiting value.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'a',
      2,
      $hint$Hold $n$, the true coefficient vector $\beta$, and the error distribution fixed while varying only the parameter controlling collinearity.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'b',
      1,
      $hint$Feed every solver exactly the same simulated $X$ and $y$ within each Monte Carlo replicate.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'b',
      2,
      $hint$Record numerical rank, singular values and a condition-number diagnostic such as $\kappa_2(X)$ alongside each fitted result.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'c',
      1,
      $hint$Evaluate more than one layer of performance: coefficient error, prediction error, residual accuracy, solver disagreement and conditioning.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'c',
      2,
      $hint$Separate ordinary Monte Carlo variability across simulated data sets from disagreement caused by the numerical algorithms applied to the same data.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'd',
      1,
      $hint$Near-null singular directions can greatly amplify coefficient sensitivity and sampling variance.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'd',
      2,
      $hint$Predictions can remain comparatively stable even when coefficients vary sharply along nearly redundant directions of the design space.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'e',
      1,
      $hint$State explicitly what the simulation can demonstrate about numerical behaviour and what it cannot establish about scientific identification or external validity.$hint$
    ),
    (
      'mat-qbv4-least-squares-029',
      'e',
      2,
      $hint$Discuss finite-precision arithmetic, the chosen data-generating process (DGP), rank-tolerance rules, parameter ranges and generalisability.$hint$
    )
),
resolved as (
  select
    h.id as hint_id,
    u.hint_text
  from hint_updates u
  join public.academic_questions q
    on q.slug = u.slug
  join public.academic_question_parts p
    on p.question_id = q.id
   and p.part_key = u.part_key
  join public.academic_question_part_hints h
    on h.part_id = p.id
   and h.hint_level = u.hint_level
)
update public.academic_question_part_hints h
set hint_text = r.hint_text
from resolved r
where h.id = r.hint_id;

do $$
declare
  v_total integer;
  v_math integer;
  v_empty integer;
begin
  select
    count(*),
    count(*) filter (where h.hint_text like '%$%'),
    count(*) filter (where btrim(h.hint_text) = '')
  into
    v_total,
    v_math,
    v_empty
  from public.academic_question_part_hints h
  join public.academic_question_parts p
    on p.id = h.part_id
  join public.academic_questions q
    on q.id = p.question_id
  where q.slug between
    'mat-qbv4-least-squares-025'
    and 'mat-qbv4-least-squares-029';

  if v_total <> 42 then
    raise exception
      'Post-cleanup expected 42 Least Squares multipart hints, found %',
      v_total;
  end if;

  if v_empty <> 0 then
    raise exception
      'Post-cleanup found % empty Least Squares multipart hints',
      v_empty;
  end if;

  if v_math < 20 then
    raise exception
      'Post-cleanup expected at least 20 math-renderable multipart hints, found %',
      v_math;
  end if;
end
$$;
