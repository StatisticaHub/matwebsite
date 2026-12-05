-- ============================================================
-- MATH-UG-101
-- M01 · Functions, Real Numbers & Mathematical Reasoning
-- Lessons 1–2 scholarly teaching pack v1
--
-- 32 scholarly sections
-- 20 teaching-intelligence records
-- 3 responsive SVG teaching visuals
--
-- Lifecycle remains draft.
-- No delivery target is enabled.
-- ============================================================

begin;

do $identity$
declare
  v_count integer;
  v_sections integer;
  v_ti integer;
begin
  select count(*)
  into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and (
      (l.lesson_number=1 and l.slug='math-ug-101-l01' and l.title='Functions, Domains, Ranges & Representations')
      or
      (l.lesson_number=2 and l.slug='math-ug-101-l02' and l.title='Polynomial, Rational, Exponential, Logarithmic & Trigonometric Functions')
    );

  if v_count <> 2 then
    raise exception 'MATH-UG-101 M01 L01-L02 identity gate failed: expected 2 exact lessons, found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number in (1,2);

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number in (1,2);

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'MATH M01 L01-L02 requires empty scholarly shells. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (1,180,3,
   'Establish a precise set-theoretic conception of function, including domain, codomain, image, range, graph and multiple representations. Require explicit domain reasoning throughout.',
   'Define and interpret functions precisely, determine domains and ranges, move among symbolic, graphical, tabular and verbal representations, and justify whether a relation is a function.'),
  (2,200,3,
   'Teach elementary function families structurally: domain, zeros, sign, symmetry, growth, periodicity, asymptotes and inverse relationships. Avoid formula memorisation without behaviour.',
   'Analyse polynomial, rational, exponential, logarithmic and trigonometric functions by structural features and compare their qualitative behaviour.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u,
     public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M01'
  and l.lesson_number=u.lesson_number;

-- ============================================================
-- LESSON 1
-- Functions, Domains, Ranges & Representations
-- ============================================================

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'orientation','orientation','Functions as mathematical objects',
$mathbody$
A function is not merely a formula. It is a rule that assigns **exactly one output** to every admissible input.

A precise formulation is

$$
f:A\to B,
$$

where $A$ is the domain and $B$ is the codomain. For every $x\in A$, there exists exactly one value $f(x)\in B$.

This distinction becomes essential later in analysis. Statements about continuity, differentiability, invertibility and limits depend not only on an algebraic expression but also on the domain on which the function is defined.

![Function as a mapping](/academic/math-ug-101/m01/function-mapping.svg)

The first habit of rigorous calculus is therefore:

> before manipulating a function, identify the mathematical object being manipulated.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
Check that the learner can:

1. solve elementary equations and inequalities;
2. factor and simplify algebraic expressions;
3. interpret Cartesian coordinates;
4. use interval notation;
5. distinguish an equation from its solution set.

Diagnostic prompts:

- What is the domain of $x\mapsto 1/x$ over the real numbers?
- Is $y^2=x$ a function of $x$ if $y$ is the output?
- What does $[-2,3)$ mean?
- Can two different inputs of a function have the same output?

Weaknesses here should be repaired before formal limit work begins.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'definition-function','theory','Definition of a function',
$mathbody$
Let $A$ and $B$ be sets. A function $f$ from $A$ to $B$ is an assignment satisfying:

$$
\forall x\in A,\quad \exists!\,y\in B\text{ such that }y=f(x).
$$

The symbol $\exists!$ means “there exists a unique”.

The uniqueness condition applies to the **output associated with a fixed input**. It does not require distinct inputs to produce distinct outputs.

Thus

$$
f(x)=x^2
$$

is a perfectly valid function $\mathbb R\to\mathbb R$ even though

$$
f(1)=f(-1)=1.
$$

This is the first place where function and injective function must be kept separate.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'domain-codomain-range','theory','Domain, codomain, image & range',
$mathbody$
For a function

$$
f:A\to B,
$$

the **domain** is $A$ and the **codomain** is $B$.

The image of a point $x$ is $f(x)$. The image of the whole domain is

$$
f(A)=\{f(x):x\in A\}.
$$

This set is often called the **range**.

The range is always a subset of the codomain:

$$
f(A)\subseteq B.
$$

The distinction matters for surjectivity. For example,

$$
f:\mathbb R\to\mathbb R,\qquad f(x)=x^2
$$

has range $[0,\infty)$, so it is not onto $\mathbb R$.

But the same formula viewed as

$$
f:\mathbb R\to[0,\infty)
$$

is surjective.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'natural-domain','derivation','Finding the natural domain',
$mathbody$
When a real-valued formula is given without an explicit domain, its **natural real domain** is the set of real inputs for which the expression is defined.

Typical restrictions include:

- denominator $\ne0$;
- even root radicand $\ge0$;
- logarithm argument $>0$.

For

$$
f(x)=\frac{\sqrt{2x-1}}{x-3},
$$

we require

$$
2x-1\ge0
$$

and

$$
x-3\ne0.
$$

Therefore

$$
x\ge\frac12,\qquad x\ne3,
$$

so the domain is

$$
\left[\frac12,3\right)\cup(3,\infty).
$$

Domain restrictions should be derived before simplification, because simplification can hide excluded points.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'graph-definition','theory','The graph of a function',
$mathbody$
The graph of $f:A\to B$ is the set

$$
G_f=\{(x,f(x)):x\in A\}.
$$

This definition explains the vertical-line test.

If a vertical line $x=c$ meets the graph at two different points, then the same input $c$ would have two different outputs. That contradicts the definition of a function.

The vertical-line test is therefore not a visual trick. It is a graphical expression of uniqueness of output.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'representations','theory','Four representations of a function',
$mathbody$
A function may be represented by:

1. a formula;
2. a graph;
3. a table;
4. a verbal or contextual rule.

For example, the temperature conversion

$$
F(C)=\frac95C+32
$$

can be described algebraically, graphed as a straight line, tabulated for selected temperatures, or expressed verbally.

No representation is universally best.

A graph reveals shape and extrema; a formula supports symbolic manipulation; a table records selected values; a verbal description carries contextual meaning.

University calculus requires moving fluently among these representations.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'domain-range-graph','application','Reading domain and range from a graph',
$mathbody$
For a graph, the domain is obtained by asking which horizontal coordinates occur. The range is obtained by asking which vertical coordinates occur.

![Domain and range from a graph](/academic/math-ug-101/m01/domain-range-graph.svg)

A useful geometric interpretation is:

- project the graph onto the $x$-axis to identify the domain;
- project the graph onto the $y$-axis to identify the range.

Endpoint symbols matter. An open circle means the endpoint value is excluded; a filled point means it is included.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'piecewise','theory','Piecewise-defined functions',
$mathbody$
A piecewise function uses different rules on different parts of its domain.

For example,

$$
f(x)=
\begin{cases}
x^2,&x<0,\\
2x+1,&x\ge0.
\end{cases}
$$

The definition is complete only when the cases specify which rule applies to every admissible input.

To evaluate $f(-2)$, use the first branch:

$$
f(-2)=4.
$$

To evaluate $f(0)$, use the second branch:

$$
f(0)=1.
$$

Piecewise definitions are fundamental later for continuity, differentiability and counterexamples.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'absolute-value','derivation','Absolute value as a function',
$mathbody$
Absolute value is naturally piecewise:

$$
|x|=
\begin{cases}
x,&x\ge0,\\
-x,&x<0.
\end{cases}
$$

It also has the geometric interpretation

$$
|x|=\text{distance from }x\text{ to }0.
$$

More generally,

$$
|x-a|
$$

is the distance from $x$ to $a$.

This interpretation will later make epsilon-delta notation natural because

$$
|x-a|<\delta
$$

means that $x$ lies within distance $\delta$ of $a$.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'worked-domain','worked_example','Worked example: domain with multiple restrictions',
$mathbody$
Find the domain of

$$
f(x)=\log(5-x)+\frac1{\sqrt{x+2}}.
$$

For the logarithm,

$$
5-x>0\quad\Longrightarrow\quad x<5.
$$

For the denominator,

$$
\sqrt{x+2}\ne0
$$

and the radicand must be non-negative, so in fact

$$
x+2>0\quad\Longrightarrow\quad x>-2.
$$

Combining conditions gives

$$
-2<x<5.
$$

Therefore

$$
\operatorname{Dom}(f)=(-2,5).
$$

The important step is combining all restrictions simultaneously.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'worked-range','worked_example','Worked example: range of a quadratic',
$mathbody$
Consider

$$
f(x)=x^2-4x+7.
$$

Complete the square:

$$
f(x)=(x-2)^2+3.
$$

Since

$$
(x-2)^2\ge0,
$$

we have

$$
f(x)\ge3.
$$

Equality occurs at $x=2$, so the minimum value is $3$.

Hence

$$
\operatorname{Range}(f)=[3,\infty).
$$

This argument is stronger than merely inspecting a sketch: it proves the range algebraically.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'model-units','application','Functions in modelling & units',
$mathbody$
In applications, a function encodes dependence.

If $C(q)$ is the cost of producing $q$ units, then:

- $q$ is the input variable;
- $C(q)$ is the output;
- the domain may be restricted to non-negative integers;
- the units of $C$ might be pounds.

A mathematically possible input may be contextually meaningless. For example, a model may be algebraically defined at $q=-5$ but production of negative five items is not meaningful.

Distinguish:

1. algebraic domain;
2. modelling domain;
3. physically or contextually admissible domain.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'misconceptions','misconception','Misconception clinic',
$mathbody$
Correct the following statements.

**False:** A function must be given by one algebraic formula.

A function may be piecewise, tabular, graphical or verbally specified.

**False:** Different inputs must always produce different outputs.

That property is injectivity, not the definition of function.

**False:** The range and codomain are always identical.

The range may be a proper subset of the codomain.

**False:** Cancelling a factor removes a domain restriction.

For

$$
\frac{x^2-1}{x-1}=x+1
$$

only for $x\ne1$. The original function still excludes $x=1$.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'mastery','application','Mastery practice',
$mathbody$
Without notes:

1. Define a function using domain and codomain.
2. Explain why many-to-one mappings can still be functions.
3. Find the natural domain of
   $$
   \frac{\sqrt{x+4}}{x^2-9}.
   $$
4. Construct two different functions with the same formula but different codomains.
5. Give a relation that fails the vertical-line test and explain precisely why.
6. Find the range of
   $$
   f(x)=2-(x+1)^2.
   $$

A strong answer must include reasoning, not only interval notation.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
A function is a mapping together with structural information:

$$
\text{domain}\to\text{codomain},
$$

with a uniquely determined output for each input.

The key distinctions are:

- formula versus function;
- domain versus codomain;
- codomain versus range;
- mathematical domain versus modelling domain;
- symbolic rule versus graphical or tabular representation.

The next lesson studies the elementary function families that form the working language of calculus.
$mathbody$,160,'draft'
);

-- ============================================================
-- LESSON 2
-- Elementary Function Families
-- ============================================================

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'orientation','orientation','Function families as structural objects',
$mathbody$
Calculus repeatedly returns to a small collection of elementary function families.

The goal is not to memorise isolated formulas. It is to recognise structural properties:

- domain;
- zeros;
- sign;
- symmetry;
- growth;
- boundedness;
- periodicity;
- asymptotic behaviour;
- invertibility.

![Structural behaviour of elementary function families](/academic/math-ug-101/m01/function-families.svg)

These properties often determine the appropriate calculus technique before any derivative or integral is computed.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should be able to:

- manipulate powers and roots;
- factor simple polynomials;
- solve linear and quadratic equations;
- work with exponent laws;
- recognise basic sine and cosine graphs;
- determine function domains.

Diagnostic prompts:

1. Factor $x^2-5x+6$.
2. Simplify $a^3a^{-5}$.
3. Solve $2^x=8$.
4. State the period of $\sin x$.
5. Explain why $1/(x-2)$ is undefined at $x=2$.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'polynomials','theory','Polynomial functions',
$mathbody$
A polynomial has the form

$$
p(x)=a_nx^n+a_{n-1}x^{n-1}+\cdots+a_1x+a_0,
$$

where $a_n\ne0$.

Its degree is $n$.

Every polynomial is defined for all real $x$ and is continuous on $\mathbb R$.

The leading term controls end behaviour. For large $|x|$,

$$
p(x)\sim a_nx^n.
$$

Thus parity of $n$ and sign of $a_n$ determine the broad shape of the tails.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'polynomial-roots','derivation','Zeros, factors & multiplicity',
$mathbody$
The factor theorem states:

$$
p(a)=0
\iff
(x-a)\text{ is a factor of }p(x).
$$

If

$$
p(x)=(x-a)^m q(x),
\qquad q(a)\ne0,
$$

then $a$ is a zero of multiplicity $m$.

Odd multiplicity usually produces a sign change through the root; even multiplicity does not.

For example,

$$
p(x)=(x-1)^2(x+2)
$$

has a double root at $1$ and a simple root at $-2$.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'rational','theory','Rational functions',
$mathbody$
A rational function is a quotient

$$
r(x)=\frac{p(x)}{q(x)},
$$

where $p$ and $q$ are polynomials and $q$ is not identically zero.

The domain excludes zeros of the denominator.

Two distinct phenomena can occur:

1. a factor cancels algebraically, producing a removable hole;
2. a denominator zero remains, often producing a vertical asymptote.

For

$$
r(x)=\frac{x^2-1}{x-1},
$$

the expression simplifies to $x+1$ for $x\ne1$, but the original function still has a hole at $x=1$.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'rational-asymptotic','application','Long-run behaviour of rational functions',
$mathbody$
For

$$
r(x)=\frac{p(x)}{q(x)},
$$

compare polynomial degrees.

If $\deg p<\deg q$, then typically

$$
r(x)\to0
$$

as $|x|\to\infty$.

If $\deg p=\deg q$, the horizontal asymptote is the ratio of leading coefficients.

For example,

$$
\frac{3x^2+1}{2x^2-5}\to\frac32.
$$

If the numerator degree exceeds the denominator degree by one, polynomial division often reveals an oblique asymptote.

These observations will be formalised using limits.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'exponential','theory','Exponential functions',
$mathbody$
For $a>0$ with $a\ne1$,

$$
f(x)=a^x
$$

defines an exponential function.

Its domain is $\mathbb R$ and its range is $(0,\infty)$.

If $a>1$, the function is increasing. If $0<a<1$, it is decreasing.

Exponentials satisfy

$$
a^{x+y}=a^xa^y.
$$

This additive-to-multiplicative property makes them natural models of constant proportional growth and decay.

The base $e$ becomes especially important because its derivative has the simplest possible form.
$mathbody$,70,'draft'
),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'logarithm','theory','Logarithmic functions',
$mathbody$
The logarithm base $a$ is the inverse of the exponential function:

$$
y=\log_a x
\iff
a^y=x.
$$

Its domain is

$$
(0,\infty),
$$

and its range is $\mathbb R$.

Logarithm laws follow from exponent laws:

$$
\log_a(xy)=\log_a x+\log_a y,
$$

$$
\log_a(x^r)=r\log_a x.
$$

The natural logarithm

$$
\ln x=\log_e x
$$

plays a central role in calculus.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'exp-log-inverse','proof','Why exponential and logarithm undo each other',
$mathbody$
Because $\log_a$ is defined as the inverse of $a^x$,

$$
\log_a(a^x)=x
$$

for every real $x$.

Similarly,

$$
a^{\log_a x}=x
$$

for every $x>0$.

These are inverse identities, not algebraic cancellation rules.

The domain conditions matter. The expression $\log_a x$ is not real-valued for $x\le0$.

Later, this inverse relationship will allow derivatives of logarithms to be obtained from derivatives of exponentials.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'trigonometric','theory','Trigonometric functions',
$mathbody$
The fundamental trigonometric functions are defined most naturally using the unit circle.

For an angle $x$ measured in radians,

$$
(\cos x,\sin x)
$$

is the point on the unit circle corresponding to angle $x$.

Consequently,

$$
\sin^2x+\cos^2x=1.
$$

Both sine and cosine are periodic with period $2\pi$:

$$
\sin(x+2\pi)=\sin x,
$$

$$
\cos(x+2\pi)=\cos x.
$$

Radian measure is essential for the clean derivative formulas developed later.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'symmetry','theory','Even and odd symmetry',
$mathbody$
A function is **even** if

$$
f(-x)=f(x).
$$

Its graph is symmetric about the $y$-axis.

A function is **odd** if

$$
f(-x)=-f(x).
$$

Its graph is symmetric about the origin.

Examples:

$$
x^2,\ \cos x
$$

are even, while

$$
x^3,\ \sin x
$$

are odd.

Some functions are neither.

Symmetry can reduce later calculations and reveal structural properties before calculus is applied.
$mathbody$,110,'draft'
),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'growth-comparison','application','Comparing growth rates',
$mathbody$
For large positive $x$, common function families grow at very different rates.

A useful hierarchy is

$$
\log x
\ll
x^\alpha
\ll
a^x
$$

for $\alpha>0$ and $a>1$.

This means logarithmic growth is eventually slower than any positive power, while exponential growth is eventually faster than any fixed power.

A numerical table may obscure this initially. For moderate $x$, constants can dominate. The statement concerns eventual asymptotic behaviour.

Later, limits will make these comparisons precise.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'worked-family','worked_example','Worked example: structural analysis',
$mathbody$
Analyse

$$
f(x)=\frac{e^x}{1+e^x}.
$$

**Domain:** all real numbers, because $1+e^x>0$.

**Range:** since $e^x>0$,

$$
0<\frac{e^x}{1+e^x}<1.
$$

Hence the range is contained in $(0,1)$.

As $x$ becomes very negative, $e^x$ becomes small, so $f(x)$ approaches $0$.

As $x$ becomes very positive,

$$
\frac{e^x}{1+e^x}
=
\frac1{1+e^{-x}}
$$

approaches $1$.

Thus the function has horizontal asymptotes $y=0$ and $y=1$.

This logistic shape appears throughout probability, statistics and mathematical modelling.
$mathbody$,130,'draft'
),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**False:** $\log(x+y)=\log x+\log y$.

The logarithm product law applies to multiplication, not addition.

**False:** $a^x$ can take negative values.

For $a>0$, $a^x>0$ for all real $x$.

**False:** cancelling a common factor always removes a discontinuity.

Cancellation may simplify the formula but does not restore an excluded domain point.

**False:** $\sin x$ means $\sin$ multiplied by $x$.

$\sin$ denotes a function.

**False:** degrees and radians are interchangeable in calculus formulas.

The standard derivative formulas assume radian measure.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'mastery','application','Mastery practice',
$mathbody$
1. Determine the zeros and multiplicities of
   $$
   p(x)=(x+1)^3(x-4)^2.
   $$

2. Explain the domain difference between
   $$
   \frac{x^2-4}{x-2}
   $$
   and $x+2$.

3. Solve
   $$
   5^{2x-1}=125.
   $$

4. Solve
   $$
   \ln(x-1)=2.
   $$

5. State whether each function is even, odd or neither:
   $$
   x^4+x^2,\qquad x^3+x,\qquad x^2+x.
   $$

6. Compare the long-run growth of $\ln x$, $x^3$ and $2^x$.
$mathbody$,150,'draft'
),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
The elementary families should now be recognised by structure rather than by isolated formulas.

Key questions are:

- Where is the function defined?
- Where is it zero?
- Is it bounded?
- Is it symmetric or periodic?
- How does it behave for large input?
- Does it have an inverse?
- What domain restrictions matter?

The next lesson studies composition, inverse functions and transformations, where these families are combined and reorganised.
$mathbody$,160,'draft'
);

-- ============================================================
-- TEACHING INTELLIGENCE · 10 per lesson
-- ============================================================

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Opening diagnostic','diagnostic_question','Ask the learner to define a function without using the word formula. Then ask whether two different inputs may share an output. Use the responses to distinguish function, injectivity and algebraic expression.','draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Domain discipline','teaching_strategy','Before every evaluation or manipulation, ask: what is the domain? Require the learner to preserve exclusions created by denominators, roots and logarithms even after algebraic simplification.','draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Function versus formula','misconception','Explicitly correct the belief that a function is determined by formula alone. Use the same expression x^2 with different domains or codomains and ask which mathematical properties change.','draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Representation switching','teaching_strategy','Move repeatedly among formula, table, graph and verbal rule. Ask what information becomes more visible and what information becomes less visible in each representation.','draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Visual strategy','teaching_strategy','Use the mapping diagram to emphasise uniqueness of output and the graph projection visual to distinguish domain from range. Require verbal interpretation of each diagram rather than passive viewing.','draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Worked-example strategy','teaching_strategy','For domain problems, require a written list of restrictions before combining them. Do not accept an interval answer without showing why each excluded point is excluded.','draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Proof bridge','teaching_strategy','Use range derivations such as completing the square to begin the transition from visual plausibility to mathematical justification. Ask which statement was actually proved.','draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Mastery criterion','teaching_strategy','Mastery requires the learner to define domain, codomain and range precisely, identify non-functions, derive natural domains and move among representations without losing structural information.','draft',80),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Advanced extension','teaching_strategy','For advanced learners, introduce functions as subsets of Cartesian products satisfying existence and uniqueness, then discuss how changing domain or codomain changes injectivity or surjectivity.','draft',90),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=1),'Retrieval sequence','teaching_strategy','Pause after domain, graph and representation sections for short retrieval. Ask the learner to reconstruct definitions without notes and produce one original example and one counterexample.','draft',100),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Opening diagnostic','diagnostic_question','Present x^3, 1/x, 2^x, ln x and sin x. Ask the learner to state each domain, one key structural feature and expected long-run behaviour.','draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Family-first teaching','teaching_strategy','Before algebra, classify the function family. Ask what structural information follows immediately from that classification and which details still require calculation.','draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Polynomial misconception','misconception','Correct the belief that degree alone determines the graph. Degree controls broad end behaviour but coefficients, roots and multiplicities determine detailed shape.','draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Rational-function cue','teaching_strategy','Require the learner to separate removable holes, vertical asymptotes and horizontal or oblique asymptotes. Do not allow all denominator zeros to be labelled identically.','draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Visual strategy','teaching_strategy','Use the family-comparison visual to compare structural features rather than memorise shapes. Ask which features persist under scaling and translation.','draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Inverse bridge','teaching_strategy','Pair exponential and logarithmic statements in both directions. Require explicit domain conditions when using inverse identities.','draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Growth reasoning','teaching_strategy','Before formal limits, use numerical and graphical comparisons to motivate eventual growth hierarchy while warning that finite numerical comparisons do not constitute proof.','draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Mastery criterion','teaching_strategy','Mastery means the learner can identify each elementary family, state its domain and range where standard, analyse symmetry and asymptotic behaviour, and justify structural claims.','draft',80),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Advanced extension','teaching_strategy','For advanced learners, discuss polynomial dominance, rational asymptotics and why logarithm, power and exponential families form an asymptotic hierarchy that will later be formalised by limits.','draft',90),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=2),'Retrieval sequence','teaching_strategy','At the end, give unlabeled graphs or formulas and require classification, domain, symmetry, zeros and long-run behaviour from memory before calculation.','draft',100);

do $verify$
declare
  v_sections integer;
  v_ti integer;
begin
  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number in (1,2);

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number in (1,2);

  if v_sections <> 32 then
    raise exception 'MATH M01 L01-L02 expected 32 sections, found %',v_sections;
  end if;

  if v_ti <> 20 then
    raise exception 'MATH M01 L01-L02 expected 20 TI records, found %',v_ti;
  end if;

  if exists (
    select 1
    from (
      select l.id,count(s.*) as n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      join public.academic_courses c on c.id=m.course_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where c.code='MATH-UG-101'
        and m.module_key='M01'
        and l.lesson_number in (1,2)
      group by l.id
    ) q
    where q.n<>16
  ) then
    raise exception 'MATH M01 L01-L02 section distribution is not 16 per lesson';
  end if;

  if exists (
    select 1
    from (
      select l.id,count(ti.*) as n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      join public.academic_courses c on c.id=m.course_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where c.code='MATH-UG-101'
        and m.module_key='M01'
        and l.lesson_number in (1,2)
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'MATH M01 L01-L02 TI distribution is not 10 per lesson';
  end if;
end;
$verify$;

commit;
