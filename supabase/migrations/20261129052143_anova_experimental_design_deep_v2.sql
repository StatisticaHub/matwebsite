begin;

-- ================================================================
-- MAT DEEP CONTENT V2 — ANOVA & EXPERIMENTAL DESIGN
-- Full draft replacement for the listed concepts.
-- Non-draft content is preserved.
-- ================================================================

delete from public.academic_content_blocks
where lifecycle_status='draft'
  and concept_id in (
    select id from public.academic_concepts
    where slug in (
      'anova-f-statistic', 'randomisation', 'blocking'
    )
  );

delete from public.academic_learning_objectives
where concept_id in (
  select id from public.academic_concepts
  where slug in (
    'anova-f-statistic', 'randomisation', 'blocking'
  )
);

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Formulate one-way ANOVA as a normal linear model and as a set of equality restrictions on group means.',
  'understand',
  10
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive SST = SSB + SSW from orthogonal decomposition.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive degrees of freedom from subspace dimensions.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive expected mean squares under null and alternative.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the exact F distribution under Gaussian homoskedastic errors.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Construct and interpret ANOVA tables manually and computationally.',
  'apply',
  60
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove equivalence between one-way ANOVA and dummy-variable regression.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Formulate planned contrasts and simultaneous comparisons.',
  'apply',
  80
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compare classical and Welch ANOVA under unequal variances.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret eta-squared, omega-squared and contrast effect sizes.',
  'analyse',
  100
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Diagnose imbalance, heteroskedasticity, nonnormality and dependence.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect ANOVA to general linear hypothesis testing, randomization inference and mixed models.',
  'analyse',
  120
from public.academic_concepts c
where c.slug='anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define treatment assignment as a probability mechanism and distinguish it from haphazard allocation.',
  'understand',
  10
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use potential outcomes to define finite-population treatment effects.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove unbiasedness of the difference-in-means estimator under complete randomisation.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive Neyman''s randomisation variance for a difference in means.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Construct exact randomisation tests under sharp null hypotheses.',
  'apply',
  50
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish sharp, weak and average-effect null hypotheses.',
  'analyse',
  60
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Design complete, stratified, blocked and unequal-allocation randomisation schemes.',
  'apply',
  70
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish random sequence generation, allocation concealment and blinding.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain covariate balance, chance imbalance and regression adjustment after randomisation.',
  'analyse',
  90
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Handle cluster randomisation, interference, noncompliance and attrition conceptually.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect randomisation to permutation inference and causal identification.',
  'analyse',
  110
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Balance power, ethics, logistics and predictability in allocation design.',
  'evaluate',
  120
from public.academic_concepts c
where c.slug='randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define blocking as pre-treatment grouping to remove nuisance variation.',
  'understand',
  10
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the randomized complete block additive model and ANOVA decomposition.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Show how blocking can reduce variance of treatment contrasts when block effects are prognostic.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Analyse matched-pair designs as two-treatment blocks.',
  'apply',
  40
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect blocking to fixed-effects regression and within-block contrasts.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Recognise treatment-by-block interaction and additive-model limitations.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain incomplete block and balanced incomplete block design principles.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the logic of Latin-square designs for two nuisance blocking factors.',
  'analyse',
  80
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish fixed and random block effects.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Plan blocks under multicentre, batch and laboratory designs.',
  'apply',
  100
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Recognise when excessive or weak blocking can lose efficiency.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug='blocking'
on conflict (concept_id, objective) do nothing;


-- ===== anova-f-statistic =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'One-way ANOVA as a linear model and hypothesis family',
  $mat_deep_v2_anova_f_statistic_100$
Suppose group $j$ contains $n_j$ observations:

$$
Y_{ij}=\mu_j+\varepsilon_{ij},
\qquad
j=1,\ldots,k.
$$

The null hypothesis is

$$
H_0:\mu_1=\mu_2=\cdots=\mu_k.
$$

The alternative is not “all means differ.” It is the complement: at least one equality restriction fails.

## Regression representation

Choose group 1 as reference and define indicators $D_{2},\ldots,D_k$.

Then

$$
E(Y)
=
\beta_0+\beta_2D_2+\cdots+\beta_kD_k.
$$

The null is

$$
H_0:\beta_2=\cdots=\beta_k=0.
$$

Thus one-way ANOVA is not a separate universe from regression. It is a categorical-predictor linear model.

## Why compare variances to test means?

The method is called analysis of variance because systematic differences among group means create **between-group variation**. Under the null, between-group and within-group mean squares estimate the same error variance. Under alternatives, the between-group mean square contains extra signal.

![ANOVA groups](/academic/anova-experimental-design/anova-groups.svg)
  $mat_deep_v2_anova_f_statistic_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Orthogonal decomposition: proof that SST = SSB + SSW',
  $mat_deep_v2_anova_f_statistic_200$
Let

$$
\bar Y_{j}
=
\frac1{n_j}\sum_iY_{ij}
$$

and

$$
\bar Y
=
\frac1n\sum_j\sum_iY_{ij}.
$$

For every observation,

$$
Y_{ij}-\bar Y
=
(Y_{ij}-\bar Y_j)
+
(\bar Y_j-\bar Y).
$$

Square:

$$
(Y_{ij}-\bar Y)^2
=
(Y_{ij}-\bar Y_j)^2
+
(\bar Y_j-\bar Y)^2
+
2(Y_{ij}-\bar Y_j)(\bar Y_j-\bar Y).
$$

Sum over $i$ within each group. The cross term disappears because

$$
\sum_i(Y_{ij}-\bar Y_j)=0.
$$

Hence

$$
\sum_j\sum_i(Y_{ij}-\bar Y)^2
=
\sum_j\sum_i(Y_{ij}-\bar Y_j)^2
+
\sum_jn_j(\bar Y_j-\bar Y)^2.
$$

Define

$$
SST=SSW+SSB.
$$

This is a Pythagorean decomposition of the centered response into orthogonal treatment and residual components.
  $mat_deep_v2_anova_f_statistic_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Degrees of freedom as dimensions of model subspaces',
  $mat_deep_v2_anova_f_statistic_300$
The total centered response vector lies in an $(n-1)$-dimensional subspace because one constraint fixes its mean at zero.

The fitted group-mean deviations contain $k-1$ free dimensions: $k$ group means subject to their weighted deviations summing to zero.

Residuals have

$$
n-k
$$

dimensions after estimating $k$ group means.

Therefore

$$
n-1=(k-1)+(n-k).
$$

The mean squares are

$$
MSB=\frac{SSB}{k-1},
\qquad
MSW=\frac{SSW}{n-k}.
$$

Degrees of freedom are not bookkeeping decorations. They arise from dimensions removed by projection.
  $mat_deep_v2_anova_f_statistic_300$,
  300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'theorem',
  'Expected mean squares under null and alternative',
  $mat_deep_v2_anova_f_statistic_400$
Assume independent errors with

$$
E(\varepsilon_{ij})=0,
\qquad
\operatorname{Var}(\varepsilon_{ij})=\sigma^2.
$$

Within each group, deviations from the sample group mean estimate noise, so

$$
E(MSW)=\sigma^2.
$$

For the between-group term,

$$
SSB=\sum_jn_j(\bar Y_j-\bar Y)^2.
$$

Its expectation can be decomposed into noise plus systematic mean separation.

Let the weighted population mean be

$$
\bar\mu_w=\frac1n\sum_jn_j\mu_j.
$$

Then

$$
E(MSB)
=
\sigma^2+
\frac{
\sum_jn_j(\mu_j-\bar\mu_w)^2
}{k-1}.
$$

Under $H_0$, the second term is zero and both mean squares target $\sigma^2$.

Under alternatives, $MSB$ is inflated by treatment signal.

This expected-mean-square argument gives the conceptual foundation for the F ratio.
  $mat_deep_v2_anova_f_statistic_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'theorem',
  'Why the F statistic has an F distribution',
  $mat_deep_v2_anova_f_statistic_500$
Under Gaussian homoskedastic errors, the treatment and residual components are orthogonal Gaussian projections.

The residual quadratic form satisfies

$$
\frac{SSW}{\sigma^2}
\sim
\chi^2_{n-k}.
$$

Under $H_0$, the between-group component satisfies

$$
\frac{SSB}{\sigma^2}
\sim
\chi^2_{k-1}.
$$

The two quadratic forms are independent because they arise from orthogonal projections of a multivariate-normal vector.

Therefore

$$
F
=
\frac{SSB/(k-1)}{SSW/(n-k)}
=
\frac{
[\chi^2_{k-1}/(k-1)]
}{
[\chi^2_{n-k}/(n-k)]
}
\sim
F_{k-1,n-k}.
$$

![F distributions](/academic/anova-experimental-design/f-distribution.svg)

The right tail is used because alternatives inflate the numerator relative to the denominator.
  $mat_deep_v2_anova_f_statistic_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Equivalence of one-way ANOVA and regression F testing',
  $mat_deep_v2_anova_f_statistic_600$
Represent the groups with an intercept and $k-1$ dummy variables.

The reduced model under $H_0$ is intercept-only.

The full model allows separate group means.

The general regression F statistic is

$$
F
=
\frac{(SSE_R-SSE_F)/(k-1)}
{SSE_F/(n-k)}.
$$

For the intercept-only reduced model,

$$
SSE_R=SST.
$$

For the full group-mean model,

$$
SSE_F=SSW.
$$

Because

$$
SST-SSW=SSB,
$$

the regression statistic becomes

$$
F=\frac{SSB/(k-1)}{SSW/(n-k)},
$$

which is exactly the classical ANOVA statistic.

Thus ANOVA and regression are algebraically the same general linear hypothesis.
  $mat_deep_v2_anova_f_statistic_600$,
  600,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Planned contrasts, orthogonality and simultaneous inference',
  $mat_deep_v2_anova_f_statistic_700$
A contrast is

$$
L=\sum_{j=1}^kc_j\mu_j
$$

with

$$
\sum_jc_j=0.
$$

Examples include comparing control with the average of two treatments:

$$
c=(-1,\tfrac12,\tfrac12).
$$

For independent group means,

$$
\widehat L=\sum_jc_j\bar Y_j
$$

and under equal variance

$$
SE(\widehat L)
=
s_p
\sqrt{
\sum_j\frac{c_j^2}{n_j}
}.
$$

## Orthogonal contrasts

In balanced designs, two contrasts are orthogonal when their coefficient cross-product is zero.

Orthogonal planned contrasts partition treatment sum of squares and can map cleanly to scientific questions.

## Multiplicity

If many comparisons are selected after seeing data, nominal 95% intervals do not maintain 95% family coverage.

Tukey, Holm, Bonferroni or simultaneous linear-hypothesis procedures should match the family of claims.
  $mat_deep_v2_anova_f_statistic_700$,
  700,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Welch ANOVA and heteroskedastic group means',
  $mat_deep_v2_anova_f_statistic_800$
Classical ANOVA pools a common variance estimate.

If group variances differ, especially with unequal sample sizes, the F calibration can be distorted.

Welch ANOVA uses inverse-variance weighting of group means and a Satterthwaite-type degrees-of-freedom adjustment.

Conceptually, the method recognizes that a group mean based on lower variance and/or larger sample size is estimated more precisely.

The null remains equality of means, but the variance model is no longer

$$
\sigma_1^2=\cdots=\sigma_k^2.
$$

Welch ANOVA should not be described as a nonparametric test. It is a parametric/asymptotic mean-comparison procedure robust to unequal group variances.
  $mat_deep_v2_anova_f_statistic_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Effect sizes: eta-squared, omega-squared and contrast-scale effects',
  $mat_deep_v2_anova_f_statistic_900$
The omnibus p-value answers whether all means are equal. It does not quantify how different they are.

A sample descriptive measure is

$$
\eta^2=\frac{SSB}{SST}.
$$

Because $\eta^2$ is upward biased as an estimator of population explained variance, omega-squared applies a correction:

$$
\omega^2
=
\frac{
SSB-(k-1)MSW
}{
SST+MSW
}
$$

for the one-way setting.

But omnibus variance fractions can be hard to interpret scientifically.

A planned mean contrast with a confidence interval often communicates more directly.

If the scientific question is treatment A versus control, estimate that difference rather than relying on an abstract overall variance fraction.
  $mat_deep_v2_anova_f_statistic_900$,
  900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Unbalanced designs, nonnormality and dependence',
  $mat_deep_v2_anova_f_statistic_1000$
ANOVA robustness is not a binary property.

### Nonnormality

Balanced ANOVA can tolerate moderate nonnormality, particularly with reasonable group sizes, because group means are often approximately normal.

Heavy tails and outliers can still dominate sums of squares.

### Unequal variances

The combination of unequal variance and unequal sample size is more concerning. The direction of Type I error distortion depends on whether large groups have large or small variances.

### Dependence

Repeated observations, clusters or matched data violate the independent-error structure. A repeated-measures, mixed or cluster-aware analysis is needed.

### Selection and missingness

Even perfect F calibration does not repair biased sampling or informative missingness.

ANOVA assumptions should therefore be linked to the study design, not checked only with generic residual tests.
  $mat_deep_v2_anova_f_statistic_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Complete one-way ANOVA by hand',
  $mat_deep_v2_anova_f_statistic_1100$
Three groups have observations

$$
A=(4,5,6),\qquad
B=(7,8,9),\qquad
C=(5,6,7).
$$

Group means are

$$
5,\quad8,\quad6.
$$

The grand mean is

$$
\bar Y=\frac{57}{9}=6.333.
$$

### Between groups

$$
SSB
=
3(5-6.333)^2
+
3(8-6.333)^2
+
3(6-6.333)^2.
$$

This equals approximately

$$
14.
$$

### Within groups

Each group has deviations $(-1,0,1)$, so each contributes 2.

Thus

$$
SSW=6.
$$

Degrees of freedom:

$$
df_B=2,\qquad df_W=6.
$$

Mean squares:

$$
MSB=7,
\qquad
MSW=1.
$$

Therefore

$$
F=7.
$$

The next step is to compare this with an $F_{2,6}$ reference distribution or calculate its p-value.

The analysis should then report group means and meaningful pairwise/contrast intervals rather than stopping at the omnibus test.
  $mat_deep_v2_anova_f_statistic_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: ANOVA, Welch, contrasts and diagnostics',
  $mat_deep_v2_anova_f_statistic_1200$
## R

```r
fit <- lm(y ~ group, data=dat)

anova(fit)
summary(fit)

# Planned contrast via emmeans
library(emmeans)
em <- emmeans(fit, ~ group)
contrast(
  em,
  list(control_vs_avg = c(-1, .5, .5))
)

# Welch ANOVA
oneway.test(y ~ group, data=dat, var.equal=FALSE)

# Diagnostics
par(mfrow=c(2,2))
plot(fit)
```

## Python

```python
import statsmodels.api as sm
from statsmodels.formula.api import ols
from scipy.stats import f_oneway

fit = ols("y ~ C(group)", data=df).fit()

sm.stats.anova_lm(fit, typ=2)
print(fit.summary())
```

For Welch-type procedures, use an implementation explicitly supporting unequal variances rather than assuming the ordinary `f_oneway` result is heteroskedasticity robust.

## Verification exercise

Construct the model matrix manually and verify that the regression residual sum of squares equals within-group sum of squares.
  $mat_deep_v2_anova_f_statistic_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Advanced ANOVA problem set with solutions',
  $mat_deep_v2_anova_f_statistic_1300$
### 1. Why is the alternative not “all means differ”?

Because the null is a joint equality restriction. Its complement includes any configuration where at least one equality fails, including cases where only one group differs.

### 2. Why are SSB and SSW independent under the Gaussian null?

They are quadratic forms from orthogonal projection matrices applied to a Gaussian vector. Orthogonal Gaussian components are independent.

### 3. If $k=5$ and $n=80$, what are ANOVA degrees of freedom?

$$
df_B=4,\qquad df_W=75.
$$

### 4. What does a large F statistic mean?

Between-group variation is large relative to the within-group noise estimate under the equal-variance model.

### 5. Why can a tiny p-value coexist with trivial scientific differences?

With large samples, very small mean differences can be estimated precisely and reject exact equality. Effect sizes and confidence intervals are therefore necessary.

### 6. When is Welch ANOVA preferable?

When the target remains group means but variances differ materially, particularly with unequal group sizes.
  $mat_deep_v2_anova_f_statistic_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_anova_f_statistic_1400$
## ANOVA is a general linear hypothesis, not a separate statistical universe

The most useful way to understand one-way ANOVA is to unify four perspectives.

### 1. Group-means perspective

Each group has its own mean. The null says all means are equal.

### 2. Variance-decomposition perspective

Observed variability around the grand mean is decomposed into variability explained by group membership and variability remaining within groups.

### 3. Projection perspective

The intercept-only null model projects the response onto the one-dimensional space of constant vectors. The full ANOVA model projects onto the larger space spanned by group indicators. The difference in residual sums of squares measures how much the larger model improves fit.

### 4. Likelihood perspective

Under Gaussian errors, the F test is equivalent to a likelihood-based comparison of nested mean models.

These are not competing explanations. They are the same mathematics viewed from different angles.

## Why the denominator is within-group variance

If groups truly have the same population mean, differences between sample group means arise only from sampling noise.

Within-group observations also fluctuate because of sampling noise.

Therefore both between- and within-group mean squares estimate the same variance under the null.

If population means differ, between-group variation receives an additional systematic component while within-group variation remains an error estimate.

This is why the ratio becomes large under alternatives.

## What ANOVA does not answer

A significant F test does not reveal which means differ.

It does not quantify clinical importance.

It does not verify equal variances or independence.

It does not establish causal treatment effects unless the design supports causal interpretation.

A mature ANOVA analysis therefore contains:

- estimated group means;
- scientifically planned contrasts;
- uncertainty intervals;
- effect-size summaries;
- assumption/design assessment;
- multiplicity control where needed.

## Generalization

The same general F-test structure appears in multiple regression, factorial ANOVA, polynomial regression and nested linear models.

Once ANOVA is understood as a general linear hypothesis, the transition to more advanced modelling becomes much easier.
  $mat_deep_v2_anova_f_statistic_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and research extensions',
  $mat_deep_v2_anova_f_statistic_1500$
Recommended advanced reading includes texts on linear models, experimental design and causal inference, for example Montgomery's *Design and Analysis of Experiments*, Cox and Reid's *The Theory of the Design of Experiments*, Imbens and Rubin's *Causal Inference*, and linear-model treatments such as Davison's *Statistical Models*. MAT material is an independent synthesis.
  $mat_deep_v2_anova_f_statistic_1500$,
  1500,
  'draft',
  'research',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='anova-f-statistic';


-- ===== randomisation =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Randomisation as a known assignment mechanism',
  $mat_deep_v2_randomisation_100$
Randomisation is not synonymous with “unpredictable” or “mixed up.” It is a probability mechanism specifying how treatment assignments are generated.

In complete randomisation with $N$ units and exactly $N_1$ treated units, every assignment vector with $N_1$ ones and $N_0=N-N_1$ zeros is given equal probability:

$$
\frac{1}{\binom{N}{N_1}}.
$$

The known design probability is what makes randomisation inference possible.

![Complete randomisation](/academic/anova-experimental-design/randomisation.svg)

Randomisation controls systematic treatment selection **in expectation and by design**. It does not guarantee that every realized experiment will have perfectly balanced covariates.
  $mat_deep_v2_randomisation_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Potential outcomes and finite-population causal estimands',
  $mat_deep_v2_randomisation_200$
For unit $i$, define potential outcomes

$$
Y_i(1)
$$

under treatment and

$$
Y_i(0)
$$

under control.

The individual treatment effect is

$$
\tau_i=Y_i(1)-Y_i(0).
$$

Only one potential outcome is observed:

$$
Y_i^{obs}=Z_iY_i(1)+(1-Z_i)Y_i(0).
$$

The finite-population average treatment effect is

$$
\tau
=
\frac1N\sum_{i=1}^N\tau_i.
$$

Randomisation supplies a probability distribution over assignment $Z$, with potential outcomes treated as fixed in the design-based perspective.
  $mat_deep_v2_randomisation_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Unbiasedness of the difference-in-means estimator under complete randomisation',
  $mat_deep_v2_randomisation_300$
Define

$$
\hat\tau
=
\bar Y_1^{obs}-\bar Y_0^{obs}.
$$

Equivalently,

$$
\bar Y_1^{obs}
=
\frac1{N_1}
\sum_i Z_iY_i(1).
$$

Under complete randomisation,

$$
E_Z(Z_i)=\frac{N_1}{N}.
$$

Therefore

$$
E_Z(\bar Y_1^{obs})
=
\frac1{N_1}
\sum_i
\frac{N_1}{N}Y_i(1)
=
\bar Y(1).
$$

Similarly,

$$
E_Z(\bar Y_0^{obs})=\bar Y(0).
$$

Thus

$$
E_Z(\hat\tau)
=
\bar Y(1)-\bar Y(0)
=
\tau.
$$

This is a design-based proof. It does not require Gaussian outcomes or a linear regression model.
  $mat_deep_v2_randomisation_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Neyman randomisation variance',
  $mat_deep_v2_randomisation_400$
Let finite-population variances of potential outcomes be

$$
S_1^2,\qquad S_0^2,
$$

and let treatment-effect variance be

$$
S_\tau^2.
$$

Under complete randomisation,

$$
\operatorname{Var}_Z(\hat\tau)
=
\frac{S_1^2}{N_1}
+
\frac{S_0^2}{N_0}
-
\frac{S_\tau^2}{N}.
$$

The final term cannot generally be identified because individual treatment effects are never jointly observed.

Dropping it gives a conservative variance estimator under the finite-population framework:

$$
\widehat V
=
\frac{s_1^2}{N_1}
+
\frac{s_0^2}{N_0}.
$$

This derivation reveals an important fact: uncertainty in randomized experiments can be justified directly from assignment, without a superpopulation outcome model.
  $mat_deep_v2_randomisation_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Sharp nulls and exact randomisation tests',
  $mat_deep_v2_randomisation_500$
The Fisher sharp null is

$$
H_0:
Y_i(1)=Y_i(0)
\quad
\text{for every }i.
$$

Under this null, every missing potential outcome is known from the observed outcome. Therefore we can calculate the test statistic under every treatment assignment permitted by the design.

Algorithm:

1. compute observed statistic $T_{obs}$;
2. generate all or many allowed treatment assignments;
3. under the sharp null, keep outcomes fixed;
4. recompute $T$ for each assignment;
5. calculate the proportion at least as extreme as $T_{obs}$.

![Randomisation distribution](/academic/anova-experimental-design/randomisation-distribution.svg)

This p-value is exact with respect to the randomisation design.

A sharp null is stronger than a null of zero average treatment effect. The two hypotheses should not be conflated.
  $mat_deep_v2_randomisation_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Stratified, blocked and unequal allocation',
  $mat_deep_v2_randomisation_600$
### Stratified randomisation

Randomize separately within important baseline strata.

This guarantees treatment balance within the strata up to design constraints and often improves precision.

### Permuted blocks

Small allocation blocks maintain near-balance during enrollment. Variable block sizes can reduce predictability.

### Unequal allocation

An allocation ratio such as 2:1 may be chosen for safety information, recruitment or cost.

For equal outcome variances and fixed total $N$, 1:1 allocation maximizes precision for a simple difference in means.

If per-subject costs or variances differ, optimal allocation can differ.
  $mat_deep_v2_randomisation_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'explanation',
  'Allocation concealment, blinding and randomisation are different',
  $mat_deep_v2_randomisation_700$
Three design features solve different problems.

**Random sequence generation** prevents systematic assignment by creating a probability mechanism.

**Allocation concealment** prevents recruiters from knowing the upcoming assignment before enrollment. Without concealment, investigators can manipulate who enters just before a known assignment.

**Blinding** prevents knowledge of assigned treatment after allocation, reducing differential behavior, co-intervention or outcome assessment.

A trial can have a genuinely random sequence but poor concealment. It can be randomized but impossible to blind. These are separate bias domains.
  $mat_deep_v2_randomisation_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Covariate adjustment after randomisation',
  $mat_deep_v2_randomisation_800$
Randomisation identifies the treatment effect without requiring covariate adjustment.

Why adjust at all?

A strong baseline predictor of the outcome can reduce residual variance and improve precision.

Regression adjustment in a randomized trial therefore often serves an efficiency role rather than a confounding-control role.

Pre-specification matters because data-driven covariate selection can complicate inference.

With treatment-covariate interactions, standardized treatment effects can be obtained by predicting each participant under both treatment assignments and averaging.

Robust covariance estimators can protect against some mean-model misspecification in large samples.
  $mat_deep_v2_randomisation_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Cluster randomisation and interference',
  $mat_deep_v2_randomisation_900$
In cluster randomisation, schools, hospitals or villages receive treatment.

Assignment is independent across clusters, not necessarily across individuals.

Outcome correlation within clusters reduces effective information.

A naive individual-level test can severely understate standard errors.

Interference creates a further challenge.

If one person's treatment affects another person's outcome, potential outcomes must be indexed by more than the individual's own assignment.

Vaccination, social networks and classroom interventions are classic examples.

The design and estimand should specify the relevant exposure mapping rather than silently invoking no-interference assumptions.
  $mat_deep_v2_randomisation_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Noncompliance, attrition and post-randomisation events',
  $mat_deep_v2_randomisation_1000$
Randomisation identifies the effect of **assignment**.

If some treated participants do not receive treatment or control participants access treatment, assignment and exposure differ.

The intention-to-treat estimand compares groups according to random assignment and preserves design-based identification.

Instrumental-variable reasoning can use assignment as an instrument for received treatment under additional assumptions such as exclusion and monotonicity.

Attrition is different: missing outcomes can break the clean randomized comparison if missingness depends on treatment and potential outcomes.

Randomisation at baseline does not automatically protect against post-randomisation selection.
  $mat_deep_v2_randomisation_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Complete randomisation example and exact test logic',
  $mat_deep_v2_randomisation_1100$
Six units have observed outcomes

$$
(2,3,4,7,8,9).
$$

Three receive treatment.

Suppose the observed treated units are those with outcomes $7,8,9$.

The observed difference in means is

$$
\bar Y_T-\bar Y_C
=
8-3
=
5.
$$

Under the sharp null, outcomes would be unchanged by treatment. Every assignment of three treatment labels among six units is possible:

$$
\binom63=20
$$

assignments.

Enumerate the 20 assignments and calculate the difference in means for each.

The exact two-sided p-value is the fraction whose absolute difference is at least 5.

The logic does not assume normality. It is calibrated directly by the assignment design.
  $mat_deep_v2_randomisation_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: assignment, balance and randomisation inference',
  $mat_deep_v2_randomisation_1200$
## R

```r
set.seed(100)

N <- 40
Z <- sample(c(rep(1,20),rep(0,20)))

# Reproducible allocation
table(Z)
```

Randomisation test:

```r
y <- c(...)  # observed outcomes
obs <- mean(y[Z==1]) - mean(y[Z==0])

B <- 20000

perm_stats <- replicate(B, {
  z_star <- sample(Z)
  mean(y[z_star==1]) - mean(y[z_star==0])
})

p <- (1 + sum(abs(perm_stats) >= abs(obs))) / (B + 1)
p
```

## Python

```python
import numpy as np

rng=np.random.default_rng(100)

Z=np.array([1]*20+[0]*20)
rng.shuffle(Z)

obs=y[Z==1].mean()-y[Z==0].mean()

B=20000
stats=[]

for _ in range(B):
    z_star=rng.permutation(Z)
    stats.append(
        y[z_star==1].mean()-y[z_star==0].mean()
    )

p=(1+np.sum(np.abs(stats)>=abs(obs)))/(B+1)
```

The permutation scheme must reproduce the actual assignment mechanism. Stratified randomisation requires permutations within strata, not across the entire sample.
  $mat_deep_v2_randomisation_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Advanced randomisation problems with solutions',
  $mat_deep_v2_randomisation_1300$
### 1. Why is difference in means unbiased under complete randomisation?

Because each unit has equal treatment-assignment probability and the treated/control sample means are unbiased finite-population means of the corresponding potential outcomes.

### 2. What is the difference between Fisher's sharp null and zero average treatment effect?

The sharp null sets every individual treatment effect to zero. Zero average effect allows positive and negative individual effects to cancel.

### 3. Does randomisation guarantee baseline balance?

No. It gives a known distribution of imbalance and prevents systematic assignment. A realized sample can still be imbalanced by chance.

### 4. Why is allocation concealment important?

Knowledge of upcoming assignments can alter enrollment and reintroduce selection bias despite a random sequence.

### 5. Why must cluster trials use cluster-aware inference?

Treatment is randomized at cluster level and outcomes within clusters are dependent, so individual rows are not independent experimental units.
  $mat_deep_v2_randomisation_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_randomisation_1400$
## Randomisation is the source of causal identification in a randomized experiment

The fundamental strength of a randomized experiment is not that the treatment groups happen to look similar after assignment.

It is that treatment assignment was generated independently of potential outcomes according to a known probability law.

This breaks systematic confounding by design.

## Chance imbalance is allowed

A realized randomized trial can have imbalanced age, sex or baseline severity.

Randomisation does not promise identical groups.

It tells us the probability distribution of imbalance and ensures that, across the randomisation distribution, treatment assignment is unrelated to fixed pre-treatment potential outcomes.

## Design-based versus model-based inference

Design-based inference treats potential outcomes as fixed and assignment as random.

Model-based inference treats outcomes as random according to a statistical model.

Both approaches can be useful. The design-based view is especially important because it shows that causal inference from randomization does not require Gaussian outcomes or a correct regression model.

## Sharp versus average nulls

Fisher's sharp null specifies every individual treatment effect is zero.

Neyman's average-effect framework permits heterogeneous individual effects and targets an average.

These are different hypotheses and support different inferential procedures.

## Modern extensions

Real experiments introduce complexities:

- stratified allocation;
- permuted blocks;
- unequal randomisation;
- cluster assignment;
- interference;
- noncompliance;
- attrition;
- treatment switching.

Randomisation remains central, but the estimand and variance method must reflect the actual design and post-randomisation events.

## Analysis principle

Never analyze a randomized experiment as if treatment had been assigned by simple iid sampling when the design used blocking, clusters or unequal probabilities.

The assignment mechanism is part of the statistical model.
  $mat_deep_v2_randomisation_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and research extensions',
  $mat_deep_v2_randomisation_1500$
Recommended advanced reading includes texts on linear models, experimental design and causal inference, for example Montgomery's *Design and Analysis of Experiments*, Cox and Reid's *The Theory of the Design of Experiments*, Imbens and Rubin's *Causal Inference*, and linear-model treatments such as Davison's *Statistical Models*. MAT material is an independent synthesis.
  $mat_deep_v2_randomisation_1500$,
  1500,
  'draft',
  'research',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='randomisation';


-- ===== blocking =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Blocking as design-stage removal of nuisance variation',
  $mat_deep_v2_blocking_100$
Blocking partitions experimental units into relatively homogeneous groups using information known before treatment assignment.

Treatments are randomized **within** blocks.

The purpose is not primarily to balance every variable. It is to remove predictable outcome variation from the treatment-comparison error.

![Blocking](/academic/anova-experimental-design/blocking.svg)

If blocks explain large outcome differences, treatment contrasts can become substantially more precise.
  $mat_deep_v2_blocking_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Randomized complete block model',
  $mat_deep_v2_blocking_200$
For treatment $i$ in block $j$,

$$
Y_{ij}
=
\mu+\tau_i+\beta_j+\varepsilon_{ij}.
$$

The additive model contains:

- overall mean $\mu$;
- treatment effect $\tau_i$;
- block effect $\beta_j$;
- residual $\varepsilon_{ij}$.

In a randomized complete block design, every block contains every treatment exactly once or the same specified number of times.

The key additive assumption is that treatment contrasts do not vary across blocks.
  $mat_deep_v2_blocking_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Blocked sum-of-squares decomposition and degrees of freedom',
  $mat_deep_v2_blocking_300$
For $t$ treatments and $b$ blocks with one observation per treatment-block cell,

$$
N=tb.
$$

Total degrees of freedom are

$$
tb-1.
$$

Treatment degrees of freedom:

$$
t-1.
$$

Block degrees of freedom:

$$
b-1.
$$

Residual degrees of freedom:

$$
(t-1)(b-1).
$$

Under the additive model,

$$
SS_T
=
SS_{\text{treatment}}
+
SS_{\text{block}}
+
SS_E.
$$

The design removes systematic block variation from the residual denominator, potentially increasing the treatment F statistic without changing the treatment contrast itself.
  $mat_deep_v2_blocking_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Why effective blocking can improve precision',
  $mat_deep_v2_blocking_400$
Consider two treatments A and B within matched blocks.

Let

$$
D_j=Y_{Aj}-Y_{Bj}.
$$

Suppose outcomes within the same block are positively correlated with variance $\sigma^2$ and correlation $\rho$.

Then

$$
\operatorname{Var}(D_j)
=
\operatorname{Var}(Y_{Aj})
+
\operatorname{Var}(Y_{Bj})
-
2\operatorname{Cov}(Y_{Aj},Y_{Bj}).
$$

Thus

$$
\operatorname{Var}(D_j)
=
2\sigma^2(1-\rho).
$$

When within-block correlation is strongly positive, variance of the paired contrast is much smaller than the variance

$$
2\sigma^2
$$

that would arise from independent units.

This is the mathematical reason matched and blocked designs gain efficiency when the matching variable is prognostic.
  $mat_deep_v2_blocking_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Matched-pair design as a special block design',
  $mat_deep_v2_blocking_500$
With two treatments, blocks of size two yield matched pairs.

One member receives treatment, the other control.

Analysis can be performed using paired differences

$$
D_j=Y_{Tj}-Y_{Cj}.
$$

The average treatment contrast is

$$
\bar D.
$$

![Matched pairs](/academic/anova-experimental-design/matched-pairs.svg)

Pairing removes shared block-level variation.

Poor matching can fail to improve precision, and matching on post-treatment variables would be invalid.
  $mat_deep_v2_blocking_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Blocking as fixed-effects regression',
  $mat_deep_v2_blocking_600$
Add block indicators to a linear model:

$$
Y=X_T\tau+X_B\beta+\varepsilon.
$$

The treatment coefficient is identified from within-block treatment contrasts after projecting out block indicators.

This is another application of FWL.

The regression representation is useful for:

- unequal block sizes;
- covariate adjustment;
- robust covariance;
- interactions;
- missing cells where classical balanced formulas no longer apply cleanly.

The design remains primary: analysis should respect how treatment was randomized within blocks.
  $mat_deep_v2_blocking_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Treatment-by-block interaction and nonadditivity',
  $mat_deep_v2_blocking_700$
The additive model assumes

$$
\tau_i
$$

is the same in every block.

If treatment effects vary by block,

$$
Y_{ij}
=
\mu+\tau_i+\beta_j+(\tau\beta)_{ij}+\varepsilon_{ij}.
$$

With only one observation per treatment-block cell, interaction and residual error cannot be separately estimated from classical ANOVA.

This is a design limitation.

If treatment heterogeneity across blocks is scientifically plausible, replication within cells or a hierarchical model may be necessary.
  $mat_deep_v2_blocking_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Incomplete block designs and balance',
  $mat_deep_v2_blocking_800$
Sometimes a block cannot accommodate all treatments.

An incomplete block design assigns subsets of treatments to each block.

A balanced incomplete block design has parameters satisfying regularity such as:

- each treatment appears in the same number of blocks;
- each pair of treatments appears together equally often.

These balance conditions make treatment contrasts equally or predictably precise.

The incidence matrix of treatments by blocks becomes central to information calculations.

Incomplete-block theory illustrates a general principle: design determines which contrasts are estimable and with what precision.
  $mat_deep_v2_blocking_800$,
  800,
  'draft',
  'research',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Latin squares and two nuisance blocking factors',
  $mat_deep_v2_blocking_900$
A Latin square of order $t$ arranges $t$ treatments in a $t\times t$ grid so each treatment appears exactly once in every row and every column.

Rows and columns represent two nuisance blocking factors.

The additive model is

$$
Y_{ijk}
=
\mu+\tau_i+\rho_j+\gamma_k+\varepsilon_{ijk}.
$$

The design controls both row and column variation without requiring full replication of every treatment-row-column combination.

Its efficiency depends on the absence or negligibility of relevant interactions among treatment and blocking factors.
  $mat_deep_v2_blocking_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Fixed versus random block effects',
  $mat_deep_v2_blocking_1000$
A block factor can be treated as fixed when interest is limited to controlling the particular observed blocks.

A random-block model writes

$$
b_j\sim N(0,\sigma_b^2)
$$

and interprets blocks as sampled from a broader population.

Then

$$
Y_{ij}
=
\mu+\tau_i+b_j+\varepsilon_{ij}
$$

is a mixed model.

The treatment estimand may remain similar, but variance-component estimation and generalisation change.

Choice between fixed and random representations should follow the sampling and inferential target rather than software convenience.
  $mat_deep_v2_blocking_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'When blocking can reduce rather than improve efficiency',
  $mat_deep_v2_blocking_1100$
Blocking is not automatically beneficial.

If the block variable is unrelated to outcome, removing block degrees of freedom may provide little variance reduction.

Overly small or fragmented blocks can create logistical problems.

If treatment assignment becomes predictable within small fixed blocks, allocation concealment can be weakened.

Blocking on a post-treatment variable is invalid because treatment can affect block membership.

Therefore useful blocking variables should be:

- pre-treatment;
- strongly prognostic;
- operationally available;
- compatible with concealed randomisation;
- not so numerous that the design becomes sparse.
  $mat_deep_v2_blocking_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Worked matched-pair efficiency calculation',
  $mat_deep_v2_blocking_1200$
Suppose outcome variance is

$$
\sigma^2=100
$$

for each treatment response.

### Independent design

For one treated and one control subject,

$$
\operatorname{Var}(Y_T-Y_C)
=
100+100
=
200.
$$

### Matched design

Suppose matched responses have correlation

$$
\rho=0.75.
$$

Then

$$
\operatorname{Var}(D)
=
100+100-2(0.75)(100)
=
50.
$$

The paired contrast has only one quarter of the variance.

Its standard deviation is therefore half as large.

This dramatic gain occurs because the matching variable creates highly correlated potential outcomes within pairs.

If $\rho$ were near zero, the efficiency gain would disappear.
  $mat_deep_v2_blocking_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: complete blocks and matched pairs',
  $mat_deep_v2_blocking_1300$
## R

Randomized complete blocks:

```r
fit <- lm(
  outcome ~ treatment + block,
  data=dat
)

anova(fit)
summary(fit)
```

Matched pairs:

```r
with(dat_pairs,
     t.test(treatment, control, paired=TRUE))
```

Mixed block model:

```r
library(lme4)

fit_mixed <- lmer(
  outcome ~ treatment + (1|block),
  data=dat
)
```

## Python

```python
import statsmodels.formula.api as smf

fit = smf.ols(
    "outcome ~ C(treatment) + C(block)",
    data=df
).fit()

print(fit.summary())
```

For matched differences:

```python
from scipy.stats import ttest_rel

ttest_rel(
    df["treatment"],
    df["control"]
)
```

The paired analysis and fixed-block regression encode the same within-pair treatment contrast in the two-treatment complete-pair setting.
  $mat_deep_v2_blocking_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Advanced blocking problems with solutions',
  $mat_deep_v2_blocking_1400$
### 1. Why does blocking help when blocks are prognostic?

Because it removes between-block variation from the residual error used to estimate treatment uncertainty.

### 2. How is a matched pair related to blocking?

It is a block containing two comparable units and two treatments, one assigned to each unit.

### 3. What assumption is needed for the simple additive block model?

Treatment contrasts are constant across blocks; there is no treatment-by-block interaction requiring explicit modelling.

### 4. Why can too many weak blocks be inefficient?

They consume design/analysis degrees of freedom and complicate allocation without materially reducing residual variance.

### 5. When should block effects be random?

When observed blocks are plausibly sampled from a broader population and inference concerns variation across that population, subject to the mixed-model assumptions.
  $mat_deep_v2_blocking_1400$,
  1400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_blocking_1500$
## Blocking is a design intervention on variance

Blocking does not primarily “control bias.” Randomisation already protects the treatment comparison from systematic assignment bias.

Blocking aims to improve precision by removing predictable heterogeneity before comparing treatments.

## The ideal blocking variable

A useful blocking variable is:

- known before treatment;
- strongly predictive of outcome;
- operationally available;
- not affected by treatment;
- capable of forming reasonably sized blocks.

If the variable is unrelated to outcome, blocking provides little benefit.

## Geometry

In regression terms, block indicators span a nuisance subspace.

Projecting them out removes between-block variation.

Treatment effects are then estimated from variation orthogonal to that block structure.

This is the FWL theorem in experimental-design form.

## Matched pairs

Matching is the smallest complete block design for two treatments.

When pair members are strongly positively correlated in potential outcomes, differencing can dramatically reduce variance.

## Incomplete designs

When blocks cannot contain every treatment, design becomes a graph/information problem.

Which treatments appear together determines which contrasts are well estimated.

Balanced incomplete block designs create symmetry in pairwise information.

## Interaction warning

If treatment effects differ across blocks, the simple additive model may conceal heterogeneity.

Replication or hierarchical modelling may be needed.

Blocking therefore increases precision only under a design and model compatible with the scientific structure.
  $mat_deep_v2_blocking_1500$,
  1500,
  'draft',
  'masters',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and research extensions',
  $mat_deep_v2_blocking_1600$
Recommended advanced reading includes texts on linear models, experimental design and causal inference, for example Montgomery's *Design and Analysis of Experiments*, Cox and Reid's *The Theory of the Design of Experiments*, Imbens and Rubin's *Causal Inference*, and linear-model treatments such as Davison's *Statistical Models*. MAT material is an independent synthesis.
  $mat_deep_v2_blocking_1600$,
  1600,
  'draft',
  'research',
  5,
  2,
  'Full experimental-design chapter with variance decomposition, design-based proofs, computation and mastery.',
  'Undergraduate through research-level experimental design learners.',
  'Probability, hypothesis testing, linear models and matrix algebra as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — ANOVA & Experimental Design. University-level independent MAT material with mathematical derivations, design-based inference, computation and research extensions; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='blocking';

commit;
