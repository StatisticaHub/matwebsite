begin;

-- ================================================================
-- MAT DEEP CONTENT V2 — CATEGORICAL DATA ANALYSIS
-- Full draft replacement for the listed concepts.
-- Non-draft content is preserved.
-- ================================================================

delete from public.academic_content_blocks
where lifecycle_status='draft'
  and concept_id in (
    select id from public.academic_concepts
    where slug in (
      'two-way-contingency-table', 'chi-square-independence', 'odds', 'odds-ratio', 'logistic-regression-coefficient'
    )
  );

delete from public.academic_learning_objectives
where concept_id in (
  select id from public.academic_concepts
  where slug in (
    'two-way-contingency-table', 'chi-square-independence', 'odds', 'odds-ratio', 'logistic-regression-coefficient'
  )
);

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define joint, marginal and conditional cell probabilities and their sample analogues.',
  'understand',
  10
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compute row/column proportions and choose denominators based on conditioning statements.',
  'apply',
  20
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Characterize independence by factorization of joint probabilities.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect contingency-table counts to multinomial and product-multinomial sampling schemes.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compute risk differences, risk ratios and odds ratios in 2x2 tables.',
  'apply',
  50
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use Pearson, standardized and deviance residuals for cell-level diagnostics.',
  'analyse',
  60
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Recognise Simpson''s paradox, confounding and aggregation effects.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect two-way tables to log-linear models and logistic regression.',
  'analyse',
  80
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish descriptive association from causal interpretation.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='two-way-contingency-table'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Formulate the null of independence in probability and count form.',
  'understand',
  10
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive expected cell counts from estimated margins.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive Pearson''s X-squared statistic and its cell contributions.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive degrees of freedom by parameter counting and constraints.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain asymptotic chi-square calibration through multinomial likelihood theory.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use residual diagnostics to localize departures from independence.',
  'apply',
  60
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compare Pearson X-squared and likelihood-ratio G-squared statistics.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Handle sparse tables with Fisher exact, conditional and Monte Carlo methods.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret phi and Cramer''s V with effect-pattern context.',
  'apply',
  90
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect independence testing to log-linear and logistic model restrictions.',
  'analyse',
  100
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish association evidence from causal evidence.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug='chi-square-independence'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define odds p/(1-p), log-odds and inverse transformations.',
  'understand',
  10
from public.academic_concepts c
where c.slug='odds'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Convert fluently among probability, odds and logit scales.',
  'apply',
  20
from public.academic_concepts c
where c.slug='odds'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use calculus to describe nonlinear probability-to-odds and logit geometry.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='odds'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Translate odds into natural-frequency statements without confusing them with probability.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='odds'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain why the logit is an unbounded canonical scale for Bernoulli GLMs.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='odds'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Understand baseline dependence of probability changes produced by fixed odds changes.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug='odds'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect odds to Bernoulli likelihood and likelihood ratios.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='odds'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Avoid percent-change and communication errors involving odds.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug='odds'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define the odds ratio from probabilities and from a 2x2 cross-product ratio.',
  'understand',
  10
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the log-odds-ratio standard error and Wald interval.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish odds ratios, risk ratios and risk differences across baseline risks.',
  'evaluate',
  30
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove invariance of the exposure odds ratio to case-control outcome sampling fractions.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain the rare-outcome approximation and its limitations.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive/interpret Mantel-Haenszel stratified adjustment.',
  'analyse',
  60
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain non-collapsibility of the odds ratio.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret interaction/effect modification on log-odds and odds-ratio scales.',
  'apply',
  80
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect odds ratios to logistic regression and causal estimands.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compute exact/asymptotic intervals and software estimates.',
  'apply',
  100
from public.academic_concepts c
where c.slug='odds-ratio'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Formulate Bernoulli logistic regression as a generalized linear model with logit link.',
  'understand',
  10
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the Bernoulli likelihood and log-likelihood.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the score equations and Hessian/Fisher information.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive Newton–Raphson/Fisher scoring and IRLS updates.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret coefficients on log-odds, odds-ratio and probability scales.',
  'apply',
  50
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive asymptotic covariance and Wald, score and likelihood-ratio tests.',
  'analyse',
  60
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret categorical predictors, rescaling, interactions and nonlinear terms.',
  'apply',
  70
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compute marginal effects and standardized population risks from a conditional model.',
  'analyse',
  80
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain non-collapsibility and adjusted-versus-unadjusted coefficient changes.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Diagnose complete/quasi-complete separation and use penalized remedies.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain Firth bias reduction conceptually.',
  'analyse',
  110
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Assess calibration, discrimination, residuals and influence.',
  'evaluate',
  120
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain why case-control sampling preserves slope odds-ratio estimation but not baseline risk.',
  'analyse',
  130
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect logistic regression to GLM exponential-family theory.',
  'analyse',
  140
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish predictive, associational and causal interpretations.',
  'evaluate',
  150
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Implement full modelling workflows in R and Python with transparent diagnostics.',
  'apply',
  160
from public.academic_concepts c
where c.slug='logistic-regression-coefficient'
on conflict (concept_id, objective) do nothing;


-- ===== two-way-contingency-table =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Joint, marginal and conditional structure of a two-way table',
  $mat_deep_v2_two_way_contingency_table_100$
Let row variable $X$ have categories $i=1,\ldots,r$ and column variable $Y$ categories $j=1,\ldots,c$.

Observed counts are

$$
n_{ij}.
$$

The grand total is

$$
n=\sum_i\sum_jn_{ij}.
$$

Joint empirical probabilities are

$$
\hat p_{ij}=\frac{n_{ij}}n.
$$

Marginals are

$$
\hat p_{i+}=\sum_j\hat p_{ij},
\qquad
\hat p_{+j}=\sum_i\hat p_{ij}.
$$

Conditional probabilities are

$$
\hat p_{j\mid i}
=
\frac{\hat p_{ij}}{\hat p_{i+}}
=
\frac{n_{ij}}{n_{i+}}.
$$

![Conditional proportions](/academic/categorical-data-analysis/conditional-proportions.svg)

Choosing the denominator is an inferential decision: conditional probability answers a different question from a marginal percentage.
  $mat_deep_v2_two_way_contingency_table_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Independence and factorization',
  $mat_deep_v2_two_way_contingency_table_200$
$X$ and $Y$ are independent when

$$
P(X=i,Y=j)
=
P(X=i)P(Y=j)
$$

for every cell.

Equivalently, for all rows with positive probability,

$$
P(Y=j\mid X=i)
=
P(Y=j).
$$

Under independence, the conditional distribution of $Y$ is the same in every row.

This characterization is the basis of the chi-square expected counts.

It also explains a useful graphical rule: if row-wise conditional proportions differ systematically, the table shows empirical departure from independence.
  $mat_deep_v2_two_way_contingency_table_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Sampling schemes: multinomial, product multinomial and fixed margins',
  $mat_deep_v2_two_way_contingency_table_300$
The same table layout can arise from different designs.

## Multinomial sampling

A fixed total $n$ is sampled from one population and each observation falls into one of $rc$ cells.

Then

$$
(n_{11},\ldots,n_{rc})
\sim
\operatorname{Multinomial}(n,p_{11},\ldots,p_{rc}).
$$

## Product multinomial

Row sample sizes may be fixed by design. For each row group,

$$
(n_{i1},\ldots,n_{ic})
\sim
\operatorname{Multinomial}(n_{i+},p_{1\mid i},\ldots,p_{c\mid i}).
$$

## Fixed margins

Fisher exact testing conditions on both margins in a 2x2 table, leading to a hypergeometric distribution.

Sampling scheme affects which quantities are random and which exact likelihood or reference distribution is natural.
  $mat_deep_v2_two_way_contingency_table_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Association measures in a 2x2 table',
  $mat_deep_v2_two_way_contingency_table_400$
For

$$
\begin{array}{c|cc}
&Y=1&Y=0\\
\hline
X=1&a&b\\
X=0&c&d
\end{array},
$$

risks are

$$
p_1=\frac{a}{a+b},
\qquad
p_0=\frac{c}{c+d}.
$$

Risk difference:

$$
RD=p_1-p_0.
$$

Risk ratio:

$$
RR=\frac{p_1}{p_0}.
$$

Odds ratio:

$$
OR=\frac{ad}{bc}.
$$

These are different scales.

A risk difference communicates absolute probability change.

A risk ratio communicates multiplicative probability change.

An odds ratio communicates multiplicative odds change and behaves differently when outcomes are common.
  $mat_deep_v2_two_way_contingency_table_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Cell residuals and local association structure',
  $mat_deep_v2_two_way_contingency_table_500$
An omnibus test can say that variables are associated without revealing where.

Pearson residual:

$$
r_{ij}
=
\frac{O_{ij}-E_{ij}}{\sqrt{E_{ij}}}.
$$

The Pearson chi-square statistic is

$$
X^2=\sum_{ij}r_{ij}^2.
$$

Thus each cell contributes a nonnegative amount.

Standardized residuals further adjust for row/column leverage induced by estimated margins.

Deviance residuals arise from likelihood-ratio contributions and connect contingency tables to generalized linear model diagnostics.

Cell-level inspection should be multiplicity-aware when residuals are used inferentially rather than descriptively.
  $mat_deep_v2_two_way_contingency_table_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'Simpson''s paradox and the danger of aggregation',
  $mat_deep_v2_two_way_contingency_table_600$
Suppose treatment is more common in low-risk patients and control is more common in high-risk patients.

Within each severity stratum, treatment may improve outcomes.

After pooling strata, treatment can appear worse because its patient mix differs.

This is Simpson's paradox: the direction of a marginal association can reverse after conditioning on a third variable.

The phenomenon is not a mathematical curiosity. It reveals that marginal and conditional comparisons target different quantities.

Whether stratification is appropriate depends on causal and scientific reasoning. Conditioning on a confounder can remove bias; conditioning on a collider can create bias.
  $mat_deep_v2_two_way_contingency_table_600$,
  600,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Log-linear models for contingency tables',
  $mat_deep_v2_two_way_contingency_table_700$
Let expected cell count be $\mu_{ij}$.

A two-way log-linear model can be written

$$
\log\mu_{ij}
=
\lambda
+\lambda_i^X
+\lambda_j^Y
+\lambda_{ij}^{XY}.
$$

Independence corresponds to no interaction:

$$
\lambda_{ij}^{XY}=0.
$$

Testing independence is therefore equivalent to testing whether association interaction terms are necessary.

Log-linear models generalize naturally to multiway tables, hierarchical interactions and sparse categorical structures.
  $mat_deep_v2_two_way_contingency_table_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'From a 2x2 table to logistic regression',
  $mat_deep_v2_two_way_contingency_table_800$
Treat $Y$ as a binary outcome and $X$ as a binary predictor.

The logistic model

$$
\operatorname{logit}P(Y=1\mid X)
=
\beta_0+\beta_1X
$$

implies

$$
e^{\beta_1}
=
OR.
$$

Thus the unadjusted logistic coefficient is exactly the log odds ratio from the 2x2 table.

Adding covariates extends the table comparison to conditional odds ratios, although interpretation becomes complicated by non-collapsibility and causal structure.
  $mat_deep_v2_two_way_contingency_table_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Complete 2x2 table analysis',
  $mat_deep_v2_two_way_contingency_table_900$
Suppose

| | Disease | No disease | Total |
|---|---:|---:|---:|
| Exposed | 30 | 70 | 100 |
| Unexposed | 10 | 90 | 100 |

Risks are

$$
p_1=0.30,
\qquad
p_0=0.10.
$$

Risk difference:

$$
RD=0.20.
$$

Risk ratio:

$$
RR=3.
$$

Odds in exposed:

$$
30/70=0.4286.
$$

Odds in unexposed:

$$
10/90=0.1111.
$$

Odds ratio:

$$
OR=\frac{30(90)}{70(10)}
\approx3.857.
$$

The OR is larger than the RR because the outcome is not extremely rare.

A complete report should state which effect scale is scientifically most interpretable rather than presenting all ratios as interchangeable.
  $mat_deep_v2_two_way_contingency_table_900$,
  900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: tables, conditional proportions and association measures',
  $mat_deep_v2_two_way_contingency_table_1000$
## R

```r
tab <- matrix(
  c(30,70,10,90),
  nrow=2,
  byrow=TRUE,
  dimnames=list(
    Exposure=c("Yes","No"),
    Disease=c("Yes","No")
  )
)

tab
prop.table(tab)
prop.table(tab,1)
prop.table(tab,2)

risk_exp <- tab[1,1]/sum(tab[1,])
risk_un  <- tab[2,1]/sum(tab[2,])

RD <- risk_exp-risk_un
RR <- risk_exp/risk_un
OR <- (tab[1,1]*tab[2,2])/(tab[1,2]*tab[2,1])
```

## Python

```python
import pandas as pd

tab=pd.DataFrame(
    [[30,70],[10,90]],
    index=["Exposed","Unexposed"],
    columns=["Disease","NoDisease"]
)

row_prop=tab.div(tab.sum(axis=1),axis=0)

p1=row_prop.loc["Exposed","Disease"]
p0=row_prop.loc["Unexposed","Disease"]

RD=p1-p0
RR=p1/p0
OR=(30*90)/(70*10)
```

Always verify which dimension represents the conditioning denominator.
  $mat_deep_v2_two_way_contingency_table_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Advanced contingency-table problems with solutions',
  $mat_deep_v2_two_way_contingency_table_1100$
### 1. Independence

If every row has the same conditional distribution of $Y$, what does that imply?

**Solution.** $X$ and $Y$ are independent, provided probabilities are defined on the same population.

### 2. Denominator choice

What denominator answers “among diseased people, what fraction were exposed”?

**Solution.** The disease-column total, because the question conditions on disease status.

### 3. Simpson's paradox

Does reversal after adjustment prove the adjusted association is causal?

**Solution.** No. It proves the conditioning changes the comparison. Causal validity depends on whether the stratifying variable is an appropriate adjustment variable.

### 4. Log-linear link

What term represents association in a two-way log-linear model?

**Solution.** The $X\times Y$ interaction term.
  $mat_deep_v2_two_way_contingency_table_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extensions',
  $mat_deep_v2_two_way_contingency_table_1200$
For deeper work, study Agresti's *Categorical Data Analysis* and *An Introduction to Categorical Data Analysis*, log-linear modelling, exact conditional inference, multiway tables and causal interpretation of discrete effect measures. MAT material is an independent synthesis.
  $mat_deep_v2_two_way_contingency_table_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_two_way_contingency_table_1300$
## A contingency table is a probability model in compressed form

A two-way table is not merely a display of counts.

It estimates a joint probability distribution.

From that joint distribution we obtain:

- marginal distributions;
- conditional distributions;
- association measures;
- independence models.

Every percentage must therefore answer a conditioning question.

## Three levels of interpretation

### Descriptive

What proportions are observed?

### Inferential

Could the observed differences plausibly arise under an independence/equality model?

### Causal

Would changing exposure alter outcome?

The first two can be addressed statistically from the table and sampling design.

The third requires causal identification assumptions.

## Why effect scales matter

Risk difference, risk ratio and odds ratio are not interchangeable summaries.

They can lead to different impressions of effect magnitude.

Absolute effects are often useful for decisions.

Relative effects can transport differently across baseline risks.

Odds ratios have special mathematical properties in logistic models and case-control sampling.

## Stratification

A two-way table can hide heterogeneity.

Adding a third variable creates stratum-specific tables.

Comparing crude with stratum-specific associations reveals confounding, effect modification or Simpson-type aggregation effects.

## Model connection

A contingency table is the discrete-data analogue of a regression dataset.

Log-linear models treat cell counts as outcomes.

Logistic regression conditions on one variable as a binary outcome.

Modern categorical analysis is therefore a continuum from descriptive tables to generalized linear models.
  $mat_deep_v2_two_way_contingency_table_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked prompts',
  $mat_deep_v2_two_way_contingency_table_1400$
## Extended mastery

1. **Joint vs conditional:** If $n_{12}=20$ and $n=200$, the joint proportion is $0.10$. If row 1 total is 50, the row-conditional proportion is $0.40$. The denominator changes the question.

2. **Independence:** If row conditional outcome proportions are identical across all rows, the empirical table is compatible with independence.

3. **Effect scales:** With risks 0.40 and 0.20, $RD=0.20$, $RR=2$, while $OR=(.4/.6)/(.2/.8)=2.667$. Explain why these are not contradictory.

4. **Aggregation:** Construct or simulate a third variable that reverses a crude association after stratification. Explain which distributional imbalance creates the reversal.

5. **Model link:** Show algebraically that the binary-predictor logistic coefficient equals the log cross-product OR.
  $mat_deep_v2_two_way_contingency_table_1400$,
  1400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='two-way-contingency-table';


-- ===== chi-square-independence =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Pearson chi-square test of independence',
  $mat_deep_v2_chi_square_independence_100$
The null hypothesis is

$$
H_0:
p_{ij}=p_{i+}p_{+j}
$$

for every cell.

Under the null, estimate expected counts by

$$
E_{ij}
=
\frac{n_{i+}n_{+j}}{n}.
$$

Pearson's statistic is

$$
X^2
=
\sum_i\sum_j
\frac{(O_{ij}-E_{ij})^2}{E_{ij}}.
$$

Large values indicate observed counts far from what independence predicts.

![Observed and expected](/academic/categorical-data-analysis/chi-square-expected.svg)
  $mat_deep_v2_chi_square_independence_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Deriving expected counts from the null model',
  $mat_deep_v2_chi_square_independence_200$
Under independence,

$$
P(X=i,Y=j)
=
P(X=i)P(Y=j).
$$

Estimate the marginal probabilities by

$$
\hat p_{i+}=\frac{n_{i+}}n,
\qquad
\hat p_{+j}=\frac{n_{+j}}n.
$$

The estimated joint null probability is

$$
\hat p_{ij}^{(0)}
=
\frac{n_{i+}}n
\frac{n_{+j}}n.
$$

Multiply by $n$ to obtain expected count:

$$
E_{ij}
=
n\hat p_{ij}^{(0)}
=
\frac{n_{i+}n_{+j}}n.
$$
  $mat_deep_v2_chi_square_independence_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Why the degrees of freedom are (r-1)(c-1)',
  $mat_deep_v2_chi_square_independence_300$
An unconstrained table of $rc$ probabilities has $rc-1$ free parameters because probabilities sum to one.

Under independence, the joint probabilities are determined by:

- $r-1$ free row probabilities;
- $c-1$ free column probabilities.

So the independence model has

$$
(r-1)+(c-1)
$$

free parameters.

The difference in dimensions is

$$
(rc-1)-[(r-1)+(c-1)]
=
(r-1)(c-1).
$$

This is the degrees of freedom for the asymptotic likelihood/Pearson test.
  $mat_deep_v2_chi_square_independence_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Pearson X-squared as a quadratic approximation to multinomial likelihood',
  $mat_deep_v2_chi_square_independence_400$
The multinomial log-likelihood compares observed cell proportions with null probabilities.

For large samples, a second-order Taylor expansion of the likelihood discrepancy around the null leads to a quadratic form.

Pearson's statistic

$$
X^2
=
\sum\frac{(O-E)^2}{E}
$$

is one such quadratic approximation.

Under regularity,

$$
X^2
\Rightarrow
\chi^2_{(r-1)(c-1)}.
$$

The chi-square calibration is therefore an asymptotic consequence of likelihood geometry, not an arbitrary table formula.
  $mat_deep_v2_chi_square_independence_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Likelihood-ratio G-squared statistic and its relation to Pearson X-squared',
  $mat_deep_v2_chi_square_independence_500$
The likelihood-ratio statistic compares the saturated and independence models:

$$
G^2
=
2\sum_{ij}
O_{ij}
\log\left(
\frac{O_{ij}}{E_{ij}}
\right),
$$

with zero-count contributions defined by continuity as zero.

Under the null and regularity,

$$
G^2
\Rightarrow
\chi^2_{(r-1)(c-1)}.
$$

A Taylor expansion of

$$
\log(O/E)
$$

around $O=E$ shows that $G^2$ and Pearson $X^2$ are asymptotically equivalent.

In finite sparse samples they can differ.
  $mat_deep_v2_chi_square_independence_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'interpretation',
  'Cell contributions and residual diagnostics',
  $mat_deep_v2_chi_square_independence_600$
Each cell contributes

$$
\frac{(O_{ij}-E_{ij})^2}{E_{ij}}
$$

to $X^2$.

![Cell contributions](/academic/categorical-data-analysis/chi-square-contributions.svg)

A large total statistic can be driven by a small subset of cells.

Pearson residuals retain the sign:

$$
r_{ij}
=
\frac{O_{ij}-E_{ij}}{\sqrt{E_{ij}}}.
$$

Adjusted residuals account for estimated margins and are often more interpretable as large-sample standardized diagnostics.

If many cells are inspected, multiplicity should be considered before treating individual residuals as separate hypothesis tests.
  $mat_deep_v2_chi_square_independence_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Sparse expected counts and failure of the asymptotic approximation',
  $mat_deep_v2_chi_square_independence_700$
Rules such as “all expected counts must exceed five” are rough heuristics, not fundamental laws.

What matters is whether the discrete multinomial distribution is adequately approximated by the asymptotic chi-square geometry.

Problems arise when:

- sample size is small;
- many cells have tiny expected counts;
- margins are highly unbalanced;
- structural zeros exist;
- dimensionality is large relative to observations.

Possible alternatives include Fisher exact methods, exact conditional tests, Monte Carlo null simulation or collapsing categories when scientifically justified.

Never merge categories solely to satisfy a mechanical expected-count rule if the resulting categories lose scientific meaning.
  $mat_deep_v2_chi_square_independence_700$,
  700,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Fisher exact test and the hypergeometric distribution',
  $mat_deep_v2_chi_square_independence_800$
For a 2x2 table with fixed margins, the top-left cell count $A$ has a hypergeometric distribution under the null odds ratio of one.

If row 1 total is $n_1$, column 1 total is $m_1$ and total is $n$,

$$
P(A=a)
=
\frac{
\binom{m_1}{a}
\binom{n-m_1}{n_1-a}
}{
\binom{n}{n_1}
}.
$$

Exact p-values sum probabilities of tables considered at least as incompatible with the null according to a specified two-sided convention.

The procedure is exact under the conditional model, but “exact” does not mean uniquely defined two-sided ordering or automatically most powerful.
  $mat_deep_v2_chi_square_independence_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Phi, Cramer''s V and effect-size interpretation',
  $mat_deep_v2_chi_square_independence_900$
For 2x2 tables,

$$
\phi
=
\sqrt{\frac{X^2}{n}}
$$

up to sign if directional coding is attached.

For larger tables,

$$
V
=
\sqrt{
\frac{X^2}
{n\min(r-1,c-1)}
}.
$$

These standardize the chi-square magnitude.

But a single scalar can hide the association pattern.

A table where one rare category differs dramatically and a table with moderate differences across every category can yield similar V.

Always inspect conditional proportions and residual structure alongside omnibus effect sizes.
  $mat_deep_v2_chi_square_independence_900$,
  900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Independence testing as a log-linear likelihood-ratio test',
  $mat_deep_v2_chi_square_independence_1000$
Under a two-way log-linear model,

$$
\log\mu_{ij}
=
\lambda+\lambda_i^X+\lambda_j^Y
$$

is the independence model.

The saturated model adds interaction parameters.

The deviance between these models is precisely a likelihood-ratio test of association.

This embeds the chi-square test in generalized linear model theory and extends naturally to multiway tables and hierarchical interaction structures.
  $mat_deep_v2_chi_square_independence_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Complete chi-square calculation',
  $mat_deep_v2_chi_square_independence_1100$
Observed table:

| | Yes | No | Total |
|---|---:|---:|---:|
| A | 30 | 20 | 50 |
| B | 15 | 35 | 50 |
| Total | 45 | 55 | 100 |

Expected count for A/Yes:

$$
E_{11}
=
\frac{50(45)}{100}
=
22.5.
$$

Expected A/No is 27.5, B/Yes 22.5, B/No 27.5.

The Pearson statistic is

$$
X^2
=
\frac{(30-22.5)^2}{22.5}
+
\frac{(20-27.5)^2}{27.5}
+
\frac{(15-22.5)^2}{22.5}
+
\frac{(35-27.5)^2}{27.5}.
$$

Degrees of freedom:

$$
(2-1)(2-1)=1.
$$

After obtaining the p-value, inspect the signed residuals: A/Yes and B/No are overrepresented relative to independence.
  $mat_deep_v2_chi_square_independence_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: X-squared, G-squared, Fisher and residuals',
  $mat_deep_v2_chi_square_independence_1200$
## R

```r
tab <- matrix(
  c(30,20,15,35),
  nrow=2,
  byrow=TRUE
)

chi <- chisq.test(tab)

chi$statistic
chi$expected
chi$residuals
chi$stdres

fisher.test(tab)
```

Likelihood-ratio G-squared can be computed manually:

```r
O <- tab
E <- chi$expected

G2 <- 2*sum(ifelse(O==0,0,O*log(O/E)))
G2
```

## Python

```python
import numpy as np
from scipy.stats import chi2_contingency, fisher_exact

tab=np.array([[30,20],[15,35]])

chi2,p,dof,expected=chi2_contingency(
    tab,
    correction=False
)

pearson_resid=(tab-expected)/np.sqrt(expected)

G2=2*np.sum(
    np.where(tab==0,0,tab*np.log(tab/expected))
)

print(chi2,p,dof,expected,pearson_resid,G2)
print(fisher_exact(tab))
```
  $mat_deep_v2_chi_square_independence_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Advanced chi-square problems with solutions',
  $mat_deep_v2_chi_square_independence_1300$
### 1. Degrees of freedom

For a 4x5 table, what is df?

$$
(4-1)(5-1)=12.
$$

### 2. Why do expected counts use estimated margins?

Because the null joint probabilities are products of the unknown marginal probabilities, which are estimated from the observed table.

### 3. What does a significant omnibus test fail to tell you?

Which cells or category contrasts drive association and how large/important the differences are.

### 4. Why can Fisher exact and Pearson chi-square give different p-values?

One is an exact conditional finite-sample calculation; the other uses an asymptotic continuous reference distribution.

### 5. Does a large Cramer's V prove causality?

No. It measures association strength, not causal identification.
  $mat_deep_v2_chi_square_independence_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extensions',
  $mat_deep_v2_chi_square_independence_1400$
Study multinomial likelihoods, exact conditional inference, log-linear models, sparse-table asymptotics and graphical models. Agresti provides canonical advanced treatments of contingency-table and categorical-data methods.
  $mat_deep_v2_chi_square_independence_1400$,
  1400,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_chi_square_independence_1500$
## The chi-square test is a goodness-of-fit test for the independence model

The null model says joint cell probabilities factor into row and column marginals.

The fitted expected counts are the maximum-likelihood counts under that restricted model.

Pearson X-squared measures standardized quadratic discrepancy between observed and fitted counts.

The likelihood-ratio statistic G-squared measures log-likelihood discrepancy.

Both converge to the same chi-square limit because they are locally equivalent measures of distance from the null model.

## Degrees of freedom are model-dimension differences

The saturated table has one free probability per cell minus the total-sum constraint.

The independence model has only row and column marginal parameters.

Their dimension difference produces

$$
(r-1)(c-1).
$$

This is the same principle used for likelihood-ratio tests throughout statistical modelling.

## Sparse data

Asymptotic theory becomes unreliable when cell information is weak.

Exact conditional methods or Monte Carlo simulation use the discrete null distribution more directly.

But exact methods also encode a conditioning choice, so “exact” does not mean assumption-free.

## After significance

Do not stop at the p-value.

Inspect:

- conditional proportions;
- adjusted residuals;
- effect-size measures;
- scientifically relevant category contrasts;
- stratified structure.

The omnibus statistic is a detector, not a full explanation.
  $mat_deep_v2_chi_square_independence_1500$,
  1500,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked prompts',
  $mat_deep_v2_chi_square_independence_1600$
## Extended mastery

1. Derive every expected count in a 3x2 table from margins.

2. Show that row and column residual constraints reduce the free association dimension to $(r-1)(c-1)$.

3. Compute each cell's Pearson contribution and identify which cells dominate the test.

4. Explain why a huge sample can produce a very small p-value for tiny proportional differences.

5. Compare Pearson X-squared with G-squared numerically for a sparse table and explain why they differ more than in a large balanced table.

6. Explain when a structural zero changes the model rather than merely producing a small expected count.
  $mat_deep_v2_chi_square_independence_1600$,
  1600,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='chi-square-independence';


-- ===== odds =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Probability, odds and log-odds',
  $mat_deep_v2_odds_100$
For event probability

$$
0<p<1,
$$

odds are

$$
o=\frac{p}{1-p}.
$$

Odds compare event probability with non-event probability.

The inverse is

$$
p=\frac{o}{1+o}.
$$

Log-odds are

$$
\log o
=
\log\left(\frac{p}{1-p}\right),
$$

the logit transformation.

![Odds transform](/academic/categorical-data-analysis/odds-transform.svg)
  $mat_deep_v2_odds_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Inverse transformations and logit geometry',
  $mat_deep_v2_odds_200$
Starting from

$$
\eta=\log\frac{p}{1-p},
$$

exponentiate:

$$
e^\eta=\frac{p}{1-p}.
$$

Then

$$
e^\eta(1-p)=p,
$$

so

$$
p=\frac{e^\eta}{1+e^\eta}
=
\frac1{1+e^{-\eta}}.
$$

The logit maps $(0,1)$ onto the entire real line.

![Logit](/academic/categorical-data-analysis/logit-transform.svg)

This makes it suitable for a linear predictor that can take any real value while ensuring transformed probabilities remain in $(0,1)$.
  $mat_deep_v2_odds_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Calculus of the odds and inverse-logit transformations',
  $mat_deep_v2_odds_300$
Odds grow as

$$
o(p)=\frac{p}{1-p}.
$$

Differentiate:

$$
\frac{do}{dp}
=
\frac1{(1-p)^2}.
$$

Thus odds become extremely sensitive to probability changes near one.

For inverse logit

$$
p(\eta)=\frac{e^\eta}{1+e^\eta},
$$

$$
\frac{dp}{d\eta}
=
p(1-p).
$$

This derivative is largest at $p=0.5$ and shrinks near zero or one.

That fact explains why a constant log-odds coefficient produces different probability changes depending on baseline risk.
  $mat_deep_v2_odds_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'interpretation',
  'Natural-frequency interpretation and common communication errors',
  $mat_deep_v2_odds_400$
If

$$
p=0.75,
$$

odds are

$$
3.
$$

This can be described as “three events for every one non-event.”

It should not be described as “300% probability.”

If odds increase from 1 to 2, probability changes from

$$
0.5
$$

to

$$
2/3.
$$

That is a 100% increase in odds but only a 16.7 percentage-point increase in probability.

Odds communication should therefore be translated back to probabilities whenever audiences think naturally in risk.
  $mat_deep_v2_odds_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Odds in Bernoulli likelihood and exponential-family form',
  $mat_deep_v2_odds_500$
For Bernoulli $Y$,

$$
P(Y=y)=p^y(1-p)^{1-y}.
$$

Write

$$
\eta=\log\frac{p}{1-p}.
$$

Then

$$
p=\frac{e^\eta}{1+e^\eta}.
$$

Substitution gives

$$
P(Y=y)
=
\exp\{y\eta-\log(1+e^\eta)\}.
$$

Thus log-odds $\eta$ is the natural parameter of the Bernoulli exponential family.

This is why the logit is the canonical link in logistic regression.
  $mat_deep_v2_odds_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Probability, odds and logit conversion table with interpretation',
  $mat_deep_v2_odds_600$
Consider three probabilities:

$$
0.2,\quad0.5,\quad0.8.
$$

For $p=0.2$:

$$
o=0.2/0.8=0.25,
\qquad
\log o=-1.386.
$$

For $p=0.5$:

$$
o=1,
\qquad
\log o=0.
$$

For $p=0.8$:

$$
o=4,
\qquad
\log o=1.386.
$$

Notice the logit symmetry:

$$
\operatorname{logit}(1-p)
=
-\operatorname{logit}(p).
$$

This makes the log-odds scale centered naturally at probability one half.
  $mat_deep_v2_odds_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: transforming among probability, odds and logits',
  $mat_deep_v2_odds_700$
## R

```r
p <- c(.01,.1,.2,.5,.8,.9,.99)

odds <- p/(1-p)
logit <- qlogis(p)
back <- plogis(logit)

data.frame(p,odds,logit,back)
```

## Python

```python
import numpy as np
from scipy.special import expit, logit

p=np.array([.01,.1,.2,.5,.8,.9,.99])

odds=p/(1-p)
eta=logit(p)
back=expit(eta)

print(np.column_stack([p,odds,eta,back]))
```

Plot probability against odds and log-odds. The odds scale becomes highly stretched near probability one, while logit is symmetric around 0.5.
  $mat_deep_v2_odds_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Odds mastery problems with solutions',
  $mat_deep_v2_odds_800$
### 1. Convert p=0.6 to odds.

$$
0.6/0.4=1.5.
$$

### 2. Convert odds 4 to probability.

$$
4/(1+4)=0.8.
$$

### 3. What probability corresponds to log-odds zero?

Odds equal one, so probability is one half.

### 4. Why is a fixed change in log-odds not a fixed change in probability?

Because inverse logit is nonlinear and has derivative $p(1-p)$, which depends on baseline probability.
  $mat_deep_v2_odds_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'Why percent changes in odds are not percent changes in probability',
  $mat_deep_v2_odds_900$
Suppose baseline probability is

$$
p_0=0.10.
$$

Odds are

$$
o_0=0.10/0.90=0.1111.
$$

Double the odds:

$$
o_1=0.2222.
$$

The new probability is

$$
p_1=\frac{0.2222}{1.2222}\approx0.1818.
$$

So a 100% increase in odds produces an 81.8% relative increase in probability and an 8.18 percentage-point absolute increase.

Now start from

$$
p_0=0.50.
$$

Odds are 1. Doubling odds to 2 gives

$$
p_1=2/3\approx0.667.
$$

Now the same 100% odds increase yields only a 33.3% relative risk increase and a 16.7 percentage-point absolute increase.

The probability effect depends on baseline risk. Reporting a percentage change in odds as if it were the same percentage change in risk is therefore incorrect.
  $mat_deep_v2_odds_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension',
  $mat_deep_v2_odds_1000$
Extend this material through exponential-family theory, generalized linear models, likelihood ratios and alternative links such as probit and complementary log-log. The odds/logit scale is foundational for categorical regression.
  $mat_deep_v2_odds_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_odds_1100$
## Odds are a change of coordinate on probability

Probability lives on $(0,1)$.

Odds live on $(0,\infty)$.

Log-odds live on the entire real line.

These transformations are one-to-one, so no information is lost.

What changes is geometry.

A constant additive change on log-odds becomes a multiplicative change in odds and a baseline-dependent nonlinear change in probability.

This is exactly why logistic regression works.

## Interpretation

Odds of 4 means four expected events per non-event in a large comparable group.

It does not mean probability 4 or 400%.

Probability is

$$
4/(1+4)=0.8.
$$

## Differential sensitivity

The derivative of odds with respect to probability is

$$
1/(1-p)^2.
$$

Near probability one, odds change explosively.

The derivative of inverse logit is

$$
p(1-p),
$$

which is largest at 0.5.

These facts should guide communication: log-odds are mathematically convenient; probabilities are often substantively intuitive.
  $mat_deep_v2_odds_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked prompts',
  $mat_deep_v2_odds_1200$
## Extended mastery

1. Convert probabilities .05, .25, .5, .75 and .95 to odds and logits.

2. Verify $\operatorname{logit}(1-p)=-\operatorname{logit}(p)$.

3. Show by differentiation that inverse-logit slope is maximal at $p=.5$.

4. Explain why an odds increase from 1 to 2 is not a doubling of probability.

5. Describe one setting where odds are mathematically convenient but probabilities should be reported for communication.
  $mat_deep_v2_odds_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds';


-- ===== odds-ratio =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Odds ratio from risks and from a 2x2 table',
  $mat_deep_v2_odds_ratio_100$
For risks $p_1$ and $p_0$,

$$
OR
=
\frac{p_1/(1-p_1)}
{p_0/(1-p_0)}.
$$

For the table

$$
\begin{array}{c|cc}
&Y=1&Y=0\\
\hline
X=1&a&b\\
X=0&c&d
\end{array},
$$

$$
OR
=
\frac{a/b}{c/d}
=
\frac{ad}{bc}.
$$

The null value is one.
  $mat_deep_v2_odds_ratio_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Log odds ratio and its large-sample standard error',
  $mat_deep_v2_odds_ratio_200$
The estimated log odds ratio is

$$
\log\widehat{OR}
=
\log a+\log d-\log b-\log c.
$$

Using a delta-method approximation for independent/multinomial cell counts,

$$
\operatorname{Var}(\log\widehat{OR})
\approx
\frac1a+\frac1b+\frac1c+\frac1d.
$$

Therefore

$$
SE(\log\widehat{OR})
\approx
\sqrt{
\frac1a+\frac1b+\frac1c+\frac1d
}.
$$

A Wald interval is formed on the log scale and exponentiated.
  $mat_deep_v2_odds_ratio_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Odds ratio versus risk ratio and risk difference',
  $mat_deep_v2_odds_ratio_300$
A constant OR does not imply a constant RR or RD.

![OR mapping](/academic/categorical-data-analysis/or-baseline.svg)

If baseline probability is small, odds and probability are numerically similar:

$$
p/(1-p)\approx p
$$

when $p$ is near zero.

Hence OR can approximate RR for rare outcomes.

For common outcomes, the approximation can be poor.

Effect-scale choice is not cosmetic: RD, RR and OR encode different scientific notions of effect.
  $mat_deep_v2_odds_ratio_300$,
  300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Why case-control sampling preserves the exposure odds ratio',
  $mat_deep_v2_odds_ratio_400$
Let disease status be $D$ and exposure $E$.

Suppose cases and controls are sampled with probabilities

$$
s_1=P(S=1\mid D=1),
\qquad
s_0=P(S=1\mid D=0),
$$

where sampling depends on disease but, within disease status, not on exposure.

In the sampled data,

$$
\frac{P(E=1\mid D=1,S=1)}
{P(E=0\mid D=1,S=1)}
=
\frac{P(E=1\mid D=1)}
{P(E=0\mid D=1)}
$$

because the common case-sampling factor cancels.

The same holds among controls.

Therefore the exposure odds ratio comparing cases with controls is unchanged by the outcome-specific sampling fractions.

Absolute disease risks are not preserved because case prevalence is fixed by design.
  $mat_deep_v2_odds_ratio_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Mantel–Haenszel stratified odds ratio',
  $mat_deep_v2_odds_ratio_500$
Suppose there are strata $s=1,\ldots,S$ with 2x2 cells $a_s,b_s,c_s,d_s$ and total $n_s$.

The Mantel–Haenszel estimator of a common odds ratio is

$$
\widehat{OR}_{MH}
=
\frac{
\sum_s a_sd_s/n_s
}{
\sum_s b_sc_s/n_s
}.
$$

It combines stratum-specific cross-products while adjusting for the stratification variable.

This method is historically important because it provides confounding adjustment before modern regression became routine.

A common-OR summary is inappropriate if stratum-specific effects differ meaningfully; then effect modification should be reported rather than averaged away.
  $mat_deep_v2_odds_ratio_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Non-collapsibility: adjusted and marginal ORs can differ without confounding',
  $mat_deep_v2_odds_ratio_600$
Odds ratios are non-collapsible.

Even if a covariate $Z$ is independent of exposure $X$ and therefore is not a confounder, conditioning on a prognostic $Z$ can produce a conditional OR farther from one than the marginal OR.

This is a mathematical consequence of the nonlinear logit scale.

Therefore the rule

> coefficient changed after adjustment, so there was confounding

is invalid for logistic regression.

To evaluate confounding, use causal structure and estimand definitions, not coefficient change alone.
  $mat_deep_v2_odds_ratio_600$,
  600,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Interactions and effect modification on the OR scale',
  $mat_deep_v2_odds_ratio_700$
For

$$
\operatorname{logit}P(Y=1)
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ,
$$

the OR for a one-unit increase in $X$ at $Z=z$ is

$$
\exp(\beta_1+\beta_3z).
$$

The interaction coefficient

$$
e^{\beta_3}
$$

is a ratio of odds ratios per one-unit increase in $Z$.

Interaction is scale-specific. Absence of interaction on the log-odds scale does not imply absence of interaction on the risk-difference scale.
  $mat_deep_v2_odds_ratio_700$,
  700,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Complete odds-ratio calculation and interval',
  $mat_deep_v2_odds_ratio_800$
Suppose

$$
a=30,\quad b=70,\quad c=10,\quad d=90.
$$

Then

$$
\widehat{OR}
=
\frac{30(90)}{70(10)}
=
3.857.
$$

Log OR:

$$
\log(3.857)=1.350.
$$

SE:

$$
\sqrt{
1/30+1/70+1/10+1/90
}
\approx0.398.
$$

Approximate 95% log interval:

$$
1.350\pm1.96(0.398)
=
[0.570,\ 2.130].
$$

Exponentiating:

$$
[1.77,\ 8.42].
$$

Interpretation: estimated odds are about 3.9 times as large in the exposed group, with substantial uncertainty. This is not the same as saying risk is 3.9 times as large.
  $mat_deep_v2_odds_ratio_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: OR, confidence intervals and stratification',
  $mat_deep_v2_odds_ratio_900$
## R

```r
a <- 30; b <- 70
c <- 10; d <- 90

OR <- a*d/(b*c)

se_log <- sqrt(
  1/a + 1/b + 1/c + 1/d
)

ci_log <- log(OR) + c(-1,1)*1.96*se_log
ci <- exp(ci_log)

OR
ci
```

For stratified analysis:

```r
mantelhaen.test(array_of_tables)
```

## Python

```python
import numpy as np

a,b,c,d=30,70,10,90

OR=a*d/(b*c)
se=np.sqrt(1/a+1/b+1/c+1/d)

ci=np.exp(
    np.log(OR)+np.array([-1,1])*1.96*se
)

print(OR,ci)
```
  $mat_deep_v2_odds_ratio_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Odds-ratio mastery problems with solutions',
  $mat_deep_v2_odds_ratio_1000$
### 1. Null value

What OR represents equal odds?

**Solution:** 1.

### 2. Log scale

What log OR represents equal odds?

**Solution:** 0.

### 3. Rare outcome

Why can OR approximate RR when outcome risk is small?

**Solution:** Because $1-p\approx1$, so odds $p/(1-p)\approx p$.

### 4. Case-control design

Why can an OR be estimated but not disease prevalence?

**Solution:** Outcome-specific sampling alters the case proportion but cancels from the cross-product odds ratio.

### 5. Non-collapsibility

Can adjusted OR differ from crude OR when $Z$ is not a confounder?

**Solution:** Yes. Conditional and marginal ORs differ mathematically under the nonlinear logit link.
  $mat_deep_v2_odds_ratio_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extensions',
  $mat_deep_v2_odds_ratio_1100$
Study exact odds-ratio inference, conditional logistic regression, Mantel–Haenszel theory, case-control sampling, standardized marginal effects and causal contrasts. Agresti and epidemiologic-methods texts provide advanced treatments.
  $mat_deep_v2_odds_ratio_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'A fixed odds ratio can exaggerate intuition when outcomes are common',
  $mat_deep_v2_odds_ratio_1200$
Consider OR = 3.

### Low baseline risk

If

$$
p_0=0.02,
$$

baseline odds are

$$
0.0204.
$$

Multiplying by 3 gives odds

$$
0.0612,
$$

which corresponds to

$$
p_1\approx0.0577.
$$

The risk ratio is about 2.89, close to the OR.

### Common outcome

If

$$
p_0=0.50,
$$

baseline odds are 1.

OR = 3 gives odds 3, so

$$
p_1=0.75.
$$

The risk ratio is only

$$
1.5.
$$

Thus calling OR=3 “three times the risk” is badly misleading for common outcomes.

The odds ratio remains mathematically correct; the communication error lies in translating it to the wrong effect scale.
  $mat_deep_v2_odds_ratio_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_odds_ratio_1300$
## Odds ratios are natural for logistic models but not always natural for communication

An odds ratio is multiplicative on the odds scale and additive after logarithm.

That makes it ideal for regression modelling.

However, decision-makers often think in risks.

The same OR can correspond to tiny or large risk differences depending on baseline risk.

Therefore a sophisticated analysis may fit on the odds scale but report standardized probabilities or risk differences.

## Case-control advantage

Outcome-dependent sampling destroys prevalence information but preserves the cross-product OR.

This invariance is one of the main historical reasons odds ratios dominate case-control epidemiology.

## Non-collapsibility

Unlike linear mean differences or some risk ratios, conditional and marginal ORs can differ even in the absence of confounding.

This is not bias.

It is a property of the nonlinear odds scale.

As a result, comparing OR coefficients across nested logistic models requires care.

## Interaction

Effect modification is scale-dependent.

An interaction absent on the log-odds scale may be present on the risk-difference scale.

The scientific scale of interaction should therefore be chosen before interpreting coefficients.
  $mat_deep_v2_odds_ratio_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked prompts',
  $mat_deep_v2_odds_ratio_1400$
## Extended mastery

1. Compute OR from a 2x2 table and verify it from group-specific odds.

2. Derive a log-scale confidence interval and exponentiate.

3. Construct two scenarios with the same OR=2 but very different risk differences.

4. Explain why case-control sampling preserves OR but not prevalence.

5. Explain non-collapsibility using the fact that logit of an average is not average logit.

6. With an interaction coefficient $\beta_3$, derive the OR for X at two different Z levels.
  $mat_deep_v2_odds_ratio_1400$,
  1400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='odds-ratio';


-- ===== logistic-regression-coefficient =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Logistic regression as a Bernoulli generalized linear model',
  $mat_deep_v2_logistic_regression_coefficient_100$
Let

$$
Y_i\in\{0,1\}
$$

with

$$
P(Y_i=1\mid X_i)=p_i.
$$

Logistic regression specifies

$$
\operatorname{logit}(p_i)
=
\log\left(
\frac{p_i}{1-p_i}
\right)
=
X_i^\top\beta.
$$

Thus

$$
p_i
=
\frac{
e^{X_i^\top\beta}
}{
1+e^{X_i^\top\beta}
}.
$$

![Logistic curve](/academic/categorical-data-analysis/logistic-curve.svg)

The model is linear on the log-odds scale and nonlinear on the probability scale.
  $mat_deep_v2_logistic_regression_coefficient_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Bernoulli likelihood and logistic log-likelihood',
  $mat_deep_v2_logistic_regression_coefficient_200$
For independent observations,

$$
L(\beta)
=
\prod_i
p_i^{y_i}
(1-p_i)^{1-y_i}.
$$

Using

$$
p_i
=
\frac{e^{\eta_i}}{1+e^{\eta_i}},
\qquad
\eta_i=X_i^\top\beta,
$$

we obtain

$$
\log p_i
=
\eta_i-\log(1+e^{\eta_i})
$$

and

$$
\log(1-p_i)
=
-\log(1+e^{\eta_i}).
$$

Therefore

$$
\ell(\beta)
=
\sum_i
\left[
y_iX_i^\top\beta
-
\log(1+e^{X_i^\top\beta})
\right].
$$

There is no closed-form analogue of $(X^\top X)^{-1}X^\top Y$ because the fitted probabilities depend nonlinearly on $\beta$.
  $mat_deep_v2_logistic_regression_coefficient_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Score vector and Hessian',
  $mat_deep_v2_logistic_regression_coefficient_300$
Differentiate the log-likelihood.

Because

$$
\frac{\partial}{\partial\eta}
\log(1+e^\eta)
=
\frac{e^\eta}{1+e^\eta}
=
p,
$$

the score is

$$
U(\beta)
=
\frac{\partial\ell}{\partial\beta}
=
X^\top(Y-p).
$$

Differentiate again.

Let

$$
W=\operatorname{diag}\{p_i(1-p_i)\}.
$$

Then

$$
\frac{\partial^2\ell}{\partial\beta\partial\beta^\top}
=
-X^\top WX.
$$

The negative Hessian is positive semidefinite, so the log-likelihood is concave.

Under full-rank information and no separation, the MLE is uniquely determined.
  $mat_deep_v2_logistic_regression_coefficient_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Newton–Raphson, Fisher scoring and IRLS',
  $mat_deep_v2_logistic_regression_coefficient_400$
Newton–Raphson updates

$$
\beta^{new}
=
\beta^{old}
-
H(\beta^{old})^{-1}U(\beta^{old}).
$$

Because

$$
H=-X^\top WX
$$

and

$$
U=X^\top(Y-p),
$$

$$
\beta^{new}
=
\beta^{old}
+
(X^\top WX)^{-1}X^\top(Y-p).
$$

Define working response

$$
z
=
\eta
+
W^{-1}(Y-p).
$$

Then the update can be written

$$
\beta^{new}
=
(X^\top WX)^{-1}X^\top Wz.
$$

This is **iteratively reweighted least squares**.

At each iteration, logistic regression solves a weighted least-squares problem with weights

$$
p_i(1-p_i).
$$

Observations with fitted probability near 0.5 carry more local Bernoulli information than observations with fitted probability near 0 or 1.
  $mat_deep_v2_logistic_regression_coefficient_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'interpretation',
  'Coefficient, odds ratio and probability-scale effects',
  $mat_deep_v2_logistic_regression_coefficient_500$
For predictor $X_j$,

$$
\beta_j
$$

is the change in log-odds for a one-unit increase in $X_j$, holding other predictors fixed.

Exponentiate:

$$
e^{\beta_j}
$$

is the conditional odds ratio.

But the probability change is not constant.

For a continuous predictor with no interaction,

$$
\frac{\partial p}{\partial X_j}
=
\beta_jp(1-p).
$$

![Marginal effect](/academic/categorical-data-analysis/logistic-marginal-effect.svg)

Thus the same coefficient produces its largest probability-scale change near $p=0.5$ and smaller changes near 0 or 1.

For communication, predicted probabilities or standardized risk differences are often easier to understand than log-odds.
  $mat_deep_v2_logistic_regression_coefficient_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Fisher information and asymptotic covariance of the MLE',
  $mat_deep_v2_logistic_regression_coefficient_600$
The observed negative Hessian is

$$
X^\top WX.
$$

For canonical Bernoulli logistic regression, its expectation gives Fisher information

$$
I(\beta)=X^\top WX
$$

conditional on the design.

Under regularity and increasing information,

$$
\sqrt n(\hat\beta-\beta)
\Rightarrow
N(0,I(\beta)^{-1})
$$

in the appropriate normalized form.

Software estimates covariance using the inverse observed or expected information:

$$
\widehat{\operatorname{Var}}(\hat\beta)
\approx
(X^\top\hat W X)^{-1}.
$$

This is the basis of standard errors and Wald intervals.
  $mat_deep_v2_logistic_regression_coefficient_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Wald, score and likelihood-ratio inference',
  $mat_deep_v2_logistic_regression_coefficient_700$
### Wald

For scalar coefficient,

$$
Z_W
=
\frac{\hat\beta_j-\beta_{j0}}
{SE(\hat\beta_j)}.
$$

### Score

Evaluate the score under the null and scale it by null information.

### Likelihood ratio

Compare maximized likelihoods:

$$
2[
\ell(\hat\beta_{full})
-
\ell(\hat\beta_{null})
].
$$

Under regularity, these tests are asymptotically equivalent.

In finite samples they can differ.

Wald tests can behave poorly when estimates are large or near separation. Likelihood-ratio or penalized methods can be more stable in difficult settings.
  $mat_deep_v2_logistic_regression_coefficient_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Categorical predictors, rescaling and multi-unit odds ratios',
  $mat_deep_v2_logistic_regression_coefficient_800$
If $X$ is binary,

$$
e^{\beta}
$$

compares odds for $X=1$ versus $X=0$.

If $X$ is continuous, $e^\beta$ is the OR per one-unit increase.

For a $c$-unit increase,

$$
OR(c)=e^{c\beta}.
$$

If age coefficient is $0.04$ per year, the 10-year OR is

$$
e^{0.4}\approx1.49.
$$

Rescaling predictors before fitting can make coefficients easier to communicate and improve numerical conditioning without changing fitted probabilities.
  $mat_deep_v2_logistic_regression_coefficient_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Interactions and nonlinear predictor functions',
  $mat_deep_v2_logistic_regression_coefficient_900$
With interaction

$$
\operatorname{logit}(p)
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ,
$$

the conditional OR for a one-unit increase in $X$ at $Z=z$ is

$$
e^{\beta_1+\beta_3z}.
$$

With a quadratic term

$$
\eta=\beta_0+\beta_1X+\beta_2X^2,
$$

the log-odds derivative is

$$
\beta_1+2\beta_2X.
$$

Probability-scale effects also multiply by $p(1-p)$.

Spline models generalize this idea and are often preferable to high-degree polynomials for continuous nonlinear predictors.
  $mat_deep_v2_logistic_regression_coefficient_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Marginalization and standardized risks from conditional logistic models',
  $mat_deep_v2_logistic_regression_coefficient_1000$
A logistic coefficient is conditional.

If the scientific target is a population-average risk under exposure $x$, standardize:

1. fit the conditional model;
2. for every individual, set exposure to $x$ while retaining covariates;
3. predict

$$
\hat p_i(x);
$$

4. average:

$$
\widehat P_x
=
\frac1n\sum_i\hat p_i(x).
$$

Then report contrasts such as

$$
\widehat P_1-\widehat P_0
$$

or

$$
\widehat P_1/\widehat P_0.
$$

This produces marginal risk measures from a conditional logistic model.

Uncertainty can be obtained using delta methods, bootstrap or influence-function approaches.
  $mat_deep_v2_logistic_regression_coefficient_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Non-collapsibility in logistic regression',
  $mat_deep_v2_logistic_regression_coefficient_1100$
Suppose $Z$ predicts outcome but is independent of exposure.

Then $Z$ is not a confounder.

Yet the conditional coefficient of $X$ in

$$
\operatorname{logit}P(Y=1\mid X,Z)
$$

can differ from the marginal coefficient in a model omitting $Z$.

This occurs because averaging probabilities over $Z$ and taking logits do not commute:

$$
\operatorname{logit}E[p(Z)]
\neq
E[\operatorname{logit}p(Z)].
$$

Consequently, coefficient changes across logistic models cannot be interpreted using the same collapsibility intuition as linear regression.

If model comparison is the goal, compare clearly defined estimands rather than raw coefficient movement.
  $mat_deep_v2_logistic_regression_coefficient_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Complete and quasi-complete separation',
  $mat_deep_v2_logistic_regression_coefficient_1200$
Complete separation occurs when a linear combination of predictors perfectly distinguishes outcomes.

For example, if every subject with $X>0$ has $Y=1$ and every subject with $X<0$ has $Y=0$, increasing the slope makes the likelihood approach its supremum indefinitely.

The ordinary MLE does not exist as a finite vector.

Software may show:

- huge coefficients;
- huge standard errors;
- nonconvergence;
- fitted probabilities essentially 0 or 1.

Quasi-complete separation is a related boundary case with some tied outcome patterns.

More data in overlapping predictor regions, penalization or Bayesian priors can regularize the problem.
  $mat_deep_v2_logistic_regression_coefficient_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Firth bias reduction',
  $mat_deep_v2_logistic_regression_coefficient_1300$
Small-sample logistic MLEs can have substantial finite-sample bias and diverge under separation.

Firth's method modifies the score using a penalty equivalent to adding

$$
\frac12\log|I(\beta)|
$$

to the log-likelihood.

The penalty is connected to Jeffreys prior.

It removes first-order MLE bias and often produces finite estimates under separation.

Inference can use penalized likelihood-ratio methods.

Firth regression changes the estimator; it is not simply a different standard-error calculation.
  $mat_deep_v2_logistic_regression_coefficient_1300$,
  1300,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Calibration, discrimination and overall predictive performance',
  $mat_deep_v2_logistic_regression_coefficient_1400$
A logistic model can be excellent on one performance dimension and poor on another.

### Discrimination

How well does the model rank people with events above people without events?

ROC AUC is a ranking measure.

### Calibration

Do predicted probabilities agree with observed frequencies?

![Calibration](/academic/categorical-data-analysis/calibration.svg)

Calibration intercept near 0 and slope near 1 are desirable in appropriate validation settings.

### Overall accuracy

Brier score evaluates squared probability error.

AUC alone does not tell whether predicted risks are numerically correct.

Clinical or policy usefulness additionally requires decision-analytic evaluation.
  $mat_deep_v2_logistic_regression_coefficient_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Residuals, leverage and influence in logistic regression',
  $mat_deep_v2_logistic_regression_coefficient_1500$
Common residuals include Pearson and deviance residuals.

Logistic leverage arises from the weighted hat matrix

$$
H_W
=
W^{1/2}X(X^\top WX)^{-1}X^\top W^{1/2}.
$$

Influence measures combine residual discrepancy with leverage, analogous to linear regression.

Because binary observations can only be 0 or 1, residual interpretation differs from Gaussian regression.

Diagnostics should focus on:

- unusual predictor patterns;
- observations poorly predicted relative to their covariates;
- influential cases;
- functional-form misspecification;
- calibration across risk ranges.
  $mat_deep_v2_logistic_regression_coefficient_1500$,
  1500,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Case-control sampling and logistic slopes',
  $mat_deep_v2_logistic_regression_coefficient_1600$
In case-control studies, investigators choose numbers of cases and controls.

This distorts the sample outcome prevalence and therefore the logistic intercept.

However, if sampling depends on outcome but not on exposure conditional on outcome, the exposure odds-ratio slope is preserved.

This is a retrospective-prospective invariance property of logistic likelihood.

Absolute risk prediction requires external prevalence information or appropriate sampling weights because the intercept cannot be interpreted as population baseline log-odds from the raw case-control sample.
  $mat_deep_v2_logistic_regression_coefficient_1600$,
  1600,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Logistic regression in the GLM exponential-family framework',
  $mat_deep_v2_logistic_regression_coefficient_1700$
Bernoulli likelihood belongs to the exponential family:

$$
f(y;\theta)
=
\exp\{y\theta-b(\theta)\},
$$

where

$$
\theta=\log\frac{p}{1-p}
$$

and

$$
b(\theta)=\log(1+e^\theta).
$$

Then

$$
E(Y)=b'(\theta)=p
$$

and

$$
\operatorname{Var}(Y)=b''(\theta)=p(1-p).
$$

A GLM combines:

1. random component: Bernoulli distribution;
2. systematic component: $\eta=X\beta$;
3. link: $\eta=g(p)$.

The logit is canonical because it equals the natural parameter.
  $mat_deep_v2_logistic_regression_coefficient_1700$,
  1700,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Causal interpretation: regression is estimation, not identification',
  $mat_deep_v2_logistic_regression_coefficient_1800$
An adjusted logistic coefficient is not automatically a causal odds ratio.

For causal interpretation, define potential outcomes and a target estimand.

Then justify identification assumptions such as:

- consistency;
- conditional exchangeability;
- positivity;
- appropriate handling of selection and missingness;
- correct measurement;
- appropriate model specification or doubly robust estimation.

Even after identification, odds ratios may be difficult to communicate because of non-collapsibility.

Marginal standardized risks or risk differences are often more directly causal and policy-relevant.
  $mat_deep_v2_logistic_regression_coefficient_1800$,
  1800,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Complete logistic calculation from coefficient to probability',
  $mat_deep_v2_logistic_regression_coefficient_1900$
Suppose

$$
\operatorname{logit}(p)
=
-2+0.8X.
$$

### At X=0

$$
\eta=-2.
$$

Therefore

$$
p
=
\frac{e^{-2}}{1+e^{-2}}
\approx0.119.
$$

### At X=1

$$
\eta=-1.2,
$$

so

$$
p\approx0.231.
$$

### Odds ratio

A one-unit increase multiplies odds by

$$
e^{0.8}
\approx2.226.
$$

But probability does not double:

$$
0.119\rightarrow0.231.
$$

The risk ratio here is about

$$
1.94,
$$

not 2.226.

At a different baseline risk, the same OR would produce a different probability contrast.
  $mat_deep_v2_logistic_regression_coefficient_1900$,
  1900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: fit, infer, predict, standardize and diagnose',
  $mat_deep_v2_logistic_regression_coefficient_2000$
## R

```r
fit <- glm(
  outcome ~ exposure + age + sex,
  family=binomial(),
  data=dat
)

summary(fit)

# Conditional odds ratios
exp(coef(fit))
exp(confint(fit))

# Predicted probabilities
dat$pred <- predict(
  fit,
  type="response"
)
```

Standardized risks:

```r
d1 <- transform(dat, exposure=1)
d0 <- transform(dat, exposure=0)

p1 <- mean(predict(fit,newdata=d1,type="response"))
p0 <- mean(predict(fit,newdata=d0,type="response"))

c(
  risk1=p1,
  risk0=p0,
  RD=p1-p0,
  RR=p1/p0
)
```

## Python

```python
import numpy as np
import statsmodels.formula.api as smf

fit=smf.logit(
    "outcome ~ exposure + age + C(sex)",
    data=df
).fit()

print(fit.summary())
print(np.exp(fit.params))
print(np.exp(fit.conf_int()))

df1=df.copy()
df0=df.copy()

df1["exposure"]=1
df0["exposure"]=0

p1=fit.predict(df1).mean()
p0=fit.predict(df0).mean()

print({
    "risk1":p1,
    "risk0":p0,
    "RD":p1-p0,
    "RR":p1/p0
})
```

Always distinguish the conditional OR from standardized marginal risks.
  $mat_deep_v2_logistic_regression_coefficient_2000$,
  2000,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Advanced logistic-regression problem set with solutions',
  $mat_deep_v2_logistic_regression_coefficient_2100$
### 1. Derive the score

From

$$
\ell(\beta)
=
\sum[y_i\eta_i-\log(1+e^{\eta_i})],
$$

differentiate to obtain

$$
X^\top(Y-p).
$$

### 2. Why is the Hessian negative semidefinite?

Because

$$
-X^\top WX
$$

with nonnegative diagonal weights $p_i(1-p_i)$.

### 3. Interpret beta=0.4.

A one-unit predictor increase multiplies conditional odds by

$$
e^{0.4}\approx1.49.
$$

It is not a 49% increase in probability.

### 4. What happens under complete separation?

The finite MLE may not exist; the likelihood increases as coefficients diverge.

### 5. Why can adjusted and unadjusted ORs differ without confounding?

Odds ratios are non-collapsible.

### 6. Why can a model have AUC 0.9 but poor calibration?

AUC concerns ranking, while calibration concerns numerical agreement between predicted and observed risks.

### 7. Why is case-control intercept biased for population risk?

The sampling design fixes/changes the fraction of cases, altering baseline odds.

### 8. What does IRLS do?

It repeatedly solves a weighted least-squares approximation to the logistic likelihood until convergence.
  $mat_deep_v2_logistic_regression_coefficient_2100$,
  2100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and research extensions',
  $mat_deep_v2_logistic_regression_coefficient_2200$
Advanced references include McCullagh and Nelder's *Generalized Linear Models*, Agresti's categorical-data texts, Harrell's *Regression Modeling Strategies*, and modern causal/prediction literature. Continue into penalized logistic regression, multinomial/ordinal models, mixed-effects logistic models, GEE, calibration theory and semiparametric causal standardization.
  $mat_deep_v2_logistic_regression_coefficient_2200$,
  2200,
  'draft',
  'research',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_logistic_regression_coefficient_2300$
## Logistic regression is likelihood-based modelling of binary outcomes

The model starts with a Bernoulli distribution, not with least squares.

A linear predictor is mapped to probability through the logit link.

This creates an S-shaped probability curve and a likelihood whose maximizer must be obtained iteratively.

## Three coefficient scales

### Log-odds

The raw coefficient is additive on log-odds.

### Odds ratio

Exponentiation gives a conditional multiplicative odds effect.

### Probability

Probability differences depend on the baseline covariate pattern.

The same coefficient can produce very different risk changes for low-risk and high-risk individuals.

## Estimation

The score equation

$$
X^\top(Y-p)=0
$$

balances observed outcomes against fitted probabilities.

The Hessian

$$
-X^\top WX
$$

provides curvature and Fisher information.

Newton–Raphson turns these into IRLS updates.

Thus logistic regression is both a likelihood method and an iteratively weighted least-squares algorithm.

## Inference

Wald, score and likelihood-ratio tests agree asymptotically but can differ in difficult finite samples.

Likelihood methods are often preferable when coefficients are large.

Under separation, ordinary MLEs may diverge and penalized methods such as Firth are needed.

## Model quality

Discrimination asks whether the model ranks cases above controls.

Calibration asks whether predicted risks are numerically correct.

Neither substitutes for the other.

## Conditional versus marginal interpretation

Regression coefficients are conditional.

If the scientific question concerns average population risks, standardize predictions over the covariate distribution.

This is especially important because ORs are non-collapsible.

## Causality

A logistic model does not create causal identification.

The causal question must be defined independently and justified by design/assumptions.

Regression is then one possible estimation engine.
  $mat_deep_v2_logistic_regression_coefficient_2300$,
  2300,
  'draft',
  'masters',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked prompts',
  $mat_deep_v2_logistic_regression_coefficient_2400$
## Extended mastery

1. Starting from the Bernoulli likelihood, derive the score $X^\top(Y-p)$.

2. Derive the negative Hessian $X^\top WX$.

3. Show the Newton update and rewrite it as IRLS.

4. For $\beta=.7$, compute the one-unit OR and the five-unit OR.

5. Using baseline $p=.1$, calculate the new probability after OR=2; repeat for baseline $p=.5$ and compare risk differences.

6. Explain why a coefficient can diverge under complete separation.

7. Contrast Wald and LR testing when an estimate is large.

8. Explain why AUC can be high with poor calibration.

9. Describe how to obtain standardized marginal risks from a conditional model.

10. Explain why adding a prognostic covariate can change the OR even without confounding.

11. State what additional assumptions are required before interpreting an adjusted coefficient causally.
  $mat_deep_v2_logistic_regression_coefficient_2400$,
  2400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full categorical-data chapter with probability theory, likelihood derivations, computation, diagnostics and mastery.',
  'Undergraduate through research-level categorical-data and generalized-linear-model learners.',
  'Probability, likelihood, hypothesis testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Categorical Data Analysis. Independent university-level MAT material spanning contingency-table theory, exact/asymptotic inference and generalized linear models; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='logistic-regression-coefficient';

commit;
