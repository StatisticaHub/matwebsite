-- ============================================================
-- MATH-UG-101
-- M01 · Functions, Real Numbers & Mathematical Reasoning
-- Lessons 4–5 scholarly teaching pack v1
--
-- 32 scholarly sections
-- 20 teaching-intelligence records
-- 4 teaching visuals
--
-- Lifecycle remains draft.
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
      (l.lesson_number=4 and l.slug='math-ug-101-l04' and l.title='Mathematical Statements, Quantifiers & Proof Strategies')
      or
      (l.lesson_number=5 and l.slug='math-ug-101-l05' and l.title='The Real Number Line, Bounds, Supremum & Infimum')
    );

  if v_count<>2 then
    raise exception 'MATH M01 L04-L05 identity gate failed: expected 2 exact lessons, found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number in (4,5);

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number in (4,5);

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M01 L04-L05 requires empty scholarly shells. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (4,215,4,
   'Establish rigorous mathematical language before epsilon-delta analysis. Emphasise implication, equivalence, quantifier order, negation, counterexample and proof architecture.',
   'Translate mathematical statements into logical form, negate quantified claims correctly and construct elementary proofs by direct argument, contrapositive and contradiction.'),
  (5,220,4,
   'Develop order, intervals, boundedness, extrema, supremum and infimum with careful distinction between membership and bounding. Introduce completeness conceptually.',
   'Reason rigorously with intervals and order, distinguish bounds from extrema, determine suprema and infima and explain why least-upper-bound completeness matters.')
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
-- LESSON 4
-- Mathematical Statements, Quantifiers & Proof Strategies
-- ============================================================

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'orientation','orientation','Why calculus needs proof language',
$mathbody$
Calculus begins computationally but soon requires statements such as:

> for every $\varepsilon>0$, there exists $\delta>0$ such that ...

To interpret such definitions correctly, the learner needs precise logical language.

This lesson introduces propositions, implication, equivalence, quantifiers, negation, proof strategies and counterexamples.

![From statements to quantified claims](/academic/math-ug-101/m01/logic-quantifiers.svg)

The aim is not formal logic for its own sake. The aim is to make later analysis definitions readable and provable.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
Check whether the learner can:

- distinguish an example from a proof;
- interpret set membership;
- read algebraic implications;
- identify whether a statement is always true or only sometimes true.

Prompts:

1. Is “$x^2\ge0$ for every real $x$” true?
2. Is “if $x^2=4$, then $x=2$” true?
3. Does checking ten examples prove a universal claim?
4. What would disprove “every prime number is odd”?

The final question should produce the counterexample $2$.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'propositions','theory','Propositions & predicates',
$mathbody$
A **proposition** is a declarative statement that is either true or false.

Examples:

- $2+3=5$;
- every polynomial is continuous.

A **predicate** contains a variable and becomes a proposition only after the variable is specified or quantified.

For example,

$$
P(x): x^2>4
$$

does not have a truth value until $x$ is given or a quantifier is applied.

Thus

$$
P(3)
$$

is true, while

$$
P(1)
$$

is false.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'implication','theory','Implication',
$mathbody$
The statement

$$
P\Longrightarrow Q
$$

means “if $P$ is true, then $Q$ is true”.

To prove an implication directly, assume $P$ and derive $Q$.

For example:

> If $n$ is even, then $n^2$ is even.

Assume

$$
n=2k.
$$

Then

$$
n^2=4k^2=2(2k^2),
$$

which is even.

The proof uses the definition of evenness and follows the logical direction of the implication.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'converse-inverse-contrapositive','theory','Converse, inverse & contrapositive',
$mathbody$
Given

$$
P\Longrightarrow Q,
$$

the **converse** is

$$
Q\Longrightarrow P.
$$

The **inverse** is

$$
\neg P\Longrightarrow\neg Q.
$$

The **contrapositive** is

$$
\neg Q\Longrightarrow\neg P.
$$

The original implication and its contrapositive are logically equivalent.

The converse need not be true.

For example:

> If an integer is divisible by $4$, then it is even.

The converse “if even, then divisible by $4$” is false.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'necessary-sufficient','theory','Necessary and sufficient conditions',
$mathbody$
If

$$
P\Longrightarrow Q,
$$

then:

- $P$ is sufficient for $Q$;
- $Q$ is necessary for $P$.

If both directions hold,

$$
P\Longleftrightarrow Q,
$$

then each condition is necessary and sufficient for the other.

For example,

$$
x=0
\Longrightarrow
x^2=0,
$$

and conversely

$$
x^2=0
\Longrightarrow
x=0.
$$

Therefore

$$
x=0\Longleftrightarrow x^2=0.
$$

The language of necessity and sufficiency appears constantly in theorem hypotheses.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'universal-quantifier','theory','Universal quantification',
$mathbody$
The symbol

$$
\forall
$$

means “for every”.

A statement

$$
\forall x\in A,\ P(x)
$$

claims that $P(x)$ is true for every element of $A$.

To prove a universal statement, take an arbitrary element

$$
x\in A
$$

and prove $P(x)$ without assuming any special property beyond membership in $A$.

One counterexample is enough to disprove a universal statement.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'existential-quantifier','theory','Existential quantification',
$mathbody$
The symbol

$$
\exists
$$

means “there exists”.

A statement

$$
\exists x\in A\text{ such that }P(x)
$$

requires at least one witness.

To prove it, exhibit a valid example.

For example,

$$
\exists x\in\mathbb R\text{ such that }x^2=4
$$

is proved by choosing $x=2$.

To disprove an existential statement, one must show that **no** admissible element satisfies the property.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'negating-quantifiers','derivation','Negating quantified statements',
$mathbody$
Negation reverses the quantifier.

$$
\neg(\forall x,\ P(x))
\Longleftrightarrow
\exists x\text{ such that }\neg P(x).
$$

Similarly,

$$
\neg(\exists x,\ P(x))
\Longleftrightarrow
\forall x,\ \neg P(x).
$$

For example, negate

> every real number has positive square.

The correct negation is

> there exists a real number whose square is not positive.

Indeed, $x=0$ is such an example.

This quantifier reversal is essential in contradiction arguments and epsilon-delta definitions.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'direct-proof','proof','Direct proof',
$mathbody$
To prove

$$
P\Longrightarrow Q
$$

directly:

1. assume $P$;
2. unpack the definitions contained in $P$;
3. perform valid algebraic or logical steps;
4. derive $Q$.

Example:

> The sum of two odd integers is even.

Write

$$
m=2a+1,\qquad n=2b+1.
$$

Then

$$
m+n=2a+2b+2=2(a+b+1),
$$

which is even.

Every line must be justified by a definition or previously established fact.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'contrapositive-proof','proof','Proof by contrapositive',
$mathbody$
Because

$$
P\Longrightarrow Q
$$

is equivalent to

$$
\neg Q\Longrightarrow\neg P,
$$

we may prove the contrapositive instead.

Example:

> If $n^2$ is odd, then $n$ is odd.

The contrapositive is:

> If $n$ is even, then $n^2$ is even.

The latter is immediate from

$$
n=2k
\Longrightarrow
n^2=4k^2.
$$

Contrapositive proof is especially useful when the negation of the conclusion has a convenient algebraic form.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'contradiction','proof','Proof by contradiction',
$mathbody$
To prove a statement $P$ by contradiction:

1. assume $\neg P$;
2. combine that assumption with known facts;
3. derive an impossibility.

A classical example is the irrationality of $\sqrt2$.

Assume

$$
\sqrt2=\frac ab
$$

in lowest terms. Then

$$
a^2=2b^2,
$$

so $a$ is even. Write $a=2k$. Then

$$
b^2=2k^2,
$$

so $b$ is even as well.

Thus $a$ and $b$ share a factor $2$, contradicting the assumption that the fraction was in lowest terms.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'counterexample','application','Counterexamples',
$mathbody$
A universal statement

$$
\forall x,\ P(x)
$$

is disproved by finding one value for which $P(x)$ fails.

For example:

> Every differentiable-looking formula is differentiable everywhere.

A counterexample is

$$
f(x)=|x|,
$$

which is not differentiable at $0$.

Counterexamples are not merely exceptions. They reveal which hypotheses are necessary for a theorem to be true.

Later analysis repeatedly uses carefully chosen counterexamples to separate similar-looking concepts.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'proof-selection','application','Choosing a proof method',
$mathbody$
There is no universal algorithm for proof, but logical structure provides guidance.

![Choosing a proof strategy](/academic/math-ug-101/m01/proof-strategies.svg)

Useful heuristics:

- implication with constructive algebra → try direct proof;
- difficult conclusion but simple negation → try contrapositive;
- impossible configuration or irrationality → contradiction may help;
- universal claim suspected false → search for a counterexample;
- existential claim → look for a witness.

The proof strategy should serve the statement, not replace understanding of it.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** Checking many examples proves a universal theorem.

Examples provide evidence, not proof.

**Incorrect:** The converse of a true implication must be true.

The converse is a separate statement.

**Incorrect:** To negate “for every”, simply insert “not”.

Correct negation changes $\forall$ to $\exists$.

**Incorrect:** Contradiction means finding any strange conclusion.

The contradiction must be logically impossible relative to the assumptions.

**Incorrect:** A counterexample disproves an existential claim.

A counterexample disproves a universal claim.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
Rigorous mathematics separates four tasks:

1. state the claim precisely;
2. identify its logical structure;
3. select an appropriate proof method;
4. justify each inferential step.

The essential language is:

$$
\forall,\qquad
\exists,\qquad
\Longrightarrow,\qquad
\Longleftrightarrow,\qquad
\neg.
$$

The next lesson applies this language to order and boundedness on the real line, introducing supremum, infimum and the completeness idea underlying rigorous analysis.
$mathbody$,160,'draft'
);

-- ============================================================
-- LESSON 5
-- Real Number Line, Bounds, Supremum & Infimum
-- ============================================================

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'orientation','orientation','Order structure of the real numbers',
$mathbody$
Calculus takes place primarily on the real number line.

The real numbers are not merely a collection of decimal expansions. They carry an order relation and a completeness property that make limit arguments possible.

This lesson develops:

- intervals;
- upper and lower bounds;
- maxima and minima;
- supremum and infimum;
- least-upper-bound completeness.

![Bounds on the real line](/academic/math-ug-101/m01/bounds-order.svg)

These ideas will later support convergence, continuity, compactness and rigorous integration.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should be able to:

- use inequality notation;
- translate between inequalities and intervals;
- work with absolute value;
- distinguish set membership from equality.

Prompts:

1. Write $-2<x\le5$ in interval notation.
2. Is $5$ an element of $(-\infty,5)$?
3. Is $7$ an upper bound for $[0,4]$?
4. Is every upper bound a maximum?
5. What does $|x-3|<2$ mean geometrically?

Questions 3 and 4 reveal whether bounding and membership are being confused.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'intervals','theory','Intervals on the real line',
$mathbody$
For real numbers $a<b$:

$$
(a,b)=\{x\in\mathbb R:a<x<b\},
$$

$$
[a,b]=\{x\in\mathbb R:a\le x\le b\}.
$$

Half-open intervals are

$$
[a,b),\qquad (a,b].
$$

Unbounded intervals use infinity only as notation:

$$
(-\infty,a),\qquad [a,\infty).
$$

The symbols $\pm\infty$ are not real endpoints and therefore never receive square brackets.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'absolute-value-intervals','derivation','Absolute value and neighbourhoods',
$mathbody$
The inequality

$$
|x-a|<r
$$

means the distance from $x$ to $a$ is less than $r$.

Equivalently,

$$
a-r<x<a+r.
$$

Thus

$$
|x-a|<r
\Longleftrightarrow
x\in(a-r,a+r).
$$

Similarly,

$$
|x-a|\le r
\Longleftrightarrow
x\in[a-r,a+r].
$$

This language becomes the geometric foundation of epsilon-delta arguments.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'upper-bound','theory','Upper bounds',
$mathbody$
Let $A\subseteq\mathbb R$.

A number $M$ is an **upper bound** for $A$ if

$$
x\le M
$$

for every $x\in A$.

The set $A$ is **bounded above** if at least one such $M$ exists.

An upper bound need not belong to $A$.

For example, if

$$
A=(0,1),
$$

then $1$, $2$ and $100$ are all upper bounds.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'lower-bound','theory','Lower bounds',
$mathbody$
A number $m$ is a **lower bound** for $A$ if

$$
m\le x
$$

for every $x\in A$.

The set is **bounded below** if such an $m$ exists.

For

$$
A=(0,1),
$$

the number $0$ is a lower bound, as are $-1$ and $-20$.

A set is **bounded** if it is bounded both above and below.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'maximum-minimum','theory','Maximum & minimum',
$mathbody$
A number $M$ is the **maximum** of $A$ if:

1. $M\in A$;
2. $x\le M$ for every $x\in A$.

Thus a maximum is an upper bound that actually belongs to the set.

Similarly, $m$ is the minimum if

$$
m\in A
$$

and

$$
m\le x
$$

for every $x\in A$.

For

$$
A=[0,1],
$$

the maximum is $1$ and the minimum is $0$.

For

$$
A=(0,1),
$$

neither exists.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'supremum','theory','Supremum',
$mathbody$
The **supremum** of a set $A$, written

$$
\sup A,
$$

is the least upper bound.

A number $s$ is $\sup A$ if:

1. $s$ is an upper bound:
   $$
   x\le s\quad\forall x\in A;
   $$
2. every smaller number fails to be an upper bound.

Equivalently, if $u$ is any upper bound of $A$, then

$$
s\le u.
$$

A supremum need not belong to the set.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'infimum','theory','Infimum',
$mathbody$
The **infimum** of $A$, written

$$
\inf A,
$$

is the greatest lower bound.

A number $r$ is $\inf A$ if:

1. $r$ is a lower bound;
2. every larger lower bound is impossible.

Equivalently, if $\ell$ is any lower bound of $A$, then

$$
\ell\le r.
$$

As with supremum, the infimum need not belong to the set.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'sup-not-max','worked_example','Worked example: supremum without maximum',
$mathbody$
Consider

$$
A=[0,1).
$$

Every element satisfies

$$
x<1,
$$

so $1$ is an upper bound.

No number smaller than $1$ can be an upper bound, because values of $A$ can be chosen arbitrarily close to $1$.

Therefore

$$
\sup A=1.
$$

However,

$$
1\notin A.
$$

Hence $A$ has no maximum.

![Maximum versus supremum](/academic/math-ug-101/m01/supremum-infimum.svg)
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'epsilon-sup-characterisation','derivation','Approaching the supremum',
$mathbody$
Suppose

$$
s=\sup A.
$$

Then for every $\varepsilon>0$, there exists some $x\in A$ such that

$$
s-\varepsilon<x\le s.
$$

Why?

If no such $x$ existed, then every element of $A$ would satisfy

$$
x\le s-\varepsilon,
$$

making $s-\varepsilon$ an upper bound.

But that contradicts the fact that $s$ is the **least** upper bound.

This is one of the first places where supremum and epsilon language meet directly.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'least-upper-bound','theory','Least-upper-bound property',
$mathbody$
The real numbers satisfy the following completeness principle:

> Every nonempty subset of $\mathbb R$ that is bounded above has a supremum in $\mathbb R$.

This is called the **least-upper-bound property**.

It is not merely a definition. It is a structural property of the real number system.

The rational numbers $\mathbb Q$ do not have this property internally.

For example,

$$
A=\{q\in\mathbb Q:q^2<2\}
$$

is bounded above in $\mathbb Q$, but its least upper bound would be $\sqrt2$, which is not rational.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'completeness-intuition','theory','Why completeness matters',
$mathbody$
Completeness prevents “gaps” in the real number line.

It allows bounded processes to converge to real numbers and underlies major theorems such as:

- monotone convergence of sequences;
- Intermediate Value Theorem;
- Extreme Value Theorem;
- Bolzano-Weierstrass;
- existence arguments throughout analysis.

At this stage, completeness should be understood as a foundational guarantee:

> when a nonempty real set has an upper ceiling, there is a smallest possible real ceiling.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'worked-bounds','worked_example','Worked example: determining bounds',
$mathbody$
Let

$$
A=\left\{\frac{n}{n+1}:n\in\mathbb N\right\}.
$$

The first values are

$$
\frac12,\frac23,\frac34,\frac45,\ldots
$$

For every positive integer $n$,

$$
\frac{n}{n+1}<1.
$$

Thus $1$ is an upper bound.

The values increase toward $1$, so no smaller number can be an upper bound.

Hence

$$
\sup A=1.
$$

But no term equals $1$, so $A$ has no maximum.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** Every bounded-above set has a maximum.

A supremum may exist without being attained.

**Incorrect:** The supremum must belong to the set.

Membership is required for a maximum, not for a supremum.

**Incorrect:** Any upper bound is the supremum.

The supremum is the **least** upper bound.

**Incorrect:** Infinity is a real upper bound.

$\infty$ is notation describing unboundedness, not a real number.

**Incorrect:** Completeness means every sequence converges.

Completeness gives specific existence guarantees under appropriate hypotheses.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),
'synthesis','orientation','Synthesis & transition to limits',
$mathbody$
The central distinctions are:

$$
\text{upper bound}
\ne
\text{maximum},
$$

and

$$
\sup A
$$

need not lie in $A$.

The real numbers are distinguished by completeness: nonempty bounded-above sets possess least upper bounds.

This completes the foundational module.

The next module begins limits and continuity, where absolute-value neighbourhoods, quantifiers, order and completeness become operational rather than merely foundational.
$mathbody$,160,'draft'
);

-- ============================================================
-- TEACHING INTELLIGENCE
-- ============================================================

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Opening diagnostic','diagnostic_question','Ask the learner whether checking many examples proves a theorem, then ask for the negation of “every real x satisfies P(x)”. Use this to identify proof and quantifier misconceptions.','draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Implication discipline','teaching_strategy','For every implication, require the learner to identify hypothesis and conclusion before attempting proof. Keep converse and contrapositive visibly separate.','draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Quantifier order','teaching_strategy','Read quantified statements aloud in ordinary language. Emphasise that changing quantifier order can change meaning completely, preparing for epsilon-delta definitions.','draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Negation misconception','misconception','Correct the common error of negating a universal statement without changing the quantifier. Require symbolic and verbal forms of each negation.','draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Proof architecture','teaching_strategy','Require proofs to begin by stating what is assumed and end by explicitly identifying the desired conclusion. Discourage unexplained chains of algebra.','draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Counterexample strategy','teaching_strategy','When a universal claim looks suspicious, ask which extreme, boundary or degenerate case should be tested first. Train systematic counterexample search rather than random guessing.','draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Visual strategy','teaching_strategy','Use the logic visual to reinforce proposition→predicate→quantifier and the proof-strategy visual to connect logical form with method selection.','draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Mastery criterion','teaching_strategy','Mastery requires correct manipulation of implication and quantifiers, valid negation, proof of short elementary statements and ability to disprove false universal claims with counterexamples.','draft',80),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Advanced extension','teaching_strategy','For advanced learners, discuss vacuous truth, equivalence of implication with contrapositive, and why proof by contradiction is logically tied to excluded middle in classical mathematics.','draft',90),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=4),'Retrieval sequence','teaching_strategy','End with mixed statements requiring classification as universal, existential, implication or equivalence, followed by method selection without solving immediately.','draft',100),

((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Opening diagnostic','diagnostic_question','Ask whether 10 is an upper bound for (0,1), whether 1 is a maximum, and whether a supremum must belong to the set. Use answers to identify bound-versus-extremum confusion.','draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Membership versus bound','misconception','Repeatedly contrast “belongs to the set” with “bounds the set”. A bound is external information; an extremum must be an element.','draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Interval discipline','teaching_strategy','Require translation among inequality, interval and number-line forms. Use endpoint inclusion to reinforce maximum/minimum versus supremum/infimum.','draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Supremum test','teaching_strategy','For a candidate supremum s, require two checks: s is an upper bound, and every smaller number fails to be an upper bound.','draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Epsilon bridge','teaching_strategy','Use the epsilon characterisation of supremum to prepare students for formal analysis. Emphasise that arbitrarily close elements are enough even when the supremum is not attained.','draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Completeness strategy','teaching_strategy','Present completeness as an existence principle, not a computational rule. Contrast R with Q using the set of rationals whose square is less than 2.','draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Visual strategy','teaching_strategy','Use the bound diagram to distinguish external bounds from set membership and the supremum visual to show a least upper bound that is not a maximum.','draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Mastery criterion','teaching_strategy','Mastery requires correct interval notation, identification of upper/lower bounds, distinction between extrema and suprema/infima, and conceptual explanation of least-upper-bound completeness.','draft',80),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Advanced extension','teaching_strategy','For advanced learners, prove uniqueness of supremum and infimum and derive the epsilon-nearness characterisation from the least-upper-bound definition.','draft',90),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=5),'Retrieval sequence','teaching_strategy','Finish with sets presented in symbolic and sequence form. Require bounds, extrema, supremum and infimum from memory, with justification rather than guesses.','draft',100);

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
    and l.lesson_number in (4,5);

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number in (4,5);

  if v_sections<>32 then
    raise exception 'MATH M01 L04-L05 expected 32 sections, found %',v_sections;
  end if;

  if v_ti<>20 then
    raise exception 'MATH M01 L04-L05 expected 20 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
