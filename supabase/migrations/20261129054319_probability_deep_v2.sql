begin;

-- ================================================================
-- MAT DEEP CONTENT V2 — PROBABILITY
-- Replace existing draft content/objectives for this domain.
-- Preserve review/approved/published content.
-- ================================================================

delete from public.academic_content_blocks
where lifecycle_status = 'draft'
  and concept_id in (
    select id
    from public.academic_concepts
    where slug in ('addition-rule', 'multiplication-rule', 'conditional-probability', 'independence', 'bayes-theorem')
  );

-- Existing learning objectives are intentionally preserved.
-- academic_question_objectives references their stable IDs.
-- Deep-v2 objectives are added below using ON CONFLICT DO NOTHING.
-- Any legacy-objective cleanup must happen only after explicit question remapping.

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'State and derive finite inclusion-exclusion for two events.',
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
  'Use complement and addition rules in overlapping-event problems.',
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
  'Generalize inclusion-exclusion to three and finitely many events.',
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
  'Connect the rule to indicator variables and expectations.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Avoid mutual-exclusivity and independence confusions.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Verify probability identities computationally and by simulation.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'addition-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the multiplication rule from conditional probability.',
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
  'Compute sequential-event probabilities using probability trees.',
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
  'Extend to chains of multiple events.',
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
  'Explain simplification under independence.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish conditional dependence from causal sequence.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Simulate chained events computationally.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'multiplication-rule'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define conditional probability and its denominator/reference-population meaning.',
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
  'Compute conditional, joint and marginal probabilities from tables and trees.',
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
  'Derive the law of total probability.',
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
  'Connect conditioning to random variables and conditional expectation.',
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
  'Recognise selection/collider effects induced by conditioning.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'conditional-probability'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use simulation to verify conditional identities.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'conditional-probability'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define independence through factorization and conditional invariance.',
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
  'Distinguish pairwise, mutual and conditional independence.',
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
  'Prove closure properties for complements and measurable functions.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish independence from zero covariance and mutual exclusivity.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect independence to joint density/pmf factorization.',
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
  'Construct and simulate independent/dependent examples.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive Bayes theorem from the multiplication rule.',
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
  'Compute posterior probabilities from priors, likelihoods and evidence.',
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
  'Express Bayes theorem in odds and likelihood-ratio form.',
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
  'Understand base-rate effects in diagnostic testing.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Generalize from finite hypotheses to Bayesian parameter inference.',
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
  'Distinguish Bayesian updating from causal inference.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Perform sensitivity analysis to priors computationally.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'bayes-theorem'
on conflict (concept_id, objective) do nothing;


-- ---------------------------------------------------------------
-- addition-rule
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Addition rule and inclusion-exclusion for events',
  $mat_pre_v2_addition_rule_100$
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
  $mat_pre_v2_addition_rule_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Set decomposition proof and three-event inclusion-exclusion',
  $mat_pre_v2_addition_rule_200$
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
  $mat_pre_v2_addition_rule_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Indicator-variable derivation and Bonferroni bounds',
  $mat_pre_v2_addition_rule_300$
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
  $mat_pre_v2_addition_rule_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked overlap problem',
  $mat_pre_v2_addition_rule_400$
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
  $mat_pre_v2_addition_rule_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Mutually exclusive versus independent events',
  $mat_pre_v2_addition_rule_500$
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
  $mat_pre_v2_addition_rule_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python simulation of inclusion-exclusion',
  $mat_pre_v2_addition_rule_600$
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
  $mat_pre_v2_addition_rule_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Addition-rule mastery',
  $mat_pre_v2_addition_rule_700$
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
  $mat_pre_v2_addition_rule_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_addition_rule_800$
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
  $mat_pre_v2_addition_rule_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_addition_rule_900$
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
  $mat_pre_v2_addition_rule_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_addition_rule_1000$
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
  $mat_pre_v2_addition_rule_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'addition-rule';


-- ---------------------------------------------------------------
-- multiplication-rule
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Multiplication rule as factorization through conditioning',
  $mat_pre_v2_multiplication_rule_100$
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
  $mat_pre_v2_multiplication_rule_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Chain rule for multiple events',
  $mat_pre_v2_multiplication_rule_200$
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
  $mat_pre_v2_multiplication_rule_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Independence as factorization of the multiplication rule',
  $mat_pre_v2_multiplication_rule_300$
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
  $mat_pre_v2_multiplication_rule_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Sequential sampling without replacement',
  $mat_pre_v2_multiplication_rule_400$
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
  $mat_pre_v2_multiplication_rule_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why multiplying marginal probabilities can be wrong',
  $mat_pre_v2_multiplication_rule_500$
Suppose two cards are drawn without replacement from a standard deck.

The probability of an ace on the first draw is $4/52$.

After drawing an ace, the probability of an ace on the second is $3/51$, not $4/52$.

Multiplying marginals as though draws were independent overstates the joint probability.

Dependence is not a technical afterthought; it changes the factorization itself.
  $mat_pre_v2_multiplication_rule_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python simulation of dependent sequential events',
  $mat_pre_v2_multiplication_rule_600$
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
  $mat_pre_v2_multiplication_rule_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Multiplication-rule mastery',
  $mat_pre_v2_multiplication_rule_700$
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
  $mat_pre_v2_multiplication_rule_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_multiplication_rule_800$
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
  $mat_pre_v2_multiplication_rule_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_multiplication_rule_900$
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
  $mat_pre_v2_multiplication_rule_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_multiplication_rule_1000$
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
  $mat_pre_v2_multiplication_rule_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'multiplication-rule';


-- ---------------------------------------------------------------
-- conditional-probability
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Conditional probability as probability on a restricted universe',
  $mat_pre_v2_conditional_probability_100$
For events $A$ and $B$ with $P(B)>0$,

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}.
$$

Conditioning changes the reference population from the whole sample space to the event $B$.

![Conditional probability](/academic/probability/conditional-probability.svg)

This denominator logic is central in contingency tables, diagnostic testing, survival analysis, missing-data mechanisms and Bayesian reasoning.
  $mat_pre_v2_conditional_probability_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Law of total probability from a partition',
  $mat_pre_v2_conditional_probability_200$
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
  $mat_pre_v2_conditional_probability_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Conditioning, sigma-fields and conditional expectation',
  $mat_pre_v2_conditional_probability_300$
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
  $mat_pre_v2_conditional_probability_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Conditioning can create association: collider selection',
  $mat_pre_v2_conditional_probability_400$
Suppose two independent causes $X$ and $Y$ both influence selection $S$.

Marginally, $X$ and $Y$ may be independent.

Among selected observations with $S=1$, learning that $X$ is low can make a high $Y$ more likely because either cause can explain selection.

Thus

$$
P(X,Y\mid S=1)
$$

can show association created by conditioning.

This is a probability phenomenon underlying collider bias in causal inference.
  $mat_pre_v2_conditional_probability_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Conditional probabilities from a diagnostic table',
  $mat_pre_v2_conditional_probability_500$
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
  $mat_pre_v2_conditional_probability_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python conditional probability simulation',
  $mat_pre_v2_conditional_probability_600$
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
  $mat_pre_v2_conditional_probability_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Conditional probability mastery',
  $mat_pre_v2_conditional_probability_700$
### 1. Why must $P(B)>0$?

Because conditioning divides by $P(B)$.

### 2. Is $P(A\mid B)=P(B\mid A)$?

Generally no.

### 3. What does total probability do?

Averages conditional probabilities across a partition using stratum probabilities as weights.

### 4. Can conditioning create dependence?

Yes, particularly when conditioning on a common effect/selection event.
  $mat_pre_v2_conditional_probability_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_conditional_probability_800$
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
  $mat_pre_v2_conditional_probability_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_conditional_probability_900$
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
  $mat_pre_v2_conditional_probability_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_conditional_probability_1000$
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
  $mat_pre_v2_conditional_probability_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'conditional-probability';


-- ---------------------------------------------------------------
-- independence
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Event independence and factorization',
  $mat_pre_v2_independence_100$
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
  $mat_pre_v2_independence_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Complement closure and function closure',
  $mat_pre_v2_independence_200$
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
  $mat_pre_v2_independence_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Pairwise versus mutual independence',
  $mat_pre_v2_independence_300$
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
  $mat_pre_v2_independence_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Zero correlation does not imply independence',
  $mat_pre_v2_independence_400$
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
  $mat_pre_v2_independence_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Checking independence in a 2x2 table',
  $mat_pre_v2_independence_500$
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
  $mat_pre_v2_independence_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python simulation: pairwise but not mutual independence',
  $mat_pre_v2_independence_600$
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
  $mat_pre_v2_independence_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Independence mastery',
  $mat_pre_v2_independence_700$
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
  $mat_pre_v2_independence_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_independence_800$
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
  $mat_pre_v2_independence_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_independence_900$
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
  $mat_pre_v2_independence_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_independence_1000$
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
  $mat_pre_v2_independence_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'independence';


-- ---------------------------------------------------------------
-- bayes-theorem
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Bayes theorem as reversal of conditioning',
  $mat_pre_v2_bayes_theorem_100$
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
  $mat_pre_v2_bayes_theorem_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Derivation from the multiplication rule',
  $mat_pre_v2_bayes_theorem_200$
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
  $mat_pre_v2_bayes_theorem_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Posterior odds = prior odds × likelihood ratio',
  $mat_pre_v2_bayes_theorem_300$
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
  $mat_pre_v2_bayes_theorem_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Base-rate neglect in diagnostic testing',
  $mat_pre_v2_bayes_theorem_400$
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
  $mat_pre_v2_bayes_theorem_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Full Bayesian update for a diagnostic test',
  $mat_pre_v2_bayes_theorem_500$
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
  $mat_pre_v2_bayes_theorem_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python prior-sensitivity analysis',
  $mat_pre_v2_bayes_theorem_600$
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
  $mat_pre_v2_bayes_theorem_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Bayes mastery',
  $mat_pre_v2_bayes_theorem_700$
### 1. What are the three main ingredients?

Prior, likelihood and evidence/normalization.

### 2. Why is $P(D\mid+)$ not sensitivity?

Sensitivity is $P(+\mid D)$; the conditioning is reversed.

### 3. What does a likelihood ratio do?

Multiplies prior odds to produce posterior odds.

### 4. Does Bayesian updating itself establish causal effects?

No. Causal claims require a causal model/design in addition to probability updating.
  $mat_pre_v2_bayes_theorem_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_bayes_theorem_800$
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
  $mat_pre_v2_bayes_theorem_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_bayes_theorem_900$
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
  $mat_pre_v2_bayes_theorem_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_bayes_theorem_1000$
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
  $mat_pre_v2_bayes_theorem_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Probability. Independent MAT university-level material spanning probability axioms, conditioning, independence, Bayes reasoning and modern probabilistic modelling; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bayes-theorem';

commit;
