begin;

-- ================================================================
-- MAT DEEP CONTENT V2 — NONPARAMETRIC METHODS
-- Full draft replacement for the listed concepts.
-- Non-draft content is preserved.
-- ================================================================

delete from public.academic_content_blocks
where lifecycle_status='draft'
  and concept_id in (
    select id from public.academic_concepts
    where slug in (
      'mann-whitney-u', 'wilcoxon-signed-rank'
    )
  );

delete from public.academic_learning_objectives
where concept_id in (
  select id from public.academic_concepts
  where slug in (
    'mann-whitney-u', 'wilcoxon-signed-rank'
  )
);

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define Mann–Whitney U, Wilcoxon rank-sum and their equivalence.',
  'understand',
  10
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive U as a cross-group pair-count statistic.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove E(U)=n1*n2/2 under exchangeability.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive Var(U)=n1*n2*(n1+n2+1)/12 without ties.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compute exact U, rank sums, tie corrections and continuity-corrected normal approximations.',
  'apply',
  50
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret U/(n1*n2) as a probabilistic index and connect it to ROC AUC.',
  'analyse',
  60
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish equality of distributions, stochastic ordering and location-shift interpretations.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Estimate rank-biserial effects and Hodges–Lehmann shifts.',
  'apply',
  80
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect Mann–Whitney to permutation tests and U-statistics.',
  'analyse',
  90
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain asymptotic relative efficiency and robustness under heavy tails.',
  'analyse',
  100
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Handle unequal shapes, heteroskedasticity, ties, discreteness and clustering.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Implement exact/asymptotic analyses in R and Python and verify them manually.',
  'apply',
  120
from public.academic_concepts c
where c.slug='mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define the signed-rank statistic for paired differences.',
  'understand',
  10
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the null sign-flip distribution under symmetry.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the null expectation and variance of W+.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compute signed ranks manually with zeros and ties.',
  'apply',
  40
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use exact and asymptotic inference with appropriate corrections.',
  'apply',
  50
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish the signed-rank test from the sign test and paired t test.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret the test under symmetric location-shift models and pseudo-median targets.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Construct Hodges–Lehmann estimates using Walsh averages.',
  'apply',
  80
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect signed-rank statistics to permutation/sign-flip theory and asymptotic efficiency.',
  'analyse',
  90
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Assess skewness, discreteness, many zeros and dependence.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Implement R/Python analyses and verify calculations from first principles.',
  'apply',
  110
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;


-- ===== mann-whitney-u =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Mann–Whitney U and Wilcoxon rank-sum: two views of the same statistic',
  $mat_deep_v2_mann_whitney_u_100$
Let independent samples be

$$
X_1,\ldots,X_{n_1}
$$

and

$$
Y_1,\ldots,Y_{n_2}.
$$

Pool all observations and assign ranks.

Let $R_X$ be the sum of ranks in the $X$ group.

Then

$$
U_X
=
R_X-\frac{n_1(n_1+1)}2.
$$

Similarly,

$$
U_Y
=
R_Y-\frac{n_2(n_2+1)}2.
$$

Because pooled ranks sum to

$$
\frac{N(N+1)}2,
\qquad
N=n_1+n_2,
$$

one can show

$$
U_X+U_Y=n_1n_2.
$$

The Wilcoxon rank-sum statistic and Mann–Whitney U therefore contain the same information.

![Ranks and ties](/academic/nonparametric-methods/ranks-and-ties.svg)
  $mat_deep_v2_mann_whitney_u_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Pair-count representation and proof that Ux + Uy = n1*n2',
  $mat_deep_v2_mann_whitney_u_200$
Define

$$
I_{ij}
=
\begin{cases}
1,&X_i>Y_j,\\
1/2,&X_i=Y_j,\\
0,&X_i<Y_j.
\end{cases}
$$

Then a normalized pair-count version of U is built from

$$
U_X=\sum_{i=1}^{n_1}\sum_{j=1}^{n_2}I_{ij}
$$

under the chosen orientation.

Every cross-group pair contributes exactly one total unit when the complementary orientation is added:

- if $X_i>Y_j$, it contributes 1 to $U_X$ and 0 to $U_Y$;
- if $X_i<Y_j$, it contributes 0 and 1;
- if tied, it contributes 1/2 and 1/2.

There are $n_1n_2$ cross-group pairs. Therefore

$$
U_X+U_Y=n_1n_2.
$$

This representation is more informative than the rank-sum formula because it immediately gives an effect interpretation.
  $mat_deep_v2_mann_whitney_u_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'interpretation',
  'Probabilistic index and connection to ROC AUC',
  $mat_deep_v2_mann_whitney_u_300$
Divide U by the number of cross-group pairs:

$$
\hat\theta
=
\frac{U_X}{n_1n_2}.
$$

With half credit for ties, this estimates

$$
\theta
=
P(X>Y)+\frac12P(X=Y).
$$

This is the **probabilistic index**.

If $\theta=0.5$, neither group tends to dominate.

If $\theta=0.70$, an $X$ observation exceeds a $Y$ observation about 70% of the time under random cross-group pairing, with ties split equally.

When $X$ represents scores for cases and $Y$ scores for controls, the same probability is the area under the ROC curve.

Thus Mann–Whitney U, the common-language effect size and AUC share the same pairwise-ordering geometry.
  $mat_deep_v2_mann_whitney_u_300$,
  300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Null expectation of U under exchangeability',
  $mat_deep_v2_mann_whitney_u_400$
Under a continuous null where $X$ and $Y$ have the same distribution,

$$
P(X_i>Y_j)=P(Y_j>X_i)=\frac12.
$$

Therefore

$$
E(I_{ij})=\frac12.
$$

By linearity of expectation,

$$
E(U_X)
=
\sum_{i=1}^{n_1}\sum_{j=1}^{n_2}E(I_{ij})
=
n_1n_2\frac12.
$$

Hence

$$
E(U)=\frac{n_1n_2}{2}.
$$

No independence among all pair indicators is required for this expectation proof. Dependence matters when deriving the variance.
  $mat_deep_v2_mann_whitney_u_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Variance of U under the continuous exchangeable null',
  $mat_deep_v2_mann_whitney_u_500$
Without ties,

$$
U=\sum_{i,j}I(X_i>Y_j).
$$

Each indicator has variance

$$
\frac14.
$$

Indicators sharing neither $X_i$ nor $Y_j$ are independent.

Indicators sharing an observation are dependent.

A covariance calculation over the shared-index pairs yields

$$
\operatorname{Var}(U)
=
\frac{n_1n_2(n_1+n_2+1)}{12}.
$$

This formula can also be obtained from the random allocation of pooled ranks under the null.

For large samples,

$$
Z
=
\frac{
U-n_1n_2/2
}{
\sqrt{
n_1n_2(n_1+n_2+1)/12
}
}
$$

is approximately standard normal.

![Null approximation](/academic/nonparametric-methods/mann-whitney-null.svg)
  $mat_deep_v2_mann_whitney_u_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Tie correction and continuity correction',
  $mat_deep_v2_mann_whitney_u_600$
Ties reduce the variability of rank sums.

Suppose tie groups in the pooled sample have sizes

$$
t_1,\ldots,t_g.
$$

A common corrected variance for the rank-sum/U statistic involves

$$
\sum_\ell(t_\ell^3-t_\ell).
$$

The exact expression used by software depends on parameterization, but the principle is that tied ranks remove possible orderings and therefore reduce the null variance.

### Continuity correction

U is discrete while the normal reference distribution is continuous.

A continuity correction shifts the numerator by approximately $0.5$ toward the null mean before standardizing.

In large samples this has little impact; in moderate samples it can improve approximation.

One should report whether exact, asymptotic and continuity-corrected methods were used when results are sensitive.
  $mat_deep_v2_mann_whitney_u_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'Why Mann–Whitney is not simply a test of medians',
  $mat_deep_v2_mann_whitney_u_700$
Suppose two distributions have the same median but very different spreads.

Group A is tightly concentrated around zero.

Group B is symmetric around zero but much more dispersed.

The medians are equal.

Yet the pairwise ordering distribution can differ from what would arise under identical distributions, and a rank test can respond to shape/spread differences.

A “test of medians” interpretation is justified only under stronger structure, such as a common-shape location-shift model.

Under that model,

$$
F_Y(y)=F_X(y-\Delta),
$$

and the test can be interpreted as evidence about the location shift $\Delta$.

Without common shape, the safest interpretation concerns distributions or stochastic ordering rather than medians alone.
  $mat_deep_v2_mann_whitney_u_700$,
  700,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Mann–Whitney as a U-statistic and asymptotic normality',
  $mat_deep_v2_mann_whitney_u_800$
The probabilistic-index estimator is a two-sample U-statistic with kernel

$$
h(x,y)
=
I(x>y)+\frac12I(x=y).
$$

U-statistic theory provides a route to asymptotic normality through projection onto observation-level influence components.

The estimator can be written conceptually as

$$
\hat\theta-\theta
=
\frac1{n_1}\sum_i\phi_X(X_i)
+
\frac1{n_2}\sum_j\phi_Y(Y_j)
+
o_p(n^{-1/2}),
$$

where the influence functions describe how each observation changes the pairwise ordering probability.

This representation explains why asymptotic variance depends on more than a binomial model for independent pairs: the same observation participates in many pairs, creating dependence.

It also connects rank tests to modern semiparametric inference.
  $mat_deep_v2_mann_whitney_u_800$,
  800,
  'draft',
  'research',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Pitman asymptotic relative efficiency',
  $mat_deep_v2_mann_whitney_u_900$
A classic question is how much efficiency is lost by ranking.

Under a normal location-shift model, the asymptotic relative efficiency of the Wilcoxon rank-sum/Mann–Whitney procedure relative to the two-sample t test is

$$
\frac{3}{\pi}
\approx0.955.
$$

Interpretation: asymptotically, the rank test needs only about 4.7% more observations than the t test to achieve comparable local power under ideal normal conditions.

Under heavier-tailed distributions, the rank test can be more efficient than the t test.

This result explains why rank procedures are not merely “fallback tests for bad data.” They can provide strong efficiency while limiting sensitivity to magnitude extremes.
  $mat_deep_v2_mann_whitney_u_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Hodges–Lehmann shift estimation and rank-biserial effects',
  $mat_deep_v2_mann_whitney_u_1000$
Testing alone is incomplete.

Under a two-sample location-shift model, form all pairwise differences

$$
X_i-Y_j.
$$

The median of these differences is the Hodges–Lehmann estimate of the location shift.

It provides an effect estimate naturally linked to rank inference.

Another effect summary is rank-biserial correlation, which rescales pairwise superiority:

$$
r_{rb}
=
2\hat\theta-1
$$

under a common orientation.

If $\hat\theta=0.70$,

$$
r_{rb}=0.40.
$$

Effect estimates make the analysis scientifically interpretable rather than reducing it to “significant/non-significant.”
  $mat_deep_v2_mann_whitney_u_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Unequal shapes, discreteness, clustering and missingness',
  $mat_deep_v2_mann_whitney_u_1100$
Rank methods are not assumption-free.

### Unequal shapes

A significant test can reflect spread or shape differences rather than a simple location shift.

### Many ties

Discrete outcomes can produce large tie groups. Exact continuous-distribution formulas no longer apply directly.

### Clustering

If observations are repeated within subjects or nested in clusters, ordinary independent-sample rank tests understate dependence.

### Informative missingness

Ranking observed values does not repair selection bias when missingness depends on unobserved outcomes.

### Unequal variances

Mann–Whitney can remain a valid test of identical distributions under exchangeability, but interpreting it as a location test becomes difficult when spreads differ.
  $mat_deep_v2_mann_whitney_u_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Complete Mann–Whitney calculation by hand',
  $mat_deep_v2_mann_whitney_u_1200$
Suppose

$$
X=(4,7,9)
$$

and

$$
Y=(1,5,6,8).
$$

Pool and rank:

| Value | Group | Rank |
|---:|:---:|---:|
|1|Y|1|
|4|X|2|
|5|Y|3|
|6|Y|4|
|7|X|5|
|8|Y|6|
|9|X|7|

The X rank sum is

$$
R_X=2+5+7=14.
$$

Therefore

$$
U_X
=
14-\frac{3(4)}2
=
8.
$$

Since

$$
n_1n_2=12,
$$

$$
U_Y=4.
$$

The estimated superiority probability under the X>Y orientation is

$$
8/12=0.667.
$$

So a randomly chosen X observation exceeds a randomly chosen Y observation about two thirds of the time in this sample.

For a small sample, use the exact permutation distribution rather than relying automatically on the normal approximation.
  $mat_deep_v2_mann_whitney_u_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: exact/asymptotic U, effect sizes and manual verification',
  $mat_deep_v2_mann_whitney_u_1300$
## R

```r
x <- c(4,7,9)
y <- c(1,5,6,8)

wilcox.test(
  x, y,
  paired=FALSE,
  exact=TRUE
)
```

Manual U:

```r
pooled <- c(x,y)
ranks <- rank(pooled)

Rx <- sum(ranks[seq_along(x)])

Ux <- Rx - length(x)*(length(x)+1)/2
Ux
```

For an effect estimate:

```r
theta_hat <- Ux/(length(x)*length(y))
rank_biserial <- 2*theta_hat - 1
```

## Python

```python
import numpy as np
from scipy.stats import mannwhitneyu, rankdata

x=np.array([4,7,9])
y=np.array([1,5,6,8])

res=mannwhitneyu(
    x,y,
    alternative="two-sided",
    method="exact"
)

print(res)

r=rankdata(np.r_[x,y])
Rx=r[:len(x)].sum()

Ux=Rx-len(x)*(len(x)+1)/2
theta=Ux/(len(x)*len(y))

print(Ux,theta,2*theta-1)
```

Check software orientation carefully: some implementations report the U statistic associated with the first sample, while teaching texts may report the smaller of $U_X,U_Y$ for a two-sided test.
  $mat_deep_v2_mann_whitney_u_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_mann_whitney_u_1400$
## What Mann–Whitney actually tests

The Mann–Whitney procedure is best understood through cross-group ordering.

Take one observation from group X and one from group Y.

Ask which is larger.

Repeat conceptually over every possible cross-group pair.

The U statistic aggregates those pairwise comparisons.

This directly yields the probabilistic-index interpretation

$$
P(X>Y)+\frac12P(X=Y).
$$

That interpretation is more fundamental than the phrase “test of medians.”

## Why ranks help

Ranks remove metric information.

An observation that is 100 units above the next largest value receives only the largest rank; being another 1,000 units larger does not change its contribution.

This limits sensitivity to magnitude outliers.

The price is that exact metric information is discarded.

## Exactness versus robustness

These are different properties.

Exact null calibration comes from exchangeability/permutation arguments.

Robustness comes from using ranks rather than raw magnitudes.

A rank statistic can be robust but incorrectly calibrated if dependence or clustering violates the permutation structure.

## Location-shift interpretation

If the two distributions have the same shape and differ only by a shift, Mann–Whitney becomes interpretable as a location comparison.

Then Hodges–Lehmann estimation provides a natural shift estimate.

Without that common-shape structure, a significant result may reflect spread, skewness or other distributional differences.

## Advanced view

The normalized U statistic is a U-statistic estimator of a pairwise probability.

Its asymptotic behaviour follows from influence-function/Hájek-projection ideas.

This connects classical rank methods to modern semiparametric statistics.

## Reporting

A strong analysis should include:

- U or rank-sum statistic;
- exact/asymptotic method;
- p-value;
- probabilistic-index or rank-biserial effect;
- Hodges–Lehmann shift where appropriate;
- distribution plots;
- discussion of ties and shape differences.
  $mat_deep_v2_mann_whitney_u_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Advanced Mann–Whitney problem set with solutions',
  $mat_deep_v2_mann_whitney_u_1500$
### 1. Prove the null expectation.

Under identical continuous distributions, each cross-group pair is equally likely to have $X>Y$ or $Y>X$, so each indicator has expectation 1/2. Summing over $n_1n_2$ pairs gives $n_1n_2/2$.

### 2. Interpret U/(n1*n2)=0.75.

A randomly selected observation from the oriented first group exceeds one from the second about 75% of the time, with the chosen tie convention.

### 3. Why are pair indicators not independent?

The same observation participates in many cross-group pairs, so indicators sharing that observation are correlated.

### 4. Why can equal medians still yield a significant U test?

Because U responds to the full ordering distribution; differences in spread or shape can alter pairwise superiority even if medians coincide.

### 5. Why is the rank-sum test robust to a magnitude outlier?

An extreme value can move only to an extreme rank. Its numerical magnitude beyond the largest ordinary value has no additional effect on ranks.
  $mat_deep_v2_mann_whitney_u_1500$,
  1500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and research extensions',
  $mat_deep_v2_mann_whitney_u_1600$
Advanced sources include Hollander, Wolfe and Chicken's *Nonparametric Statistical Methods*, Lehmann's *Nonparametrics: Statistical Methods Based on Ranks*, and modern treatments of U-statistics and semiparametric inference. Study the exact combinatorial distribution, Hájek projections, probabilistic-index models and clustered rank methods for deeper research work.
  $mat_deep_v2_mann_whitney_u_1600$,
  1600,
  'draft',
  'research',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='mann-whitney-u';


-- ===== wilcoxon-signed-rank =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Wilcoxon signed-rank statistic from paired differences',
  $mat_deep_v2_wilcoxon_signed_rank_100$
For paired measurements define

$$
D_i=Y_{i2}-Y_{i1}.
$$

Remove zero differences under the standard Wilcoxon convention.

Rank absolute differences

$$
|D_i|
$$

from smallest to largest, assigning midranks to ties.

Restore each difference's sign.

Let

$$
W_+
$$

be the sum of ranks attached to positive differences and

$$
W_-
$$

the sum attached to negative differences.

Because all nonzero ranks sum to

$$
\frac{m(m+1)}2,
$$

$$
W_++W_-=\frac{m(m+1)}2.
$$

![Signed ranks](/academic/nonparametric-methods/signed-ranks.svg)
  $mat_deep_v2_wilcoxon_signed_rank_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'assumption',
  'What null hypothesis does the signed-rank test actually use?',
  $mat_deep_v2_wilcoxon_signed_rank_200$
The usual signed-rank location interpretation assumes the paired differences are independent and drawn from a distribution symmetric around a central location.

Under a null location of zero, symmetry implies that conditional on the absolute differences, positive and negative signs are equally likely.

This is stronger than the assumption used by the sign test.

The sign test requires only that the probability of a positive difference be one half under its median-type null.

Signed-rank gains power by using magnitude ordering, but that extra information is justified by stronger symmetry structure.
  $mat_deep_v2_wilcoxon_signed_rank_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Sign-flip representation of the exact null distribution',
  $mat_deep_v2_wilcoxon_signed_rank_300$
Condition on the observed absolute differences and their ranks

$$
1,\ldots,m
$$

in the no-tie case.

Under symmetry around zero, each difference sign is equally likely to be positive or negative.

Therefore there are

$$
2^m
$$

equally likely sign configurations.

For any configuration,

$$
W_+
=
\sum_{i=1}^m R_iI(D_i>0).
$$

The exact null distribution is obtained by enumerating all subsets of ranks that receive positive signs.

![Sign-flip null](/academic/nonparametric-methods/sign-flip-null.svg)

This is why the signed-rank test is naturally viewed as a sign-flip randomization procedure conditional on absolute ranks.
  $mat_deep_v2_wilcoxon_signed_rank_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Null expectation and variance of W+',
  $mat_deep_v2_wilcoxon_signed_rank_400$
Under the sign-flip null,

$$
I(D_i>0)
$$

is Bernoulli with probability $1/2$ conditional on the absolute ranks.

Therefore

$$
E(W_+)
=
\sum_iR_i\frac12
=
\frac12\frac{m(m+1)}2
=
\frac{m(m+1)}4.
$$

Without ties, signs are independent, so

$$
\operatorname{Var}(W_+)
=
\sum_iR_i^2\frac14.
$$

Using

$$
\sum_{i=1}^m i^2
=
\frac{m(m+1)(2m+1)}6,
$$

we obtain

$$
\operatorname{Var}(W_+)
=
\frac{m(m+1)(2m+1)}{24}.
$$

This supports the large-sample normal approximation.
  $mat_deep_v2_wilcoxon_signed_rank_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Zeros, ties and variance corrections',
  $mat_deep_v2_wilcoxon_signed_rank_500$
Zero differences contain no sign information.

The standard Wilcoxon convention removes them before ranking and reduces the effective sample size to the number $m$ of nonzero differences.

Other conventions, such as Pratt handling, treat zeros differently; software options must therefore be documented.

Ties in absolute difference create midranks and reduce the null variance relative to the no-tie formula.

For discrete outcomes, many ties and zeros can be common, so the effective information may be far smaller than the nominal pair count.
  $mat_deep_v2_wilcoxon_signed_rank_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'explanation',
  'Signed-rank versus sign test versus paired t test',
  $mat_deep_v2_wilcoxon_signed_rank_600$
### Paired t test

Uses raw differences and targets their mean under a model supporting mean-based inference.

### Sign test

Uses only the sign of each difference. It is highly robust but discards magnitude information.

### Signed-rank

Uses sign plus rank of absolute magnitude.

Under symmetric location-shift models, it can be much more efficient than the sign test while remaining less sensitive to extreme magnitudes than the t test.

The choice should follow the target, symmetry structure, scale and robustness needs—not an automatic “normal/non-normal” decision tree.
  $mat_deep_v2_wilcoxon_signed_rank_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Hodges–Lehmann estimator and Walsh averages',
  $mat_deep_v2_wilcoxon_signed_rank_700$
For one-sample or paired signed-rank analysis, form Walsh averages

$$
W_{ij}
=
\frac{D_i+D_j}{2},
\qquad
i\le j.
$$

The median of these Walsh averages is the Hodges–Lehmann estimate of the location shift or pseudo-median under the signed-rank framework.

This estimator is naturally linked to inversion of signed-rank tests.

It provides a robust effect estimate and can be accompanied by a confidence interval derived from rank-order statistics.

Reporting the shift estimate is often more scientifically useful than reporting only a p-value.
  $mat_deep_v2_wilcoxon_signed_rank_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Asymptotic efficiency and robustness',
  $mat_deep_v2_wilcoxon_signed_rank_800$
Under normal paired differences, the asymptotic relative efficiency of Wilcoxon signed-rank relative to the paired t test is

$$
\frac{3}{\pi}
\approx0.955.
$$

Thus the rank method loses little efficiency under ideal Gaussian conditions.

Under heavier-tailed symmetric distributions it can outperform the paired t test because the influence of extreme magnitudes is limited by ranking.

This efficiency result depends on the model and local alternative. “Nonparametric” does not mean universally more robust or always less powerful.
  $mat_deep_v2_wilcoxon_signed_rank_800$,
  800,
  'draft',
  'research',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'Skewness breaks the simple location interpretation',
  $mat_deep_v2_wilcoxon_signed_rank_900$
Suppose the difference distribution is strongly right-skewed.

Even if its median is zero, positive observations may have systematically larger absolute magnitudes than negative observations.

Because signed-rank weights signs by magnitude ranks, the distribution of $W_+$ can shift away from its symmetric-null reference.

Thus a signed-rank rejection need not be interpretable as evidence that the median differs from zero when symmetry is badly violated.

The sign test better isolates a median-type hypothesis but may have lower power.

Alternatively, model the skewed differences directly or use a bootstrap interval for an explicitly defined estimand.
  $mat_deep_v2_wilcoxon_signed_rank_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Paired designs, crossover studies and dependence',
  $mat_deep_v2_wilcoxon_signed_rank_1000$
The signed-rank test requires independent **pairs**, not independent observations within each pair.

In a pre/post study, each person's two measurements are expected to be dependent; that is why differences are formed.

However, if participants themselves are clustered—for example students within classrooms—the paired differences may still be correlated across people.

Ordinary signed-rank inference then ignores cluster dependence.

Crossover studies introduce period, carryover and sequence effects that cannot be handled merely by ranking paired differences unless the design assumptions justify that simplification.
  $mat_deep_v2_wilcoxon_signed_rank_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Complete signed-rank calculation by hand',
  $mat_deep_v2_wilcoxon_signed_rank_1100$
Paired differences are

$$
D=(-4,-1,2,3,6).
$$

Absolute values and ranks are

| $D$ | $|D|$ | Rank | Signed rank |
|---:|---:|---:|---:|
|-4|4|4|-4|
|-1|1|1|-1|
|2|2|2|2|
|3|3|3|3|
|6|6|5|5|

Thus

$$
W_+=2+3+5=10,
$$

and

$$
W_-=4+1=5.
$$

The total rank sum is

$$
15,
$$

as expected.

Under a two-sided test, exact significance is determined by how unusual this positive/negative rank allocation is among all $2^5=32$ sign configurations under the symmetric sharp location null.
  $mat_deep_v2_wilcoxon_signed_rank_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: exact signed-rank analysis and manual verification',
  $mat_deep_v2_wilcoxon_signed_rank_1200$
## R

```r
before <- c(10,12,15,9,20)
after  <- c(6,11,17,12,26)

d <- after-before
d

wilcox.test(
  after,
  before,
  paired=TRUE,
  exact=TRUE,
  conf.int=TRUE
)
```

Manual ranks:

```r
nz <- d[d != 0]
r <- rank(abs(nz))

Wplus <- sum(r[nz > 0])
Wminus <- sum(r[nz < 0])

c(Wplus=Wplus, Wminus=Wminus)
```

## Python

```python
import numpy as np
from scipy.stats import wilcoxon, rankdata

before=np.array([10,12,15,9,20])
after=np.array([6,11,17,12,26])

d=after-before

print(
    wilcoxon(
        d,
        alternative="two-sided",
        zero_method="wilcox",
        method="auto"
    )
)

nz=d[d!=0]
r=rankdata(np.abs(nz))

print(r[nz>0].sum(), r[nz<0].sum())
```

Document how the software defines its reported statistic because packages may return $W_+$ or the smaller signed-rank sum depending on test configuration.
  $mat_deep_v2_wilcoxon_signed_rank_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Advanced signed-rank problem set with solutions',
  $mat_deep_v2_wilcoxon_signed_rank_1300$
### 1. Why does the null expectation equal m(m+1)/4?

The total rank sum is $m(m+1)/2$, and every rank has probability one half of receiving a positive sign under the symmetric null.

### 2. What information does signed-rank use that the sign test discards?

The relative magnitudes of absolute differences through ranks.

### 3. Why can many zeros reduce power?

Zeros contribute no sign direction under the standard convention and are removed, reducing effective sample size.

### 4. What is the main extra assumption for the usual signed-rank location interpretation?

Symmetry of the paired-difference distribution around the null location.

### 5. Why might a paired t test outperform signed-rank under a perfect Gaussian model?

The t test uses full metric information and is optimal within that model class, though signed-rank retains about 95.5% asymptotic efficiency.
  $mat_deep_v2_wilcoxon_signed_rank_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_wilcoxon_signed_rank_1400$
## Signed-rank is a paired symmetry procedure

The signed-rank test starts from paired differences.

It therefore removes stable pair-specific nuisance levels before inference.

The method then combines:

- sign: direction of change;
- rank of absolute difference: relative magnitude.

## Why symmetry matters

Under a symmetric zero-location null, positive and negative signs are equally likely for each absolute difference.

Conditional on the observed magnitudes, signs can be flipped.

This produces the exact null distribution.

If the difference distribution is strongly skewed, positive and negative observations can have different magnitude patterns even when a median-type center is zero.

Then the usual signed-rank location interpretation can fail.

## Comparison with alternatives

The sign test uses only directions and requires weaker assumptions.

The paired t test uses full numeric differences and targets the mean.

Signed-rank sits between them: it uses more information than signs but less metric information than t.

Its approximately 95.5% asymptotic efficiency under normality explains why it can remain competitive even when the t model is ideal.

## Estimation

Hodges–Lehmann estimation converts the rank procedure into an effect estimate.

Walsh averages encode pairwise information among differences.

A confidence interval obtained by inverting signed-rank tests provides an estimation counterpart to hypothesis testing.

## Reporting

Do not report only “Wilcoxon p=...”.

Report:

- direction and distribution of paired differences;
- effective nonzero sample size;
- handling of ties/zeros;
- signed-rank statistic and method;
- effect estimate;
- uncertainty;
- symmetry limitations.
  $mat_deep_v2_wilcoxon_signed_rank_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and research extensions',
  $mat_deep_v2_wilcoxon_signed_rank_1500$
Advanced study should include exact signed-rank distributions, Walsh-average confidence intervals, Hájek asymptotics, robust location theory and clustered/longitudinal rank methods. Standard references include Lehmann's rank-based inference texts and Hollander, Wolfe and Chicken's *Nonparametric Statistical Methods*.
  $mat_deep_v2_wilcoxon_signed_rank_1500$,
  1500,
  'draft',
  'research',
  5,
  2,
  'Exact and asymptotic rank-theory chapter with proofs, effect estimation, computation and mastery.',
  'Undergraduate through research-level nonparametric inference learners.',
  'Probability, hypothesis testing, ranks/order statistics and asymptotic concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Nonparametric Methods. Independent university-level MAT material covering exact rank theory, asymptotics, robustness, effect estimation and computation; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='wilcoxon-signed-rank';

commit;
