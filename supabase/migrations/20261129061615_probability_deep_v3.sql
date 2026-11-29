begin;

-- MAT FOUNDATIONAL CORE V3 — PROBABILITY
-- Safe policy: preserve every existing learning-objective row/ID.
-- Replace only lifecycle_status='draft' academic content for this domain.

do $preflight$
declare
  match_count integer;
begin
  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'addition-rule' or name = 'Addition Rule';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Addition Rule (addition-rule) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'multiplication-rule' or name = 'Multiplication Rule';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Multiplication Rule (multiplication-rule) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'conditional-probability' or name = 'Conditional Probability';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Conditional Probability (conditional-probability) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'independence' or name = 'Statistical Independence';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Statistical Independence (independence) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'bayes-theorem' or name = 'Bayes Theorem';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Bayes Theorem (bayes-theorem) resolved to % rows, expected exactly 1', match_count;
  end if;

end
$preflight$;

-- Delete only existing draft teaching blocks.
delete from public.academic_content_blocks
where lifecycle_status = 'draft'
  and concept_id in (
    select id
    from public.academic_concepts
    where
      (slug = 'addition-rule' or name = 'Addition Rule')
      or       (slug = 'multiplication-rule' or name = 'Multiplication Rule')
      or       (slug = 'conditional-probability' or name = 'Conditional Probability')
      or       (slug = 'independence' or name = 'Statistical Independence')
      or       (slug = 'bayes-theorem' or name = 'Bayes Theorem')
  );

-- Existing learning objectives are intentionally preserved.
-- Only selected early concepts receive additional v3 objectives.


-- ------------------------------------------------------------
-- Addition Rule · addition-rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'definition',
  'Addition rule and inclusion-exclusion for events',
  $mat_v3_addition_rule_100$
For events $A$ and $B$,

$$
P(A\cup B)
=
P(A)+P(B)-P(A\cap B).
$$

The subtraction removes double-counting of the overlap.

If $A$ and $B$ are mutually exclusive,

$$
A\cap B=\varnothing,
$$

so the rule simplifies to

$$
P(A\cup B)=P(A)+P(B).
$$

![Addition rule](/academic/probability/addition-rule.svg)

Mutual exclusivity is not independence. Nontrivial mutually exclusive events are maximally incompatible: if $P(A),P(B)>0$, then $P(A\cap B)=0\neq P(A)P(B)$.
  $mat_v3_addition_rule_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'proof',
  'Set decomposition proof and three-event inclusion-exclusion',
  $mat_v3_addition_rule_200$
Decompose

$$
A\cup B
=
A\ \dot\cup\ (B\setminus A),
$$

where the union is disjoint.

Therefore

$$
P(A\cup B)
=
P(A)+P(B\setminus A).
$$

But

$$
B=(B\setminus A)\ \dot\cup\ (A\cap B),
$$

so

$$
P(B\setminus A)=P(B)-P(A\cap B).
$$

Substitution gives the addition rule.

For three events,

$$
P(A\cup B\cup C)
=
P(A)+P(B)+P(C)
$$

$$
-
P(A\cap B)-P(A\cap C)-P(B\cap C)
+
P(A\cap B\cap C).
$$

The alternating pattern continues in finite inclusion-exclusion.
  $mat_v3_addition_rule_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'research_connection',
  'Indicator-variable derivation and Bonferroni bounds',
  $mat_v3_addition_rule_300$
Let $I_A$ be the indicator of event $A$.

Pointwise,

$$
I_{A\cup B}
=
I_A+I_B-I_AI_B.
$$

Taking expectations yields

$$
P(A\cup B)
=
P(A)+P(B)-P(A\cap B).
$$

This indicator method generalizes elegantly.

Truncating inclusion-exclusion produces Bonferroni inequalities. For example,

$$
P\left(\bigcup_i A_i\right)
\le
\sum_iP(A_i),
$$

the union bound.

This simple inequality is fundamental in probability theory, concentration bounds and multiple testing.
  $mat_v3_addition_rule_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'worked_example',
  'Worked overlap problem',
  $mat_v3_addition_rule_400$
Suppose 60% of students study statistics, 45% study programming and 30% study both.

Then

$$
P(S\cup P)
=
0.60+0.45-0.30
=
0.75.
$$

Thus 75% study at least one.

Probability of neither is

$$
1-0.75=0.25.
$$

If one incorrectly added 0.60 and 0.45 to obtain 1.05, the error would be double-counting the 30% overlap.
  $mat_v3_addition_rule_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'counterexample',
  'Mutually exclusive versus independent events',
  $mat_v3_addition_rule_500$
Suppose a fair die is rolled.

Let

$$
A=\{1\},
\qquad
B=\{2\}.
$$

They are mutually exclusive because they cannot occur together.

But

$$
P(A\cap B)=0
$$

while

$$
P(A)P(B)=\frac1{36}>0.
$$

So they are not independent.

Only when one mutually exclusive event has probability zero can mutual exclusivity coexist with independence.
  $mat_v3_addition_rule_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulation of inclusion-exclusion',
  $mat_v3_addition_rule_600$
## R

```r
set.seed(4)
n <- 1e6

A <- runif(n) < .6
B <- runif(n) < .45

mean(A | B)
mean(A)+mean(B)-mean(A & B)
```

## Python

```python
import numpy as np
rng=np.random.default_rng(4)

n=1_000_000
A=rng.random(n)<.6
B=rng.random(n)<.45

np.mean(A|B)
np.mean(A)+np.mean(B)-np.mean(A&B)
```

For independent simulated events the empirical quantities agree up to Monte Carlo error.
  $mat_v3_addition_rule_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'exam_strategy',
  'Addition-rule mastery',
  $mat_v3_addition_rule_700$
### 1. If $P(A)=.4$, $P(B)=.5$, $P(A\cap B)=.2$, find $P(A\cup B)$.

$$
.4+.5-.2=.7.
$$

### 2. If events are disjoint?

The intersection term is zero.

### 3. Why subtract pairwise overlaps in inclusion-exclusion?

Because direct summation counts observations in overlaps multiple times.

### 4. What does the union bound do?

It upper-bounds union probability by the sum of individual probabilities.
  $mat_v3_addition_rule_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_addition_rule_800$
## Inclusion-exclusion is the algebra of overlapping events

The addition rule is often introduced with Venn diagrams, but its deeper role is preventing overcounting whenever events overlap.

For two events the correction has one intersection term. For three, pairwise overlaps are subtracted and the triple overlap is added back because it was subtracted too many times.

This alternating structure extends to arbitrary finite collections.

### Indicator proof as a reusable technique

Indicator identities convert set algebra into ordinary algebra.

For each outcome,

$$
I_{A\cup B}=I_A+I_B-I_AI_B.
$$

Expectation transforms indicators into probabilities.

This technique generalizes to expected counts, occupancy problems, random graphs and combinatorial probability.

### Union bound

Dropping all overlap corrections yields

$$
P\left(\bigcup_iA_i\right)\le\sum_iP(A_i).
$$

Although crude, the union bound is extraordinarily useful. Multiple-testing Bonferroni correction, concentration inequalities and error probability bounds often start here.

### Inclusion-exclusion versus independence

The addition rule always holds.

Independence only simplifies intersection probabilities.

For independent $A,B$,

$$
P(A\cup B)=P(A)+P(B)-P(A)P(B).
$$

Do not omit the intersection just because events are independent.

### Complement strategy

Many “at least one” problems are easiest through

$$
P(\text{at least one})=1-P(\text{none}).
$$

This is especially efficient when many independent or conditionally independent opportunities exist.

### Modelling habit

Before calculating, define the events in words and symbols. Decide whether the question asks for “or,” “and,” “neither,” “exactly one,” or “at least one.” Most elementary probability mistakes are translation mistakes before they are arithmetic mistakes.
  $mat_v3_addition_rule_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_addition_rule_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **addition rule** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_addition_rule_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_addition_rule_1000$
## Inclusion-exclusion as a combinatorial inversion principle

For finite events $A_1,\ldots,A_m$,

$$
P\left(\bigcup_{i=1}^mA_i\right)
=
\sum_iP(A_i)
-
\sum_{i<j}P(A_i\cap A_j)
+
\sum_{i<j<k}P(A_i\cap A_j\cap A_k)
-\cdots.
$$

Why does this work?

Consider an outcome belonging to exactly $r$ of the events. On the right side it is counted

$$
\binom r1-\binom r2+\binom r3-\cdots+(-1)^{r+1}\binom rr.
$$

Using

$$
(1-1)^r
=
\sum_{k=0}^r(-1)^k\binom rk
=
0,
$$

the alternating sum above equals one.

So every outcome in the union is counted exactly once.

### Bonferroni inequalities

Stopping the alternating expansion early gives bounds.

First order:

$$
P(\cup_iA_i)\le\sum_iP(A_i).
$$

Second order provides a lower bound after subtracting pairwise intersections.

These bounds are valuable when high-order intersections are difficult to calculate.

### Multiple testing

If $A_i$ is the event that test $i$ falsely rejects, then

$$
P(\text{at least one false rejection})
\le
\sum_iP(A_i).
$$

Testing each at $\alpha/m$ yields the Bonferroni FWER bound $\le\alpha$ without requiring independence.

This is a direct modern application of elementary inclusion-exclusion logic.
  $mat_v3_addition_rule_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'research_connection',
  'Probability axioms to inclusion–exclusion, union bounds and error control',
  $mat_v3_addition_rule_1100$
The addition rule is a direct consequence of finite additivity.

For events $A$ and $B$,

$$
A\cup B
=
A
\dot\cup
(B\setminus A),
$$

where the union is disjoint.

Therefore

$$
P(A\cup B)
=
P(A)+P(B\setminus A).
$$

Because

$$
P(B)
=
P(B\setminus A)+P(A\cap B),
$$

we obtain

$$
P(A\cup B)
=
P(A)+P(B)-P(A\cap B).
$$

### Inclusion–exclusion

For three events,

$$
P(A\cup B\cup C)
=
P(A)+P(B)+P(C)
-
P(A\cap B)
-
P(A\cap C)
-
P(B\cap C)
+
P(A\cap B\cap C).
$$

The alternating correction prevents repeated counting.

### Indicator derivation

For each outcome,

$$
I_{\cup_i A_i}
\le
\sum_iI_{A_i}.
$$

Taking expectation gives the union bound

$$
P(\cup_iA_i)
\le
\sum_iP(A_i).
$$

This simple inequality is the foundation of Bonferroni multiple-testing control.

If each null test has false-rejection probability $\alpha/m$,

$$
P(\text{at least one false rejection})
\le
m(\alpha/m)
=
\alpha.
$$

No independence assumption is required.

### Probability in computation

For many rare independent events, direct calculation of a union can suffer numerical cancellation.

Complement methods,

$$
P(\text{at least one})
=
1-P(\text{none}),
$$

are often both simpler and more stable.

Thus the elementary addition rule develops directly into combinatorics, concentration bounds and global error control.
  $mat_v3_addition_rule_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: addition rule',
  $mat_v3_addition_rule_1200$
### Problem 1

If

$$
P(A)=0.4,\quad P(B)=0.5,\quad P(A\cap B)=0.2,
$$

find $P(A\cup B)$.

**Solution:**

$$
0.4+0.5-0.2=0.7.
$$

### Problem 2

Why is adding 0.4 and 0.5 without subtracting 0.2 wrong?

**Solution:** Outcomes in the intersection were counted twice.

### Problem 3

If $A$ and $B$ are mutually exclusive, what simplifies?

**Solution:** $P(A\cap B)=0$, so union probability is the sum.

### Problem 4

If $A$ and $B$ are independent, are they mutually exclusive?

**Solution:** Usually no. Independence gives $P(A\cap B)=P(A)P(B)$.

### Problem 5

Ten independent systems each fail with probability 0.01. Find probability at least one fails.

**Solution:**

$$
1-(0.99)^{10}.
$$

### Problem 6

Explain why Bonferroni correction follows from the union bound.

**Solution:** The familywise false-positive event is the union of individual false-positive events, whose probability is bounded by the sum of their probabilities.
  $mat_v3_addition_rule_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'addition-rule' or c2.name = 'Addition Rule' order by case when c2.slug = 'addition-rule' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_addition_rule_1300$
The addition rule is the algebra of “or” events.

Its importance extends from elementary probability to multiple testing and risk bounds.

## 1. Two-event rule

For any events $A,B$,

$$
P(A\cup B)
=
P(A)+P(B)-P(A\cap B).
$$

The intersection is subtracted because it was counted twice.

## 2. Mutually exclusive events

If

$$
A\cap B=\varnothing,
$$

then

$$
P(A\cup B)
=
P(A)+P(B).
$$

Mutual exclusivity is stronger than “different events.”

## 3. Independence is different

If $A,B$ are independent,

$$
P(A\cap B)
=
P(A)P(B).
$$

Then

$$
P(A\cup B)
=
P(A)+P(B)-P(A)P(B).
$$

Independent events with positive probability are generally not mutually exclusive.

## 4. Complements

For event $A$,

$$
P(A^c)=1-P(A).
$$

Many “at least one” problems are easier by complement:

$$
P(\text{at least one})
=
1-P(\text{none}).
$$

## 5. Three-event inclusion–exclusion

$$
P(A\cup B\cup C)
=
\sum P(A_i)
-
\sum P(A_i\cap A_j)
+
P(A\cap B\cap C).
$$

The alternating signs correct overcounting repeatedly.

## 6. General inclusion–exclusion

For $m$ events, sums alternate over all intersection orders.

Combinatorially, an outcome belonging to $r$ events is counted exactly once because

$$
\binom r1-\binom r2+\cdots+(-1)^{r+1}\binom rr=1.
$$

## 7. Indicator proof

The indicator of a union satisfies

$$
I_{\cup_iA_i}
\le
\sum_iI_{A_i}.
$$

Taking expectation yields the union bound:

$$
P(\cup_iA_i)
\le
\sum_iP(A_i).
$$

## 8. Bonferroni multiple testing

Let $A_i$ denote false rejection of test $i$.

Then

$$
FWER
=
P(\cup_iA_i)
\le
\sum_iP(A_i).
$$

Setting each to at most $\alpha/m$ gives familywise control.

This direct connection shows how an elementary rule powers modern inference.

## 9. Rare-event systems

For independent component failures,

$$
P(\text{system failure})
=
1-\prod_i(1-p_i)
$$

if failure means at least one component fails.

For small $p_i$, the union bound

$$
\sum_i p_i
$$

can be a useful approximation/bound.

## 10. Numerical computation

Direct subtraction can lose precision when probabilities are extremely close to one.

Log-probability methods or stable complement functions may be preferable in software.

## 11. Final principle

The addition rule is not a formula to memorise.

It is a bookkeeping principle: when events overlap, probability mass must be counted exactly once.
  $mat_v3_addition_rule_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Multiplication Rule · multiplication-rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'definition',
  'Multiplication rule as factorization through conditioning',
  $mat_v3_multiplication_rule_100$
For events with $P(A)>0$,

$$
P(B\mid A)
=
\frac{P(A\cap B)}{P(A)}.
$$

Rearranging gives

$$
P(A\cap B)
=
P(A)P(B\mid A).
$$

Equally,

$$
P(A\cap B)
=
P(B)P(A\mid B).
$$

![Multiplication rule](/academic/probability/multiplication-rule.svg)

The rule is exact and does not assume independence.
  $mat_v3_multiplication_rule_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'derivation',
  'Chain rule for multiple events',
  $mat_v3_multiplication_rule_200$
For events $A_1,\ldots,A_k$ with relevant conditional probabilities defined,

$$
P(A_1\cap\cdots\cap A_k)
=
P(A_1)
P(A_2\mid A_1)
P(A_3\mid A_1,A_2)
\cdots
$$

$$
\times
P(A_k\mid A_1,\ldots,A_{k-1}).
$$

This follows by repeatedly applying the two-event multiplication rule.

The chain rule underlies Bayesian networks, sequential likelihoods and factorization of joint distributions.
  $mat_v3_multiplication_rule_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'research_connection',
  'Independence as factorization of the multiplication rule',
  $mat_v3_multiplication_rule_300$
If $A$ and $B$ are independent,

$$
P(B\mid A)=P(B),
$$

so

$$
P(A\cap B)=P(A)P(B).
$$

For more than two events, pairwise independence is weaker than mutual independence.

Mutual independence requires every finite subcollection to factorize appropriately. Three events can be pairwise independent while failing

$$
P(A\cap B\cap C)=P(A)P(B)P(C).
$$

This distinction becomes important in probability constructions and experimental designs.
  $mat_v3_multiplication_rule_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'worked_example',
  'Sequential sampling without replacement',
  $mat_v3_multiplication_rule_400$
A bag contains 5 red and 3 blue balls. Draw two without replacement.

Probability both are red:

$$
P(R_1\cap R_2)
=
P(R_1)P(R_2\mid R_1)
=
\frac58\frac47
=
\frac{5}{14}.
$$

The second probability changes because the first draw changes composition.

With replacement, the draws would be independent and the probability would be

$$
\left(\frac58\right)^2.
$$
  $mat_v3_multiplication_rule_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'counterexample',
  'Why multiplying marginal probabilities can be wrong',
  $mat_v3_multiplication_rule_500$
Suppose two cards are drawn without replacement from a standard deck.

The probability of an ace on the first draw is $4/52$.

After drawing an ace, the probability of an ace on the second is $3/51$, not $4/52$.

Multiplying marginals as though draws were independent overstates the joint probability.

Dependence is not a technical afterthought; it changes the factorization itself.
  $mat_v3_multiplication_rule_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulation of dependent sequential events',
  $mat_v3_multiplication_rule_600$
## R

```r
set.seed(5)
B <- 200000

both_red <- replicate(B, {
  bag <- c(rep("R",5),rep("B",3))
  all(sample(bag,2,replace=FALSE)=="R")
})

mean(both_red)
5/14
```

## Python

```python
import numpy as np
rng=np.random.default_rng(5)

bag=np.array(["R"]*5+["B"]*3)

res=[]
for _ in range(200000):
    res.append(np.all(rng.choice(bag,2,replace=False)=="R"))

np.mean(res),5/14
```
  $mat_v3_multiplication_rule_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'exam_strategy',
  'Multiplication-rule mastery',
  $mat_v3_multiplication_rule_700$
### 1. State the rule.

$$
P(A\cap B)=P(A)P(B\mid A).
$$

### 2. When does it reduce to $P(A)P(B)$?

Under independence.

### 3. Why are without-replacement draws dependent?

The first draw changes the composition relevant to later probabilities.

### 4. Does temporal order imply causation?

No. Conditional probability factorization is mathematical and does not itself establish causal direction.
  $mat_v3_multiplication_rule_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_multiplication_rule_800$
## Joint probability is built sequentially through conditional probability

Any joint event can be factored into a sequence of conditional probabilities.

For three events,

$$
P(A\cap B\cap C)
=
P(A)P(B\mid A)P(C\mid A,B).
$$

This is true regardless of causal or temporal interpretation.

### Why order can be changed

The same joint probability can also be factored

$$
P(C)P(A\mid C)P(B\mid A,C).
$$

Different factorizations are algebraically equivalent when correctly specified.

This flexibility is central to graphical models and likelihood factorization.

### Independence simplification

If variables/events are mutually independent, conditioning can be removed and the joint becomes a product of marginals.

But pairwise independence does not guarantee the full product for three or more variables.

### Sampling without replacement

Without replacement is a canonical demonstration because conditional probabilities change after each draw.

The chain rule handles this naturally and prevents accidental use of independence.

### Likelihood connection

For sequential observations,

$$
p(y_1,\ldots,y_n)
=
p(y_1)\prod_{i=2}^np(y_i\mid y_1,\ldots,y_{i-1}).
$$

Time-series models specify simplified versions such as Markov dependence.

Thus the multiplication rule is not merely an elementary probability formula; it is the backbone of joint probability modelling.
  $mat_v3_multiplication_rule_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_multiplication_rule_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **multiplication rule** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_multiplication_rule_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_multiplication_rule_1000$
## Probability chain factorization and graphical models

For random variables,

$$
p(x_1,\ldots,x_k)
=
p(x_1)
\prod_{j=2}^k
p(x_j\mid x_1,\ldots,x_{j-1}).
$$

This identity always holds where conditionals are defined.

A probabilistic model becomes useful by imposing simpler conditional-independence structure.

### Markov chains

A first-order Markov assumption says

$$
P(X_t\mid X_1,\ldots,X_{t-1})
=
P(X_t\mid X_{t-1}).
$$

Then joint probability factorizes as

$$
p(x_1)\prod_{t=2}^Tp(x_t\mid x_{t-1}).
$$

### Directed acyclic graphs

For a Bayesian network,

$$
p(x_1,\ldots,x_p)
=
\prod_jp(x_j\mid pa_j),
$$

where $pa_j$ are parent variables.

The graph encodes conditional independences that simplify the general chain rule.

### Likelihood

Sequential likelihoods use the same factorization.

For time-to-event or longitudinal data, conditional contributions may depend on histories.

Thus the elementary multiplication rule evolves directly into the architecture of modern probabilistic modelling.

### Log scale

Products can become numerically tiny.

Statistical computation therefore usually works with log probabilities:

$$
\log p(x_1,\ldots,x_k)
=
\sum_j\log p(x_j\mid x_{<j}).
$$

This turns products into stable sums and underlies maximum-likelihood computation.
  $mat_v3_multiplication_rule_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'research_connection',
  'Chain rule, conditional factorisation and probabilistic graphical models',
  $mat_v3_multiplication_rule_1100$
The multiplication rule scales to arbitrary collections.

For random variables,

$$
p(x_1,\ldots,x_k)
=
p(x_1)
p(x_2\mid x_1)
\cdots
p(x_k\mid x_1,\ldots,x_{k-1}).
$$

This is an identity, not an assumption.

Statistical models become simpler by imposing conditional independences.

### Markov structure

A first-order Markov model assumes

$$
p(x_t\mid x_1,\ldots,x_{t-1})
=
p(x_t\mid x_{t-1}).
$$

Then

$$
p(x_1,\ldots,x_T)
=
p(x_1)
\prod_{t=2}^T
p(x_t\mid x_{t-1}).
$$

### Directed acyclic graphs

A Bayesian network factorises as

$$
p(x_1,\ldots,x_p)
=
\prod_j
p(x_j\mid pa_j),
$$

where $pa_j$ are the graph parents.

This is a structured simplification of the universal chain rule.

### Likelihood

For iid data,

$$
L(\theta)
=
\prod_i f(x_i;\theta).
$$

The product form follows from independence.

Taking logarithms gives

$$
\ell(\theta)
=
\sum_i\log f(x_i;\theta),
$$

which is numerically stable and easier to differentiate.

Thus the multiplication rule is the foundation of likelihood factorisation and modern probabilistic modelling.
  $mat_v3_multiplication_rule_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: multiplication rule',
  $mat_v3_multiplication_rule_1200$
### Problem 1

A bag contains 3 red and 2 blue balls. Draw twice without replacement. Probability of two red?

**Solution:**

$$
\frac35\cdot\frac24=\frac3{10}.
$$

### Problem 2

Why did the second probability change?

**Solution:** The first draw changed the composition; draws are dependent.

### Problem 3

If draws are with replacement, probability of two red?

**Solution:**

$$
(3/5)^2.
$$

### Problem 4

Write the three-event chain rule.

**Solution:**

$$
P(A\cap B\cap C)
=
P(A)P(B\mid A)P(C\mid A,B).
$$

### Problem 5

Does the order of chain-rule factorisation matter to the final joint probability?

**Solution:** No, provided each conditional is correctly defined; different orders are equivalent factorizations.

### Problem 6

Why does independence simplify a likelihood?

**Solution:** The joint density factorises into a product of marginal/conditional contributions with no cross-dependence term.
  $mat_v3_multiplication_rule_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'multiplication-rule' or c2.name = 'Multiplication Rule' order by case when c2.slug = 'multiplication-rule' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_multiplication_rule_1300$
The multiplication rule is the algebra of “and” events and the foundation of joint probability factorisation.

## 1. Two-event rule

From conditional probability,

$$
P(B\mid A)
=
\frac{
P(A\cap B)
}{
P(A)
}.
$$

Rearranging,

$$
P(A\cap B)
=
P(A)P(B\mid A).
$$

Equally,

$$
P(A\cap B)
=
P(B)P(A\mid B).
$$

## 2. Sequential interpretation

Probability trees visualise this rule.

Each branch probability is conditional on the path already taken.

Multiplying branch probabilities gives the joint probability of the path.

## 3. Without replacement

Sampling without replacement is a canonical dependent example.

After one draw, the composition changes.

The multiplication rule handles this automatically through conditional probabilities.

## 4. Independence

If

$$
P(B\mid A)=P(B),
$$

then

$$
P(A\cap B)=P(A)P(B).
$$

This product simplification is a consequence of independence, not the general rule itself.

## 5. Chain rule

For events $A_1,\ldots,A_k$,

$$
P(A_1\cap\cdots\cap A_k)
=
P(A_1)
\prod_{j=2}^k
P(
A_j\mid A_1,\ldots,A_{j-1}
).
$$

This identity always holds where conditionals are defined.

## 6. Random-variable joint densities

The same logic gives

$$
p(x_1,\ldots,x_k)
=
p(x_1)
p(x_2\mid x_1)
\cdots.
$$

This is the basis of probabilistic modelling.

## 7. Markov models

A first-order Markov assumption simplifies the chain:

$$
p(x_t\mid x_1,\ldots,x_{t-1})
=
p(x_t\mid x_{t-1}).
$$

The joint law becomes a product of transition probabilities.

## 8. Bayesian networks

Directed acyclic graphs encode factorisations:

$$
p(x_1,\ldots,x_p)
=
\prod_j
p(x_j\mid pa_j).
$$

Conditional independence allows a much smaller set of conditional distributions to represent the joint law.

## 9. Likelihood

For independent observations,

$$
L(\theta)
=
\prod_i
f(x_i;\theta).
$$

Log-likelihood converts this into a sum:

$$
\ell(\theta)
=
\sum_i
\log f(x_i;\theta).
$$

This makes optimisation and numerical computation tractable.

## 10. Dependence matters

If observations are clustered or serially dependent, the iid likelihood product is wrong.

The joint likelihood must represent the dependence or inference must use methods robust to it.

## 11. Final principle

The multiplication rule is the universal decomposition of joint probability into marginal and conditional pieces.

Independence and graphical structure determine how far that decomposition can be simplified.
  $mat_v3_multiplication_rule_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Conditional Probability · conditional-probability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'definition',
  'Conditional probability as probability on a restricted universe',
  $mat_v3_conditional_probability_100$
For events $A$ and $B$ with $P(B)>0$,

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}.
$$

Conditioning changes the reference population from the whole sample space to the event $B$.

![Conditional probability](/academic/probability/conditional-probability.svg)

This denominator logic is central in contingency tables, diagnostic testing, survival analysis, missing-data mechanisms and Bayesian reasoning.
  $mat_v3_conditional_probability_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'derivation',
  'Law of total probability from a partition',
  $mat_v3_conditional_probability_200$
Let $B_1,\ldots,B_k$ form a partition of the sample space:

$$
B_i\cap B_j=\varnothing,
\qquad
\bigcup_iB_i=\Omega.
$$

Then

$$
A=\bigcup_i(A\cap B_i)
$$

as a disjoint union, so

$$
P(A)
=
\sum_iP(A\cap B_i)
=
\sum_iP(A\mid B_i)P(B_i).
$$

This is the law of total probability.

It expresses a marginal probability as a weighted average of stratum-specific conditional probabilities.
  $mat_v3_conditional_probability_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'research_connection',
  'Conditioning, sigma-fields and conditional expectation',
  $mat_v3_conditional_probability_300$
At an advanced level, conditioning is not restricted to events.

Conditional expectation

$$
E(X\mid\mathcal G)
$$

is the best $\mathcal G$-measurable prediction of $X$ under squared loss.

It satisfies the tower property:

$$
E[E(X\mid\mathcal G)]
=
E(X).
$$

For nested information sets,

$$
E[E(X\mid\mathcal H)\mid\mathcal G]
=
E(X\mid\mathcal G)
$$

when $\mathcal G\subseteq\mathcal H$.

The law of total probability is a discrete event-level version of this broader averaging principle.
  $mat_v3_conditional_probability_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'counterexample',
  'Conditioning can create association: collider selection',
  $mat_v3_conditional_probability_400$
Suppose two independent causes $X$ and $Y$ both influence selection $S$.

Marginally, $X$ and $Y$ may be independent.

Among selected observations with $S=1$, learning that $X$ is low can make a high $Y$ more likely because either cause can explain selection.

Thus

$$
P(X,Y\mid S=1)
$$

can show association created by conditioning.

This is a probability phenomenon underlying collider bias in causal inference.
  $mat_v3_conditional_probability_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'worked_example',
  'Conditional probabilities from a diagnostic table',
  $mat_v3_conditional_probability_500$
Suppose among 1000 people:

- 100 have disease;
- 90 diseased people test positive;
- 45 non-diseased people test positive.

Then

$$
P(+\mid D)=90/100=0.90.
$$

But

$$
P(D\mid +)=90/(90+45)=0.667.
$$

These are not interchangeable.

The first conditions on disease; the second conditions on a positive test.
  $mat_v3_conditional_probability_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python conditional probability simulation',
  $mat_v3_conditional_probability_600$
## R

```r
set.seed(6)
n <- 1e6

D <- runif(n) < .10
positive <- ifelse(
  D,
  runif(n) < .90,
  runif(n) < .05
)

mean(positive[D])
mean(D[positive])
```

## Python

```python
import numpy as np
rng=np.random.default_rng(6)

n=1_000_000
D=rng.random(n)<.10

positive=np.where(
    D,
    rng.random(n)<.90,
    rng.random(n)<.05
)

positive[D].mean()
D[positive].mean()
```
  $mat_v3_conditional_probability_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'exam_strategy',
  'Conditional probability mastery',
  $mat_v3_conditional_probability_700$
### 1. Why must $P(B)>0$?

Because conditioning divides by $P(B)$.

### 2. Is $P(A\mid B)=P(B\mid A)$?

Generally no.

### 3. What does total probability do?

Averages conditional probabilities across a partition using stratum probabilities as weights.

### 4. Can conditioning create dependence?

Yes, particularly when conditioning on a common effect/selection event.
  $mat_v3_conditional_probability_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_conditional_probability_800$
## Conditioning changes the universe of discourse

A conditional probability asks a new question in a restricted population.

The denominator

$$
P(B)
$$

renormalizes probability within $B$ so the conditional probabilities sum to one.

### Conditioning and stratification

Suppose an exposure-outcome association differs by age group. Conditional probabilities

$$
P(Y=1\mid X=x,A=a)
$$

describe stratum-specific risks.

Marginal probability averages those conditional risks over the age distribution.

Differences between conditional and marginal quantities are central to confounding and standardization.

### Total probability and marginalization

The law of total probability is a weighted averaging operation.

For a discrete variable $Z$,

$$
P(A)=\sum_zP(A\mid Z=z)P(Z=z).
$$

This is the event analogue of integrating out nuisance variables in probability models.

### Conditional expectation

The same idea extends from events to random variables.

$$
E(X\mid Z)
$$

is a random function of the information $Z$.

The tower property says averaging the conditional expectation returns the marginal expectation.

### Selection bias

Conditioning is not always benign.

Conditioning on a collider, on being hospitalized, on responding to a survey, or on surviving to a later time can induce associations that were absent marginally.

This is why the phrase “after controlling for” needs causal as well as statistical justification.

### Practical rule

Every conditional statement should be verbalized:

> among people satisfying B, what fraction also satisfy A?

This simple habit prevents the common inversion of $P(A\mid B)$ and $P(B\mid A)$.
  $mat_v3_conditional_probability_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_conditional_probability_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **conditional probability** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_conditional_probability_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_conditional_probability_1000$
## Conditional probability, regular conditionals and the zero-probability problem

The event definition

$$
P(A\mid B)=P(A\cap B)/P(B)
$$

requires $P(B)>0$.

But continuous statistical models routinely condition on events such as $X=x$, which have probability zero.

The rigorous solution is a **regular conditional distribution** or conditional density.

For jointly continuous $X,Y$,

$$
f_{Y\mid X}(y\mid x)
=
\frac{f_{X,Y}(x,y)}{f_X(x)}
$$

where $f_X(x)>0$.

This is a density-level analogue of event conditioning.

### Bayes for densities

The same relationship gives

$$
f_{X\mid Y}(x\mid y)
=
\frac{
f_{Y\mid X}(y\mid x)f_X(x)
}{
f_Y(y)
}.
$$

### Conditional expectation as projection

In $L^2$, $E(Y\mid X)$ is the orthogonal projection of $Y$ onto the space of square-integrable functions of $X$.

The residual

$$
Y-E(Y\mid X)
$$

is orthogonal to every square-integrable function of $X$.

This is the population foundation of regression.

### Conditioning and causal structure

Statistically, any conditional distribution can be computed if the joint law is known.

Causally, deciding which variables to condition on requires more: pre-treatment confounders may be appropriate, mediators change the estimand, and colliders can induce bias.

Thus conditional probability is mathematically neutral; scientific conditioning choices are not.
  $mat_v3_conditional_probability_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'research_connection',
  'Conditional probability as renormalisation, projection and selection',
  $mat_v3_conditional_probability_1100$
Conditioning restricts attention to a subset of the probability space and renormalises within it.

For $P(B)>0$,

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}.
$$

The denominator ensures the conditional probabilities inside $B$ sum to one.

### Continuous conditioning

For continuous variables, events such as $X=x$ usually have probability zero.

Conditional densities replace the simple event ratio:

$$
f_{Y\mid X}(y\mid x)
=
\frac{
f_{X,Y}(x,y)
}{
f_X(x)
}.
$$

### Conditional expectation

The object

$$
E(Y\mid X)
$$

is a random variable measurable with respect to information in $X$.

In squared-integrable settings it is the orthogonal projection of $Y$ onto the space of functions of $X$.

This is why regression is fundamentally a conditional-expectation problem.

### Conditioning and selection

Conditioning can create associations.

If

$$
A\rightarrow C\leftarrow B,
$$

then $A$ and $B$ can be independent marginally but associated after conditioning on collider $C$.

This is the probability mechanism underlying many forms of selection bias.

### Law of total probability

For partition $B_j$,

$$
P(A)
=
\sum_j
P(A\mid B_j)P(B_j).
$$

This is marginalisation: conditional probabilities are averaged over the distribution of the conditioning variable.

The same algebra becomes g-computation and standardisation in causal inference.
  $mat_v3_conditional_probability_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: conditional probability',
  $mat_v3_conditional_probability_1200$
### Problem 1

If 20% of a population has disease and 60% of diseased individuals smoke, find $P(\text{disease and smoke})$ if those are the relevant quantities.

**Solution:**

$$
0.2\times0.6=0.12.
$$

### Problem 2

Why is $P(A\mid B)$ generally different from $P(B\mid A)$?

**Solution:** They have different denominators and answer different restricted-population questions.

### Problem 3

A diagnostic test is 90% sensitive. Does that mean a positive result gives 90% disease probability?

**Solution:** No. Sensitivity is $P(+\mid D)$, whereas predictive value is $P(D\mid +)$ and depends on prevalence and specificity.

### Problem 4

What happens if $P(B)=0$ in the elementary definition?

**Solution:** The ratio is undefined; continuous conditioning requires regular conditional distributions/densities.

### Problem 5

Give a causal example where conditioning is harmful.

**Solution:** Restricting analysis to hospitalisation when both exposure and outcome risk affect hospitalisation can induce collider bias.

### Problem 6

State the tower property.

**Solution:**

$$
E[E(Y\mid X)]=E(Y).
$$
  $mat_v3_conditional_probability_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'conditional-probability' or c2.name = 'Conditional Probability' order by case when c2.slug = 'conditional-probability' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_conditional_probability_1300$
Conditional probability formalises how probability changes when information is known.

It is one of the most important ideas in all statistics.

## 1. Event definition

For $P(B)>0$,

$$
P(A\mid B)
=
\frac{
P(A\cap B)
}{
P(B)
}.
$$

The denominator renormalises the probability space to event $B$.

## 2. Interpretation

$P(A\mid B)$ asks:

> Among outcomes in which $B$ occurred, what fraction also have $A$?

It is not generally equal to $P(B\mid A)$.

This distinction is central to diagnostic-test interpretation.

## 3. Total probability

If $B_1,\ldots,B_k$ form a partition,

$$
P(A)
=
\sum_j
P(A\mid B_j)P(B_j).
$$

Marginal probability is a weighted average of conditional probabilities.

## 4. Bayes reversal

Using joint probability in two ways,

$$
P(A\mid B)
=
\frac{
P(B\mid A)P(A)
}{
P(B)
}.
$$

This converts one conditional direction to another using base rates.

## 5. Random variables

For discrete variables,

$$
p(y\mid x)
=
\frac{
p(x,y)
}{
p(x)
}.
$$

For continuous variables,

$$
f(y\mid x)
=
\frac{
f(x,y)
}{
f_X(x)
}.
$$

The continuous formula uses densities because exact point events have probability zero.

## 6. Conditional expectation

$$
E(Y\mid X)
$$

is a random variable determined by $X$.

It summarises the mean of $Y$ within information strata defined by $X$.

Regression is fundamentally about conditional distributions.

## 7. Tower property

$$
E[
E(Y\mid X)
]
=
E(Y).
$$

Averaging conditional means over the distribution of $X$ recovers the marginal mean.

## 8. Total variance

Conditioning also decomposes uncertainty:

$$
Var(Y)
=
E[
Var(Y\mid X)
]
+
Var(
E[Y\mid X]
).
$$

## 9. Conditioning can create bias

If $C$ is a collider,

$$
A\rightarrow C\leftarrow B,
$$

conditioning on $C$ can induce association between $A$ and $B$.

Therefore “adjusting for” a variable is not always statistically harmless.

## 10. Selection

Hospital-based studies, complete-case analyses and survival-conditioned comparisons are all forms of conditioning.

Understanding their bias mechanisms requires conditional-probability reasoning.

## 11. Final principle

Conditioning is the mathematical operation that turns information into a new probability law.

It powers Bayes theorem, regression, stratification, causal inference and selection-bias analysis.
  $mat_v3_conditional_probability_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Statistical Independence · independence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'definition',
  'Event independence and factorization',
  $mat_v3_independence_100$
Events $A$ and $B$ are independent if

$$
P(A\cap B)=P(A)P(B).
$$

When $P(B)>0$, this is equivalent to

$$
P(A\mid B)=P(A).
$$

![Independence](/academic/probability/independence.svg)

Independence means knowledge of one event does not change the probability of the other. It is a statement about the joint probability law, not visual unrelatedness or causal separation.
  $mat_v3_independence_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'proof',
  'Complement closure and function closure',
  $mat_v3_independence_200$
If $A$ and $B$ are independent,

$$
P(A^c\cap B)
=
P(B)-P(A\cap B)
=
P(B)-P(A)P(B)
$$

$$
=
[1-P(A)]P(B)
=
P(A^c)P(B).
$$

So complements preserve independence.

For independent random variables $X,Y$, any measurable functions $g(X)$ and $h(Y)$ are independent. This follows because events generated by $g(X)$ belong to the sigma-field generated by $X$, and similarly for $Y$.
  $mat_v3_independence_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'research_connection',
  'Pairwise versus mutual independence',
  $mat_v3_independence_300$
Three events may be pairwise independent but not mutually independent.

A classic construction uses two independent fair bits $X,Y$ and defines

$$
Z=X\oplus Y
$$

(XOR).

Each pair is independent, but knowing any two determines the third.

Mutual independence requires for every finite subcollection

$$
P\left(\bigcap_{j\in J}A_j\right)
=
\prod_{j\in J}P(A_j).
$$

Pairwise factorization alone is insufficient.

This distinction matters in probability limit theorems and experimental/randomization structures.
  $mat_v3_independence_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'counterexample',
  'Zero correlation does not imply independence',
  $mat_v3_independence_400$
Let $X$ be symmetric about zero and set

$$
Y=X^2.
$$

Then $Y$ is completely determined by $X$, so dependence is perfect in a deterministic sense.

Yet

$$
\operatorname{Cov}(X,Y)
=
E(X^3)-E(X)E(X^2)=0.
$$

Thus uncorrelated does not imply independent.

Under joint multivariate normality, zero covariance *does* imply independence, but that is a special Gaussian property.
  $mat_v3_independence_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'worked_example',
  'Checking independence in a 2x2 table',
  $mat_v3_independence_500$
Suppose

$$
P(A)=0.4,\qquad P(B)=0.5,
$$

and

$$
P(A\cap B)=0.2.
$$

Because

$$
P(A)P(B)=0.4(0.5)=0.2,
$$

the events are independent.

Then

$$
P(A\mid B)=0.2/0.5=0.4=P(A).
$$

Both definitions agree.
  $mat_v3_independence_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulation: pairwise but not mutual independence',
  $mat_v3_independence_600$
## R

```r
set.seed(7)
n <- 1e6

X <- rbinom(n,1,.5)
Y <- rbinom(n,1,.5)
Z <- xor(X==1,Y==1)

cor(X,Y)
cor(X,as.integer(Z))
cor(Y,as.integer(Z))

# But Z is determined by X and Y
mean(Z == xor(X==1,Y==1))
```

## Python

```python
import numpy as np
rng=np.random.default_rng(7)

n=1_000_000
X=rng.integers(0,2,n)
Y=rng.integers(0,2,n)
Z=np.bitwise_xor(X,Y)

np.corrcoef(X,Y)[0,1]
np.mean(Z==np.bitwise_xor(X,Y))
```
  $mat_v3_independence_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'exam_strategy',
  'Independence mastery',
  $mat_v3_independence_700$
### 1. Independence criterion?

$$
P(A\cap B)=P(A)P(B).
$$

### 2. Are disjoint positive-probability events independent?

No.

### 3. Does pairwise independence imply mutual independence?

No.

### 4. Does zero covariance imply independence?

Not generally.

### 5. What special family makes zero covariance sufficient?

Joint multivariate normal distributions.
  $mat_v3_independence_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_independence_800$
## Independence is a property of the joint distribution

Independence means the joint law contains no probabilistic information linking variables beyond their marginals.

For random variables, $X$ and $Y$ are independent if

$$
P(X\in A,Y\in B)
=
P(X\in A)P(Y\in B)
$$

for all measurable sets $A,B$.

If densities exist, this becomes

$$
f_{X,Y}(x,y)=f_X(x)f_Y(y)
$$

almost everywhere.

### Conditional independence

Variables may be dependent marginally but independent after conditioning on $Z$:

$$
X\perp Y\mid Z.
$$

Conversely, variables can be independent marginally but dependent conditionally, as with collider selection.

Conditional independence is the language of graphical models and causal diagrams.

### Independence versus uncorrelatedness

Independence implies factorization of expectations:

$$
E[g(X)h(Y)]
=
E[g(X)]E[h(Y)]
$$

for suitable functions.

Taking $g(X)=X$, $h(Y)=Y$ gives zero covariance.

The reverse does not hold generally because covariance checks only one linear second-moment relationship.

### Mutual independence

For many variables, every subcollection must factorize. Pairwise checks are insufficient.

### Why independence assumptions matter

Variance formulas, likelihood factorizations, standard errors, CLTs and trial analyses often rely on independence or weaker structured dependence.

Violating independence does not merely change a philosophical assumption; it changes uncertainty mathematics.
  $mat_v3_independence_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_independence_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **independence** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_independence_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_independence_1000$
## Sigma-field independence and why it is stronger than moment conditions

Random variables $X,Y$ are independent when their generated sigma-fields are independent.

That means for every measurable sets $A,B$,

$$
P(X\in A,Y\in B)
=
P(X\in A)P(Y\in B).
$$

This infinite collection of factorization statements is much stronger than zero covariance.

### Characteristic functions

If $X,Y$ are independent,

$$
\varphi_{X,Y}(s,t)
=
\varphi_X(s)\varphi_Y(t),
$$

where

$$
\varphi_X(t)=E(e^{itX}).
$$

Conversely, factorization of the joint characteristic function characterizes independence.

Characteristic functions always exist, unlike MGFs.

### Conditional independence

$X\perp Y\mid Z$ means the conditional joint law factorizes given $Z$.

Conditional independence does not imply marginal independence, and marginal independence does not imply conditional independence.

### Gaussian exception

For jointly Gaussian vectors, independence of subvectors is equivalent to zero cross-covariance.

This makes covariance matrices unusually informative in Gaussian models and graphical modelling.

### Statistical consequences

Independence allows:

- product likelihoods;
- additive variances;
- simple CLTs;
- standard factorized simulation.

When independence is implausible, the solution is not to ignore it but to model covariance, clustering, serial dependence or latent shared causes.
  $mat_v3_independence_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'research_connection',
  'Independence from events to sigma-fields, characteristic functions and Gaussian models',
  $mat_v3_independence_1100$
For random variables $X$ and $Y$, independence means

$$
P(X\in A,Y\in B)
=
P(X\in A)P(Y\in B)
$$

for every measurable $A,B$.

This is a statement about the entire joint distribution.

### Equivalent density factorisation

When a joint density exists,

$$
f_{X,Y}(x,y)
=
f_X(x)f_Y(y)
$$

almost everywhere.

### Function factorisation

If independent and expectations exist,

$$
E[g(X)h(Y)]
=
E[g(X)]E[h(Y)]
$$

for suitable functions.

Taking $g(X)=X$ and $h(Y)=Y$ shows independence implies zero covariance.

The reverse fails generally.

### Characteristic functions

Independence is equivalent to joint characteristic-function factorisation:

$$
\varphi_{X,Y}(s,t)
=
\varphi_X(s)\varphi_Y(t).
$$

Characteristic functions always exist, so this provides a powerful general tool.

### Gaussian exception

For jointly multivariate-normal variables, zero covariance implies independence.

This exceptional property explains why covariance structure is so informative in Gaussian models.

### Pairwise versus mutual independence

Variables can be pairwise independent without being jointly independent.

Therefore checking every correlation or pairwise factorisation does not establish mutual independence of a multivariate system.

### Conditional independence

$X\perp Y\mid Z$ is a separate property.

Marginal independence can disappear after conditioning, and marginal dependence can disappear after conditioning.

This is the language of DAGs, graphical models and causal reasoning.
  $mat_v3_independence_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: independence',
  $mat_v3_independence_1200$
### Problem 1

If $P(A)=0.5$, $P(B)=0.4$ and independent, find intersection.

**Solution:**

$$
0.5(0.4)=0.2.
$$

### Problem 2

Can mutually exclusive positive-probability events be independent?

**Solution:** No. Their intersection is zero but product of marginals is positive.

### Problem 3

Give an example of uncorrelated but dependent variables.

**Solution:** Let $X$ be symmetric around zero and $Y=X^2$. Then covariance can be zero while $Y$ is completely determined by $X$.

### Problem 4

Why does zero covariance imply independence for jointly Gaussian variables?

**Solution:** The multivariate normal joint density/characteristic function is fully determined by mean and covariance; zero cross-covariance factorises the relevant blocks.

### Problem 5

What is the difference between pairwise and mutual independence?

**Solution:** Pairwise checks every pair; mutual independence requires factorisation for all finite subcollections.

### Problem 6

Why is independence important for standard errors?

**Solution:** It removes covariance terms in variance-of-sum formulas. Dependence changes uncertainty even if point estimates are unchanged.
  $mat_v3_independence_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'independence' or c2.name = 'Statistical Independence' order by case when c2.slug = 'independence' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_independence_1300$
Independence means that the joint distribution factorises.

It is much stronger than zero correlation.

## 1. Event independence

Events $A,B$ are independent if

$$
P(A\cap B)=P(A)P(B).
$$

When probabilities are positive, this is equivalent to

$$
P(A\mid B)=P(A).
$$

Knowing $B$ does not change the probability of $A$.

## 2. Random-variable independence

$X,Y$ are independent if

$$
P(X\in A,Y\in B)
=
P(X\in A)P(Y\in B)
$$

for all measurable sets.

This is an entire-family condition, not a single equation.

## 3. Density factorisation

If a joint density exists,

$$
f_{X,Y}(x,y)
=
f_X(x)f_Y(y)
$$

almost everywhere.

## 4. Function factorisation

For suitable functions,

$$
E[g(X)h(Y)]
=
E[g(X)]E[h(Y)].
$$

Setting $g(X)=X$ and $h(Y)=Y$ gives zero covariance.

## 5. Uncorrelated is weaker

A nonlinear relationship can produce zero covariance.

If $X$ is symmetric and

$$
Y=X^2,
$$

then $Y$ is completely determined by $X$ but covariance may be zero.

## 6. Gaussian exception

For jointly normal variables, zero covariance implies independence.

This special property is one reason Gaussian models are mathematically convenient.

## 7. Pairwise versus mutual independence

Three variables can be independent in every pair but not jointly independent.

Mutual independence requires factorisation for every finite subcollection.

## 8. Conditional independence

$$
X\perp Y\mid Z
$$

means the conditional joint distribution factorises given $Z$.

This is different from marginal independence.

Conditional independences define the structure of graphical models.

## 9. Independence and variance

For independent variables,

$$
Var(X+Y)
=
Var(X)+Var(Y).
$$

Without independence, covariance terms remain.

## 10. Independence and likelihood

The familiar product likelihood for iid data depends on independence.

Repeated measurements, clusters and time series violate this structure.

## 11. Randomisation

Random assignment creates independence between treatment and potential outcomes by design, forming the foundation of causal identification in experiments.

## 12. Final principle

Independence is a statement about the entire probability structure.

Correlation is only one summary of that structure.

Confusing them leads to errors in probability, regression and causal reasoning.
  $mat_v3_independence_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Bayes Theorem · bayes-theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'definition',
  'Bayes theorem as reversal of conditioning',
  $mat_v3_bayes_theorem_100$
For events $A$ and $B$ with positive probabilities,

$$
P(A\mid B)
=
\frac{P(B\mid A)P(A)}{P(B)}.
$$

For a partition $A_1,\ldots,A_k$,

$$
P(A_j\mid B)
=
\frac{
P(B\mid A_j)P(A_j)
}{
\sum_iP(B\mid A_i)P(A_i)
}.
$$

![Bayes theorem](/academic/probability/bayes-theorem.svg)

The prior $P(A_j)$ is updated by how compatible the evidence $B$ is with each hypothesis.
  $mat_v3_bayes_theorem_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'proof',
  'Derivation from the multiplication rule',
  $mat_v3_bayes_theorem_200$
The joint probability can be written in two ways:

$$
P(A\cap B)
=
P(B\mid A)P(A)
$$

and

$$
P(A\cap B)
=
P(A\mid B)P(B).
$$

Equate them:

$$
P(A\mid B)P(B)
=
P(B\mid A)P(A).
$$

Divide by $P(B)$:

$$
P(A\mid B)
=
\frac{P(B\mid A)P(A)}{P(B)}.
$$

Substituting the law of total probability for $P(B)$ gives the partition form.
  $mat_v3_bayes_theorem_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'research_connection',
  'Posterior odds = prior odds × likelihood ratio',
  $mat_v3_bayes_theorem_300$
For two hypotheses $H_1,H_0$,

$$
\frac{P(H_1\mid D)}{P(H_0\mid D)}
=
\frac{P(H_1)}{P(H_0)}
\frac{P(D\mid H_1)}{P(D\mid H_0)}.
$$

Thus

$$
\text{posterior odds}
=
\text{prior odds}
\times
\text{likelihood ratio}.
$$

This form separates baseline plausibility from evidential strength.

For continuous parameters $\theta$,

$$
\pi(\theta\mid y)
\propto
L(\theta;y)\pi(\theta),
$$

where the normalizing constant is the marginal likelihood.

Bayesian inference is therefore probability calculus applied to uncertain parameters under an explicit prior model.
  $mat_v3_bayes_theorem_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'counterexample',
  'Base-rate neglect in diagnostic testing',
  $mat_v3_bayes_theorem_400$
Suppose disease prevalence is 1%, sensitivity is 95% and specificity is 95%.

Then among 10,000 people, roughly:

- 100 have disease; about 95 test positive;
- 9900 do not; about 495 test positive.

So

$$
P(D\mid+)
=
\frac{95}{95+495}
\approx0.161.
$$

Despite 95% sensitivity and specificity, the posterior disease probability after a positive test is only about 16%.

Ignoring the base rate produces severe overinterpretation.
  $mat_v3_bayes_theorem_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'worked_example',
  'Full Bayesian update for a diagnostic test',
  $mat_v3_bayes_theorem_500$
Let prevalence be

$$
P(D)=0.10,
$$

sensitivity

$$
P(+\mid D)=0.90,
$$

and specificity

$$
P(-\mid D^c)=0.95.
$$

False-positive rate is

$$
P(+\mid D^c)=0.05.
$$

Evidence probability:

$$
P(+)
=
0.90(0.10)+0.05(0.90)
=
0.135.
$$

Posterior:

$$
P(D\mid+)
=
\frac{0.90(0.10)}{0.135}
=
0.667.
$$

The posterior differs from sensitivity because the conditioning event is reversed.
  $mat_v3_bayes_theorem_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python prior-sensitivity analysis',
  $mat_v3_bayes_theorem_600$
## R

```r
sens <- .90
spec <- .95

prior <- seq(.001,.5,length.out=500)

post <- sens*prior /
  (sens*prior + (1-spec)*(1-prior))

plot(prior,post,type="l")
```

## Python

```python
import numpy as np
import matplotlib.pyplot as plt

sens=.90
spec=.95

prior=np.linspace(.001,.5,500)

post=sens*prior / (
    sens*prior + (1-spec)*(1-prior)
)

plt.plot(prior,post)
plt.show()
```

The same test properties yield very different posteriors across baseline prevalence.
  $mat_v3_bayes_theorem_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'exam_strategy',
  'Bayes mastery',
  $mat_v3_bayes_theorem_700$
### 1. What are the three main ingredients?

Prior, likelihood and evidence/normalization.

### 2. Why is $P(D\mid+)$ not sensitivity?

Sensitivity is $P(+\mid D)$; the conditioning is reversed.

### 3. What does a likelihood ratio do?

Multiplies prior odds to produce posterior odds.

### 4. Does Bayesian updating itself establish causal effects?

No. Causal claims require a causal model/design in addition to probability updating.
  $mat_v3_bayes_theorem_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_bayes_theorem_800$
## Bayes theorem separates prior plausibility from evidential compatibility

The posterior is proportional to

$$
\text{likelihood}\times\text{prior}.
$$

This compact formula is a consequence of conditional probability, but it becomes a full inferential framework when unknown parameters are assigned probability distributions.

### Diagnostic testing

Sensitivity and specificity are properties conditional on disease status.

Positive predictive value depends on prevalence.

Bayes theorem is therefore essential whenever base rates vary between populations.

A screening test can have identical sensitivity/specificity in two populations yet very different posterior probabilities after a positive result.

### Likelihood ratios

For binary evidence,

$$
LR^+=\frac{\text{sensitivity}}{1-\text{specificity}}.
$$

Posterior odds equal prior odds times $LR^+$.

This makes evidence transportable on the odds scale while prevalence enters through the prior.

### Bayesian parameter inference

For continuous parameter $\theta$,

$$
\pi(\theta\mid y)
=
\frac{L(\theta;y)\pi(\theta)}
{\int L(u;y)\pi(u)\,du}.
$$

The denominator is the marginal likelihood/evidence.

Posterior summaries can include means, medians, credible intervals and posterior probabilities of clinically meaningful regions.

### Prior sensitivity

Priors can be weakly informative, strongly informative or hierarchical. A rigorous analysis examines whether conclusions are robust to scientifically plausible prior choices.

### Bayes is not automatically causal

Updating beliefs about parameters within an observational model does not identify intervention effects. Causal inference still requires assumptions about confounding, selection, consistency and treatment assignment.
  $mat_v3_bayes_theorem_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_bayes_theorem_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **bayes theorem** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_bayes_theorem_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_bayes_theorem_1000$
## Conjugacy, marginal likelihood and Bayesian evidence

Bayes theorem becomes computationally concrete when prior and likelihood combine algebraically.

### Beta-binomial conjugacy

Let

$$
p\sim Beta(a,b)
$$

and observe

$$
X\mid p\sim Binomial(n,p).
$$

The posterior kernel is

$$
p^x(1-p)^{n-x}
p^{a-1}(1-p)^{b-1},
$$

so

$$
p\mid X=x
\sim
Beta(a+x,b+n-x).
$$

Prior pseudo-counts and observed counts update additively.

### Posterior predictive distribution

For a future Bernoulli outcome $Y$,

$$
P(Y=1\mid data)
=
E[p\mid data]
=
\frac{a+x}{a+b+n}.
$$

Prediction averages over parameter uncertainty rather than plugging in one estimate.

### Marginal likelihood

The evidence for model $M$ is

$$
p(y\mid M)
=
\int p(y\mid\theta,M)\pi(\theta\mid M)\,d\theta.
$$

A Bayes factor compares marginal likelihoods:

$$
BF_{10}
=
\frac{p(y\mid M_1)}{p(y\mid M_0)}.
$$

Unlike a likelihood ratio at fitted parameter values, the marginal likelihood averages across the prior parameter space and therefore includes an automatic complexity penalty.

### Prior predictive checking

Before seeing data, the prior and likelihood imply

$$
p(y)=\int p(y\mid\theta)\pi(\theta)d\theta.
$$

If this predicts absurd datasets, the prior/model combination should be reconsidered.

Bayesian rigor therefore includes prior predictive calibration, posterior checking and sensitivity analysis—not simply applying Bayes theorem numerically.
  $mat_v3_bayes_theorem_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'research_connection',
  'Bayesian updating, conjugacy, posterior prediction and model evidence',
  $mat_v3_bayes_theorem_1100$
Bayes theorem is more than reversing a conditional probability.

For parameter $\theta$ and data $y$,

$$
\pi(\theta\mid y)
=
\frac{
p(y\mid\theta)\pi(\theta)
}{
p(y)
},
$$

where

$$
p(y)
=
\int
p(y\mid\theta)\pi(\theta)\,d\theta.
$$

### Beta-binomial update

Suppose

$$
p\sim Beta(a,b)
$$

and

$$
X\mid p\sim Binomial(n,p).
$$

The posterior is

$$
p\mid X=x
\sim
Beta(a+x,b+n-x).
$$

Prior and data information combine through updated pseudo-counts.

### Posterior prediction

For a future Bernoulli outcome,

$$
P(Y_{new}=1\mid data)
=
E[p\mid data]
=
\frac{a+x}{a+b+n}.
$$

Prediction integrates over posterior parameter uncertainty rather than plugging in one estimate.

### Prior predictive checking

Before observing data,

$$
p(y)
=
\int
p(y\mid\theta)\pi(\theta)\,d\theta
$$

describes what datasets the model expects.

If it places substantial probability on scientifically impossible outcomes, the prior/model requires revision.

### Bayes factors

For two models,

$$
BF_{10}
=
\frac{p(y\mid M_1)}
{p(y\mid M_0)}.
$$

The marginal likelihood averages likelihood across the prior parameter space.

This differs fundamentally from a p-value.

### Causal caution

Bayesian updating does not automatically identify causal effects. A posterior based on a confounded observational likelihood remains dependent on causal assumptions about adjustment and selection.
  $mat_v3_bayes_theorem_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: Bayes theorem',
  $mat_v3_bayes_theorem_1200$
### Problem 1 — diagnostic test

Disease prevalence is 1%.

Sensitivity = 90%.

Specificity = 95%.

For 10,000 people:

- expected diseased = 100;
- true positives = 90;
- non-diseased = 9,900;
- false positives = 495.

Therefore

$$
P(D\mid +)
=
\frac{90}{90+495}
\approx0.154.
$$

A 90% sensitive test can have only about 15% positive predictive value in a low-prevalence population.

### Problem 2

State posterior odds form.

**Solution:**

$$
\text{posterior odds}
=
\text{prior odds}
\times
\text{likelihood ratio}.
$$

### Problem 3

Why does predictive value change across populations even if sensitivity/specificity do not?

**Solution:** Prior disease prevalence changes.

### Problem 4

Beta(1,1) prior plus 8 successes in 10 trials gives what posterior?

**Solution:**

$$
Beta(9,3).
$$

### Problem 5

What is the difference between a 95% Bayesian credible interval and a frequentist 95% confidence interval?

**Solution:** Credible interval assigns posterior probability to parameter values under prior/model; confidence interval is a repeated-sampling procedure with coverage calibration.

### Problem 6

Can Bayes theorem fix selection bias automatically?

**Solution:** No. Bayesian inference still requires a valid likelihood/causal model for the observed-data mechanism.
  $mat_v3_bayes_theorem_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bayes-theorem' or c2.name = 'Bayes Theorem' order by case when c2.slug = 'bayes-theorem' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_bayes_theorem_1300$
Bayes theorem describes how probability changes when evidence is observed.

Its algebra is elementary; its implications are profound.

## 1. Basic theorem

For $P(B)>0$,

$$
P(A\mid B)
=
\frac{
P(B\mid A)P(A)
}{
P(B)
}.
$$

The denominator can be expanded using total probability.

## 2. Diagnostic testing

Let $D$ denote disease and $+$ a positive test.

Sensitivity is

$$
P(+\mid D).
$$

Specificity is

$$
P(-\mid D^c).
$$

Positive predictive value is

$$
P(D\mid +).
$$

These are not the same.

PPV depends strongly on prevalence

$$
P(D).
$$

This is the base-rate lesson of Bayes theorem.

## 3. Odds form

Bayes can be written:

$$
\text{posterior odds}
=
\text{prior odds}
\times
\text{likelihood ratio}.
$$

For a positive diagnostic test,

$$
LR^+
=
\frac{
sensitivity
}{
1-specificity
}.
$$

This separates baseline plausibility from evidential strength.

## 4. Parameter inference

For parameter $\theta$,

$$
\pi(\theta\mid y)
\propto
L(\theta;y)\pi(\theta).
$$

The posterior combines prior and likelihood.

## 5. Conjugacy

With

$$
p\sim Beta(a,b)
$$

and binomial data $x$ of $n$,

$$
p\mid x
\sim
Beta(a+x,b+n-x).
$$

This gives an exact analytic update.

## 6. Posterior prediction

A future observation should average over posterior parameter uncertainty.

For Bernoulli prediction,

$$
P(Y_{new}=1\mid data)
=
E[p\mid data].
$$

## 7. Prior predictive distribution

Before observing data,

$$
p(y)
=
\int
p(y\mid\theta)\pi(\theta)d\theta.
$$

This allows checking whether prior and likelihood imply plausible datasets.

## 8. Marginal likelihood and Bayes factors

Model evidence is

$$
p(y\mid M)
=
\int
p(y\mid\theta,M)
\pi(\theta\mid M)
d\theta.
$$

Bayes factors compare these integrated evidences.

They are sensitive to prior specification.

## 9. Credible intervals

A 95% credible interval can be interpreted as containing 95% posterior probability under the model/prior.

This differs from frequentist confidence-interval coverage.

## 10. Hierarchical Bayes

Bayesian models naturally share information across groups through common hyperparameters.

This produces partial pooling.

The mechanism is a sophisticated form of repeated Bayes updating.

## 11. Causal inference

Bayesian estimation does not remove confounding automatically.

If the likelihood corresponds to a biased observational comparison, posterior precision can become very high around a biased causal target.

Causal assumptions remain necessary.

## 12. Final principle

Bayes theorem is not merely a formula for reversing conditional probabilities.

It is a general framework for combining prior information, likelihood evidence and predictive uncertainty—provided the probability model itself is scientifically credible.
  $mat_v3_bayes_theorem_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

commit;
