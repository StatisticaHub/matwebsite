-- ============================================================
-- MAT PROBABILITY SCHOLARLY PACKS v0.1
-- Addition Rule, Multiplication Rule, Conditional Probability,
-- Statistical Independence, Bayes Theorem
-- 30 learning objectives + 50 scholarly content blocks
-- ============================================================

-- Existing concept taxonomy rows are preserved.
-- New scholarly content blocks are inserted as draft for review.

-- ============================================================
-- LEARNING OBJECTIVES
-- ============================================================

-- addition-rule

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'State and interpret the general addition rule for two events and explain why overlapping probability must be subtracted.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Calculate probabilities of unions, complements, neither-event and exactly-one-event statements from event probabilities and intersections.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish mutually exclusive events from overlapping events and diagnose when the simplified addition rule is valid.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Extend the addition rule to three events using inclusion-exclusion and organise multi-event calculations systematically.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Translate verbal probability statements such as at least one, neither and exactly one into unions, intersections and complements.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Check probability calculations for logical consistency using bounds, set identities, simulation and alternative decompositions.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

-- multiplication-rule

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the multiplication rule from conditional probability and interpret it as a factorisation of a joint event.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Calculate joint probabilities using conditional probabilities in dependent and independent settings.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish the general multiplication rule from the independence shortcut and justify which form is appropriate.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use the chain rule to factor intersections of three or more events in a coherent conditioning order.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Model sequential sampling with and without replacement using tree diagrams and conditional multiplication.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Verify joint-probability calculations using alternative conditioning orders, simulation and consistency checks.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

-- conditional-probability

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define conditional probability and explain conditioning as restriction and renormalisation of the probability space.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'conditional-probability'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Calculate conditional probabilities from set information, contingency tables and sequential experiments.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'conditional-probability'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish P(A|B) from P(B|A) and identify denominator errors in verbal and applied probability statements.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'conditional-probability'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive and use the multiplication rule and law of total probability from conditional probability.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'conditional-probability'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Work with conditional complements, partitions and repeated conditioning in multi-stage problems.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'conditional-probability'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret conditioning in diagnostic testing, discrete and continuous models, including the limitation of the elementary ratio when the conditioning event has probability zero.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'conditional-probability'
on conflict (concept_id, objective) do nothing;

-- independence

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define independence of events using factorisation and relate it to unchanged conditional probability when denominators are positive.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish independence from mutual exclusivity and explain why non-trivial mutually exclusive events cannot be independent.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove and use independence relationships involving complements and repeated Bernoulli-type events.',
  'apply',
  30
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish pairwise independence from mutual independence using formal criteria and counterexamples.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Extend independence from events to random variables through factorisation of joint distributions or densities.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish independence from zero covariance and assess empirical evidence of association without confusing sample patterns with theoretical independence.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

-- bayes-theorem

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive Bayes theorem from conditional probability and the multiplication rule.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Bayes theorem with the law of total probability for partitions and competing hypotheses.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret prior, likelihood, evidence and posterior quantities without reversing conditional probabilities.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Solve diagnostic-test and classification problems while accounting explicitly for prevalence or base rates.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use odds and likelihood-ratio forms of Bayes theorem for sequential evidence updating.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect finite-event Bayes theorem to continuous Bayesian inference, posterior prediction and decision-making while identifying common interpretive errors.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- ADDITION-RULE SCHOLARLY CONTENT
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Addition rule: unions, overlap and probability of at least one event
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Addition rule: unions, overlap and probability of at least one event',
  $mat_addition_rule_100$
The **addition rule** calculates the probability that at least one of two events occurs.

For events $A$ and $B$ in a probability space,

$$
P(A\cup B)
=
P(A)+P(B)-P(A\cap B).
$$

The union

$$
A\cup B
$$

contains outcomes that are in $A$, in $B$, or in both.

The intersection

$$
A\cap B
$$

contains outcomes that belong to both events.

## Why subtraction is necessary

If we simply write

$$
P(A)+P(B),
$$

then outcomes in $A\cap B$ are counted once inside $P(A)$ and a second time inside $P(B)$.

Subtracting

$$
P(A\cap B)
$$

removes exactly one copy of the overlap.

The rule is therefore an instance of **inclusion-exclusion**.

## Verbal interpretation

The mathematical expression

$$
P(A\cup B)
$$

usually corresponds to phrases such as:

- $A$ or $B$;
- $A$ or $B$ or both;
- at least one of $A$ and $B$ occurs.

In probability, the word **or** is normally inclusive unless the problem explicitly says "exactly one" or "but not both".

## Basic bounds

Because $A\cap B\subseteq A$ and $A\cap B\subseteq B$,

$$
0\le P(A\cap B)\le \min\{P(A),P(B)\}.
$$

Hence the union must satisfy

$$
\max\{P(A),P(B)\}
\le
P(A\cup B)
\le
\min\{1,P(A)+P(B)\}.
$$

These inequalities provide useful error checks.

The addition rule is not a special computational trick: it is a direct consequence of the structure of sets and the additivity axioms of probability.
  $mat_addition_rule_100$,
  100,
  'draft',
  'foundation',
  3,
  10,
  'Establish precise notation, interpretation and the core mathematical definition.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Addition rule: unions, overlap and probability of at least one event'
  );

-- ------------------------------------------------------------
-- 110 · Deriving the addition rule from disjoint decomposition
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving the addition rule from disjoint decomposition',
  $mat_addition_rule_110$
The addition rule can be derived from the probability axiom that probabilities add over **disjoint** events.

Decompose $A\cup B$ into two non-overlapping pieces:

$$
A\cup B
=
A
\cup
(B\setminus A).
$$

The events $A$ and $B\setminus A$ are disjoint, so

$$
P(A\cup B)
=
P(A)
+
P(B\setminus A).
$$

Now decompose $B$:

$$
B
=
(B\setminus A)
\cup
(A\cap B),
$$

again as a disjoint union.

Therefore,

$$
P(B)
=
P(B\setminus A)
+
P(A\cap B).
$$

Rearranging,

$$
P(B\setminus A)
=
P(B)-P(A\cap B).
$$

Substituting into the first expression gives

$$
P(A\cup B)
=
P(A)+P(B)-P(A\cap B).
$$

## Alternative derivation using indicator functions

Let

$$
I_A=
\begin{cases}
1,&A\text{ occurs},\\
0,&A\text{ does not occur},
\end{cases}
$$

and define $I_B$ similarly.

Pointwise,

$$
I_{A\cup B}
=
I_A+I_B-I_AI_B.
$$

Taking expectations,

$$
E(I_{A\cup B})
=
E(I_A)+E(I_B)-E(I_AI_B).
$$

Since

$$
E(I_A)=P(A),
\qquad
E(I_B)=P(B),
$$

and

$$
E(I_AI_B)=P(A\cap B),
$$

the addition rule follows again.

This second derivation reveals an important connection: probability rules for events correspond to algebraic identities for indicator random variables.
  $mat_addition_rule_110$,
  110,
  'draft',
  'foundation',
  3,
  10,
  'Develop mathematical understanding by deriving the result from earlier probability principles.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Deriving the addition rule from disjoint decomposition'
  );

-- ------------------------------------------------------------
-- 120 · Mutually exclusive events and the dangerous simplified addition rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Mutually exclusive events and the dangerous simplified addition rule',
  $mat_addition_rule_120$
If two events are **mutually exclusive** or **disjoint**, then

$$
A\cap B=\varnothing.
$$

Therefore

$$
P(A\cap B)=0,
$$

and the general addition rule reduces to

$$
P(A\cup B)
=
P(A)+P(B).
$$

This simplified form is valid only when overlap is impossible.

## Example: one die roll

Let

$$
A=\{1,2\}
$$

and

$$
B=\{5,6\}.
$$

Then

$$
A\cap B=\varnothing,
$$

so for a fair die,

$$
P(A\cup B)
=
\frac{2}{6}+\frac{2}{6}
=
\frac{4}{6}.
$$

## Counterexample: overlapping events

Let

$$
A=\{\text{even}\}=\{2,4,6\}
$$

and

$$
B=\{\text{greater than }3\}=\{4,5,6\}.
$$

Then

$$
A\cap B=\{4,6\}.
$$

If we incorrectly add only the marginal probabilities,

$$
P(A)+P(B)
=
\frac{3}{6}+\frac{3}{6}
=
1,
$$

but the true union is

$$
A\cup B=\{2,4,5,6\},
$$

so

$$
P(A\cup B)=\frac{4}{6}.
$$

Using the correct rule,

$$
\frac{3}{6}+\frac{3}{6}-\frac{2}{6}
=
\frac{4}{6}.
$$

## Conceptual warning

Mutual exclusivity is about whether events **can occur together**.

It is not the same as independence.

In fact, if $P(A)>0$ and $P(B)>0$ and the events are mutually exclusive, then they cannot be independent because independence would require

$$
P(A\cap B)=P(A)P(B)>0,
$$

whereas mutual exclusivity gives

$$
P(A\cap B)=0.
$$
  $mat_addition_rule_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Prevent common conceptual errors by contrasting the theorem with carefully chosen counterexamples.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mutually exclusive events and the dangerous simplified addition rule'
  );

-- ------------------------------------------------------------
-- 130 · Complements, neither event and exactly one event
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Complements, neither event and exactly one event',
  $mat_addition_rule_130$
The addition rule becomes especially useful when combined with complements.

## Probability of neither event

"Neither $A$ nor $B$" means

$$
A^c\cap B^c.
$$

By De Morgan's law,

$$
A^c\cap B^c
=
(A\cup B)^c.
$$

Therefore,

$$
P(\text{neither }A\text{ nor }B)
=
1-P(A\cup B).
$$

Substituting the addition rule,

$$
P(\text{neither})
=
1-P(A)-P(B)+P(A\cap B).
$$

## Probability of exactly one event

Exactly one of $A$ and $B$ occurs when either

$$
A\cap B^c
$$

or

$$
A^c\cap B
$$

occurs.

These two events are disjoint, so

$$
P(\text{exactly one})
=
P(A\cap B^c)
+
P(A^c\cap B).
$$

Because

$$
P(A\cap B^c)
=
P(A)-P(A\cap B),
$$

and similarly,

$$
P(A^c\cap B)
=
P(B)-P(A\cap B),
$$

we obtain

$$
P(\text{exactly one})
=
P(A)+P(B)-2P(A\cap B).
$$

## Probability of at least one

"At least one" is simply the union:

$$
P(\text{at least one})
=
P(A\cup B).
$$

If repeated independent events are involved, it is often easier to use the complement:

$$
P(\text{at least one success})
=
1-P(\text{no successes}).
$$

This complement strategy is one of the most useful recurring patterns in elementary probability.
  $mat_addition_rule_130$,
  130,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Connect formal probability results to interpretable applied settings.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Complements, neither event and exactly one event'
  );

-- ------------------------------------------------------------
-- 140 · Inclusion-exclusion for three events and its general structure
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Inclusion-exclusion for three events and its general structure',
  $mat_addition_rule_140$
For three events $A$, $B$ and $C$,

$$
\begin{aligned}
P(A\cup B\cup C)
={}&P(A)+P(B)+P(C)\\
&-P(A\cap B)-P(A\cap C)-P(B\cap C)\\
&+P(A\cap B\cap C).
\end{aligned}
$$

## Why the triple intersection is added back

First, adding

$$
P(A)+P(B)+P(C)
$$

counts observations in pairwise overlaps too many times.

Subtracting all three pairwise intersections corrects those double counts.

However, an outcome in

$$
A\cap B\cap C
$$

was initially counted three times and then subtracted three times, leaving it counted zero times.

It must therefore be added once.

This alternating pattern continues for larger collections.

## General finite inclusion-exclusion principle

For events $A_1,\ldots,A_n$,

$$
P\left(\bigcup_{i=1}^{n}A_i\right)
=
\sum_i P(A_i)
-
\sum_{i<j}P(A_i\cap A_j)
+
\sum_{i<j<k}P(A_i\cap A_j\cap A_k)
-\cdots.
$$

The signs alternate according to the number of events in each intersection.

## Bonferroni / union bound connection

If all overlap terms are ignored, we obtain the useful inequality

$$
P\left(\bigcup_{i=1}^{n}A_i\right)
\le
\sum_{i=1}^{n}P(A_i).
$$

This is the **union bound**.

It may be loose, but it is valid without any independence assumptions and appears widely in probability theory, statistical learning and multiple-testing arguments.
  $mat_addition_rule_140$,
  140,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'State and explain a reusable formal result and its mathematical structure.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Inclusion-exclusion for three events and its general structure'
  );

-- ------------------------------------------------------------
-- 150 · Worked probability-table example: union, overlap, neither and exactly one
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked probability-table example: union, overlap, neither and exactly one',
  $mat_addition_rule_150$
Suppose a study of adults records smoking status $S$ and hypertension $H$.

Assume

$$
P(S)=0.25,
$$

$$
P(H)=0.30,
$$

and

$$
P(S\cap H)=0.10.
$$

## At least one characteristic

Using the addition rule,

$$
P(S\cup H)
=
0.25+0.30-0.10
=
0.45.
$$

Thus $45\%$ of the population has smoking exposure or hypertension or both.

## Neither characteristic

$$
P(S^c\cap H^c)
=
1-0.45
=
0.55.
$$

Thus $55\%$ has neither characteristic.

## Exactly one characteristic

$$
P(\text{exactly one})
=
0.25+0.30-2(0.10)
=
0.35.
$$

We can verify this by separating the two exclusive regions.

Smoking but not hypertension:

$$
P(S\cap H^c)
=
0.25-0.10
=
0.15.
$$

Hypertension but not smoking:

$$
P(S^c\cap H)
=
0.30-0.10
=
0.20.
$$

Hence

$$
0.15+0.20=0.35.
$$

## Internal consistency

The four disjoint cells are

$$
P(S\cap H)=0.10,
$$

$$
P(S\cap H^c)=0.15,
$$

$$
P(S^c\cap H)=0.20,
$$

and

$$
P(S^c\cap H^c)=0.55.
$$

Their probabilities sum to

$$
1.
$$

This partition check is a powerful way to verify calculations.
  $mat_addition_rule_150$,
  150,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Develop reliable problem-solving through a fully reasoned worked example.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked probability-table example: union, overlap, neither and exactly one'
  );

-- ------------------------------------------------------------
-- 160 · Conditional addition rules and probability inside a restricted population
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Conditional addition rules and probability inside a restricted population',
  $mat_addition_rule_160$
Probability rules remain valid after conditioning on an event with positive probability.

If

$$
P(C)>0,
$$

then conditional probability defines a new probability measure

$$
P_C(A)
=
P(A\mid C).
$$

Therefore the ordinary addition rule applies inside the conditioned population:

$$
P(A\cup B\mid C)
=
P(A\mid C)
+
P(B\mid C)
-
P(A\cap B\mid C).
$$

## Interpretation

Suppose $C$ denotes women aged over $65$.

Then the formula calculates the probability of $A$ or $B$ **within that subgroup**, rather than in the original population.

Conditioning changes the reference population but does not invalidate the probability axioms.

## Why this matters

The same algebra can therefore be used in:

- stratified epidemiological analyses;
- subgroup risk calculations;
- conditional reliability problems;
- Bayesian posterior probability spaces;
- probability calculations after partial information is observed.

## Caution

Conditional addition should not mix unconditional and conditional terms.

For example,

$$
P(A\cup B\mid C)
$$

cannot generally be calculated as

$$
P(A)+P(B)-P(A\cap B\mid C).
$$

All terms must refer to the same probability measure unless an explicit derivation justifies otherwise.
  $mat_addition_rule_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Connect foundational probability to higher statistical theory and modern modelling.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditional addition rules and probability inside a restricted population'
  );

-- ------------------------------------------------------------
-- 170 · Indicator variables, expected counts and the addition rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Indicator variables, expected counts and the addition rule',
  $mat_addition_rule_170$
The addition rule can be embedded in random-variable theory through indicator variables.

For an event $A$, define

$$
I_A=
\begin{cases}
1,&A\text{ occurs},\\
0,&A^c\text{ occurs}.
\end{cases}
$$

Then

$$
E(I_A)=P(A).
$$

For two events,

$$
I_{A\cup B}
=
I_A+I_B-I_{A\cap B}.
$$

Taking expectations yields the addition rule.

## Expected number of occurring events

For events $A_1,\ldots,A_n$, define

$$
N=\sum_{i=1}^{n}I_{A_i}.
$$

Then

$$
E(N)
=
\sum_{i=1}^{n}P(A_i),
$$

regardless of whether the events are independent.

This is linearity of expectation.

Notice the distinction:

- the expected **number** of events occurring is a sum of marginal probabilities;
- the probability that **at least one** event occurs requires a union and therefore overlap correction.

## Example

If three adverse events have marginal probabilities

$$
0.10,\quad0.20,\quad0.05,
$$

then the expected count of adverse-event types per person is

$$
0.35,
$$

even if the event types are dependent.

But

$$
P(\text{at least one adverse event})
$$

cannot be determined from those marginals alone without information about overlaps.

This distinction becomes important in epidemiology, reliability and multiple-event risk modelling.
  $mat_addition_rule_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Connect foundational probability to higher statistical theory and modern modelling.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Indicator variables, expected counts and the addition rule'
  );

-- ------------------------------------------------------------
-- 180 · Reproducible verification of the addition rule in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Reproducible verification of the addition rule in R and Python',
  $mat_addition_rule_180$
Simulation can verify the addition rule empirically.

Suppose a fair six-sided die is rolled repeatedly.

Let

$$
A=\{\text{even}\},
$$

and

$$
B=\{\text{result greater than }3\}.
$$

The theoretical values are

$$
P(A)=\frac{3}{6},
\qquad
P(B)=\frac{3}{6},
\qquad
P(A\cap B)=\frac{2}{6}.
$$

Therefore

$$
P(A\cup B)
=
\frac{3}{6}+\frac{3}{6}-\frac{2}{6}
=
\frac{4}{6}.
$$

## R

```r
set.seed(1)
x <- sample(1:6, size = 100000, replace = TRUE)

A <- x %% 2 == 0
B <- x > 3

mean(A)
mean(B)
mean(A & B)
mean(A | B)

mean(A) + mean(B) - mean(A & B)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(1)
x = rng.integers(1, 7, size=100_000)

A = (x % 2 == 0)
B = (x > 3)

A.mean()
B.mean()
(A & B).mean()
(A | B).mean()

A.mean() + B.mean() - (A & B).mean()
```

The simulated union probability should be close to

$$
\frac{4}{6}\approx0.6667.
$$

Simulation does not prove the theorem, but it is useful for checking implementations and building intuition.
  $mat_addition_rule_180$,
  180,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Verify theoretical probability calculations through reproducible computation or simulation.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Reproducible verification of the addition rule in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks: addition rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: addition rule',
  $mat_addition_rule_190$
## Error 1: adding probabilities without checking overlap

The formula

$$
P(A\cup B)=P(A)+P(B)
$$

requires

$$
A\cap B=\varnothing.
$$

Otherwise the intersection must be subtracted.

## Error 2: interpreting "or" as exactly one

In probability,

$$
A\cup B
$$

normally includes the possibility that both events occur.

## Error 3: subtracting the overlap twice

The correct rule subtracts

$$
P(A\cap B)
$$

once.

## Error 4: confusing mutual exclusivity with independence

Disjoint non-zero-probability events are not independent.

## Mastery check 1

If

$$
P(A)=0.4,\quad P(B)=0.5,\quad P(A\cap B)=0.2,
$$

then

$$
P(A\cup B)=0.7.
$$

## Mastery check 2

The probability of neither event is

$$
1-0.7=0.3.
$$

## Mastery check 3

The probability of exactly one event is

$$
0.4+0.5-2(0.2)=0.5.
$$

## Mastery check 4

If two events are mutually exclusive with probabilities $0.3$ and $0.4$, then

$$
P(A\cup B)=0.7.
$$

A strong solution should identify the event operation first, state whether overlap is possible, and then choose the appropriate form of the addition rule.
  $mat_addition_rule_190$,
  190,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Consolidate mastery by identifying common errors and testing conceptual understanding.',
  'Probability learners from advanced secondary through introductory university level.',
  'Set notation, unions, intersections, complements and probability axioms.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'addition-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: addition rule'
  );


-- ============================================================
-- MULTIPLICATION-RULE SCHOLARLY CONTENT
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Multiplication rule: joint probability through conditioning
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Multiplication rule: joint probability through conditioning',
  $mat_multiplication_rule_100$
The **multiplication rule** expresses the probability that two events both occur.

For events $A$ and $B$ with

$$
P(B)>0,
$$

conditional probability is

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}.
$$

Rearranging gives

$$
P(A\cap B)
=
P(A\mid B)P(B).
$$

Similarly, if

$$
P(A)>0,
$$

then

$$
P(A\cap B)
=
P(B\mid A)P(A).
$$

Therefore the same joint probability can be factorised in either conditioning direction:

$$
P(A\cap B)
=
P(A\mid B)P(B)
=
P(B\mid A)P(A).
$$

## Interpretation

The rule can be read sequentially:

> probability that $B$ occurs, multiplied by the probability that $A$ occurs once $B$ is known to have occurred.

The events do not need to be independent.

In fact, the general multiplication rule is specifically designed to handle dependence because the conditional probability can change after earlier information is known.

## Language

The intersection

$$
A\cap B
$$

corresponds to phrases such as:

- $A$ and $B$;
- both events occur;
- $A$ occurs together with $B$.

The multiplication rule is the natural bridge between conditional and joint probability.
  $mat_multiplication_rule_100$,
  100,
  'draft',
  'foundation',
  3,
  10,
  'Establish precise notation, interpretation and the core mathematical definition.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Multiplication rule: joint probability through conditioning'
  );

-- ------------------------------------------------------------
-- 110 · The chain rule for three or more events
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'The chain rule for three or more events',
  $mat_multiplication_rule_110$
The multiplication rule extends to intersections of many events.

For three events,

$$
P(A\cap B\cap C)
=
P(A)P(B\mid A)P(C\mid A\cap B),
$$

provided the conditioning probabilities are well-defined.

## Derivation

First,

$$
P(A\cap B\cap C)
=
P(C\mid A\cap B)P(A\cap B).
$$

Then apply the multiplication rule again:

$$
P(A\cap B)
=
P(B\mid A)P(A).
$$

Substitution yields

$$
P(A\cap B\cap C)
=
P(A)P(B\mid A)P(C\mid A\cap B).
$$

## General chain rule

For events $A_1,\ldots,A_n$,

$$
P\left(\bigcap_{i=1}^{n}A_i\right)
=
P(A_1)
\prod_{j=2}^{n}
P\left(
A_j
\mid
A_1\cap\cdots\cap A_{j-1}
\right).
$$

## Order is flexible

The intersection itself does not depend on order:

$$
A\cap B=B\cap A.
$$

Accordingly,

$$
P(A)P(B\mid A)
=
P(B)P(A\mid B).
$$

For longer chains, different orders give different conditional factors but must produce the same final joint probability.

This provides a useful consistency check and is closely related to factorisations used in graphical models, likelihoods and sequential stochastic processes.
  $mat_multiplication_rule_110$,
  110,
  'draft',
  'foundation',
  3,
  10,
  'Develop mathematical understanding by deriving the result from earlier probability principles.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'The chain rule for three or more events'
  );

-- ------------------------------------------------------------
-- 120 · Independence as a special case of the multiplication rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Independence as a special case of the multiplication rule',
  $mat_multiplication_rule_120$
If $A$ and $B$ are independent, then

$$
P(B\mid A)=P(B)
$$

whenever $P(A)>0$.

Substituting into the multiplication rule gives

$$
P(A\cap B)
=
P(A)P(B).
$$

Thus the familiar product of marginal probabilities is not the general multiplication rule.

It is a **special case requiring independence**.

## Dependent example

Suppose a bag contains $3$ red and $2$ blue balls and two balls are drawn without replacement.

Let

$$
A=\{\text{first ball is red}\},
$$

and

$$
B=\{\text{second ball is red}\}.
$$

Then

$$
P(A)=\frac{3}{5}.
$$

If the first ball was red, only $2$ red balls remain among $4$ balls:

$$
P(B\mid A)=\frac{2}{4}.
$$

Therefore,

$$
P(A\cap B)
=
\frac{3}{5}\cdot\frac{2}{4}
=
\frac{3}{10}.
$$

Incorrectly assuming independence would give

$$
\frac{3}{5}\cdot\frac{3}{5}
=
\frac{9}{25},
$$

which is wrong.

## Lesson

Before multiplying marginal probabilities, ask whether occurrence of the first event changes the probability of the second.

If it does, use the relevant conditional probability.
  $mat_multiplication_rule_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Prevent common conceptual errors by contrasting the theorem with carefully chosen counterexamples.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Independence as a special case of the multiplication rule'
  );

-- ------------------------------------------------------------
-- 130 · Tree diagrams and sequential probability models
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Tree diagrams and sequential probability models',
  $mat_multiplication_rule_130$
Tree diagrams provide a visual representation of repeated multiplication and addition rules.

Each branch represents a conditional probability.

Probabilities multiply **along a path** and mutually exclusive path probabilities add **across paths**.

## Example

Suppose a diagnostic procedure has probability

$$
0.08
$$

of an initial technical failure.

If the initial stage succeeds, a second-stage failure occurs with conditional probability

$$
0.03.
$$

Let

$$
F_1=\{\text{stage 1 fails}\},
$$

and

$$
F_2=\{\text{stage 2 fails}\}.
$$

The probability that stage 1 succeeds and stage 2 then fails is

$$
P(F_1^c\cap F_2)
=
P(F_1^c)P(F_2\mid F_1^c).
$$

Hence

$$
P(F_1^c\cap F_2)
=
0.92(0.03)
=
0.0276.
$$

If overall failure means failure at either stage, the two relevant paths are disjoint:

1. stage 1 fails;
2. stage 1 succeeds and stage 2 fails.

Therefore,

$$
P(\text{overall failure})
=
0.08+0.0276
=
0.1076.
$$

This illustrates the two central tree rules:

- multiply along a sequential path;
- add across disjoint paths leading to the same final event.
  $mat_multiplication_rule_130$,
  130,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Connect formal probability results to interpretable applied settings.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Tree diagrams and sequential probability models'
  );

-- ------------------------------------------------------------
-- 140 · Sampling without replacement and the multiplication rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Sampling without replacement and the multiplication rule',
  $mat_multiplication_rule_140$
Consider a population of $10$ items, of which $4$ are defective and $6$ are acceptable.

Two items are sampled without replacement.

## Both defective

The probability that the first selected item is defective is

$$
\frac{4}{10}.
$$

Given that the first is defective, $3$ defective items remain among $9$ total items:

$$
P(\text{second defective}\mid\text{first defective})
=
\frac{3}{9}.
$$

Therefore,

$$
P(\text{both defective})
=
\frac{4}{10}\frac{3}{9}
=
\frac{2}{15}.
$$

## Exactly one defective

There are two mutually exclusive orders.

Defective then acceptable:

$$
\frac{4}{10}\frac{6}{9}.
$$

Acceptable then defective:

$$
\frac{6}{10}\frac{4}{9}.
$$

Adding the path probabilities,

$$
P(\text{exactly one defective})
=
2\left(\frac{4}{10}\frac{6}{9}\right)
=
\frac{8}{15}.
$$

## Connection to the hypergeometric distribution

The same probability can be calculated combinatorially:

$$
P(X=1)
=
\frac{
\binom{4}{1}\binom{6}{1}
}{
\binom{10}{2}
}
=
\frac{24}{45}
=
\frac{8}{15}.
$$

Sequential multiplication and combinatorial counting are therefore alternative representations of the same probability model.
  $mat_multiplication_rule_140$,
  140,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Develop reliable problem-solving through a fully reasoned worked example.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sampling without replacement and the multiplication rule'
  );

-- ------------------------------------------------------------
-- 150 · Joint distributions as repeated multiplication rules
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Joint distributions as repeated multiplication rules',
  $mat_multiplication_rule_150$
The multiplication rule is the event-level version of factorising joint distributions.

For discrete random variables $X$ and $Y$,

$$
P(X=x,Y=y)
=
P(Y=y\mid X=x)P(X=x).
$$

In probability-mass-function notation,

$$
p_{X,Y}(x,y)
=
p_{Y\mid X}(y\mid x)p_X(x).
$$

For continuous random variables, the analogous density factorisation is

$$
f_{X,Y}(x,y)
=
f_{Y\mid X}(y\mid x)f_X(x),
$$

where the relevant densities exist.

## Higher dimensions

For random variables $X_1,\ldots,X_n$,

$$
f(x_1,\ldots,x_n)
=
f(x_1)
f(x_2\mid x_1)
\cdots
f(x_n\mid x_1,\ldots,x_{n-1}).
$$

This is the density analogue of the event chain rule.

## Why this matters

These factorisations underlie:

- likelihood construction;
- Bayesian networks;
- Markov models;
- time-series models;
- survival and event-history models;
- sequential data generation.

Thus the elementary multiplication rule scales directly into modern statistical modelling.
  $mat_multiplication_rule_150$,
  150,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Connect foundational probability to higher statistical theory and modern modelling.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Joint distributions as repeated multiplication rules'
  );

-- ------------------------------------------------------------
-- 160 · Clinical pathway example with dependent probabilities
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Clinical pathway example with dependent probabilities',
  $mat_multiplication_rule_160$
Suppose $20\%$ of patients entering a pathway have condition $D$:

$$
P(D)=0.20.
$$

Among patients with $D$, suppose $70\%$ show symptom $S$:

$$
P(S\mid D)=0.70.
$$

Among those with both $D$ and $S$, suppose $60\%$ receive an urgent referral $R$:

$$
P(R\mid D\cap S)=0.60.
$$

The probability that a randomly selected patient has $D$, shows $S$, and receives urgent referral is

$$
P(D\cap S\cap R)
=
P(D)
P(S\mid D)
P(R\mid D\cap S).
$$

Therefore,

$$
P(D\cap S\cap R)
=
0.20(0.70)(0.60)
=
0.084.
$$

Thus $8.4\%$ of all entering patients are expected to follow this complete path under the stated model.

## Interpretation caution

The factors are conditional probabilities describing a particular ordering of information.

We must not replace them mechanically with unconditional quantities such as

$$
P(S)
$$

or

$$
P(R)
$$

unless independence or another valid argument justifies the substitution.

The multiplication rule therefore forces the analyst to state exactly what information is known at each stage.
  $mat_multiplication_rule_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop reliable problem-solving through a fully reasoned worked example.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Clinical pathway example with dependent probabilities'
  );

-- ------------------------------------------------------------
-- 170 · Repeated independent trials, reliability and survival products
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Repeated independent trials, reliability and survival products',
  $mat_multiplication_rule_170$
When repeated events are independent, the chain rule simplifies dramatically.

If $A_1,\ldots,A_n$ are mutually independent,

$$
P(A_1\cap\cdots\cap A_n)
=
\prod_{i=1}^{n}P(A_i).
$$

## Repeated success

If each independent trial succeeds with probability $p$, then

$$
P(\text{all }n\text{ trials succeed})
=
p^n.
$$

Similarly,

$$
P(\text{all fail})
=
(1-p)^n.
$$

Therefore,

$$
P(\text{at least one success})
=
1-(1-p)^n.
$$

## Reliability

If independent components must all operate for a series system to function, with component reliabilities $r_1,\ldots,r_n$, then

$$
P(\text{system works})
=
\prod_{i=1}^{n}r_i.
$$

## Survival interpretation

A discrete-time survival probability can be written as a product of conditional survival probabilities:

$$
P(T>k)
=
\prod_{j=1}^{k}
P(T>j\mid T>j-1).
$$

This does not require unconditional independence across time; it is a chain-rule factorisation.

The same multiplication principle therefore links elementary probability to reliability theory and survival analysis.
  $mat_multiplication_rule_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Connect foundational probability to higher statistical theory and modern modelling.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Repeated independent trials, reliability and survival products'
  );

-- ------------------------------------------------------------
-- 180 · Simulation of dependent sequential sampling in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Simulation of dependent sequential sampling in R and Python',
  $mat_multiplication_rule_180$
Consider drawing two balls without replacement from a bag containing $3$ red and $2$ blue balls.

The theoretical probability of two red balls is

$$
\frac{3}{5}\frac{2}{4}
=
0.3.
$$

## R

```r
set.seed(2)

one_trial <- function() {
  draw <- sample(c("R","R","R","B","B"), size = 2, replace = FALSE)
  all(draw == "R")
}

mean(replicate(100000, one_trial()))
```

## Python

```python
import numpy as np

rng = np.random.default_rng(2)
bag = np.array(["R", "R", "R", "B", "B"])

results = []
for _ in range(100_000):
    draw = rng.choice(bag, size=2, replace=False)
    results.append(np.all(draw == "R"))

np.mean(results)
```

The simulated probability should be close to

$$
0.3.
$$

If sampling is changed to **with replacement**, the two draws become independent under the usual model, and the corresponding probability becomes

$$
\frac{3}{5}\frac{3}{5}
=
0.36.
$$

Simulation makes the effect of changing the dependence structure visible.
  $mat_multiplication_rule_180$,
  180,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Verify theoretical probability calculations through reproducible computation or simulation.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Simulation of dependent sequential sampling in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks: multiplication rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: multiplication rule',
  $mat_multiplication_rule_190$
## Error 1: multiplying marginal probabilities without independence

In general,

$$
P(A\cap B)
\ne
P(A)P(B).
$$

The correct general rule is

$$
P(A\cap B)=P(A)P(B\mid A).
$$

## Error 2: using the wrong conditioning direction

Both

$$
P(A)P(B\mid A)
$$

and

$$
P(B)P(A\mid B)
$$

are valid, but the conditional must match the event multiplied before it.

## Error 3: forgetting changing denominators without replacement

After an item is removed, both the numerator and denominator may change.

## Error 4: adding along a tree path

Sequential branch probabilities multiply along a path.

Disjoint path totals add across paths.

## Mastery check

If

$$
P(A)=0.4
$$

and

$$
P(B\mid A)=0.25,
$$

then

$$
P(A\cap B)=0.10.
$$

If additionally

$$
P(B)=0.20,
$$

then

$$
P(A)P(B)=0.08,
$$

so the events are not independent.

A strong solution explicitly identifies whether dependence is present and writes the conditioning order before substituting numbers.
  $mat_multiplication_rule_190$,
  190,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Consolidate mastery by identifying common errors and testing conceptual understanding.',
  'Probability and mathematical-statistics learners studying joint and sequential events.',
  'Conditional probability, intersections and elementary probability rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multiplication-rule'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: multiplication rule'
  );


-- ============================================================
-- CONDITIONAL-PROBABILITY SCHOLARLY CONTENT
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Conditional probability as restriction and renormalisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Conditional probability as restriction and renormalisation',
  $mat_conditional_probability_100$
For events $A$ and $B$ with

$$
P(B)>0,
$$

the conditional probability of $A$ given $B$ is

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}.
$$

Conditioning means that the information "$B$ has occurred" is now treated as known.

The relevant probability space is therefore restricted from the original sample space to $B$.

## Renormalisation

Within $B$, total probability must again equal $1$.

The numerator

$$
P(A\cap B)
$$

measures probability mass belonging to both $A$ and the new reference event $B$.

Dividing by

$$
P(B)
$$

rescales that mass relative to the size of $B$.

Thus

$$
P(B\mid B)=1.
$$

## Finite equally likely interpretation

If outcomes are equally likely,

$$
P(A\mid B)
=
\frac{|A\cap B|}{|B|}.
$$

The denominator is the number of outcomes remaining after conditioning.

## Conditional probability is itself a probability measure

For fixed $B$ with positive probability, define

$$
P_B(A)=P(A\mid B).
$$

Then $P_B$ satisfies the probability axioms.

Therefore complement, addition and inclusion-exclusion rules remain valid inside the conditioned probability space.
  $mat_conditional_probability_100$,
  100,
  'draft',
  'foundation',
  3,
  10,
  'Establish precise notation, interpretation and the core mathematical definition.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditional probability as restriction and renormalisation'
  );

-- ------------------------------------------------------------
-- 110 · Why P(A given B) and P(B given A) answer different questions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why P(A given B) and P(B given A) answer different questions',
  $mat_conditional_probability_110$
Conditional probabilities are directional.

In general,

$$
P(A\mid B)
\ne
P(B\mid A).
$$

The two expressions have different denominators:

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)},
$$

whereas

$$
P(B\mid A)
=
\frac{P(A\cap B)}{P(A)}.
$$

## Diagnostic example

Suppose among $1000$ people:

- $100$ have disease $D$;
- $90$ of those diseased people test positive;
- $180$ people in total test positive.

Then

$$
P(T^+\mid D)
=
\frac{90}{100}
=
0.90.
$$

This is the test sensitivity.

But

$$
P(D\mid T^+)
=
\frac{90}{180}
=
0.50.
$$

This is the probability of disease among those who tested positive.

The numbers are very different because the conditioning populations are different.

## Prosecutor's-fallacy structure

A common reasoning error is to treat a small probability of evidence given innocence,

$$
P(E\mid I),
$$

as though it were the probability of innocence given the evidence,

$$
P(I\mid E).
$$

These are not interchangeable.

Bayes theorem is precisely the mathematical tool for reversing the conditioning direction when the necessary prior information is available.
  $mat_conditional_probability_110$,
  110,
  'draft',
  'foundation',
  3,
  10,
  'Prevent common conceptual errors by contrasting the theorem with carefully chosen counterexamples.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why P(A given B) and P(B given A) answer different questions'
  );

-- ------------------------------------------------------------
-- 120 · Conditional probability from a two-by-two table
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Conditional probability from a two-by-two table',
  $mat_conditional_probability_120$
Consider the table:

| | Disease + | Disease - | Total |
|---|---:|---:|---:|
| Test + | 36 | 64 | 100 |
| Test - | 4 | 196 | 200 |
| Total | 40 | 260 | 300 |

Let $D$ denote disease and $T^+$ a positive test.

## Overall disease probability

$$
P(D)
=
\frac{40}{300}
=
0.1333.
$$

## Joint probability

$$
P(D\cap T^+)
=
\frac{36}{300}
=
0.12.
$$

## Disease given a positive test

Conditioning on $T^+$ changes the denominator to the $100$ positive tests:

$$
P(D\mid T^+)
=
\frac{36}{100}
=
0.36.
$$

## Positive test given disease

Conditioning on $D$ changes the denominator to the $40$ diseased individuals:

$$
P(T^+\mid D)
=
\frac{36}{40}
=
0.90.
$$

The same cell count $36$ appears in both numerators, but the denominators differ.

## Conditional complement

Among positive tests,

$$
P(D^c\mid T^+)
=
1-P(D\mid T^+)
=
0.64.
$$

This table framework is fundamental in diagnostic testing, epidemiology and categorical data analysis.
  $mat_conditional_probability_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop reliable problem-solving through a fully reasoned worked example.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditional probability from a two-by-two table'
  );

-- ------------------------------------------------------------
-- 130 · Deriving the multiplication rule from conditional probability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving the multiplication rule from conditional probability',
  $mat_conditional_probability_130$
Starting from

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)},
\qquad
P(B)>0,
$$

multiply both sides by $P(B)$:

$$
P(A\cap B)
=
P(A\mid B)P(B).
$$

Similarly,

$$
P(A\cap B)
=
P(B\mid A)P(A).
$$

Therefore,

$$
P(A\mid B)P(B)
=
P(B\mid A)P(A).
$$

This identity is the immediate algebraic precursor of Bayes theorem.

## Interpretation

Conditional probability and joint probability are not separate topics.

They are linked by factorisation:

$$
\text{joint}
=
\text{conditional}
\times
\text{marginal}.
$$

## Three events

Repeated application gives

$$
P(A\cap B\cap C)
=
P(A)
P(B\mid A)
P(C\mid A\cap B).
$$

This chain-rule structure allows complex joint events to be assembled from simpler conditional stages.

## Statistical significance

The same idea appears in joint probability mass functions and densities:

$$
f_{X,Y}(x,y)
=
f_{Y\mid X}(y\mid x)f_X(x).
$$

It is one of the core factorisation principles of probability and statistics.
  $mat_conditional_probability_130$,
  130,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Develop mathematical understanding by deriving the result from earlier probability principles.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Deriving the multiplication rule from conditional probability'
  );

-- ------------------------------------------------------------
-- 140 · Law of total probability from a partition
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Law of total probability from a partition',
  $mat_conditional_probability_140$
Suppose events

$$
B_1,\ldots,B_k
$$

form a partition of the sample space:

$$
B_i\cap B_j=\varnothing
\quad(i\ne j),
$$

and

$$
\bigcup_{i=1}^{k}B_i=\Omega.
$$

For any event $A$,

$$
A
=
\bigcup_{i=1}^{k}(A\cap B_i).
$$

The intersections are disjoint, so

$$
P(A)
=
\sum_{i=1}^{k}P(A\cap B_i).
$$

Using the multiplication rule,

$$
P(A\cap B_i)
=
P(A\mid B_i)P(B_i),
$$

provided $P(B_i)>0$.

Therefore,

$$
P(A)
=
\sum_{i=1}^{k}
P(A\mid B_i)P(B_i).
$$

This is the **law of total probability**.

## Interpretation

The unconditional probability of $A$ is a weighted average of subgroup-specific probabilities

$$
P(A\mid B_i),
$$

with weights

$$
P(B_i).
$$

## Statistical connection

This structure appears in:

- standardisation over risk strata;
- mixture distributions;
- missing-data models;
- latent-class models;
- Bayesian evidence calculations.

Bayes theorem uses the same total-probability denominator to reverse conditioning.
  $mat_conditional_probability_140$,
  140,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'State and explain a reusable formal result and its mathematical structure.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Law of total probability from a partition'
  );

-- ------------------------------------------------------------
-- 150 · Conditional complements, unions and repeated conditioning
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Conditional complements, unions and repeated conditioning',
  $mat_conditional_probability_150$
Once a conditioning event $C$ is fixed with

$$
P(C)>0,
$$

ordinary probability identities hold conditionally.

## Complement

$$
P(A^c\mid C)
=
1-P(A\mid C).
$$

## Addition rule

$$
P(A\cup B\mid C)
=
P(A\mid C)
+
P(B\mid C)
-
P(A\cap B\mid C).
$$

## De Morgan's law

$$
P(A^c\cap B^c\mid C)
=
1-P(A\cup B\mid C).
$$

## Repeated conditioning

Expressions such as

$$
P(A\mid B\cap C)
$$

condition on both $B$ and $C$.

They are defined in the elementary event framework when

$$
P(B\cap C)>0.
$$

The denominator becomes

$$
P(B\cap C).
$$

## Important warning

Conditioning is not algebraic cancellation.

For example,

$$
P(A\mid B\cap C)
$$

cannot generally be simplified by "canceling" $B$ or $C$.

Every conditioning expression must be interpreted through the underlying joint event and denominator.

This discipline is particularly important in causal inference, longitudinal data and hierarchical probability models.
  $mat_conditional_probability_150$,
  150,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Connect formal probability results to interpretable applied settings.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditional complements, unions and repeated conditioning'
  );

-- ------------------------------------------------------------
-- 160 · Conditioning on probability-zero events: why continuous models need a broader framework
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Conditioning on probability-zero events: why continuous models need a broader framework',
  $mat_conditional_probability_160$
The elementary definition

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}
$$

requires

$$
P(B)>0.
$$

This creates an important issue in continuous probability models.

If $X$ is a continuous random variable, then usually

$$
P(X=x)=0
$$

for every exact value $x$.

Yet statistical theory routinely uses expressions such as

$$
f_{Y\mid X}(y\mid x).
$$

## Conditional densities

When a joint density exists,

$$
f_{Y\mid X}(y\mid x)
=
\frac{
f_{X,Y}(x,y)
}{
f_X(x)
},
$$

for values where

$$
f_X(x)>0.
$$

This is a density-level analogue of the event formula.

## Deeper measure-theoretic perspective

More generally, conditional expectation and **regular conditional distributions** provide a mathematically rigorous way to condition on information even when individual conditioning events have probability zero.

At an introductory level, the key lesson is:

- the elementary ratio definition is sufficient for positive-probability events;
- continuous conditioning requires density or more general conditional-distribution machinery.

This distinction prevents the incorrect expression

$$
\frac{P(Y\le y,\ X=x)}{P(X=x)}
$$

from being used when both numerator and denominator are zero.
  $mat_conditional_probability_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Clarify where elementary formulas require refinement and introduce the correct advanced framework.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditioning on probability-zero events: why continuous models need a broader framework'
  );

-- ------------------------------------------------------------
-- 170 · Conditional probability in diagnostic testing: sensitivity, specificity and predictive values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Conditional probability in diagnostic testing: sensitivity, specificity and predictive values',
  $mat_conditional_probability_170$
Diagnostic testing contains several conditional probabilities that answer different questions.

Let $D$ denote disease and $T^+$ a positive test.

## Sensitivity

$$
P(T^+\mid D).
$$

This asks:

> among diseased individuals, what proportion test positive?

## Specificity

$$
P(T^-\mid D^c).
$$

This asks:

> among non-diseased individuals, what proportion test negative?

## Positive predictive value

$$
P(D\mid T^+).
$$

This asks:

> among those who test positive, what proportion truly have disease?

## Negative predictive value

$$
P(D^c\mid T^-).
$$

Predictive values depend strongly on disease prevalence.

A test can have high sensitivity and specificity while producing a modest positive predictive value in a low-prevalence population.

## Why

Sensitivity and specificity condition on true disease status.

Predictive values condition on the observed test result.

Reversing the condition changes the denominator and therefore changes the probability.

Bayes theorem connects these quantities formally.
  $mat_conditional_probability_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Connect formal probability results to interpretable applied settings.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditional probability in diagnostic testing: sensitivity, specificity and predictive values'
  );

-- ------------------------------------------------------------
-- 180 · Reproducible conditional-probability calculations in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Reproducible conditional-probability calculations in R and Python',
  $mat_conditional_probability_180$
Suppose the counts are:

| | Disease + | Disease - |
|---|---:|---:|
| Test + | 36 | 64 |
| Test - | 4 | 196 |

## R

```r
tab <- matrix(
  c(36, 64, 4, 196),
  nrow = 2,
  byrow = TRUE
)

# P(Disease | Test+)
36 / (36 + 64)

# P(Test+ | Disease)
36 / (36 + 4)

# Row-conditional proportions
prop.table(tab, margin = 1)

# Column-conditional proportions
prop.table(tab, margin = 2)
```

The choice of `margin` changes the conditioning denominator.

## Python

```python
import numpy as np

tab = np.array([
    [36, 64],
    [4, 196]
])

p_disease_given_positive = 36 / tab[0, :].sum()
p_positive_given_disease = 36 / tab[:, 0].sum()

p_disease_given_positive
p_positive_given_disease
```

## Simulation check

Conditional probabilities can also be estimated empirically by selecting only observations satisfying the conditioning event and computing the proportion that also satisfy the target event.

This filtering interpretation is intuitive, but the analyst must ensure that the filtered sample corresponds exactly to the mathematical conditioning event.
  $mat_conditional_probability_180$,
  180,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Verify theoretical probability calculations through reproducible computation or simulation.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Reproducible conditional-probability calculations in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks: conditional probability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: conditional probability',
  $mat_conditional_probability_190$
## Error 1: keeping the original denominator

Conditioning changes the reference population.

For

$$
P(A\mid B),
$$

the denominator is based on $B$.

## Error 2: reversing the condition

$$
P(A\mid B)
$$

and

$$
P(B\mid A)
$$

are generally different.

## Error 3: ignoring the requirement P(B)>0

The elementary event formula is undefined when

$$
P(B)=0.
$$

## Error 4: treating conditioning as causation

A difference between

$$
P(A\mid B)
$$

and

$$
P(A)
$$

shows statistical dependence, not automatically a causal effect of $B$ on $A$.

## Mastery check

If

$$
P(A\cap B)=0.12
$$

and

$$
P(B)=0.30,
$$

then

$$
P(A\mid B)=0.40.
$$

If additionally

$$
P(A)=0.20,
$$

then

$$
P(B\mid A)
=
\frac{0.12}{0.20}
=
0.60.
$$

A strong solution always states the conditioning event in words and verifies that the denominator matches that event.
  $mat_conditional_probability_190$,
  190,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Consolidate mastery by identifying common errors and testing conceptual understanding.',
  'University, health-science, economics and data-science learners.',
  'Events, intersections, probability axioms and basic fractions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'conditional-probability'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: conditional probability'
  );


-- ============================================================
-- INDEPENDENCE SCHOLARLY CONTENT
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Statistical independence of events: factorisation and conditional invariance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Statistical independence of events: factorisation and conditional invariance',
  $mat_independence_100$
Events $A$ and $B$ are **independent** if

$$
P(A\cap B)
=
P(A)P(B).
$$

This factorisation is the most general elementary definition because it remains meaningful even if one event has probability zero.

If

$$
P(B)>0,
$$

independence is equivalent to

$$
P(A\mid B)=P(A).
$$

Likewise, if

$$
P(A)>0,
$$

it is equivalent to

$$
P(B\mid A)=P(B).
$$

## Interpretation

Independence means that learning whether one event occurred does not change the probability assigned to the other.

It does **not** mean that the events cannot occur together.

Indeed, if both have positive probability and are independent, then

$$
P(A\cap B)=P(A)P(B)>0.
$$

## Symmetry

Independence is symmetric:

$$
A\perp B
\quad\Longleftrightarrow\quad
B\perp A.
$$

## Model versus observed data

Independence is a property of a probability model or data-generating process.

A finite dataset may show random deviations from perfect factorisation even when the underlying variables are independent.

Conversely, an observed sample that appears approximately factorised does not prove theoretical independence.
  $mat_independence_100$,
  100,
  'draft',
  'foundation',
  3,
  10,
  'Establish precise notation, interpretation and the core mathematical definition.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Statistical independence of events: factorisation and conditional invariance'
  );

-- ------------------------------------------------------------
-- 110 · Independence versus mutual exclusivity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Independence versus mutual exclusivity',
  $mat_independence_110$
Mutual exclusivity and independence express very different relationships.

## Mutual exclusivity

Events $A$ and $B$ are mutually exclusive if

$$
A\cap B=\varnothing.
$$

Thus

$$
P(A\cap B)=0.
$$

Occurrence of one event makes the other impossible.

## Independence

Independent events satisfy

$$
P(A\cap B)=P(A)P(B).
$$

If

$$
P(A)>0
\quad\text{and}\quad
P(B)>0,
$$

then

$$
P(A)P(B)>0.
$$

Therefore two non-trivial mutually exclusive events cannot be independent.

## Example

On a single fair die roll, let

$$
A=\{1\},
\qquad
B=\{2\}.
$$

Then

$$
P(A)=P(B)=\frac16,
$$

but

$$
P(A\cap B)=0.
$$

Independence would require

$$
\frac16\cdot\frac16
=
\frac1{36},
$$

which is not zero.

## Edge case

If one event has probability zero, it is independent of every event under the factorisation definition because

$$
P(A\cap B)=0=P(A)P(B).
$$

This illustrates why careful definitions matter.
  $mat_independence_110$,
  110,
  'draft',
  'foundation',
  3,
  10,
  'Prevent common conceptual errors by contrasting the theorem with carefully chosen counterexamples.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Independence versus mutual exclusivity'
  );

-- ------------------------------------------------------------
-- 120 · Independence of complements
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Independence of complements',
  $mat_independence_120$
If $A$ and $B$ are independent, then their complements inherit corresponding independence relationships.

Suppose

$$
P(A\cap B)=P(A)P(B).
$$

We show that $A^c$ and $B$ are independent.

Because

$$
B=(A\cap B)\cup(A^c\cap B),
$$

with disjoint pieces,

$$
P(B)
=
P(A\cap B)
+
P(A^c\cap B).
$$

Therefore,

$$
P(A^c\cap B)
=
P(B)-P(A\cap B).
$$

Using independence,

$$
P(A^c\cap B)
=
P(B)-P(A)P(B).
$$

Factorising,

$$
P(A^c\cap B)
=
[1-P(A)]P(B).
$$

Since

$$
1-P(A)=P(A^c),
$$

we obtain

$$
P(A^c\cap B)
=
P(A^c)P(B).
$$

Thus $A^c$ and $B$ are independent.

By analogous arguments:

$$
A\perp B^c,
$$

and

$$
A^c\perp B^c.
$$

These properties are useful when calculating repeated successes, failures and complementary reliability events.
  $mat_independence_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Provide a rigorous proof and show how the result can be reused.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Independence of complements'
  );

-- ------------------------------------------------------------
-- 130 · Pairwise independence does not imply mutual independence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Pairwise independence does not imply mutual independence',
  $mat_independence_130$
For three events, **pairwise independence** requires

$$
P(A\cap B)=P(A)P(B),
$$

$$
P(A\cap C)=P(A)P(C),
$$

and

$$
P(B\cap C)=P(B)P(C).
$$

**Mutual independence** additionally requires

$$
P(A\cap B\cap C)
=
P(A)P(B)P(C),
$$

and, more generally, factorisation for every non-empty subcollection.

## Classic counterexample

Toss two fair coins.

Let

$$
A=\{\text{first coin is heads}\},
$$

$$
B=\{\text{second coin is heads}\},
$$

and

$$
C=\{\text{both coins show the same result}\}.
$$

Each event has probability

$$
\frac12.
$$

We have

$$
P(A\cap B)=\frac14=P(A)P(B),
$$

and similarly

$$
P(A\cap C)=\frac14,
\qquad
P(B\cap C)=\frac14.
$$

Thus the events are pairwise independent.

But if $A$ and $B$ both occur, then the outcome is HH, so $C$ must occur.

Therefore,

$$
P(A\cap B\cap C)=\frac14,
$$

whereas mutual independence would require

$$
\frac12\cdot\frac12\cdot\frac12
=
\frac18.
$$

Hence pairwise independence does not imply mutual independence.
  $mat_independence_130$,
  130,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Prevent common conceptual errors by contrasting the theorem with carefully chosen counterexamples.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pairwise independence does not imply mutual independence'
  );

-- ------------------------------------------------------------
-- 140 · Independence of random variables through joint factorisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Independence of random variables through joint factorisation',
  $mat_independence_140$
Random variables $X$ and $Y$ are independent if their joint distribution factorises into the product of their marginal distributions.

For discrete variables,

$$
p_{X,Y}(x,y)
=
p_X(x)p_Y(y)
$$

for all relevant $x$ and $y$.

For continuous variables with joint density,

$$
f_{X,Y}(x,y)
=
f_X(x)f_Y(y)
$$

for all relevant points, up to the usual almost-everywhere qualification.

## Distribution-function definition

A general definition is

$$
P(X\le x,\ Y\le y)
=
P(X\le x)P(Y\le y)
$$

for all real $x$ and $y$.

## Consequence

If $X$ and $Y$ are independent and $g$ and $h$ are measurable functions, then

$$
g(X)
$$

and

$$
h(Y)
$$

are also independent.

## Expectation factorisation

Under suitable integrability conditions,

$$
E[g(X)h(Y)]
=
E[g(X)]E[h(Y)].
$$

In particular,

$$
E(XY)=E(X)E(Y),
$$

when the expectations exist.

This immediately implies zero covariance for independent square-integrable variables.
  $mat_independence_140$,
  140,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Establish precise notation, interpretation and the core mathematical definition.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Independence of random variables through joint factorisation'
  );

-- ------------------------------------------------------------
-- 150 · Independence versus zero covariance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Independence versus zero covariance',
  $mat_independence_150$
If $X$ and $Y$ are independent and have finite second moments, then

$$
\operatorname{Cov}(X,Y)=0.
$$

However, the converse is false in general.

## Counterexample

Let $X$ be uniformly distributed on

$$
\{-1,0,1\},
$$

and define

$$
Y=X^2.
$$

Then $Y$ is completely determined by $X$, so the variables are certainly not independent.

Because the distribution of $X$ is symmetric,

$$
E(X)=0.
$$

Also,

$$
XY=X^3,
$$

and symmetry gives

$$
E(X^3)=0.
$$

Therefore,

$$
\operatorname{Cov}(X,Y)
=
E(XY)-E(X)E(Y)
=
0.
$$

Thus zero covariance can coexist with strong nonlinear dependence.

## Special case

For jointly Gaussian random variables, zero covariance does imply independence.

This is a special property of the multivariate normal family, not a universal rule.

The distinction is essential in statistical modelling, where correlation captures only a restricted form of dependence.
  $mat_independence_150$,
  150,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Prevent common conceptual errors by contrasting the theorem with carefully chosen counterexamples.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Independence versus zero covariance'
  );

-- ------------------------------------------------------------
-- 160 · Functions, sums and products of independent random variables
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Functions, sums and products of independent random variables',
  $mat_independence_160$
Independence is preserved under separate transformations.

If $X$ and $Y$ are independent, then for measurable functions $g$ and $h$,

$$
g(X)
\quad\text{and}\quad
h(Y)
$$

are independent.

## Variance of a sum

If $X$ and $Y$ are independent with finite variances, then

$$
\operatorname{Cov}(X,Y)=0.
$$

Hence

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)
+
\operatorname{Var}(Y).
$$

More generally, for mutually independent $X_1,\ldots,X_n$,

$$
\operatorname{Var}\left(\sum_{i=1}^{n}X_i\right)
=
\sum_{i=1}^{n}\operatorname{Var}(X_i).
$$

## Moment-generating functions

When moment-generating functions exist near zero and $X$ and $Y$ are independent,

$$
M_{X+Y}(t)
=
M_X(t)M_Y(t).
$$

This product property is a powerful tool for deriving distributions of sums.

## Caution

The variance-addition rule requires zero covariance; independence is a sufficient condition.

The full distributional convolution of sums also relies on the joint structure, not merely on matching marginal distributions.
  $mat_independence_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'State and explain a reusable formal result and its mathematical structure.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Functions, sums and products of independent random variables'
  );

-- ------------------------------------------------------------
-- 170 · Independent Bernoulli trials and the binomial model
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Independent Bernoulli trials and the binomial model',
  $mat_independence_170$
A central application of independence is the Bernoulli-trial model.

Suppose trials

$$
X_1,\ldots,X_n
$$

are independent and identically distributed with

$$
P(X_i=1)=p,
$$

and

$$
P(X_i=0)=1-p.
$$

Let

$$
S_n=\sum_{i=1}^{n}X_i.
$$

Then

$$
S_n\sim\operatorname{Binomial}(n,p).
$$

## Probability of a specific sequence

A sequence with $k$ successes and $n-k$ failures has probability

$$
p^k(1-p)^{n-k}
$$

because independence allows multiplication.

## Number of such sequences

There are

$$
\binom{n}{k}
$$

ways to choose which $k$ trials are successes.

Therefore,

$$
P(S_n=k)
=
\binom{n}{k}
p^k(1-p)^{n-k}.
$$

The binomial formula is therefore built directly from:

1. independent multiplication across trials;
2. combinatorial counting of equivalent sequences.

If trial probabilities change or dependence is introduced, the binomial model may no longer apply.
  $mat_independence_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Connect formal probability results to interpretable applied settings.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Independent Bernoulli trials and the binomial model'
  );

-- ------------------------------------------------------------
-- 180 · Empirical checks of independence in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Empirical checks of independence in R and Python',
  $mat_independence_180$
Theoretical independence is a model property, but sample data can be examined for evidence of association.

Suppose a two-by-two table records events $A$ and $B$.

Under independence, expected cell probabilities satisfy

$$
P(A\cap B)=P(A)P(B).
$$

## R

```r
tab <- matrix(
  c(40, 60,
    80, 120),
  nrow = 2,
  byrow = TRUE
)

prop.table(tab)

chisq.test(tab)
```

A chi-square test can assess evidence against an independence model in categorical data.

## Python

```python
import numpy as np
from scipy.stats import chi2_contingency

tab = np.array([
    [40, 60],
    [80, 120]
])

chi2, p, dof, expected = chi2_contingency(tab)

chi2, p, dof, expected
```

## Interpretation caution

Failure to reject an independence hypothesis does not prove exact independence.

A small sample may have little power to detect dependence.

Conversely, a very large sample can identify small departures from independence that may have limited practical importance.

Statistical evidence, effect size and scientific context should be interpreted together.
  $mat_independence_180$,
  180,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Verify theoretical probability calculations through reproducible computation or simulation.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Empirical checks of independence in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks: statistical independence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: statistical independence',
  $mat_independence_190$
## Error 1: independence means cannot happen together

That describes mutual exclusivity, not independence.

## Error 2: multiplying probabilities automatically

The shortcut

$$
P(A\cap B)=P(A)P(B)
$$

requires independence.

## Error 3: pairwise independence implies mutual independence

This is false for three or more events.

## Error 4: zero correlation means independence

Zero covariance does not generally imply independence.

## Error 5: no significant association proves independence

A non-significant sample result is not proof of the exact theoretical factorisation.

## Mastery check

If

$$
P(A)=0.4,
\qquad
P(B)=0.5,
$$

and

$$
P(A\cap B)=0.20,
$$

then

$$
P(A)P(B)=0.20,
$$

so the events satisfy the factorisation criterion for independence.

If instead

$$
P(A\cap B)=0.10,
$$

they are dependent.

A strong analysis states the exact independence definition being used and distinguishes model structure from sample evidence.
  $mat_independence_190$,
  190,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Consolidate mastery by identifying common errors and testing conceptual understanding.',
  'University probability, statistics and quantitative-science learners.',
  'Conditional probability, intersections, random variables and covariance for advanced blocks.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'independence'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: statistical independence'
  );


-- ============================================================
-- BAYES-THEOREM SCHOLARLY CONTENT
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Bayes theorem: reversing conditional probabilities
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Bayes theorem: reversing conditional probabilities',
  $mat_bayes_theorem_100$
For events $A$ and $B$ with positive relevant probabilities,

$$
P(A\mid B)
=
\frac{P(B\mid A)P(A)}{P(B)}.
$$

This is **Bayes theorem**.

It follows from the two factorisations of the joint event:

$$
P(A\cap B)
=
P(A\mid B)P(B),
$$

and

$$
P(A\cap B)
=
P(B\mid A)P(A).
$$

Equating them gives

$$
P(A\mid B)P(B)
=
P(B\mid A)P(A),
$$

and dividing by $P(B)$ yields Bayes theorem.

## Interpretation

Bayes theorem converts:

$$
P(B\mid A)
$$

into

$$
P(A\mid B),
$$

but only by incorporating the marginal probability

$$
P(A)
$$

and the evidence probability

$$
P(B).
$$

## Core components

In Bayesian language:

- $P(A)$ is a **prior probability**;
- $P(B\mid A)$ is a **likelihood** for the observed evidence;
- $P(B)$ is the **evidence** or normalising constant;
- $P(A\mid B)$ is the **posterior probability**.

Bayes theorem does not create information from nothing.

It combines prior information and the probability of observed evidence under competing possibilities.
  $mat_bayes_theorem_100$,
  100,
  'draft',
  'foundation',
  3,
  10,
  'State and explain a reusable formal result and its mathematical structure.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bayes theorem: reversing conditional probabilities'
  );

-- ------------------------------------------------------------
-- 110 · General Bayes theorem with a partition and total probability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'General Bayes theorem with a partition and total probability',
  $mat_bayes_theorem_110$
Suppose

$$
A_1,\ldots,A_k
$$

form a partition of the sample space, with

$$
P(A_i)>0.
$$

For an observed event $B$ with

$$
P(B)>0,
$$

Bayes theorem gives

$$
P(A_j\mid B)
=
\frac{
P(B\mid A_j)P(A_j)
}{
P(B)
}.
$$

The denominator can be expanded using the law of total probability:

$$
P(B)
=
\sum_{i=1}^{k}
P(B\mid A_i)P(A_i).
$$

Therefore,

$$
P(A_j\mid B)
=
\frac{
P(B\mid A_j)P(A_j)
}{
\sum_{i=1}^{k}
P(B\mid A_i)P(A_i)
}.
$$

## Interpretation

The numerator measures the joint support for hypothesis $A_j$ and evidence $B$.

The denominator sums corresponding support over all mutually exclusive competing hypotheses.

Therefore the posterior probabilities satisfy

$$
\sum_{j=1}^{k}P(A_j\mid B)=1.
$$

This partition form is the natural framework for diagnostic classification, competing causes and finite Bayesian hypothesis models.
  $mat_bayes_theorem_110$,
  110,
  'draft',
  'foundation',
  3,
  10,
  'Develop mathematical understanding by deriving the result from earlier probability principles.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'General Bayes theorem with a partition and total probability'
  );

-- ------------------------------------------------------------
-- 120 · Diagnostic testing and the base-rate effect
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Diagnostic testing and the base-rate effect',
  $mat_bayes_theorem_120$
Suppose disease prevalence is

$$
P(D)=0.01.
$$

A test has sensitivity

$$
P(T^+\mid D)=0.95
$$

and specificity

$$
P(T^-\mid D^c)=0.90.
$$

Therefore the false-positive probability is

$$
P(T^+\mid D^c)=0.10.
$$

## Total probability of a positive test

$$
P(T^+)
=
P(T^+\mid D)P(D)
+
P(T^+\mid D^c)P(D^c).
$$

Substituting,

$$
P(T^+)
=
0.95(0.01)
+
0.10(0.99).
$$

Thus

$$
P(T^+)
=
0.0095+0.099
=
0.1085.
$$

## Posterior disease probability

Bayes theorem gives

$$
P(D\mid T^+)
=
\frac{
0.95(0.01)
}{
0.1085
}.
$$

Therefore,

$$
P(D\mid T^+)
\approx
0.0876.
$$

So despite $95\%$ sensitivity, the probability of disease after one positive test is only about $8.8\%$ in this low-prevalence setting.

## Lesson

Predictive value depends strongly on the **base rate**.

Ignoring prevalence is one of the most important practical errors in probabilistic reasoning.
  $mat_bayes_theorem_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop reliable problem-solving through a fully reasoned worked example.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Diagnostic testing and the base-rate effect'
  );

-- ------------------------------------------------------------
-- 130 · Bayes theorem in odds form and likelihood ratios
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Bayes theorem in odds form and likelihood ratios',
  $mat_bayes_theorem_130$
Bayes theorem can be written in odds form.

For hypothesis $H$ and evidence $E$,

$$
\frac{
P(H\mid E)
}{
P(H^c\mid E)
}
=
\frac{
P(E\mid H)
}{
P(E\mid H^c)
}
\cdot
\frac{
P(H)
}{
P(H^c)
}.
$$

Define prior odds

$$
O(H)
=
\frac{P(H)}{1-P(H)}.
$$

Define posterior odds

$$
O(H\mid E)
=
\frac{P(H\mid E)}{1-P(H\mid E)}.
$$

The likelihood ratio is

$$
LR
=
\frac{
P(E\mid H)
}{
P(E\mid H^c)
}.
$$

Then

$$
O(H\mid E)
=
LR\times O(H).
$$

## Diagnostic likelihood ratios

For a positive diagnostic result,

$$
LR^+
=
\frac{\text{sensitivity}}{1-\text{specificity}}.
$$

For a negative result,

$$
LR^-
=
\frac{1-\text{sensitivity}}{\text{specificity}}.
$$

## Why odds form matters

The odds representation turns Bayesian updating into multiplication.

This makes sequential evidence especially transparent and is widely used in diagnostic medicine, forensic reasoning and evidence synthesis.
  $mat_bayes_theorem_130$,
  130,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Develop mathematical understanding by deriving the result from earlier probability principles.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bayes theorem in odds form and likelihood ratios'
  );

-- ------------------------------------------------------------
-- 140 · Sequential Bayesian updating with multiple pieces of evidence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Sequential Bayesian updating with multiple pieces of evidence',
  $mat_bayes_theorem_140$
Bayesian updating can be repeated as new evidence arrives.

Suppose initial prior odds for hypothesis $H$ are

$$
O_0.
$$

After evidence $E_1$ with likelihood ratio $LR_1$,

$$
O_1
=
LR_1O_0.
$$

If a second piece of evidence $E_2$ arrives and its likelihood contribution is appropriately specified conditional on the earlier information, then

$$
O_2
=
LR_2O_1.
$$

Thus

$$
O_2
=
LR_2LR_1O_0.
$$

## Conditional independence simplification

If pieces of evidence are conditionally independent given $H$ and also conditionally independent given $H^c$, then their joint likelihood ratio factorises:

$$
LR(E_1,E_2)
=
LR(E_1)LR(E_2).
$$

Without such assumptions, simply multiplying marginal likelihood ratios can be wrong.

## Posterior-to-prior recursion

After one update, the posterior becomes the prior for the next stage.

This recursive structure is foundational in:

- sequential diagnosis;
- filtering;
- Bayesian monitoring;
- online learning;
- adaptive decision systems.
  $mat_bayes_theorem_140$,
  140,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Connect formal probability results to interpretable applied settings.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sequential Bayesian updating with multiple pieces of evidence'
  );

-- ------------------------------------------------------------
-- 150 · Bayes theorem for parameter inference: prior, likelihood and posterior
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bayes theorem for parameter inference: prior, likelihood and posterior',
  $mat_bayes_theorem_150$
Bayesian statistical inference treats an unknown parameter as uncertain and represents that uncertainty probabilistically.

Let $\theta$ denote an unknown parameter and $y$ observed data.

Bayes theorem is written schematically as

$$
p(\theta\mid y)
=
\frac{
p(y\mid\theta)p(\theta)
}{
p(y)
}.
$$

Here:

$$
p(\theta)
$$

is the prior distribution,

$$
p(y\mid\theta)
$$

is the likelihood,

and

$$
p(\theta\mid y)
$$

is the posterior distribution.

The evidence term is

$$
p(y)
=
\int
p(y\mid\theta)p(\theta)\,d\theta
$$

for a continuous parameter.

Therefore,

$$
p(\theta\mid y)
\propto
p(y\mid\theta)p(\theta).
$$

## Important distinction

The likelihood

$$
p(y\mid\theta)
$$

is viewed as a function of $\theta$ after $y$ has been observed, but it is not generally a probability distribution over $\theta$ until it is combined with the prior and normalised.

Bayesian inference is therefore a direct extension of finite-event Bayes theorem to distributions over parameters.
  $mat_bayes_theorem_150$,
  150,
  'draft',
  'introductory_undergraduate',
  4,
  12,
  'Connect foundational probability to higher statistical theory and modern modelling.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bayes theorem for parameter inference: prior, likelihood and posterior'
  );

-- ------------------------------------------------------------
-- 160 · Beta-Binomial conjugate updating
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Beta-Binomial conjugate updating',
  $mat_bayes_theorem_160$
Suppose an unknown success probability is

$$
\theta.
$$

Choose a Beta prior:

$$
\theta\sim\operatorname{Beta}(\alpha,\beta).
$$

The prior density is proportional to

$$
\theta^{\alpha-1}(1-\theta)^{\beta-1}.
$$

Suppose $x$ successes are observed in $n$ independent Bernoulli trials.

The likelihood is proportional to

$$
\theta^x(1-\theta)^{n-x}.
$$

Multiplying prior and likelihood,

$$
p(\theta\mid x)
\propto
\theta^{\alpha+x-1}
(1-\theta)^{\beta+n-x-1}.
$$

Therefore,

$$
\theta\mid x
\sim
\operatorname{Beta}(\alpha+x,\beta+n-x).
$$

## Example

If

$$
\theta\sim\operatorname{Beta}(2,2)
$$

and we observe

$$
x=8
$$

successes in

$$
n=10
$$

trials, then

$$
\theta\mid x
\sim
\operatorname{Beta}(10,4).
$$

The posterior mean is

$$
E(\theta\mid x)
=
\frac{10}{14}
\approx
0.714.
$$

This example shows Bayes theorem operating on entire probability distributions rather than only on single events.
  $mat_bayes_theorem_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop reliable problem-solving through a fully reasoned worked example.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Beta-Binomial conjugate updating'
  );

-- ------------------------------------------------------------
-- 170 · Continuous Bayes theorem and density-based conditioning
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Continuous Bayes theorem and density-based conditioning',
  $mat_bayes_theorem_170$
For continuous random variables, exact point events often have probability zero.

Bayes theorem is therefore expressed using densities.

Suppose $X$ and $Y$ have joint density and positive relevant marginal densities.

Then

$$
f_{X\mid Y}(x\mid y)
=
\frac{
f_{Y\mid X}(y\mid x)f_X(x)
}{
f_Y(y)
}.
$$

The denominator is

$$
f_Y(y)
=
\int
f_{Y\mid X}(y\mid x)f_X(x)\,dx.
$$

## Bayesian parameter form

If $\theta$ is continuous and data are $y$,

$$
p(\theta\mid y)
=
\frac{
p(y\mid\theta)p(\theta)
}{
\int p(y\mid t)p(t)\,dt
}.
$$

## Density is not probability at a point

A density value such as

$$
f_X(x)
$$

can exceed $1$ and is not itself the probability that $X=x$.

Probability is obtained by integration over regions.

This distinction is essential when extending Bayes theorem from discrete events to continuous statistical models.
  $mat_bayes_theorem_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Clarify where elementary formulas require refinement and introduce the correct advanced framework.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Continuous Bayes theorem and density-based conditioning'
  );

-- ------------------------------------------------------------
-- 180 · Bayesian updating in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Bayesian updating in R and Python',
  $mat_bayes_theorem_180$
Consider a diagnostic problem with:

$$
P(D)=0.01,
$$

$$
P(T^+\mid D)=0.95,
$$

and

$$
P(T^+\mid D^c)=0.10.
$$

The posterior is

$$
P(D\mid T^+)
=
\frac{
0.95(0.01)
}{
0.95(0.01)+0.10(0.99)
}.
$$

## R

```r
prev <- 0.01
sens <- 0.95
fpr <- 0.10

posterior <- sens * prev /
  (sens * prev + fpr * (1 - prev))

posterior
```

## Python

```python
prev = 0.01
sens = 0.95
fpr = 0.10

posterior = (
    sens * prev
    / (sens * prev + fpr * (1 - prev))
)

posterior
```

## Odds verification

```python
prior_odds = prev / (1 - prev)
lr_pos = sens / fpr
post_odds = prior_odds * lr_pos
post_prob = post_odds / (1 + post_odds)

post_prob
```

The probability and odds calculations should agree.

Computational verification is especially useful in complex partition models where many competing hypotheses contribute to the denominator.
  $mat_bayes_theorem_180$,
  180,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Verify theoretical probability calculations through reproducible computation or simulation.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bayesian updating in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks: Bayes theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Bayes theorem',
  $mat_bayes_theorem_190$
## Error 1: reversing a conditional probability without Bayes theorem

In general,

$$
P(A\mid B)\ne P(B\mid A).
$$

## Error 2: ignoring the prior or base rate

A highly sensitive test can still have modest posterior predictive value when the event is rare.

## Error 3: omitting alternative explanations from the denominator

In partition form, the denominator must include all relevant mutually exclusive pathways producing the evidence.

## Error 4: treating likelihood as posterior probability

The likelihood must be combined with the prior and normalised.

## Error 5: multiplying evidence as though it were conditionally independent

Sequential likelihood ratios factorise only when the model justifies that structure.

## Mastery check

Suppose

$$
P(D)=0.05,
$$

$$
P(T^+\mid D)=0.90,
$$

and

$$
P(T^+\mid D^c)=0.08.
$$

Then

$$
P(D\mid T^+)
=
\frac{0.90(0.05)}
{0.90(0.05)+0.08(0.95)}.
$$

The numerator is

$$
0.045,
$$

and the denominator is

$$
0.121,
$$

so

$$
P(D\mid T^+)\approx0.372.
$$

A strong Bayes solution labels prior, likelihood, evidence and posterior explicitly before calculating.
  $mat_bayes_theorem_190$,
  190,
  'draft',
  'intermediate_undergraduate',
  3,
  11,
  'Consolidate mastery by identifying common errors and testing conceptual understanding.',
  'University probability, statistics, data-science and health-research learners.',
  'Conditional probability, multiplication rule, partitions and total probability.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis grounded in axiomatic probability, undergraduate mathematical statistics and applied probabilistic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bayes-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Bayes theorem'
  );
