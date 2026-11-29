-- ============================================================
-- MAT HYPOTHESIS TESTING — ADVANCED SCHOLARLY PACK v0.1
-- Variable-depth design: 65 objectives · 106 scholarly blocks
-- BSc mathematical statistics -> MSc inference -> research-level testing
-- Includes 7 bespoke SVG visualisations
-- ============================================================

-- All new academic content is intentionally inserted as draft.
-- Visual assets expected under public/academic/hypothesis-testing/

-- ============================================================
-- LEARNING OBJECTIVES
-- ============================================================

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define statistical hypotheses as subsets of a parameter or model space and distinguish simple from composite hypotheses.',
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
  'Formulate null and alternative hypotheses from a scientific question without confusing the research claim with the tested statistical restriction.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish one-sided, two-sided, point-null, interval-null and equivalence formulations.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain the asymmetry between null and alternative roles in frequentist testing.',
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
  'Translate hypotheses among means, proportions, regression coefficients, odds ratios and likelihood parameters.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise when a point null is scientifically implausible and when a minimum-effect or equivalence region is more appropriate.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect hypotheses to parameter spaces, nuisance parameters and composite-model restrictions.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Relate hypothesis formulation to identifiability, estimands and study design before data analysis begins.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Contrast frequentist hypotheses with Bayesian model comparison and posterior-region questions without conflating their interpretations.',
  'evaluate',
  90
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
  'Construct standardized z, t, chi-square, F and score-type test statistics in classical settings.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why evidence is assessed relative to a null sampling distribution rather than by the raw statistic alone.',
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
  'Distinguish pivotal, asymptotically pivotal and non-pivotal test statistics.',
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
  'Derive likelihood-ratio, Wald and score statistics for regular parametric models.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare likelihood-ratio, Wald and score tests in finite samples and asymptotically.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'State and apply the Neyman-Pearson lemma for simple-versus-simple testing.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain monotone likelihood ratio arguments and uniformly most powerful one-sided tests.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise nonstandard test-statistic distributions arising at boundaries, under weak identification or after model selection.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect permutation, randomisation and bootstrap reference distributions to test-statistic construction.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'test-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define a p-value as a tail-area measure computed under a specified null model and test statistic.',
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
  'Calculate one-sided and two-sided p-values from exact, asymptotic and permutation reference distributions.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why a p-value is not the posterior probability that the null hypothesis is true.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Relate p-values to nested rejection regions and test inversion.',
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
  'Distinguish valid, conservative, anti-conservative and super-uniform p-values.',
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
  'Explain the effect of discreteness, nuisance parameters and data-dependent test choices on p-value validity.',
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
  'Interpret p-values jointly with effect estimates, confidence intervals and design assumptions.',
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
  'Analyse the consequences of optional stopping, repeated looks and selective reporting on nominal p-values.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use adjusted p-values and false-discovery-rate procedures in multiple-testing settings.',
  'apply',
  90
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare exact, asymptotic, permutation and bootstrap p-values.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect p-values to compatibility with a model while avoiding binary significance language as the sole inferential conclusion.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug = 'p-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the significance level as a pre-specified upper bound on Type I error for a testing procedure.',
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
  'Construct rejection regions with a specified size or level in standard parametric tests.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish test size, nominal level, achieved level and observed p-value.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why alpha should be chosen before inspecting the realised test statistic.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Relate alpha to confidence level, critical values and rejection-region geometry.',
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
  'Discuss context-sensitive alpha choices rather than treating 0.05 as a universal scientific constant.',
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
  'Explain how multiplicity, sequential monitoring and adaptive analysis can inflate familywise Type I error if unadjusted.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect alpha spending and error-rate allocation to modern confirmatory trial and sequential-testing designs.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'significance-level'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define Type I error as rejection of a null hypothesis when the null restriction is true.',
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
  'Calculate Type I error probabilities from a rejection region under simple null models.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish pointwise Type I error from supremum size over a composite null.',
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
  'Explain why a level-alpha test controls Type I error probabilistically rather than eliminating false positives.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise inflation of Type I error caused by repeated testing, data dredging and optional stopping.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Bonferroni and familywise-error-control logic for multiple confirmatory tests.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish familywise error rate from false discovery rate.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Type I error control to confirmatory evidence, preregistration and reproducible research practice.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'type-i-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define Type II error as failure to reject the null under a specified alternative parameter value.',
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
  'Calculate beta for one-sample mean and proportion tests under fixed alternatives.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why Type II error is a function of the alternative and is not a single universal number for a composite alternative.',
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
  'Relate beta to effect size, standard error, sample size, alpha and test direction.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish low power from evidence supporting the null hypothesis.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain the role of minimum scientifically important effects in power and beta calculations.',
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
  'Connect Type II error to acceptance regions and overlapping sampling distributions.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise how model misspecification, measurement error and poor design can alter practical detection probability.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'type-ii-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define statistical power as the probability of rejecting the null under a specified alternative.',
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
  'Derive power functions for one-sided and two-sided z tests.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain how effect size, variance, sample size and alpha jointly determine power.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive approximate sample-size formulas for detecting mean and proportion effects.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish prospective design power, post hoc observed power and confidence-interval-based assessment.',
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
  'Explain why observed post hoc power is generally uninformative once the p-value and estimate are known.',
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
  'Interpret power as a function over the alternative parameter space rather than a single property of a test.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare power of competing tests, including parametric and nonparametric procedures.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Neyman-Pearson optimality, UMP tests and local asymptotic power.',
  'analyse',
  90
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain multiplicity, interim monitoring, attrition and noncompliance effects on planned power.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect power and sample-size design to precision, minimum detectable effects, ethics and resource constraints.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug = 'statistical-power'
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- NULL-ALTERNATIVE-HYPOTHESES
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Statistical hypotheses as subsets of a model space
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Statistical hypotheses as subsets of a model space',
  $mat_hyp_null_alternative_hypotheses_100$
A statistical hypothesis is a restriction on the probability model governing observable data.

Let

$$
\{P_\theta:\theta\in\Theta\}
$$

be a parametric statistical model.

A null hypothesis can be written

$$
H_0:\theta\in\Theta_0,
$$

while the alternative is

$$
H_1:\theta\in\Theta_1,
$$

where typically

$$
\Theta_0\cap\Theta_1=\varnothing.
$$

For a point null,

$$
H_0:\theta=\theta_0,
$$

the null parameter space contains one point.

For a composite null, such as

$$
H_0:\theta\le0,
$$

it contains many parameter values.

This parameter-space formulation extends naturally to regression models, survival models, likelihood theory and multivariate parameters.
  $mat_hyp_null_alternative_hypotheses_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal inferential object and its repeated-sampling meaning.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Statistical hypotheses as subsets of a model space'
  );

-- ------------------------------------------------------------
-- 110 · Null and alternative hypotheses are not symmetric roles
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Null and alternative hypotheses are not symmetric roles',
  $mat_hyp_null_alternative_hypotheses_110$
In frequentist testing, the null and alternative play different operational roles.

The null determines the reference distribution used to calibrate a test.

The rejection rule is designed to control the probability of falsely rejecting parameter values in

$$
\Theta_0.
$$

The alternative determines what departures the test is intended to detect and therefore influences power.

Rejecting $H_0$ is not logically equivalent to proving $H_1$ with certainty.

Failing to reject $H_0$ is not equivalent to proving $H_0$ true.
  $mat_hyp_null_alternative_hypotheses_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Null and alternative hypotheses are not symmetric roles'
  );

-- ------------------------------------------------------------
-- 120 · Simple versus composite hypotheses
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Simple versus composite hypotheses',
  $mat_hyp_null_alternative_hypotheses_120$
A hypothesis is **simple** if it completely specifies the probability distribution.

For example, if

$$
X\sim N(\mu,1),
$$

then

$$
H_0:\mu=0
$$

is simple.

A hypothesis is **composite** if it contains multiple distributions, such as

$$
H_1:\mu>0.
$$

For a composite null, the size of a test is commonly

$$
\sup_{\theta\in\Theta_0}
P_\theta(\text{reject }H_0).
$$

A level-$\alpha$ test keeps this supremum at or below $\alpha$.
  $mat_hyp_null_alternative_hypotheses_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Simple versus composite hypotheses'
  );

-- ------------------------------------------------------------
-- 130 · One-sided and two-sided alternatives
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'One-sided and two-sided alternatives',
  $mat_hyp_null_alternative_hypotheses_130$
A two-sided alternative asks whether the parameter differs in either direction:

$$
H_0:\theta=\theta_0,
\qquad
H_1:\theta\ne\theta_0.
$$

A one-sided alternative specifies direction:

$$
H_1:\theta>\theta_0
$$

or

$$
H_1:\theta<\theta_0.
$$

The direction should be justified by the scientific question before examining the data.

Changing to a one-sided test after observing the effect direction invalidates nominal calibration.
  $mat_hyp_null_alternative_hypotheses_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'One-sided and two-sided alternatives'
  );

-- ------------------------------------------------------------
-- 140 · Translating scientific questions into statistical hypotheses
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Translating scientific questions into statistical hypotheses',
  $mat_hyp_null_alternative_hypotheses_140$
Suppose a trial compares treatment and control using

$$
\Delta=\mu_T-\mu_C.
$$

A conventional superiority question may be

$$
H_0:\Delta=0,
\qquad
H_1:\Delta\ne0.
$$

A directional version may be

$$
H_0:\Delta\le0,
\qquad
H_1:\Delta>0.
$$

If a meaningful margin $\delta>0$ matters,

$$
H_0:\Delta\le\delta,
\qquad
H_1:\Delta>\delta.
$$

The last formulation targets scientific relevance, not merely non-zero difference.
  $mat_hyp_null_alternative_hypotheses_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect formal testing theory to realistic scientific design choices.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Translating scientific questions into statistical hypotheses'
  );

-- ------------------------------------------------------------
-- 150 · Interval nulls, equivalence and non-inferiority
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Interval nulls, equivalence and non-inferiority',
  $mat_hyp_null_alternative_hypotheses_150$
For equivalence, define an acceptable region

$$
-\Delta<\theta<\Delta.
$$

The null is non-equivalence:

$$
H_0:
\theta\le-\Delta
\quad\text{or}\quad
\theta\ge\Delta,
$$

while

$$
H_1:
-\Delta<\theta<\Delta.
$$

The two one-sided tests procedure evaluates both boundaries.

For non-inferiority, a typical formulation is

$$
H_0:\theta\le-\Delta,
\qquad
H_1:\theta>-\Delta.
$$
  $mat_hyp_null_alternative_hypotheses_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Interval nulls, equivalence and non-inferiority'
  );

-- ------------------------------------------------------------
-- 160 · Nuisance parameters and composite restrictions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Nuisance parameters and composite restrictions',
  $mat_hyp_null_alternative_hypotheses_160$
Many tests concern one parameter while others remain unknown.

For

$$
X_i\sim N(\mu,\sigma^2)
$$

with

$$
H_0:\mu=\mu_0,
$$

$\sigma^2$ is a nuisance parameter.

The Student $t$ statistic removes it through a pivotal ratio.

More generally nuisance parameters may be estimated under the null, profiled out, conditioned away or handled asymptotically.
  $mat_hyp_null_alternative_hypotheses_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Nuisance parameters and composite restrictions'
  );

-- ------------------------------------------------------------
-- 170 · Hypotheses in regression and generalized linear models
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Hypotheses in regression and generalized linear models',
  $mat_hyp_null_alternative_hypotheses_170$
In regression,

$$
Y=X\beta+\varepsilon,
$$

one may test

$$
H_0:\beta_j=0
$$

or jointly

$$
H_0:R\beta=r.
$$

In logistic regression,

$$
\beta_j=0
$$

corresponds to an odds ratio

$$
e^{\beta_j}=1.
$$

The null value therefore depends on parameter scale: zero for differences and log-ratios, one for ratios.
  $mat_hyp_null_alternative_hypotheses_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Hypotheses in regression and generalized linear models'
  );

-- ------------------------------------------------------------
-- 180 · Hypothesis formulation, estimands and identification
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Hypothesis formulation, estimands and identification',
  $mat_hyp_null_alternative_hypotheses_180$
A hypothesis must target a well-defined estimand.

For a causal effect

$$
\tau=E[Y(1)-Y(0)],
$$

testing

$$
H_0:\tau=0
$$

is meaningful only if the design and assumptions identify $\tau$.

Hypothesis testing cannot repair an unidentified estimand.

The scientific target must therefore be defined before the inferential procedure.
  $mat_hyp_null_alternative_hypotheses_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Hypothesis formulation, estimands and identification'
  );

-- ------------------------------------------------------------
-- 190 · Why failure to reject is not evidence of equality
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why failure to reject is not evidence of equality',
  $mat_hyp_null_alternative_hypotheses_190$
Suppose

$$
\hat\Delta=2
$$

with standard error

$$
5.
$$

Then

$$
z=\frac25=0.4,
$$

so the p-value is large.

The data are compatible with zero but also with meaningful positive or negative effects because precision is poor.

Failure to reject

$$
H_0:\Delta=0
$$

does not establish equality.

Equivalence requires an equivalence design and margin.
  $mat_hyp_null_alternative_hypotheses_190$,
  190,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Demonstrate why a tempting inferential shortcut or interpretation fails.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why failure to reject is not evidence of equality'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: hypotheses partition parameter space
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: hypotheses partition parameter space',
  $mat_hyp_null_alternative_hypotheses_200$
![Null and alternative regions in parameter space](/academic/hypothesis-testing/null-alternative-hypotheses.svg)

The point null at

$$
\theta=0
$$

occupies one part of parameter space and the two-sided alternative occupies the remainder.

More complex tests may use intervals, inequalities or multidimensional restrictions, but the same geometric idea applies.
  $mat_hyp_null_alternative_hypotheses_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact operating-characteristic interpretation.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: hypotheses partition parameter space'
  );

-- ------------------------------------------------------------
-- 210 · Frequentist hypotheses versus Bayesian questions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Frequentist hypotheses versus Bayesian questions',
  $mat_hyp_null_alternative_hypotheses_210$
Frequentist testing calibrates sampling rules under specified parameter values.

Bayesian inference instead conditions on observed data:

$$
p(\theta\mid y)
\propto
p(y\mid\theta)p(\theta).
$$

Bayesian questions may involve posterior probabilities, posterior regions or Bayes factors.

A p-value is not

$$
P(H_0\mid y).
$$

The frameworks answer different probability questions.
  $mat_hyp_null_alternative_hypotheses_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Frequentist hypotheses versus Bayesian questions'
  );

-- ------------------------------------------------------------
-- 220 · Encoding hypothesis restrictions in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Encoding hypothesis restrictions in R and Python',
  $mat_hyp_null_alternative_hypotheses_220$
## R

```r
mu0 <- 10
x <- c(9.7, 10.2, 10.5, 9.9, 10.8)

t.test(
  x,
  mu = mu0,
  alternative = "two.sided"
)
```

## Python

```python
import numpy as np
from scipy.stats import ttest_1samp

x = np.array([9.7,10.2,10.5,9.9,10.8])

ttest_1samp(
    x,
    popmean=10,
    alternative="two-sided"
)
```
  $mat_hyp_null_alternative_hypotheses_220$,
  220,
  'draft',
  'masters',
  4,
  10,
  'Connect testing theory to reproducible R and Python calculation.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Encoding hypothesis restrictions in R and Python'
  );

-- ------------------------------------------------------------
-- 230 · Common errors and mastery checks: null and alternative hypotheses
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: null and alternative hypotheses',
  $mat_hyp_null_alternative_hypotheses_230$
Common errors include:

1. writing hypotheses about an observed statistic rather than a population parameter;
2. choosing direction after seeing data;
3. treating failure to reject as acceptance;
4. defaulting to a point null when a meaningful interval matters;
5. ignoring nuisance parameters;
6. ignoring estimand identification.

### Mastery check

A superiority margin may require

$$
H_0:\theta\le\delta
$$

against

$$
H_1:\theta>\delta.
$$
  $mat_hyp_null_alternative_hypotheses_230$,
  230,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common testing errors and consolidate conceptual mastery.',
  'BSc hypothesis formulation through MSc model-space and research estimand reasoning.',
  'Parameters, estimands, sampling distributions and basic probability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'null-alternative-hypotheses'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: null and alternative hypotheses'
  );


-- ============================================================
-- TEST-STATISTIC
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Test statistics and null reference distributions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Test statistics and null reference distributions',
  $mat_hyp_test_statistic_100$
A test statistic is a function

$$
T=T(X_1,\ldots,X_n)
$$

used to order datasets according to incompatibility with a null hypothesis.

Evidence is interpreted relative to the distribution of $T$ under $H_0$.

A complete procedure requires a statistic, a null reference distribution and a rejection rule.
  $mat_hyp_test_statistic_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal inferential object and its repeated-sampling meaning.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Test statistics and null reference distributions'
  );

-- ------------------------------------------------------------
-- 110 · Standardisation: signal relative to null uncertainty
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Standardisation: signal relative to null uncertainty',
  $mat_hyp_test_statistic_110$
Many classical statistics have the form

$$
T=
\frac{\text{estimate}-\text{null value}}{\text{standard error}}.
$$

For a known-variance mean test,

$$
Z=
\frac{\bar X-\mu_0}{\sigma/\sqrt n}.
$$

The numerator measures departure and the denominator measures expected sampling fluctuation.
  $mat_hyp_test_statistic_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Standardisation: signal relative to null uncertainty'
  );

-- ------------------------------------------------------------
-- 120 · One-sample z and t statistics
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'One-sample z and t statistics',
  $mat_hyp_test_statistic_120$
With known $\sigma$ and normal sampling,

$$
Z=
\frac{\bar X-\mu_0}{\sigma/\sqrt n}
\sim N(0,1)
$$

under $H_0$.

With unknown $\sigma$,

$$
T=
\frac{\bar X-\mu_0}{S/\sqrt n}
\sim t_{n-1}
$$

under normal sampling.

The t distribution reflects uncertainty from estimating $\sigma$.
  $mat_hyp_test_statistic_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a testing formula from sampling distributions, probability or asymptotic reasoning.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'One-sample z and t statistics'
  );

-- ------------------------------------------------------------
-- 130 · Chi-square and F statistics
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Chi-square and F statistics',
  $mat_hyp_test_statistic_130$
For normal data,

$$
\frac{(n-1)S^2}{\sigma_0^2}
\sim\chi^2_{n-1}
$$

under a variance null.

Ratios of independent scaled chi-square variables generate F statistics.

ANOVA and regression F tests compare model-improvement or explained variation against residual variation.
  $mat_hyp_test_statistic_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Chi-square and F statistics'
  );

-- ------------------------------------------------------------
-- 140 · Neyman-Pearson lemma for simple-versus-simple tests
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Neyman-Pearson lemma for simple-versus-simple tests',
  $mat_hyp_test_statistic_140$
For

$$
H_0:\theta=\theta_0
$$

versus

$$
H_1:\theta=\theta_1,
$$

the most powerful level-$\alpha$ test rejects for sufficiently large

$$
\frac{L(\theta_1;x)}{L(\theta_0;x)}.
$$

This gives a formal optimality foundation for likelihood-based testing.
  $mat_hyp_test_statistic_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a core optimality or asymptotic theorem used in hypothesis testing.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Neyman-Pearson lemma for simple-versus-simple tests'
  );

-- ------------------------------------------------------------
-- 150 · Monotone likelihood ratios and uniformly most powerful tests
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Monotone likelihood ratios and uniformly most powerful tests',
  $mat_hyp_test_statistic_150$
For one-parameter families with monotone likelihood ratio in $T$, one-sided alternatives often admit uniformly most powerful tests.

A region such as

$$
T>c
$$

can maximise power simultaneously over all alternatives in the specified direction.

Broad UMP results are much rarer for two-sided alternatives.
  $mat_hyp_test_statistic_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Monotone likelihood ratios and uniformly most powerful tests'
  );

-- ------------------------------------------------------------
-- 160 · Likelihood-ratio test statistic
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Likelihood-ratio test statistic',
  $mat_hyp_test_statistic_160$
Define

$$
\Lambda=
\frac{\sup_{\theta\in\Theta_0}L(\theta)}
{\sup_{\theta\in\Theta}L(\theta)}.
$$

Small $\Lambda$ indicates loss of fit under the null restriction.

Under regularity,

$$
-2\log\Lambda
\Rightarrow
\chi^2_r,
$$

where $r$ is the number of independent restrictions.

This is Wilks' theorem.
  $mat_hyp_test_statistic_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Likelihood-ratio test statistic'
  );

-- ------------------------------------------------------------
-- 170 · Wald test statistic
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Wald test statistic',
  $mat_hyp_test_statistic_170$
For testing

$$
H_0:\theta=\theta_0,
$$

a scalar Wald statistic is

$$
W=
\frac{(\hat\theta-\theta_0)^2}
{\widehat{\operatorname{Var}}(\hat\theta)}.
$$

Under regularity,

$$
W\Rightarrow\chi^2_1.
$$

Wald tests are convenient but can behave poorly near boundaries or under awkward parameterisations.
  $mat_hyp_test_statistic_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Wald test statistic'
  );

-- ------------------------------------------------------------
-- 180 · Score test statistic
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Score test statistic',
  $mat_hyp_test_statistic_180$
Let

$$
U(\theta)=\frac{\partial\ell(\theta)}{\partial\theta}.
$$

The score statistic at the null is

$$
S=
\frac{U(\theta_0)^2}{I(\theta_0)}.
$$

Under regularity,

$$
S\Rightarrow\chi^2_1.
$$

Only the null model must be fitted.
  $mat_hyp_test_statistic_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Score test statistic'
  );

-- ------------------------------------------------------------
-- 190 · Likelihood-ratio, Wald and score: asymptotic equivalence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Likelihood-ratio, Wald and score: asymptotic equivalence',
  $mat_hyp_test_statistic_190$
Under regularity, likelihood-ratio, Wald and score tests are asymptotically equivalent under the null and local alternatives.

Finite-sample results can differ.

Likelihood-ratio tests are often more invariant, Wald tests more parameterisation-sensitive, and score tests attractive when fitting only the null model is easier.
  $mat_hyp_test_statistic_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Likelihood-ratio, Wald and score: asymptotic equivalence'
  );

-- ------------------------------------------------------------
-- 200 · Boundary parameters and nonstandard null distributions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Boundary parameters and nonstandard null distributions',
  $mat_hyp_test_statistic_200$
Wilks' theorem can fail when the null lies on the boundary.

For testing a variance component

$$
H_0:\tau^2=0
$$

with

$$
\tau^2\ge0,
$$

the likelihood-ratio limit may be a mixture rather than ordinary $\chi^2_1$.

Weak identification, change points and nuisance parameters present only under the alternative create other nonstandard limits.
  $mat_hyp_test_statistic_200$,
  200,
  'draft',
  'research',
  5,
  10,
  'Explain a nonstandard setting where ordinary reference distributions or inferential rules break down.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Boundary parameters and nonstandard null distributions'
  );

-- ------------------------------------------------------------
-- 210 · Permutation and randomisation test statistics
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Permutation and randomisation test statistics',
  $mat_hyp_test_statistic_210$
Under a randomised design, one can recompute the statistic over assignments allowed by the design.

The resulting randomisation distribution provides a finite-sample reference law under the sharp null.

Validity is design-based rather than dependent on a parametric outcome model.
  $mat_hyp_test_statistic_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Permutation and randomisation test statistics'
  );

-- ------------------------------------------------------------
-- 220 · Bootstrap calibration of test statistics
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bootstrap calibration of test statistics',
  $mat_hyp_test_statistic_220$
Bootstrap testing may:

1. fit the null model;
2. simulate data under the null;
3. recompute the test statistic;
4. compare the observed statistic with the simulated null distribution.

Bootstrap validity requires a resampling scheme matching the null and dependence structure.
  $mat_hyp_test_statistic_220$,
  220,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bootstrap calibration of test statistics'
  );

-- ------------------------------------------------------------
-- 230 · Worked z-test statistic and rejection rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked z-test statistic and rejection rule',
  $mat_hyp_test_statistic_230$
Suppose

$$
\bar X=104,\quad
\mu_0=100,\quad
\sigma=12,\quad
n=36.
$$

Then

$$
Z=
\frac{104-100}{12/\sqrt{36}}
=2.
$$

For a two-sided 5% test, reject when

$$
|Z|>1.96.
$$

The observation therefore lies in the rejection region.
  $mat_hyp_test_statistic_230$,
  230,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop a complete numerical or symbolic testing example.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked z-test statistic and rejection rule'
  );

-- ------------------------------------------------------------
-- 240 · Classical test statistics in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Classical test statistics in R and Python',
  $mat_hyp_test_statistic_240$
## R

```r
set.seed(1)
x <- rnorm(50, mean = 0.35, sd = 1)
t.test(x, mu = 0)
```

## Python

```python
import numpy as np
from scipy.stats import ttest_1samp

rng = np.random.default_rng(1)
x = rng.normal(0.35, 1, 50)

ttest_1samp(x, popmean=0)
```
  $mat_hyp_test_statistic_240$,
  240,
  'draft',
  'masters',
  4,
  10,
  'Connect testing theory to reproducible R and Python calculation.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Classical test statistics in R and Python'
  );

-- ------------------------------------------------------------
-- 250 · Graphical intuition: a statistic is judged against a reference distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: a statistic is judged against a reference distribution',
  $mat_hyp_test_statistic_250$
![Null and alternative distributions with a rejection region](/academic/hypothesis-testing/test-statistic.svg)

The critical boundary is calibrated under the null.

Null mass beyond the boundary is Type I error.

Alternative mass beyond it contributes to power.
  $mat_hyp_test_statistic_250$,
  250,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact operating-characteristic interpretation.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: a statistic is judged against a reference distribution'
  );

-- ------------------------------------------------------------
-- 260 · Common errors and mastery checks: test statistics
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: test statistics',
  $mat_hyp_test_statistic_260$
Common errors include:

1. interpreting a raw statistic without its reference law;
2. assuming every statistic is standard normal;
3. confusing observed value with null distribution;
4. applying a Wald test at a boundary without checking validity;
5. assuming LR, Wald and score tests are identical in finite samples;
6. permuting data without respecting exchangeability or randomisation.

### Mastery check

A statistic becomes inferential evidence only after a valid reference distribution has been specified.
  $mat_hyp_test_statistic_260$,
  260,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common testing errors and consolidate conceptual mastery.',
  'BSc classical tests through MSc likelihood theory and research-level nonstandard inference.',
  'Sampling distributions, likelihood, standard errors and asymptotic concepts.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'test-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: test statistics'
  );


-- ============================================================
-- P-VALUE
-- ============================================================

-- ------------------------------------------------------------
-- 100 · P-values as tail probabilities under a null model
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'P-values as tail probabilities under a null model',
  $mat_hyp_p_value_100$
For a right-tailed statistic,

$$
p=P_{H_0}(T\ge T_{\text{obs}}).
$$

For a symmetric two-sided test, often

$$
p=P_{H_0}(|T|\ge|T_{\text{obs}}|).
$$

The probability is computed assuming the null model used for calibration.

It is not

$$
P(H_0\mid\text{data}).
$$
  $mat_hyp_p_value_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal inferential object and its repeated-sampling meaning.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'P-values as tail probabilities under a null model'
  );

-- ------------------------------------------------------------
-- 110 · The conditioning direction matters
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'The conditioning direction matters',
  $mat_hyp_p_value_110$
A p-value has the form

$$
P(\text{data as or more extreme}\mid H_0).
$$

A posterior probability has the opposite direction:

$$
P(H_0\mid\text{data}).
$$

These are not interchangeable.

Posterior probabilities require prior information and a likelihood.
  $mat_hyp_p_value_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'The conditioning direction matters'
  );

-- ------------------------------------------------------------
-- 120 · One-sided and two-sided normal-reference p-values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'One-sided and two-sided normal-reference p-values',
  $mat_hyp_p_value_120$
For observed $z$:

$$
p_{\text{right}}=1-\Phi(z),
$$

$$
p_{\text{left}}=\Phi(z),
$$

and for a symmetric two-sided test,

$$
p_{\text{two}}=
2[1-\Phi(|z|)].
$$

If $z=2$,

$$
p\approx0.0455.
$$
  $mat_hyp_p_value_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a testing formula from sampling distributions, probability or asymptotic reasoning.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'One-sided and two-sided normal-reference p-values'
  );

-- ------------------------------------------------------------
-- 130 · P-values and nested rejection regions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'P-values and nested rejection regions',
  $mat_hyp_p_value_130$
For nested continuous rejection regions, the p-value is the smallest significance level at which the observed result would be rejected.

Thus

$$
p\le\alpha
$$

if and only if the observed statistic lies in the level-$\alpha$ rejection region.
  $mat_hyp_p_value_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a core optimality or asymptotic theorem used in hypothesis testing.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'P-values and nested rejection regions'
  );

-- ------------------------------------------------------------
-- 140 · Validity and super-uniformity under the null
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Validity and super-uniformity under the null',
  $mat_hyp_p_value_140$
A valid p-value satisfies

$$
P_\theta(p\le u)\le u
$$

for all null $\theta$ and $0\le u\le1$.

Exact continuous p-values are often uniform under the null.

Discrete exact p-values are commonly conservative.

Anti-conservative p-values violate the inequality and inflate false rejections.
  $mat_hyp_p_value_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a core optimality or asymptotic theorem used in hypothesis testing.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Validity and super-uniformity under the null'
  );

-- ------------------------------------------------------------
-- 150 · Discrete tests and conservative p-values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Discrete tests and conservative p-values',
  $mat_hyp_p_value_150$
For binomial or other discrete statistics, the p-value distribution cannot be exactly continuous uniform.

Exact procedures often satisfy

$$
P(p\le\alpha)\le\alpha
$$

strictly.

Mid-p methods reduce conservatism but generally sacrifice strict exact validity.

The choice is an inferential trade-off.
  $mat_hyp_p_value_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Discrete tests and conservative p-values'
  );

-- ------------------------------------------------------------
-- 160 · P-values with nuisance parameters
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'P-values with nuisance parameters',
  $mat_hyp_p_value_160$
For a composite null, one conservative construction is

$$
p=
\sup_{\theta\in\Theta_0}
P_\theta(T\ge T_{\text{obs}}).
$$

Other strategies include conditioning, profiling, asymptotic pivots and parametric bootstrap.

The phrase “the p-value” can therefore hide substantial methodological choices.
  $mat_hyp_p_value_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'P-values with nuisance parameters'
  );

-- ------------------------------------------------------------
-- 170 · Permutation and randomisation p-values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Permutation and randomisation p-values',
  $mat_hyp_p_value_170$
With $B$ random permutations, a common Monte Carlo p-value is

$$
p=
\frac{1+\#\{T_b^*\ge T_{\text{obs}}\}}{B+1}.
$$

The +1 correction avoids zero p-values and supports finite-simulation validity under the appropriate exchangeability or randomisation conditions.
  $mat_hyp_p_value_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Permutation and randomisation p-values'
  );

-- ------------------------------------------------------------
-- 180 · Optional stopping and repeated looks
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Optional stopping and repeated looks',
  $mat_hyp_p_value_180$
Repeatedly checking an ordinary fixed-sample p-value and stopping when

$$
p<0.05
$$

inflates false-positive probability.

Sequential methods use alpha spending, group-sequential boundaries, always-valid p-values or related evidence processes.

The stopping rule is part of the inferential procedure.
  $mat_hyp_p_value_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Optional stopping and repeated looks'
  );

-- ------------------------------------------------------------
-- 190 · Multiple testing and adjusted p-values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Multiple testing and adjusted p-values',
  $mat_hyp_p_value_190$
With $m$ hypotheses, Bonferroni rejects $H_j$ when

$$
p_j\le\alpha/m.
$$

Holm's step-down method improves power while maintaining familywise error control.

Adjusted p-values allow direct comparison with the chosen familywise threshold.
  $mat_hyp_p_value_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Multiple testing and adjusted p-values'
  );

-- ------------------------------------------------------------
-- 200 · False discovery rate and p-value ordering
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'False discovery rate and p-value ordering',
  $mat_hyp_p_value_200$
Order p-values

$$
p_{(1)}\le\cdots\le p_{(m)}.
$$

Benjamini-Hochberg finds the largest $k$ satisfying

$$
p_{(k)}\le\frac{k}{m}q
$$

and rejects up to that index.

The target is false discovery rate, not familywise probability of any false rejection.
  $mat_hyp_p_value_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'False discovery rate and p-value ordering'
  );

-- ------------------------------------------------------------
-- 210 · P-values, confidence intervals and effect estimates
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'P-values, confidence intervals and effect estimates',
  $mat_hyp_p_value_210$
For many regular two-sided procedures, a null value is rejected at level $\alpha$ exactly when the corresponding

$$
100(1-\alpha)\%
$$

confidence interval excludes it.

The interval additionally communicates effect magnitude and precision.

A small p-value does not imply a large effect.
  $mat_hyp_p_value_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'P-values, confidence intervals and effect estimates'
  );

-- ------------------------------------------------------------
-- 220 · Data-dependent analyses and selective p-values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Data-dependent analyses and selective p-values',
  $mat_hyp_p_value_220$
Choosing outcomes, subgroups, transformations, covariates or models after inspecting the same data invalidates ordinary p-values unless selection is accounted for.

Selective inference, data splitting and preregistration are ways to manage this problem.

The inferential unit is the full analysis algorithm, not the final command.
  $mat_hyp_p_value_220$,
  220,
  'draft',
  'research',
  5,
  10,
  'Explain a nonstandard setting where ordinary reference distributions or inferential rules break down.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Data-dependent analyses and selective p-values'
  );

-- ------------------------------------------------------------
-- 230 · Worked interpretation of a p-value
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked interpretation of a p-value',
  $mat_hyp_p_value_230$
If

$$
z=2.40,
$$

then

$$
p=
2[1-\Phi(2.40)]
\approx0.0164.
$$

A correct interpretation is that, under the null model, a result at least this extreme in the chosen two-sided sense would occur about 1.6% of the time.

It is not a 1.6% probability that the null is true.
  $mat_hyp_p_value_230$,
  230,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop a complete numerical or symbolic testing example.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked interpretation of a p-value'
  );

-- ------------------------------------------------------------
-- 240 · Adjusted p-values in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Adjusted p-values in R and Python',
  $mat_hyp_p_value_240$
## R

```r
p.adjust(
  c(0.001,0.02,0.04,0.20),
  method="holm"
)

p.adjust(
  c(0.001,0.02,0.04,0.20),
  method="BH"
)
```

## Python

```python
from statsmodels.stats.multitest import multipletests

p=[0.001,0.02,0.04,0.20]

multipletests(p, method="holm")
multipletests(p, method="fdr_bh")
```
  $mat_hyp_p_value_240$,
  240,
  'draft',
  'masters',
  4,
  10,
  'Connect testing theory to reproducible R and Python calculation.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Adjusted p-values in R and Python'
  );

-- ------------------------------------------------------------
-- 250 · Graphical intuition: the p-value is a null-tail area
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: the p-value is a null-tail area',
  $mat_hyp_p_value_250$
![Two-sided p-value represented as tail area under the null distribution](/academic/hypothesis-testing/p-value.svg)

The observed magnitude determines what counts as at least as extreme.

The shaded area is computed under the null reference distribution.

It does not represent the probability that the null hypothesis is true.
  $mat_hyp_p_value_250$,
  250,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact operating-characteristic interpretation.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: the p-value is a null-tail area'
  );

-- ------------------------------------------------------------
-- 260 · Common errors and mastery checks: p-values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: p-values',
  $mat_hyp_p_value_260$
Common errors include:

1. interpreting $p$ as $P(H_0\mid\text{data})$;
2. treating $p>0.05$ as proof of no effect;
3. treating $p<0.05$ as evidence of importance;
4. ignoring multiplicity and optional stopping;
5. reporting only binary significance labels;
6. assuming software automatically accounts for design complexity.

### Mastery check

A p-value measures null-calibrated extremeness, not posterior belief.
  $mat_hyp_p_value_260$,
  260,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common testing errors and consolidate conceptual mastery.',
  'BSc p-value calculation through advanced validity, multiplicity and selective-inference reasoning.',
  'Test statistics, null distributions, probability tails and significance levels.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'p-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: p-values'
  );


-- ============================================================
-- SIGNIFICANCE-LEVEL
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Significance level as Type I error control
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Significance level as Type I error control',
  $mat_hyp_significance_level_100$
A test has level $\alpha$ if

$$
P_{H_0}(\text{reject }H_0)\le\alpha
$$

for a simple null, or

$$
\sup_{\theta\in\Theta_0}
P_\theta(\text{reject }H_0)\le\alpha
$$

for a composite null.

It is a repeated-sampling property of the procedure.
  $mat_hyp_significance_level_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal inferential object and its repeated-sampling meaning.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Significance level as Type I error control'
  );

-- ------------------------------------------------------------
-- 110 · Nominal level, achieved level and size
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Nominal level, achieved level and size',
  $mat_hyp_significance_level_110$
The nominal level is the intended threshold.

The achieved rejection probability can be smaller, especially for discrete tests.

The size is the maximum null rejection probability over the composite null parameter space.
  $mat_hyp_significance_level_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Nominal level, achieved level and size'
  );

-- ------------------------------------------------------------
-- 120 · Critical values from alpha
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Critical values from alpha',
  $mat_hyp_significance_level_120$
For a right-tailed z test,

$$
P(Z>z_{1-\alpha})=\alpha.
$$

For a two-sided test,

$$
P(|Z|>z_{1-\alpha/2})=\alpha.
$$

At $\alpha=0.05$, the familiar two-sided critical value is approximately $1.96$.
  $mat_hyp_significance_level_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a testing formula from sampling distributions, probability or asymptotic reasoning.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Critical values from alpha'
  );

-- ------------------------------------------------------------
-- 130 · Alpha and confidence level duality
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Alpha and confidence level duality',
  $mat_hyp_significance_level_130$
Testing at significance level $\alpha$ often corresponds to a

$$
100(1-\alpha)\%
$$

confidence interval.

A null value is rejected precisely when it falls outside the inverted confidence set.
  $mat_hyp_significance_level_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Alpha and confidence level duality'
  );

-- ------------------------------------------------------------
-- 140 · Why 0.05 is not a law of nature
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Why 0.05 is not a law of nature',
  $mat_hyp_significance_level_140$
The conventional threshold $0.05$ is historical, not universal.

An appropriate alpha depends on consequences of errors, multiplicity, prior plausibility, confirmatory stakes and feasibility.

Threshold choice is partly a decision-design problem.
  $mat_hyp_significance_level_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why 0.05 is not a law of nature'
  );

-- ------------------------------------------------------------
-- 150 · Multiplicity and familywise alpha
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Multiplicity and familywise alpha',
  $mat_hyp_significance_level_150$
For $m$ independent tests each at alpha,

$$
P(\text{at least one false rejection})
=
1-(1-\alpha)^m.
$$

For $m=20$ and $\alpha=0.05$, this is about $0.642$.

Bonferroni allocates $\alpha/m$ per test to guarantee familywise control.
  $mat_hyp_significance_level_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Multiplicity and familywise alpha'
  );

-- ------------------------------------------------------------
-- 160 · Alpha spending in sequential designs
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Alpha spending in sequential designs',
  $mat_hyp_significance_level_160$
Interim analyses expose the study repeatedly to false-positive risk.

Alpha-spending functions allocate the total Type I error budget across information time.

O'Brien-Fleming- and Pocock-like boundaries are classical examples.
  $mat_hyp_significance_level_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Alpha spending in sequential designs'
  );

-- ------------------------------------------------------------
-- 170 · Adaptive designs and error-rate preservation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Adaptive designs and error-rate preservation',
  $mat_hyp_significance_level_170$
Adaptive designs may alter sample size, allocation or arm selection.

Validity can be preserved using conditional-error functions, combination tests, alpha spending or closed testing.

The goal is not to forbid adaptation but to calibrate the adaptive rule.
  $mat_hyp_significance_level_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Adaptive designs and error-rate preservation'
  );

-- ------------------------------------------------------------
-- 180 · Choosing alpha in a scientific decision context
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Choosing alpha in a scientific decision context',
  $mat_hyp_significance_level_180$
Alpha should reflect false-positive cost, false-negative cost, number of hypotheses, evidential standard and whether the work is exploratory or confirmatory.

Software defaults are not scientific justification.
  $mat_hyp_significance_level_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect formal testing theory to realistic scientific design choices.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Choosing alpha in a scientific decision context'
  );

-- ------------------------------------------------------------
-- 190 · Alpha, evidential thresholds and reproducibility
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Alpha, evidential thresholds and reproducibility',
  $mat_hyp_significance_level_190$
Reducing alpha lowers null false-positive probability but does not repair low power, publication bias, poor measurement, selective analysis or misspecified models.

Thresholds are only one part of reproducible inference.
  $mat_hyp_significance_level_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Alpha, evidential thresholds and reproducibility'
  );

-- ------------------------------------------------------------
-- 200 · Critical values for different significance levels
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Critical values for different significance levels',
  $mat_hyp_significance_level_200$
## R

```r
qnorm(1 - 0.05/2)
qnorm(1 - 0.01/2)
qnorm(1 - 0.001/2)
```

## Python

```python
from scipy.stats import norm

norm.ppf(1-0.05/2)
norm.ppf(1-0.01/2)
norm.ppf(1-0.001/2)
```
  $mat_hyp_significance_level_200$,
  200,
  'draft',
  'masters',
  4,
  10,
  'Connect testing theory to reproducible R and Python calculation.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Critical values for different significance levels'
  );

-- ------------------------------------------------------------
-- 210 · Graphical intuition: alpha is null area in the rejection region
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: alpha is null area in the rejection region',
  $mat_hyp_significance_level_210$
![Two-sided rejection regions whose total null probability equals alpha](/academic/hypothesis-testing/significance-level.svg)

The shaded tails have total null probability approximately $\alpha$.

Changing alpha moves the critical boundaries and changes both Type I error and power.
  $mat_hyp_significance_level_210$,
  210,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact operating-characteristic interpretation.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: alpha is null area in the rejection region'
  );

-- ------------------------------------------------------------
-- 220 · Common errors and mastery checks: significance level
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: significance level',
  $mat_hyp_significance_level_220$
Common errors include confusing alpha with the p-value, choosing alpha after seeing results, treating 0.05 as universal, ignoring multiplicity and assuming smaller alpha fixes design bias.

### Mastery check

A level-$0.01$ test controls false rejection under the null at about 1% or less according to the stated procedure.
  $mat_hyp_significance_level_220$,
  220,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common testing errors and consolidate conceptual mastery.',
  'BSc error control through sequential and adaptive confirmatory inference.',
  'Type I error, test statistics and critical values.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'significance-level'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: significance level'
  );


-- ============================================================
-- TYPE-I-ERROR
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Type I error and false rejection
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Type I error and false rejection',
  $mat_hyp_type_i_error_100$
A Type I error occurs when the procedure rejects $H_0$ even though the null restriction is true.

For a simple null,

$$
\alpha=P_{H_0}(\text{reject }H_0).
$$

It is a repeated-sampling property, not the probability that a particular significant result is false.
  $mat_hyp_type_i_error_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal inferential object and its repeated-sampling meaning.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Type I error and false rejection'
  );

-- ------------------------------------------------------------
-- 110 · Type I error in a one-sided z test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Type I error in a one-sided z test',
  $mat_hyp_type_i_error_110$
If

$$
Z\sim N(0,1)
$$

under $H_0$ and rejection occurs for

$$
Z>1.645,
$$

then

$$
P_{H_0}(Z>1.645)\approx0.05.
$$
  $mat_hyp_type_i_error_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop a complete numerical or symbolic testing example.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Type I error in a one-sided z test'
  );

-- ------------------------------------------------------------
-- 120 · Pointwise Type I error versus test size
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Pointwise Type I error versus test size',
  $mat_hyp_type_i_error_120$
For a composite null define

$$
\alpha(\theta)=P_\theta(\text{reject }H_0).
$$

The test size is

$$
\sup_{\theta\in\Theta_0}\alpha(\theta).
$$

A level-$\alpha$ procedure controls this supremum.
  $mat_hyp_type_i_error_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pointwise Type I error versus test size'
  );

-- ------------------------------------------------------------
-- 130 · False positives versus false discovery probability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'False positives versus false discovery probability',
  $mat_hyp_type_i_error_130$
Type I error conditions on the null being true.

It is not

$$
P(H_0\text{ true}\mid\text{rejection}).
$$

The latter also depends on the prevalence of true nulls and power under alternatives.
  $mat_hyp_type_i_error_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'False positives versus false discovery probability'
  );

-- ------------------------------------------------------------
-- 140 · Repeated testing and familywise error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Repeated testing and familywise error',
  $mat_hyp_type_i_error_140$
For multiple hypotheses, familywise error is

$$
P(V\ge1),
$$

where $V$ is the number of false rejections.

Bonferroni controls it using $\alpha/m$ and Holm improves power while retaining strong control.
  $mat_hyp_type_i_error_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Repeated testing and familywise error'
  );

-- ------------------------------------------------------------
-- 150 · Closed testing and strong familywise control
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Closed testing and strong familywise control',
  $mat_hyp_type_i_error_150$
Closed testing evaluates all intersection hypotheses.

An elementary hypothesis can be rejected only if all relevant intersections are rejected.

Level-$\alpha$ local intersection tests yield strong familywise control.
  $mat_hyp_type_i_error_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Closed testing and strong familywise control'
  );

-- ------------------------------------------------------------
-- 160 · False discovery rate is a different target
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'False discovery rate is a different target',
  $mat_hyp_type_i_error_160$
With $V$ false rejections and $R$ total rejections, the false discovery proportion is

$$
\frac{V}{\max(R,1)}.
$$

FDR is its expectation.

It tolerates some false discoveries in exchange for greater discovery power and is not equivalent to familywise control.
  $mat_hyp_type_i_error_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'False discovery rate is a different target'
  );

-- ------------------------------------------------------------
-- 170 · Optional stopping and p-hacking inflate Type I error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Optional stopping and p-hacking inflate Type I error',
  $mat_hyp_type_i_error_170$
Repeated looks, outcome switching, subgroup searches and multiple model specifications create implicit multiplicity.

Nominal alpha only applies to the fully specified procedure that was calibrated.
  $mat_hyp_type_i_error_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Optional stopping and p-hacking inflate Type I error'
  );

-- ------------------------------------------------------------
-- 180 · Type I error in confirmatory research
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Type I error in confirmatory research',
  $mat_hyp_type_i_error_180$
Confirmatory work often pre-specifies primary hypotheses, multiplicity control and interim analyses.

The aim is not to eliminate false positives but to make their long-run rate controlled and transparent.
  $mat_hyp_type_i_error_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect formal testing theory to realistic scientific design choices.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Type I error in confirmatory research'
  );

-- ------------------------------------------------------------
-- 190 · Simulating Type I error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Simulating Type I error',
  $mat_hyp_type_i_error_190$
## R

```r
set.seed(201)
B <- 50000
n <- 25

pvals <- replicate(B, {
  x <- rnorm(n)
  t.test(x, mu=0)$p.value
})

mean(pvals < 0.05)
```

## Python

```python
import numpy as np
from scipy.stats import ttest_1samp

rng=np.random.default_rng(201)
B=50000
n=25

reject=[]
for _ in range(B):
    x=rng.normal(size=n)
    reject.append(ttest_1samp(x,0).pvalue<0.05)

np.mean(reject)
```
  $mat_hyp_type_i_error_190$,
  190,
  'draft',
  'masters',
  4,
  10,
  'Connect testing theory to reproducible R and Python calculation.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Simulating Type I error'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: Type I error is null mass inside the rejection region
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: Type I error is null mass inside the rejection region',
  $mat_hyp_type_i_error_200$
![Type I error area under the null distribution](/academic/hypothesis-testing/type-i-error.svg)

The shaded null-tail area is the probability of false rejection under $H_0$.

It is calibrated by the rejection rule.
  $mat_hyp_type_i_error_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact operating-characteristic interpretation.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: Type I error is null mass inside the rejection region'
  );

-- ------------------------------------------------------------
-- 210 · Type I error after model selection
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Type I error after model selection',
  $mat_hyp_type_i_error_210$
Selecting variables or models and then testing as though selection had been fixed in advance can distort Type I error.

Post-selection inference, sample splitting or pre-specification can address this.
  $mat_hyp_type_i_error_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Type I error after model selection'
  );

-- ------------------------------------------------------------
-- 220 · Common errors and mastery checks: Type I error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Type I error',
  $mat_hyp_type_i_error_220$
Common errors include equating alpha with the probability a rejection is false, confusing per-test and familywise error, ignoring optional stopping, and assuming Type I control guarantees scientific validity.

### Mastery check

A level-$0.05$ test controls false rejection under the null at about 5% or less in repeated use.
  $mat_hyp_type_i_error_220$,
  220,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common testing errors and consolidate conceptual mastery.',
  'BSc testing errors through multiplicity, selection and confirmatory error-rate control.',
  'Null distributions, significance levels and rejection regions.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-i-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Type I error'
  );


-- ============================================================
-- TYPE-II-ERROR
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Type II error under a specified alternative
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Type II error under a specified alternative',
  $mat_hyp_type_ii_error_100$
At alternative parameter value $\theta$,

$$
\beta(\theta)=
P_\theta(\text{fail to reject }H_0).
$$

Because alternatives are usually composite, beta is a function of $\theta$, not one universal number.
  $mat_hyp_type_ii_error_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal inferential object and its repeated-sampling meaning.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Type II error under a specified alternative'
  );

-- ------------------------------------------------------------
-- 110 · Beta for a one-sided z test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Beta for a one-sided z test',
  $mat_hyp_type_ii_error_110$
For testing $H_0:\mu=\mu_0$ against $\mu>\mu_0$, reject when

$$
\bar X>
\mu_0+z_{1-\alpha}\frac{\sigma}{\sqrt n}.
$$

At $\mu_1>\mu_0$,

$$
\beta(\mu_1)
=
\Phi\left[
z_{1-\alpha}
-
\frac{(\mu_1-\mu_0)\sqrt n}{\sigma}
\right].
$$
  $mat_hyp_type_ii_error_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a testing formula from sampling distributions, probability or asymptotic reasoning.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Beta for a one-sided z test'
  );

-- ------------------------------------------------------------
-- 120 · Beta depends on effect size
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Beta depends on effect size',
  $mat_hyp_type_ii_error_120$
If the true alternative is close to the null, distributions overlap strongly and beta is large.

As the true parameter moves farther into the alternative, beta falls.

Power calculations therefore require a target alternative.
  $mat_hyp_type_ii_error_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Beta depends on effect size'
  );

-- ------------------------------------------------------------
-- 130 · Failure to reject is not evidence for the null
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Failure to reject is not evidence for the null',
  $mat_hyp_type_ii_error_130$
A non-significant result can reflect a true null, a small effect, a small sample, high variability or inefficient measurement.

Therefore $p>0.05$ does not establish equality.

Equivalence or non-inferiority methods are needed to demonstrate absence of an important effect.
  $mat_hyp_type_ii_error_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Failure to reject is not evidence for the null'
  );

-- ------------------------------------------------------------
-- 140 · Minimum important effects and Type II error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Minimum important effects and Type II error',
  $mat_hyp_type_ii_error_140$
If effects below $\Delta$ are unimportant, planning can target

$$
\mu_1-\mu_0=\Delta.
$$

Then beta describes the probability of missing the minimum scientifically important effect.
  $mat_hyp_type_ii_error_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect formal testing theory to realistic scientific design choices.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Minimum important effects and Type II error'
  );

-- ------------------------------------------------------------
-- 150 · Measurement error and attenuation of detection probability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Measurement error and attenuation of detection probability',
  $mat_hyp_type_ii_error_150$
Noisy predictors can attenuate associations and noisy outcomes increase residual variance.

Both effects can increase beta even if nominal sample size is unchanged.

Power depends on measurement quality as well as enrollment.
  $mat_hyp_type_ii_error_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Measurement error and attenuation of detection probability'
  );

-- ------------------------------------------------------------
-- 160 · Composite alternatives and worst-case beta
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Composite alternatives and worst-case beta',
  $mat_hyp_type_ii_error_160$
With power function

$$
\pi(\theta)=1-\beta(\theta),
$$

one may require

$$
\inf_{\theta\in\Theta_1^*}\pi(\theta)\ge0.8
$$

over a scientifically relevant region.

This is stronger than quoting power at one arbitrary effect.
  $mat_hyp_type_ii_error_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Composite alternatives and worst-case beta'
  );

-- ------------------------------------------------------------
-- 170 · Type II error in equivalence testing
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Type II error in equivalence testing',
  $mat_hyp_type_ii_error_170$
In equivalence testing the null represents non-equivalence.

Type II error means failing to establish equivalence even when the true parameter lies inside the equivalence region.

Error labels depend on how hypotheses are formulated.
  $mat_hyp_type_ii_error_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Type II error in equivalence testing'
  );

-- ------------------------------------------------------------
-- 180 · Design effects, clustering and practical beta
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Design effects, clustering and practical beta',
  $mat_hyp_type_ii_error_180$
For equal cluster size $m$ and intraclass correlation $\rho$, a simple design effect is

$$
1+(m-1)\rho.
$$

Ignoring clustering can make actual beta much larger than planned.
  $mat_hyp_type_ii_error_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Design effects, clustering and practical beta'
  );

-- ------------------------------------------------------------
-- 190 · Computing beta for a z test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Computing beta for a z test',
  $mat_hyp_type_ii_error_190$
## R

```r
alpha <- 0.05
delta <- 0.5
sigma <- 1
n <- 40

zcrit <- qnorm(1-alpha)

beta <- pnorm(
  zcrit - delta*sqrt(n)/sigma
)

beta
1-beta
```

## Python

```python
from scipy.stats import norm
import numpy as np

alpha=0.05
delta=0.5
sigma=1
n=40

zcrit=norm.ppf(1-alpha)
beta=norm.cdf(zcrit-delta*np.sqrt(n)/sigma)

beta,1-beta
```
  $mat_hyp_type_ii_error_190$,
  190,
  'draft',
  'masters',
  4,
  10,
  'Connect testing theory to reproducible R and Python calculation.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Computing beta for a z test'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: beta is alternative mass inside the non-rejection region
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: beta is alternative mass inside the non-rejection region',
  $mat_hyp_type_ii_error_200$
![Type II error area under an alternative distribution](/academic/hypothesis-testing/type-ii-error.svg)

The portion of the alternative distribution remaining on the non-rejection side is beta.

Increasing information or effect separation reduces this overlap.
  $mat_hyp_type_ii_error_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact operating-characteristic interpretation.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: beta is alternative mass inside the non-rejection region'
  );

-- ------------------------------------------------------------
-- 210 · Type II error and model misspecification
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Type II error and model misspecification',
  $mat_hyp_type_ii_error_210$
Power calculations assume a model.

Heavy tails, nonlinearity, heteroskedasticity, missingness, noncompliance or misclassification can make actual beta differ substantially from the design value.
  $mat_hyp_type_ii_error_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Type II error and model misspecification'
  );

-- ------------------------------------------------------------
-- 220 · Common errors and mastery checks: Type II error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Type II error',
  $mat_hyp_type_ii_error_220$
Common errors include treating beta as one number without specifying an alternative, using non-significance as support for equality, ignoring clustering and measurement error, and planning around an effect with no scientific meaning.

### Mastery check

For a fixed directional test, beta generally decreases as the true effect moves farther from the null.
  $mat_hyp_type_ii_error_220$,
  220,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common testing errors and consolidate conceptual mastery.',
  'BSc testing errors through design effects and research-level alternative-specific reasoning.',
  'Alternative distributions, significance level and sampling variability.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'type-ii-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Type II error'
  );


-- ============================================================
-- STATISTICAL-POWER
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Power functions and detection probability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Power functions and detection probability',
  $mat_hyp_statistical_power_100$
The power function is

$$
\pi(\theta)=P_\theta(\text{reject }H_0).
$$

For alternatives,

$$
\pi(\theta)=1-\beta(\theta).
$$

Power is a function over parameter space, not merely one number.
  $mat_hyp_statistical_power_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal inferential object and its repeated-sampling meaning.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power functions and detection probability'
  );

-- ------------------------------------------------------------
-- 110 · Power of a one-sided z test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Power of a one-sided z test',
  $mat_hyp_statistical_power_110$
For known $\sigma$, reject

$$
H_0:\mu=\mu_0
$$

when

$$
\bar X>
\mu_0+z_{1-\alpha}\frac{\sigma}{\sqrt n}.
$$

Then

$$
\pi(\mu)=
1-
\Phi\left[
z_{1-\alpha}
-
\frac{(\mu-\mu_0)\sqrt n}{\sigma}
\right].
$$
  $mat_hyp_statistical_power_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a testing formula from sampling distributions, probability or asymptotic reasoning.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power of a one-sided z test'
  );

-- ------------------------------------------------------------
-- 120 · Power of a two-sided z test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Power of a two-sided z test',
  $mat_hyp_statistical_power_120$
For a two-sided test, reject when

$$
|Z|>z_{1-\alpha/2}.
$$

With standardized shift

$$
\delta=
\frac{(\mu-\mu_0)\sqrt n}{\sigma},
$$

$$
\pi(\delta)=
\Phi(-z_{1-\alpha/2}-\delta)
+
1-\Phi(z_{1-\alpha/2}-\delta).
$$
  $mat_hyp_statistical_power_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a testing formula from sampling distributions, probability or asymptotic reasoning.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power of a two-sided z test'
  );

-- ------------------------------------------------------------
-- 130 · Power, effect size, sample size and variability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Power, effect size, sample size and variability',
  $mat_hyp_statistical_power_130$
For a mean, the standardized signal is

$$
\frac{\Delta\sqrt n}{\sigma}.
$$

Power increases with larger effect, larger $n$, lower variability and larger alpha.

Because SE shrinks as $n^{-1/2}$, sample-size gains have diminishing returns.
  $mat_hyp_statistical_power_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify closely related testing concepts and their logical interpretation.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power, effect size, sample size and variability'
  );

-- ------------------------------------------------------------
-- 140 · Approximate sample-size formula for a one-sample mean
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Approximate sample-size formula for a one-sample mean',
  $mat_hyp_statistical_power_140$
For two-sided level $\alpha$, target power $1-\beta$ and effect $\Delta$,

$$
n\approx
\left[
\frac{(z_{1-\alpha/2}+z_{1-\beta})\sigma}{\Delta}
\right]^2.
$$

Thus halving the target effect requires about four times the sample size.
  $mat_hyp_statistical_power_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a testing formula from sampling distributions, probability or asymptotic reasoning.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Approximate sample-size formula for a one-sample mean'
  );

-- ------------------------------------------------------------
-- 150 · Sample-size planning for proportions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Sample-size planning for proportions',
  $mat_hyp_statistical_power_150$
For a proportion or two-proportion comparison, required sample size depends on baseline risk, target difference, allocation ratio, alpha and desired power.

Rare outcomes can require very large cohorts because information is limited by event count.
  $mat_hyp_statistical_power_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect formal testing theory to realistic scientific design choices.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sample-size planning for proportions'
  );

-- ------------------------------------------------------------
-- 160 · Why observed post hoc power is usually unhelpful
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why observed post hoc power is usually unhelpful',
  $mat_hyp_statistical_power_160$
Observed post hoc power uses the observed effect as if it were the true alternative.

For many standard tests it is a monotone transformation of the observed test statistic or p-value.

It adds little information and can encourage circular interpretation.

Effect estimates and confidence intervals are better post-study summaries.
  $mat_hyp_statistical_power_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Demonstrate why a tempting inferential shortcut or interpretation fails.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why observed post hoc power is usually unhelpful'
  );

-- ------------------------------------------------------------
-- 170 · Power curves rather than single-number power
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Power curves rather than single-number power',
  $mat_hyp_statistical_power_170$
A power curve plots

$$
\pi(\theta)
$$

across scientifically relevant alternatives.

It shows where the study is sensitive, where it is weak and how rapidly detection probability rises away from the null.
  $mat_hyp_statistical_power_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power curves rather than single-number power'
  );

-- ------------------------------------------------------------
-- 180 · Neyman-Pearson optimality and most powerful tests
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Neyman-Pearson optimality and most powerful tests',
  $mat_hyp_statistical_power_180$
The Neyman-Pearson lemma finds the most powerful level-$\alpha$ test for a simple null versus simple alternative by thresholding the likelihood ratio.

Power maximisation at fixed Type I error is therefore a formal optimisation problem.
  $mat_hyp_statistical_power_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'State and explain a core optimality or asymptotic theorem used in hypothesis testing.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Neyman-Pearson optimality and most powerful tests'
  );

-- ------------------------------------------------------------
-- 190 · Local alternatives and asymptotic power
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Local alternatives and asymptotic power',
  $mat_hyp_statistical_power_190$
Consider local alternatives

$$
\theta_n=
\theta_0+\frac{h}{\sqrt n}.
$$

Under regular models, LR, Wald and score tests have non-degenerate limiting power against such alternatives.

This leads to local asymptotic normality and refined test comparisons.
  $mat_hyp_statistical_power_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Local alternatives and asymptotic power'
  );

-- ------------------------------------------------------------
-- 200 · Power and asymptotic relative efficiency
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Power and asymptotic relative efficiency',
  $mat_hyp_statistical_power_200$
Two tests can be compared by the information or sample sizes they require to attain the same asymptotic power.

Nonparametric rank tests may lose little efficiency under normality and gain under heavier-tailed distributions.

Efficiency is model-dependent.
  $mat_hyp_statistical_power_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power and asymptotic relative efficiency'
  );

-- ------------------------------------------------------------
-- 210 · Multiplicity reduces marginal power
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Multiplicity reduces marginal power',
  $mat_hyp_statistical_power_210$
Familywise error control often requires stricter thresholds.

Bonferroni replaces alpha by

$$
\alpha/m,
$$

raising critical values and reducing individual-test power.

Multiplicity should therefore enter sample-size planning.
  $mat_hyp_statistical_power_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Multiplicity reduces marginal power'
  );

-- ------------------------------------------------------------
-- 220 · Interim monitoring, stopping rules and power
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Interim monitoring, stopping rules and power',
  $mat_hyp_statistical_power_220$
Group-sequential designs allow early stopping for efficacy or futility.

Their power depends on the complete stopping rule, not only the maximum sample size.

Sequential design can reduce expected sample size while preserving calibrated error rates.
  $mat_hyp_statistical_power_220$,
  220,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Interim monitoring, stopping rules and power'
  );

-- ------------------------------------------------------------
-- 230 · Attrition, noncompliance and effective information
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Attrition, noncompliance and effective information',
  $mat_hyp_statistical_power_230$
Attrition reduces observed sample size, noncompliance can dilute effects, measurement error reduces signal and clustering reduces effective independent information.

Planning should include realistic assumptions about these losses.
  $mat_hyp_statistical_power_230$,
  230,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Attrition, noncompliance and effective information'
  );

-- ------------------------------------------------------------
-- 240 · Power versus precision as design goals
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Power versus precision as design goals',
  $mat_hyp_statistical_power_240$
Studies can be designed for target power, desired confidence-interval width or both.

Power is tied to a hypothesis threshold.

Precision focuses directly on estimation uncertainty and may be a more transparent design target in many settings.
  $mat_hyp_statistical_power_240$,
  240,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect formal testing theory to realistic scientific design choices.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power versus precision as design goals'
  );

-- ------------------------------------------------------------
-- 250 · Power and sample-size calculations in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Power and sample-size calculations in R and Python',
  $mat_hyp_statistical_power_250$
## R

```r
power.t.test(
  delta=0.5,
  sd=1,
  sig.level=0.05,
  power=0.80,
  type="one.sample",
  alternative="two.sided"
)
```

## Python

```python
from statsmodels.stats.power import TTestPower

analysis=TTestPower()

analysis.solve_power(
    effect_size=0.5,
    alpha=0.05,
    power=0.80,
    alternative="two-sided"
)
```
  $mat_hyp_statistical_power_250$,
  250,
  'draft',
  'masters',
  4,
  10,
  'Connect testing theory to reproducible R and Python calculation.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power and sample-size calculations in R and Python'
  );

-- ------------------------------------------------------------
-- 260 · Graphical intuition: power rises as signal separates from the null
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: power rises as signal separates from the null',
  $mat_hyp_statistical_power_260$
![Power curve as standardized signal increases](/academic/hypothesis-testing/statistical-power.svg)

At zero effect, rejection probability equals the Type I error level.

As standardized signal grows, the alternative distribution moves into the rejection region and power approaches one.
  $mat_hyp_statistical_power_260$,
  260,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact operating-characteristic interpretation.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: power rises as signal separates from the null'
  );

-- ------------------------------------------------------------
-- 270 · Power, ethics and resource allocation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Power, ethics and resource allocation',
  $mat_hyp_statistical_power_270$
Underpowered studies may consume participants and resources with little chance of answering the scientific question.

Extremely large studies may detect trivial effects.

Design should balance meaningful effect sizes, uncertainty, feasibility, multiplicity and participant burden.
  $mat_hyp_statistical_power_270$,
  270,
  'draft',
  'research',
  5,
  13,
  'Bridge classical testing to modern likelihood, multiplicity, sequential, selective or asymptotic research methods.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Power, ethics and resource allocation'
  );

-- ------------------------------------------------------------
-- 280 · Common errors and mastery checks: statistical power
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: statistical power',
  $mat_hyp_statistical_power_280$
Common errors include quoting power without an alternative, using observed post hoc power as new evidence, assuming 80% is universal, ignoring multiplicity or attrition, and confusing detectability with importance.

### Mastery check

Power is

$$
P_\theta(\text{reject }H_0)
$$

evaluated under specified alternatives.
  $mat_hyp_statistical_power_280$,
  280,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common testing errors and consolidate conceptual mastery.',
  'BSc power calculations through optimality, local alternatives and modern study design.',
  'Type I/II error, standard errors, normal approximations and sample-size reasoning.',
  'MAT Advanced Hypothesis Testing Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inferential theory and research-level testing, multiplicity, sequential and asymptotic reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'statistical-power'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: statistical power'
  );
