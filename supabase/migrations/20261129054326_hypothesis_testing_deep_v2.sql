begin;

-- ================================================================
-- MAT DEEP CONTENT V2 — HYPOTHESIS TESTING
-- Replace existing draft content/objectives for this domain.
-- Preserve review/approved/published content.
-- ================================================================

delete from public.academic_content_blocks
where lifecycle_status = 'draft'
  and concept_id in (
    select id
    from public.academic_concepts
    where slug in ('null-alternative-hypotheses', 'test-statistic', 'p-value', 'significance-level', 'type-i-error', 'type-ii-error', 'statistical-power')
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
  'Define null and alternative hypotheses as restrictions on a statistical model.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish simple, composite, one-sided and two-sided hypotheses.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Translate scientific questions into estimands and testable hypotheses.',
  'evaluate',
  30
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect hypothesis testing to likelihood, decision rules and confidence sets.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Avoid treating failure to reject as proof of the null.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand equivalence and non-inferiority hypotheses.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish statistical from scientific null hypotheses.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define a test statistic and its null reference distribution.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct standardized score-type statistics from estimator minus null value.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive z, t, chi-square and F statistics from pivotal quantities.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect likelihood-ratio, Wald and score statistics.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand nuisance parameters and studentization.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use permutation/randomization statistics under exchangeability.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise boundary and nonregular cases.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute and simulate null test-statistic distributions.',
  'apply',
  80
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define a p-value as a null-tail probability for a specified statistic.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove super-uniform validity under a correctly calibrated null.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret p-values without posterior-probability or effect-size errors.',
  'evaluate',
  30
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand discrete, randomized and exact p-values.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain optional stopping, selection and multiple testing effects.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect p-values to confidence sets and test inversion.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish local evidence from global false-discovery control.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define alpha as a pre-specified Type I error budget.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain rejection regions and critical values.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand alpha choice as a decision/design parameter.',
  'evaluate',
  30
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect alpha to confidence levels and multiple testing.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand alpha spending in sequential designs.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Avoid post hoc alpha changes and dichotomous interpretation.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define Type I error and size of a test.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish pointwise and supremum null error control.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Type I error to p-value validity and rejection regions.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand multiplicity and repeated-look inflation.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare FWER and FDR error concepts.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise that alpha is long-run conditional control, not case-specific probability.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define Type II error at a specified alternative.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive beta from a rejection region and alternative distribution.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect beta to power and effect size.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand dependence on sample size, variance, alpha and true parameter.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish point alternatives from composite alternative power functions.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Avoid interpreting non-significance without considering beta/power.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define power as rejection probability under alternatives.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive sample-size relationships for z-based tests.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand effect size, variance, alpha and allocation impacts.',
  'evaluate',
  30
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect power to Neyman-Pearson optimality and likelihood ratios.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand multiple testing, sequential designs and adaptive power.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish observed/post-hoc power from design-stage power.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Perform power and sample-size calculations computationally.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Integrate power with precision, ethics and smallest important effects.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;


-- ---------------------------------------------------------------
-- null-alternative-hypotheses
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Null and alternative hypotheses as model restrictions',
  $mat_pre_v2_null_alternative_hypotheses_100$
A statistical hypothesis is a statement about a parameter or probability law.

A null hypothesis often has the form

$$
H_0:\theta\in\Theta_0,
$$

while the alternative is

$$
H_1:\theta\in\Theta_1.
$$

For a two-sided mean test,

$$
H_0:\mu=\mu_0,
\qquad
H_1:\mu\ne\mu_0.
$$

The null is not automatically “no effect” in a substantive sense. It is a mathematical restriction chosen to address a scientific question.

Good testing starts by defining the estimand first. Otherwise a formally correct p-value may answer the wrong question.

## Visual intuition

![Null Alternative Hypotheses](/academic/hypothesis-testing/null-alternative-hypotheses.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_null_alternative_hypotheses_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Simple, composite, one-sided and two-sided hypotheses',
  $mat_pre_v2_null_alternative_hypotheses_200$
A hypothesis is **simple** if it specifies the full distribution/parameter exactly.

It is **composite** if it contains multiple parameter values.

For example,

$$
H_0:\mu=0
$$

is simple for $\mu$ if no nuisance parameters remain unspecified, whereas

$$
H_0:\mu\le0
$$

is composite.

A one-sided alternative

$$
H_1:\mu>0
$$

asks a directional question.

A two-sided alternative

$$
H_1:\mu\ne0
$$

allocates evidence to both directions.

Direction should be specified before seeing the data. Choosing one-sided testing after observing the sign inflates Type I error.
  $mat_pre_v2_null_alternative_hypotheses_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Likelihood geometry and nested hypotheses',
  $mat_pre_v2_null_alternative_hypotheses_300$
In parametric models, hypotheses often correspond to subsets of parameter space.

A likelihood-ratio test compares

$$
\sup_{\theta\in\Theta_0}L(\theta)
$$

with

$$
\sup_{\theta\in\Theta}L(\theta).
$$

The null restricts optimization to a lower-dimensional set.

For regular nested models, twice the log-likelihood difference often converges to a chi-square distribution with degrees of freedom equal to the difference in parameter dimensions.

This geometric viewpoint unifies tests in regression, ANOVA, GLMs and survival models.
  $mat_pre_v2_null_alternative_hypotheses_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Equivalence and non-inferiority reverse the usual null logic',
  $mat_pre_v2_null_alternative_hypotheses_400$
In equivalence testing, the scientific claim is that an effect lies within a practically negligible region

$$
(-\Delta,\Delta).
$$

A common null is

$$
H_0:\theta\le-\Delta
\quad\text{or}\quad
\theta\ge\Delta,
$$

with alternative

$$
H_1:-\Delta<\theta<\Delta.
$$

Thus rejection supports equivalence rather than difference.

Non-inferiority similarly defines a margin before analysis.

These frameworks show that “null = no effect” is not a universal testing principle.
  $mat_pre_v2_null_alternative_hypotheses_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Failure to reject does not prove the null',
  $mat_pre_v2_null_alternative_hypotheses_500$
Suppose a study estimates a mean difference of 2 with SE 5.

A two-sided test of zero may fail to reject.

That does not show the true effect is exactly zero. The data are also compatible with moderately positive and negative effects.

To argue that effects are negligibly small, define a meaningful equivalence margin and use an equivalence procedure or inspect a sufficiently precise confidence interval.
  $mat_pre_v2_null_alternative_hypotheses_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python hypothesis specification and confidence-set duality',
  $mat_pre_v2_null_alternative_hypotheses_600$
## R

```r
x <- rnorm(40, mean=.4, sd=1)

t.test(
  x,
  mu=0,
  alternative="two.sided"
)

t.test(
  x,
  mu=0,
  alternative="greater"
)
```

## Python

```python
import numpy as np
from scipy.stats import ttest_1samp

rng=np.random.default_rng(30)
x=rng.normal(.4,1,40)

ttest_1samp(
    x,
    popmean=0,
    alternative="two-sided"
)

ttest_1samp(
    x,
    popmean=0,
    alternative="greater"
)
```

Compare the alternative chosen before analysis with the resulting confidence interval.
  $mat_pre_v2_null_alternative_hypotheses_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Hypothesis-formulation mastery',
  $mat_pre_v2_null_alternative_hypotheses_700$
### 1. Is $H_0$ always “no effect”?

No.

### 2. What makes a hypothesis composite?

It contains more than one parameter/distribution value.

### 3. Can a non-significant test establish equivalence?

No.

### 4. When should direction be chosen?

Before examining the outcome data.

### 5. What comes before a hypothesis?

A clearly defined scientific estimand/question.
  $mat_pre_v2_null_alternative_hypotheses_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'From a scientific estimand to a testable null restriction',
  $mat_pre_v2_null_alternative_hypotheses_800$
Suppose the scientific estimand is a treatment mean difference

$$
\Delta=E[Y(1)]-E[Y(0)].
$$

A superiority question may be formalized as

$$
H_0:\Delta\le0
$$

against

$$
H_1:\Delta>0.
$$

An equivalence question with margin $\delta>0$ instead uses

$$
H_0:|\Delta|\ge\delta
$$

against

$$
H_1:|\Delta|<\delta.
$$

The mathematics changes because the scientific claim changes.

A valid workflow is therefore:

1. define population;
2. define intervention/exposure and outcome;
3. define estimand;
4. define clinically/scientifically meaningful null region;
5. choose a statistic whose sampling distribution is calibrated under that null.

This derivation from estimand to parameter-space restriction prevents automatic use of the point null $\theta=0$ when it is scientifically irrelevant.
  $mat_pre_v2_null_alternative_hypotheses_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked superiority versus equivalence hypotheses',
  $mat_pre_v2_null_alternative_hypotheses_900$
Suppose a new assay differs from the reference assay by mean measurement error $\Delta$.

If the question is "Are they exactly identical?", one might test

$$
H_0:\Delta=0.
$$

But exact equality is rarely scientifically plausible.

Suppose differences within $\pm2$ units are operationally negligible.

Equivalence testing instead defines

$$
H_0:\Delta\le-2\ \text{or}\ \Delta\ge2
$$

against

$$
H_1:-2<\Delta<2.
$$

A narrow confidence interval contained entirely within $(-2,2)$ supports equivalence.

A non-significant ordinary test of $\Delta=0$ does not.
  $mat_pre_v2_null_alternative_hypotheses_900$,
  900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_null_alternative_hypotheses_1000$
## Hypotheses should encode the scientific claim, not a ritual point null

The most important step in testing occurs before calculating any statistic.

### Parameter space

A null hypothesis defines a subset of possible data-generating parameter values.

The alternative defines the competing subset.

Tests then control error probabilities for decisions between these regions.

### Point nulls

Exact-zero nulls are mathematically convenient and historically common.

They can be scientifically uninteresting when tiny nonzero effects are inevitable.

In very large samples, point-null tests can reject effects too small to matter.

### Directional alternatives

A one-sided test is appropriate only when effects in the opposite direction would not lead to the same scientific claim and the direction is chosen prospectively.

If harm in the opposite direction matters, simply ignoring that tail can be unethical or misleading.

### Equivalence and non-inferiority

These designs begin from a smallest important difference.

The null represents unacceptable difference, and rejection supports practical similarity or acceptable loss.

This reverses the ordinary significance-testing narrative.

### Composite hypotheses and nuisance parameters

Real tests usually include nuisance parameters such as unknown variance.

A test must maintain its size across the entire null parameter set, not just one convenient value.

### Scientific discipline

Every hypothesis should be accompanied by:

- target population;
- estimand;
- effect scale;
- direction;
- meaningful margin if applicable;
- analysis model;
- multiplicity family.

This transforms hypothesis testing from a p-value ritual into formal decision design.
  $mat_pre_v2_null_alternative_hypotheses_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_null_alternative_hypotheses_1100$
For **null alternative hypotheses**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_pre_v2_null_alternative_hypotheses_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_null_alternative_hypotheses_1200$
## Parameter-space geometry, nuisance parameters and composite hypotheses

In realistic models, hypotheses rarely specify every parameter.

Suppose

$$
Y_i\sim N(\mu,\sigma^2)
$$

and we test

$$
H_0:\mu=0.
$$

The variance $\sigma^2$ is a nuisance parameter present under both null and alternative.

The null parameter space is

$$
\Theta_0=\{(0,\sigma^2):\sigma^2>0\},
$$

a lower-dimensional subset of the full space.

### Constraint matrices

In regression, hypotheses often have linear form

$$
H_0:R\beta=r.
$$

If $R$ has rank $q$, the null imposes $q$ independent restrictions.

This gives a unified representation of single-coefficient tests, joint factor tests, equality of coefficients and ANOVA contrasts.

### Point versus interval nulls

A point null is often scientifically unrealistic.

Interval nulls encode a region of practical equivalence:

$$
|\theta|\le\delta.
$$

Whether one tests the point, tests equivalence, or estimates the full interval changes the error structure and interpretation.

### Nuisance parameters only under the alternative

Some tests are nonregular because a nuisance parameter exists only under $H_1$.

Mixture-component testing and unknown change-point problems are examples.

Standard chi-square likelihood-ratio theory can fail because the parameter is unidentified under $H_0$.

### Model selection connection

Testing a restriction is a binary model-comparison decision.

Information criteria, cross-validation and Bayesian model probabilities address related but different goals. They should not be treated as interchangeable with fixed-level testing.

The hypothesis must therefore be embedded in a complete statistical model, not stated as a free-floating sentence.
  $mat_pre_v2_null_alternative_hypotheses_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses';


-- ---------------------------------------------------------------
-- test-statistic
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Test statistics compress evidence against a null model',
  $mat_pre_v2_test_statistic_100$
A test statistic is a function

$$
T=T(X_1,\ldots,X_n)
$$

chosen so that its distribution under $H_0$ is known exactly or approximately.

A common structure is

$$
T=
\frac{
\text{estimate}-\text{null value}
}{
\text{estimated sampling SD}
}.
$$

Large absolute values then indicate the estimate lies many standard errors from the null.

A good statistic is tied to a clear null distribution and direction of extremeness.

## Visual intuition

![Test Statistic](/academic/hypothesis-testing/test-statistic.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_test_statistic_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'From pivots to z and t statistics',
  $mat_pre_v2_test_statistic_200$
If

$$
\bar X\sim N(\mu,\sigma^2/n)
$$

with known $\sigma$, then under $H_0:\mu=\mu_0$,

$$
Z=
\frac{\bar X-\mu_0}{\sigma/\sqrt n}
\sim N(0,1).
$$

With unknown $\sigma$ under normal sampling,

$$
T=
\frac{\bar X-\mu_0}{S/\sqrt n}
\sim t_{n-1}.
$$

Studentization replaces unknown scale by an estimator and changes the exact reference distribution.

This pattern recurs across statistical inference.
  $mat_pre_v2_test_statistic_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Likelihood-ratio, Wald and score statistics',
  $mat_pre_v2_test_statistic_300$
For parameter $\theta$, three classical approaches are:

**Wald:** distance between unrestricted estimate and null, scaled by estimated information.

**Score:** slope of the log-likelihood evaluated under the null.

**Likelihood ratio:**

$$
2[
\ell(\hat\theta)-\ell(\hat\theta_0)
].
$$

Under regularity, all are asymptotically equivalent to first order and often converge to chi-square distributions.

Finite-sample behavior can differ markedly, especially near boundaries or under weak information.
  $mat_pre_v2_test_statistic_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Permutation and randomization test statistics',
  $mat_pre_v2_test_statistic_400$
Under exchangeability or a randomized assignment mechanism, the null reference distribution can be generated by relabeling data according to the design.

The statistic can be a difference in means, rank sum, regression coefficient or another scientifically meaningful contrast.

Exactness comes from the randomization/exchangeability structure, not from the particular choice of statistic.

Choice of statistic still affects power.
  $mat_pre_v2_test_statistic_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Boundary parameters and nonstandard null distributions',
  $mat_pre_v2_test_statistic_500$
Wilks' chi-square theorem can fail when the null lies on the boundary of parameter space.

For example, testing whether a variance component equals zero places the null at the nonnegative boundary.

The likelihood-ratio statistic may then have a mixture distribution rather than an ordinary chi-square law.

Similarly, unidentified nuisance parameters or separation can create nonregular asymptotics.

Reference distributions must match the actual mathematical setting.
  $mat_pre_v2_test_statistic_500$,
  500,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python simulate a t-statistic null distribution',
  $mat_pre_v2_test_statistic_600$
## R

```r
set.seed(31)

B <- 50000
n <- 10

T <- replicate(B, {
  x <- rnorm(n)
  mean(x)/(sd(x)/sqrt(n))
})

quantile(T,c(.025,.975))
qt(c(.025,.975),df=n-1)
```

## Python

```python
import numpy as np
from scipy.stats import t

rng=np.random.default_rng(31)
B=50000
n=10

x=rng.normal(size=(B,n))
T=x.mean(axis=1)/(x.std(axis=1,ddof=1)/np.sqrt(n))

np.quantile(T,[.025,.975])
t.ppf([.025,.975],n-1)
```
  $mat_pre_v2_test_statistic_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Test-statistic mastery',
  $mat_pre_v2_test_statistic_700$
### 1. What determines a test statistic's meaning?

Its construction and null distribution.

### 2. Why studentize?

To remove unknown scale and obtain a calibrated reference distribution.

### 3. Are Wald/LR/score always identical?

No; only asymptotically equivalent under regularity.

### 4. Can permutation tests use means?

Yes. Permutation is a reference-distribution strategy, not synonymous with ranks.
  $mat_pre_v2_test_statistic_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked construction of a standardized mean test statistic',
  $mat_pre_v2_test_statistic_800$
Suppose

$$
n=25,\quad \bar x=104,\quad s=10
$$

and test

$$
H_0:\mu=100.
$$

Estimated standard error is

$$
10/\sqrt{25}=2.
$$

The t statistic is

$$
T=\frac{104-100}{2}=2.
$$

Under normal sampling and the null,

$$
T\sim t_{24}.
$$

The number 2 alone has no inferential meaning without this reference distribution.

If the same estimate arose with $n=4$ and much larger SE, the standardized evidence would be weaker even though the raw difference remained four units.
  $mat_pre_v2_test_statistic_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_test_statistic_900$
## A test statistic is a designed signal-to-noise transformation

Raw estimates are difficult to compare across sample sizes and scales.

Standardization converts distance from the null into units of sampling uncertainty.

### Pivots

A pivot has a distribution not depending on unknown parameters.

Exact pivots such as Student's t enable finite-sample tests.

Approximate pivots arise from asymptotic normality and estimated covariance.

### Studentization

Replacing unknown scale with an estimated one is not cosmetic. It can change the reference distribution and often improves asymptotic robustness.

### Likelihood methods

Wald asks how far the unrestricted estimate is from the null.

Score asks how strongly likelihood wants to move away from the null.

Likelihood ratio asks how much fit improves after removing the null restriction.

Under regularity they agree locally, but finite-sample behavior can differ.

### Choice affects power

Two valid level-alpha statistics can have different sensitivity to alternatives.

Rank tests, mean tests and robust tests respond differently to distributional changes.

### Design-based statistics

In randomized experiments, the null distribution can come from treatment assignments rather than a parametric outcome model.

The statistic should then be chosen to target the effect pattern of interest.

### Nonregularity

Boundary parameters, unidentified nuisance parameters, sparse data and separation can invalidate standard chi-square or normal calibration.

A sophisticated analysis checks whether the theorem generating the reference distribution actually applies.
  $mat_pre_v2_test_statistic_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_test_statistic_1000$
For **test statistic**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_pre_v2_test_statistic_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_test_statistic_1100$
## Pivotal quantities, invariance and optimal test construction

A pivotal quantity has a distribution independent of unknown parameters.

Pivots generate both tests and confidence intervals.

For normal data,

$$
\frac{\bar X-\mu}{S/\sqrt n}
$$

is pivotal because its t distribution does not depend on $\mu$ or $\sigma$.

### Invariance

Many testing problems have transformations under which scientific conclusions should not change.

For location problems, shifting all observations and the null by the same constant should not alter evidence.

Invariant-test theory formalizes how to restrict attention to statistics respecting such symmetries.

### Monotone likelihood ratio

Suppose a family has a monotone likelihood ratio in statistic $T$.

Karlin-Rubin theory can yield uniformly most powerful one-sided tests based on thresholding $T$.

This generalizes the Neyman-Pearson lemma from simple alternatives to certain composite one-sided alternatives.

### Studentization

Self-normalized statistics can be more robust to unknown scale and often have improved limiting behavior.

The t statistic is the classical example.

Modern robust t-type procedures replace the denominator by sandwich or cluster-aware SEs while retaining the standardized signal-to-noise logic.

### Test statistics under permutation

Under exchangeability, any statistic defines a valid permutation test when the permutation scheme matches the null symmetry.

Power then depends on whether the statistic aligns with the alternative.

A difference in means is efficient for location shifts under light tails; rank statistics can be better under heavy tails.

Test-statistic design is therefore an optimization problem constrained by validity.
  $mat_pre_v2_test_statistic_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'test-statistic';


-- ---------------------------------------------------------------
-- p-value
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'A p-value is a tail probability under the null, not a probability the null is true',
  $mat_pre_v2_p_value_100$
For observed statistic $t_{obs}$, a p-value is the probability—under the null model—of obtaining a result at least as incompatible with $H_0$ as the observed one, according to a pre-specified statistic and tail rule.

For an upper-tail statistic,

$$
p=P_{H_0}(T\ge t_{obs}).
$$

It is **not**

$$
P(H_0\mid data).
$$

It also is not the probability the result occurred “by chance” and is not a measure of effect magnitude.

## Visual intuition

![P Value](/academic/hypothesis-testing/p-value.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_p_value_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Validity: p-values are super-uniform under the null',
  $mat_pre_v2_p_value_200$
A valid p-value $P$ satisfies

$$
P_{H_0}(P\le\alpha)\le\alpha
$$

for every $\alpha\in[0,1]$.

For a continuous test statistic with exactly calibrated tail distribution, equality holds:

$$
P_{H_0}(P\le\alpha)=\alpha.
$$

This property is what allows the rule “reject when $p\le\alpha$” to control Type I error at level $\alpha$.

Discrete exact p-values are often conservative, producing super-uniform rather than exactly uniform distributions.
  $mat_pre_v2_p_value_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why p=0.03 does not mean a 3% probability the null is true',
  $mat_pre_v2_p_value_300$
Bayes theorem requires a prior probability for the null and likelihoods under competing models.

A p-value conditions on the null and computes a probability of data extremeness:

$$
P(\text{extreme data}\mid H_0).
$$

The desired posterior claim would be

$$
P(H_0\mid \text{data}),
$$

which reverses the conditioning.

These quantities can differ dramatically.

A small p-value can coexist with a non-negligible posterior null probability when the alternative is diffuse or prior odds strongly favor the null.
  $mat_pre_v2_p_value_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Optional stopping, selective inference and p-hacking',
  $mat_pre_v2_p_value_400$
Classical p-value validity assumes the analysis procedure—including stopping and selection rules—is part of the design.

Repeatedly checking results and stopping when $p<0.05$ inflates the chance of eventual rejection unless a sequentially valid method is used.

Similarly, testing many outcomes and reporting only the smallest p-value distorts calibration.

Post-selection inference, alpha-spending, always-valid p-values and multiplicity procedures are designed for these settings.

The numerical p-value cannot be interpreted independently of how the analysis was chosen.
  $mat_pre_v2_p_value_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'P-values, confidence intervals and test inversion',
  $mat_pre_v2_p_value_500$
For many regular two-sided tests, a parameter value $\theta_0$ is excluded from a $1-\alpha$ confidence interval exactly when the corresponding level-$\alpha$ test rejects

$$
H_0:\theta=\theta_0.
$$

Thus a confidence interval can be viewed as the set of null values not rejected.

This duality emphasizes that both procedures depend on the same sampling model and assumptions.
  $mat_pre_v2_p_value_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python simulate null p-values',
  $mat_pre_v2_p_value_600$
## R

```r
set.seed(32)

B <- 50000
pvals <- replicate(B, {
  x <- rnorm(20)
  t.test(x,mu=0)$p.value
})

mean(pvals < .05)
hist(pvals,breaks=30)
```

## Python

```python
import numpy as np
from scipy.stats import ttest_1samp

rng=np.random.default_rng(32)

pvals=[]
for _ in range(50000):
    x=rng.normal(size=20)
    pvals.append(
        ttest_1samp(x,0).pvalue
    )

np.mean(np.array(pvals)<.05)
```

Under the correctly specified null, rejection frequency should be near 5%.
  $mat_pre_v2_p_value_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'P-value interpretation mastery',
  $mat_pre_v2_p_value_700$
### 1. What does p=0.04 mean?

Under the null and analysis procedure, results at least this extreme have probability 0.04.

### 2. Does it measure effect size?

No.

### 3. Does p>0.05 prove no effect?

No.

### 4. Why does optional stopping matter?

It changes the null distribution of the analysis procedure unless accounted for.

### 5. What does super-uniform validity guarantee?

Type I error control when thresholding valid p-values.
  $mat_pre_v2_p_value_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked two-sided p-value from a symmetric null distribution',
  $mat_pre_v2_p_value_800$
Suppose a standard-normal test produces

$$
z_{obs}=2.1.
$$

For a two-sided test,

$$
p
=
P(|Z|\ge2.1\mid H_0)
=
2P(Z\ge2.1).
$$

Using the standard normal CDF,

$$
P(Z\ge2.1)\approx0.0179,
$$

so

$$
p\approx0.0358.
$$

Interpretation: if the null model and analysis procedure were correct, statistics at least as far from zero as 2.1 in either direction would occur about 3.6% of repetitions.

It does **not** say there is a 3.6% probability the null is true.
  $mat_pre_v2_p_value_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_p_value_900$
## P-values are calibrated evidence measures inside a specified analysis procedure

A p-value compresses the position of the observed statistic within its null reference distribution.

That calibration is useful but narrow.

### What is conditioned on

The calculation assumes the null model and asks about data/statistic extremeness.

It does not condition on the observed data and assign probability to hypotheses.

Bayesian posterior probabilities solve a different problem.

### Dependence on the statistic

The same data can yield different valid p-values for different pre-specified statistics because "extreme" is defined relative to the statistic.

A test optimized for a mean shift is not necessarily powerful for variance or tail changes.

### Discrete p-values

When the statistic has a discrete null distribution, attainable p-values are discrete. Exact tests may therefore be conservative.

Randomized or mid-p variants modify this behavior but target different calibration properties.

### Selection and multiplicity

A nominal p-value is valid for the procedure actually carried out, not an idealized test chosen before looking.

Trying many transformations, subgroups or outcomes and reporting one p-value requires selection-aware inference or multiplicity control.

### Scientific interpretation

A small p-value does not guarantee:

- a large effect;
- a replicable effect;
- an important effect;
- a causal effect;
- a low false-discovery probability.

These require additional information.

### Best reporting practice

Report the effect estimate, confidence interval, exact p-value where useful, sample/design details, multiplicity strategy and scientific threshold. Avoid treating 0.049 and 0.051 as qualitatively opposite truths.
  $mat_pre_v2_p_value_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_p_value_1000$
For **p value**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_pre_v2_p_value_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_p_value_1100$
## P-value functions, combination and calibration beyond one test

Rather than viewing a p-value as one number, define the **p-value function**

$$
p(\theta_0)
$$

for every candidate null value.

The set

$$
\{\theta_0:p(\theta_0)>\alpha\}
$$

is closely related to the corresponding confidence set.

This perspective reduces overemphasis on one arbitrary point null.

### Discrete tests and randomized p-values

For discrete statistics, ordinary tail p-values are conservative because the rejection probability jumps over alpha.

A randomized p-value can use auxiliary uniform randomness inside the observed mass to achieve exact uniformity under the null.

Mid-p values reduce conservatism by assigning half the observed probability mass, but they can sacrifice strict super-uniform validity.

### Combining independent evidence

Fisher's combination statistic for independent p-values is

$$
-2\sum_{j=1}^k\log p_j.
$$

Under independent continuous null p-values,

$$
-2\sum\log p_j
\sim
\chi^2_{2k}.
$$

Stouffer's method combines transformed z-scores and can incorporate weights.

Dependence between studies/tests changes calibration and must be accounted for.

### False discovery interpretation

Even perfectly calibrated p-values do not directly give the probability a discovery is false.

That depends on the proportion of true nulls and power.

Large-scale empirical-Bayes/FDR methods explicitly model this mixture.

### Replication

A small original p-value does not guarantee replication because published estimates can be selected upward, models may differ and populations may shift.

Evidence assessment should integrate estimate size, uncertainty, design quality and independent replication rather than treating p-values as self-contained truth scores.
  $mat_pre_v2_p_value_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'p-value';


-- ---------------------------------------------------------------
-- significance-level
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Significance level alpha is an error-control threshold chosen before data',
  $mat_pre_v2_significance_level_100$
A level-$\alpha$ test satisfies

$$
\sup_{\theta\in\Theta_0}
P_\theta(\text{reject }H_0)
\le\alpha.
$$

The significance level is a property of the **testing rule**, not the observed data.

If $\alpha=0.05$, the procedure is designed so that under the null, false rejection occurs at most 5% of repetitions in the relevant model class.

## Visual intuition

![Significance Level](/academic/hypothesis-testing/significance-level.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_significance_level_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Critical values and rejection regions',
  $mat_pre_v2_significance_level_200$
For an upper-tail standard normal test, choose critical value $c$ so that

$$
P(Z\ge c)=\alpha.
$$

Thus

$$
c=z_{1-\alpha}.
$$

For a two-sided symmetric test, split error across two tails:

$$
P(|Z|\ge z_{1-\alpha/2})=\alpha.
$$

This connection between alpha and quantiles constructs the rejection region before observing data.
  $mat_pre_v2_significance_level_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Alpha is a design choice linked to loss, evidence and multiplicity',
  $mat_pre_v2_significance_level_300$
There is nothing universal about 0.05.

A smaller alpha reduces false positives but generally reduces power at fixed sample size.

A rational threshold can depend on:

- consequences of false positive and false negative decisions;
- prior plausibility;
- regulatory requirements;
- multiplicity;
- sample size and feasible power;
- whether the claim is exploratory or confirmatory.

Binary thresholding should not replace reporting estimates, intervals and substantive consequences.
  $mat_pre_v2_significance_level_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Familywise error and alpha allocation',
  $mat_pre_v2_significance_level_400$
If $m$ hypotheses are each tested at 0.05 independently, the chance of at least one false positive exceeds 0.05.

Bonferroni controls familywise error by testing each at

$$
\alpha/m.
$$

Holm improves power while retaining strong FWER control.

In sequential trials, alpha can be spent over interim analyses through group-sequential boundaries.

Thus alpha is a resource allocated across a testing strategy, not merely a number attached to one p-value.
  $mat_pre_v2_significance_level_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why changing alpha after seeing p is invalid',
  $mat_pre_v2_significance_level_500$
Suppose a researcher plans $\alpha=0.05$ but observes $p=0.07$ and then declares a 10% threshold acceptable.

The actual procedure is not a pre-specified 10% test; it is a data-dependent rule designed to rescue a near-miss.

Such flexibility changes false-positive properties and undermines nominal calibration.

Thresholds must be justified independently of the observed result.
  $mat_pre_v2_significance_level_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python visualize critical regions',
  $mat_pre_v2_significance_level_600$
## R

```r
alpha <- .05

qnorm(1-alpha/2)
qt(1-alpha/2, df=20)
```

## Python

```python
from scipy.stats import norm,t

alpha=.05

norm.ppf(1-alpha/2)
t.ppf(1-alpha/2,df=20)
```

Compare critical values as degrees of freedom change and as alpha is tightened.
  $mat_pre_v2_significance_level_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Alpha mastery',
  $mat_pre_v2_significance_level_700$
### 1. Is alpha the probability the null is true?

No.

### 2. When should alpha be chosen?

Before seeing the result.

### 3. What happens to power when alpha becomes smaller at fixed n?

It usually decreases.

### 4. Why adjust alpha across many tests?

To control a global false-positive criterion such as FWER.
  $mat_pre_v2_significance_level_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked effect of alpha on critical values and decisions',
  $mat_pre_v2_significance_level_800$
For a two-sided standard-normal test:

At

$$
\alpha=0.05,
$$

the critical values are approximately

$$
\pm1.96.
$$

At

$$
\alpha=0.01,
$$

they are approximately

$$
\pm2.576.
$$

An observed statistic

$$
z=2.2
$$

would reject at 5% but not at 1%.

Nothing about the observed effect changed. Only the evidential threshold changed.

A stricter alpha reduces false positives but also makes moderate true effects harder to detect at fixed sample size.
  $mat_pre_v2_significance_level_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_significance_level_900$
## Alpha is a design-stage error budget

The significance level defines how often the testing procedure is allowed to falsely reject under the null.

It should therefore be connected to the stakes of the decision.

### Conventional thresholds

The historical popularity of 0.05 does not make it scientifically optimal.

Drug approval, exploratory screening, safety surveillance and physics discovery can rationally use different thresholds.

### Alpha and confidence

A two-sided level-0.05 test is commonly dual to a 95% confidence interval.

Changing alpha changes both rejection threshold and interval confidence level.

### Alpha and power

At fixed sample size, reducing alpha moves the critical boundary farther into the tail and lowers power for a given alternative.

This creates a design trade-off rather than a free improvement in rigor.

### Multiplicity

When many hypotheses are tested, the error budget must be allocated across them if the scientific claim is familywise.

Bonferroni, Holm and closed testing are examples.

FDR procedures target a different error criterion.

### Sequential monitoring

Repeated interim tests require boundaries calibrated over time.

Alpha-spending functions treat Type I error as a resource consumed across analyses.

### Interpretation

Alpha is not the probability that a rejected null was a mistake.

It is a long-run conditional error rate of the decision rule under null-generating scenarios.
  $mat_pre_v2_significance_level_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_significance_level_1000$
For **significance level**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_pre_v2_significance_level_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_significance_level_1100$
## Optimal alpha depends on decision losses and prior plausibility

The conventional fixed alpha framework controls one conditional error.

Decision theory asks how false-positive and false-negative costs should influence the threshold.

Suppose loss of false rejection is $L_{10}$ and loss of false non-rejection is $L_{01}$.

With prior odds and simple hypotheses, the Bayes-optimal likelihood-ratio threshold depends on both losses and prior probabilities.

Thus no universally optimal alpha exists independent of context.

### Sample-size-dependent thresholds

Some researchers advocate more stringent alpha in very large studies because enormous $n$ makes tiny effects easily significant.

Others prefer abandoning binary thresholds in favor of interval estimation and effect-size criteria.

The core issue is that statistical detectability and scientific relevance diverge as precision increases.

### Multiple testing architecture

Alpha allocation can be hierarchical.

Gatekeeping procedures test primary families before secondary outcomes.

Closed-testing procedures exploit logical relations among hypotheses.

Graphical alpha-recycling procedures redistribute unused error budgets.

These are design-level structures rather than post hoc corrections.

### Sequential alpha spending

Let $\alpha(t)$ be cumulative error spent by information time $t$.

An alpha-spending function satisfies

$$
\alpha(0)=0,\qquad \alpha(1)=\alpha.
$$

Stopping boundaries are chosen so cumulative false-rejection probability respects this budget.

O'Brien-Fleming-type designs spend little alpha early; Pocock-type designs distribute it more evenly.

This shows that alpha is best viewed as a global operating characteristic of a decision system.
  $mat_pre_v2_significance_level_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'significance-level';


-- ---------------------------------------------------------------
-- type-i-error
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Type I error: false rejection under the null',
  $mat_pre_v2_type_i_error_100$
A Type I error occurs when the testing procedure rejects $H_0$ even though the null model is true.

For a simple null,

$$
P_{H_0}(\text{reject})=\alpha
$$

for an exact level-$\alpha$ procedure.

For a composite null, test size is

$$
\sup_{\theta\in\Theta_0}
P_\theta(\text{reject}).
$$

This supremum formulation ensures control across all null parameter values.

## Visual intuition

![Type I Error](/academic/hypothesis-testing/type-i-error.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_type_i_error_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Rejection-region calibration and Type I error',
  $mat_pre_v2_type_i_error_200$
If a statistic $T$ has null CDF $F_0$, choose an upper-tail rejection region

$$
T\ge c
$$

where

$$
P_0(T\ge c)\le\alpha.
$$

For continuous distributions one can often choose equality.

For discrete distributions exact equality may be impossible, so nonrandomized exact tests can be conservative.

Randomized tests can achieve exact alpha by probabilistically rejecting at a boundary, though this is uncommon in routine practice.
  $mat_pre_v2_type_i_error_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Familywise error and false discovery rate',
  $mat_pre_v2_type_i_error_300$
With many hypotheses, error control must be defined globally.

**FWER**:

$$
P(V\ge1),
$$

where $V$ is the number of false rejections.

**FDR**:

$$
E\left[
\frac{V}{R\vee1}
\right].
$$

Bonferroni/Holm control FWER.

Benjamini–Hochberg controls FDR under specified dependence conditions.

A method appropriate for confirmatory familywise claims may be unnecessarily conservative for large-scale exploratory screening.
  $mat_pre_v2_type_i_error_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Repeated looks inflate Type I error',
  $mat_pre_v2_type_i_error_400$
Suppose an analyst tests at $\alpha=0.05$ after every 20 observations and stops as soon as significance appears.

Even if each individual test has 5% null rejection probability, the probability of rejecting at least once across repeated looks can be much larger than 5%.

Sequential designs use stopping boundaries or alpha-spending functions to preserve overall Type I error.

The analysis plan, not just the final p-value formula, determines error control.
  $mat_pre_v2_type_i_error_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Familywise false-positive calculation',
  $mat_pre_v2_type_i_error_500$
If 10 independent true null hypotheses are each tested at 0.05,

$$
P(\text{no false positives})
=
0.95^{10}
\approx0.599.
$$

Therefore

$$
P(\text{at least one false positive})
=
1-0.95^{10}
\approx0.401.
$$

This illustrates why multiple testing can create many apparently significant findings under a global null.
  $mat_pre_v2_type_i_error_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python simulate multiplicity inflation',
  $mat_pre_v2_type_i_error_600$
## R

```r
set.seed(33)

B <- 50000
m <- 10

any_fp <- replicate(B, {
  p <- runif(m)
  any(p < .05)
})

mean(any_fp)
1-.95^10
```

## Python

```python
import numpy as np
rng=np.random.default_rng(33)

B=50000
m=10

p=rng.random((B,m))

np.mean(
    np.any(p<.05,axis=1)
)

1-.95**10
```
  $mat_pre_v2_type_i_error_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Type-I mastery',
  $mat_pre_v2_type_i_error_700$
### 1. What is Type I error?

Rejecting a true null.

### 2. What is test size for composite nulls?

The maximum rejection probability over null parameter values.

### 3. Why does multiplicity matter?

Many opportunities to reject increase the chance of at least one false positive.

### 4. Does alpha mean this particular significant result has alpha probability of being false?

No.
  $mat_pre_v2_type_i_error_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_type_i_error_800$
## Type I error control is a property of a complete procedure

A level-alpha test is not just a formula for one final p-value.

The procedure includes:

- data collection;
- stopping rules;
- outcome selection;
- model choice;
- transformations;
- subgroup decisions;
- multiplicity adjustments.

Changing these after seeing data can alter Type I error.

### Composite nulls

For a composite null, the worst-case rejection probability determines size.

Some tests are conservative at most null values and attain alpha only at a boundary.

### Multiple claims

If a paper makes many confirmatory claims, controlling each at 5% does not imply the probability of any false claim is 5%.

Familywise error addresses at least one false rejection.

FDR addresses expected false-discovery proportion among rejections.

The appropriate criterion depends on the scientific decision context.

### Sequential experiments

Group-sequential and alpha-spending designs can stop early for efficacy while maintaining overall Type I error.

Unplanned repeated testing cannot claim the same calibration.

### False positive versus false discovery

Type I error is

$$
P(\text{reject}\mid H_0).
$$

False discovery probability concerns

$$
P(H_0\mid\text{reject}),
$$

which also depends on prevalence/prior plausibility and power.

Confusing these conditionals is a major interpretation error.
  $mat_pre_v2_type_i_error_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_type_i_error_900$
For **type i error**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_pre_v2_type_i_error_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_type_i_error_1000$
## Strong versus weak error control and dependence between tests

Weak familywise error control guarantees

$$
P(V\ge1)\le\alpha
$$

only under the global null where every tested hypothesis is true.

Strong control guarantees it under **any configuration** of true and false nulls.

Holm's step-down Bonferroni procedure provides strong FWER control under arbitrary dependence.

### Dependence can help or hurt

Bonferroni ignores dependence and remains valid because of the union bound.

More powerful procedures can exploit known positive dependence or logical structure.

Permutation-based max-T methods estimate the joint null distribution of test statistics and can provide strong control under subset-pivotal conditions.

### Selective Type I error

If a model or subgroup is selected because it looked promising and then tested as if selection never occurred, nominal Type I error is not preserved.

Selective-inference methods condition on or otherwise account for the selection event.

Data splitting separates selection from confirmation but sacrifices information.

### Reproducibility and alpha

Lower alpha can reduce false positives but cannot correct:

- biased data;
- confounding;
- fraud;
- measurement error;
- model misspecification;
- selective reporting not reflected in the procedure.

Type I error is one dimension of evidence quality, not a universal reliability guarantee.
  $mat_pre_v2_type_i_error_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-i-error';


-- ---------------------------------------------------------------
-- type-ii-error
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Type II error depends on which alternative is true',
  $mat_pre_v2_type_ii_error_100$
A Type II error occurs when a test fails to reject $H_0$ while the true parameter lies in the alternative.

For a specific alternative $\theta_1$,

$$
\beta(\theta_1)
=
P_{\theta_1}(\text{fail to reject}).
$$

Unlike a fixed alpha level, beta is generally a function of the true alternative value.

Power is

$$
1-\beta(\theta).
$$

## Visual intuition

![Type Ii Error](/academic/hypothesis-testing/type-ii-error.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_type_ii_error_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving beta for a one-sided z test',
  $mat_pre_v2_type_ii_error_200$
Suppose

$$
\bar X\sim N(\mu,\sigma^2/n)
$$

and test

$$
H_0:\mu=\mu_0
$$

against

$$
H_1:\mu>\mu_0.
$$

Reject if

$$
\bar X
>
\mu_0+z_{1-\alpha}\frac{\sigma}{\sqrt n}.
$$

At true value $\mu_1>\mu_0$,

$$
\beta(\mu_1)
=
P_{\mu_1}\left(
\bar X\le
\mu_0+z_{1-\alpha}\frac{\sigma}{\sqrt n}
\right).
$$

Standardizing under $\mu_1$ yields

$$
\beta(\mu_1)
=
\Phi\left(
z_{1-\alpha}
-
\frac{
(\mu_1-\mu_0)\sqrt n
}{
\sigma
}
\right).
$$
  $mat_pre_v2_type_ii_error_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Power functions and local alternatives',
  $mat_pre_v2_type_ii_error_300$
The power function is

$$
\pi(\theta)
=
P_\theta(\text{reject}).
$$

Inside the null region, it is bounded by alpha for a level test.

Under alternatives it ideally rises rapidly toward one.

Asymptotic theory often studies local alternatives

$$
\theta_n
=
\theta_0+\frac{h}{\sqrt n},
$$

where the effect shrinks as sample size grows. This produces nontrivial limiting power and enables comparisons of asymptotic efficiency between tests.
  $mat_pre_v2_type_ii_error_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why non-significance can be uninformative in a low-power study',
  $mat_pre_v2_type_ii_error_400$
Suppose a study with $n=8$ per group estimates a clinically important difference but with a very wide confidence interval spanning both large benefit and moderate harm.

A p-value above 0.05 does not establish absence of effect.

The study may simply have high Type II error probability for scientifically important alternatives.

Precision and power must be considered when interpreting “negative” studies.
  $mat_pre_v2_type_ii_error_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Compute beta for a specified alternative',
  $mat_pre_v2_type_ii_error_500$
Let

$$
\sigma=10,\quad n=25,\quad\alpha=0.05,
$$

with one-sided test of

$$
H_0:\mu=0
$$

and true alternative

$$
\mu=5.
$$

Then standardized effect is

$$
\frac{5\sqrt{25}}{10}=2.5.
$$

Using $z_{.95}=1.645$,

$$
\beta
=
\Phi(1.645-2.5)
=
\Phi(-0.855)
\approx0.196.
$$

Power is about 0.804.
  $mat_pre_v2_type_ii_error_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python beta and power calculation',
  $mat_pre_v2_type_ii_error_600$
## R

```r
alpha <- .05
sigma <- 10
n <- 25
delta <- 5

beta <- pnorm(
  qnorm(1-alpha) -
  delta*sqrt(n)/sigma
)

1-beta
```

## Python

```python
from scipy.stats import norm

alpha=.05
sigma=10
n=25
delta=5

beta=norm.cdf(
    norm.ppf(1-alpha) -
    delta*(n**.5)/sigma
)

1-beta
```
  $mat_pre_v2_type_ii_error_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Type-II mastery',
  $mat_pre_v2_type_ii_error_700$
### 1. Is beta fixed for all alternatives?

No; it depends on the true parameter value.

### 2. Relationship to power?

Power = $1-\beta$.

### 3. What reduces beta?

Larger effects, larger sample size, lower variance, or a larger alpha threshold, all else equal.

### 4. Does non-rejection imply beta was small?

No.
  $mat_pre_v2_type_ii_error_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_type_ii_error_800$
## Type II error is not one number unless the alternative is specified

A test can have high power for a large effect and poor power for a small effect.

Thus beta is a function over the alternative parameter space.

### Effect size

For standardized mean testing, the signal-to-noise ratio

$$
\delta\sqrt n/\sigma
$$

controls separation between null and alternative sampling distributions.

This reveals three routes to lower beta:

- larger true signal;
- more information;
- lower noise.

Only sample size is under direct design control in many studies.

### Trade-off with alpha

Moving the rejection threshold to reduce Type I error usually increases beta at fixed sample size.

Decision theory can formalize this trade-off using costs of false positives and false negatives.

### Negative studies

A non-significant result is informative only relative to the range of effects the study could reasonably detect.

A confidence interval wide enough to include large benefit and harm is inconclusive, not evidence of no effect.

### Composite alternatives

Power curves show how rejection probability changes with the true parameter.

These are more informative than quoting a single "80% power" number without naming the effect size used.
  $mat_pre_v2_type_ii_error_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_type_ii_error_900$
For **type ii error**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_pre_v2_type_ii_error_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_type_ii_error_1000$
## Type II error, acceptance regions and asymmetric consequences

For a rejection region $R$,

$$
\beta(\theta)
=
P_\theta(T\notin R)
$$

for $\theta$ in the alternative.

Thus beta is the probability mass of the alternative sampling distribution falling inside the acceptance/non-rejection region.

### Two-sided tests

For a two-sided z test with critical values $\pm z_{1-\alpha/2}$, power against positive $\delta$ is

$$
P_\delta(Z<-z_{1-\alpha/2})
+
P_\delta(Z>z_{1-\alpha/2}),
$$

where the standardized alternative distribution is shifted.

Both tails contribute, although the tail opposite the true effect may be negligible for large positive shifts.

### Asymmetric losses

In safety studies, missing a harmful effect may be much more costly than a false alarm.

A conventional symmetric hypothesis-testing setup may not encode these consequences well.

One-sided testing, non-inferiority margins or decision-theoretic rules may better match the scientific objective.

### Power conditional on nuisance parameters

Power calculations often depend on unknown variance, event rate, intraclass correlation or dropout.

Sensitivity analysis over plausible nuisance values is more honest than reporting power under one optimistic assumption.

### Assurance

Bayesian assurance averages conditional power over a prior distribution for uncertain design parameters/effect sizes.

It answers the probability, before the study, that the planned trial will achieve a chosen success criterion after integrating design uncertainty.

This is broader than classical power at one fixed alternative.
  $mat_pre_v2_type_ii_error_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'type-ii-error';


-- ---------------------------------------------------------------
-- statistical-power
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Power is sensitivity of a testing procedure to specified alternatives',
  $mat_pre_v2_statistical_power_100$
For true parameter $\theta$,

$$
\pi(\theta)
=
P_\theta(\text{reject }H_0).
$$

At a specified alternative, power is

$$
1-\beta.
$$

Power is not a property of a study in isolation. It depends on:

- effect size;
- sample size;
- variance;
- alpha;
- test statistic;
- sidedness;
- allocation;
- design/dependence;
- nuisance parameters.

## Visual intuition

![Statistical Power](/academic/hypothesis-testing/statistical-power.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_statistical_power_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Sample-size formula for a one-sample z test',
  $mat_pre_v2_statistical_power_200$
For a one-sided z test targeting difference $\delta=\mu_1-\mu_0>0$,

$$
\text{power}
=
1-
\Phi\left(
z_{1-\alpha}
-
\frac{\delta\sqrt n}{\sigma}
\right).
$$

Set target power $1-\beta$:

$$
z_{1-\beta}
=
\frac{\delta\sqrt n}{\sigma}
-
z_{1-\alpha}.
$$

Therefore

$$
n
=
\left[
\frac{
(z_{1-\alpha}+z_{1-\beta})\sigma
}{
\delta
}
\right]^2.
$$

For two-sided tests replace $z_{1-\alpha}$ by approximately $z_{1-\alpha/2}$.

This formula makes the quadratic cost of smaller target effects explicit.
  $mat_pre_v2_statistical_power_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Neyman–Pearson lemma and most powerful tests',
  $mat_pre_v2_statistical_power_300$
For testing simple

$$
H_0:f_0
$$

against simple

$$
H_1:f_1,
$$

the Neyman–Pearson lemma states that among level-$\alpha$ tests, a likelihood-ratio rejection rule

$$
\frac{f_1(X)}{f_0(X)}>k
$$

is most powerful.

This theorem explains why likelihood ratios are fundamental: they rank observations by how much more compatible they are with the alternative than the null.

For composite alternatives, uniformly most powerful tests may or may not exist.
  $mat_pre_v2_statistical_power_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Local power, asymptotic efficiency and multiple testing',
  $mat_pre_v2_statistical_power_400$
For local alternatives separated from the null by $O(n^{-1/2})$, asymptotic power functions compare tests on a common scale.

Pitman efficiency quantifies relative sample sizes needed to achieve comparable local power.

Multiplicity adjustments reduce power for individual hypotheses because the false-positive budget is spread across claims.

Adaptive and sequential designs can improve efficiency, but power calculations must incorporate stopping and selection rules.
  $mat_pre_v2_statistical_power_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why observed post-hoc power adds little after seeing the estimate',
  $mat_pre_v2_statistical_power_500$
“Observed power” often plugs the observed effect estimate into the original power formula.

For many standard tests, it is a monotone transformation of the p-value: non-significant results mechanically produce low observed power.

It does not recover the design's ability to detect the unknown true effect.

After data collection, confidence intervals are more informative because they show the range of effect sizes compatible with the data.
  $mat_pre_v2_statistical_power_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Power-driven sample size for a clinically important effect',
  $mat_pre_v2_statistical_power_600$
Suppose a one-sided study targets

$$
\delta=5,
\qquad
\sigma=10,
$$

with

$$
\alpha=0.05
$$

and 80% power.

Use

$$
z_{.95}=1.645,
\qquad
z_{.80}=0.842.
$$

Then

$$
n
=
\left[
\frac{(1.645+0.842)10}{5}
\right]^2
\approx24.74.
$$

Round up to 25 independent observations.

Real designs may need inflation for dropout, clustering, noncompliance or multiplicity.
  $mat_pre_v2_statistical_power_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python power and sample-size workflow',
  $mat_pre_v2_statistical_power_700$
## R

```r
power.t.test(
  delta=5,
  sd=10,
  sig.level=.05,
  power=.8,
  type="one.sample",
  alternative="one.sided"
)
```

## Python

```python
from statsmodels.stats.power import TTestPower

analysis=TTestPower()

analysis.solve_power(
    effect_size=5/10,
    alpha=.05,
    power=.8,
    alternative="larger"
)
```

Power software uses model-specific assumptions. Always state the effect scale, variance, sidedness and design structure used.
  $mat_pre_v2_statistical_power_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_statistical_power_800$
## Power analysis should begin with the smallest effect worth detecting

Sample-size planning is not about achieving 80% power in the abstract.

It requires a scientifically meaningful alternative.

### Standardized information

For many regular problems, power depends on an effect-to-SE ratio.

Increasing $n$ reduces SE at a square-root rate, so detecting half the effect size generally requires roughly four times the sample size.

### Allocation

For comparing two independent means with equal costs and variances, balanced allocation maximizes information at fixed total sample size.

Unequal variances, costs or ethical constraints can justify unequal allocation.

### Attrition and noncompliance

Planned sample size often needs inflation for loss to follow-up.

But simply inflating total recruitment does not fix bias from informative attrition.

Noncompliance can reduce the treatment-received contrast while intention-to-treat power is based on assignment effects.

### Multiplicity

Testing many outcomes or doses with strong familywise control raises the evidential threshold and often requires larger samples.

### Sequential/adaptive designs

Interim monitoring can improve expected efficiency while preserving error control if boundaries are planned.

Sample-size re-estimation and adaptive randomization require careful operating-characteristic simulation.

### Precision-based design

Sometimes confidence-interval width is a better planning target than hypothesis-test power.

If the aim is estimation rather than a yes/no claim, choose sample size to achieve useful precision across plausible parameter values.

### Ethics

Underpowered studies can waste participant burden and produce ambiguous evidence. Grossly oversized studies can also waste resources or expose unnecessary participants.

Power planning is therefore part mathematical calculation, part scientific judgment and part ethical design.
  $mat_pre_v2_statistical_power_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Power mastery',
  $mat_pre_v2_statistical_power_900$
### 1. What increases power?

Larger true effects, larger sample size, lower variance, or less stringent alpha, all else equal.

### 2. Why should power target a meaningful effect?

Power against a trivial effect can encourage huge samples with little scientific value.

### 3. What theorem gives a most-powerful simple-vs-simple test?

Neyman–Pearson.

### 4. What should replace post-hoc observed power after a study?

Effect estimates and confidence intervals.
  $mat_pre_v2_statistical_power_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_statistical_power_1000$
For **statistical power**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_pre_v2_statistical_power_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_statistical_power_1100$
## Power curves, information and optimal design

A power curve

$$
\pi(\theta)
$$

should be examined over scientifically plausible alternatives rather than at one cherry-picked effect.

For a well-behaved test, power is near alpha at the null boundary and rises as alternatives move away.

### Information-based planning

In many regular models,

$$
SE(\hat\theta)\approx\frac{1}{\sqrt{I_n(\theta)}},
$$

where information often grows roughly linearly with sample size.

Power therefore depends on

$$
\frac{\text{effect}}{SE}
\approx
\text{effect}\times\sqrt{\text{information}}.
$$

Design can increase information not only by adding participants but by:

- reducing measurement noise;
- balancing treatment allocation;
- improving covariate measurement;
- blocking/stratification;
- repeated measurements with efficient models;
- enriching a responsive population.

### Noncentral distributions

Under alternatives, many test statistics follow noncentral distributions.

For a normal-theory t test, the t statistic has a noncentral t distribution with parameter proportional to

$$
\delta\sqrt n/\sigma.
$$

ANOVA F tests use noncentral F distributions.

This yields exact or high-accuracy power calculations beyond normal approximations.

### Simulation-based power

Complex mixed models, survival endpoints, adaptive designs and missing-data mechanisms often lack simple formulas.

A simulation-based design repeatedly:

1. generates data under an assumed scenario;
2. applies the exact planned analysis;
3. records whether the success criterion is met;
4. estimates rejection/success probability.

This has the major advantage of evaluating the **whole analysis pipeline**, including convergence, missingness and multiplicity.

### Sensitivity grids

Power should be evaluated across plausible effect sizes, variances, ICCs, dropout rates and event rates.

A single 80% figure can conceal fragile assumptions.

The strongest design justification shows how conclusions change across uncertainty in planning inputs.
  $mat_pre_v2_statistical_power_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Hypothesis Testing. Independent MAT university-level material spanning Neyman–Pearson theory, likelihood tests, error control, multiplicity and power; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'statistical-power';

commit;
