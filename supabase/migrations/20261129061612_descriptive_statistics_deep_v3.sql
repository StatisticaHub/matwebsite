begin;

-- MAT FOUNDATIONAL CORE V3 — DESCRIPTIVE STATISTICS
-- Safe policy: preserve every existing learning-objective row/ID.
-- Replace only lifecycle_status='draft' academic content for this domain.

do $preflight$
declare
  match_count integer;
begin
  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'arithmetic-mean' or name = 'Arithmetic Mean';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Arithmetic Mean (arithmetic-mean) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'median' or name = 'Median';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Median (median) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'variance' or name = 'Variance';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Variance (variance) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'standard-deviation' or name = 'Standard Deviation';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Standard Deviation (standard-deviation) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'interquartile-range' or name = 'Interquartile Range';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Interquartile Range (interquartile-range) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'skewness' or name = 'Skewness';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Skewness (skewness) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'outliers' or name = 'Outliers';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Outliers (outliers) resolved to % rows, expected exactly 1', match_count;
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
      (slug = 'arithmetic-mean' or name = 'Arithmetic Mean')
      or       (slug = 'median' or name = 'Median')
      or       (slug = 'variance' or name = 'Variance')
      or       (slug = 'standard-deviation' or name = 'Standard Deviation')
      or       (slug = 'interquartile-range' or name = 'Interquartile Range')
      or       (slug = 'skewness' or name = 'Skewness')
      or       (slug = 'outliers' or name = 'Outliers')
  );

-- Existing learning objectives are intentionally preserved.
-- Only selected early concepts receive additional v3 objectives.

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'Define population, finite-population and sample arithmetic means.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'Derive core algebraic properties of the mean, including zero-sum deviations and affine equivariance.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'Interpret the mean as the minimiser of squared-error loss.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'Compute weighted, grouped and combined means correctly.',
  'apply',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'Assess sensitivity of the mean to skewness, contamination and mixture structure.',
  'evaluate',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'Connect the mean to expectation, least squares, sampling theory and conditional expectation.',
  'analyse',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'Quantify uncertainty in a sample mean under iid and non-iid designs.',
  'apply',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'Choose between mean and robust alternatives based on the estimand and data-generating process.',
  'evaluate',
  80
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'Define sample and population medians using order and quantile concepts.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'Show that medians minimise absolute-error loss.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'Compute medians for odd, even, weighted and grouped samples.',
  'apply',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'Explain robustness of the median using contamination and breakdown concepts.',
  'evaluate',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'Derive large-sample uncertainty of sample quantiles under smooth density conditions.',
  'analyse',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'Compare mean and median as estimands under skewness, mixtures and transformations.',
  'evaluate',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'Connect the median to quantile regression and order-statistic theory.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'Construct and interpret bootstrap or asymptotic uncertainty for a median.',
  'apply',
  80
)
on conflict (concept_id, objective) do nothing;


-- ------------------------------------------------------------
-- Arithmetic Mean · arithmetic-mean
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'definition',
  'Arithmetic mean: finite data, population and expectation',
  $mat_v3_arithmetic_mean_100$
For observed values

$$
x_1,\ldots,x_n,
$$

the arithmetic sample mean is

$$
\bar x
=
\frac1n\sum_{i=1}^n x_i.
$$

For a finite population of size $N$,

$$
\bar X_N
=
\frac1N\sum_{i=1}^N X_i.
$$

For a random variable with finite expectation,

$$
\mu
=
E(X).
$$

These are related but distinct objects.

The sample mean is a statistic.

The finite-population mean is a fixed descriptive quantity for the enumerated population.

The expectation is a parameter of a probability distribution.

Keeping these layers separate prevents confusion between description and inference.

## Visual intuition

![Arithmetic Mean](/academic/descriptive-statistics/arithmetic-mean.svg)
  $mat_v3_arithmetic_mean_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'derivation',
  'Zero-sum deviations and affine equivariance',
  $mat_v3_arithmetic_mean_200$
A defining algebraic property is

$$
\sum_{i=1}^n(x_i-\bar x)=0.
$$

Proof:

$$
\sum_i(x_i-\bar x)
=
\sum_i x_i
-
n\bar x
=
\sum_i x_i
-
n\left(
\frac1n\sum_i x_i
\right)
=
0.
$$

Therefore the mean balances signed deviations.

If

$$
y_i=a+bx_i,
$$

then

$$
\bar y
=
a+b\bar x.
$$

Thus changing units or shifting the origin transforms the mean in the same way as every observation.

This affine equivariance is why the mean behaves naturally under changes such as metres to centimetres or Celsius shifts.
  $mat_v3_arithmetic_mean_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'theorem',
  'The mean minimises squared-error loss',
  $mat_v3_arithmetic_mean_300$
Consider the sum of squared deviations from an arbitrary centre $c$:

$$
Q(c)=\sum_{i=1}^n(x_i-c)^2.
$$

Differentiate:

$$
Q'(c)
=
-2\sum_i(x_i-c)
=
-2n(\bar x-c).
$$

Setting

$$
Q'(c)=0
$$

gives

$$
c=\bar x.
$$

The second derivative is

$$
Q''(c)=2n>0,
$$

so the mean is the unique minimiser.

This result explains why the mean appears throughout least squares, conditional expectation under squared loss, Gaussian likelihood and prediction.

It also explains its sensitivity to extreme observations: squared loss gives large errors disproportionately large weight.
  $mat_v3_arithmetic_mean_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'derivation',
  'Weighted means, frequency weights and combined means',
  $mat_v3_arithmetic_mean_400$
For positive weights $w_i$, the weighted mean is

$$
\bar x_w
=
\frac{
\sum_iw_ix_i
}{
\sum_iw_i
}.
$$

If $w_i$ are frequencies, this reproduces the mean of the expanded dataset.

Suppose group $g$ has size $n_g$ and mean $\bar x_g$.

The overall mean is

$$
\bar x
=
\frac{
\sum_gn_g\bar x_g
}{
\sum_gn_g
}.
$$

It is **not** generally the unweighted average of group means.

If one class has 10 students with mean 80 and another has 90 students with mean 60,

$$
\bar x
=
\frac{10(80)+90(60)}{100}
=
62.
$$

The simple average $(80+60)/2=70$ is wrong because group sizes differ.
  $mat_v3_arithmetic_mean_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'worked_example',
  'Casebook: mean under raw, grouped and weighted data',
  $mat_v3_arithmetic_mean_500$
### Example 1: raw values

For

$$
4,\ 7,\ 8,\ 11,\ 20,
$$

$$
\bar x
=
\frac{50}{5}
=
10.
$$

Notice that the mean need not be one of the observed values.

### Example 2: grouped frequencies

Suppose score 1 occurs twice, 2 occurs five times and 3 occurs three times.

Then

$$
\bar x
=
\frac{
1(2)+2(5)+3(3)
}{
2+5+3
}
=
2.1.
$$

### Example 3: inverse-variance weighted estimate

Suppose two independent unbiased estimates are

$$
\hat\theta_1=10,\quad SE_1=2,
$$

$$
\hat\theta_2=14,\quad SE_2=1.
$$

Using weights

$$
w_j=1/SE_j^2,
$$

the more precise estimate receives greater weight:

$$
\hat\theta_w
=
\frac{
(1/4)(10)+1(14)
}{
1/4+1
}
=
13.2.
$$

The same algebraic form can represent very different scientific weighting schemes. The meaning of a weighted mean depends on what the weights represent.
  $mat_v3_arithmetic_mean_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'counterexample',
  'How one extreme value can dominate the mean',
  $mat_v3_arithmetic_mean_600$
Consider

$$
5,\ 5,\ 6,\ 6,\ 7.
$$

The mean is

$$
5.8.
$$

Replace the last value by 1000:

$$
5,\ 5,\ 6,\ 6,\ 1000.
$$

The mean becomes

$$
204.4.
$$

Four of five observations remain near 5–6, yet the mean is far from every typical value.

This is not a computational defect. The mean is doing exactly what squared-error geometry implies.

The example shows why mean and standard deviation can be poor descriptive summaries for heavily contaminated or extremely skewed distributions, even though the mean may still be the correct inferential target for other reasons.
  $mat_v3_arithmetic_mean_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'explanation',
  'Mean, skewness and mixture populations',
  $mat_v3_arithmetic_mean_700$
For symmetric unimodal distributions, the mean often lies near the median and mode.

In right-skewed distributions, large upper-tail values can pull the mean above the median.

But the heuristic

$$
\text{mean}>\text{median}\Rightarrow\text{right skew}
$$

is not a theorem.

Mixtures can violate simple rules.

Suppose a population consists of two narrow subgroups with very different centres. The overall mean may fall in a low-density region between the groups, representing no typical individual.

This is why a mean should be accompanied by information about distribution shape and subgroup structure.
  $mat_v3_arithmetic_mean_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'research_connection',
  'Conditional expectation and regression as local means',
  $mat_v3_arithmetic_mean_800$
The population regression function is

$$
m(x)
=
E(Y\mid X=x).
$$

This is a conditional mean.

Under squared-error loss, $m(x)$ is the optimal predictor among all functions of $X$:

$$
E[(Y-g(X))^2]
$$

is minimised by

$$
g(X)=E(Y\mid X).
$$

Linear regression approximates or models this conditional mean with a structured function such as

$$
E(Y\mid X)=\beta_0+\beta_1X.
$$

Thus the elementary arithmetic mean develops directly into one of the central objects in statistical learning and regression.
  $mat_v3_arithmetic_mean_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'research_connection',
  'Sampling distribution, robustness and influence function of the mean',
  $mat_v3_arithmetic_mean_900$
Under iid sampling with finite variance,

$$
E(\bar X)=\mu,
$$

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n}.
$$

The central limit theorem often gives

$$
\sqrt n(\bar X-\mu)
\Rightarrow
N(0,\sigma^2).
$$

The mean functional has influence function

$$
IF(x;\mu,F)=x-\mu.
$$

This is unbounded.

An arbitrarily extreme contamination point can therefore exert arbitrarily large local influence.

The mean is statistically efficient under important models, especially Gaussian models, but not robust to gross contamination.

This efficiency-robustness trade-off is a recurring theme in modern statistics.
  $mat_v3_arithmetic_mean_900$,
  900,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python lab: mean, weighted mean and contamination sensitivity',
  $mat_v3_arithmetic_mean_1000$
## R

```r
x <- c(5,5,6,6,7)

mean(x)

x_bad <- c(5,5,6,6,1000)
mean(x_bad)

weighted.mean(
  c(10,14),
  w=1/c(2,1)^2
)
```

## Python

```python
import numpy as np

x=np.array([5,5,6,6,7],dtype=float)
x_bad=np.array([5,5,6,6,1000],dtype=float)

x.mean()
x_bad.mean()

np.average(
    [10,14],
    weights=1/np.array([2,1])**2
)
```

A useful exercise is to move one observation gradually farther into the tail and graph the mean and median simultaneously.
  $mat_v3_arithmetic_mean_1000$,
  1000,
  'draft',
  'masters',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mastery problems with solutions',
  $mat_v3_arithmetic_mean_1100$
### Problem 1

Prove that deviations from the sample mean sum to zero.

**Solution:** Substitute $\bar x=(1/n)\sum x_i$ and simplify.

### Problem 2

Why is the mean the least-squares centre?

**Solution:** Differentiate $\sum(x_i-c)^2$ with respect to $c$; the stationary point is $\bar x$ and the second derivative is positive.

### Problem 3

Two groups have sizes 20 and 80 with means 90 and 60. Find the combined mean.

**Solution:**

$$
\frac{20(90)+80(60)}{100}
=
66.
$$

### Problem 4

Does an extreme outlier necessarily make the population mean an invalid estimand?

**Solution:** No. It may make the sample mean unstable or the mean descriptively unrepresentative, but whether the mean is the scientific target depends on the question.

### Problem 5

What assumption is needed for the classical $SE(\bar X)=\sigma/\sqrt n$ formula?

**Solution:** Independent observations with common variance in the standard iid derivation; dependence changes the covariance terms.
  $mat_v3_arithmetic_mean_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'summary',
  'Deep chapter synthesis: the mean is simultaneously a descriptive centre, expectation and least-squares target',
  $mat_v3_arithmetic_mean_1200$
The arithmetic mean is one of the simplest formulas in statistics and one of the deepest.

It is a balance point because signed deviations sum to zero.

It is a least-squares optimum because it minimises total squared distance.

It is the empirical analogue of expectation.

It is the building block of sample proportions, regression functions, ANOVA decompositions and many estimating equations.

Its strengths and weaknesses arise from the same quadratic geometry.

Every observation contributes linearly to the numerator, so the mean uses all metric information efficiently. But an arbitrarily extreme value can dominate it.

The correct statistical question is therefore not “Is the mean robust?” in isolation.

It is:

- Is the mean the estimand we scientifically care about?
- Does the sampling design support a precise estimate?
- Does the distribution make the mean interpretable?
- Should a robust companion summary also be reported?
- Are subgroup mixtures hiding important structure?

A mature understanding of the mean is the gateway from descriptive statistics to expectation, least squares and inferential theory.
  $mat_v3_arithmetic_mean_1200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'arithmetic-mean' or c2.name = 'Arithmetic Mean' order by case when c2.slug = 'arithmetic-mean' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_arithmetic_mean_1300$
The arithmetic mean is simple enough to teach in primary school and deep enough to underpin much of mathematical statistics.

Its importance comes from a unique combination of algebra, geometry and probability.

## 1. Descriptive mean

For data

$$
x_1,\ldots,x_n,
$$

$$
\bar x=\frac1n\sum_i x_i.
$$

This is a deterministic summary of the realised dataset.

It uses every value and therefore reflects total magnitude.

If values represent amounts, then

$$
n\bar x=\sum_i x_i.
$$

This conservation property gives the mean a natural interpretation in resource allocation and totals.

## 2. Balance point

Because

$$
\sum_i(x_i-\bar x)=0,
$$

the mean is the balance point of signed deviations.

This geometric interpretation motivates centre-of-mass analogies.

## 3. Least-squares centre

The mean uniquely minimises

$$
\sum_i(x_i-c)^2.
$$

This makes it the natural centre under squared-error loss.

The same loss function generates ordinary least squares.

Thus regression can be viewed as finding conditional means that minimise expected squared prediction error.

## 4. Population expectation

For random variable $X$ with finite expectation,

$$
\mu=E(X).
$$

The sample mean estimates this parameter.

Under iid sampling,

$$
E(\bar X)=\mu.
$$

The sample mean is unbiased.

## 5. Variance and precision

Under iid finite variance,

$$
\operatorname{Var}(\bar X)=\sigma^2/n.
$$

Therefore the mean becomes more precise at the square-root rate:

$$
SE\propto n^{-1/2}.
$$

This rate drives power and confidence-interval calculations throughout classical statistics.

## 6. Central limit theorem

Even when $X$ is not normal, if regularity/finite variance conditions hold,

$$
\frac{
\sqrt n(\bar X-\mu)
}{
\sigma
}
\Rightarrow N(0,1).
$$

This is why mean-based inference is widespread.

But heavy tails can make convergence slow or invalidate finite-variance assumptions.

## 7. Weighted mean

A weighted mean

$$
\bar x_w
=
\frac{\sum_iw_ix_i}{\sum_iw_i}
$$

has no single interpretation without knowing the weights.

Weights may represent:

- frequencies;
- inverse sampling probabilities;
- inverse variances;
- exposure;
- analytic importance.

These meanings are not interchangeable.

## 8. Combined means

If group $g$ has mean $\bar x_g$ and size $n_g$,

$$
\bar x
=
\frac{\sum_gn_g\bar x_g}{\sum_gn_g}.
$$

This formula is central to meta-analysis-like intuition and grouped-data reconstruction.

## 9. Sensitivity to contamination

The mean's influence function is

$$
IF(x)=x-\mu.
$$

It is unbounded.

One arbitrarily large observation can shift the sample mean arbitrarily far.

This is not an accidental weakness; it follows from linear use of all magnitude information.

## 10. Mixture distributions

Suppose a population combines two subgroups with means $\mu_1,\mu_2$ and mixing proportion $\pi$.

Then

$$
\mu
=
\pi\mu_1+(1-\pi)\mu_2.
$$

The overall mean can lie between subgroup centres where few individuals actually occur.

Therefore a mean is not always “typical.”

## 11. Transformation

For affine transformation,

$$
E(a+bX)=a+bE(X).
$$

For nonlinear $g$,

$$
E[g(X)]
\ne
g(E[X])
$$

in general.

This distinction matters in log-transformed outcomes and nonlinear risk models.

## 12. Conditional mean

Regression targets

$$
E(Y\mid X).
$$

This is the best squared-error predictor.

The elementary mean is therefore the zero-predictor special case of regression.

## 13. Robust alternatives

Median, trimmed mean and M-estimators trade some ideal-model efficiency for resistance to contamination.

Choosing among them depends on the target.

If total cost is scientifically important, the mean may remain the correct estimand even when the distribution is skewed.

If typical experience is the goal, the median may be more interpretable.

## 14. Final principle

The mean should never be defended merely because it is conventional.

It should be used because its estimand, loss function and sampling properties match the scientific question.
  $mat_v3_arithmetic_mean_1300$,
  1300,
  'draft',
  'masters',
  5,
  3,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Median · median
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'definition',
  'Median as a 0.5 quantile',
  $mat_v3_median_100$
For a distribution with CDF $F$, a median $m$ satisfies

$$
P(X\le m)\ge\frac12
$$

and

$$
P(X\ge m)\ge\frac12.
$$

A quantile definition is

$$
Q(p)
=
\inf\{x:F(x)\ge p\}.
$$

Then the lower population median is

$$
Q(0.5).
$$

For a sorted sample

$$
x_{(1)}\le\cdots\le x_{(n)},
$$

the usual sample median is the middle order statistic when $n$ is odd, and conventionally the average of the two middle values when $n$ is even.

For discrete distributions, population medians need not be unique.

## Visual intuition

![Median](/academic/descriptive-statistics/median.svg)
  $mat_v3_median_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'theorem',
  'The median minimises absolute-error loss',
  $mat_v3_median_200$
Consider

$$
A(c)=\sum_{i=1}^n|x_i-c|.
$$

Unlike squared loss, this function is not differentiable at observations.

As $c$ moves from left to right, each observation to the left contributes slope $+1$ and each observation to the right contributes slope $-1$.

A minimiser occurs when at least half the observations lie on each side.

Therefore any sample median minimises total absolute deviation:

$$
\operatorname*{argmin}_c
\sum_i|x_i-c|.
$$

This result explains the close relationship between medians and $L_1$ loss, just as means correspond to squared $L_2$ loss.
  $mat_v3_median_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'worked_example',
  'Odd, even and weighted medians',
  $mat_v3_median_300$
### Odd sample

Sorted values:

$$
2,\ 3,\ 5,\ 11,\ 30.
$$

Median is

$$
5.
$$

### Even sample

$$
2,\ 3,\ 5,\ 11.
$$

Any value between 3 and 5 minimises total absolute deviation. The conventional sample median is

$$
(3+5)/2=4.
$$

### Weighted median

Suppose values 1, 4 and 10 have weights 0.1, 0.7 and 0.2.

Cumulative weight reaches 0.5 at value 4, so weighted median is 4.

Weighted quantiles are common in survey analysis and inverse-probability-weighted analyses.
  $mat_v3_median_300$,
  300,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'counterexample',
  'Why the median can ignore scientifically important tail changes',
  $mat_v3_median_400$
Consider two income distributions.

Population A:

$$
20,\ 21,\ 22,\ 23,\ 24.
$$

Population B:

$$
20,\ 21,\ 22,\ 23,\ 1000.
$$

Both have median 22.

Yet the mean, total income and upper-tail inequality differ greatly.

The median's robustness is valuable when typical location is the target, but robustness also means it can be insensitive to changes in the tails.

No single location statistic captures every distributional feature.
  $mat_v3_median_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'explanation',
  'Median under monotone transformations',
  $mat_v3_median_500$
For a strictly increasing function $g$,

$$
\operatorname{Median}[g(X)]
=
g(\operatorname{Median}[X])
$$

under standard unique-quantile conditions.

This equivariance is stronger than the mean's behaviour under nonlinear transformations.

For example, if median salary is £30,000, median log salary is

$$
\log(30000)
$$

under a strictly monotone log transformation.

But

$$
E[\log X]
\ne
\log E[X]
$$

in general.

This makes quantiles especially natural when the measurement scale is transformed.
  $mat_v3_median_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'research_connection',
  'Influence function, breakdown point and robustness',
  $mat_v3_median_600$
For a continuous distribution with positive density $f(m)$ at the median, the median's influence function is bounded:

$$
IF(x;m,F)
=
\frac{
1/2-I(x\le m)
}{
f(m)
}.
$$

Its magnitude does not grow without bound as $x\to\infty$.

This contrasts with the mean's influence function

$$
x-\mu.
$$

The sample median also has a breakdown point approaching 50%: nearly half the observations can be contaminated before the estimator can be driven arbitrarily far.

These formal properties explain the median's resistance to gross outliers.
  $mat_v3_median_600$,
  600,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'derivation',
  'Asymptotic distribution of the sample median',
  $mat_v3_median_700$
Under regularity conditions with unique median $m$ and positive density $f(m)$,

$$
\sqrt n(\hat m-m)
\Rightarrow
N\left(
0,
\frac{1}{4f(m)^2}
\right).
$$

Therefore

$$
SE(\hat m)
\approx
\frac{
1
}{
2f(m)\sqrt n
}.
$$

The uncertainty depends on density near the median.

If the distribution is flat around the centre, the sample median is unstable because moving probability mass slightly can shift the median substantially.

If density is high around the median, it is estimated more precisely.

This is why median uncertainty cannot be inferred from sample size alone.
  $mat_v3_median_700$,
  700,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'research_connection',
  'Quantile regression: modelling conditional medians',
  $mat_v3_median_800$
Mean regression models

$$
E(Y\mid X).
$$

Quantile regression models

$$
Q_Y(\tau\mid X).
$$

For median regression,

$$
\tau=0.5.
$$

The estimator minimises absolute loss:

$$
\sum_i
|y_i-x_i^\top\beta|
$$

for the median case.

More generally, asymmetric check loss targets arbitrary quantiles.

Quantile regression is valuable when predictor effects differ across the outcome distribution or when conditional means are sensitive to heavy tails.
  $mat_v3_median_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python: median robustness and bootstrap uncertainty',
  $mat_v3_median_900$
## R

```r
x <- c(2,3,5,11,30)

median(x)

set.seed(1)
boot_med <- replicate(
  5000,
  median(sample(x,replace=TRUE))
)

quantile(
  boot_med,
  c(.025,.975)
)
```

## Python

```python
import numpy as np

rng=np.random.default_rng(1)
x=np.array([2,3,5,11,30])

boots=np.array([
    np.median(
        rng.choice(x,size=len(x),replace=True)
    )
    for _ in range(5000)
])

np.quantile(boots,[.025,.975])
```

For very small samples, the bootstrap distribution of a median can be highly discrete. The output should be interpreted with that limitation in mind.
  $mat_v3_median_900$,
  900,
  'draft',
  'masters',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mastery problems with solutions',
  $mat_v3_median_1000$
### Problem 1

Why does the median minimise absolute error?

**Solution:** The slope/subgradient of total absolute deviation changes sign when at least half the observations are on each side; any median satisfies this balance.

### Problem 2

Can a distribution have multiple medians?

**Solution:** Yes, particularly discrete distributions or flat regions of the CDF.

### Problem 3

Why is the median robust to one arbitrarily large outlier?

**Solution:** Its value depends primarily on order positions rather than the outlier's magnitude.

### Problem 4

Why might the median be inefficient under a perfect normal model?

**Solution:** It discards metric information that the mean uses; the mean is more efficient for Gaussian location under squared-error-type goals.

### Problem 5

What determines asymptotic median SE?

**Solution:** Sample size and the population density at the median, approximately $1/[2f(m)\sqrt n]$.
  $mat_v3_median_1000$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'summary',
  'Deep chapter synthesis: the median is an order-based location functional with robust geometry',
  $mat_v3_median_1100$
The median is not merely “the middle number.”

It is a population quantile, an order statistic, the minimiser of absolute deviation and the central example of robust location estimation.

Its resistance to outliers comes from using rank/order information rather than squared distances.

But that robustness has a cost: tail magnitudes can change dramatically without moving the median at all.

The mean and median therefore answer different scientific questions.

The mean is closely linked to total quantities, expectations and squared loss.

The median describes a 50th-percentile individual and is natural under absolute loss, skewness and heavy tails.

In modern statistics, the median leads directly to quantile inference and quantile regression, where the full conditional distribution—not just its mean—becomes the modelling target.
  $mat_v3_median_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'median' or c2.name = 'Median' order by case when c2.slug = 'median' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_median_1200$
The median is the simplest robust location functional and the gateway from descriptive statistics to quantile methods.

## 1. Population definition

A median $m$ satisfies

$$
P(X\le m)\ge1/2
$$

and

$$
P(X\ge m)\ge1/2.
$$

For a strictly increasing continuous CDF,

$$
F(m)=0.5.
$$

For discrete distributions, an interval of values can satisfy the median condition.

## 2. Sample median

Sort the observations:

$$
x_{(1)}\le\cdots\le x_{(n)}.
$$

For odd $n$, the middle order statistic is the conventional median.

For even $n$, any point between the two central observations minimises absolute loss; software usually reports their arithmetic average.

## 3. Absolute-loss optimum

The median minimises

$$
\sum_i|x_i-c|.
$$

This gives its decision-theoretic interpretation.

Under absolute error, the optimal point predictor is a conditional median.

Under squared error, it is a conditional mean.

Different loss functions therefore produce different “best” centres.

## 4. Robustness

Changing the largest observation from 100 to 1,000,000 does not alter the median if its order position remains in the upper tail.

This resistance is captured by bounded influence.

The sample median's breakdown point approaches 50%.

Nearly half the data must be arbitrarily contaminated before the estimator can be driven without bound.

## 5. Efficiency

Robustness is not free.

Under an exact normal location model, the sample mean is more statistically efficient than the median.

Asymptotically, the median variance is

$$
\frac{
1
}{
4n f(m)^2
}.
$$

For a standard normal distribution this is larger than the mean's variance.

Thus ideal Gaussian data reward the mean; contaminated data can reward the median.

## 6. Density at the median

Median precision depends on $f(m)$.

If the CDF is steep around 0.5, small probability changes correspond to small changes in location and the median is stable.

If density is sparse around the median, its estimate can move substantially.

## 7. Skewed distributions

For a right-skewed distribution, the median is often less influenced by large upper-tail observations than the mean.

It may better describe a typical subject.

But if total burden or cost is the target, the mean can still be scientifically preferable.

## 8. Quantile equivariance

For strictly increasing $g$,

$$
Q_{g(X)}(p)
=
g(Q_X(p)).
$$

Hence

$$
Median[g(X)]
=
g(Median[X]).
$$

This makes quantiles natural under monotone re-expression.

## 9. Conditional medians

Median regression estimates

$$
Q_Y(0.5\mid X).
$$

It can reveal predictor effects that differ from conditional-mean effects.

For heteroskedastic or skewed outcomes, mean and median regressions can tell different scientific stories.

## 10. Sample quantiles and order statistics

The median is one member of the quantile family.

In a continuous distribution, transformed order statistics

$$
F(X_{(k)})
$$

have beta distributions.

This gives exact and asymptotic theory for quantiles.

## 11. Confidence intervals

Median uncertainty can be estimated by:

- order-statistic/binomial methods;
- asymptotic density-based formulas;
- bootstrap methods.

Very small samples produce discrete uncertainty and limited resolution.

## 12. Censoring and medians

In survival analysis, median survival is read from the Kaplan–Meier curve.

Censoring means the raw median of observed follow-up times is generally not the survival median.

Thus the same conceptual target requires different estimators under incomplete observation.

## 13. Weighted medians

Survey and causal weighting can define weighted quantiles.

The weighted median is the point where cumulative weight crosses half of total weight.

Weights change the represented population, so interpretation must name the target distribution.

## 14. Final principle

The median is not “better because it ignores outliers.”

It is better when the 50th percentile and absolute-deviation geometry match the scientific objective.

Robustness is a property; relevance is an estimand choice.
  $mat_v3_median_1200$,
  1200,
  'draft',
  'masters',
  5,
  3,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Variance · variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'definition',
  'Variance from population dispersion to random-variable uncertainty',
  $mat_v3_variance_100$
Variance measures squared dispersion around a mean. For a random variable $X$ with finite second moment,

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2],
\qquad
\mu=E(X).
$$

For a finite population $x_1,\ldots,x_N$,

$$
\sigma^2
=
\frac1N\sum_{i=1}^N(x_i-\mu)^2.
$$

For iid sample data $X_1,\ldots,X_n$, the conventional sample estimator is

$$
S^2
=
\frac{1}{n-1}
\sum_{i=1}^n(X_i-\bar X)^2.
$$

These formulas look similar but answer different questions. Population variance is a fixed descriptive feature of a finite population. $\operatorname{Var}(X)$ is a property of a probability law. $S^2$ is a random estimator whose value changes across samples.

The square has important consequences. It prevents positive and negative deviations from cancelling, emphasizes large departures, and produces algebra that interacts cleanly with inner products, orthogonal projections, covariance matrices, least squares and ANOVA.

![Variance intuition](/academic/descriptive-dispersion-shape/variance.svg)

Variance is measured in squared units. If $X$ is measured in cm, $\operatorname{Var}(X)$ is measured in cm$^2$. This is mathematically convenient but often less directly interpretable than standard deviation.
  $mat_v3_variance_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'derivation',
  'Computational identity and affine transformation rules',
  $mat_v3_variance_200$
Expand the defining square:

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2]
=
E(X^2-2\mu X+\mu^2).
$$

By linearity of expectation,

$$
\operatorname{Var}(X)
=
E(X^2)-2\mu E(X)+\mu^2
=
E(X^2)-\mu^2.
$$

Therefore

$$
\operatorname{Var}(X)
=
E(X^2)-[E(X)]^2.
$$

This identity is computationally useful but can be numerically unstable when $E(X^2)$ and $E(X)^2$ are both very large and close together.

For constants $a,b$,

$$
\operatorname{Var}(aX+b)
=
E[(aX+b-a\mu-b)^2]
=
a^2\operatorname{Var}(X).
$$

Thus shifts do not change variance and rescaling by $a$ multiplies variance by $a^2$.

For two variables,

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)+\operatorname{Var}(Y)+2\operatorname{Cov}(X,Y).
$$

Independence implies zero covariance when second moments exist, so independent variances add. The converse is false: zero covariance does not generally imply independence.
  $mat_v3_variance_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'proof',
  'Why sample variance uses n-1: unbiasedness proof',
  $mat_v3_variance_300$
Assume $X_1,\ldots,X_n$ are iid with mean $\mu$ and variance $\sigma^2$.

Use the identity

$$
\sum_{i=1}^n(X_i-\bar X)^2
=
\sum_{i=1}^n(X_i-\mu)^2
-
n(\bar X-\mu)^2.
$$

Take expectations. The first term has expectation

$$
n\sigma^2.
$$

Because

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n},
$$

the second term has expectation

$$
nE[(\bar X-\mu)^2]
=
n\frac{\sigma^2}{n}
=
\sigma^2.
$$

Hence

$$
E\left[
\sum_{i=1}^n(X_i-\bar X)^2
\right]
=
(n-1)\sigma^2.
$$

Therefore

$$
E(S^2)
=
E\left[
\frac{1}{n-1}
\sum_{i=1}^n(X_i-\bar X)^2
\right]
=
\sigma^2.
$$

The lost degree of freedom comes from estimating the unknown mean. Once deviations are centered around $\bar X$, they satisfy the linear constraint

$$
\sum_i(X_i-\bar X)=0,
$$

so only $n-1$ deviations are free.

Unbiasedness is not always the only criterion. Maximum-likelihood estimation of a normal variance uses denominator $n$, and biased shrinkage estimators can have lower mean squared error.
  $mat_v3_variance_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'research_connection',
  'Variance as geometry, quadratic form and covariance structure',
  $mat_v3_variance_400$
For centered data vector

$$
d=(x_1-\bar x,\ldots,x_n-\bar x)^\top,
$$

the total sum of squares is

$$
d^\top d=\|d\|^2.
$$

This geometric object drives regression and ANOVA because orthogonal projections split squared length additively.

For random vector $X\in\mathbb R^p$, covariance matrix

$$
\Sigma
=
E[(X-\mu)(X-\mu)^\top]
$$

is positive semidefinite because for any vector $a$,

$$
a^\top\Sigma a
=
\operatorname{Var}(a^\top X)\ge0.
$$

Thus every variance of a linear combination is a quadratic form.

If second moments do not exist, classical variance is undefined. Heavy-tailed distributions such as the Cauchy distribution therefore require other measures of spread. Even when variance exists, its sample estimate can be unstable under contamination because squaring amplifies extreme observations.

Variance is consequently both foundational and model-dependent: it is ideal for quadratic-loss/Gaussian theory, but not a universally robust description of uncertainty.
  $mat_v3_variance_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'worked_example',
  'Worked variance analysis: descriptive, inferential and linear-combination views',
  $mat_v3_variance_500$
Consider data

$$
4,\ 7,\ 7,\ 10,\ 12.
$$

The sample mean is

$$
\bar x=8.
$$

Squared deviations are

$$
16,\ 1,\ 1,\ 4,\ 16,
$$

so the sum of squares is 38.

The descriptive variance using denominator $n$ is

$$
38/5=7.6.
$$

The conventional unbiased sample variance is

$$
s^2=38/4=9.5.
$$

The sample standard deviation is

$$
s=\sqrt{9.5}\approx3.082.
$$

Now suppose an independent measurement error $E$ with variance $4$ is added to the true variable $X$ with variance $9.5$. Then

$$
\operatorname{Var}(X+E)=9.5+4=13.5
$$

when covariance is zero.

If instead the error is negatively correlated with the true value, the covariance term can reduce total variance. This is why variance addition is not simply a rule about sums; dependence structure matters.
  $mat_v3_variance_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'computational_example',
  'R and Python lab: variance definitions, numerical stability and simulation',
  $mat_v3_variance_600$
## R

```r
x <- c(4,7,7,10,12)

mean((x-mean(x))^2)   # denominator n
var(x)                # denominator n-1
sd(x)

# verify unbiasedness by simulation
set.seed(1)
B <- 50000
n <- 8
s2 <- replicate(B, var(rnorm(n, sd=3)))
mean(s2)
```

The simulation mean should be close to $9$.

## Python

```python
import numpy as np

x=np.array([4,7,7,10,12],dtype=float)

np.var(x,ddof=0)
np.var(x,ddof=1)
np.std(x,ddof=1)

rng=np.random.default_rng(1)
B=50000
vals=[
    np.var(rng.normal(scale=3,size=8),ddof=1)
    for _ in range(B)
]
np.mean(vals)
```

For extremely large offsets, prefer stable library algorithms rather than calculating `mean(x**2)-mean(x)**2` directly, because catastrophic cancellation can produce large floating-point error.
  $mat_v3_variance_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'exam_strategy',
  'Variance mastery set with complete solutions',
  $mat_v3_variance_700$
### 1. Prove $\operatorname{Var}(X)\ge0$.

The integrand $(X-\mu)^2$ is nonnegative almost surely, so its expectation is nonnegative.

### 2. When is variance exactly zero?

Only when $(X-\mu)^2=0$ almost surely, hence $X=\mu$ almost surely.

### 3. If $\operatorname{Var}(X)=5$, find $\operatorname{Var}(3X-7)$.

$$
9(5)=45.
$$

### 4. Why does independence imply variance addition?

Independence implies covariance zero, so the covariance term vanishes.

### 5. Why is $S^2$ random?

It is a function of random sample observations. Repeated samples produce different values.

### 6. Does a very large sample variance prove a data error?

No. It may reflect legitimate heavy tails, mixtures, true heterogeneity or errors. Investigation is required before deletion or correction.
  $mat_v3_variance_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'counterexample',
  'Variance can be finite, infinite, or scientifically misleading',
  $mat_v3_variance_800$
Variance is not guaranteed to exist and, even when finite, need not be the most useful spread summary.

A standard Cauchy distribution has no finite second moment. The expression

$$
E[(X-\mu)^2]
$$

is not defined because even the mean is undefined. A finite sample still produces a numerical `var()` output, but that number does not converge to a finite population variance.

A second failure is contamination. Suppose 99 observations are near zero and one observation is 1000. The squared contribution of the extreme point dominates the sum of squares. This may be appropriate if quadratic loss is scientifically meaningful, but it can badly misrepresent "typical" spread.

A third failure is mixture structure. Two narrow clusters far apart can produce a large variance even though observations are tightly concentrated within each subgroup. The large variance is real, but its interpretation is between-group heterogeneity rather than diffuse individual noise.

Therefore variance should be reported with distributional context, not treated as a universal one-number description.
  $mat_v3_variance_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_variance_900$
## Variance as a unifying object in statistics

Variance begins as a measure of dispersion but becomes much more than a descriptive statistic. It is simultaneously a second central moment, a quadratic loss, a geometric squared length, a component of covariance matrices, and the central uncertainty parameter in many sampling distributions.

### Descriptive versus inferential variance

For a finite dataset, one may simply want the average squared deviation from its own mean. Using denominator $n$ is a descriptive convention.

For an iid sample from a population with variance $\sigma^2$, the quantity with denominator $n-1$ is the classical unbiased estimator. The difference is not a matter of "right versus wrong"; it depends on the target.

Maximum likelihood under a normal model uses denominator $n$ because likelihood optimization and unbiasedness are different criteria. As $n$ grows, both versions are consistent under standard assumptions.

### The geometry behind sums of squares

Let $\mathbf x$ be the data vector and let $\mathbf 1\bar x$ be its projection onto the constant-vector subspace. The residual vector

$$
\mathbf x-\mathbf 1\bar x
$$

is orthogonal to the constant subspace. Its squared Euclidean norm is the total centered sum of squares.

This same projection geometry reappears in ordinary least squares, ANOVA, principal components and Gaussian likelihoods. Learning variance deeply therefore prepares the student for much of mathematical statistics.

### Variance and dependence

For a sum,

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)+\operatorname{Var}(Y)+2\operatorname{Cov}(X,Y).
$$

The covariance term is the mathematical price of dependence. Positive covariance amplifies uncertainty of a sum; negative covariance can reduce it.

Portfolio diversification, repeated-measure averaging, measurement-error propagation and generalized least squares are all applications of this identity.

### Variance as information about a distribution

Variance alone never determines a distribution. A normal, a two-point distribution and a multimodal mixture can share the same mean and variance.

Nor does large variance necessarily mean "bad data." It may represent genuine heterogeneity. Conversely, small variance can coexist with systematic bias.

### Statistical decision perspective

Squared-error loss

$$
L(\theta,a)=(a-\theta)^2
$$

makes posterior means, conditional expectations and least-squares estimators natural. Variance is the expected squared error around a mean and therefore sits at the center of quadratic decision theory.

But if extreme errors should not receive quadratic weight, absolute-error or robust losses may be more appropriate.

### What a complete variance analysis should report

A serious analysis asks:

- What population or probability model defines the variance?
- Does the second moment exist?
- Is the observed spread homogeneous or a mixture of subgroups?
- Are extreme observations valid?
- Is the quadratic scale scientifically meaningful?
- Is the goal description, prediction, estimation or uncertainty propagation?

Variance becomes powerful when these questions are explicit.
  $mat_v3_variance_900$,
  900,
  'draft',
  'masters',
  5,
  3,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_variance_1000$
Use this concept as an oral/written examination topic.

1. State the central definition for **variance** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_variance_1000$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_variance_1100$
## Exact distribution of sample variance under normal sampling

If

$$
X_1,\ldots,X_n\overset{iid}{\sim}N(\mu,\sigma^2),
$$

then the sample mean and sample variance possess an exact orthogonal decomposition.

Cochran's theorem gives

$$
\frac{(n-1)S^2}{\sigma^2}
\sim
\chi^2_{n-1}.
$$

This result is stronger than unbiasedness. It provides the full finite-sample distribution of $S^2$ and therefore exact confidence intervals for $\sigma^2$:

$$
P\left(
\chi^2_{\alpha/2,n-1}
\le
\frac{(n-1)S^2}{\sigma^2}
\le
\chi^2_{1-\alpha/2,n-1}
\right)
=
1-\alpha.
$$

Solving for $\sigma^2$ yields

$$
\left[
\frac{(n-1)S^2}{\chi^2_{1-\alpha/2,n-1}},
\frac{(n-1)S^2}{\chi^2_{\alpha/2,n-1}}
\right].
$$

The interval is asymmetric because variance is nonnegative and the chi-square law is skewed.

### Sampling variance of $S^2$

Under normality,

$$
\operatorname{Var}(S^2)
=
\frac{2\sigma^4}{n-1}.
$$

Thus the relative uncertainty of variance estimation can be substantial in small samples.

### Beyond normality

For nonnormal iid data with finite fourth moment, the sampling variance of $S^2$ depends on kurtosis. Heavy tails make variance estimation much noisier than the Gaussian formula suggests.

This is a useful general lesson: estimating a second moment reliably often requires control of a fourth moment.

### Quadratic forms

The normal-theory result arises because centered residuals are an orthogonal Gaussian projection. Squared Euclidean length of a rank-$(n-1)$ standard-normal projection is chi-square with $n-1$ degrees of freedom.

This same quadratic-form theory powers exact regression and ANOVA distributions.
  $mat_v3_variance_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'research_connection',
  'Variance beyond description: quadratic forms, ANOVA and stochastic decompositions',
  $mat_v3_variance_1200$
Variance is best understood as a quadratic functional.

For a centred random vector $X-\mu$ with covariance matrix $\Sigma$ and any vector $a$,

$$
\operatorname{Var}(a^\top X)=a^\top\Sigma a.
$$

This identity turns variance into geometry. The matrix $\Sigma$ defines how uncertainty changes with direction.

Its eigenvectors identify orthogonal directions of variation and its eigenvalues quantify variance along those directions. This is the foundation of principal component analysis.

### Projection geometry

For observed data vector $y\in\mathbb R^n$, the centred residual from the constant subspace is

$$
y-\bar y\mathbf1.
$$

The centred sum of squares is its squared Euclidean length:

$$
\|y-\bar y\mathbf1\|^2.
$$

In regression, replace the constant subspace with the column space of a design matrix $X$. Ordinary least squares projects $y$ onto that space, and residual sum of squares is again a squared projection length.

Thus the elementary variance formula and multiple regression residual sums of squares are the same geometry at different dimensionality.

### ANOVA decomposition

If observations belong to groups,

$$
Y_{ij}
=
\mu
+
\alpha_j
+
\varepsilon_{ij},
$$

total variation can be decomposed into between- and within-group sums of squares.

At the probability level, the law of total variance gives

$$
\operatorname{Var}(Y)
=
E[\operatorname{Var}(Y\mid G)]
+
\operatorname{Var}(E[Y\mid G]).
$$

This is the conceptual ancestor of random-effects models and variance-components analysis.

### Variance under dependence

For the sample mean,

$$
\operatorname{Var}(\bar X)
=
\frac1{n^2}
\sum_i\sum_j
\operatorname{Cov}(X_i,X_j).
$$

Under independence, off-diagonal covariances vanish and we recover $\sigma^2/n$.

With positive dependence they do not.

For an equal-correlation cluster model,

$$
\operatorname{Var}(\bar X)
=
\frac{\sigma^2}{n}
[1+(n-1)\rho].
$$

This formula shows why repeated measurements cannot be counted as independent information.

### Variance and prediction

A predictive distribution contains at least two sources of uncertainty:

- parameter-estimation uncertainty;
- irreducible outcome variation.

In a normal linear model, a confidence interval for the mean response and a prediction interval for a new observation differ because the prediction interval includes residual variance.

Thus “variance” appears at multiple levels of a statistical model and should always be labelled by what varies and under what repetition.
  $mat_v3_variance_1200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: variance',
  $mat_v3_variance_1300$
### Case 1 — population versus sample denominator

Data:

$$
2,\ 4,\ 6.
$$

Mean is 4.

Squared deviations are

$$
4,\ 0,\ 4.
$$

If these three values are the complete finite population,

$$
\sigma^2=\frac8{3}.
$$

If they are a sample used to estimate a superpopulation variance,

$$
s^2=\frac8{2}=4.
$$

The numerator is identical; the target determines the denominator.

### Case 2 — variance of an average under correlation

Suppose $n=10$, individual variance is 25 and every pair has correlation 0.2.

Then

$$
\operatorname{Var}(\bar X)
=
\frac{25}{10}
[1+9(0.2)]
=
7.
$$

If independence were falsely assumed, variance would be only 2.5.

### Case 3 — total variance

Suppose treatment group $G$ is equally likely 0 or 1.

Within each group,

$$
\operatorname{Var}(Y\mid G)=4.
$$

Conditional means are 0 and 6.

Average within variance is 4.

Variance of conditional means is

$$
\frac12(0-3)^2+\frac12(6-3)^2=9.
$$

Hence

$$
\operatorname{Var}(Y)=13.
$$

Most total variation is between groups.

### Case 4 — variance without a second moment

For Cauchy-distributed $X$, the population variance does not exist.

A software command will still return a sample variance. Why is that not a consistent estimate of a finite population variance?

**Solution:** The target second moment is undefined, so there is no finite $\sigma^2$ for the statistic to converge to.

### Oral-exam prompts

1. Prove $\operatorname{Var}(aX+b)=a^2\operatorname{Var}(X)$.
2. Derive variance of $X+Y$ including covariance.
3. Explain why covariance matrices are positive semidefinite.
4. State conditions under which sample variance is unbiased.
5. Explain why variance is sensitive to outliers using its influence or squared-loss structure.
6. Connect total variance to ANOVA.
7. Explain why a robust SE is not a robust point estimator.
  $mat_v3_variance_1300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'variance' or c2.name = 'Variance' order by case when c2.slug = 'variance' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_variance_1400$
Variance is the central quadratic measure of uncertainty in statistics. It appears in descriptive analysis, sampling theory, regression, ANOVA, multivariate analysis, measurement error, stochastic processes and risk.

## 1. Population variance

For a random variable $X$ with finite second moment,

$$
\operatorname{Var}(X)
=
E[(X-E X)^2].
$$

Expanding,

$$
\operatorname{Var}(X)
=
E(X^2)-[E(X)]^2.
$$

The identity is computationally useful but also conceptually revealing: variance is the gap between the second raw moment and squared first moment.

## 2. Why centring matters

Without centring, $E(X^2)$ mixes location and spread.

Subtracting the mean makes variance translation invariant.

For any constant $b$,

$$
\operatorname{Var}(X+b)
=
\operatorname{Var}(X).
$$

For scale factor $a$,

$$
\operatorname{Var}(aX)
=
a^2\operatorname{Var}(X).
$$

This squared scaling is why variance units are squared.

## 3. Sample variance

For iid observations,

$$
S^2
=
\frac1{n-1}
\sum_i
(X_i-\bar X)^2
$$

is unbiased for $\sigma^2$.

The denominator $n-1$ is not a ritual correction. Estimating $\bar X$ imposes the linear constraint

$$
\sum_i(X_i-\bar X)=0,
$$

leaving $n-1$ independent residual directions.

## 4. Maximum likelihood

Under normal sampling, the variance MLE is

$$
\hat\sigma^2_{MLE}
=
\frac1n
\sum_i(X_i-\bar X)^2.
$$

It is biased downward but maximises the likelihood.

This demonstrates that unbiasedness and likelihood optimality are different criteria.

## 5. Exact normal theory

Under iid normal sampling,

$$
\frac{
(n-1)S^2
}{
\sigma^2
}
\sim
\chi^2_{n-1}.
$$

This result gives exact variance confidence intervals and is a special case of Gaussian quadratic-form theory.

## 6. Covariance

Variance of a sum is

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)
+
\operatorname{Var}(Y)
+
2\operatorname{Cov}(X,Y).
$$

Covariance is therefore not an optional add-on; it is the term required to propagate uncertainty under dependence.

## 7. Averages and effective sample size

For iid data,

$$
\operatorname{Var}(\bar X)=\sigma^2/n.
$$

For correlated data,

$$
\operatorname{Var}(\bar X)
=
\frac1{n^2}
\sum_{i,j}
\operatorname{Cov}(X_i,X_j).
$$

Positive correlation slows the reduction in uncertainty.

This is why cluster size and row count can greatly overstate information.

## 8. Total variance

Conditioning on $Z$,

$$
\operatorname{Var}(X)
=
E[
\operatorname{Var}(X\mid Z)
]
+
\operatorname{Var}(
E[X\mid Z]
).
$$

This decomposes uncertainty into within-group and between-group parts.

It is the probability counterpart of ANOVA and random-effects decomposition.

## 9. Covariance matrix

For random vector $X$,

$$
\Sigma
=
E[
(X-\mu)(X-\mu)^\top
].
$$

For every vector $a$,

$$
a^\top\Sigma a\ge0.
$$

Hence covariance matrices are positive semidefinite.

Eigenvalues are variances along principal directions.

## 10. Robustness

Variance has unbounded sensitivity to extreme values.

A single outlier can dominate squared deviations.

Robust scale measures such as MAD and IQR-based estimators sacrifice some efficiency under ideal normality for resistance to contamination.

## 11. Heavy tails

Some distributions do not have finite variance.

For such laws, ordinary variance-based standard errors and CLTs may fail.

A sample variance still exists numerically but may not converge to a finite population target.

## 12. Final principle

Every variance statement should identify:

- what random quantity varies;
- under which repetition scheme;
- whether second moments exist;
- whether dependence is present;
- whether quadratic sensitivity is scientifically appropriate.

Variance is not merely “spread.” It is the algebra of uncertainty propagation.
  $mat_v3_variance_1400$,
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


-- ------------------------------------------------------------
-- Standard Deviation · standard-deviation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'definition',
  'Standard deviation as the natural scale of quadratic dispersion',
  $mat_v3_standard_deviation_100$
Standard deviation is the positive square root of variance:

$$
\sigma=\sqrt{\operatorname{Var}(X)}.
$$

For sample data,

$$
s=\sqrt{
\frac{1}{n-1}\sum_i(x_i-\bar x)^2
}.
$$

Unlike variance, standard deviation is expressed in the same units as the variable. That makes it easier to connect dispersion to substantive magnitudes.

It is also a root-mean-square type quantity. Ignoring the degrees-of-freedom distinction, variance averages squared deviations and standard deviation takes their root. This is why a few very large deviations can influence it substantially.

![Standard deviation](/academic/descriptive-dispersion-shape/standard-deviation.svg)

Standard deviation does not by itself describe distribution shape. Two distributions can share the same mean and SD while having very different skewness, tail behaviour or multimodality.
  $mat_v3_standard_deviation_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'derivation',
  'Scale equivariance, z-scores and dimensionless standardization',
  $mat_v3_standard_deviation_200$
If

$$
Y=aX+b,
$$

then

$$
\operatorname{SD}(Y)=|a|\operatorname{SD}(X).
$$

This follows immediately from

$$
\operatorname{Var}(aX+b)=a^2\operatorname{Var}(X).
$$

A standardized variable is

$$
Z=\frac{X-\mu}{\sigma}.
$$

Then

$$
E(Z)=0
$$

and

$$
\operatorname{Var}(Z)=1.
$$

For sample data,

$$
z_i=\frac{x_i-\bar x}{s}
$$

measures distance from the sample mean in sample-SD units.

Standardization removes location and scale, enabling comparisons across variables with different units. It does not make a distribution normal and does not remove skewness or outliers.
  $mat_v3_standard_deviation_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'research_connection',
  'SD in Gaussian models, Chebyshev bounds and robust alternatives',
  $mat_v3_standard_deviation_300$
For a normal distribution,

$$
X\sim N(\mu,\sigma^2),
$$

the parameter $\sigma$ controls the entire horizontal scale. About 68%, 95% and 99.7% of probability lies within one, two and three SDs of the mean approximately.

These percentages are **not universal**.

Without normality, Chebyshev's inequality gives the weaker but distribution-free result

$$
P(|X-\mu|\ge k\sigma)\le\frac1{k^2}.
$$

Thus at least $1-1/k^2$ of probability lies within $k$ SDs whenever variance exists.

For heavy-tailed or contaminated data, robust alternatives include the interquartile range and median absolute deviation (MAD). Their resistance to extreme observations can be more appropriate when the scientific aim is typical spread rather than quadratic loss.
  $mat_v3_standard_deviation_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'counterexample',
  'Why ''within two SDs'' is not a universal 95% rule',
  $mat_v3_standard_deviation_400$
Consider a highly skewed or discrete distribution. There is no theorem stating that 95% of observations must fall within two standard deviations of the mean.

For a normal distribution the probability is approximately 95.45%.

For arbitrary distributions with finite variance, Chebyshev only guarantees at least

$$
1-\frac1{2^2}=0.75.
$$

Therefore using the empirical rule on non-normal data can seriously misstate tail probability.

A second mistake is to use SD for a Cauchy distribution. The Cauchy has no finite variance, so population SD is undefined even though any finite sample software will return a numerical sample SD.
  $mat_v3_standard_deviation_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'worked_example',
  'Worked standardization and scale-change example',
  $mat_v3_standard_deviation_500$
Suppose exam marks have mean 60 and SD 8.

A score of 76 has

$$
z=\frac{76-60}{8}=2.
$$

It is two SDs above the mean.

Now convert marks by

$$
Y=5X+10.
$$

The new mean is

$$
5(60)+10=310,
$$

and new SD is

$$
5(8)=40.
$$

The transformed score is 390 and its z-score remains

$$
\frac{390-310}{40}=2.
$$

Affine transformations preserve standardized position up to sign when the scaling factor is positive.
  $mat_v3_standard_deviation_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'computational_example',
  'R and Python lab: SD, standardization and robust comparison',
  $mat_v3_standard_deviation_600$
## R

```r
x <- c(2,3,4,5,6,30)

sd(x)
IQR(x)

z <- as.numeric(scale(x))
z

# robust MAD
mad(x)
```

## Python

```python
import numpy as np
from scipy.stats import median_abs_deviation

x=np.array([2,3,4,5,6,30],dtype=float)

np.std(x,ddof=1)
np.percentile(x,75)-np.percentile(x,25)

z=(x-x.mean())/x.std(ddof=1)
median_abs_deviation(x,scale="normal")
```

Compare the effect of removing the extreme value. SD changes much more than IQR/MAD, illustrating non-robustness.
  $mat_v3_standard_deviation_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'exam_strategy',
  'Standard deviation mastery set with solutions',
  $mat_v3_standard_deviation_700$
### 1. If variance is 49, what is SD?

$$
7.
$$

### 2. If $Y=-3X+4$ and $\operatorname{SD}(X)=2$, find $\operatorname{SD}(Y)$.

$$
|-3|(2)=6.
$$

### 3. Does z-scoring make data normal?

No. It changes only location and scale.

### 4. Distinguish SD and SE.

SD describes dispersion of observations; SE describes sampling uncertainty of an estimator.

### 5. Why can SD be misleading for multimodal data?

A single quadratic spread number does not reveal multiple clusters or shape.
  $mat_v3_standard_deviation_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_standard_deviation_800$
## Standard deviation is an interpretable scale parameter, not a probability rule

Standard deviation solves one of variance's communication problems: it returns squared dispersion to the original units. If blood pressure is measured in mmHg, its SD is in mmHg.

That convenience often causes overinterpretation.

### What one SD means

One SD is a unit of quadratic spread around the mean. It does not guarantee that a fixed percentage of observations lie within that distance.

For a normal distribution,

$$
P(|X-\mu|\le\sigma)\approx0.6827.
$$

For other distributions the percentage can be very different.

Chebyshev's inequality provides universal but weaker guarantees when variance exists.

### Standardization and comparability

The z-score

$$
Z=(X-\mu)/\sigma
$$

places values on a dimensionless scale with mean zero and variance one.

This allows comparisons across units and is fundamental in correlation, Gaussian tables, PCA and many machine-learning preprocessing pipelines.

But standardization leaves order, skewness and tail structure intact. A standardized exponential sample is still skewed.

### Population SD versus sample SD

Population SD is a parameter. Sample SD is a nonlinear estimator.

Unlike sample variance, sample SD is generally biased for $\sigma$ because

$$
E(\sqrt{S^2})\ne\sqrt{E(S^2)}
$$

by nonlinearity/Jensen effects.

Bias corrections exist under normal sampling, but routine reporting usually accepts the conventional sample SD for descriptive purposes.

### SD in measurement and reliability

Repeated measurements with SD $\sigma_m$ represent measurement noise only if repeated-measure assumptions justify that interpretation.

Observed variance often decomposes into biological, measurement, between-subject and within-subject components.

Thus an SD should always be attached to a clearly defined level of variation.

### Robustness

Because SD is inherited from squared deviations, it has unbounded sensitivity to extreme observations.

For skewed biomedical costs, income, reaction times or contaminated laboratory data, median and IQR/MAD may communicate typical variation more reliably.

The correct question is not "Should I always use SD or IQR?" It is "Which feature of variation is scientifically meaningful for this distribution and decision?"
  $mat_v3_standard_deviation_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_standard_deviation_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **standard deviation** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_standard_deviation_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_standard_deviation_1000$
## Sampling theory of the sample standard deviation

Even when $S^2$ is unbiased for $\sigma^2$, the square root

$$
S=\sqrt{S^2}
$$

is not generally unbiased for $\sigma$.

Under normal sampling,

$$
E(S)
=
c_4(n)\sigma,
$$

where

$$
c_4(n)
=
\sqrt{\frac{2}{n-1}}
\frac{
\Gamma(n/2)
}{
\Gamma((n-1)/2)
}.
$$

Because $c_4(n)<1$ for finite $n$, the ordinary sample SD is slightly downward biased.

The correction

$$
S/c_4(n)
$$

is unbiased for $\sigma$ under the exact normal model.

### Delta-method uncertainty

If an estimator $\hat v$ is approximately normal around $v=\sigma^2$, then for

$$
g(v)=\sqrt v,
$$

$$
g'(v)=\frac1{2\sqrt v}=\frac1{2\sigma}.
$$

The delta method gives approximately

$$
\operatorname{Var}(S)
\approx
\frac{1}{4\sigma^2}
\operatorname{Var}(S^2).
$$

Under normality and large $n$,

$$
\operatorname{Var}(S)
\approx
\frac{\sigma^2}{2n}.
$$

### Coefficient of variation

For positive measurements, relative dispersion is sometimes summarized by

$$
CV=\frac{\sigma}{\mu}.
$$

CV is dimensionless but meaningful only when zero has a scientifically meaningful origin and the mean is not near zero.

### Measurement science

SD can represent repeatability, between-subject heterogeneity or process noise depending on design. Variance components should be separated before interpreting a single pooled SD.

A reported SD without specifying its level of variation can therefore be statistically correct but scientifically ambiguous.
  $mat_v3_standard_deviation_1000$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'research_connection',
  'Standard deviation as scale, precision ingredient and variance-component output',
  $mat_v3_standard_deviation_1100$
Standard deviation is often introduced as “typical distance from the mean,” but that phrase is only heuristic.

The exact definition is the square root of variance:

$$
\sigma
=
\sqrt{
E[(X-\mu)^2]
}.
$$

It is a norm-like quadratic scale.

### Units and transformations

For

$$
Y=a+bX,
$$

$$
SD(Y)=|b|SD(X).
$$

The additive constant disappears because dispersion is translation invariant.

This makes SD compatible with physical unit changes.

### Normal calibration

For a Gaussian variable,

$$
P(|X-\mu|\le\sigma)\approx0.6827,
$$

$$
P(|X-\mu|\le2\sigma)\approx0.9545.
$$

These percentages are distribution-specific.

Chebyshev provides weaker universal guarantees:

$$
P(|X-\mu|\ge k\sigma)\le1/k^2.
$$

A statement such as “95% of values lie within two SD” therefore requires approximately normal structure, not merely finite variance.

### Repeatability and measurement error

In measurement science, an SD can quantify repeatability under a specified protocol.

But observed dispersion can decompose into several components:

$$
\sigma^2_{observed}
=
\sigma^2_{between}
+
\sigma^2_{within}
+
\sigma^2_{measurement}
$$

under suitable independent additive structures.

A single pooled SD can hide these layers.

### Standard deviation versus standard error

SD describes variability of observations.

SE describes variability of an estimator.

For an iid mean,

$$
SE(\bar X)=SD(X)/\sqrt n.
$$

Confusing these leads to misleading error bars and scientific statements.

### Standardisation

The standard score

$$
Z=\frac{X-\mu}{\sigma}
$$

has mean zero and variance one when moments exist.

Standardisation changes location and scale, not shape.

A highly skewed distribution remains highly skewed after z-scoring.

### High-dimensional scale

In multivariate data, each marginal SD ignores correlation. Mahalanobis geometry instead uses the full covariance matrix.

This is why univariate standardisation is only one step in multivariate distance analysis.
  $mat_v3_standard_deviation_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: standard deviation',
  $mat_v3_standard_deviation_1200$
### Problem 1

A variable measured in metres has SD 0.12 m. What is SD in centimetres?

**Solution:**

$$
0.12\times100=12\text{ cm}.
$$

### Problem 2

If all observations increase by 50, what happens to SD?

**Solution:** Nothing. Translation changes location but not deviations from the mean.

### Problem 3

A sample has SD 20 and $n=100$. Under iid sampling, estimate SE of the mean.

**Solution:**

$$
20/\sqrt{100}=2.
$$

### Problem 4

Why can two distributions with identical SD have very different tail risk?

**Solution:** SD is one second-moment summary; it does not determine shape or tail thickness.

### Problem 5

Under a normal model, why is sample SD slightly biased downward for population SD?

**Solution:** $S=\sqrt{S^2}$ is a nonlinear transformation, so $E(S)\ne\sqrt{E(S^2)}$; exact normal-theory correction involves the $c_4(n)$ factor.

### Problem 6

What is wrong with reporting mean ± SD as a confidence interval?

**Solution:** SD describes observation spread, not uncertainty in the mean. A confidence interval uses an SE and calibrated critical value.

### Problem 7

Explain why z-scoring does not “make data normal.”

**Solution:** It is only an affine transformation, preserving skewness and standardized distribution shape.
  $mat_v3_standard_deviation_1200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-deviation' or c2.name = 'Standard Deviation' order by case when c2.slug = 'standard-deviation' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_standard_deviation_1300$
Standard deviation is variance translated back to the original measurement scale.

That makes it easier to communicate, but its interpretation remains model-dependent.

## 1. Definition

For population variance $\sigma^2$,

$$
\sigma
=
\sqrt{\sigma^2}.
$$

For sample variance $S^2$,

$$
S=\sqrt{S^2}.
$$

The square root restores original units.

## 2. Geometry

Variance is mean squared distance from the mean.

Standard deviation is the square root of that average squared distance.

It is not literally the average absolute distance.

The phrase “typical distance” is therefore heuristic.

## 3. Transformation rules

For

$$
Y=a+bX,
$$

$$
SD(Y)
=
|b|SD(X).
$$

Adding a constant leaves SD unchanged.

Changing measurement unit rescales SD by the same factor.

## 4. Normal calibration

Under normality,

approximately 68% of observations lie within one SD and 95% within two SD.

These percentages are not universal.

For skewed or heavy-tailed distributions they can differ greatly.

Chebyshev's inequality provides a distribution-free bound when variance exists, but it is much weaker.

## 5. SD and individual variation

A large SD means observations vary substantially around the mean on the quadratic scale.

It does not mean estimates are imprecise.

A population can have SD 100 while a mean based on a million independent observations is estimated very precisely.

## 6. SD versus SE

Standard error is the SD of an estimator's sampling distribution.

For the iid mean,

$$
SE(\bar X)
=
\sigma/\sqrt n.
$$

Reporting SD when SE is required confuses biological/individual heterogeneity with parameter uncertainty.

## 7. Sample SD bias

Although $S^2$ with denominator $n-1$ is unbiased for $\sigma^2$, $S$ is generally biased for $\sigma$ because square root is nonlinear.

Under normal sampling,

$$
E(S)=c_4(n)\sigma.
$$

The bias becomes small as $n$ grows.

## 8. Coefficient of variation

For positive ratio-scale variables,

$$
CV=\frac{\sigma}{\mu}
$$

expresses relative dispersion.

CV becomes unstable when the mean is close to zero and is not meaningful when zero is arbitrary.

## 9. Measurement science

Observed SD can combine:

- biological variation;
- between-subject variation;
- within-subject variation;
- instrument error;
- batch effects.

Variance-component designs separate these sources.

## 10. Standardisation

Z-scoring

$$
Z=(X-\mu)/\sigma
$$

creates mean zero and SD one.

It does not create normality.

It also does not remove outliers or nonlinear relationships.

## 11. Robust alternatives

For strongly skewed data, median and IQR may better describe typical distributional behaviour.

But if the scientific estimand is a mean under squared loss, SD still has inferential relevance.

## 12. Final principle

SD is interpretable only relative to:

- the distribution;
- the population level;
- the measurement unit;
- the purpose of the analysis.

It should never be reported as a universal probability rule.
  $mat_v3_standard_deviation_1300$,
  1300,
  'draft',
  'masters',
  5,
  3,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Interquartile Range · interquartile-range
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'definition',
  'IQR as a quantile-based measure of central spread',
  $mat_v3_interquartile_range_100$
Let $Q_p$ denote the $p$-quantile. The interquartile range is

$$
IQR=Q_{0.75}-Q_{0.25}.
$$

It measures the width of the central 50% of the distribution.

Because it depends only on quartile positions, very extreme tail magnitudes have limited influence. This makes IQR substantially more robust than variance or SD.

![IQR](/academic/descriptive-dispersion-shape/interquartile-range.svg)

For finite samples, quartiles are not uniquely defined by one universal convention. Statistical packages interpolate between order statistics in different ways. Analysts should understand the convention used when exact numerical reproducibility matters.
  $mat_v3_interquartile_range_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'derivation',
  'Affine transformation and Tukey-fence construction',
  $mat_v3_interquartile_range_200$
For positive $a$ and constant $b$, quantiles satisfy

$$
Q_p(aX+b)=aQ_p(X)+b.
$$

Therefore

$$
IQR(aX+b)
=
aIQR(X).
$$

If $a<0$, lower and upper quantiles reverse, yielding

$$
IQR(aX+b)=|a|IQR(X).
$$

Tukey's conventional inner fences are

$$
Q_1-1.5IQR,
\qquad
Q_3+1.5IQR.
$$

Observations beyond them are often flagged in boxplots.

These are exploratory rules, not probability-law definitions of outliers. For a normal distribution, the fences are about 2.698 SDs from the mean, so even perfectly valid normal samples can contain flagged points.
  $mat_v3_interquartile_range_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'research_connection',
  'Order statistics, quantile asymptotics and robustness',
  $mat_v3_interquartile_range_300$
For iid observations, sample quantiles are functions of order statistics.

Under regularity with density $f$ positive at population quantile $q_p$,

$$
\sqrt n(\hat q_p-q_p)
\Rightarrow
N\left(
0,
\frac{p(1-p)}{f(q_p)^2}
\right).
$$

This reveals a key principle: quantile precision depends on density near the target quantile.

The IQR inherits asymptotic uncertainty from the joint distribution of $\hat Q_{.25}$ and $\hat Q_{.75}$.

Robustness is strong because changing a small fraction of extreme observations cannot arbitrarily move both quartiles. This contrasts with the sample mean and variance, whose influence is unbounded.
  $mat_v3_interquartile_range_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'counterexample',
  'Tukey fences are not universal error detectors',
  $mat_v3_interquartile_range_400$
In a strongly right-skewed but valid distribution, many legitimate observations can lie above

$$
Q_3+1.5IQR.
$$

Flagging them as “outliers” does not mean they are erroneous.

Conversely, a data-entry error may lie inside the fences if it is not extreme relative to a very dispersed sample.

Tukey fences are exploratory diagnostics. Decisions about exclusion require domain knowledge, provenance checks, sensitivity analyses and pre-specified rules where possible.
  $mat_v3_interquartile_range_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'worked_example',
  'Worked IQR and fence calculation',
  $mat_v3_interquartile_range_500$
Data:

$$
2,\ 3,\ 4,\ 5,\ 6,\ 7,\ 8,\ 20.
$$

Using a simple median-of-halves convention,

$$
Q_1=\frac{3+4}{2}=3.5,
$$

$$
Q_3=\frac{7+8}{2}=7.5.
$$

Thus

$$
IQR=4.
$$

Fences are

$$
3.5-1.5(4)=-2.5
$$

and

$$
7.5+1.5(4)=13.5.
$$

The value 20 is flagged. This is a prompt to investigate; it is not proof that 20 should be deleted.
  $mat_v3_interquartile_range_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'computational_example',
  'R and Python lab: quartile conventions and boxplot flags',
  $mat_v3_interquartile_range_600$
## R

```r
x <- c(2,3,4,5,6,7,8,20)

quantile(x, c(.25,.75))
IQR(x)
boxplot.stats(x)$out
```

## Python

```python
import numpy as np

x=np.array([2,3,4,5,6,7,8,20])

q1,q3=np.quantile(x,[.25,.75],method="linear")
iqr=q3-q1

lo=q1-1.5*iqr
hi=q3+1.5*iqr

x[(x<lo)|(x>hi)]
```

Compare alternative quantile methods in NumPy and note how small-sample quartiles can differ.
  $mat_v3_interquartile_range_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'exam_strategy',
  'IQR mastery set with solutions',
  $mat_v3_interquartile_range_700$
### 1. Why is IQR robust?

It depends on central order positions rather than squared magnitudes of extremes.

### 2. If all values are multiplied by 10, what happens to IQR?

It is multiplied by 10.

### 3. Is a boxplot outlier necessarily a data error?

No.

### 4. Why can two programs report slightly different IQRs?

They may use different finite-sample quantile interpolation conventions.

### 5. What distribution feature makes quantile estimates imprecise?

Low density near the target quantiles.
  $mat_v3_interquartile_range_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_interquartile_range_800$
## IQR is a robust scale based on probability position

The interquartile range measures the distance between the 25th and 75th percentiles. It therefore ignores exact magnitudes outside the central half when defining its endpoints.

This property gives it strong resistance to tail contamination.

### Quantiles are inverse-distribution objects

For CDF $F$, a population quantile can be defined as

$$
Q(p)=\inf\{x:F(x)\ge p\}.
$$

This definition remains meaningful for discontinuous distributions, although quantiles may not be unique under alternative conventions.

In continuous strictly increasing distributions,

$$
F(Q(p))=p.
$$

The IQR is then

$$
Q(.75)-Q(.25).
$$

### Relationship to normal SD

For $Z\sim N(0,1)$,

$$
Q(.75)\approx0.67449,
$$

so

$$
IQR\approx1.34898.
$$

Hence a robust normal-scale estimator is

$$
\hat\sigma\approx IQR/1.349.
$$

This conversion is model-dependent. It should not be applied automatically to skewed distributions.

### Breakdown and resistance

An extreme observation can be moved arbitrarily far without materially changing the central quartiles unless contamination reaches the quartile positions. This is very different from the sample variance, where one observation can drive the estimate arbitrarily high.

### Boxplots

A boxplot summarizes median, quartiles and conventional fences. It is excellent for comparative exploratory analysis, but its visual compactness can conceal multimodality or sample-size differences.

A group with 10 observations and one with 10,000 can have visually similar boxes but very different inferential precision.

### Quantile uncertainty

Sample quantiles are estimators. Their uncertainty depends on sample size and on density near each quantile. Sparse density around $Q_1$ or $Q_3$ yields unstable quartile estimates.

Bootstrap or asymptotic quantile methods can quantify uncertainty when inferential claims about IQR are needed.
  $mat_v3_interquartile_range_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_interquartile_range_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **interquartile range** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_interquartile_range_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_interquartile_range_1000$
## Quantile influence and asymptotic covariance

The $p$th quantile functional has influence function, under smooth positive density,

$$
IF(x;Q_p,F)
=
\frac{
p-I(x\le Q_p)
}{
f(Q_p)
}.
$$

Unlike the mean's influence function $x-\mu$, this is bounded in $x$. That boundedness explains the robustness of quantiles to arbitrarily extreme contamination.

For two quantiles $Q_p$ and $Q_q$ with $p<q$,

$$
\operatorname{Cov}(\hat Q_p,\hat Q_q)
\approx
\frac{
p(1-q)
}{
n f(Q_p)f(Q_q)
}.
$$

Therefore IQR uncertainty is not simply the sum of two independent quantile variances; their covariance matters.

### Breakdown perspective

The sample median has a 50% breakdown point. Quartiles have lower but still substantial resistance.

IQR itself remains stable under a meaningful fraction of tail contamination compared with SD, whose breakdown point is effectively zero: one observation can make it arbitrarily large.

### Efficiency trade-off

Under exact normal sampling, SD uses more metric information and is statistically efficient for Gaussian scale estimation.

IQR sacrifices some Gaussian-model efficiency for robustness.

This is a recurring statistical trade-off: robustness protects against model departures but can cost information under the ideal model.

### Quantile regression connection

Once quantiles are treated as population parameters rather than descriptive cut points, regression can model

$$
Q_Y(p\mid X)
$$

directly.

IQR can then become conditional:

$$
Q_Y(.75\mid X)-Q_Y(.25\mid X),
$$

allowing predictor-dependent robust spread modelling.
  $mat_v3_interquartile_range_1000$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'research_connection',
  'IQR, quantile geometry and robust scale estimation',
  $mat_v3_interquartile_range_1100$
The IQR is a functional of two quantiles:

$$
IQR(F)=Q_F(.75)-Q_F(.25).
$$

Unlike variance, it depends only on the ordering and probability position of observations.

### Transformation behaviour

For a strictly increasing transformation $g$,

$$
Q_{g(X)}(p)=g(Q_X(p)).
$$

Therefore

$$
IQR[g(X)]
=
g(Q_X(.75))-g(Q_X(.25)),
$$

which generally is not a simple multiple of the original IQR unless $g$ is affine.

This matters when interpreting IQR after logarithmic transformations.

### Normal calibration

For standard normal $Z$,

$$
Q(.75)\approx0.67449,
$$

so

$$
IQR\approx1.34898.
$$

A robust normal-scale estimator is therefore

$$
\hat\sigma_{IQR}
=
\frac{IQR}{1.34898}.
$$

It is less efficient than sample SD under exact Gaussian sampling but much less sensitive to tail contamination.

### Quantile uncertainty

For a smooth distribution with positive density at quantile $q_p$,

$$
\sqrt n(\hat q_p-q_p)
\Rightarrow
N\left(
0,
\frac{p(1-p)}{f(q_p)^2}
\right).
$$

Because $Q_1$ and $Q_3$ are correlated, IQR uncertainty depends on their joint asymptotic covariance.

Thus an IQR in a small sample is itself an uncertain estimate, not an exact population descriptor.

### Robustness

The IQR ignores exact magnitudes far outside the middle half.

One observation can make sample SD arbitrarily large, but cannot make the IQR arbitrarily large unless enough observations are contaminated to move quartile positions.

This robustness is valuable for skewed or contaminated data.

### Conditional IQR

Quantile regression allows modelling

$$
Q_Y(.75\mid X)-Q_Y(.25\mid X),
$$

so robust spread can vary with covariates.

This gives a distributional alternative to modelling only conditional mean and variance.
  $mat_v3_interquartile_range_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: IQR',
  $mat_v3_interquartile_range_1200$
### Problem 1

For sorted data

$$
1,2,3,4,5,6,7,8,
$$

different software may produce slightly different quartiles. Why?

**Solution:** Sample quantiles require interpolation conventions. Population quantiles are defined through the CDF, but finite-sample implementations differ.

### Problem 2

If $Q_1=12$ and $Q_3=20$, find IQR.

**Solution:** 8.

### Problem 3

Under approximate normality, convert IQR 13.49 to a robust estimate of SD.

**Solution:**

$$
13.49/1.349\approx10.
$$

### Problem 4

Why does one value changing from 100 to 1,000,000 often leave IQR unchanged?

**Solution:** Once it remains beyond the upper quartile position, its magnitude does not affect the quartile order positions.

### Problem 5

Is the “1.5 IQR rule” a formal probability theorem?

**Solution:** No. It is a boxplot convention. The fraction flagged depends on the underlying distribution.

### Problem 6

Why should a boxplot show sample size or be accompanied by it?

**Solution:** Two identical boxes can arise from very different sample sizes and therefore very different uncertainty.
  $mat_v3_interquartile_range_1200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'interquartile-range' or c2.name = 'Interquartile Range' order by case when c2.slug = 'interquartile-range' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_interquartile_range_1300$
The interquartile range is a robust measure of central spread based on quantiles rather than squared deviations.

## 1. Population quantiles

For CDF $F$,

$$
Q(p)=\inf\{x:F(x)\ge p\}.
$$

The first and third quartiles are

$$
Q_1=Q(.25),
\qquad
Q_3=Q(.75).
$$

The IQR is

$$
Q_3-Q_1.
$$

## 2. Interpretation

The IQR spans the middle 50% of probability mass.

It does not mean 50% of observations are exactly uniformly spread inside that interval.

It is simply the distance between two probability-position cut points.

## 3. Robustness

Because only quartile order positions matter, extreme tail magnitudes have limited influence.

One observation can make variance arbitrarily large but often leaves IQR unchanged.

This makes IQR valuable in skewed, heavy-tailed or contaminated data.

## 4. Sample quantile conventions

Finite-sample quartiles are not uniquely defined.

Software may interpolate order statistics differently.

For small $n$, two programs can report slightly different IQRs without either being “wrong.”

Reproducible analysis should document the quantile convention when exact values matter.

## 5. Normal calibration

For $Z\sim N(0,1)$,

$$
IQR
\approx1.34898.
$$

Hence

$$
\sigma
\approx
IQR/1.349
$$

under normality.

This is a robust Gaussian scale estimator.

The conversion should not be applied blindly to skewed distributions.

## 6. Boxplots

The classical Tukey boxplot uses fences

$$
Q_1-1.5IQR
$$

and

$$
Q_3+1.5IQR.
$$

Points outside are flagged for investigation, not automatically labelled erroneous.

The 1.5 constant is a convention rather than a universal theorem.

## 7. Transformation

Quantiles are equivariant under increasing transformations:

$$
Q_{g(X)}(p)=g(Q_X(p)).
$$

But IQR itself does not transform linearly unless $g$ is affine.

This matters for log-transformed data.

## 8. Sampling uncertainty

Sample quartiles are estimators.

For smooth density,

$$
Var(\hat Q_p)
\approx
\frac{
p(1-p)
}{
n f(Q_p)^2
}.
$$

Sparse density around a quartile makes it unstable.

## 9. IQR versus SD

IQR is robust but less efficient under exact normality.

SD uses all metric information but is highly sensitive to tails.

The choice reflects a robustness-efficiency trade-off.

## 10. Conditional spread

Quantile regression can model

$$
Q_Y(.75\mid X)-Q_Y(.25\mid X),
$$

allowing robust spread to vary with predictors.

This goes beyond one global descriptive IQR.

## 11. Final principle

IQR is not simply “the spread to use when data are non-normal.”

It is a specific robust estimand of central dispersion whose usefulness depends on whether the middle-half width answers the scientific question.
  $mat_v3_interquartile_range_1300$,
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
-- Skewness · skewness
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'definition',
  'Skewness as standardized third central moment',
  $mat_v3_skewness_100$
When the third central moment exists, population skewness is

$$
\gamma_1
=
\frac{E[(X-\mu)^3]}{\sigma^3}.
$$

The cube preserves sign: observations above the mean contribute positively and observations below contribute negatively.

Positive skewness often corresponds to a long right tail; negative skewness to a long left tail.

![Skewness](/academic/descriptive-dispersion-shape/skewness.svg)

Skewness is not simply “mean greater than median.” That ordering is a common heuristic for unimodal distributions, not a theorem valid for every distribution.
  $mat_v3_skewness_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'derivation',
  'Transformation properties of moment skewness',
  $mat_v3_skewness_200$
Let

$$
Y=aX+b.
$$

Then

$$
Y-EY=a(X-EX).
$$

The third central moment transforms as

$$
E[(Y-EY)^3]
=
a^3E[(X-EX)^3].
$$

The SD transforms as

$$
\sigma_Y=|a|\sigma_X.
$$

Therefore

$$
\gamma_1(Y)
=
\frac{a^3}{|a|^3}\gamma_1(X)
=
\operatorname{sign}(a)\gamma_1(X).
$$

Positive scaling and translation leave skewness unchanged. Reflecting the scale reverses its sign.
  $mat_v3_skewness_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'research_connection',
  'Sampling skewness, finite moments and robust alternatives',
  $mat_v3_skewness_300$
Sample skewness estimators differ in finite-sample bias corrections.

Moment skewness can be unstable because it depends on cubed deviations. Heavy tails strongly amplify extreme observations.

If

$$
E|X|^3=\infty,
$$

population moment skewness is not well defined.

Quantile-based alternatives use quartiles, for example Bowley skewness:

$$
\frac{Q_3+Q_1-2Q_2}{Q_3-Q_1}.
$$

This is more robust but measures a different aspect of asymmetry.

Skewness should therefore be interpreted alongside plots, quantiles and substantive knowledge rather than treated as a complete distribution descriptor.
  $mat_v3_skewness_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'counterexample',
  'Why mean-median ordering does not define skewness',
  $mat_v3_skewness_400$
It is possible to construct distributions where mean exceeds median while moment skewness is negative, or where mean equals median despite asymmetric shape.

The mean and median summarize location; skewness concerns the shape and weighting of tails.

Mixtures are especially capable of violating simple heuristics.

Therefore statements such as

> mean > median, so the distribution is positively skewed

should be treated as suggestive visual shorthand, not a mathematical definition.
  $mat_v3_skewness_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'worked_example',
  'Worked moment-skewness interpretation',
  $mat_v3_skewness_500$
Suppose centered observations are approximately

$$
-2,\ -1,\ 0,\ 1,\ 6.
$$

Cubed deviations are

$$
-8,\ -1,\ 0,\ 1,\ 216.
$$

The large positive tail dominates the third moment, producing positive skewness.

If the largest observation were reflected to $-6$, the sign would reverse.

This illustrates why third-moment skewness is highly sensitive to tail magnitude.
  $mat_v3_skewness_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'computational_example',
  'R and Python lab: moment and quantile skewness',
  $mat_v3_skewness_600$
## R

```r
set.seed(2)
x <- rlnorm(1000,0,.7)

hist(x, breaks=40)

# package example
library(e1071)
skewness(x, type=2)

q <- quantile(x,c(.25,.5,.75))
(q[3]+q[1]-2*q[2])/(q[3]-q[1])
```

## Python

```python
import numpy as np
from scipy.stats import skew

rng=np.random.default_rng(2)
x=rng.lognormal(0,.7,1000)

skew(x,bias=False)

q1,med,q3=np.quantile(x,[.25,.5,.75])
bowley=(q3+q1-2*med)/(q3-q1)
```

Compare both measures after adding a single enormous value.
  $mat_v3_skewness_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'exam_strategy',
  'Skewness mastery with solutions',
  $mat_v3_skewness_700$
### 1. What moment defines classical skewness?

The standardized third central moment.

### 2. What happens under $Y=-X$?

Skewness changes sign.

### 3. Why is skewness more sensitive to tails than variance?

It uses cubed rather than squared deviations.

### 4. Can skewness be undefined?

Yes, when required moments do not exist.

### 5. Why inspect a histogram as well?

One scalar cannot reveal multimodality, discrete structure or where asymmetry occurs.
  $mat_v3_skewness_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_skewness_800$
## Skewness is about asymmetry, but there is no single universal asymmetry parameter

Classical moment skewness uses the standardized third central moment. Its cubic weighting gives tail direction a sign and gives large deviations enormous influence.

### Symmetry

If a distribution is symmetric about $\mu$ and the third moment exists, then

$$
E[(X-\mu)^3]=0.
$$

So symmetry implies zero moment skewness.

The converse is false: zero third central moment does not guarantee symmetry. Carefully constructed asymmetric distributions can have cancelling third moments.

### Multiple definitions

Moment skewness is only one option.

Pearson coefficients use relationships among mean, median and mode.

Bowley skewness uses quartiles.

Medcouple is a robust order-based measure.

These quantities answer different questions about asymmetry and need not agree.

### Transformation effects

A nonlinear monotone transformation can dramatically alter skewness.

Taking logarithms of a positive right-skewed variable often reduces asymmetry, but transformation changes interpretation and should be scientifically motivated.

### Sampling properties

Sample skewness is noisy in small samples. Because its numerator uses cubed deviations and its denominator depends on estimated variance, sampling distributions can be highly variable under heavy tails.

A reported value such as 0.8 should not be treated as a precise population property without uncertainty or adequate sample size.

### Why skewness matters

Skewness affects:

- mean versus median interpretation;
- tail probabilities;
- normal approximations;
- regression residual assumptions;
- choice of transformation;
- robustness of mean/SD summaries.

But it is not itself a diagnostic verdict. A skewed distribution may be exactly what the science predicts, such as waiting times, costs or concentrations.
  $mat_v3_skewness_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_skewness_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **skewness** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_skewness_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_skewness_1000$
## Skewness through cumulants and transformation asymptotics

If moments exist, the first three cumulants are

$$
\kappa_1=\mu,
\qquad
\kappa_2=\sigma^2,
\qquad
\kappa_3=E[(X-\mu)^3].
$$

Moment skewness is

$$
\gamma_1=\frac{\kappa_3}{\kappa_2^{3/2}}.
$$

Cumulants add for independent sums. Thus for iid variables,

$$
\kappa_3\left(\sum_{i=1}^nX_i\right)
=
n\kappa_3(X),
$$

while variance is $n\sigma^2$.

The standardized skewness of the sum is therefore

$$
\gamma_1\left(\sum X_i\right)
=
\frac{n\kappa_3}
{(n\sigma^2)^{3/2}}
=
\frac{\gamma_1(X)}{\sqrt n}.
$$

This gives a quantitative explanation for why normalized sums become increasingly symmetric under CLT conditions.

### Edgeworth expansion

The first correction to a normal approximation often contains skewness:

$$
P(Z_n\le z)
\approx
\Phi(z)
+
\frac{\gamma_1}{6\sqrt n}
(1-z^2)\phi(z)
+\cdots.
$$

Thus skewness affects the finite-sample error of Gaussian approximations.

### Transformation selection

A log transform can reduce right skew for multiplicative positive data, but the optimal transformation depends on mechanism.

Box-Cox transformations estimate a power parameter, while generalized linear models can model skewed outcomes without transforming them to approximate normality.

### Sample skewness tests

Formal tests of skewness or normality can become hypersensitive in large samples. Shape diagnostics should be judged by consequences for the target analysis rather than a universal significance threshold.
  $mat_v3_skewness_1000$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'research_connection',
  'Skewness, cumulants, finite-sample normal approximations and robust alternatives',
  $mat_v3_skewness_1100$
The standardized third central moment

$$
\gamma_1
=
\frac{
E[(X-\mu)^3]
}{
\sigma^3
}
$$

is one definition of population skewness.

It is sensitive to tail magnitude because deviations are cubed.

### Cumulants

The third cumulant equals the third central moment:

$$
\kappa_3=E[(X-\mu)^3].
$$

For independent variables, cumulants add.

For iid sums,

$$
\kappa_3\left(\sum X_i\right)=n\kappa_3(X),
$$

while variance scales as $n$.

Therefore standardized skewness of the sum shrinks:

$$
\gamma_{1,\sum}
=
\gamma_1/\sqrt n.
$$

This gives a precise route by which sums become increasingly symmetric under finite-moment conditions.

### Edgeworth correction

A first-order Edgeworth approximation to a standardized mean includes a skewness term of order $1/\sqrt n$.

Therefore skewness helps determine how quickly a Gaussian approximation becomes accurate.

### Sample skewness instability

Because sample skewness estimates a third moment divided by an estimated SD cubed, it can be unstable in small or heavy-tailed samples.

One extreme observation can change it dramatically.

Robust alternatives based on quartiles or medcouple measure different notions of asymmetry.

### Asymmetry versus transformation

A right-skewed positive variable may become approximately symmetric on a log scale.

But transformation changes the estimand.

Mean log income and log mean income answer different questions.

A transformation should improve the modelling target, not merely make a histogram aesthetically normal.
  $mat_v3_skewness_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: skewness',
  $mat_v3_skewness_1200$
### Problem 1

Does symmetry imply zero moment skewness?

**Solution:** Yes, when the third moment exists.

### Problem 2

Does zero moment skewness imply symmetry?

**Solution:** No. Asymmetric distributions can have cancelling third central moments.

### Problem 3

Why is sample skewness sensitive to extreme values?

**Solution:** Deviations are cubed and then standardised by a scale estimate.

### Problem 4

A distribution is strongly right-skewed. Must mean exceed median?

**Solution:** Often, but not as a mathematical necessity for every possible distribution.

### Problem 5

Why can skewness matter to a CLT approximation even if the CLT eventually holds?

**Solution:** It affects finite-sample convergence rate; Edgeworth/Berry-type corrections depend on higher moments.

### Problem 6

Give a reason to prefer a gamma GLM over log-transforming a skewed positive outcome.

**Solution:** The GLM can model the mean on the original outcome scale with an appropriate variance structure; transformation changes interpretation and may complicate back-transformation.
  $mat_v3_skewness_1200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'skewness' or c2.name = 'Skewness' order by case when c2.slug = 'skewness' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_skewness_1300$
Skewness describes asymmetry, but asymmetry is not captured by one universal number.

## 1. Moment skewness

When the third moment exists,

$$
\gamma_1
=
\frac{
E[(X-\mu)^3]
}{
\sigma^3
}.
$$

Cubing preserves the sign of deviations while magnifying extreme values.

Positive values often indicate a longer/heavier right tail.

Negative values often indicate a longer/heavier left tail.

## 2. Symmetry

If a distribution is symmetric around $\mu$ and the third moment exists,

$$
\gamma_1=0.
$$

The converse is false.

Zero third central moment does not guarantee symmetry.

## 3. Mean-median heuristics

In many right-skewed unimodal distributions,

$$
mean>median.
$$

But this is not a theorem.

Mixtures and unusual shapes can violate simple ordering rules.

Distribution plots remain essential.

## 4. Other skewness measures

Bowley skewness uses quartiles:

$$
\frac{
Q_3+Q_1-2Q_2
}{
Q_3-Q_1
}.
$$

This is more robust to extreme tails.

The medcouple is another robust asymmetry measure.

Different skewness measures can disagree because they weight different parts of the distribution.

## 5. Sample skewness

Estimating a third moment is noisy.

Small samples can produce unstable sample skewness, especially under heavy tails.

Formal normality or skewness tests can also become overly sensitive in huge samples.

Practical consequences matter more than achieving a p-value above a normality threshold.

## 6. Sums and cumulants

Third cumulants add under independence.

For iid sums, standardised skewness decreases like

$$
1/\sqrt n.
$$

This is one reason sampling distributions of averages become more symmetric.

## 7. CLT approximation error

Berry–Esseen and Edgeworth theory show that higher moments influence finite-sample normal approximation.

A strongly skewed population may require larger $n$ for accurate tail inference.

## 8. Transformations

Log, square-root or Box-Cox transformations can alter skewness.

But transformation changes interpretation.

A model should not be transformed solely to make a histogram look symmetric if the target is more meaningful on the original scale.

## 9. GLMs versus transformation

Positive skewed outcomes can sometimes be modelled with gamma or inverse-Gaussian GLMs.

This preserves an original-scale mean target while using a non-normal conditional distribution.

## 10. Mixtures

Skewness can reflect hidden subgroup mixing rather than one homogeneous skewed process.

A single skewness number cannot distinguish these mechanisms.

## 11. Final principle

Skewness is a diagnostic feature, not a verdict.

It matters because it affects summary interpretation, robustness and finite-sample approximations.

The right response depends on why the distribution is asymmetric and which estimand matters.
  $mat_v3_skewness_1300$,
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
-- Outliers · outliers
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'definition',
  'What an outlier is—and what it is not',
  $mat_v3_outliers_100$
An outlier is an observation unusually distant from the pattern expected under a chosen reference model or descriptive framework.

That definition is deliberately conditional. A point can be extreme under one model and ordinary under another.

An outlier is **not automatically**:

- a data-entry error;
- an observation that should be removed;
- influential in a fitted model;
- evidence of fraud;
- impossible under the population.

![Outlier investigation](/academic/descriptive-dispersion-shape/outliers.svg)

Useful distinctions include:

**data error** — value is wrong because of recording, coding or measurement failure;

**valid extreme** — unusual but genuine member of the target population;

**novelty** — belongs to a different or new population;

**influential point** — materially changes a fitted estimator/model;

**high leverage** — unusual predictor configuration in regression.

These concepts overlap but are not identical.
  $mat_v3_outliers_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'application',
  'Univariate rules: z-scores, IQR fences and model assumptions',
  $mat_v3_outliers_200$
A standardized score

$$
z_i=\frac{x_i-\bar x}{s}
$$

is often used to flag observations beyond a chosen threshold.

This can be misleading because $\bar x$ and $s$ are themselves sensitive to extremes.

Tukey fences

$$
Q_1-1.5IQR,\qquad Q_3+1.5IQR
$$

are more robust but remain exploratory.

Model-based diagnostics may be preferable when a distributional model is explicit. For normal data, tail probabilities can quantify extremeness, but repeated screening across many observations requires multiplicity awareness.

Thresholds should never substitute for checking data provenance and scientific plausibility.
  $mat_v3_outliers_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'research_connection',
  'Robust statistics, masking, swamping and multivariate outliers',
  $mat_v3_outliers_300$
Classical estimators such as the mean and variance have unbounded influence under contamination.

Robust methods limit the effect of extreme observations through median/quantile methods, trimmed estimators, Huber losses or high-breakdown procedures.

**Masking** occurs when several outliers distort the center/spread enough that they no longer appear unusual.

**Swamping** occurs when valid observations are incorrectly flagged because outliers distort the reference fit.

In multivariate data, coordinate-wise screening can miss observations that are individually ordinary on every variable but unusual in combination. Mahalanobis distance uses covariance geometry:

$$
D^2=(x-\mu)^\top\Sigma^{-1}(x-\mu),
$$

but classical mean/covariance estimates can themselves be contaminated, motivating robust covariance methods.
  $mat_v3_outliers_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'derivation',
  'Mahalanobis distance and covariance-standardized extremeness',
  $mat_v3_outliers_400$
For multivariate observation $x\in\mathbb R^p$ with center $\mu$ and positive-definite covariance $\Sigma$, define squared Mahalanobis distance

$$
D^2(x)
=
(x-\mu)^\top\Sigma^{-1}(x-\mu).
$$

Why this form? Let

$$
Z=\Sigma^{-1/2}(X-\mu).
$$

Then

$$
E(Z)=0
$$

and

$$
\operatorname{Cov}(Z)=I.
$$

Euclidean squared distance in whitened coordinates is

$$
\|Z\|^2
=
(X-\mu)^\top\Sigma^{-1}(X-\mu).
$$

Thus Mahalanobis distance measures extremeness after accounting for scale and correlation.

Under an exact multivariate normal model with known parameters,

$$
D^2\sim\chi^2_p.
$$

This gives a model-based reference distribution. With estimated center/covariance, finite-sample calibration changes. More importantly, classical estimates can be distorted by contamination, motivating robust covariance estimators.

The derivation shows why multivariate outlier detection cannot be reduced to checking each coordinate separately: an unusual *combination* of ordinary marginal values can have large covariance-standardized distance.
  $mat_v3_outliers_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'counterexample',
  'Why automatic deletion can create bias',
  $mat_v3_outliers_500$
Suppose very high blood pressures are valid measurements from patients at greatest clinical risk.

Deleting them because they lie beyond a boxplot fence changes the target population and can systematically underestimate both mean risk and the exposure-outcome relationship.

Similarly, removing large residuals after looking at an outcome can make standard errors and p-values anti-conservative because the analysis becomes data-dependent.

A principled workflow separates:

1. data-quality correction;
2. pre-specified exclusion criteria;
3. robust primary analysis where appropriate;
4. sensitivity analysis with and without contested observations;
5. transparent reporting.
  $mat_v3_outliers_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'worked_example',
  'Outlier triage case study',
  $mat_v3_outliers_600$
A laboratory dataset contains a biomarker value of 950 when most values lie between 20 and 80.

Do not delete it immediately.

Check:

1. Was the unit recorded correctly?
2. Was a decimal point misplaced?
3. Does the instrument have an upper calibration range?
4. Is the sample ID correct?
5. Could the patient genuinely have an extreme disease state?
6. Is 950 duplicated in source records?
7. How do analyses change with robust methods or sensitivity exclusion?

If source verification shows the actual value was 95, correct it and document the audit trail.

If 950 is genuine, the analysis should usually retain it unless the scientific target excludes such patients.
  $mat_v3_outliers_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'computational_example',
  'R and Python lab: flag, inspect and sensitivity-analyse',
  $mat_v3_outliers_700$
## R

```r
x <- c(rnorm(100), 8)

q <- quantile(x,c(.25,.75))
iqr <- diff(q)
flag_iqr <- x < q[1]-1.5*iqr | x > q[2]+1.5*iqr

which(flag_iqr)

# compare classical and robust summaries
c(mean=mean(x), median=median(x), sd=sd(x), IQR=IQR(x))
```

## Python

```python
import numpy as np

rng=np.random.default_rng(3)
x=np.r_[rng.normal(size=100),8]

q1,q3=np.quantile(x,[.25,.75])
iqr=q3-q1

flag=(x<q1-1.5*iqr)|(x>q3+1.5*iqr)

np.where(flag)[0]

print(x.mean(),np.median(x),x.std(ddof=1),iqr)
```

Then repeat the primary analysis with a robust estimator rather than simply dropping the flag.
  $mat_v3_outliers_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'exam_strategy',
  'Outlier mastery set with solutions',
  $mat_v3_outliers_800$
### 1. Is every extreme value an error?

No.

### 2. What is masking?

Multiple outliers distort the reference fit so some extremes no longer appear unusual.

### 3. What is swamping?

Valid observations are incorrectly flagged as outliers.

### 4. Why can z-scores fail under contamination?

The mean and SD used in the z-score are themselves sensitive to extremes.

### 5. What is the preferred response to a plausible valid extreme?

Retain it, use suitable modelling/robustness methods, and perform sensitivity analysis rather than automatic deletion.
  $mat_v3_outliers_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_outliers_900$
## Outlier analysis is a scientific investigation, not a deletion algorithm

The word "outlier" compresses several distinct phenomena into one label.

A value can be extreme because the subject is genuinely unusual, because the measurement failed, because the observation comes from another population, because the model is wrong, or because high-dimensional geometry makes an ordinary-looking coordinate combination unusual.

### Reference model dependence

A point cannot be called statistically extreme without a reference.

A value of 180 cm is ordinary for adult height but extreme for infant height. A large residual under a straight-line model may disappear after a scientifically justified nonlinear term is added.

Thus outlier detection is partly model criticism.

### Influence versus extremeness

In regression, a point can have a large residual but little leverage, or high leverage with a tiny residual.

Influence concerns change in the fitted target if the observation is perturbed or deleted.

This distinction is essential because deleting every large residual may have little effect while deleting one high-leverage point can radically change a slope.

### Robust inference

Robust procedures reduce reliance on a binary keep/delete decision.

Median, trimmed means, M-estimators, quantile regression and robust covariance estimators can preserve valid extreme observations while limiting their domination of an analysis.

### Data governance

For suspected errors, the correct action is to trace source data, units, coding, timestamps and instrument logs.

Corrections should be auditable.

If no error is established, silently changing or deleting the observation is scientifically inappropriate.

### Sensitivity analysis

A transparent analysis may report:

- primary analysis under pre-specified rules;
- robust alternative;
- influence diagnostics;
- analysis excluding a contested point;
- rationale for any correction or exclusion.

Agreement across analyses strengthens confidence; disagreement reveals dependence of conclusions on modelling choices.
  $mat_v3_outliers_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_outliers_1000$
Use this concept as an oral/written examination topic.

1. State the central definition for **outliers** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_v3_outliers_1000$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_outliers_1100$
## Influence functions and contamination neighborhoods

Robust statistics formalizes sensitivity using a contamination model

$$
F_\varepsilon
=
(1-\varepsilon)F+\varepsilon\Delta_x,
$$

where a small fraction $\varepsilon$ of the population is replaced by a point mass at $x$.

The influence function of estimator functional $T$ is

$$
IF(x;T,F)
=
\left.
\frac{\partial}{\partial\varepsilon}
T(F_\varepsilon)
\right|_{\varepsilon=0}.
$$

For the mean,

$$
IF(x;\mu,F)=x-\mu,
$$

which is unbounded.

For the median under smooth positive density at the median, the influence function is bounded.

This gives a rigorous reason the mean is highly sensitive to arbitrarily extreme contamination while the median is locally robust.

### Breakdown point

Influence examines infinitesimal contamination. Breakdown asks how much contamination can drive an estimator arbitrarily far.

The sample mean has breakdown approximately $1/n$.

The sample median approaches 50%.

### Robust regression

Least squares can be dominated by vertical outliers and high-leverage points.

Huber regression bounds residual influence but may still be vulnerable to leverage.

High-breakdown regression methods such as least trimmed squares address more severe contamination but trade efficiency and computational simplicity.

### Outlier probabilities in large datasets

Even under a perfect model, large datasets naturally contain extreme points.

For independent standard normal observations, the expected number beyond $|Z|>3$ is approximately

$$
0.0027n.
$$

At $n=100{,}000$, hundreds of three-SD observations are expected.

Thus "three SDs away" cannot be interpreted as proof of error without considering multiplicity and sample size.
  $mat_v3_outliers_1100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'research_connection',
  'Outliers in multivariate, regression and high-dimensional settings',
  $mat_v3_outliers_1200$
An outlier is not an intrinsic label attached to an observation. It is a statement relative to a model, reference distribution or scientific expectation.

### Multivariate extremeness

An observation can look ordinary on every marginal variable yet be unusual jointly.

Mahalanobis distance measures covariance-standardised extremeness:

$$
D_i^2
=
(x_i-\mu)^\top
\Sigma^{-1}
(x_i-\mu).
$$

Under a multivariate normal model with known parameters,

$$
D^2\sim\chi^2_p.
$$

But classical $\mu$ and $\Sigma$ are themselves sensitive to outliers, motivating robust covariance estimators.

### Regression

Three concepts should be separated.

**Residual:** unusual outcome conditional on predictors.

**Leverage:** unusual predictor configuration.

**Influence:** change in fitted result caused by an observation.

Cook's distance combines residual magnitude and leverage to approximate influence on fitted coefficients.

A high-leverage point can be influential even with a moderate residual.

### Multiple-testing perspective

In a dataset with 100,000 independent normal observations, one should expect many apparently extreme z-scores.

For $|Z|>3$,

$$
P(|Z|>3)\approx0.0027,
$$

so hundreds may occur under the model.

“More than 3 SD away” is therefore not proof of data error.

### Robust estimators

Robust location, scale and regression methods reduce the need for binary deletion decisions.

But robust methods do not justify ignoring data provenance. A coding error should be corrected, not merely downweighted.

### Scientific workflow

For every extreme observation ask:

1. Is the value physically/logically possible?
2. Is the unit correct?
3. Is it a duplicate or transcription error?
4. Does the model omit structure?
5. Is the observation scientifically important?
6. Does the conclusion depend materially on it?

Sensitivity analysis is usually more defensible than silent removal.
  $mat_v3_outliers_1200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: outliers',
  $mat_v3_outliers_1300$
### Case 1 — extreme but valid

A patient has systolic blood pressure 220 mmHg.

It is unusual but physiologically possible.

**Action:** verify measurement/provenance; do not automatically delete.

### Case 2 — impossible unit

Weight is recorded as 7,000 kg.

**Action:** investigate unit/coding error.

### Case 3 — regression leverage

A predictor $X$ ranges 0–10 for 99 observations, with one observation at $X=100$ lying almost exactly on the fitted line.

Its residual may be small but leverage is enormous.

**Lesson:** residual outlier and influential point are different concepts.

### Problem 4

Why can classical Mahalanobis distance fail in contaminated data?

**Solution:** Mean and covariance used to calculate the distance can themselves be pulled toward the outliers.

### Problem 5

What is the conceptual difference between deleting an error and excluding a valid influential observation?

**Solution:** Correcting an error restores intended data; excluding a valid observation changes the target/sample and requires scientific justification.

### Problem 6

Why should sensitivity analysis be pre-specified when possible?

**Solution:** Post hoc exclusion based on whether conclusions improve creates researcher degrees of freedom and selective inference.
  $mat_v3_outliers_1300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'outliers' or c2.name = 'Outliers' order by case when c2.slug = 'outliers' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_outliers_1400$
An outlier is an observation whose behaviour is unusual relative to a reference model or scientific expectation.

The definition is inherently contextual.

## 1. No universal cut-off

A z-score of 3 may be extreme in a small dataset but expected many times in a dataset with millions of observations.

Thresholds such as 1.5 IQR or 3 SD are screening devices, not automatic deletion rules.

## 2. Data error versus valid extreme

The first distinction is provenance.

Possible causes include:

- data-entry error;
- unit mismatch;
- sensor failure;
- duplicate;
- legitimate rare case;
- new subgroup;
- model misspecification.

Only the first categories justify correction/deletion as errors.

## 3. Univariate outliers

A univariate rule examines one variable at a time.

But unusual values may be perfectly valid and scientifically important.

Removing them because they harm normality can bias analysis.

## 4. Multivariate outliers

An observation can be ordinary on every coordinate but unusual jointly.

Mahalanobis distance uses covariance structure:

$$
D^2
=
(x-\mu)^\top
\Sigma^{-1}
(x-\mu).
$$

Under exact multivariate normality with known parameters,

$$
D^2\sim\chi^2_p.
$$

## 5. Regression residuals

A large residual means the observed outcome differs strongly from model prediction.

This is an outcome-space anomaly conditional on predictors.

## 6. Leverage

Leverage measures how unusual a predictor vector is relative to the design.

In linear regression,

$$
h_{ii}
$$

is the diagonal of the hat matrix.

High leverage does not imply a large residual.

## 7. Influence

Influence asks how much the fitted model changes if an observation is perturbed or removed.

Cook's distance, DFBETAs and deletion diagnostics quantify different aspects.

A point can be high-leverage but non-influential if it lies exactly on the model trend.

## 8. Robust estimation

Robust estimators reduce sensitivity without requiring binary delete/keep decisions.

Examples:

- median/MAD;
- Huber M-estimation;
- quantile regression;
- robust covariance;
- least trimmed squares.

## 9. High-dimensional issues

In high dimension, distances concentrate and covariance estimation becomes difficult.

Classical outlier rules can break down when $p$ is large relative to $n$.

Regularised or robust high-dimensional methods may be needed.

## 10. Multiple-testing logic

If thousands of residuals are examined, some will look extreme by chance.

A diagnostic should consider the number of opportunities for extremeness.

## 11. Sensitivity analysis

A transparent analysis compares conclusions:

- with all data;
- under robust estimation;
- after correcting confirmed errors;
- after pre-specified exclusion rules.

If one valid observation determines the scientific conclusion, that dependence should be reported.

## 12. Final principle

Outlier analysis is not data cleaning by threshold.

It is model criticism plus data provenance.

The goal is to understand why an observation is unusual and what its presence implies for the target analysis.
  $mat_v3_outliers_1400$,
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
