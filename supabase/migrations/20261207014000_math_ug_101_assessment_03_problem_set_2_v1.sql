-- ============================================================
-- MATH-UG-101 · Assessment 03
-- Problem Set 2: Differentiation & Applications
--
-- Target: 10 questions · 70 marks · 180 minutes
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
    and a.title='Problem Set 2: Differentiation & Applications'
    and a.assessment_type='problem_set'
    and a.marks=70
    and a.estimated_minutes=180
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception
      'MATH-UG-101 Assessment 03 container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception
      'Assessment 03 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-ps2-q%';

  if v_existing_questions<>0 then
    raise exception
      'Assessment 03 question namespace is not empty. Existing questions=%',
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
'math-ug-101-assessment-ps2-q01',
'Derivative from first principles',
$q01$
Let

$$
f(x)=x^2-3x+2.
$$

Using the definition

$$
f'(a)=\lim_{h\to0}\frac{f(a+h)-f(a)}{h},
$$

derive a formula for $f'(a)$.

Your working must explicitly expand the difference quotient, cancel the appropriate terms, and justify the limiting step.
$q01$,
'extended_response',3,'analyse',15,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review first-principles derivation, algebraic cancellation, notation and mark allocation.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q02',
'Product, quotient and chain rules in combination',
$q02$
Differentiate each function, simplifying where appropriate.

$$
\text{(a)}\quad y=x^2e^{3x},
$$

$$
\text{(b)}\quad y=\frac{\ln x}{x^2+1},
\qquad x>0,
$$

$$
\text{(c)}\quad y=\sin\!\left((2x-1)^3\right).
$$

For each part, identify the differentiation rule or combination of rules used.
$q02$,
'calculation',3,'apply',16,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review differentiation-rule coverage, simplification and explanation of method.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q03',
'Implicit differentiation and tangent geometry',
$q03$
The curve

$$
x^2+xy+y^2=7
$$

passes through the point $(1,2)$.

(a) Differentiate the equation implicitly with respect to $x$.

(b) Find $\frac{dy}{dx}$ at $(1,2)$.

(c) Find the equation of the tangent line at $(1,2)$.

(d) Find the equation of the normal line at the same point.
$q03$,
'extended_response',3,'analyse',16,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review implicit product differentiation, slope evaluation and tangent/normal geometry.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q04',
'Rolle and Mean Value Theorem reasoning',
$q04$
Let

$$
f(x)=x^3-3x
$$

on the interval $[-2,2]$.

(a) Determine whether Rolle's Theorem applies on $[-2,2]$.

(b) Determine all points $c$ in the appropriate interval satisfying the conclusion of Rolle's Theorem, if applicable.

(c) Apply the Mean Value Theorem on $[-1,2]$ and find every $c\in(-1,2)$ for which

$$
f'(c)=\frac{f(2)-f(-1)}{2-(-1)}.
$$

(d) State the hypotheses of both theorems and explain where they differ.
$q04$,
'extended_response',4,'evaluate',20,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review theorem hypotheses, interval conditions and solution of derivative equations.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q05',
'Monotonicity and local extrema from the derivative',
$q05$
Consider

$$
f(x)=x^3-6x^2+9x+1.
$$

(a) Find all critical points.

(b) Determine the intervals on which $f$ is increasing and decreasing.

(c) Classify each critical point as a local maximum, local minimum or neither.

(d) Give the corresponding local extremum values.

Your justification must use a sign analysis of $f'(x)$.
$q05$,
'extended_response',4,'analyse',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review critical-point identification, sign chart, monotonicity and classification.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q06',
'Concavity, inflection and curve structure',
$q06$
Let

$$
f(x)=x^4-4x^3.
$$

(a) Compute $f'(x)$ and $f''(x)$.

(b) Determine all intervals of concavity.

(c) Find all inflection points.

(d) Determine all stationary points and classify them.

(e) Explain why solving $f''(x)=0$ alone is not sufficient to prove that an inflection point occurs.
$q06$,
'extended_response',4,'analyse',20,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review second-derivative reasoning, inflection criteria and stationary-point classification.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q07',
'Constrained optimisation with geometric interpretation',
$q07$
A rectangle has perimeter $40$ metres.

Let its length be $x$ metres.

(a) Express the width in terms of $x$.

(b) Write the area $A(x)$ as a function of $x$ and state the physically meaningful domain.

(c) Find the dimensions that maximise the area.

(d) Prove that the critical point gives an absolute maximum on the physical domain.

(e) State the maximum possible area.
$q07$,
'extended_response',4,'evaluate',20,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review modelling, domain construction, derivative optimisation and absolute-maximum justification.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q08',
'Related rates for an expanding circle',
$q08$
The radius $r$ of a circular oil spill is increasing at a constant rate of

$$
\frac{dr}{dt}=0.4\text{ m/min}.
$$

At the instant when

$$
r=10\text{ m},
$$

determine the rate of change of:

(a) the area of the spill;

(b) the circumference of the spill.

State the relevant geometric formulas before differentiating and include units in the final answers.
$q08$,
'calculation',3,'apply',14,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review related-rate notation, chain rule, substitution timing and units.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q09',
'Linearisation and approximation error reasoning',
$q09$
Let

$$
f(x)=\sqrt{x}.
$$

(a) Find the linearisation of $f$ at $a=9$.

(b) Use it to approximate

$$
\sqrt{9.2}.
$$

(c) Compare your approximation with the calculator value $3.033150\ldots$ and compute the absolute error.

(d) Use the sign of $f''(x)$ to explain whether the tangent-line approximation near $x=9$ should overestimate or underestimate $\sqrt{x}$.
$q09$,
'extended_response',4,'analyse',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review linearisation formula, numerical approximation and concavity-based error interpretation.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps2-q10',
'Counterexamples and limitations of derivative tests',
$q10$
For each statement, decide whether it is true or false.

If false, give an explicit counterexample. If true, justify it.

1. If $f'(a)=0$, then $f$ has a local extremum at $a$.

2. If $f$ has a local extremum at $a$ and is differentiable at $a$, then $f'(a)=0$.

3. If $f''(a)>0$, then $f$ has a local minimum at $a$.

4. If $f'(x)>0$ for every $x$ in an interval $I$, then $f$ is strictly increasing on $I$.

5. If $f''$ changes sign at $a$, then $a$ is an inflection point of the graph, provided $f$ is defined and continuous there.

Your response must distinguish carefully between sufficient conditions, necessary conditions and theorem hypotheses.
$q10$,
'extended_response',5,'evaluate',23,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical Problem Set 2 item.',
'Review logical precision, counterexample quality and necessary/sufficient conditions.',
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
    'math-ug-101-assessment-ps2-q01',
    $h01a$Substitute $f(a+h)=(a+h)^2-3(a+h)+2$ into the difference quotient before simplifying.$h01a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q01',
    $h01b$After expansion, every term independent of $h$ should cancel, leaving a factor of $h$ that can be cancelled for $h\ne0$ before taking the limit.$h01b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q02',
    $h02a$Part (a) needs the product rule plus the chain rule; part (b) needs the quotient rule; part (c) needs repeated chain-rule reasoning.$h02a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q02',
    $h02b$For part (c), differentiate the outer sine first, then the cube, then the inner linear function.$h02b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q03',
    $h03a$When differentiating $xy$, use the product rule: $\frac{d}{dx}(xy)=x\,y'+y$.$h03a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q03',
    $h03b$After solving for $y'$, substitute $(x,y)=(1,2)$. The normal slope is the negative reciprocal of the tangent slope.$h03b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q04',
    $h04a$Check continuity on the closed interval, differentiability on the open interval, and equality of endpoint values before invoking Rolle's Theorem.$h04a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q04',
    $h04b$For the MVT part, compute the secant slope first, then solve $f'(c)$ equal to that slope with $c$ restricted to the open interval.$h04b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q05',
    $h05a$Factor $f'(x)$ and use its zeros to divide the real line into sign intervals.$h05a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q05',
    $h05b$Classify a critical point by how the sign of $f'$ changes as you pass through it, rather than by the fact that $f'=0$ alone.$h05b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q06',
    $h06a$Use $f''(x)$ to locate candidates for changes in concavity, then test the sign of $f''$ on each resulting interval.$h06a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q06',
    $h06b$An inflection point requires an actual change in concavity; solving $f''(x)=0$ only produces candidates.$h06b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q07',
    $h07a$If length is $x$ and width is $w$, the perimeter condition is $2x+2w=40$.$h07a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q07',
    $h07b$Write area as a one-variable quadratic and use either derivative sign analysis or concavity together with the physical domain to prove the critical point is the absolute maximum.$h07b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q08',
    $h08a$Use $A=\pi r^2$ and $C=2\pi r$, then differentiate both equations with respect to time.$h08a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q08',
    $h08b$Do not substitute $r=10$ until after differentiating. For area, $\frac{dA}{dt}=2\pi r\frac{dr}{dt}$.$h08b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q09',
    $h09a$The linearisation at $x=a$ is $L(x)=f(a)+f'(a)(x-a)$.$h09a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q09',
    $h09b$Since $f''(x)<0$ for $x>0$, the graph is concave down, so its tangent line lies locally above the graph.$h09b$,
    2,
    20
  ),

  (
    'math-ug-101-assessment-ps2-q10',
    $h10a$For false derivative-test statements, search for simple polynomial counterexamples such as $x^3$ or $x^4$.$h10a$,
    1,
    10
  ),
  (
    'math-ug-101-assessment-ps2-q10',
    $h10b$Separate necessary from sufficient conditions: Fermat's theorem gives a necessary derivative condition under differentiability, while second-derivative tests require additional hypotheses.$h10b$,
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
    'math-ug-101-assessment-ps2-q01',
    $fa01$f'(a)=2a-3.$fa01$,
    $sol01$
Using the definition,

$$
f'(a)
=
\lim_{h\to0}
\frac{f(a+h)-f(a)}{h}.
$$

Now

$$
f(a+h)
=
(a+h)^2-3(a+h)+2.
$$

Therefore

$$
f(a+h)-f(a)
=
a^2+2ah+h^2-3a-3h+2
-
(a^2-3a+2).
$$

After cancellation,

$$
f(a+h)-f(a)
=
2ah+h^2-3h.
$$

Factor out $h$:

$$
2ah+h^2-3h
=
h(2a+h-3).
$$

Hence, for $h\ne0$,

$$
\frac{f(a+h)-f(a)}{h}
=
2a+h-3.
$$

Taking the limit,

$$
f'(a)
=
\lim_{h\to0}(2a+h-3)
=
2a-3.
$$
$sol01$,
    $mark01$
6 marks:

- 1 mark: correct substitution into the difference quotient;
- 1 mark: correct expansion of $f(a+h)$;
- 1 mark: correct cancellation;
- 1 mark: factors out $h$;
- 1 mark: cancels $h$ for $h\ne0$;
- 1 mark: obtains $f'(a)=2a-3$.
$mark01$,
    $err01$
Differentiating by rule instead of first principles; cancelling $h$ before factoring; failing to subtract the whole expression $f(a)$.
$err01$
  ),

  (
    'math-ug-101-assessment-ps2-q02',
    $fa02$(a) $e^{3x}(2x+3x^2)$; (b) $\frac{(x^2+1)/x-2x\ln x}{(x^2+1)^2}$; (c) $6(2x-1)^2\cos((2x-1)^3)$.$fa02$,
    $sol02$
For part (a),

$$
y=x^2e^{3x}.
$$

Using the product rule,

$$
y'
=
2xe^{3x}
+
x^2(3e^{3x}).
$$

Hence

$$
y'
=
e^{3x}(2x+3x^2).
$$

For part (b),

$$
y=\frac{\ln x}{x^2+1}.
$$

Using the quotient rule,

$$
y'
=
\frac{
\frac1x(x^2+1)-(\ln x)(2x)
}{
(x^2+1)^2
}.
$$

Thus

$$
y'
=
\frac{(x^2+1)/x-2x\ln x}{(x^2+1)^2}.
$$

For part (c),

$$
y=\sin((2x-1)^3).
$$

By the chain rule,

$$
y'
=
\cos((2x-1)^3)
\cdot
3(2x-1)^2
\cdot2.
$$

Therefore

$$
y'
=
6(2x-1)^2
\cos((2x-1)^3).
$$
$sol02$,
    $mark02$
7 marks:

- 2 marks: correct product-rule derivative in part (a);
- 2 marks: correct quotient-rule derivative in part (b);
- 2 marks: correct nested chain-rule derivative in part (c);
- 1 mark: correctly identifies the differentiation rules used.
$mark02$,
    $err02$
Forgetting the factor $3$ from differentiating $e^{3x}$; reversing quotient-rule terms; missing one layer of the chain rule.
$err02$
  ),

  (
    'math-ug-101-assessment-ps2-q03',
    $fa03$At $(1,2)$, $dy/dx=-4/5$; tangent: $y-2=-\frac45(x-1)$; normal: $y-2=\frac54(x-1)$.$fa03$,
    $sol03$
Differentiate

$$
x^2+xy+y^2=7
$$

with respect to $x$:

$$
2x+(xy'+y)+2yy'=0.
$$

Collect the $y'$ terms:

$$
xy'+2yy'
=
-(2x+y).
$$

Thus

$$
y'(x+2y)
=
-(2x+y),
$$

so

$$
\frac{dy}{dx}
=
-\frac{2x+y}{x+2y}.
$$

At $(1,2)$,

$$
\frac{dy}{dx}
=
-\frac{2+2}{1+4}
=
-\frac45.
$$

Therefore the tangent line is

$$
y-2
=
-\frac45(x-1).
$$

The normal slope is

$$
-\frac{1}{-4/5}
=
\frac54.
$$

Hence the normal line is

$$
y-2
=
\frac54(x-1).
$$
$sol03$,
    $mark03$
7 marks:

- 2 marks: correct implicit differentiation;
- 1 mark: solves correctly for $dy/dx$;
- 1 mark: evaluates slope at $(1,2)$;
- 1 mark: correct tangent line;
- 1 mark: correct normal slope;
- 1 mark: correct normal line.
$mark03$,
    $err03$
Differentiating $xy$ as $xy'$ only; forgetting the factor $y'$ in differentiating $y^2$; using the same slope for the normal.
$err03$
  ),

  (
    'math-ug-101-assessment-ps2-q04',
    $fa04$Rolle applies on $[-2,2]$ with $c=\pm1$; on $[-1,2]$, MVT gives $c=\pm1/\sqrt3$.$fa04$,
    $sol04$
For Rolle's Theorem on $[-2,2]$:

The function

$$
f(x)=x^3-3x
$$

is a polynomial, so it is continuous on $[-2,2]$ and differentiable on $(-2,2)$.

Also,

$$
f(-2)=-8+6=-2
$$

and

$$
f(2)=8-6=2.
$$

Since

$$
f(-2)\ne f(2),
$$

Rolle's Theorem does **not** apply on $[-2,2]$.

Therefore there is no conclusion from Rolle's Theorem for that interval.

For the Mean Value Theorem on $[-1,2]$,

$$
f(-1)=-1+3=2
$$

and

$$
f(2)=2.
$$

The secant slope is

$$
\frac{f(2)-f(-1)}{2-(-1)}
=
0.
$$

Now

$$
f'(x)=3x^2-3.
$$

Set

$$
f'(c)=0:
$$

$$
3c^2-3=0,
$$

so

$$
c^2=1.
$$

Thus

$$
c=\pm1.
$$

Only values in $(-1,2)$ are allowed, so

$$
c=1.
$$

Rolle's Theorem requires continuity on $[a,b]$, differentiability on $(a,b)$, and $f(a)=f(b)$.

The Mean Value Theorem requires continuity on $[a,b]$ and differentiability on $(a,b)$, but does not require equal endpoint values.
$sol04$,
    $mark04$
8 marks:

- 1 mark: checks continuity/differentiability for Rolle;
- 1 mark: computes endpoint values correctly;
- 1 mark: concludes Rolle does not apply;
- 1 mark: computes the MVT secant slope;
- 1 mark: obtains $f'(x)=3x^2-3$;
- 1 mark: solves the derivative equation;
- 1 mark: applies the open-interval restriction correctly, giving $c=1$;
- 1 mark: states and compares the hypotheses of Rolle and MVT.
$mark04$,
    $err04$
Assuming Rolle applies without checking endpoint equality; retaining $c=-1$ even though it is an endpoint; confusing Rolle's conclusion with the MVT conclusion.
$err04$
  ),

  (
    'math-ug-101-assessment-ps2-q05',
    $fa05$Critical points at $x=1,3$; increasing on $(-\infty,1)$ and $(3,\infty)$; decreasing on $(1,3)$; local max $f(1)=5$, local min $f(3)=1$.$fa05$,
    $sol05$
Differentiate:

$$
f'(x)
=
3x^2-12x+9.
$$

Factor:

$$
f'(x)
=
3(x^2-4x+3)
=
3(x-1)(x-3).
$$

Hence the critical points are

$$
x=1
\quad\text{and}\quad
x=3.
$$

Sign analysis gives:

- for $x<1$, $f'(x)>0$;
- for $1<x<3$, $f'(x)<0$;
- for $x>3$, $f'(x)>0$.

Therefore $f$ is increasing on

$$
(-\infty,1)
\quad\text{and}\quad
(3,\infty),
$$

and decreasing on

$$
(1,3).
$$

At $x=1$, the derivative changes from positive to negative, so there is a local maximum.

$$
f(1)=1-6+9+1=5.
$$

At $x=3$, the derivative changes from negative to positive, so there is a local minimum.

$$
f(3)=27-54+27+1=1.
$$
$sol05$,
    $mark05$
7 marks:

- 1 mark: correct derivative;
- 1 mark: correct factorisation and critical points;
- 2 marks: correct derivative sign analysis;
- 1 mark: correct increasing/decreasing intervals;
- 1 mark: correct classification;
- 1 mark: correct extremum values.
$mark05$,
    $err05$
Calling every stationary point an extremum; omitting sign analysis; confusing the $x$-coordinate of a critical point with its function value.
$err05$
  ),

  (
    'math-ug-101-assessment-ps2-q06',
    $fa06$Concave up on $(-\infty,0)\cup(2,\infty)$, concave down on $(0,2)$; inflection points $(0,0)$ and $(2,-16)$; stationary points at $x=0,3$, with $x=3$ a local minimum and $x=0$ neither.$fa06$,
    $sol06$
We have

$$
f(x)=x^4-4x^3.
$$

Differentiate:

$$
f'(x)
=
4x^3-12x^2
=
4x^2(x-3).
$$

Differentiate again:

$$
f''(x)
=
12x^2-24x
=
12x(x-2).
$$

Candidates for changes in concavity are

$$
x=0
\quad\text{and}\quad
x=2.
$$

Sign analysis of $f''$ gives:

- $f''(x)>0$ for $x<0$;
- $f''(x)<0$ for $0<x<2$;
- $f''(x)>0$ for $x>2$.

Hence $f$ is concave up on

$$
(-\infty,0)\cup(2,\infty)
$$

and concave down on

$$
(0,2).
$$

Because concavity changes at both values, the inflection points are

$$
(0,f(0))=(0,0)
$$

and

$$
(2,f(2))=(2,-16).
$$

Stationary points satisfy

$$
f'(x)=0,
$$

so

$$
4x^2(x-3)=0.
$$

Thus

$$
x=0
\quad\text{or}\quad
x=3.
$$

Around $x=0$, the factor $x^2$ does not change sign, so $f'$ remains negative on both sides sufficiently close to zero. Thus $x=0$ is stationary but neither a local maximum nor a local minimum.

At $x=3$, $f'$ changes from negative to positive, so there is a local minimum.

Finally,

$$
f(3)=81-108=-27.
$$

Solving $f''(x)=0$ alone is not sufficient for an inflection point because an inflection point requires an actual change in concavity.
$sol06$,
    $mark06$
8 marks:

- 1 mark: correct first derivative;
- 1 mark: correct second derivative;
- 2 marks: correct concavity intervals;
- 1 mark: correct inflection points;
- 1 mark: correct stationary points;
- 1 mark: correct classification of stationary points;
- 1 mark: explains why $f''=0$ alone is insufficient.
$mark06$,
    $err06$
Treating every zero of $f''$ as automatically an inflection point; classifying $x=0$ as an extremum merely because $f'(0)=0$; failing to test signs.
$err06$
  ),

  (
    'math-ug-101-assessment-ps2-q07',
    $fa07$The maximum-area rectangle is a $10\text{ m}\times10\text{ m}$ square, with maximum area $100\text{ m}^2$.$fa07$,
    $sol07$
Let the length be $x$ and width be $w$.

The perimeter condition is

$$
2x+2w=40.
$$

Therefore

$$
w=20-x.
$$

The area is

$$
A(x)=x(20-x)=20x-x^2.
$$

For a non-degenerate rectangle,

$$
0<x<20.
$$

Differentiate:

$$
A'(x)=20-2x.
$$

Set

$$
A'(x)=0:
$$

$$
20-2x=0,
$$

so

$$
x=10.
$$

Then

$$
w=20-10=10.
$$

Also,

$$
A''(x)=-2<0,
$$

so the area function is concave down everywhere.

Equivalently, the derivative changes from positive to negative at $x=10$.

Hence this critical point gives the absolute maximum on the physical interval.

The maximum area is

$$
A(10)=10(10)=100\text{ m}^2.
$$
$sol07$,
    $mark07$
8 marks:

- 1 mark: correct width expression;
- 1 mark: correct area function;
- 1 mark: physically meaningful domain;
- 1 mark: correct derivative;
- 1 mark: obtains $x=10$;
- 1 mark: obtains width $10$;
- 1 mark: proves the critical point is an absolute maximum;
- 1 mark: gives maximum area with units.
$mark07$,
    $err07$
Using perimeter as area; omitting the physical domain; finding a critical point without establishing maximality; omitting units.
$err07$
  ),

  (
    'math-ug-101-assessment-ps2-q08',
    $fa08$dA/dt=8\pi\text{ m}^2/\text{min}$ and $dC/dt=0.8\pi\text{ m}/\text{min}$.$fa08$,
    $sol08$
The area of a circle is

$$
A=\pi r^2.
$$

Differentiate with respect to time:

$$
\frac{dA}{dt}
=
2\pi r\frac{dr}{dt}.
$$

At

$$
r=10
$$

and

$$
\frac{dr}{dt}=0.4,
$$

we obtain

$$
\frac{dA}{dt}
=
2\pi(10)(0.4)
=
8\pi
\text{ m}^2/\text{min}.
$$

The circumference is

$$
C=2\pi r.
$$

Differentiate:

$$
\frac{dC}{dt}
=
2\pi\frac{dr}{dt}.
$$

Therefore

$$
\frac{dC}{dt}
=
2\pi(0.4)
=
0.8\pi
\text{ m}/\text{min}.
$$
$sol08$,
    $mark08$
6 marks:

- 1 mark: states the area formula;
- 1 mark: differentiates area correctly;
- 1 mark: obtains $8\pi$ with correct units;
- 1 mark: states circumference formula;
- 1 mark: differentiates circumference correctly;
- 1 mark: obtains $0.8\pi$ with correct units.
$mark08$,
    $err08$
Substituting $r=10$ before differentiation; forgetting $dr/dt$; using linear units for area rate.
$err08$
  ),

  (
    'math-ug-101-assessment-ps2-q09',
    $fa09$Linearisation: $L(x)=3+\frac16(x-9)$; $\sqrt{9.2}\approx3.033333$; absolute error approximately $0.000183$; it is an overestimate.$fa09$,
    $sol09$
Let

$$
f(x)=\sqrt{x}.
$$

Then

$$
f(9)=3
$$

and

$$
f'(x)=\frac{1}{2\sqrt{x}},
$$

so

$$
f'(9)=\frac16.
$$

Therefore the linearisation at $a=9$ is

$$
L(x)
=
f(9)+f'(9)(x-9)
=
3+\frac16(x-9).
$$

At $x=9.2$,

$$
L(9.2)
=
3+\frac16(0.2)
=
3.033333\ldots
$$

Thus

$$
\sqrt{9.2}
\approx
3.033333.
$$

Using the supplied calculator value,

$$
|3.033333-3.033150|
\approx
0.000183.
$$

Also,

$$
f''(x)
=
-\frac{1}{4x^{3/2}}<0
$$

for $x>0$.

Hence $f$ is concave down, so the tangent line lies locally above the graph.

Therefore the linearisation near $x=9$ should overestimate $\sqrt{x}$.
$sol09$,
    $mark09$
7 marks:

- 1 mark: computes $f(9)$;
- 1 mark: computes $f'(9)$;
- 1 mark: forms correct linearisation;
- 1 mark: obtains numerical approximation;
- 1 mark: computes absolute error;
- 1 mark: identifies $f''(x)<0$;
- 1 mark: correctly concludes overestimation.
$mark09$,
    $err09$
Using $f'(9)=1/3$; omitting the $(x-9)$ term; reversing the concavity interpretation.
$err09$
  ),

  (
    'math-ug-101-assessment-ps2-q10',
    $fa10$1 false; 2 true; 3 false; 4 true; 5 true under the stated continuity condition.$fa10$,
    $sol10$
1. **False.**

Consider

$$
f(x)=x^3.
$$

Then

$$
f'(0)=0,
$$

but $x=0$ is not a local maximum or minimum.

Thus $f'(a)=0$ is not sufficient for a local extremum.

2. **True.**

If $f$ has a local extremum at an interior point $a$ and is differentiable at $a$, Fermat's Theorem gives

$$
f'(a)=0.
$$

Differentiability is essential.

3. **False.**

The condition

$$
f''(a)>0
$$

alone does not imply a local minimum unless $a$ is also a critical point.

For example,

$$
f(x)=x^2+x.
$$

At $a=0$,

$$
f''(0)=2>0,
$$

but

$$
f'(0)=1\ne0,
$$

and $x=0$ is not a local minimum.

4. **True.**

If

$$
f'(x)>0
$$

throughout an interval $I$, then for any $x_1<x_2$ in $I$, the Mean Value Theorem gives some $c\in(x_1,x_2)$ such that

$$
f(x_2)-f(x_1)
=
f'(c)(x_2-x_1)>0.
$$

Hence

$$
f(x_2)>f(x_1),
$$

so $f$ is strictly increasing.

5. **True under the stated condition.**

If $f$ is continuous at $a$ and $f''$ changes sign across $a$, then the graph changes concavity at $a$.

Therefore $a$ is an inflection point.

The key distinction is that some derivative conditions are necessary, while others are only sufficient when their full hypotheses are satisfied.
$sol10$,
    $mark10$
6 marks:

- 1 mark: statement 1 correctly classified with counterexample;
- 1 mark: statement 2 correctly justified using Fermat's Theorem;
- 1 mark: statement 3 correctly classified with counterexample;
- 1 mark: statement 4 correctly justified;
- 1 mark: statement 5 correctly justified with continuity/sign-change reasoning;
- 1 mark: distinguishes necessary and sufficient conditions.
$mark10$,
    $err10$
Assuming $f'(a)=0$ automatically gives an extremum; using the second derivative test without a critical point; ignoring theorem hypotheses.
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
  ('math-ug-101-assessment-ps2-q01', 'A · Derivative foundations', true, 6::numeric, 10),
  ('math-ug-101-assessment-ps2-q02', 'A · Derivative foundations', true, 7::numeric, 20),
  ('math-ug-101-assessment-ps2-q03', 'A · Derivative foundations', true, 7::numeric, 30),

  ('math-ug-101-assessment-ps2-q04', 'B · Theorems & derivative logic', true, 8::numeric, 40),

  ('math-ug-101-assessment-ps2-q05', 'C · Curve analysis', true, 7::numeric, 50),
  ('math-ug-101-assessment-ps2-q06', 'C · Curve analysis', true, 8::numeric, 60),

  ('math-ug-101-assessment-ps2-q07', 'D · Optimisation & modelling', true, 8::numeric, 70),
  ('math-ug-101-assessment-ps2-q08', 'D · Optimisation & modelling', true, 6::numeric, 80),

  ('math-ug-101-assessment-ps2-q09', 'E · Approximation', true, 7::numeric, 90),
  ('math-ug-101-assessment-ps2-q10', 'F · Counterexamples & theorem limits', true, 6::numeric, 100)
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
    and ca.title='Problem Set 2: Differentiation & Applications'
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
    and ca.title='Problem Set 2: Differentiation & Applications'
    and ca.assessment_type='problem_set';

  select count(*)
  into v_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-ps2-q%';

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
  where q.slug like 'math-ug-101-assessment-ps2-q%';

  select count(*)
  into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q
    on q.id=s.question_id
  where q.slug like 'math-ug-101-assessment-ps2-q%';

  select coalesce(sum(q.estimated_minutes),0)
  into v_minutes
  from public.academic_questions q
  where q.slug like 'math-ug-101-assessment-ps2-q%';

  if v_questions<>10 then
    raise exception
      'PS2 verification failed: expected 10 questions, found %.',
      v_questions;
  end if;

  if v_mappings<>10 then
    raise exception
      'PS2 verification failed: expected 10 mappings, found %.',
      v_mappings;
  end if;

  if v_hints<>20 then
    raise exception
      'PS2 verification failed: expected 20 hints, found %.',
      v_hints;
  end if;

  if v_solutions<>10 then
    raise exception
      'PS2 verification failed: expected 10 solutions, found %.',
      v_solutions;
  end if;

  if v_marks<>70 then
    raise exception
      'PS2 verification failed: expected 70 mapped marks, found %.',
      v_marks;
  end if;

  if v_minutes<>180 then
    raise exception
      'PS2 verification failed: expected 180 estimated minutes, found %.',
      v_minutes;
  end if;

end;
$verify$;

commit;
