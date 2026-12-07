-- ============================================================
-- MATH-UG-101 · Assessment 01
-- Calculus & Analysis Foundations Diagnostic
--
-- 10 original diagnostic questions
-- 35 marks total
-- 45 minutes total estimated time
-- 20 progressive hints
-- 10 canonical solutions with marking guidance
-- 10 assessment mappings
--
-- Coverage:
--   algebraic fluency
--   functions and domains
--   trigonometric reasoning
--   inequalities
--   limit intuition
--   continuity intuition
--   sequences
--   logical reasoning
--   proof and counterexample readiness
--
-- Draft only.
-- No review / approval / publication transition.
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
    on c.id = a.course_id
  where c.code = 'MATH-UG-101'
    and c.lifecycle_status = 'draft'
    and a.title = 'Calculus & Analysis Foundations Diagnostic'
    and a.assessment_type = 'diagnostic'
    and a.marks = 35
    and a.estimated_minutes = 45
    and a.lifecycle_status = 'draft';

  if v_assessment_id is null then
    raise exception
      'MATH-UG-101 Assessment 01 diagnostic container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id = v_assessment_id;

  if v_existing_mappings <> 0 then
    raise exception
      'MATH-UG-101 Assessment 01 must be empty before installation. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-diag-q%';

  if v_existing_questions <> 0 then
    raise exception
      'MATH-UG-101 diagnostic question namespace is not empty. Existing questions=%',
      v_existing_questions;
  end if;

end;
$preflight$;


-- ============================================================
-- 2. QUESTIONS
-- ============================================================

insert into public.academic_questions
(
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
  review_notes,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  version_number,
  research_notes,
  authoring_standard
)
values

-- ------------------------------------------------------------
-- Q01 · 3 marks · 4 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q01',
  'Algebraic simplification and excluded values',
  $q01$
For

$$
f(x)=\frac{x^2-9}{x-3},
$$

(a) simplify the expression wherever this is algebraically valid;

(b) state the domain of the original function;

(c) explain why the simplified expression does **not** make the original function defined at every real number.
$q01$,
  'short_answer',
  2,
  'apply',
  4,
  3,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review algebraic accuracy, domain language, mark allocation, notation and accessibility before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  2,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q02 · 3 marks · 4 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q02',
  'Function composition and domain reasoning',
  $q02$
Let

$$
f(x)=\sqrt{x+1},
\qquad
g(x)=x^2-4.
$$

Find $(f\circ g)(x)$ and determine its real domain.

Give the domain as an inequality or union of intervals.
$q02$,
  'calculation',
  2,
  'apply',
  4,
  3,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review function-composition notation, domain derivation and marking guidance before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  2,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q03 · 3 marks · 4 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q03',
  'Exact trigonometric reasoning',
  $q03$
Suppose

$$
0<\theta<\frac{\pi}{2}
$$

and

$$
\sin\theta=\frac35.
$$

Without using a calculator, determine

$$
\cos\theta
\qquad\text{and}\qquad
\tan\theta.
$$

Briefly justify the signs of your answers.
$q03$,
  'calculation',
  2,
  'apply',
  4,
  3,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review exact trigonometric reasoning and quadrant interpretation before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  2,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q04 · 4 marks · 5 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q04',
  'Removing an indeterminate form',
  $q04$
Evaluate

$$
\lim_{x\to2}
\frac{x^2-4}{x-2}.
$$

Your answer must:

1. identify why direct substitution into the displayed quotient is not sufficient;
2. perform an algebraic simplification valid for $x\ne2$;
3. use that simplification to obtain the limit.
$q04$,
  'calculation',
  2,
  'analyse',
  5,
  4,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review limit language and distinction between function value and nearby behaviour before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  3,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q05 · 3 marks · 4 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q05',
  'Continuity parameter at a junction',
  $q05$
Consider

$$
f(x)=
\begin{cases}
2x+k, & x<1,\\
5, & x=1,\\
x+4, & x>1.
\end{cases}
$$

Determine the value of $k$ for which $f$ is continuous at $x=1$.

Explain which one-sided values must agree.
$q05$,
  'calculation',
  3,
  'analyse',
  4,
  3,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review continuity prerequisites and clarity of one-sided reasoning before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  3,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q06 · 4 marks · 5 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q06',
  'Solving an absolute-value inequality',
  $q06$
Solve the inequality

$$
|2x-3|<5.
$$

Express the solution as an interval and show the intermediate compound inequality.
$q06$,
  'calculation',
  2,
  'apply',
  5,
  4,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review inequality manipulation and interval notation before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  2,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q07 · 4 marks · 5 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q07',
  'Sequence behaviour from a formula',
  $q07$
Consider the sequence

$$
a_n=\frac{3n+1}{n+2}.
$$

(a) Calculate $a_1$, $a_2$ and $a_{10}$.

(b) State the value you expect $a_n$ to approach as $n$ becomes large.

(c) Give a brief algebraic reason for your prediction.
$q07$,
  'interpretation',
  2,
  'analyse',
  5,
  4,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review sequence intuition and prerequisite-level asymptotic reasoning before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  2,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q08 · 4 marks · 5 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q08',
  'Testing a universal mathematical claim',
  $q08$
A student claims:

> For every real number $x$, if $x^2>4$, then $x>2$.

Determine whether the statement is true or false.

If it is false, give a counterexample and state a corrected conclusion that follows from

$$
x^2>4.
$$
$q08$,
  'interpretation',
  3,
  'analyse',
  5,
  4,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review counterexample reasoning, logical precision and corrected implication before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  3,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q09 · 4 marks · 5 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q09',
  'Distinguishing examples from proofs',
  $q09$
Consider the claim

> The sum of two odd integers is even.

A learner checks

$$
3+5=8
$$

and

$$
7+11=18
$$

and concludes that the claim has been proved.

Explain why checking these examples is not a proof of the universal statement.

Then give a short algebraic proof of the claim.
$q09$,
  'extended_response',
  3,
  'analyse',
  5,
  4,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review proof-readiness, quantifier reasoning and algebraic argument before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  3,
  1,
  null,
  'MAT MATH-UG-101 Assessment Standard v1'
),

-- ------------------------------------------------------------
-- Q10 · 3 marks · 4 min
-- ------------------------------------------------------------
(
  'math-ug-101-assessment-diag-q10',
  'Neighbourhood reasoning near a point',
  $q10$
Suppose

$$
|x-3|<0.1.
$$

(a) Give an interval containing all possible values of $x$.

(b) Hence find an interval containing all possible values of $2x+1$.

(c) Explain in one sentence what the quantity $|x-3|$ measures geometrically on the real line.
$q10$,
  'short_answer',
  2,
  'apply',
  4,
  3,
  'draft',
  'MAT MATH-UG-101 Assessment Architecture v1 · original canonical diagnostic item. Human academic review required before approval/publication.',
  'Draft diagnostic item. Review neighbourhood intuition and algebraic interval reasoning before approval.',
  'introductory_undergraduate',
  'single_item',
  'mixed',
  2,
  1,
  null,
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
    'math-ug-101-assessment-diag-q01',
    $h01a$Factor the numerator as a difference of squares.$h01a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q01',
    $h01b$The cancellation of $x-3$ is valid only when $x-3\ne0$.$h01b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q02',
    $h02a$Composition means substitute $g(x)$ into the input of $f$.$h02a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q02',
    $h02b$A real square root requires its radicand to be non-negative.$h02b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q03',
    $h03a$Use $\sin^2\theta+\cos^2\theta=1$.$h03a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q03',
    $h03b$Because $\theta$ lies in the first quadrant, both sine and cosine are positive.$h03b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q04',
    $h04a$Factor $x^2-4$ before substituting.$h04a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q04',
    $h04b$For $x\ne2$, the quotient equals $x+2$. A limit concerns values near $2$, not necessarily the value at $2$.$h04b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q05',
    $h05a$Continuity at $x=1$ requires the left-hand limit, right-hand limit and $f(1)$ to agree.$h05a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q05',
    $h05b$The right-hand expression already approaches $1+4=5$. Set the left-hand expression at the junction equal to $5$.$h05b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q06',
    $h06a$For $|A|<b$ with $b>0$, use $-b<A<b$.$h06a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q06',
    $h06b$Write $-5<2x-3<5$, then perform the same operation on all three parts.$h06b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q07',
    $h07a$Divide numerator and denominator by $n$ when considering large $n$.$h07a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q07',
    $h07b$Rewrite the ratio as $(3+1/n)/(1+2/n)$.$h07b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q08',
    $h08a$To disprove a universal statement, one valid counterexample is enough.$h08a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q08',
    $h08b$Try a negative number whose magnitude is greater than $2$.$h08b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q09',
    $h09a$Examples can support a conjecture, but a universal claim concerns every possible odd pair.$h09a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q09',
    $h09b$Represent arbitrary odd integers as $2m+1$ and $2n+1$.$h09b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-diag-q10',
    $h10a$Interpret $|x-3|<0.1$ as $-0.1<x-3<0.1$.$h10a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-diag-q10',
    $h10b$After finding the interval for $x$, multiply its endpoints by $2$ and add $1$.$h10b$,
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
  on q.slug = h.question_slug;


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
    'math-ug-101-assessment-diag-q01',
    $fa01$f(x)=x+3 for x\ne3; original domain is $\mathbb R\setminus\{3\}$.$fa01$,
    $sol01$
Factor:

$$
x^2-9=(x-3)(x+3).
$$

Hence, whenever $x\ne3$,

$$
\frac{x^2-9}{x-3}=x+3.
$$

However, the original denominator equals zero at $x=3$, so the original function is not defined there.

Thus the original domain is

$$
\mathbb R\setminus\{3\}.
$$

The simplified expression $x+3$ agrees with the original function everywhere in its domain but is defined at one additional point.
$sol01$,
    $mark01$
3 marks:

- 1 mark: correct factorisation and simplification to $x+3$;
- 1 mark: states $x\ne3$ / domain $\mathbb R\setminus\{3\}$;
- 1 mark: explains that algebraic cancellation does not restore the excluded input in the original quotient.
$mark01$,
    $err01$
Cancelling without recording $x\ne3$; stating the domain is all real numbers; confusing equality of expressions on a restricted domain with equality of functions having different domains.
$err01$
  ),

  (
    'math-ug-101-assessment-diag-q02',
    $fa02$(f\circ g)(x)=\sqrt{x^2-3}$ with domain $(-\infty,-\sqrt3]\cup[\sqrt3,\infty)$.$fa02$,
    $sol02$
Composition gives

$$
(f\circ g)(x)
=
f(g(x))
=
\sqrt{(x^2-4)+1}
=
\sqrt{x^2-3}.
$$

For a real-valued square root,

$$
x^2-3\ge0.
$$

Therefore

$$
x^2\ge3,
$$

so

$$
|x|\ge\sqrt3.
$$

Hence the real domain is

$$
(-\infty,-\sqrt3]\cup[\sqrt3,\infty).
$$
$sol02$,
    $mark02$
3 marks:

- 1 mark: correct composition $\sqrt{x^2-3}$;
- 1 mark: imposes $x^2-3\ge0$;
- 1 mark: correct final domain.
$mark02$,
    $err02$
Writing $f(g(x))=\sqrt{x^2-4}+1$; requiring $x^2-3>0$ rather than $\ge0$; keeping only the positive branch $x\ge\sqrt3$.
$err02$
  ),

  (
    'math-ug-101-assessment-diag-q03',
    $fa03$\cos\theta=4/5 and \tan\theta=3/4.$fa03$,
    $sol03$
Using

$$
\sin^2\theta+\cos^2\theta=1,
$$

we obtain

$$
\cos^2\theta
=
1-\frac{9}{25}
=
\frac{16}{25}.
$$

Because $0<\theta<\pi/2$, the angle lies in the first quadrant, so $\cos\theta>0$. Thus

$$
\cos\theta=\frac45.
$$

Then

$$
\tan\theta
=
\frac{\sin\theta}{\cos\theta}
=
\frac{3/5}{4/5}
=
\frac34.
$$
$sol03$,
    $mark03$
3 marks:

- 1 mark: correctly obtains $\cos^2\theta=16/25$;
- 1 mark: chooses the positive root using the quadrant;
- 1 mark: obtains $\tan\theta=3/4$.
$mark03$,
    $err03$
Writing $\cos\theta=\pm4/5$ without using the quadrant; using $\tan=\cos/\sin$; decimalising unnecessarily.
$err03$
  ),

  (
    'math-ug-101-assessment-diag-q04',
    $fa04$4.$fa04$,
    $sol04$
Direct substitution into the displayed quotient gives

$$
\frac{2^2-4}{2-2}
=
\frac00,
$$

which is indeterminate and therefore does not determine the limit.

Factor the numerator:

$$
x^2-4=(x-2)(x+2).
$$

For $x\ne2$,

$$
\frac{x^2-4}{x-2}=x+2.
$$

Hence

$$
\lim_{x\to2}\frac{x^2-4}{x-2}
=
\lim_{x\to2}(x+2)
=
4.
$$

The original quotient need not be defined at $x=2$ for this limit to exist.
$sol04$,
    $mark04$
4 marks:

- 1 mark: identifies $0/0$ as an indeterminate form rather than an answer;
- 1 mark: factors $x^2-4$ correctly;
- 1 mark: cancels with the condition $x\ne2$;
- 1 mark: obtains the limit $4$ with correct nearby-value reasoning.
$mark04$,
    $err04$
Calling $0/0$ equal to zero or one; cancelling without understanding the restriction; claiming that an undefined function value prevents a limit from existing.
$err04$
  ),

  (
    'math-ug-101-assessment-diag-q05',
    $fa05$k=3.$fa05$,
    $sol05$
Continuity at $x=1$ requires

$$
\lim_{x\to1^-}f(x)
=
f(1)
=
\lim_{x\to1^+}f(x).
$$

The right-hand limit is

$$
1+4=5,
$$

which already agrees with $f(1)=5$.

The left-hand limit is

$$
2(1)+k=2+k.
$$

Therefore

$$
2+k=5,
$$

so

$$
k=3.
$$
$sol05$,
    $mark05$
3 marks:

- 1 mark: states the continuity condition involving both one-sided limits and $f(1)$;
- 1 mark: obtains the equation $2+k=5$;
- 1 mark: obtains $k=3$.
$mark05$,
    $err05$
Matching only the two formulas without checking $f(1)$; substituting into the wrong branch; solving $2+k=1+4$ correctly but failing to explain continuity.
$err05$
  ),

  (
    'math-ug-101-assessment-diag-q06',
    $fa06$-1<x<4, i.e. $(-1,4)$.$fa06$,
    $sol06$
Because

$$
|2x-3|<5,
$$

we have

$$
-5<2x-3<5.
$$

Add $3$ throughout:

$$
-2<2x<8.
$$

Divide throughout by $2$:

$$
-1<x<4.
$$

Therefore the solution set is

$$
(-1,4).
$$
$sol06$,
    $mark06$
4 marks:

- 1 mark: converts the absolute-value inequality to $-5<2x-3<5$;
- 1 mark: obtains $-2<2x<8$;
- 1 mark: obtains $-1<x<4$;
- 1 mark: correct interval notation.
$mark06$,
    $err06$
Treating $|A|<5$ as only $A<5$; changing inequality direction when dividing by positive $2$; including endpoints despite the strict inequality.
$err06$
  ),

  (
    'math-ug-101-assessment-diag-q07',
    $fa07$a_1=4/3,\ a_2=7/4,\ a_{10}=31/12$, and $a_n\to3$.$fa07$,
    $sol07$
Substitution gives

$$
a_1=\frac{4}{3},
\qquad
a_2=\frac{7}{4},
\qquad
a_{10}=\frac{31}{12}.
$$

To inspect the large-$n$ behaviour, divide numerator and denominator by $n$:

$$
a_n
=
\frac{3+1/n}{1+2/n}.
$$

As $n$ becomes large, both $1/n$ and $2/n$ become small and approach zero. Therefore the ratio approaches

$$
\frac{3}{1}=3.
$$
$sol07$,
    $mark07$
4 marks:

- 1 mark: correct $a_1$ and $a_2$;
- 1 mark: correct $a_{10}$;
- 1 mark: predicts the limiting value $3$;
- 1 mark: gives a valid algebraic explanation using dominant terms or division by $n$.
$mark07$,
    $err07$
Adding rather than substituting the index; assuming the limit is the ratio of constants $1/2$; giving $3$ with no reasoning.
$err07$
  ),

  (
    'math-ug-101-assessment-diag-q08',
    $fa08$False; for example $x=-3$. The correct conclusion is $x>2$ or $x<-2$, equivalently $|x|>2$.$fa08$,
    $sol08$
The statement is false.

Take

$$
x=-3.
$$

Then

$$
x^2=9>4,
$$

but

$$
x=-3
$$

is not greater than $2$.

Thus $x=-3$ is a counterexample.

From

$$
x^2>4,
$$

the correct conclusion is

$$
|x|>2,
$$

equivalently

$$
x<-2
\quad\text{or}\quad
x>2.
$$
$sol08$,
    $mark08$
4 marks:

- 1 mark: correctly identifies the claim as false;
- 1 mark: supplies a valid counterexample;
- 1 mark: verifies why the counterexample satisfies the premise but not the conclusion;
- 1 mark: gives the corrected conclusion $|x|>2$ or equivalent.
$mark08$,
    $err08$
Using $x=0$ or another value that does not satisfy the premise; saying the statement is false without a counterexample; replacing the conclusion by only $x<-2$.
$err08$
  ),

  (
    'math-ug-101-assessment-diag-q09',
    $fa09$If odd integers are $2m+1$ and $2n+1$, their sum is $2(m+n+1)$, which is even.$fa09$,
    $sol09$
Checking a finite number of examples cannot establish a statement about **all** pairs of odd integers. The examples are consistent with the claim, but they do not cover every possible case.

Let two arbitrary odd integers be

$$
2m+1
\qquad\text{and}\qquad
2n+1,
$$

where $m,n\in\mathbb Z$.

Their sum is

$$
(2m+1)+(2n+1)
=
2m+2n+2
=
2(m+n+1).
$$

Because $m+n+1$ is an integer, the sum is twice an integer and is therefore even.

Since the two odd integers were arbitrary, the argument proves the universal statement.
$sol09$,
    $mark09$
4 marks:

- 1 mark: explains why finitely many examples do not prove a universal claim;
- 1 mark: represents arbitrary odd integers correctly;
- 1 mark: simplifies their sum to $2(m+n+1)$;
- 1 mark: concludes correctly using the definition of an even integer and arbitrariness.
$mark09$,
    $err09$
Treating several examples as a proof; using one symbol for both arbitrary odd integers in a way that proves only equal inputs; failing to state why $2(m+n+1)$ is even.
$err09$
  ),

  (
    'math-ug-101-assessment-diag-q10',
    $fa10$2.9<x<3.1 and $6.8<2x+1<7.2$; $|x-3|$ is the distance from $x$ to $3$.$fa10$,
    $sol10$
From

$$
|x-3|<0.1,
$$

we obtain

$$
-0.1<x-3<0.1.
$$

Adding $3$ gives

$$
2.9<x<3.1.
$$

Multiply throughout by $2$:

$$
5.8<2x<6.2.
$$

Then add $1$:

$$
6.8<2x+1<7.2.
$$

Geometrically, $|x-3|$ is the distance between $x$ and $3$ on the real number line.
$sol10$,
    $mark10$
3 marks:

- 1 mark: obtains $2.9<x<3.1$;
- 1 mark: obtains $6.8<2x+1<7.2$;
- 1 mark: interprets $|x-3|$ as distance from $x$ to $3$.
$mark10$,
    $err10$
Using a one-sided interval; forgetting to transform both endpoints; interpreting $|x-3|$ as the distance from $x$ to zero.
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
  on q.slug = s.question_slug;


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
  ('math-ug-101-assessment-diag-q01', 'A · Algebra & notation', true, 3::numeric, 10),
  ('math-ug-101-assessment-diag-q02', 'A · Algebra & notation', true, 3::numeric, 20),
  ('math-ug-101-assessment-diag-q03', 'A · Algebra & notation', true, 3::numeric, 30),

  ('math-ug-101-assessment-diag-q04', 'B · Limits & continuity intuition', true, 4::numeric, 40),
  ('math-ug-101-assessment-diag-q05', 'B · Limits & continuity intuition', true, 3::numeric, 50),

  ('math-ug-101-assessment-diag-q06', 'C · Quantitative reasoning', true, 4::numeric, 60),
  ('math-ug-101-assessment-diag-q07', 'C · Quantitative reasoning', true, 4::numeric, 70),

  ('math-ug-101-assessment-diag-q08', 'D · Proof readiness', true, 4::numeric, 80),
  ('math-ug-101-assessment-diag-q09', 'D · Proof readiness', true, 4::numeric, 90),
  ('math-ug-101-assessment-diag-q10', 'D · Proof readiness', true, 3::numeric, 100)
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
  on q.slug = m.question_slug
cross join lateral
(
  select ca.id
  from public.academic_course_assessments ca
  join public.academic_courses c
    on c.id = ca.course_id
  where c.code = 'MATH-UG-101'
    and ca.title = 'Calculus & Analysis Foundations Diagnostic'
    and ca.assessment_type = 'diagnostic'
    and ca.lifecycle_status = 'draft'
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
    on c.id = ca.course_id
  where c.code = 'MATH-UG-101'
    and ca.title = 'Calculus & Analysis Foundations Diagnostic'
    and ca.assessment_type = 'diagnostic';

  select count(*)
  into v_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-diag-q%';

  select
    count(*),
    coalesce(sum(aq.marks_override),0)
  into
    v_mappings,
    v_marks
  from public.academic_course_assessment_questions aq
  where aq.assessment_id = v_assessment_id;

  select count(*)
  into v_hints
  from public.academic_question_hints h
  join public.academic_questions q
    on q.id = h.question_id
  where q.slug like 'math-ug-101-assessment-diag-q%';

  select count(*)
  into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q
    on q.id = s.question_id
  where q.slug like 'math-ug-101-assessment-diag-q%';

  select coalesce(sum(q.estimated_minutes),0)
  into v_minutes
  from public.academic_questions q
  where q.slug like 'math-ug-101-assessment-diag-q%';

  if v_questions <> 10 then
    raise exception
      'Diagnostic verification failed: expected 10 questions, found %.',
      v_questions;
  end if;

  if v_mappings <> 10 then
    raise exception
      'Diagnostic verification failed: expected 10 assessment mappings, found %.',
      v_mappings;
  end if;

  if v_hints <> 20 then
    raise exception
      'Diagnostic verification failed: expected 20 hints, found %.',
      v_hints;
  end if;

  if v_solutions <> 10 then
    raise exception
      'Diagnostic verification failed: expected 10 solutions, found %.',
      v_solutions;
  end if;

  if v_marks <> 35 then
    raise exception
      'Diagnostic verification failed: expected 35 mapped marks, found %.',
      v_marks;
  end if;

  if v_minutes <> 45 then
    raise exception
      'Diagnostic verification failed: expected 45 estimated minutes, found %.',
      v_minutes;
  end if;

end;
$verify$;

commit;
