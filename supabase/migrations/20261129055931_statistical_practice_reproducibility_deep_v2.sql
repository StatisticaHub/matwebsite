begin;

-- MAT Deep Scholarly v2
-- Existing learning objectives are preserved to protect question-objective foreign keys.

do $preflight$
declare
  missing_count integer;
begin
  select count(*) into missing_count
  from (values
    ('6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid),
    ('acad1664-2b35-4f2e-8649-998f8c43a758'::uuid)
  ) expected(id)
  where not exists (
    select 1
    from public.academic_concepts c
    where c.id = expected.id
  );

  if missing_count <> 0 then
    raise exception 'MAT v2 preflight failed: % concept UUID(s) missing for statistical_practice_reproducibility', missing_count;
  end if;
end
$preflight$;

-- Replace only prior draft teaching blocks. Preserve review/approved/published content.
delete from public.academic_content_blocks
where lifecycle_status = 'draft'
  and concept_id in (
    '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
    'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid
  );

-- Learning objectives are additive; existing objective IDs remain untouched.

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'Distinguish statistical evidence, effect magnitude, precision and practical importance.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'Connect p-values, confidence intervals and minimally important differences.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'Recognise large-sample trivial significance and underpowered important effects.',
  'evaluate',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'Use absolute and relative effect scales appropriately.',
  'apply',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'Connect equivalence, non-inferiority and decision thresholds to practical significance.',
  'analyse',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'Communicate results without dichotomous significant/non-significant framing.',
  'evaluate',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'Integrate costs, benefits and uncertainty into statistical decisions.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'Define computational, analytic and inferential reproducibility.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'Structure projects with immutable raw data, code, derived data and outputs.',
  'apply',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'Use scripted data cleaning, analysis and reporting rather than manual edits.',
  'apply',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'Use version control, dependency management, seeds and environment metadata.',
  'analyse',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'Design auditable pipelines with validation checks and provenance.',
  'evaluate',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'Create reproducible R/Quarto and Python/Jupyter workflows.',
  'apply',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'Distinguish reproducibility from replicability and robustness.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'Handle sensitive data, access control and disclosure responsibly.',
  'evaluate',
  80
)
on conflict (concept_id, objective) do nothing;

-- ===== Statistical vs Practical Significance =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'definition',
  'Statistical significance answers a different question from practical importance',
  $matv2_statistical_vs_practical_significance_100$
Statistical significance concerns compatibility of data with a null model under a specified testing procedure.

Practical or scientific significance concerns whether the magnitude of an effect matters in the real decision context.

A tiny effect can produce

$$
p<0.001
$$

in a huge sample.

A clinically important effect can produce

$$
p>0.05
$$

in a small imprecise study.

Therefore p-values and practical importance should never be treated as synonyms.

![Statistical vs Practical Significance](/academic/statistical-practice-reproducibility/statistical-vs-practical-significance.svg)
  $matv2_statistical_vs_practical_significance_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'derivation',
  'Why enormous samples make tiny effects statistically detectable',
  $matv2_statistical_vs_practical_significance_200$
For a mean difference estimator,

$$
Z
=
\frac{\hat\Delta}{SE(\hat\Delta)}.
$$

Under standard iid conditions,

$$
SE(\hat\Delta)\propto\frac1{\sqrt n}.
$$

For any fixed nonzero $\Delta$, increasing $n$ makes the denominator shrink, so

$$
|Z|
$$

grows roughly as $\sqrt n$.

Thus even effects too small to matter can eventually reject an exact-zero null.

This is a mathematical consequence of consistent estimation, not a flaw in p-value computation.
  $matv2_statistical_vs_practical_significance_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'application',
  'Minimum important difference and confidence-interval interpretation',
  $matv2_statistical_vs_practical_significance_300$
Suppose a treatment effect of at least 5 units is considered clinically important.

An estimate of 1 unit with 95% CI

$$
[0.5,1.5]
$$

may be highly statistically significant but convincingly too small to matter.

An estimate of 7 with CI

$$
[-1,15]
$$

is not statistically significant, but the study remains compatible with large benefit and modest harm; it is inconclusive rather than evidence of no meaningful effect.

A confidence interval should therefore be interpreted against substantive thresholds, not only against zero.
  $matv2_statistical_vs_practical_significance_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'counterexample',
  'Relative effects can look impressive while absolute benefit is tiny',
  $matv2_statistical_vs_practical_significance_400$
Suppose risk falls from

$$
2\%
$$

to

$$
1\%.
$$

Relative risk is

$$
0.5,
$$

a 50% relative reduction.

Absolute risk reduction is

$$
1\%
$$

and the number needed to treat is approximately

$$
100.
$$

Neither scale is universally superior. Relative effects often transport better across baseline risks, while absolute effects connect more directly to decisions.

Responsible communication reports both when clinically relevant.
  $matv2_statistical_vs_practical_significance_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'research_connection',
  'Equivalence, non-inferiority and decision theory',
  $matv2_statistical_vs_practical_significance_500$
If effects within

$$
[-\Delta,\Delta]
$$

are practically negligible, an equivalence test directly targets that region.

Non-inferiority tests ask whether a new intervention is no worse than a reference by more than a pre-specified margin.

Decision theory goes further by attaching losses or utilities to outcomes and actions.

An optimal decision depends not only on whether an effect differs from zero, but on expected consequences under uncertainty.

This provides a formal mathematical foundation for "practical significance."
  $matv2_statistical_vs_practical_significance_500$,
  500,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'interpretation',
  'A reporting framework that avoids significance dichotomies',
  $matv2_statistical_vs_practical_significance_600$
A defensible results paragraph should separate four questions:

1. **What was estimated?** State the effect and scale.
2. **How precise is it?** Give a confidence/credible interval.
3. **What is the statistical evidence?** Provide p-value or model comparison where relevant.
4. **Does the magnitude matter?** Compare the interval with scientific/clinical thresholds.

Avoid writing "there was no effect" solely because $p>0.05$.

Avoid writing "the treatment was effective" solely because $p<0.05$ if the effect is trivial, biased or non-causal.
  $matv2_statistical_vs_practical_significance_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'computational_example',
  'R/Python: show p-values shrinking while effect size stays fixed',
  $matv2_statistical_vs_practical_significance_700$
## R

```r
set.seed(1)

delta <- 0.1
sigma <- 1

for (n in c(25,100,1000,10000)) {
  x <- rnorm(n,mean=delta,sd=sigma)
  out <- t.test(x,mu=0)
  cat(n,
      mean(x),
      out$p.value,
      "\n")
}
```

## Python

```python
import numpy as np
from scipy.stats import ttest_1samp

rng=np.random.default_rng(1)

for n in [25,100,1000,10000]:
    x=rng.normal(.1,1,n)
    print(n,x.mean(),ttest_1samp(x,0).pvalue)
```

The estimated effect stays near 0.1 while inferential precision increases.
  $matv2_statistical_vs_practical_significance_700$,
  700,
  'draft',
  'masters',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'exam_strategy',
  'Statistical-versus-practical-significance mastery',
  $matv2_statistical_vs_practical_significance_800$
1. Distinguish p-value, effect size and practical threshold.
2. Explain mathematically why large $n$ detects tiny effects.
3. Interpret a CI relative to zero and a minimum important difference.
4. Compare relative and absolute effects.
5. Explain why non-significance does not prove practical equivalence.
6. Describe equivalence and non-inferiority logic.
7. Write a conclusion without the phrase "statistically insignificant effect."
  $matv2_statistical_vs_practical_significance_800$,
  800,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'summary',
  'Canonical synthesis: inference should support decisions, not replace them',
  $matv2_statistical_vs_practical_significance_900$
Statistical inference quantifies uncertainty and evidence. Practical significance supplies the value judgment required to decide whether an effect is large enough to matter.

High-quality analysis therefore reports estimates, uncertainty and relevant absolute scales before applying binary labels. Thresholds for clinical importance, policy relevance, cost or educational impact should be specified independently of the observed p-value.

The strongest statistical practice recognizes that a precisely estimated trivial effect and an imprecisely estimated important effect are different scientific situations. Confidence intervals, equivalence margins, decision models and sensitivity analyses provide richer tools than significance dichotomies.
  $matv2_statistical_vs_practical_significance_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'research_connection',
  'Decision thresholds, expected utility and value of information',
  $matv2_statistical_vs_practical_significance_1000$
Suppose an action $a$ produces utility $U(a,\theta)$ depending on uncertain effect $\theta$.

A rational decision chooses the action maximizing expected utility:

$$
a^*
=
\arg\max_a
E[U(a,\theta)\mid data].
$$

This can lead to a decision even when a classical null hypothesis is not rejected, or to no action despite a tiny p-value if expected benefit is negligible.

Value-of-information analysis asks whether reducing uncertainty through further data collection is worth the cost.

Thus practical significance can be formalized through utility, cost-effectiveness or loss functions rather than an arbitrary effect-size adjective.

The same statistical estimate may lead to different actions in settings with different costs, harms, baseline risks or resource constraints.
  $matv2_statistical_vs_practical_significance_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_statistical_vs_practical_significance_1100$
For **Statistical vs Practical Significance**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_statistical_vs_practical_significance_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_statistical_vs_practical_significance_1200$
## Chapter synthesis: statistical evidence, magnitude and decision relevance are separate dimensions

A hypothesis test is usually built around a null such as

$$
H_0:\theta=0.
$$

Rejecting it says the data are difficult to reconcile with that exact null under the assumed model.

It does not say the effect is large.

### Effect size

Examples include:

- mean difference;
- standardized mean difference;
- risk difference;
- risk ratio;
- odds ratio;
- hazard ratio;
- correlation;
- RMST difference.

Each scale answers a different question.

A relative effect can look large when baseline risk is tiny; an absolute effect can look modest while being important in a high-risk population.

### Precision

Confidence intervals express which effect magnitudes remain compatible with the data under the inferential procedure.

Suppose the minimum important difference is $\Delta^*$.

A confidence interval can lie:

- entirely beyond $\Delta^*$: evidence of meaningful effect;
- entirely between $-\Delta^*$ and $\Delta^*$: evidence of practical equivalence if procedure supports that claim;
- across both trivial and important values: uncertainty remains;
- exclude zero but remain inside the trivial region: statistically detectable but practically small.

### Sample size

As

$$
SE\propto n^{-1/2},
$$

a fixed small nonzero effect eventually produces large standardized statistics.

This is why exact-zero null testing can become scientifically unhelpful in enormous datasets.

### Small studies

The reverse error is calling a non-significant study "negative."

If an interval is

$$
[-0.2,1.4]
$$

and effects above 0.5 matter, the study has not ruled out practical benefit.

Absence of statistical significance is not evidence of practical irrelevance.

### Equivalence testing

To support similarity, define a practical margin $\Delta$.

Test null that the effect is outside acceptable bounds against alternative that it lies within them.

The two-one-sided-tests procedure is a standard construction.

A conventional non-significant superiority test cannot substitute for equivalence testing.

### Non-inferiority

A non-inferiority margin must be justified scientifically and often historically.

A poorly chosen margin can make a study statistically successful while accepting clinically unacceptable loss.

### Decision theory

Suppose action $a$ yields utility $U(a,\theta)$.

The action should depend on expected consequences under uncertainty, not only whether $\theta=0$ is rejected.

Cost-effectiveness analysis formalizes this using health outcomes, costs and willingness-to-pay thresholds.

### Multiple stakeholders

A 1-point improvement may be trivial to an individual but important at population scale if the intervention is cheap and reaches millions.

Conversely, a statistically large relative effect may be unacceptable if serious harms or costs accompany it.

Practical significance is therefore context-dependent but should be made explicit rather than left vague.

### Reporting standard

A defensible conclusion names:

- effect estimate;
- uncertainty interval;
- p-value when relevant;
- clinically/scientifically meaningful threshold;
- absolute consequences;
- important limitations.

This replaces binary "significant/non-significant" labels with quantitative interpretation.
  $matv2_statistical_vs_practical_significance_1200$,
  1200,
  'draft',
  'masters',
  5,
  3,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '6ca8ef6b-daaa-49f0-ae1f-701b4214cde4'::uuid,
  'worked_example',
  'Worked interpretation against a minimum important difference',
  $matv2_statistical_vs_practical_significance_1300$
Suppose an education intervention improves an exam score by

$$
\hat\Delta=1.8
$$

points with 95% confidence interval

$$
[1.1,\ 2.5]
$$

and

$$
p<0.001.
$$

Assume stakeholders defined the minimum practically important improvement before analysis as

$$
\Delta^*=5
$$

points.

The data provide strong statistical evidence that the true average effect is above zero.

But the entire confidence interval lies below the practical threshold of 5.

A defensible conclusion is:

> The intervention produced a precisely estimated positive effect, but the estimated improvement was smaller than the pre-specified threshold considered educationally important.

It would be misleading to write only:

> The intervention was highly significant and therefore effective.

Now consider another study with estimate

$$
\hat\Delta=6
$$

and interval

$$
[-1,\ 13].
$$

This study does not reject zero, but it also does not rule out a practically important improvement. Its correct interpretation is uncertainty, not evidence of no meaningful effect.
  $matv2_statistical_vs_practical_significance_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

-- ===== Reproducible Analysis Workflow =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'definition',
  'What reproducible statistical analysis means',
  $matv2_reproducible_analysis_workflow_100$
A computational analysis is reproducible when another authorized analyst can start from the same inputs, code and environment and regenerate the same derived data, results, figures and report.

This requires more than saving a script.

A reproducible project records:

- source data and provenance;
- deterministic cleaning/transformation code;
- analysis code;
- software/package versions;
- random seeds where stochastic algorithms are used;
- output-generation logic;
- documentation of decisions and deviations.

Reproducibility does not guarantee validity. A perfectly reproducible biased analysis is still biased.

![Reproducible Analysis Workflow](/academic/statistical-practice-reproducibility/reproducible-analysis-workflow.svg)
  $matv2_reproducible_analysis_workflow_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'teaching_strategy',
  'A defensible project structure',
  $matv2_reproducible_analysis_workflow_200$
One robust layout is:

```text
project/
  README.md
  data/
    raw/
    derived/
  R/ or src/
  analysis/
  outputs/
    figures/
    tables/
  reports/
  tests/
  renv.lock / requirements.txt
  .gitignore
```

Raw data should be treated as immutable.

Derived data should be created by code from raw inputs.

Figures and tables should be regenerated from scripts rather than manually edited.

Secrets, credentials and sensitive raw data should not be committed to Git.
  $matv2_reproducible_analysis_workflow_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'application',
  'From raw data to final report as a directed pipeline',
  $matv2_reproducible_analysis_workflow_300$
Think of the analysis as a directed acyclic graph:

$$
\text{raw data}
\rightarrow
\text{validated data}
\rightarrow
\text{derived variables}
\rightarrow
\text{models}
\rightarrow
\text{tables/figures}
\rightarrow
\text{report}.
$$

Each node should have explicit inputs and outputs.

If an upstream file changes, dependent downstream objects should be regenerated.

Workflow tools such as `targets` in R, Make, Snakemake or modern orchestration systems formalize this dependency graph and reduce stale-output errors.
  $matv2_reproducible_analysis_workflow_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'research_connection',
  'Computational reproducibility, replicability and robustness',
  $matv2_reproducible_analysis_workflow_400$
These terms answer different questions.

**Computational reproducibility:** same data + same code produce same result.

**Replicability:** independent data or implementation support the same scientific conclusion.

**Robustness:** conclusions persist across reasonable analytic choices or perturbations.

A project can be computationally reproducible yet non-replicable because the original sample was unrepresentative.

It can also be reproducible but non-robust if a result depends on one arbitrary preprocessing decision.

Modern open-science practice aims to strengthen all three dimensions.
  $matv2_reproducible_analysis_workflow_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'assumption',
  'Randomness, environments and hidden state',
  $matv2_reproducible_analysis_workflow_500$
Reproducibility often fails because analyses depend on hidden state.

Examples:

- random number generation without a saved seed;
- package updates changing defaults;
- local file paths;
- locale/date parsing differences;
- environment variables;
- interactive manual edits;
- database queries returning changing data;
- non-deterministic parallel algorithms.

A defensible workflow either fixes these states or records enough metadata to reconstruct them.

Containerization can help, but containers do not replace provenance or version control.
  $matv2_reproducible_analysis_workflow_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'counterexample',
  'Why an Excel-cleaned dataset is not a reproducible data-cleaning pipeline',
  $matv2_reproducible_analysis_workflow_600$
Suppose an analyst opens `raw.xlsx`, manually deletes three rows, changes two labels, copies a formula down a column and saves `analysis_final_v7.xlsx`.

Even if the final file is archived, the transformation logic is opaque.

A reviewer cannot easily answer:

- Which rows were deleted?
- Why?
- Which labels changed?
- Was a formula copied correctly?
- Can the transformation be rerun on updated data?

A scripted pipeline makes every transformation inspectable and repeatable.
  $matv2_reproducible_analysis_workflow_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'application',
  'Validation checks and defensive analysis',
  $matv2_reproducible_analysis_workflow_700$
A reproducible pipeline should fail loudly when assumptions about the data are violated.

Examples:

```r
stopifnot(
  all(dat$age >= 0, na.rm=TRUE),
  !anyDuplicated(dat$id)
)
```

or in Python:

```python
assert (dat["age"].dropna() >= 0).all()
assert dat["id"].is_unique
```

Additional checks can validate ranges, categories, row counts, missingness patterns, merge multiplicities and model convergence.

These checks convert silent corruption into explicit failures.
  $matv2_reproducible_analysis_workflow_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'computational_example',
  'R workflow: renv, targets and Quarto',
  $matv2_reproducible_analysis_workflow_800$
A reproducible R project might use:

```r
# dependency lock
renv::init()
renv::snapshot()
```

A `targets` pipeline:

```r
library(targets)

tar_option_set(
  packages=c("dplyr","survival")
)

list(
  tar_target(
    raw,
    read.csv("data/raw/study.csv")
  ),
  tar_target(
    clean,
    clean_data(raw)
  ),
  tar_target(
    model,
    fit_model(clean)
  ),
  tar_target(
    table1,
    make_table(model)
  )
)
```

Quarto can then render a report from pipeline outputs.

The key idea is that the final report is generated, not manually assembled.
  $matv2_reproducible_analysis_workflow_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'computational_example',
  'Python workflow: environment lock, scripts and tests',
  $matv2_reproducible_analysis_workflow_900$
A Python project should record dependencies, for example with a locked environment managed by `uv`, Poetry, Conda or another explicit tool.

Analysis logic belongs in importable functions rather than only interactive notebook cells.

Example:

```python
from pathlib import Path
import pandas as pd

RAW = Path("data/raw/study.csv")

def load_data(path=RAW):
    return pd.read_csv(path)

def validate(df):
    assert df["id"].is_unique
    assert (df["time"] >= 0).all()
    return df

def main():
    df = validate(load_data())
    # analysis...
```

Unit tests can verify cleaning and statistical helper functions. Notebooks can remain useful for exploration but should not become the only record of hidden state and execution order.
  $matv2_reproducible_analysis_workflow_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'research_connection',
  'Reproducibility in regulated and sensitive-data research',
  $matv2_reproducible_analysis_workflow_1000$
Clinical, health and administrative-data analyses often cannot publish raw data.

Reproducibility can still be strengthened through:

- controlled-access data dictionaries;
- synthetic/example datasets;
- versioned code;
- frozen analysis plans;
- audit logs;
- parameterized pipelines;
- environment manifests;
- checksums for source files;
- disclosure-controlled outputs.

In regulated contexts, provenance and traceability may matter more than public openness.

A reproducible workflow should therefore be designed around both scientific transparency and legal/ethical access constraints.
  $matv2_reproducible_analysis_workflow_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'exam_strategy',
  'Reproducible-analysis mastery',
  $matv2_reproducible_analysis_workflow_1100$
1. Define reproducibility, replicability and robustness.
2. Design a folder structure for a statistical project.
3. Explain why raw data should be immutable.
4. Explain why generated outputs should not be manually edited.
5. List five sources of hidden state.
6. Describe package/environment locking.
7. Write validation checks for IDs, ranges and merge multiplicity.
8. Explain when notebooks help and when they harm reproducibility.
9. Describe how to support reproducibility when raw data cannot be shared.
  $matv2_reproducible_analysis_workflow_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'summary',
  'Canonical synthesis: reproducibility as statistical quality control',
  $matv2_reproducible_analysis_workflow_1200$
Reproducibility is not an administrative afterthought. It is part of statistical validity because opaque transformations, stale outputs and unrecorded analytical choices can change results as surely as an incorrect formula.

A mature workflow separates immutable inputs from generated objects, expresses transformations as code, validates assumptions, locks dependencies, records provenance and regenerates the report from the same computational graph used for analysis.

Version control captures change history; dependency management captures software state; tests capture expected behavior; workflow engines capture dependency structure; literate programming captures the link between code and interpretation.

The ultimate goal is an auditable chain from source data to scientific claim.
  $matv2_reproducible_analysis_workflow_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'research_connection',
  'Deterministic builds, checksums and provenance graphs',
  $matv2_reproducible_analysis_workflow_1300$
A mature analysis can record cryptographic checksums for immutable source files:

$$
hash(file)=h.
$$

If the hash changes, the source has changed.

Pipeline systems can store a provenance graph linking each output to the exact code, inputs and parameters that produced it.

Continuous integration can rerun tests and selected analyses on every code change.

For long-lived projects, environment lockfiles alone may be insufficient because package repositories, system libraries and external services can disappear or change. Container images or archived environments can preserve a deeper execution context.

However, reproducibility is strongest when the analysis is conceptually portable rather than dependent on one opaque container. Documentation, tests and explicit data contracts remain necessary.

Provenance should answer not only "can this run?" but also "which exact inputs and decisions produced this result?"
  $matv2_reproducible_analysis_workflow_1300$,
  1300,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_reproducible_analysis_workflow_1400$
For **Reproducible Analysis Workflow**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_reproducible_analysis_workflow_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_reproducible_analysis_workflow_1500$
## Chapter synthesis: reproducibility is an end-to-end engineering property of statistical work

A statistical result is produced by a chain of transformations.

If any transformation is hidden, manual or state-dependent, the result may be impossible to reconstruct.

### The source-of-truth principle

Every object should have one authoritative source.

Raw source data should not be edited in place.

Derived datasets should be generated by code.

Tables and figures should be generated from analysis objects.

Reports should pull from those same generated outputs.

Duplicated manually updated versions invite divergence.

### Immutable raw data

If a correction is required, preserve the original source and record the correction as code or a formally versioned replacement.

This creates an audit trail.

Checksums can verify file identity:

$$
h=\operatorname{SHA256}(file).
$$

A changed hash signals changed bytes.

### Data validation

Before modelling, validate:

- unique identifiers;
- expected ranges;
- allowed categories;
- date ordering;
- missingness codes;
- duplicates;
- merge cardinality;
- impossible combinations;
- unit consistency.

A join expected to be one-to-one should fail if it becomes many-to-many.

### Deterministic transformations

Avoid manual spreadsheet edits.

Functions should accept explicit inputs and return explicit outputs.

File paths should be project-relative.

Dates and locales should be parsed explicitly.

Random algorithms should store seeds.

### Version control

Git records:

- what changed;
- who changed it;
- why, through commit messages/reviews;
- the exact code version used for a result.

Large confidential raw data generally belong outside Git.

Configuration files and code belong inside it.

### Dependency management

A script may fail years later because package APIs changed.

Lockfiles such as `renv.lock`, `uv.lock`, Poetry lockfiles or environment specifications record package versions.

System dependencies may require containers or documented build environments.

### Literate analysis

Quarto/R Markdown/Jupyter-style documents can combine prose, equations, code and output.

But notebooks can introduce hidden execution order.

A reproducible notebook should run cleanly from top to bottom in a fresh environment.

Production logic is often better moved into tested functions/modules.

### Pipeline orchestration

Tools such as `targets` construct a dependency graph.

If one input changes, only affected downstream targets rerun.

This provides two advantages:

- computational efficiency;
- protection against stale outputs.

### Testing

Statistical code should be tested.

Examples:

- transformation unit tests;
- known-value tests;
- invariants;
- simulation tests;
- snapshot checks for tables;
- schema validation.

For numerical routines, tolerance-based comparisons are often more appropriate than exact equality.

### Randomness

Record seeds for stochastic algorithms, but understand that exact numerical replication across different hardware or parallel backends is not always guaranteed.

Where exact identity matters, document software and compute environment.

### Databases and APIs

A query run today may return different data tomorrow.

Record extraction dates, query text, source version and ideally a frozen analytical extract.

For public APIs, cache raw responses where licensing allows.

### Sensitive data

Reproducibility does not require public release of confidential health records.

One can share:

- code;
- metadata;
- schemas;
- data dictionaries;
- synthetic data;
- controlled-access instructions;
- aggregate test fixtures.

Access control and reproducibility are compatible.

### Provenance

Every final number should be traceable backward:

$$
\text{claim}
\leftarrow
\text{table}
\leftarrow
\text{model}
\leftarrow
\text{derived data}
\leftarrow
\text{raw source}.
$$

This provenance graph is the core of auditability.

### Reproducibility versus replicability

Reproducibility asks whether the same analysis can be recreated.

Replicability asks whether an independent study supports the conclusion.

Robustness asks whether conclusions survive reasonable analytical alternatives.

All three matter.

### Pre-specification and deviations

A reproducible project records planned analyses and deviations from plan.

Exploratory work is legitimate; hiding its exploratory nature is not.

### Archiving

For a completed study, archive:

- tagged code release;
- environment lock;
- analysis plan;
- source metadata/checksums;
- generated report;
- logs/tests;
- data-access instructions.

The goal is not merely that the author can rerun the project next week. It is that an authorized analyst can understand and reconstruct the analysis years later.
  $matv2_reproducible_analysis_workflow_1500$,
  1500,
  'draft',
  'masters',
  5,
  4,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'acad1664-2b35-4f2e-8649-998f8c43a758'::uuid,
  'derivation',
  'Why reproducibility requires a directed acyclic dependency graph',
  $matv2_reproducible_analysis_workflow_1600$
Consider three derived objects:

$$
D_1=g(D_0),
$$

$$
M=f(D_1),
$$

and

$$
R=r(M,D_1),
$$

where $D_0$ is raw data, $D_1$ cleaned data, $M$ a fitted model and $R$ a report.

These equations define a dependency graph

$$
D_0\rightarrow D_1\rightarrow M\rightarrow R.
$$

Suppose $D_0$ changes but $D_1$ is not regenerated. Then the model and report may remain internally consistent with each other while being inconsistent with the actual source data.

This is the stale-output problem.

A workflow engine records the dependency relation. If an upstream object changes, every downstream target whose hash depends on it becomes invalid and must be rebuilt.

Mathematically, if an output is a deterministic composite function

$$
R=(r\circ f\circ g)(D_0),
$$

reproducibility requires preserving:

- the exact input $D_0$;
- definitions of $g$, $f$ and $r$;
- parameters and software environment used to evaluate them.

Manual edits introduce an unrecorded transformation

$$
\tilde g
$$

that is not represented in code. Once that occurs, the computational graph no longer fully describes the result.

This formalizes why reproducibility is fundamentally about explicit dependencies and provenance, not merely storing a final script.
  $matv2_reproducible_analysis_workflow_1600$,
  1600,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Statistical Practice & Reproducibility. Independent MAT material spanning interpretation, decision relevance, reproducible workflows, provenance and research-quality statistical practice; prepared for human academic review.'
);

commit;
