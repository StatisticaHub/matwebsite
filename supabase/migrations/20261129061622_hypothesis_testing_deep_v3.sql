begin;

-- MAT FOUNDATIONAL CORE V3 — HYPOTHESIS TESTING
-- Safe policy: preserve every existing learning-objective row/ID.
-- Replace only lifecycle_status='draft' academic content for this domain.

do $preflight$
declare
  match_count integer;
begin
  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'null-alternative-hypotheses' or name = 'Null and Alternative Hypotheses';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Null and Alternative Hypotheses (null-alternative-hypotheses) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'test-statistic' or name = 'Test Statistic';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Test Statistic (test-statistic) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'p-value' or name = 'P-value';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept P-value (p-value) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'significance-level' or name = 'Significance Level';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Significance Level (significance-level) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'type-i-error' or name = 'Type I Error';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Type I Error (type-i-error) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'type-ii-error' or name = 'Type II Error';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Type II Error (type-ii-error) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'statistical-power' or name = 'Statistical Power';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Statistical Power (statistical-power) resolved to % rows, expected exactly 1', match_count;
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
      (slug = 'null-alternative-hypotheses' or name = 'Null and Alternative Hypotheses')
      or       (slug = 'test-statistic' or name = 'Test Statistic')
      or       (slug = 'p-value' or name = 'P-value')
      or       (slug = 'significance-level' or name = 'Significance Level')
      or       (slug = 'type-i-error' or name = 'Type I Error')
      or       (slug = 'type-ii-error' or name = 'Type II Error')
      or       (slug = 'statistical-power' or name = 'Statistical Power')
  );

-- Existing learning objectives are intentionally preserved.
-- Only selected early concepts receive additional v3 objectives.


-- ------------------------------------------------------------
-- Null and Alternative Hypotheses · null-alternative-hypotheses
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'definition',
  'Null and alternative hypotheses as model restrictions',
  $mat_v3_null_alternative_hypotheses_100$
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
  $mat_v3_null_alternative_hypotheses_100$,
  100,
  'draft',
  'introductory_undergraduate',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'explanation',
  'Simple, composite, one-sided and two-sided hypotheses',
  $mat_v3_null_alternative_hypotheses_200$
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
  $mat_v3_null_alternative_hypotheses_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'research_connection',
  'Likelihood geometry and nested hypotheses',
  $mat_v3_null_alternative_hypotheses_300$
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
  $mat_v3_null_alternative_hypotheses_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'research_connection',
  'Equivalence and non-inferiority reverse the usual null logic',
  $mat_v3_null_alternative_hypotheses_400$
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
  $mat_v3_null_alternative_hypotheses_400$,
  400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'counterexample',
  'Failure to reject does not prove the null',
  $mat_v3_null_alternative_hypotheses_500$
Suppose a study estimates a mean difference of 2 with SE 5.

A two-sided test of zero may fail to reject.

That does not show the true effect is exactly zero. The data are also compatible with moderately positive and negative effects.

To argue that effects are negligibly small, define a meaningful equivalence margin and use an equivalence procedure or inspect a sufficiently precise confidence interval.
  $mat_v3_null_alternative_hypotheses_500$,
  500,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python hypothesis specification and confidence-set duality',
  $mat_v3_null_alternative_hypotheses_600$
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
  $mat_v3_null_alternative_hypotheses_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'exam_strategy',
  'Hypothesis-formulation mastery',
  $mat_v3_null_alternative_hypotheses_700$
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
  $mat_v3_null_alternative_hypotheses_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'derivation',
  'From a scientific estimand to a testable null restriction',
  $mat_v3_null_alternative_hypotheses_800$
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
  $mat_v3_null_alternative_hypotheses_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'worked_example',
  'Worked superiority versus equivalence hypotheses',
  $mat_v3_null_alternative_hypotheses_900$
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
  $mat_v3_null_alternative_hypotheses_900$,
  900,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_null_alternative_hypotheses_1000$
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
  $mat_v3_null_alternative_hypotheses_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_null_alternative_hypotheses_1100$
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
  $mat_v3_null_alternative_hypotheses_1100$,
  1100,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_null_alternative_hypotheses_1200$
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
  $mat_v3_null_alternative_hypotheses_1200$,
  1200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'research_connection',
  'Hypothesis spaces, constrained models, equivalence regions and nonregular problems',
  $mat_v3_null_alternative_hypotheses_1300$
A statistical hypothesis is a restriction on the set of data-generating distributions or parameters.

Write the full parameter space as

$$
\Theta.
$$

The null is a subset

$$
\Theta_0\subseteq\Theta,
$$

and the alternative is

$$
\Theta_1=\Theta\setminus\Theta_0
$$

or another explicitly defined competing set.

### Simple and composite hypotheses

A simple hypothesis specifies a single distribution.

A composite hypothesis includes many parameter values.

For normal data with unknown variance,

$$
H_0:\mu=0
$$

is still composite in the full parameter

$$
(\mu,\sigma^2)
$$

because $\sigma^2$ remains unknown.

This is why nuisance parameters matter.

### Linear restrictions

In regression, many hypotheses can be written

$$
H_0:R\beta=r.
$$

If $R$ has rank $q$, the null imposes $q$ independent restrictions.

Examples include:

- one coefficient equals zero;
- several factor coefficients jointly equal zero;
- two slopes are equal;
- a set of interactions is absent.

This notation unifies t and F/Wald tests.

### Scientific nulls

An exact point null

$$
\theta=0
$$

may be scientifically implausible.

If effects smaller than $\Delta$ are practically negligible, the meaningful region may be

$$
|\theta|<\Delta.
$$

Equivalence testing reverses the usual logic:

$$
H_0:|\theta|\ge\Delta
$$

versus

$$
H_1:|\theta|<\Delta.
$$

### Non-inferiority

For a treatment difference $\theta$ where negative values mean harm, a non-inferiority null may be

$$
H_0:\theta\le-\Delta.
$$

Rejecting supports the claim that loss is less than the allowed margin.

### Nonregular hypotheses

Standard likelihood-ratio chi-square theory can fail when:

- a parameter lies on the boundary;
- nuisance parameters exist only under the alternative;
- parameters are unidentified under the null.

Variance-component tests and mixture models are examples.

Thus the hypothesis statement must be embedded in the full model geometry before choosing a reference distribution.
  $mat_v3_null_alternative_hypotheses_1300$,
  1300,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: hypotheses',
  $mat_v3_null_alternative_hypotheses_1400$
### Problem 1

Write a two-sided superiority test for mean difference $\Delta$.

**Solution:**

$$
H_0:\Delta=0,
\qquad
H_1:\Delta\ne0.
$$

### Problem 2

Write an equivalence hypothesis with margin 5.

**Solution:**

$$
H_0:\Delta\le-5
\text{ or }
\Delta\ge5,
$$

$$
H_1:-5<\Delta<5.
$$

### Problem 3

Why does failing to reject $\Delta=0$ not establish equivalence?

**Solution:** Lack of evidence against exact zero can arise from low precision. Equivalence requires ruling out effects outside a pre-specified practical region.

### Problem 4

In multiple regression, how would you express testing $\beta_2=\beta_3=0$?

**Solution:** As a joint restriction $R\beta=0$ with rank 2.

### Problem 5

What is a nuisance parameter?

**Solution:** A model parameter needed for the sampling distribution/likelihood but not the primary target of the hypothesis.

### Problem 6

Why can a likelihood-ratio test have nonstandard null distribution at a variance-component boundary?

**Solution:** Regularity assumptions for Wilks' theorem fail because the null lies on the edge of the admissible parameter space.
  $mat_v3_null_alternative_hypotheses_1400$,
  1400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'null-alternative-hypotheses' or c2.name = 'Null and Alternative Hypotheses' order by case when c2.slug = 'null-alternative-hypotheses' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_null_alternative_hypotheses_1500$
Hypothesis testing begins by defining competing regions of a statistical model.

The quality of the test can never exceed the clarity of the hypothesis.

## 1. Parameter space

Let the full parameter space be

$$
\Theta.
$$

A null hypothesis is

$$
H_0:\theta\in\Theta_0.
$$

The alternative is

$$
H_1:\theta\in\Theta_1.
$$

These sets encode the scientific question mathematically.

## 2. Simple versus composite

A simple hypothesis specifies one complete probability distribution.

A composite hypothesis contains multiple parameter values.

For example,

$$
H_0:\mu=0
$$

is not fully simple if $\sigma^2$ remains unknown.

The nuisance variance must still be handled.

## 3. One-sided tests

For a beneficial increase,

$$
H_0:\theta\le0,
$$

$$
H_1:\theta>0.
$$

A one-sided alternative should be chosen before seeing the result.

If effects in the opposite direction would still be scientifically important, a one-sided procedure may be inappropriate.

## 4. Two-sided tests

$$
H_0:\theta=0,
$$

$$
H_1:\theta\ne0.
$$

Evidence in either direction counts against the null.

## 5. Point nulls

Exact zero is mathematically convenient but often scientifically unrealistic.

In large datasets, tiny departures from zero can be detected with overwhelming significance.

This motivates effect-size and practical-significance interpretation.

## 6. Equivalence

If differences smaller than $\Delta$ are practically negligible,

$$
H_0:
\theta\le-\Delta
\text{ or }
\theta\ge\Delta,
$$

$$
H_1:
-\Delta<\theta<\Delta.
$$

Rejecting the null supports equivalence.

Failure to reject an ordinary point null does not.

## 7. Non-inferiority

For a margin $\Delta$,

$$
H_0:
\theta\le-\Delta
$$

versus

$$
H_1:
\theta>-\Delta
$$

can express that a new intervention is not unacceptably worse.

The margin must be scientifically justified.

## 8. Regression restrictions

Many regression hypotheses are written

$$
R\beta=r.
$$

A single coefficient test is one restriction.

A joint factor test imposes several.

This notation unifies many t, F and Wald tests.

## 9. Nuisance parameters

Inference about $\theta$ may depend on nuisance $\eta$.

Studentisation, profiling and conditioning are strategies for removing or accounting for nuisance uncertainty.

## 10. Nonregular hypotheses

Boundary parameters, unidentified nuisance parameters and mixture models can violate standard asymptotic chi-square theory.

The null geometry matters.

## 11. Hypotheses and estimands

The scientific estimand should be defined before the null.

Testing a convenient coefficient because software provides it is not a substitute for testing the actual scientific question.

## 12. Final principle

A hypothesis is not “whatever equals zero.”

It is a formal region of a model designed to represent a substantive claim and its acceptable alternatives.
  $mat_v3_null_alternative_hypotheses_1500$,
  1500,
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
-- Test Statistic · test-statistic
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'definition',
  'Test statistics compress evidence against a null model',
  $mat_v3_test_statistic_100$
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
  $mat_v3_test_statistic_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'derivation',
  'From pivots to z and t statistics',
  $mat_v3_test_statistic_200$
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
  $mat_v3_test_statistic_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'research_connection',
  'Likelihood-ratio, Wald and score statistics',
  $mat_v3_test_statistic_300$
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
  $mat_v3_test_statistic_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'research_connection',
  'Permutation and randomization test statistics',
  $mat_v3_test_statistic_400$
Under exchangeability or a randomized assignment mechanism, the null reference distribution can be generated by relabeling data according to the design.

The statistic can be a difference in means, rank sum, regression coefficient or another scientifically meaningful contrast.

Exactness comes from the randomization/exchangeability structure, not from the particular choice of statistic.

Choice of statistic still affects power.
  $mat_v3_test_statistic_400$,
  400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'edge_case',
  'Boundary parameters and nonstandard null distributions',
  $mat_v3_test_statistic_500$
Wilks' chi-square theorem can fail when the null lies on the boundary of parameter space.

For example, testing whether a variance component equals zero places the null at the nonnegative boundary.

The likelihood-ratio statistic may then have a mixture distribution rather than an ordinary chi-square law.

Similarly, unidentified nuisance parameters or separation can create nonregular asymptotics.

Reference distributions must match the actual mathematical setting.
  $mat_v3_test_statistic_500$,
  500,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulate a t-statistic null distribution',
  $mat_v3_test_statistic_600$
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
  $mat_v3_test_statistic_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'exam_strategy',
  'Test-statistic mastery',
  $mat_v3_test_statistic_700$
### 1. What determines a test statistic's meaning?

Its construction and null distribution.

### 2. Why studentize?

To remove unknown scale and obtain a calibrated reference distribution.

### 3. Are Wald/LR/score always identical?

No; only asymptotically equivalent under regularity.

### 4. Can permutation tests use means?

Yes. Permutation is a reference-distribution strategy, not synonymous with ranks.
  $mat_v3_test_statistic_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'worked_example',
  'Worked construction of a standardized mean test statistic',
  $mat_v3_test_statistic_800$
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
  $mat_v3_test_statistic_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_test_statistic_900$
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
  $mat_v3_test_statistic_900$,
  900,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_test_statistic_1000$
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
  $mat_v3_test_statistic_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_test_statistic_1100$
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
  $mat_v3_test_statistic_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'research_connection',
  'Test statistics as pivots, likelihood contrasts and invariant evidence summaries',
  $mat_v3_test_statistic_1200$
A test statistic maps data to an evidence scale whose distribution is known or approximated under the null.

### Standardisation

A common form is

$$
T
=
\frac{
\hat\theta-\theta_0
}{
\widehat{SE}(\hat\theta)
}.
$$

Studentisation aims to remove nuisance scale and create a stable reference distribution.

### Exact pivots

Under normal sampling,

$$
\frac{
\bar X-\mu
}{
S/\sqrt n
}
\sim t_{n-1}.
$$

This pivot gives an exact finite-sample test because its distribution does not depend on unknown $\mu$ or $\sigma$ under the tested value.

### Wald statistic

For vector restriction

$$
R\beta=r,
$$

a Wald statistic is

$$
W
=
(R\hat\beta-r)^\top
[
R\widehat{\operatorname{Var}}(\hat\beta)R^\top
]^{-1}
(R\hat\beta-r).
$$

Under regularity,

$$
W\Rightarrow\chi^2_q.
$$

### Score statistic

The score test asks whether the log-likelihood slope at the null is too large relative to its null information.

It fits only the restricted model.

### Likelihood-ratio statistic

$$
LR
=
2[
\ell(\hat\theta)
-
\ell(\hat\theta_0)
].
$$

It compares maximised fit with and without the restriction.

Under regularity, Wald, score and LR tests are asymptotically equivalent to first order but can differ materially in finite samples.

### Randomisation tests

In an experiment, the null distribution can be generated from the assignment mechanism itself rather than from a parametric outcome model.

Any pre-specified statistic can be used, but power depends on how well it targets the alternative.

### Invariance

A well-designed statistic often respects symmetries of the problem. A location test should not change merely because a constant is added to both observations and the null value.

This connects test construction with broader decision-theoretic and group-invariance principles.
  $mat_v3_test_statistic_1200$,
  1200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: test statistics',
  $mat_v3_test_statistic_1300$
### Problem 1

$n=25,\bar x=104,s=10$, test $\mu=100$.

**Solution:**

$$
SE=2,
$$

$$
t=(104-100)/2=2.
$$

Reference distribution is $t_{24}$ under normal sampling.

### Problem 2

Why is raw difference 4 not enough to assess evidence?

**Solution:** Evidence depends on sampling uncertainty; a difference of 4 can be enormous or tiny relative to its SE.

### Problem 3

Which classical test requires fitting only the null-restricted model?

**Solution:** Score test.

### Problem 4

Which compares maximised likelihoods under null and alternative?

**Solution:** Likelihood-ratio test.

### Problem 5

When are Wald, score and LR approximately equivalent?

**Solution:** Under regularity and sufficiently large samples near the null.

### Problem 6

Why can permutation testing be exact without normality?

**Solution:** Calibration comes from exchangeability/randomisation symmetry rather than a Gaussian sampling model.
  $mat_v3_test_statistic_1300$,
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

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'test-statistic' or c2.name = 'Test Statistic' order by case when c2.slug = 'test-statistic' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_test_statistic_1400$
A test statistic converts observed data into a quantity whose extremeness can be calibrated under a null model.

## 1. Basic idea

A common statistic has signal-to-noise form:

$$
T
=
\frac{
\hat\theta-\theta_0
}{
\widehat{SE}(\hat\theta)
}.
$$

The numerator measures departure from null.

The denominator measures expected sampling fluctuation.

## 2. Reference distribution

The statistic only has inferential meaning together with its null distribution.

A raw difference of 5 may be overwhelming or negligible depending on its SE.

## 3. Pivots

A pivot has a distribution free of unknown parameters.

For normal data,

$$
T
=
\frac{
\bar X-\mu
}{
S/\sqrt n
}
\sim t_{n-1}.
$$

This exact pivot generates both tests and confidence intervals.

## 4. Studentisation

Replacing unknown scale with an estimator often creates a more stable statistic.

Studentisation is central to t tests, robust regression tests and bootstrap-t intervals.

## 5. Wald test

For scalar $\theta$,

$$
W
=
\frac{
(\hat\theta-\theta_0)^2
}{
\widehat{Var}(\hat\theta)
}.
$$

Asymptotically,

$$
W\Rightarrow\chi^2_1.
$$

## 6. Score test

The score evaluates the slope of log-likelihood at the null.

It asks:

> If the null were true, does the likelihood strongly want to move away?

Only the restricted model needs fitting.

## 7. Likelihood-ratio test

$$
LR
=
2[
\ell(\hat\theta)
-
\ell(\hat\theta_0)
].
$$

It compares the best fit under alternative and null restriction.

## 8. Asymptotic equivalence

Under regularity, Wald, score and LR tests have the same first-order local asymptotic behaviour.

Finite samples can differ.

Wald tests can be especially unstable near boundaries or under poor parameterisation.

## 9. F tests

In Gaussian linear models, joint restrictions can be expressed as ratios of explained and residual sums of squares.

Exact F theory arises from independent chi-square quadratic forms.

## 10. Randomisation tests

In experiments, the assignment mechanism can generate the null reference distribution.

This can give exact finite-sample validity under a sharp null without normality.

## 11. Permutation tests

Permutation validity depends on exchangeability under the null.

Choosing a statistic still affects power.

## 12. Robust statistics

A test statistic can be studentised using heteroskedasticity-robust or cluster-robust covariance.

The null calibration then relies on the relevant large-sample structure.

## 13. Final principle

A test statistic is not evidence by itself.

Evidence emerges from the statistic plus a justified null reference distribution and a pre-specified notion of extremeness.
  $mat_v3_test_statistic_1400$,
  1400,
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
-- P-value · p-value
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'definition',
  'A p-value is a tail probability under the null, not a probability the null is true',
  $mat_v3_p_value_100$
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
  $mat_v3_p_value_100$,
  100,
  'draft',
  'introductory_undergraduate',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'theorem',
  'Validity: p-values are super-uniform under the null',
  $mat_v3_p_value_200$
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
  $mat_v3_p_value_200$,
  200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'counterexample',
  'Why p=0.03 does not mean a 3% probability the null is true',
  $mat_v3_p_value_300$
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
  $mat_v3_p_value_300$,
  300,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'research_connection',
  'Optional stopping, selective inference and p-hacking',
  $mat_v3_p_value_400$
Classical p-value validity assumes the analysis procedure—including stopping and selection rules—is part of the design.

Repeatedly checking results and stopping when $p<0.05$ inflates the chance of eventual rejection unless a sequentially valid method is used.

Similarly, testing many outcomes and reporting only the smallest p-value distorts calibration.

Post-selection inference, alpha-spending, always-valid p-values and multiplicity procedures are designed for these settings.

The numerical p-value cannot be interpreted independently of how the analysis was chosen.
  $mat_v3_p_value_400$,
  400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'research_connection',
  'P-values, confidence intervals and test inversion',
  $mat_v3_p_value_500$
For many regular two-sided tests, a parameter value $\theta_0$ is excluded from a $1-\alpha$ confidence interval exactly when the corresponding level-$\alpha$ test rejects

$$
H_0:\theta=\theta_0.
$$

Thus a confidence interval can be viewed as the set of null values not rejected.

This duality emphasizes that both procedures depend on the same sampling model and assumptions.
  $mat_v3_p_value_500$,
  500,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulate null p-values',
  $mat_v3_p_value_600$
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
  $mat_v3_p_value_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'exam_strategy',
  'P-value interpretation mastery',
  $mat_v3_p_value_700$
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
  $mat_v3_p_value_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'worked_example',
  'Worked two-sided p-value from a symmetric null distribution',
  $mat_v3_p_value_800$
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
  $mat_v3_p_value_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_p_value_900$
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
  $mat_v3_p_value_900$,
  900,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_p_value_1000$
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
  $mat_v3_p_value_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_p_value_1100$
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
  $mat_v3_p_value_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'research_connection',
  'P-value calibration, discrete tests, selection, combination and false-discovery interpretation',
  $mat_v3_p_value_1200$
A valid p-value $P$ satisfies, under the null,

$$
P(P\le\alpha)\le\alpha
$$

for all $\alpha\in[0,1]$.

For continuous exact tests, p-values are uniform under a simple null.

This super-uniform property is what makes thresholding at $\alpha$ control Type I error.

### Discrete tests

With discrete statistics, attainable p-values jump.

Exact tail p-values are often conservative.

Randomised p-values can achieve exact uniformity by allocating part of the observed mass with auxiliary randomness.

Mid-p methods reduce conservatism but sacrifice strict super-uniform validity in some settings.

### P-value function

Rather than one p-value at $\theta_0$, consider

$$
p(\theta)
$$

over candidate parameter values.

The confidence set

$$
\{\theta:p(\theta)>\alpha\}
$$

is generated by test inversion in many standard settings.

This makes a confidence interval a richer display than one point-null p-value.

### Optional stopping

Repeatedly testing until $p<0.05$ changes the distribution of the procedure.

A nominal fixed-sample p-value is not automatically valid under arbitrary continuous monitoring.

Sequentially valid methods, alpha spending or e-values are designed for such settings.

### Multiplicity and selection

If many outcomes, models, subgroups or transformations are searched and only the smallest p-value is reported, calibration is lost.

The analysis procedure includes the search process.

### Combining evidence

For independent valid p-values $p_j$, Fisher's method uses

$$
-2\sum_j\log p_j
\sim
\chi^2_{2k}
$$

under the global null.

Dependence requires modified calibration.

### False-discovery probability

A p-value is not

$$
P(H_0\mid data).
$$

The probability a reported finding is false also depends on prevalence of true effects, power and selection.

This is why large-scale testing uses FDR and empirical-Bayes ideas in addition to individual p-values.
  $mat_v3_p_value_1200$,
  1200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: p-values',
  $mat_v3_p_value_1300$
### Problem 1

Observed $z=2.1$ in a two-sided normal test. Approximate p-value?

**Solution:**

$$
2P(Z\ge2.1)\approx0.036.
$$

### Problem 2

Does p=0.036 mean a 3.6% probability the null is true?

**Solution:** No. It is a tail probability of a statistic under the null analysis model.

### Problem 3

Can a tiny p-value correspond to a tiny effect?

**Solution:** Yes, especially in large samples.

### Problem 4

Why can exact binomial p-values be conservative?

**Solution:** Discrete sampling distributions cannot realise every possible tail probability continuously.

### Problem 5

What happens if 100 analyses are tried and only the smallest p-value is reported?

**Solution:** The reported value no longer has its nominal single-test calibration without accounting for selection/multiplicity.

### Problem 6

What is the relationship between p-value function and CI?

**Solution:** In many regular problems, the $1-\alpha$ CI is the set of parameter values whose corresponding level-$\alpha$ tests are not rejected.
  $mat_v3_p_value_1300$,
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

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'p-value' or c2.name = 'P-value' order by case when c2.slug = 'p-value' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_p_value_1400$
The p-value is one of the most used and most misunderstood quantities in statistics.

A precise interpretation prevents many common errors.

## 1. Definition

For an upper-tail statistic,

$$
p
=
P_{H_0}(
T\ge T_{obs}
).
$$

For a two-sided test, extremeness must be defined symmetrically or through an appropriate likelihood/statistic criterion.

The p-value is calculated under the null model.

## 2. What it is not

It is not:

$$
P(H_0\mid data).
$$

It is not the probability the result happened “by chance.”

It is not effect size.

It is not replication probability.

It is not a false-discovery probability.

## 3. Validity

A valid p-value satisfies

$$
P_{H_0}(P\le\alpha)\le\alpha.
$$

This is super-uniform calibration.

It guarantees Type I error control when thresholded at $\alpha$.

## 4. Continuous exact tests

For a continuous simple-null statistic with exact calibration, p-values are Uniform$(0,1)$ under the null.

Thus 5% fall below .05.

## 5. Discrete tests

Discrete null distributions yield discrete attainable p-values.

Exact tests are often conservative.

Randomised or mid-p variants modify this behaviour.

## 6. Dependence on the statistic

A p-value is not a property of the dataset alone.

Different valid statistics can produce different p-values because they target different deviations from the null.

## 7. Sample size

For a fixed nonzero effect, increasing $n$ shrinks SE and often makes p-values smaller.

Therefore statistical significance does not measure practical importance.

## 8. Confidence-set duality

For many tests,

$$
CI_{1-\alpha}
=
\{
\theta_0:
p(\theta_0)>\alpha
\}.
$$

A p-value function over candidate parameters contains richer information than one null p-value.

## 9. Optional stopping

Repeatedly checking until significance changes the sampling distribution of the procedure.

Fixed-sample p-values are not automatically always-valid.

## 10. Multiple testing

If many hypotheses are searched, the smallest p-value is selected from many opportunities.

Nominal single-test interpretation fails without multiplicity/selection adjustment.

## 11. Publication selection

Even correctly calculated p-values can become misleading when only significant results are visible.

Selection occurs after the statistical procedure.

## 12. Bayesian distinction

Posterior probability of a null requires priors and alternative likelihoods.

It cannot be recovered from a p-value alone.

## 13. Reporting

A p-value should be accompanied by:

- effect estimate;
- uncertainty interval;
- sample/design;
- model assumptions;
- multiplicity plan;
- practical interpretation.

## 14. Final principle

A p-value is a calibrated measure of incompatibility between observed test statistic and a specified null procedure.

It is useful when kept within that definition.
  $mat_v3_p_value_1400$,
  1400,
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
-- Significance Level · significance-level
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'definition',
  'Significance level alpha is an error-control threshold chosen before data',
  $mat_v3_significance_level_100$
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
  $mat_v3_significance_level_100$,
  100,
  'draft',
  'introductory_undergraduate',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'derivation',
  'Critical values and rejection regions',
  $mat_v3_significance_level_200$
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
  $mat_v3_significance_level_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'research_connection',
  'Alpha is a design choice linked to loss, evidence and multiplicity',
  $mat_v3_significance_level_300$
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
  $mat_v3_significance_level_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'research_connection',
  'Familywise error and alpha allocation',
  $mat_v3_significance_level_400$
If $m$ hypotheses are each tested at 0.05 independently, the chance of at least one false positive exceeds 0.05.

Bonferroni controls familywise error by testing each at

$$
\alpha/m.
$$

Holm improves power while retaining strong FWER control.

In sequential trials, alpha can be spent over interim analyses through group-sequential boundaries.

Thus alpha is a resource allocated across a testing strategy, not merely a number attached to one p-value.
  $mat_v3_significance_level_400$,
  400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'counterexample',
  'Why changing alpha after seeing p is invalid',
  $mat_v3_significance_level_500$
Suppose a researcher plans $\alpha=0.05$ but observes $p=0.07$ and then declares a 10% threshold acceptable.

The actual procedure is not a pre-specified 10% test; it is a data-dependent rule designed to rescue a near-miss.

Such flexibility changes false-positive properties and undermines nominal calibration.

Thresholds must be justified independently of the observed result.
  $mat_v3_significance_level_500$,
  500,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python visualize critical regions',
  $mat_v3_significance_level_600$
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
  $mat_v3_significance_level_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'exam_strategy',
  'Alpha mastery',
  $mat_v3_significance_level_700$
### 1. Is alpha the probability the null is true?

No.

### 2. When should alpha be chosen?

Before seeing the result.

### 3. What happens to power when alpha becomes smaller at fixed n?

It usually decreases.

### 4. Why adjust alpha across many tests?

To control a global false-positive criterion such as FWER.
  $mat_v3_significance_level_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'worked_example',
  'Worked effect of alpha on critical values and decisions',
  $mat_v3_significance_level_800$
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
  $mat_v3_significance_level_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_significance_level_900$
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
  $mat_v3_significance_level_900$,
  900,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_significance_level_1000$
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
  $mat_v3_significance_level_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_significance_level_1100$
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
  $mat_v3_significance_level_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'research_connection',
  'Alpha as an error budget: multiplicity, sequential designs and decision-theoretic thresholds',
  $mat_v3_significance_level_1200$
The significance level is a property of a decision rule.

A level-$\alpha$ test satisfies

$$
\sup_{\theta\in\Theta_0}
P_\theta(
\text{reject }H_0
)
\le\alpha.
$$

### Composite nulls

The supremum matters because false-positive probability can vary across null parameter values.

A test may be conservative for most null values and attain its nominal size only at a boundary.

### Alpha is not universal

The threshold 0.05 is conventional, not mathematically privileged.

A high-cost false-positive decision can justify a smaller threshold.

Exploratory screening may use a different error criterion altogether.

### Multiplicity

For a family of claims, a global error budget can be allocated.

Bonferroni uses

$$
\alpha/m
$$

per test.

Holm's step-down procedure improves power while strongly controlling familywise error under arbitrary dependence.

Closed-testing and gatekeeping procedures exploit logical hierarchy among hypotheses.

### Sequential monitoring

Repeated interim analyses spend error probability over time.

An alpha-spending function $\alpha(t)$ satisfies

$$
\alpha(0)=0,
\qquad
\alpha(1)=\alpha.
$$

O'Brien–Fleming-type designs use stringent early boundaries and approach conventional thresholds later.

### Decision theory

For simple hypotheses with losses and prior probabilities, the optimal likelihood-ratio threshold depends on the relative costs of false decisions.

Therefore no context-free alpha can be universally optimal.

### Scientific reporting

Alpha should define calibration, not create a metaphysical boundary between “real” and “not real.”

An estimate with $p=.049$ and one with $p=.051$ can carry nearly identical evidence.
  $mat_v3_significance_level_1200$,
  1200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: significance level',
  $mat_v3_significance_level_1300$
### Problem 1

What is alpha?

**Solution:** A pre-specified upper bound on false-rejection probability under the null for the testing procedure.

### Problem 2

What happens to power if alpha decreases from .05 to .01 at fixed $n$?

**Solution:** Power usually falls because the rejection threshold becomes more extreme.

### Problem 3

Ten confirmatory hypotheses need Bonferroni FWER 0.05. Per-test alpha?

**Solution:** 0.005.

### Problem 4

Why should alpha not be changed from .05 to .10 after observing p=.07?

**Solution:** Data-dependent threshold choice changes the actual testing procedure and false-positive calibration.

### Problem 5

What is alpha spending?

**Solution:** Allocation of a total Type I error budget across interim/sequential analyses.

### Problem 6

Does alpha=.05 mean a significant finding has 5% probability of being false?

**Solution:** No. It is conditional error probability under null-generating scenarios, not posterior false-discovery probability.
  $mat_v3_significance_level_1300$,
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

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'significance-level' or c2.name = 'Significance Level' order by case when c2.slug = 'significance-level' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_significance_level_1400$
The significance level $\alpha$ is a design parameter controlling false rejection.

It is not a property of the observed data.

## 1. Test size

A level-$\alpha$ test satisfies

$$
\sup_{\theta\in\Theta_0}
P_\theta(
reject
)
\le\alpha.
$$

For a simple exact null, equality may hold.

## 2. Critical regions

For an upper-tail standard normal test,

$$
P(Z\ge z_{1-\alpha})
=
\alpha.
$$

Thus the rejection boundary is chosen before data.

For two-sided tests,

$$
|Z|
\ge
z_{1-\alpha/2}.
$$

## 3. Alpha and confidence

Two-sided level-$\alpha$ tests are often dual to

$$
100(1-\alpha)\%
$$

confidence intervals.

Changing alpha changes both rejection boundary and interval confidence level.

## 4. Alpha and power

Lower alpha reduces false positives but generally increases false negatives at fixed sample size.

This is a trade-off.

## 5. Why 0.05?

The threshold is historical and conventional.

There is no universal scientific theorem that 0.05 is optimal.

Different stakes justify different error control.

## 6. Multiple testing

If $m$ claims form one confirmatory family, testing each at .05 can inflate familywise error.

Bonferroni allocates

$$
\alpha/m.
$$

Holm improves efficiency while maintaining strong control.

## 7. Hierarchical testing

Gatekeeping and closed-testing procedures use logical structure among hypotheses.

Primary outcomes may receive error budget before secondary ones.

## 8. Sequential testing

Repeated interim analyses require cumulative error control.

Alpha-spending functions allocate error over information time.

## 9. Data-dependent alpha

Choosing alpha after seeing p-values invalidates the claimed pre-specified procedure.

A threshold cannot be adjusted to rescue a result.

## 10. Decision theory

When false-positive and false-negative losses differ, an optimal threshold can depend on costs and prior plausibility.

This shows why one alpha cannot serve every decision context.

## 11. Dichotomisation

A result at $p=.049$ and one at $p=.051$ contain nearly the same evidence.

Alpha is useful for decision rules but should not create a false scientific discontinuity.

## 12. Final principle

Alpha controls a long-run error property of a full testing strategy.

It should be chosen for the scientific decision, not treated as a universal truth boundary.
  $mat_v3_significance_level_1400$,
  1400,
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
-- Type I Error · type-i-error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'definition',
  'Type I error: false rejection under the null',
  $mat_v3_type_i_error_100$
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
  $mat_v3_type_i_error_100$,
  100,
  'draft',
  'introductory_undergraduate',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'derivation',
  'Rejection-region calibration and Type I error',
  $mat_v3_type_i_error_200$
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
  $mat_v3_type_i_error_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'research_connection',
  'Familywise error and false discovery rate',
  $mat_v3_type_i_error_300$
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
  $mat_v3_type_i_error_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'counterexample',
  'Repeated looks inflate Type I error',
  $mat_v3_type_i_error_400$
Suppose an analyst tests at $\alpha=0.05$ after every 20 observations and stops as soon as significance appears.

Even if each individual test has 5% null rejection probability, the probability of rejecting at least once across repeated looks can be much larger than 5%.

Sequential designs use stopping boundaries or alpha-spending functions to preserve overall Type I error.

The analysis plan, not just the final p-value formula, determines error control.
  $mat_v3_type_i_error_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'worked_example',
  'Familywise false-positive calculation',
  $mat_v3_type_i_error_500$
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
  $mat_v3_type_i_error_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulate multiplicity inflation',
  $mat_v3_type_i_error_600$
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
  $mat_v3_type_i_error_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'Type-I mastery',
  $mat_v3_type_i_error_700$
### 1. What is Type I error?

Rejecting a true null.

### 2. What is test size for composite nulls?

The maximum rejection probability over null parameter values.

### 3. Why does multiplicity matter?

Many opportunities to reject increase the chance of at least one false positive.

### 4. Does alpha mean this particular significant result has alpha probability of being false?

No.
  $mat_v3_type_i_error_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_type_i_error_800$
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
  $mat_v3_type_i_error_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_type_i_error_900$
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
  $mat_v3_type_i_error_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_type_i_error_1000$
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
  $mat_v3_type_i_error_1000$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'research_connection',
  'Type I error under multiple claims, selective inference and random stopping',
  $mat_v3_type_i_error_1100$
A Type I error is false rejection when the tested null is true.

For one simple null and exact test,

$$
P_{H_0}(\text{reject})=\alpha.
$$

For composite nulls, size is the supremum over null parameter values.

### Familywise error

Let $V$ denote the number of false rejections.

Familywise error rate is

$$
FWER=P(V\ge1).
$$

Strong FWER control requires this bound under every configuration of true and false nulls.

Weak control only guarantees it under the global null.

### False discovery rate

If $R$ is total rejections,

$$
FDR
=
E\left[
\frac{V}{R\vee1}
\right].
$$

FDR addresses a different scientific regime, often appropriate for high-dimensional discovery.

### Dependence

Bonferroni works under arbitrary dependence because it uses a union bound.

More powerful procedures can exploit dependence assumptions.

Permutation max-statistic methods can estimate joint null behaviour when exchangeability/subset-pivotal conditions hold.

### Selective inference

If a model is selected because it looked promising and then tested using ordinary post-selection SEs, nominal Type I error can fail.

Data splitting, selective-inference conditioning and multiplicity adjustment address different parts of this problem.

### Sequential looks

Repeatedly testing a true null creates multiple chances to reject.

Group-sequential boundaries or always-valid methods preserve the desired overall error rate.

### Limitation

Controlling Type I error does not protect against biased measurement, confounding, fraud or a scientifically meaningless null.

It is one operating characteristic of a complete study, not a universal guarantee of truth.
  $mat_v3_type_i_error_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: Type I error',
  $mat_v3_type_i_error_1200$
### Problem 1

Ten independent true null tests at .05. Probability at least one false rejection?

**Solution:**

$$
1-0.95^{10}\approx0.401.
$$

### Problem 2

Why does Bonferroni work without independence?

**Solution:** Union bound gives familywise false-positive probability no larger than the sum of individual test probabilities.

### Problem 3

Difference between weak and strong FWER control?

**Solution:** Weak control only under global null; strong control under every combination of true/false hypotheses.

### Problem 4

What is FDR?

**Solution:** Expected false-discovery proportion among rejections, with denominator protected at zero.

### Problem 5

Why can model selection inflate Type I error?

**Solution:** Selection is data-dependent and ordinary reference distributions condition on a fixed pre-specified model.

### Problem 6

Can lowering alpha fix confounding?

**Solution:** No. It reduces a particular random false-rejection probability but does not correct systematic bias.
  $mat_v3_type_i_error_1200$,
  1200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-i-error' or c2.name = 'Type I Error' order by case when c2.slug = 'type-i-error' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_type_i_error_1300$
Type I error is false rejection of a true null hypothesis.

Its probability is controlled by the design of the testing procedure.

## 1. Single-test definition

For a true null,

$$
P(
reject\ H_0
)
$$

is the Type I error probability.

A level-$\alpha$ test keeps this no larger than $\alpha$.

## 2. Composite null

When the null contains many parameter values, size is the maximum rejection probability over them.

A test can have different error probabilities at different null values.

## 3. Valid p-values

If a p-value is super-uniform,

$$
P(P\le\alpha)\le\alpha,
$$

then the rule $P\le\alpha$ controls Type I error.

## 4. Repeated tests

With multiple opportunities to reject, overall false-positive probability rises.

For independent tests,

$$
P(\text{at least one false positive})
=
1-(1-\alpha)^m.
$$

## 5. Familywise error

$$
FWER=P(V\ge1).
$$

It protects against any false rejection in a family.

Strong control holds under every configuration of true/false hypotheses.

## 6. False discovery rate

$$
FDR
=
E[
V/(R\vee1)
].
$$

This controls average false-discovery proportion rather than the probability of any false claim.

It is often more powerful in high-dimensional exploratory settings.

## 7. Dependence

Bonferroni remains valid under arbitrary dependence.

Other procedures exploit positive dependence or joint null distributions.

## 8. Sequential monitoring

Repeated unplanned looks inflate Type I error.

Group-sequential designs choose boundaries so total false-positive probability remains controlled.

## 9. Data dredging

Trying many models, transformations or subgroups and reporting the significant one creates hidden multiplicity.

The true procedure is the entire search.

## 10. Selective inference

Post-selection intervals/tests can condition on or account for the selection event.

Data splitting is a simpler but less efficient alternative.

## 11. False positive versus false discovery

Type I error is

$$
P(reject\mid H_0).
$$

Probability the null is true given rejection is

$$
P(H_0\mid reject),
$$

a reversed conditional depending on prevalence/prior and power.

## 12. Limitations

Type I control cannot correct:

- confounding;
- measurement bias;
- fraud;
- wrong estimand;
- poor external validity.

## 13. Final principle

Type I error is an operating characteristic of a pre-specified procedure.

It is essential, but it is only one component of scientific reliability.
  $mat_v3_type_i_error_1300$,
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
-- Type II Error · type-ii-error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'definition',
  'Type II error depends on which alternative is true',
  $mat_v3_type_ii_error_100$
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
  $mat_v3_type_ii_error_100$,
  100,
  'draft',
  'introductory_undergraduate',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'derivation',
  'Deriving beta for a one-sided z test',
  $mat_v3_type_ii_error_200$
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
  $mat_v3_type_ii_error_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'research_connection',
  'Power functions and local alternatives',
  $mat_v3_type_ii_error_300$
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
  $mat_v3_type_ii_error_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'counterexample',
  'Why non-significance can be uninformative in a low-power study',
  $mat_v3_type_ii_error_400$
Suppose a study with $n=8$ per group estimates a clinically important difference but with a very wide confidence interval spanning both large benefit and moderate harm.

A p-value above 0.05 does not establish absence of effect.

The study may simply have high Type II error probability for scientifically important alternatives.

Precision and power must be considered when interpreting “negative” studies.
  $mat_v3_type_ii_error_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'worked_example',
  'Compute beta for a specified alternative',
  $mat_v3_type_ii_error_500$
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
  $mat_v3_type_ii_error_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python beta and power calculation',
  $mat_v3_type_ii_error_600$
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
  $mat_v3_type_ii_error_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'Type-II mastery',
  $mat_v3_type_ii_error_700$
### 1. Is beta fixed for all alternatives?

No; it depends on the true parameter value.

### 2. Relationship to power?

Power = $1-\beta$.

### 3. What reduces beta?

Larger effects, larger sample size, lower variance, or a larger alpha threshold, all else equal.

### 4. Does non-rejection imply beta was small?

No.
  $mat_v3_type_ii_error_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_type_ii_error_800$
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
  $mat_v3_type_ii_error_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_type_ii_error_900$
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
  $mat_v3_type_ii_error_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_type_ii_error_1000$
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
  $mat_v3_type_ii_error_1000$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'research_connection',
  'Type II error as a power surface over alternatives and nuisance parameters',
  $mat_v3_type_ii_error_1100$
Type II error at parameter value $\theta$ is

$$
\beta(\theta)
=
P_\theta(
\text{fail to reject}
).
$$

It is not generally one number.

### Power function

$$
\pi(\theta)=1-\beta(\theta).
$$

A useful test has power near alpha at the null boundary and increasing power as the parameter moves into scientifically important alternatives.

### One-sided z example

Reject

$$
H_0:\mu=\mu_0
$$

when

$$
\bar X>
\mu_0+
z_{1-\alpha}\frac{\sigma}{\sqrt n}.
$$

At true $\mu_1$,

$$
\beta(\mu_1)
=
\Phi\left[
z_{1-\alpha}
-
\frac{
(\mu_1-\mu_0)\sqrt n
}{
\sigma
}
\right].
$$

This formula exposes the signal-to-noise ratio.

### Nuisance dependence

Power can depend on unknown:

- variance;
- event rate;
- dropout;
- intraclass correlation;
- baseline prevalence;
- censoring.

Planning with one optimistic value can badly overstate operating performance.

### Local alternatives

Asymptotic theory often studies

$$
\theta_n
=
\theta_0+
h/\sqrt n.
$$

These alternatives approach the null at the same rate as estimation uncertainty.

They produce nontrivial limiting power and support comparisons of asymptotic efficiency.

### Assurance

Classical power conditions on one assumed true effect.

Bayesian assurance averages the chance of trial success over a distribution of uncertain design parameters.

This can better reflect planning uncertainty.
  $mat_v3_type_ii_error_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: Type II error',
  $mat_v3_type_ii_error_1200$
### Problem 1

If power is .8 at a specified alternative, beta?

**Solution:** .2.

### Problem 2

Is beta the same for every nonzero effect?

**Solution:** No. It depends on the true alternative value.

### Problem 3

What usually decreases beta?

**Solution:** Larger effect, larger sample size, lower variance or less stringent alpha, all else equal.

### Problem 4

Why does a non-significant small study not establish no effect?

**Solution:** It may have high beta for scientifically important alternatives.

### Problem 5

Why should power be examined over a range of nuisance parameters?

**Solution:** Variance, event rate, ICC and dropout are often uncertain at design time and can materially alter beta.

### Problem 6

What is a local alternative?

**Solution:** A sequence approaching the null at a rate such as $1/\sqrt n$, used for asymptotic power analysis.
  $mat_v3_type_ii_error_1200$,
  1200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'type-ii-error' or c2.name = 'Type II Error' order by case when c2.slug = 'type-ii-error' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_type_ii_error_1300$
Type II error is failure to reject a false null.

Unlike a nominal alpha level, it depends strongly on the specific alternative.

## 1. Definition

For true alternative parameter $\theta$,

$$
\beta(\theta)
=
P_\theta(
fail\ to\ reject
).
$$

Power is

$$
1-\beta(\theta).
$$

## 2. Power curve

A test has a power function

$$
\pi(\theta)
=
P_\theta(reject).
$$

This shows sensitivity across the full parameter space.

Quoting one power number without its assumed effect is incomplete.

## 3. One-sided z test

For known $\sigma$,

$$
\beta(\mu_1)
=
\Phi\left[
z_{1-\alpha}
-
\frac{
(\mu_1-\mu_0)\sqrt n
}{
\sigma
}
\right].
$$

The key quantity is standardised signal:

$$
\frac{
\delta\sqrt n
}{
\sigma
}.
$$

## 4. Factors affecting beta

Beta decreases with:

- larger effect;
- larger sample size;
- lower variance;
- more efficient design;
- larger alpha, all else equal.

## 5. Trade-off with Type I error

At fixed sample size, reducing alpha usually increases beta.

No test can make both error probabilities arbitrarily small without increasing information.

## 6. Negative studies

A non-significant result can arise because:

- effect is truly small;
- data are noisy;
- sample is small;
- model is inefficient.

Therefore non-rejection is not evidence of equivalence.

## 7. Confidence intervals

A wide CI spanning important benefit and harm reveals high uncertainty more clearly than saying “the result was not significant.”

## 8. Nuisance parameters

Power depends on uncertain variance, prevalence, event rate, ICC, censoring and dropout.

Planning should vary these assumptions.

## 9. Local alternatives

Asymptotic theory studies

$$
\theta_n
=
\theta_0+h/\sqrt n.
$$

These produce nontrivial limiting power and enable efficiency comparisons.

## 10. Assurance

Bayesian assurance integrates power over uncertainty in the true effect and design parameters.

It answers the pre-study probability of meeting a success criterion under a prior predictive distribution.

## 11. Final principle

Type II error is a function of the true alternative and study information.

A study cannot be described as “powered” without saying for what effect and under what assumptions.
  $mat_v3_type_ii_error_1300$,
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
-- Statistical Power · statistical-power
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'definition',
  'Power is sensitivity of a testing procedure to specified alternatives',
  $mat_v3_statistical_power_100$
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
  $mat_v3_statistical_power_100$,
  100,
  'draft',
  'introductory_undergraduate',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'derivation',
  'Sample-size formula for a one-sample z test',
  $mat_v3_statistical_power_200$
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
  $mat_v3_statistical_power_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'theorem',
  'Neyman–Pearson lemma and most powerful tests',
  $mat_v3_statistical_power_300$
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
  $mat_v3_statistical_power_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'research_connection',
  'Local power, asymptotic efficiency and multiple testing',
  $mat_v3_statistical_power_400$
For local alternatives separated from the null by $O(n^{-1/2})$, asymptotic power functions compare tests on a common scale.

Pitman efficiency quantifies relative sample sizes needed to achieve comparable local power.

Multiplicity adjustments reduce power for individual hypotheses because the false-positive budget is spread across claims.

Adaptive and sequential designs can improve efficiency, but power calculations must incorporate stopping and selection rules.
  $mat_v3_statistical_power_400$,
  400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'counterexample',
  'Why observed post-hoc power adds little after seeing the estimate',
  $mat_v3_statistical_power_500$
“Observed power” often plugs the observed effect estimate into the original power formula.

For many standard tests, it is a monotone transformation of the p-value: non-significant results mechanically produce low observed power.

It does not recover the design's ability to detect the unknown true effect.

After data collection, confidence intervals are more informative because they show the range of effect sizes compatible with the data.
  $mat_v3_statistical_power_500$,
  500,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'worked_example',
  'Power-driven sample size for a clinically important effect',
  $mat_v3_statistical_power_600$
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
  $mat_v3_statistical_power_600$,
  600,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python power and sample-size workflow',
  $mat_v3_statistical_power_700$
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
  $mat_v3_statistical_power_700$,
  700,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_statistical_power_800$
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
  $mat_v3_statistical_power_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'exam_strategy',
  'Power mastery',
  $mat_v3_statistical_power_900$
### 1. What increases power?

Larger true effects, larger sample size, lower variance, or less stringent alpha, all else equal.

### 2. Why should power target a meaningful effect?

Power against a trivial effect can encourage huge samples with little scientific value.

### 3. What theorem gives a most-powerful simple-vs-simple test?

Neyman–Pearson.

### 4. What should replace post-hoc observed power after a study?

Effect estimates and confidence intervals.
  $mat_v3_statistical_power_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_statistical_power_1000$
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
  $mat_v3_statistical_power_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_statistical_power_1100$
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
  $mat_v3_statistical_power_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'research_connection',
  'Power through information, noncentral distributions, simulation and optimal design',
  $mat_v3_statistical_power_1200$
Power is the probability that the full testing procedure rejects under a specified alternative.

### Information perspective

For many regular estimators,

$$
SE(\hat\theta)
\approx
I_n(\theta)^{-1/2}.
$$

If information grows roughly linearly with $n$,

$$
SE\propto1/\sqrt n.
$$

The standardised signal is therefore approximately

$$
\frac{
\text{effect}
}{
SE
}
\propto
\text{effect}\sqrt n.
$$

This explains the quadratic sample-size cost of halving a target effect.

### Noncentral distributions

Under alternatives, classical test statistics often follow noncentral distributions.

A one-sample t statistic has noncentrality approximately

$$
\lambda
=
\frac{
\delta\sqrt n
}{
\sigma
}.
$$

ANOVA and regression F tests use noncentral F distributions.

These provide exact/high-accuracy power calculations under model assumptions.

### Optimal allocation

For two groups with equal variance and equal cost, balanced allocation maximises information for a mean difference at fixed total sample size.

Unequal cost or variance can justify unequal allocation.

### Cluster randomisation

For equal cluster size $m$ and ICC $\rho$, a rough design effect is

$$
1+(m-1)\rho.
$$

Required sample size must be inflated accordingly, though number of clusters itself is also critical.

### Survival studies

Power often depends more directly on number of events than total recruited sample.

Accrual, censoring and event rate therefore determine effective information.

### Simulation-based power

For complex analyses:

1. generate data under a plausible scenario;
2. apply the exact planned pipeline;
3. record whether success criterion is met;
4. repeat many times.

Simulation naturally incorporates convergence failures, missingness, adaptive rules and multiplicity.

### Precision-based planning

If the goal is estimation rather than rejection, choose sample size to achieve desired CI width instead of arbitrary 80% power.

### Ethics

Underpowered studies waste participant burden and can produce ambiguous evidence.

Gross over-recruitment can also waste resources.

Power analysis is therefore part statistical engineering, part scientific judgement and part ethics.
  $mat_v3_statistical_power_1200$,
  1200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: statistical power',
  $mat_v3_statistical_power_1300$
### Problem 1

For a one-sided z test,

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

If $\delta$ is halved, what happens to $n$?

**Solution:** It quadruples.

### Problem 2

Why is “80% power” incomplete?

**Solution:** Power must be tied to a specific effect, variance/design, alpha and analysis procedure.

### Problem 3

Why can observed/post-hoc power be unhelpful?

**Solution:** Plugging the observed effect into a standard power formula usually yields a monotone restatement of the p-value and does not reveal the unknown true effect.

### Problem 4

What is the Neyman–Pearson lemma?

**Solution:** For simple null versus simple alternative, a likelihood-ratio rejection rule is most powerful among tests of a given size.

### Problem 5

Why does ICC reduce power in cluster trials?

**Solution:** Correlated observations provide less independent information than the same number of iid observations.

### Problem 6

When is simulation-based power preferred?

**Solution:** Complex mixed models, adaptive designs, survival/missingness mechanisms or nonstandard tests where closed-form operating characteristics are unreliable.
  $mat_v3_statistical_power_1300$,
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

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'statistical-power' or c2.name = 'Statistical Power' order by case when c2.slug = 'statistical-power' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_statistical_power_1400$
Statistical power is the probability that a testing procedure detects a specified alternative.

It is a design operating characteristic, not a post-study quality score.

## 1. Definition

$$
Power(\theta)
=
P_\theta(
reject\ H_0
).
$$

At the null boundary, power is usually near alpha.

As the true effect moves farther into the alternative, power should increase.

## 2. Signal-to-noise

Many tests depend on

$$
\frac{
effect
}{
SE
}.
$$

For iid root-$n$ estimation,

$$
SE\propto1/\sqrt n.
$$

Thus detectable signal grows like

$$
effect\times\sqrt n.
$$

## 3. Sample-size formula

For a simple one-sided z design,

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

This shows:

- smaller target effects require much larger samples;
- higher power requires larger samples;
- lower alpha requires larger samples.

## 4. Smallest important effect

Power should be calculated for the smallest scientifically important effect, not an optimistic effect chosen to reduce required sample size.

Otherwise the study can be “well powered” for an effect that is implausibly large while being weak for meaningful smaller effects.

## 5. Noncentral distributions

Under alternatives, test statistics often follow noncentral t, F or chi-square distributions.

The noncentrality parameter encodes effect relative to uncertainty.

These distributions enable exact or accurate power calculations.

## 6. Allocation

For equal variances/costs in two groups, balanced allocation maximises information.

Unequal variance or cost can make unequal allocation efficient.

## 7. Cluster trials

Within-cluster correlation reduces independent information.

A rough design effect is

$$
1+(m-1)\rho.
$$

Number of clusters is often more important than simply adding individuals to existing clusters.

## 8. Survival studies

Information often depends on number of observed events.

Recruitment size, event rate, accrual and censoring determine expected event count.

## 9. Multiplicity

Adjusting for multiple primary claims raises rejection thresholds and can reduce power.

Sample-size planning must reflect the actual confirmatory strategy.

## 10. Sequential/adaptive designs

Planned interim stopping can improve expected efficiency while maintaining error control.

Adaptive designs require operating-characteristic evaluation under the full decision algorithm.

## 11. Simulation-based power

Complex designs are often best evaluated by simulation:

1. simulate data;
2. apply the planned analysis;
3. record success;
4. repeat.

This naturally includes model convergence, missingness and multiplicity.

## 12. Precision-based planning

If the primary goal is estimation, target confidence-interval width rather than a hypothesis-test rejection probability.

## 13. Post-hoc power

Observed power based on the observed effect is usually a transformation of the p-value and adds little after data are collected.

Report the estimate and CI instead.

## 14. Ethics

Underpowered studies can waste participants and produce ambiguous evidence.

Oversized studies can waste resources and detect trivial effects.

Good design balances precision, scientific importance, feasibility and ethics.

## 15. Final principle

Power is meaningful only when tied to a clearly defined effect, variance structure, analysis plan and decision threshold.
  $mat_v3_statistical_power_1400$,
  1400,
  'draft',
  'masters',
  5,
  3,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

commit;
