-- ============================================================
-- MATH-UG-101 · Assessment 04
-- Proof & Counterexample Portfolio
--
-- Target: 8 questions · 60 marks · 180 minutes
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
    and a.title='Proof & Counterexample Portfolio'
    and a.assessment_type='extended_project'
    and a.marks=60
    and a.estimated_minutes=180
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception
      'MATH-UG-101 Assessment 04 container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception
      'Assessment 04 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-proof-q%';

  if v_existing_questions<>0 then
    raise exception
      'Assessment 04 question namespace is not empty. Existing questions=%',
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
'math-ug-101-assessment-proof-q01',
'Direct proof from definitions',
$q01$
Prove directly that the sum of two rational numbers is rational.

Your proof must:

1. begin from the definition of a rational number;
2. introduce arbitrary rational numbers rather than numerical examples;
3. identify an explicit numerator and denominator for their sum;
4. justify why the denominator is non-zero.

Then explain why checking several numerical examples would not constitute a proof of the universal statement.
$q01$,
'extended_response',3,'analyse',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical proof portfolio item.',
'Review definition-driven proof structure, arbitrary-element reasoning and universal-claim language.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-proof-q02',
'Proof by contradiction: irrationality',
$q02$
Prove that

$$
\sqrt{2}
$$

is irrational.

Your proof must use contradiction and must clearly identify:

- the assumption being negated;
- the role of writing the fraction in lowest terms;
- why evenness of the numerator implies evenness of the denominator;
- the contradiction obtained at the end.
$q02$,
'extended_response',4,'analyse',24,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical proof portfolio item.',
'Review contradiction structure, parity reasoning and coprimality argument.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-proof-q03',
'Counterexamples to false continuity claims',
$q03$
For each statement below, determine whether it is true or false.

If false, give an explicit counterexample and explain precisely which part of the statement fails.

1. Every bounded function on $[0,1]$ is continuous.

2. Every continuous function on $(0,1)$ attains a maximum.

3. If $\lim_{x\to a}f(x)$ exists, then $f$ is continuous at $a$.

4. If $f$ is continuous at $a$, then $\lim_{x\to a}f(x)$ exists.

Your counterexamples must be actual functions with clearly specified domains.
$q03$,
'extended_response',4,'evaluate',22,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical proof portfolio item.',
'Review counterexample validity, continuity hypotheses and domain precision.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-proof-q04',
'Necessary versus sufficient derivative conditions',
$q04$
Analyse the following statements.

For each one, state whether it is true or false and justify your answer with either a proof or an explicit counterexample.

1. If $f'(a)=0$, then $f$ has a local extremum at $a$.

2. If $f$ has a local extremum at an interior point $a$ and is differentiable there, then $f'(a)=0$.

3. If $f''(a)>0$, then $f$ has a local minimum at $a$.

4. If $f''$ changes sign at $a$ and $f$ is continuous there, then $a$ is an inflection point.

Conclude by identifying which statements express necessary conditions and which express sufficient conditions.
$q04$,
'extended_response',5,'evaluate',24,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical proof portfolio item.',
'Review necessary/sufficient language, Fermat theorem and second-derivative logic.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-proof-q05',
'Repairing an invalid limit proof',
$q05$
A student writes:

> Since
>
> $$
> \frac{x^2-1}{x-1}=x+1,
> $$
>
> we may substitute $x=1$ into the original fraction and conclude that its value is $2$.

Critique this argument.

Then write a correct proof that

$$
\lim_{x\to1}\frac{x^2-1}{x-1}=2.
$$

Your response must clearly distinguish:

- equality of two expressions for $x\ne1$;
- the value of a function at $x=1$;
- the limiting behaviour as $x\to1$.
$q05$,
'extended_response',4,'analyse',20,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical proof portfolio item.',
'Review punctured-neighbourhood reasoning and distinction between function value and limit.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-proof-q06',
'Proving uniqueness of a root',
$q06$
Consider

$$
f(x)=x^3+x-1.
$$

Prove that $f$ has exactly one real root.

Your proof must contain two logically separate parts:

1. prove that at least one real root exists;
2. prove that there cannot be more than one real root.

You may use continuity, the Intermediate Value Theorem, derivative information, and monotonicity results established in the course.
$q06$,
'extended_response',4,'evaluate',24,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical proof portfolio item.',
'Review existence-versus-uniqueness structure, IVT and monotonicity proof.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-proof-q07',
'Sequence claim: proof and counterexample',
$q07$
Consider the following two claims.

**Claim A.** Every convergent sequence is bounded.

**Claim B.** Every bounded sequence converges.

For each claim:

1. determine whether it is true or false;
2. if true, give a proof;
3. if false, give an explicit counterexample and prove that your counterexample has the required properties.

Your proof of Claim A should use the definition of convergence rather than appealing only to an informal picture.
$q07$,
'extended_response',5,'evaluate',26,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical proof portfolio item.',
'Review sequence definitions, epsilon reasoning, boundedness and oscillatory counterexamples.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-proof-q08',
'Theorem hypotheses and counterexample synthesis',
$q08$
Choose **two** of the following three theorems:

- Intermediate Value Theorem;
- Extreme Value Theorem;
- Mean Value Theorem.

For each chosen theorem:

(a) state the theorem accurately, including all essential hypotheses;

(b) explain the role of each hypothesis;

(c) remove or weaken one essential hypothesis and construct an explicit counterexample showing that the theorem's conclusion can fail;

(d) explain why your counterexample does not contradict the correctly stated theorem.

Your answer should demonstrate theorem-level reasoning rather than only computational work.
$q08$,
'extended_response',5,'evaluate',22,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical proof portfolio item.',
'Review theorem statements, hypothesis sensitivity, counterexample design and explanatory depth.',
'advanced_undergraduate','single_item','mixed',5,1,null,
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
    'math-ug-101-assessment-proof-q01',
    $h01a$Write arbitrary rational numbers as $a/b$ and $c/d$ with integer numerators and non-zero integer denominators.$h01a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-proof-q01',
    $h01b$Their sum is $(ad+bc)/(bd)$. Explain why both numerator and denominator are integers and why $bd\ne0$.$h01b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-proof-q02',
    $h02a$Assume for contradiction that $\sqrt2=p/q$ where $p$ and $q$ are coprime integers and $q\ne0$.$h02a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-proof-q02',
    $h02b$Squaring gives $p^2=2q^2$. Show first that $p$ is even, then substitute $p=2k$ and show that $q$ must also be even.$h02b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-proof-q03',
    $h03a$A single explicit function is enough to disprove a universal statement. Try step functions, functions with removable holes, and simple functions on open intervals.$h03a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-proof-q03',
    $h03b$For statement 3, define a function with an existing limit at $a$ but assign a different value at $a$. For statement 2, consider $f(x)=x$ on $(0,1)$.$h03b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-proof-q04',
    $h04a$Use $f(x)=x^3$ to test whether $f'(a)=0$ is sufficient for an extremum.$h04a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-proof-q04',
    $h04b$For the claim involving $f''(a)>0$, remember that the usual second-derivative test also requires a critical point.$h04b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-proof-q05',
    $h05a$Factor $x^2-1=(x-1)(x+1)$. The cancellation is valid only when $x\ne1$.$h05a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-proof-q05',
    $h05b$Limits depend on values arbitrarily close to the point, not necessarily on the function value at the point itself.$h05b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-proof-q06',
    $h06a$For existence, compute $f(0)$ and $f(1)$ and use continuity.$h06a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-proof-q06',
    $h06b$For uniqueness, compute $f'(x)=3x^2+1$ and use its sign to prove strict monotonicity.$h06b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-proof-q07',
    $h07a$For a convergent sequence $(a_n)$, use $\varepsilon=1$ to control all sufficiently large terms.$h07a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-proof-q07',
    $h07b$Only finitely many terms remain outside the tail. Combine a bound for those finitely many terms with the tail bound. For Claim B, consider $a_n=(-1)^n$.$h07b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-proof-q08',
    $h08a$For each theorem, separate the hypotheses from the conclusion before constructing a counterexample.$h08a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-proof-q08',
    $h08b$Useful failures include: discontinuity for IVT, an open interval for EVT, and loss of continuity or differentiability for MVT.$h08b$,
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
    'math-ug-101-assessment-proof-q01',
    $fa01$The sum of two rational numbers is rational.$fa01$,
    $sol01$
Let

$$
r=\frac{a}{b},
\qquad
s=\frac{c}{d},
$$

where

$$
a,b,c,d\in\mathbb Z,
\qquad
b\ne0,
\qquad
d\ne0.
$$

Then

$$
r+s
=
\frac{a}{b}+\frac{c}{d}
=
\frac{ad+bc}{bd}.
$$

Since integers are closed under multiplication and addition,

$$
ad+bc\in\mathbb Z
$$

and

$$
bd\in\mathbb Z.
$$

Also, because

$$
b\ne0
\quad\text{and}\quad
d\ne0,
$$

we have

$$
bd\ne0.
$$

Thus $r+s$ has the form integer divided by non-zero integer, so

$$
r+s\in\mathbb Q.
$$

Therefore the sum of any two rational numbers is rational.

Checking finitely many numerical examples does not prove the universal statement because examples establish only those particular cases. A proof must cover arbitrary rational inputs.
$sol01$,
    $mark01$
7 marks:

- 1 mark: introduces arbitrary rationals using the definition;
- 1 mark: states integer numerator/denominator conditions;
- 1 mark: forms the common-denominator expression correctly;
- 1 mark: establishes integer numerator;
- 1 mark: establishes integer denominator;
- 1 mark: justifies denominator is non-zero;
- 1 mark: explains why examples do not establish a universal theorem.
$mark01$,
    $err01$
Using only numerical examples; failing to require non-zero denominators; assuming the result without explicitly showing the new numerator and denominator are integers.
$err01$
  ),

  (
    'math-ug-101-assessment-proof-q02',
    $fa02$\sqrt2 is irrational.$fa02$,
    $sol02$
Assume for contradiction that

$$
\sqrt2
$$

is rational.

Then we may write

$$
\sqrt2=\frac{p}{q},
$$

where

$$
p,q\in\mathbb Z,
\qquad
q\ne0,
$$

and the fraction is in lowest terms, so

$$
\gcd(p,q)=1.
$$

Squaring gives

$$
2=\frac{p^2}{q^2},
$$

hence

$$
p^2=2q^2.
$$

Therefore $p^2$ is even.

If $p$ were odd, then $p=2k+1$ for some integer $k$, and

$$
p^2
=
4k^2+4k+1,
$$

which is odd. Hence $p$ must be even.

Write

$$
p=2k.
$$

Then

$$
p^2=4k^2.
$$

Substitute into

$$
p^2=2q^2:
$$

$$
4k^2=2q^2.
$$

Therefore

$$
q^2=2k^2,
$$

so $q^2$ is even, and hence $q$ is even.

Thus both $p$ and $q$ are even, so they have a common factor of $2$.

This contradicts the assumption that $p/q$ was in lowest terms.

Therefore the assumption that $\sqrt2$ is rational is false, and so

$$
\sqrt2
$$

is irrational.
$sol02$,
    $mark02$
8 marks:

- 1 mark: assumes rationality for contradiction;
- 1 mark: writes $\sqrt2=p/q$ in lowest terms;
- 1 mark: obtains $p^2=2q^2$;
- 1 mark: correctly concludes $p$ is even;
- 1 mark: substitutes $p=2k$;
- 1 mark: correctly concludes $q$ is even;
- 1 mark: identifies the contradiction with coprimality;
- 1 mark: states the final conclusion.
$mark02$,
    $err02$
Omitting the lowest-terms assumption; claiming evenness of $p^2$ implies evenness of $p$ without justification; reaching both-even without explicitly identifying the contradiction.
$err02$
  ),

  (
    'math-ug-101-assessment-proof-q03',
    $fa03$Statements 1, 2 and 3 are false; statement 4 is true.$fa03$,
    $sol03$
1. **False.**

Consider

$$
f(x)=
\begin{cases}
0, & x<1/2,\\
1, & x\ge1/2,
\end{cases}
$$

on $[0,1]$.

The function is bounded, since

$$
0\le f(x)\le1,
$$

but it is discontinuous at

$$
x=\frac12.
$$

So boundedness does not imply continuity.

2. **False.**

Let

$$
f(x)=x
$$

on $(0,1)$.

The function is continuous on its domain, but it does not attain a maximum: its values approach $1$ but $1$ is not achieved.

3. **False.**

Define

$$
f(x)=
\begin{cases}
x, & x\ne0,\\
1, & x=0.
\end{cases}
$$

Then

$$
\lim_{x\to0}f(x)=0
$$

exists, but

$$
f(0)=1.
$$

Hence $f$ is not continuous at $0$.

4. **True.**

Continuity of $f$ at $a$ means, by definition,

$$
\lim_{x\to a}f(x)=f(a).
$$

Therefore the limit exists.
$sol03$,
    $mark03$
8 marks:

- 2 marks: valid counterexample and explanation for statement 1;
- 2 marks: valid counterexample and explanation for statement 2;
- 2 marks: valid counterexample and explanation for statement 3;
- 2 marks: correct justification for statement 4.
$mark03$,
    $err03$
Giving only verbal counterexamples; failing to specify domains; using a function that does not actually satisfy the hypotheses of the statement being tested.
$err03$
  ),

  (
    'math-ug-101-assessment-proof-q04',
    $fa04$1 false; 2 true under the stated hypotheses; 3 false as stated; 4 true under the stated continuity condition.$fa04$,
    $sol04$
1. **False.**

Take

$$
f(x)=x^3.
$$

Then

$$
f'(0)=0,
$$

but $x=0$ is neither a local maximum nor a local minimum.

Thus

$$
f'(a)=0
$$

is not sufficient for a local extremum.

2. **True.**

Suppose $f$ has a local extremum at an interior point $a$ and is differentiable at $a$.

By Fermat's Theorem,

$$
f'(a)=0.
$$

Thus, under differentiability, vanishing derivative is a necessary condition for an interior local extremum.

3. **False as stated.**

Consider

$$
f(x)=x^2+x.
$$

At $a=0$,

$$
f''(0)=2>0,
$$

but

$$
f'(0)=1\ne0.
$$

Therefore $x=0$ is not a local minimum.

The usual second derivative test requires a critical point, typically

$$
f'(a)=0,
$$

in addition to

$$
f''(a)>0.
$$

4. **True under the stated continuity condition.**

If $f$ is continuous at $a$ and the second derivative changes sign across $a$, then the graph changes concavity at $a$.

Hence $a$ is an inflection point.

Thus:

- statement 2 gives a necessary condition under differentiability;
- statement 4 gives a sufficient condition under the stated regularity;
- statements 1 and 3 incorrectly treat weaker conditions as sufficient.
$sol04$,
    $mark04$
8 marks:

- 2 marks: statement 1 correctly classified with valid counterexample;
- 2 marks: statement 2 correctly justified by Fermat's Theorem;
- 2 marks: statement 3 correctly classified with counterexample and missing hypothesis identified;
- 1 mark: statement 4 correctly justified;
- 1 mark: correct necessary-versus-sufficient synthesis.
$mark04$,
    $err04$
Assuming every stationary point is an extremum; using the second derivative test without first checking criticality; confusing necessary and sufficient conditions.
$err04$
  ),

  (
    'math-ug-101-assessment-proof-q05',
    $fa05$\displaystyle \lim_{x\to1}\frac{x^2-1}{x-1}=2, but the original quotient is undefined at $x=1$.$fa05$,
    $sol05$
The student's argument contains an important error.

We can factor:

$$
x^2-1=(x-1)(x+1).
$$

Thus, for

$$
x\ne1,
$$

we have

$$
\frac{x^2-1}{x-1}
=
x+1.
$$

However, the original fraction is not defined at

$$
x=1,
$$

because its denominator is zero.

Therefore it is incorrect to say that substitution into the original fraction gives the value $2$.

For the limit, however, the equality for all nearby points with $x\ne1$ is enough.

Hence

$$
\lim_{x\to1}
\frac{x^2-1}{x-1}
=
\lim_{x\to1}(x+1)
=
2.
$$

The distinction is:

- the original function value at $x=1$ is undefined;
- the simplified expression $x+1$ equals the original expression only for $x\ne1$;
- the limit depends on behaviour arbitrarily close to $1$, not on the value at $1$ itself.
$sol05$,
    $mark05$
7 marks:

- 1 mark: identifies the invalid substitution into the original quotient;
- 1 mark: correct factorisation;
- 1 mark: explicitly restricts cancellation to $x\ne1$;
- 1 mark: computes the limit correctly;
- 1 mark: distinguishes function value from nearby values;
- 1 mark: explains punctured-neighbourhood reasoning;
- 1 mark: gives a clear critique of the original argument.
$mark05$,
    $err05$
Saying the original function equals $x+1$ at $x=1$; treating $0/0$ as a value; failing to distinguish simplification from continuous extension.
$err05$
  ),

  (
    'math-ug-101-assessment-proof-q06',
    $fa06$f(x)=x^3+x-1$ has exactly one real root.$fa06$,
    $sol06$
First prove existence.

The function

$$
f(x)=x^3+x-1
$$

is a polynomial, so it is continuous on

$$
[0,1].
$$

Now

$$
f(0)=-1
$$

and

$$
f(1)=1.
$$

Since

$$
f(0)<0<f(1),
$$

the Intermediate Value Theorem guarantees some

$$
c\in(0,1)
$$

such that

$$
f(c)=0.
$$

Thus at least one real root exists.

Now prove uniqueness.

Differentiate:

$$
f'(x)=3x^2+1.
$$

For every real $x$,

$$
3x^2+1>0.
$$

Therefore $f$ is strictly increasing on

$$
\mathbb R.
$$

A strictly increasing function can cross the horizontal axis at most once.

Since we already know that at least one root exists and there cannot be two distinct roots, $f$ has exactly one real root.
$sol06$,
    $mark06$
8 marks:

- 1 mark: identifies continuity;
- 1 mark: computes endpoint signs;
- 1 mark: invokes IVT correctly;
- 1 mark: concludes existence;
- 1 mark: computes $f'(x)$;
- 1 mark: proves derivative is positive everywhere;
- 1 mark: concludes strict monotonicity;
- 1 mark: combines existence and at-most-one reasoning to prove exactly one root.
$mark06$,
    $err06$
Proving only existence; claiming uniqueness merely from a sign change; failing to explain why positive derivative excludes multiple roots.
$err06$
  ),

  (
    'math-ug-101-assessment-proof-q07',
    $fa07$Claim A is true; Claim B is false, for example $a_n=(-1)^n$.$fa07$,
    $sol07$
### Claim A

Suppose

$$
a_n\to L.
$$

By the definition of convergence, for every

$$
\varepsilon>0
$$

there exists $N$ such that

$$
n\ge N
$$

implies

$$
|a_n-L|<\varepsilon.
$$

Choose

$$
\varepsilon=1.
$$

Then for all

$$
n\ge N,
$$

we have

$$
|a_n-L|<1.
$$

By the triangle inequality,

$$
|a_n|
\le
|a_n-L|+|L|
<
1+|L|.
$$

Thus every tail term is bounded by

$$
1+|L|.
$$

The remaining terms

$$
a_1,\ldots,a_{N-1}
$$

form a finite set, so their absolute values have a finite maximum.

Let

$$
M
=
\max\left\{
|a_1|,
\ldots,
|a_{N-1}|,
1+|L|
\right\}.
$$

Then

$$
|a_n|\le M
$$

for every $n$.

Therefore every convergent sequence is bounded.

### Claim B

The statement is false.

Consider

$$
a_n=(-1)^n.
$$

This sequence is bounded because

$$
|a_n|=1
$$

for every $n$.

However, the even subsequence is constantly $1$, while the odd subsequence is constantly $-1$.

If the original sequence converged, every subsequence would converge to the same limit.

Since these two subsequences have different limits, the sequence does not converge.

Therefore boundedness alone does not imply convergence.
$sol07$,
    $mark07$
8 marks:

- 1 mark: assumes convergence and states the definition;
- 1 mark: uses a concrete epsilon such as $\varepsilon=1$;
- 1 mark: bounds the tail;
- 1 mark: handles the finitely many initial terms;
- 1 mark: concludes Claim A;
- 1 mark: gives an explicit bounded sequence for Claim B;
- 1 mark: proves boundedness;
- 1 mark: proves non-convergence.
$mark07$,
    $err07$
Saying convergent sequences are bounded without proof; forgetting to control finitely many initial terms; giving a bounded sequence without proving it fails to converge.
$err07$
  ),

  (
    'math-ug-101-assessment-proof-q08',
    $fa08$Any two correctly stated theorems with valid hypothesis-breaking counterexamples receive full credit.$fa08$,
    $sol08$
A complete answer may choose any two of the three theorems.

### Example 1: Intermediate Value Theorem

A standard form is:

If $f$ is continuous on $[a,b]$ and $N$ lies between $f(a)$ and $f(b)$, then there exists

$$
c\in[a,b]
$$

such that

$$
f(c)=N.
$$

The continuity hypothesis prevents the graph from jumping over intermediate values.

If continuity is removed, define

$$
f(x)=
\begin{cases}
-1, & x<0,\\
1, & x\ge0,
\end{cases}
$$

on $[-1,1]$.

Then

$$
f(-1)=-1,
\qquad
f(1)=1,
$$

but the function never takes the value $0$.

Thus the IVT conclusion can fail when continuity is removed.

This does not contradict the theorem because the function is not continuous on the interval.

### Example 2: Extreme Value Theorem

A standard form is:

If $f$ is continuous on a closed bounded interval $[a,b]$, then $f$ attains both an absolute maximum and an absolute minimum on $[a,b]$.

The closed and bounded interval condition prevents extremal behaviour from escaping through a missing boundary point.

Consider

$$
f(x)=x
$$

on $(0,1)$.

The function is continuous and the interval is bounded, but it is not closed.

The function has neither an attained absolute maximum nor an attained absolute minimum.

Therefore the conclusion can fail if closedness is removed.

This does not contradict the theorem because the domain is not a closed interval.

### Example 3: Mean Value Theorem

A standard form is:

If $f$ is continuous on $[a,b]$ and differentiable on $(a,b)$, then there exists

$$
c\in(a,b)
$$

such that

$$
f'(c)
=
\frac{f(b)-f(a)}{b-a}.
$$

Differentiability on the open interval is essential.

Take

$$
f(x)=|x|
$$

on $[-1,1]$.

The secant slope is

$$
\frac{f(1)-f(-1)}{2}=0.
$$

However,

$$
f'(x)=-1
$$

for $x<0$ and

$$
f'(x)=1
$$

for $x>0$,

while $f'$ does not exist at $0$.

Thus no

$$
c\in(-1,1)
$$

satisfies

$$
f'(c)=0.
$$

This does not contradict MVT because the function is not differentiable at $0$.

Any two theorem analyses of this standard, with correct hypotheses and valid counterexamples, satisfy the task.
$sol08$,
    $mark08$
6 marks:

For each of the two selected theorems:

- 1 mark: accurate statement including essential hypotheses;
- 1 mark: valid counterexample after removing or weakening an essential hypothesis;
- 1 mark: explanation of why the counterexample does not contradict the correctly stated theorem.

Total: 6 marks.
$mark08$,
    $err08$
Stating theorem conclusions without hypotheses; giving a counterexample that already violates more than the intended condition without explaining why; claiming a counterexample disproves the theorem itself.
$err08$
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
  ('math-ug-101-assessment-proof-q01', 'A · Direct proof', true, 7::numeric, 10),
  ('math-ug-101-assessment-proof-q02', 'A · Direct proof', true, 8::numeric, 20),

  ('math-ug-101-assessment-proof-q03', 'B · Counterexample construction', true, 8::numeric, 30),
  ('math-ug-101-assessment-proof-q04', 'B · Counterexample construction', true, 8::numeric, 40),

  ('math-ug-101-assessment-proof-q05', 'C · Proof critique & repair', true, 7::numeric, 50),
  ('math-ug-101-assessment-proof-q06', 'C · Existence & uniqueness', true, 8::numeric, 60),

  ('math-ug-101-assessment-proof-q07', 'D · Sequence reasoning', true, 8::numeric, 70),
  ('math-ug-101-assessment-proof-q08', 'E · Theorem hypotheses', true, 6::numeric, 80)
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
    and ca.title='Proof & Counterexample Portfolio'
    and ca.assessment_type='extended_project'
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
    and ca.title='Proof & Counterexample Portfolio'
    and ca.assessment_type='extended_project';

  select count(*)
  into v_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-proof-q%';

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
  where q.slug like 'math-ug-101-assessment-proof-q%';

  select count(*)
  into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q
    on q.id=s.question_id
  where q.slug like 'math-ug-101-assessment-proof-q%';

  select coalesce(sum(q.estimated_minutes),0)
  into v_minutes
  from public.academic_questions q
  where q.slug like 'math-ug-101-assessment-proof-q%';

  if v_questions<>8 then
    raise exception
      'Proof portfolio verification failed: expected 8 questions, found %.',
      v_questions;
  end if;

  if v_mappings<>8 then
    raise exception
      'Proof portfolio verification failed: expected 8 mappings, found %.',
      v_mappings;
  end if;

  if v_hints<>16 then
    raise exception
      'Proof portfolio verification failed: expected 16 hints, found %.',
      v_hints;
  end if;

  if v_solutions<>8 then
    raise exception
      'Proof portfolio verification failed: expected 8 solutions, found %.',
      v_solutions;
  end if;

  if v_marks<>60 then
    raise exception
      'Proof portfolio verification failed: expected 60 mapped marks, found %.',
      v_marks;
  end if;

  if v_minutes<>180 then
    raise exception
      'Proof portfolio verification failed: expected 180 estimated minutes, found %.',
      v_minutes;
  end if;

end;
$verify$;

commit;
