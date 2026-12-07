-- ============================================================
-- MATH-UG-101 · Assessment 02
-- Problem Set 1: Functions, Limits & Continuity
--
-- Target: 10 questions · 60 marks · 150 minutes
-- Draft only.
-- ============================================================

begin;

-- ============================================================
-- 1. PRE-FLIGHT
-- ============================================================

do $preflight$
declare
  v_assessment_id uuid;
  v_existing_mappings integer;
  v_existing_questions integer;
begin

  select a.id
  into v_assessment_id
  from public.academic_course_assessments a
  join public.academic_courses c
    on c.id=a.course_id
  where c.code='MATH-UG-101'
    and c.lifecycle_status='draft'
    and a.title='Problem Set 1: Functions, Limits & Continuity'
    and a.assessment_type='problem_set'
    and a.marks=60
    and a.estimated_minutes=150
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception
      'MATH-UG-101 Assessment 02 container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception
      'Assessment 02 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-ps1-q%';

  if v_existing_questions<>0 then
    raise exception
      'Assessment 02 question namespace is not empty. Existing questions=%',
      v_existing_questions;
  end if;

end;
$preflight$;


-- ============================================================
-- 2. QUESTIONS
-- ============================================================

insert into public.academic_questions
(
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,review_notes,
  academic_level,assessment_mode,response_mode,rigor_level,
  version_number,research_notes,authoring_standard
)
values

(
'math-ug-101-assessment-ps1-q01',
'Domain, range and inverse of a restricted quadratic',
$q01$
Let

$$
f(x)=x^2-4x+1,
\qquad x\ge2.
$$

(a) Rewrite $f$ in completed-square form.

(b) Determine the range of $f$ on the stated domain.

(c) Show that the restriction $x\ge2$ makes $f$ one-to-one.

(d) Find $f^{-1}(y)$ and state the domain of the inverse.
$q01$,
'extended_response',3,'analyse',12,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review domain restriction, inverse notation, proof of injectivity, marks and accessibility.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q02',
'Composition and admissible inputs',
$q02$
Define

$$
f(x)=\frac{1}{x-1},
\qquad
g(x)=\sqrt{4-x}.
$$

(a) Find $(f\circ g)(x)$.

(b) Determine its real domain.

(c) Find $(g\circ f)(x)$.

(d) Determine its real domain.

Explain why the two domains are not obtained merely by intersecting the original domains of $f$ and $g$.
$q02$,
'extended_response',3,'analyse',12,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review composition-domain reasoning and exclusion conditions before approval.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q03',
'Algebraic limit with cancellation and rationalisation',
$q03$
Evaluate both limits, showing all algebraic steps.

$$
\text{(a)}\quad
\lim_{x\to3}
\frac{x^2-9}{x-3},
$$

and

$$
\text{(b)}\quad
\lim_{x\to0}
\frac{\sqrt{1+x}-1}{x}.
$$

For each part, explain why the algebraic transformation used does not change the limiting value even though the original displayed expression is undefined at the limiting point.
$q03$,
'calculation',3,'analyse',12,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review removable-singularity reasoning, rationalisation and distinction between value and limit.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q04',
'Squeeze theorem for a rapidly oscillating function',
$q04$
Prove that

$$
\lim_{x\to0}x^2\sin\!\left(\frac1x\right)=0.
$$

Your argument must:

1. state an appropriate inequality involving $\sin(1/x)$;
2. obtain lower and upper bounds for the function;
3. explicitly invoke the theorem that completes the argument.

Explain why the fact that $\sin(1/x)$ itself has no limit as $x\to0$ does not prevent the product from having a limit.
$q04$,
'extended_response',4,'analyse',14,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review squeeze-theorem hypotheses and treatment of oscillation before approval.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q05',
'One-sided limits and discontinuity classification',
$q05$
Consider

$$
f(x)=
\begin{cases}
x+2, & x<1,\\
4, & x=1,\\
3-x, & x>1.
\end{cases}
$$

(a) Compute $\lim_{x\to1^-}f(x)$.

(b) Compute $\lim_{x\to1^+}f(x)$.

(c) Decide whether $\lim_{x\to1}f(x)$ exists.

(d) Decide whether $f$ is continuous at $x=1$.

(e) Classify the discontinuity and justify your terminology.
$q05$,
'interpretation',3,'analyse',14,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review one-sided limits, continuity language and discontinuity classification.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q06',
'Epsilon-delta proof for a linear function',
$q06$
Using the formal $\varepsilon$-$\delta$ definition of limit, prove that

$$
\lim_{x\to2}(3x-1)=5.
$$

Your proof must begin with an arbitrary $\varepsilon>0$, specify a suitable $\delta$ in terms of $\varepsilon$, and verify that

$$
0<|x-2|<\delta
$$

implies

$$
|(3x-1)-5|<\varepsilon.
$$

Do not appeal only to continuity rules.
$q06$,
'extended_response',4,'analyse',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review formal quantifier structure, delta choice and verification before approval.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q07',
'Continuity of a parameterised piecewise function',
$q07$
Let

$$
f(x)=
\begin{cases}
ax+b, & x<2,\\
5, & x=2,\\
x^2-1, & x>2.
\end{cases}
$$

Determine all pairs $(a,b)$ for which $f$ is continuous at $x=2$.

Explain why the continuity requirement gives one equation in two unknowns and describe the resulting family of solutions geometrically in the $(a,b)$-plane.
$q07$,
'extended_response',3,'analyse',14,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review parameter reasoning, one-sided continuity and geometric interpretation.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q08',
'Intermediate Value Theorem and existence without solving',
$q08$
Let

$$
p(x)=x^5+x-1.
$$

(a) Show that $p$ has at least one zero in the interval $(0,1)$.

(b) State precisely which theorem justifies your conclusion and verify its hypotheses.

(c) Explain why this theorem proves existence but does not by itself give the numerical value of the zero.

(d) Determine whether the argument would still be valid if $p$ were replaced by an arbitrary function with the same endpoint values but no continuity assumption.
$q08$,
'extended_response',4,'evaluate',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review IVT statement, hypotheses, existence reasoning and theorem limitations.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q09',
'Extreme Value Theorem and the role of compactness',
$q09$
Consider

$$
f(x)=\frac{1}{x}
$$

on the interval $(0,1]$.

(a) Is $f$ continuous at every point of its domain?

(b) Does $f$ attain an absolute maximum on $(0,1]$?

(c) Explain why this does not contradict the Extreme Value Theorem.

(d) State a version of the Extreme Value Theorem with all essential hypotheses.

(e) Give the absolute minimum of $f$ on $(0,1]$, if one exists.
$q09$,
'extended_response',4,'evaluate',16,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review EVT hypotheses, closed/bounded interval logic and extrema terminology.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps1-q10',
'Counterexamples to plausible limit and continuity claims',
$q10$
For each statement below, determine whether it is true or false.

If true, give a justification. If false, give a concrete counterexample.

1. If $\lim_{x\to a}f(x)$ exists, then $f(a)$ must be defined.

2. If $f$ and $g$ are continuous at $a$, then $f+g$ is continuous at $a$.

3. If $f$ is bounded near $a$, then $\lim_{x\to a}f(x)$ exists.

4. If $f$ is continuous on $(0,1)$, then $f$ must attain a maximum on $(0,1)$.

5. If the left-hand and right-hand limits at $a$ both exist and are equal, then the two-sided limit exists.

Your counterexamples should be explicit functions, not only verbal descriptions.
$q10$,
'extended_response',5,'evaluate',20,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 1 item.',
'Review theorem logic, counterexample quality and precise use of hypotheses before approval.',
'intermediate_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
);

-- ============================================================
-- 3. PROGRESSIVE HINTS
-- ============================================================

with hints
(
  question_slug,
  hint_text,
  hint_level,
  sort_order
)
as
(
  values

  (
    'math-ug-101-assessment-ps1-q01',
    $h01a$Complete the square first. Write $x^2-4x+1$ in the form $(x-2)^2+c$.$h01a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q01',
    $h01b$On $x\ge2$, the quantity $x-2$ is non-negative, so solving $y=(x-2)^2-3$ requires the positive square-root branch.$h01b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q02',
    $h02a$For $f(g(x))$, first ensure that $g(x)$ exists and then ensure that its output is allowed as an input to $f$.$h02a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q02',
    $h02b$For $g(f(x))=\sqrt{4-\frac1{x-1}}$, solve both $x\ne1$ and $4-\frac1{x-1}\ge0$. Be careful when multiplying inequalities by $x-1$, whose sign is unknown.$h02b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q03',
    $h03a$Part (a) uses factorisation. Part (b) uses multiplication by the conjugate $\sqrt{1+x}+1$.$h03a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q03',
    $h03b$After rationalisation, the factor $x$ cancels only for $x\ne0$, which is sufficient for a limit as $x\to0$.$h03b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q04',
    $h04a$Start from $-1\le\sin(1/x)\le1$.$h04a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q04',
    $h04b$Because $x^2\ge0$, multiplication preserves the inequality and gives $-x^2\le x^2\sin(1/x)\le x^2$. Both bounding functions tend to zero.$h04b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q05',
    $h05a$Evaluate the expression used to the left of $1$ and the expression used to the right of $1$ separately.$h05a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q05',
    $h05b$If the one-sided limits differ, the two-sided limit does not exist regardless of the separately assigned value $f(1)$.$h05b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q06',
    $h06a$Simplify the target quantity: $|(3x-1)-5|=|3x-6|=3|x-2|$.$h06a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q06',
    $h06b$To force $3|x-2|<\varepsilon$, it is enough to choose $\delta=\varepsilon/3$.$h06b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q07',
    $h07a$The right-hand branch approaches $2^2-1=3$, while the stated value is $f(2)=5$. Check whether these can agree.$h07a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q07',
    $h07b$Continuity requires both one-sided limits to equal $f(2)$. If even one fixed branch gives the wrong limit, no choice of $a$ and $b$ can repair it.$h07b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q08',
    $h08a$Evaluate $p(0)$ and $p(1)$ and compare their signs.$h08a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q08',
    $h08b$Polynomials are continuous everywhere. Use the Intermediate Value Theorem with the value $0$ lying between $p(0)$ and $p(1)$.$h08b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q09',
    $h09a$Continuity alone is not enough for the Extreme Value Theorem: inspect whether the domain is a closed bounded interval.$h09a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q09',
    $h09b$As $x\to0^+$, $1/x$ becomes arbitrarily large. At $x=1$, the function equals $1$.$h09b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps1-q10',
    $h10a$For a false universal statement, a single explicit counterexample is sufficient.$h10a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps1-q10',
    $h10b$Useful counterexamples include a removable hole for statement 1, an oscillating bounded function such as $\sin(1/(x-a))$ for statement 3, and $f(x)=x$ on $(0,1)$ for statement 4.$h10b$,
    2,
    20
  )
)
insert into public.academic_question_hints
(
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  q.id,
  h.hint_text,
  h.hint_level,
  h.sort_order
from hints h
join public.academic_questions q
  on q.slug=h.question_slug;


-- ============================================================
-- 4. CANONICAL SOLUTIONS
-- ============================================================

with solutions
(
  question_slug,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
as
(
  values

  (
    'math-ug-101-assessment-ps1-q01',
    $fa01$Range $[-3,\infty)$; $f^{-1}(y)=2+\sqrt{y+3}$ for $y\ge-3$.$fa01$,
    $sol01$
Complete the square:

$$
f(x)=x^2-4x+1=(x-2)^2-3.
$$

Since $x\ge2$, we have $(x-2)^2\ge0$, so

$$
f(x)\ge-3.
$$

Hence the range is

$$
[-3,\infty).
$$

On $x\ge2$, the function is strictly increasing. Equivalently, if

$$
x_1,x_2\ge2
$$

and $x_1<x_2$, then

$$
(x_1-2)^2<(x_2-2)^2,
$$

so

$$
f(x_1)<f(x_2).
$$

Thus the restriction makes $f$ one-to-one.

Now let

$$
y=(x-2)^2-3.
$$

Then

$$
y+3=(x-2)^2.
$$

Because $x\ge2$,

$$
x-2=\sqrt{y+3}.
$$

Therefore

$$
f^{-1}(y)=2+\sqrt{y+3},
\qquad y\ge-3.
$$
$sol01$,
    $mark01$
5 marks:

- 1 mark: completed square $(x-2)^2-3$;
- 1 mark: correct range $[-3,\infty)$;
- 1 mark: valid argument that the restricted function is one-to-one;
- 1 mark: solves for the inverse using the positive branch;
- 1 mark: states the inverse domain $y\ge-3$.
$mark01$,
    $err01$
Using both square-root branches; giving the unrestricted quadratic as invertible; confusing the domain of $f$ with the domain of $f^{-1}$.
$err01$
  ),

  (
    'math-ug-101-assessment-ps1-q02',
    $fa02$(f\circ g)(x)=1/(\sqrt{4-x}-1)$ with domain $x\le4,\ x\ne3$; $(g\circ f)(x)=\sqrt{4-\frac1{x-1}}$ with domain $(-\infty,1)\cup[5/4,\infty)$.$fa02$,
    $sol02$
First,

$$
(f\circ g)(x)
=
f(\sqrt{4-x})
=
\frac{1}{\sqrt{4-x}-1}.
$$

We need

$$
4-x\ge0,
$$

so $x\le4$, and also

$$
\sqrt{4-x}\ne1.
$$

The excluded value satisfies

$$
4-x=1,
$$

so $x=3$.

Thus

$$
\operatorname{Dom}(f\circ g)
=
(-\infty,3)\cup(3,4].
$$

Next,

$$
(g\circ f)(x)
=
\sqrt{4-\frac1{x-1}}.
$$

We require $x\ne1$ and

$$
4-\frac1{x-1}\ge0.
$$

Rewrite:

$$
\frac{4x-5}{x-1}\ge0.
$$

Critical points are

$$
x=1
\qquad\text{and}\qquad
x=\frac54.
$$

A sign analysis gives

$$
(-\infty,1)\cup\left[\frac54,\infty\right).
$$

The domains cannot be obtained by simply intersecting the original domains because composition requires the output of the inner function to lie in the domain of the outer function.
$sol02$,
    $mark02$
5 marks:

- 1 mark: correct formula for $f\circ g$;
- 1 mark: correct domain for $f\circ g$;
- 1 mark: correct formula for $g\circ f$;
- 1 mark: correct sign analysis/domain for $g\circ f$;
- 1 mark: explains the inner-output/outer-domain principle.
$mark02$,
    $err02$
Intersecting original domains only; missing $x=3$ in $f\circ g$; multiplying an inequality by $x-1$ without considering its sign.
$err02$
  ),

  (
    'math-ug-101-assessment-ps1-q03',
    $fa03$Part (a): $6$. Part (b): $1/2$.$fa03$,
    $sol03$
For part (a),

$$
x^2-9=(x-3)(x+3).
$$

For $x\ne3$,

$$
\frac{x^2-9}{x-3}=x+3.
$$

Hence

$$
\lim_{x\to3}\frac{x^2-9}{x-3}
=
6.
$$

For part (b), rationalise:

$$
\frac{\sqrt{1+x}-1}{x}
\cdot
\frac{\sqrt{1+x}+1}{\sqrt{1+x}+1}
=
\frac{1+x-1}{x(\sqrt{1+x}+1)}.
$$

For $x\ne0$ this becomes

$$
\frac{1}{\sqrt{1+x}+1}.
$$

Therefore

$$
\lim_{x\to0}
\frac{\sqrt{1+x}-1}{x}
=
\frac12.
$$

In both cases, the simplification is valid on a punctured neighbourhood of the limiting point. A limit depends on nearby values, not on the value of the original expression exactly at the point.
$sol03$,
    $mark03$
5 marks:

- 1 mark: correct factorisation and limit $6$;
- 1 mark: correct conjugate multiplication;
- 1 mark: correct simplified form for part (b);
- 1 mark: correct limit $1/2$;
- 1 mark: explains punctured-neighbourhood reasoning.
$mark03$,
    $err03$
Treating $0/0$ as a numerical value; cancelling invalidly at the limiting point; using the conjugate incorrectly.
$err03$
  ),

  (
    'math-ug-101-assessment-ps1-q04',
    $fa04$\displaystyle \lim_{x\to0}x^2\sin(1/x)=0.$fa04$,
    $sol04$
For all $x\ne0$,

$$
-1\le\sin\left(\frac1x\right)\le1.
$$

Since $x^2\ge0$,

$$
-x^2
\le
x^2\sin\left(\frac1x\right)
\le
x^2.
$$

Now

$$
\lim_{x\to0}(-x^2)=0
$$

and

$$
\lim_{x\to0}x^2=0.
$$

Therefore, by the Squeeze Theorem,

$$
\lim_{x\to0}x^2\sin\left(\frac1x\right)=0.
$$

Although $\sin(1/x)$ oscillates indefinitely and has no limit as $x\to0$, its magnitude is bounded by $1$. Multiplication by $x^2$, which tends to zero, compresses the entire oscillation into an interval whose width tends to zero.
$sol04$,
    $mark04$
6 marks:

- 1 mark: states $-1\le\sin(1/x)\le1$;
- 1 mark: obtains the correct bounds after multiplication by $x^2$;
- 1 mark: evaluates the lower bound limit;
- 1 mark: evaluates the upper bound limit;
- 1 mark: explicitly invokes the Squeeze Theorem;
- 1 mark: explains why oscillation of the sine factor does not prevent convergence of the product.
$mark04$,
    $err04$
Claiming the sine factor tends to zero; multiplying inequalities incorrectly; invoking the theorem without identifying both bounding limits.
$err04$
  ),

  (
    'math-ug-101-assessment-ps1-q05',
    $fa05$Left-hand limit $=3$, right-hand limit $=2$; therefore the two-sided limit does not exist and the function has a jump discontinuity at $x=1$.$fa05$,
    $sol05$
For $x<1$,

$$
f(x)=x+2,
$$

so

$$
\lim_{x\to1^-}f(x)=3.
$$

For $x>1$,

$$
f(x)=3-x,
$$

so

$$
\lim_{x\to1^+}f(x)=2.
$$

Since

$$
3\ne2,
$$

the one-sided limits are unequal. Therefore

$$
\lim_{x\to1}f(x)
$$

does not exist.

The assigned value

$$
f(1)=4
$$

cannot repair the failure of the two-sided limit.

Hence $f$ is not continuous at $x=1$.

Because both one-sided limits exist as finite numbers but are different, this is a jump discontinuity.
$sol05$,
    $mark05$
6 marks:

- 1 mark: left-hand limit $3$;
- 1 mark: right-hand limit $2$;
- 1 mark: concludes the two-sided limit does not exist;
- 1 mark: correctly uses $f(1)=4$ in the continuity discussion;
- 1 mark: concludes discontinuity;
- 1 mark: correctly classifies it as a jump discontinuity.
$mark05$,
    $err05$
Using $f(1)$ as the limit; averaging the one-sided limits; calling the discontinuity removable.
$err05$
  ),

  (
    'math-ug-101-assessment-ps1-q06',
    $fa06$Choose $\delta=\varepsilon/3$.$fa06$,
    $sol06$
Let $\varepsilon>0$ be arbitrary.

Choose

$$
\delta=\frac{\varepsilon}{3}.
$$

Suppose

$$
0<|x-2|<\delta.
$$

Then

$$
|(3x-1)-5|
=
|3x-6|
=
3|x-2|.
$$

Since

$$
|x-2|<\delta,
$$

we have

$$
3|x-2|
<
3\delta
=
3\left(\frac{\varepsilon}{3}\right)
=
\varepsilon.
$$

Therefore

$$
|(3x-1)-5|<\varepsilon.
$$

Hence, by the formal definition of limit,

$$
\lim_{x\to2}(3x-1)=5.
$$
$sol06$,
    $mark06$
7 marks:

- 1 mark: begins with arbitrary $\varepsilon>0$;
- 1 mark: identifies $|(3x-1)-5|=3|x-2|$;
- 1 mark: chooses $\delta=\varepsilon/3$;
- 1 mark: assumes $0<|x-2|<\delta$;
- 1 mark: derives $3|x-2|<3\delta$;
- 1 mark: obtains the final bound $<\varepsilon$;
- 1 mark: concludes using the formal definition.
$mark06$,
    $err06$
Choosing $\delta=3\varepsilon$; proving only an informal continuity statement; reversing the dependence and defining $\varepsilon$ in terms of $\delta$.
$err06$
  ),

  (
    'math-ug-101-assessment-ps1-q07',
    $fa07$There are no pairs $(a,b)$ for which the function is continuous at $x=2$.$fa07$,
    $sol07$
For continuity at $x=2$, we need

$$
\lim_{x\to2^-}f(x)
=
f(2)
=
\lim_{x\to2^+}f(x).
$$

The right-hand branch is fixed:

$$
\lim_{x\to2^+}(x^2-1)
=
4-1
=
3.
$$

But

$$
f(2)=5.
$$

Therefore the necessary condition

$$
\lim_{x\to2^+}f(x)=f(2)
$$

already fails independently of $a$ and $b$.

Hence no pair $(a,b)$ can make $f$ continuous at $x=2$.

The apparent instruction to obtain a family in the $(a,b)$-plane is therefore a trap: a correct analysis shows that the solution set is empty.
$sol07$,
    $mark07$
6 marks:

- 1 mark: states the full continuity requirement;
- 1 mark: computes the right-hand limit as $3$;
- 1 mark: notes $f(2)=5$;
- 1 mark: identifies the contradiction;
- 1 mark: concludes no $(a,b)$ exist;
- 1 mark: explains that the solution set in the $(a,b)$-plane is empty.
$mark07$,
    $err07$
Solving only $2a+b=5$; ignoring the right-hand branch; claiming there is a line of solutions.
$err07$
  ),

  (
    'math-ug-101-assessment-ps1-q08',
    $fa08$At least one root exists in $(0,1)$ by the Intermediate Value Theorem.$fa08$,
    $sol08$
We have

$$
p(0)=-1
$$

and

$$
p(1)=1.
$$

Thus

$$
p(0)<0<p(1).
$$

Because

$$
p(x)=x^5+x-1
$$

is a polynomial, it is continuous on the closed interval $[0,1]$.

Therefore, by the Intermediate Value Theorem, there exists some

$$
c\in(0,1)
$$

such that

$$
p(c)=0.
$$

The theorem establishes existence because the continuous function must take every intermediate value between $p(0)$ and $p(1)$. It does not specify the numerical location of $c$.

If continuity were removed, the conclusion would not follow merely from opposite endpoint signs. A discontinuous function can jump from a negative value to a positive value without ever taking the value zero.
$sol08$,
    $mark08$
7 marks:

- 1 mark: computes $p(0)=-1$;
- 1 mark: computes $p(1)=1$;
- 1 mark: identifies the sign change;
- 1 mark: states continuity on $[0,1]$;
- 1 mark: correctly invokes the Intermediate Value Theorem;
- 1 mark: explains existence versus numerical localisation;
- 1 mark: explains why continuity is essential.
$mark08$,
    $err08$
Using only the sign change without continuity; claiming the theorem gives the root explicitly; confusing IVT with a derivative-based theorem.
$err08$
  ),

  (
    'math-ug-101-assessment-ps1-q09',
    $fa09$The function is continuous on $(0,1]$, has no absolute maximum, and has absolute minimum $1$ at $x=1$. This does not contradict EVT because $(0,1]$ is not closed.$fa09$,
    $sol09$
The function

$$
f(x)=\frac1x
$$

is continuous at every point of $(0,1]$.

However, as

$$
x\to0^+,
$$

we have

$$
\frac1x\to+\infty.
$$

Therefore $f$ is unbounded above on $(0,1]$ and does not attain an absolute maximum.

This does not contradict the Extreme Value Theorem because the theorem requires continuity on a closed bounded interval, such as $[a,b]$. The domain $(0,1]$ is bounded but not closed.

A suitable statement of the theorem is:

If $f$ is continuous on a closed bounded interval $[a,b]$, then $f$ attains both an absolute maximum and an absolute minimum on $[a,b]$.

Finally, for $0<x\le1$,

$$
\frac1x\ge1,
$$

with equality at $x=1$. Therefore the absolute minimum is

$$
1.
$$
$sol09$,
    $mark09$
6 marks:

- 1 mark: identifies continuity on the stated domain;
- 1 mark: explains why no maximum exists;
- 1 mark: identifies the missing closed-interval hypothesis;
- 1 mark: states EVT with continuity plus closed bounded interval;
- 1 mark: identifies the minimum value $1$;
- 1 mark: identifies where the minimum is attained.
$mark09$,
    $err09$
Claiming continuity guarantees extrema on any interval; saying the domain is unbounded; confusing supremum with attained maximum.
$err09$
  ),

  (
    'math-ug-101-assessment-ps1-q10',
    $fa10$1 false; 2 true; 3 false; 4 false; 5 true.$fa10$,
    $sol10$
1. **False.** Define

$$
f(x)=x
$$

for $x\ne0$ and leave $f(0)$ undefined. Then

$$
\lim_{x\to0}f(x)=0
$$

exists even though $f(0)$ is not defined.

2. **True.** If $f$ and $g$ are continuous at $a$, then

$$
\lim_{x\to a}f(x)=f(a)
$$

and

$$
\lim_{x\to a}g(x)=g(a).
$$

By the sum law for limits,

$$
\lim_{x\to a}(f+g)(x)=f(a)+g(a)=(f+g)(a).
$$

Hence $f+g$ is continuous at $a$.

3. **False.** For example,

$$
f(x)=\sin\left(\frac1{x-a}\right)
$$

for $x\ne a$ is bounded between $-1$ and $1$ near $a$ but has no limit as $x\to a$.

4. **False.** Let

$$
f(x)=x
$$

on $(0,1)$. It is continuous, but it does not attain a maximum because values can approach $1$ without ever equalling $1$.

5. **True.** The equality of finite left-hand and right-hand limits is precisely the criterion for existence of the two-sided limit:

$$
\lim_{x\to a^-}f(x)
=
\lim_{x\to a^+}f(x)
=
L
$$

implies

$$
\lim_{x\to a}f(x)=L.
$$
$sol10$,
    $mark10$
7 marks:

- 1 mark: statement 1 correctly classified with valid counterexample;
- 1 mark: statement 2 correctly classified and justified;
- 2 marks: statement 3 correctly classified with explicit bounded non-convergent counterexample and explanation;
- 2 marks: statement 4 correctly classified with explicit continuous counterexample and explanation;
- 1 mark: statement 5 correctly classified and justified using the one-sided limit criterion.
$mark10$,
    $err10$
Giving verbal counterexamples without explicit functions; confusing boundedness with convergence; assuming continuity on an open interval guarantees extrema.
$err10$
  )
)
insert into public.academic_question_solutions
(
  question_id,
  final_answer,
  solution_text,
  marking_guidance,
  common_errors
)
select
  q.id,
  s.final_answer,
  s.solution_text,
  s.marking_guidance,
  s.common_errors
from solutions s
join public.academic_questions q
  on q.slug=s.question_slug;


-- ============================================================
-- 5. ASSESSMENT MAPPINGS
-- ============================================================

with mapping
(
  question_slug,
  section_label,
  required,
  marks_override,
  sort_order
)
as
(
  values
  ('math-ug-101-assessment-ps1-q01', 'A · Functions & inverses', true, 5::numeric, 10),
  ('math-ug-101-assessment-ps1-q02', 'A · Functions & inverses', true, 5::numeric, 20),

  ('math-ug-101-assessment-ps1-q03', 'B · Limits & algebraic technique', true, 5::numeric, 30),
  ('math-ug-101-assessment-ps1-q04', 'B · Limits & algebraic technique', true, 6::numeric, 40),
  ('math-ug-101-assessment-ps1-q05', 'B · Limits & algebraic technique', true, 6::numeric, 50),

  ('math-ug-101-assessment-ps1-q06', 'C · Formal limits & continuity', true, 7::numeric, 60),
  ('math-ug-101-assessment-ps1-q07', 'C · Formal limits & continuity', true, 6::numeric, 70),

  ('math-ug-101-assessment-ps1-q08', 'D · Theorems & existence', true, 7::numeric, 80),
  ('math-ug-101-assessment-ps1-q09', 'D · Theorems & existence', true, 6::numeric, 90),

  ('math-ug-101-assessment-ps1-q10', 'E · Counterexamples & theorem logic', true, 7::numeric, 100)
)
insert into public.academic_course_assessment_questions
(
  assessment_id,
  question_id,
  section_label,
  required,
  marks_override,
  sort_order
)
select
  a.id,
  q.id,
  m.section_label,
  m.required,
  m.marks_override,
  m.sort_order
from mapping m
join public.academic_questions q
  on q.slug=m.question_slug
cross join lateral
(
  select ca.id
  from public.academic_course_assessments ca
  join public.academic_courses c
    on c.id=ca.course_id
  where c.code='MATH-UG-101'
    and ca.title='Problem Set 1: Functions, Limits & Continuity'
    and ca.assessment_type='problem_set'
    and ca.lifecycle_status='draft'
  limit 1
) a;


-- ============================================================
-- 6. VERIFICATION
-- ============================================================

do $verify$
declare
  v_assessment_id uuid;
  v_questions integer;
  v_mappings integer;
  v_hints integer;
  v_solutions integer;
  v_marks numeric;
  v_minutes integer;
begin

  select ca.id
  into v_assessment_id
  from public.academic_course_assessments ca
  join public.academic_courses c
    on c.id=ca.course_id
  where c.code='MATH-UG-101'
    and ca.title='Problem Set 1: Functions, Limits & Continuity'
    and ca.assessment_type='problem_set';

  select count(*)
  into v_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-ps1-q%';

  select
    count(*),
    coalesce(sum(aq.marks_override),0)
  into
    v_mappings,
    v_marks
  from public.academic_course_assessment_questions aq
  where aq.assessment_id=v_assessment_id;

  select count(*)
  into v_hints
  from public.academic_question_hints h
  join public.academic_questions q
    on q.id=h.question_id
  where q.slug like 'math-ug-101-assessment-ps1-q%';

  select count(*)
  into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q
    on q.id=s.question_id
  where q.slug like 'math-ug-101-assessment-ps1-q%';

  select coalesce(sum(q.estimated_minutes),0)
  into v_minutes
  from public.academic_questions q
  where q.slug like 'math-ug-101-assessment-ps1-q%';

  if v_questions<>10 then
    raise exception
      'PS1 verification failed: expected 10 questions, found %.',
      v_questions;
  end if;

  if v_mappings<>10 then
    raise exception
      'PS1 verification failed: expected 10 mappings, found %.',
      v_mappings;
  end if;

  if v_hints<>20 then
    raise exception
      'PS1 verification failed: expected 20 hints, found %.',
      v_hints;
  end if;

  if v_solutions<>10 then
    raise exception
      'PS1 verification failed: expected 10 solutions, found %.',
      v_solutions;
  end if;

  if v_marks<>60 then
    raise exception
      'PS1 verification failed: expected 60 mapped marks, found %.',
      v_marks;
  end if;

  if v_minutes<>150 then
    raise exception
      'PS1 verification failed: expected 150 estimated minutes, found %.',
      v_minutes;
  end if;

end;
$verify$;

commit;
