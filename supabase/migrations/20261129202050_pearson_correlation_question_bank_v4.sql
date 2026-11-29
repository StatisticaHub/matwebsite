-- ============================================================
-- MAT QUESTION BANK v4
-- Correlation & Regression · Pearson Correlation
-- 18 independently authored draft questions
-- Non-destructive: existing v3 questions are preserved.
-- ============================================================

begin;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-001',
  'Pearson correlation: meaning, symmetry and scale',
  $prompt_1$Let $r_{XY}$ denote the sample Pearson correlation between two non-constant quantitative variables.

Which statement is **always** correct?

A. $r_{XY}=0$ implies $X$ and $Y$ are independent.

B. $r_{XY}=r_{YX}$ and $r_{XY}$ is unchanged if both variables are converted from metres to centimetres.

C. $r_{XY}=0.8$ means that increasing $X$ by one unit causes $Y$ to increase by $0.8$ units.

D. Pearson correlation is unaffected by every monotone transformation.$prompt_1$,
  'multiple_choice',
  1,
  'understand',
  5,
  3,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'introductory_undergraduate',
  'single_item',
  'single_select',
  1,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-002',
  'Compute Pearson correlation from centred sums',
  $prompt_2$For five paired observations, suppose

$$
\bar x=4,\qquad \bar y=10,
$$

and the centred sums are

$$
S_{xx}=\sum_{i=1}^5(x_i-\bar x)^2=20,
$$

$$
S_{yy}=\sum_{i=1}^5(y_i-\bar y)^2=45,
$$

$$
S_{xy}=\sum_{i=1}^5(x_i-\bar x)(y_i-\bar y)=24.
$$

Calculate the sample Pearson correlation and interpret its sign and magnitude without making a causal claim.$prompt_2$,
  'calculation',
  2,
  'apply',
  10,
  6,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'introductory_undergraduate',
  'calculation',
  'structured_working',
  2,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-003',
  'Correlation is not a regression slope',
  $prompt_3$A dataset has sample correlation

$$
r=0.72.
$$

A student writes:

> “The regression slope must therefore be $0.72$, so increasing $X$ by one unit increases $Y$ by $0.72$ units.”

Identify every statistical error in this statement and give the correct relationship between the simple-regression slope and correlation.$prompt_3$,
  'interpretation',
  2,
  'analyse',
  9,
  6,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'introductory_undergraduate',
  'interpretation',
  'extended_written',
  2,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-004',
  'Outlier sensitivity and the scatterplot',
  $prompt_4$Nine observations form a diffuse cloud with little visible linear association. A tenth observation lies far to the upper-right of the cloud. After adding it, the sample Pearson correlation changes from $0.08$ to $0.78$.

Explain how this can happen, what the value $0.78$ does and does not establish, and what you would examine before reporting a single correlation coefficient.$prompt_4$,
  'interpretation',
  3,
  'analyse',
  12,
  8,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'introductory_undergraduate',
  'model_critique',
  'extended_written',
  3,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-005',
  'Affine transformations of Pearson correlation',
  $prompt_5$Let

$$
X^\star=a+bX,\qquad Y^\star=c+dY,
$$

where $b\neq0$ and $d\neq0$.

Derive $\operatorname{Corr}(X^\star,Y^\star)$ in terms of $\operatorname{Corr}(X,Y)$. Explain separately what happens when $bd>0$ and when $bd<0$.$prompt_5$,
  'proof',
  3,
  'analyse',
  14,
  9,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'intermediate_undergraduate',
  'derivation',
  'structured_working',
  3,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-006',
  'Why Pearson correlation is bounded by one',
  $prompt_6$Assume $X$ and $Y$ have finite, strictly positive variances.

Using the Cauchy–Schwarz inequality, prove that

$$
-1\le \operatorname{Corr}(X,Y)\le 1.
$$

State the equality condition and interpret it statistically.$prompt_6$,
  'proof',
  4,
  'analyse',
  18,
  10,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'intermediate_undergraduate',
  'proof',
  'structured_working',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-007',
  'Testing zero Pearson correlation under a bivariate-normal model',
  $prompt_7$A random sample of $n=25$ paired observations from a bivariate normal population gives

$$
r=0.50.
$$

Test

$$
H_0:\rho=0
\qquad\text{against}\qquad
H_1:\rho\neq0
$$

using the classical $t$ procedure.

Calculate the test statistic, state its null reference distribution, and explain the model assumption behind this exact test.$prompt_7$,
  'calculation',
  3,
  'apply',
  15,
  10,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'intermediate_undergraduate',
  'calculation',
  'structured_working',
  3,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-008',
  'Fisher transformation confidence interval',
  $prompt_8$For $n=50$ independent paired observations, the sample Pearson correlation is

$$
r=0.60.
$$

Using Fisher's transformation

$$
z=\operatorname{atanh}(r)
=
\frac12\log\left(\frac{1+r}{1-r}\right),
$$

construct an approximate $95\%$ confidence interval for the population correlation $\rho$.

Use

$$
\operatorname{SE}(z)\approx\frac{1}{\sqrt{n-3}}.
$$$prompt_8$,
  'calculation',
  4,
  'apply',
  18,
  10,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'intermediate_undergraduate',
  'calculation',
  'structured_working',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-009',
  'Zero correlation with deterministic nonlinear dependence',
  $prompt_9$Let

$$
X\sim\operatorname{Uniform}(-1,1),
\qquad
Y=X^2.
$$

Show that

$$
\operatorname{Corr}(X,Y)=0,
$$

and explain why this example disproves the statement “zero Pearson correlation means no relationship.”$prompt_9$,
  'proof',
  4,
  'analyse',
  16,
  10,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'intermediate_undergraduate',
  'proof',
  'structured_working',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-010',
  'Correlation matrix geometry and positive semidefiniteness',
  $prompt_10$Let $Z=(Z_1,\ldots,Z_p)^\top$ be a random vector with standardised components,

$$
E(Z_j)=0,
\qquad
\operatorname{Var}(Z_j)=1.
$$

Its correlation matrix is

$$
R=E(ZZ^\top).
$$

Prove that $R$ is positive semidefinite. Explain why this property imposes constraints on sets of pairwise correlations.$prompt_10$,
  'proof',
  4,
  'analyse',
  20,
  12,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_undergraduate',
  'proof',
  'structured_working',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-011',
  'Pearson versus Spearman under contamination',
  $prompt_11$A biomarker and a physiological outcome show an approximately increasing linear cloud for $98$ participants. Two additional observations have extremely large biomarker values and sit far below the main trend.

A researcher reports only Pearson correlation.

Discuss how you would analyse and report this dataset. Your answer must compare Pearson and Spearman correlation without claiming that one is automatically “better.”$prompt_11$,
  'extended_response',
  4,
  'evaluate',
  18,
  12,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_undergraduate',
  'method_selection',
  'extended_written',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-012',
  'Simulation study for the sampling distribution of r',
  $prompt_12$Design a reproducible R or Python simulation to compare the sampling distribution of the Pearson correlation $r$ under:

1. a bivariate normal distribution with $\rho=0.5$;
2. a heavy-tailed bivariate distribution with approximately the same population linear association.

Use at least two sample sizes. Explain what features of the sampling distribution you would compare and why Fisher's $z$ transformation may behave differently across the two data-generating mechanisms.$prompt_12$,
  'code',
  4,
  'create',
  25,
  14,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_undergraduate',
  'simulation',
  'code',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-013',
  'Range restriction and attenuation of observed correlation',
  $prompt_13$A university studies the correlation between an admissions test score $X$ and first-year performance $Y$, but only among admitted students. Admission strongly favours high values of $X$.

Explain why the correlation in the admitted sample may differ from the correlation in the applicant population. Discuss what can and cannot be learned from the observed sample correlation alone.$prompt_13$,
  'extended_response',
  4,
  'evaluate',
  18,
  12,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_undergraduate',
  'model_critique',
  'extended_written',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-015',
  'Parametric versus permutation inference for zero association',
  $prompt_15$A study with $n=35$ independent pairs has a visibly non-normal joint distribution, several moderately heavy tails, and sample Pearson correlation $r=0.41$.

Compare:

1. the classical $t$ test of $H_0:\rho=0$;
2. a permutation test based on repeatedly permuting one variable and recomputing $r$.

State clearly what null hypothesis and assumptions each procedure requires. Explain when the two procedures need not answer exactly the same inferential question.$prompt_15$,
  'extended_response',
  5,
  'evaluate',
  22,
  14,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'masters',
  'method_selection',
  'extended_written',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-016',
  'Robustness, influence and the estimand',
  $prompt_16$A collaborator proposes replacing Pearson correlation with a robust correlation estimator because “outliers make Pearson wrong.”

Critique this statement. Your answer must distinguish:

- the population estimand;
- finite-sample sensitivity/influence;
- contamination;
- data errors;
- scientifically real extreme observations;
- the consequences of changing the estimator.$prompt_16$,
  'extended_response',
  5,
  'evaluate',
  24,
  14,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'masters',
  'model_critique',
  'extended_written',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-014',
  'Classical measurement error and attenuation of correlation',
  $prompt_14$Let $X$ and $Y$ be latent variables with finite positive variances and population correlation $\rho_{XY}$.

Instead of $X$, suppose we observe

$$
W=X+U,
$$

where $E(U)=0$, $U$ is independent of $(X,Y)$, and $\operatorname{Var}(U)=\sigma_U^2$.

Analyse how classical additive measurement error in $X$ changes the observed correlation between $W$ and $Y$.$prompt_14$,
  'extended_response',
  5,
  'analyse',
  35,
  20,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'masters',
  'multi_part_exam',
  'structured_working',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-017',
  'Zero correlation and independence in the bivariate normal model',
  $prompt_17$For general random variables, zero correlation does not imply independence. The bivariate normal family is an important special case.

Let

$$
\begin{pmatrix}X\\Y\end{pmatrix}
\sim
N_2\!\left(
\begin{pmatrix}\mu_X\\\mu_Y\end{pmatrix},
\begin{pmatrix}
\sigma_X^2 & \rho\sigma_X\sigma_Y\\
\rho\sigma_X\sigma_Y & \sigma_Y^2
\end{pmatrix}
\right),
$$

with $\sigma_X,\sigma_Y>0$.$prompt_17$,
  'proof',
  5,
  'evaluate',
  35,
  20,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_masters',
  'multi_part_exam',
  'structured_working',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-pearson-correlation-018',
  'Research design: stress-testing correlation estimators under contamination, selection and missingness',
  $prompt_18$You are asked to evaluate whether ordinary Pearson correlation is an adequate primary association estimator for a longitudinal biomarker study.

The planned analysis may be affected by:

- heavy-tailed measurements;
- a small fraction of gross contamination;
- range restriction caused by eligibility criteria;
- classical measurement error;
- missing outcomes related to observed covariates.

Design a simulation study that would allow a methods team to decide whether Pearson correlation, Spearman correlation, or a robust alternative should be primary or sensitivity estimators.

The study must define the target estimand before comparing estimators.$prompt_18$,
  'extended_response',
  5,
  'create',
  90,
  40,
  'draft',
  'MAT Pearson Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'research',
  'extended_project',
  'file_or_notebook',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-001'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-002'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-003'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-004'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-005'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-006'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-007'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-008'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-009'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-010'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-011'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-012'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-013'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-015'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-016'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-014'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-017'
on conflict do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id, m.concept_id, true, 0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-pearson-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-pearson-correlation-018'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='understand' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-001'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='apply' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-002'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-003'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-004'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-005'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-006'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='apply' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-007'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='apply' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-008'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-009'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-010'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-011'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='apply' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-012'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-013'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-015'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-016'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-014'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-017'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id, o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-018'
on conflict do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_1$**B**.$final_1$,
  $solution_1$Pearson correlation is symmetric:

$$
r_{XY}=r_{YX},
$$

because covariance is symmetric and the denominator $s_Xs_Y$ is unchanged by swapping the variables.

It is also unit-free. If $X^\star=a+bX$ and $Y^\star=c+dY$ with $b,d>0$, then

$$
r_{X^\star Y^\star}=r_{XY}.
$$

Therefore changing metres to centimetres leaves correlation unchanged.

Option A is false in general: zero correlation means zero linear covariance, not independence. For example, if $X$ is symmetric about zero and $Y=X^2$, then $\operatorname{Cov}(X,Y)=0$ can hold despite deterministic dependence.

Option C confuses correlation with a regression slope and adds an unjustified causal claim.

Option D is false because Pearson correlation is not invariant to arbitrary nonlinear monotone transformations. That invariance is associated with rank-based measures such as Spearman correlation, not Pearson correlation.$solution_1$,
  $rubric_1$Full credit (3 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_1$,
  $errors_1$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_1$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-001'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_1_1$Check separately what happens when the variables are swapped and when their measurement units are changed.$hint_1_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-001'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_1_2$Write correlation as $r=s_{XY}/(s_Xs_Y)$ and track how covariance and standard deviations change under positive rescaling.$hint_1_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-001'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_options (
  question_id,option_key,option_text,is_correct,explanation,sort_order
)
select q.id,'A',$opt_1_A$$r_{XY}=0$ implies $X$ and $Y$ are independent.$opt_1_A$,
       false,
       $optexpl_1_A$Zero linear covariance does not imply independence in general.$optexpl_1_A$,
       10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-001'
on conflict (question_id,option_key) do nothing;


insert into public.academic_question_options (
  question_id,option_key,option_text,is_correct,explanation,sort_order
)
select q.id,'B',$opt_1_B$$r_{XY}=r_{YX}$ and positive changes of measurement units leave $r$ unchanged.$opt_1_B$,
       true,
       $optexpl_1_B$Correct: Pearson correlation is symmetric and invariant to positive affine rescaling.$optexpl_1_B$,
       20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-001'
on conflict (question_id,option_key) do nothing;


insert into public.academic_question_options (
  question_id,option_key,option_text,is_correct,explanation,sort_order
)
select q.id,'C',$opt_1_C$$r_{XY}=0.8$ means a one-unit increase in $X$ causes a $0.8$-unit increase in $Y$.$opt_1_C$,
       false,
       $optexpl_1_C$This confuses a unit-free association measure with a regression slope and with causation.$optexpl_1_C$,
       30
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-001'
on conflict (question_id,option_key) do nothing;


insert into public.academic_question_options (
  question_id,option_key,option_text,is_correct,explanation,sort_order
)
select q.id,'D',$opt_1_D$Pearson correlation is invariant to every monotone transformation.$opt_1_D$,
       false,
       $optexpl_1_D$Arbitrary nonlinear monotone transformations can change Pearson correlation.$optexpl_1_D$,
       40
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-001'
on conflict (question_id,option_key) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_2$$$
r=\frac{24}{\sqrt{20\cdot45}}=0.8.
$$

The sample shows a strong positive linear association.$final_2$,
  $solution_2$The centred-sum form of the sample Pearson correlation is

$$
r
=
\frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}}.
$$

Substitute the supplied values:

$$
r
=
\frac{24}{\sqrt{20\times45}}
=
\frac{24}{\sqrt{900}}
=
\frac{24}{30}
=
0.8.
$$

The positive sign means that observations above the mean of $X$ tend also to lie above the mean of $Y$, while observations below the mean of $X$ tend to lie below the mean of $Y$.

A value of $0.8$ indicates a strong positive **linear** association in this sample. It does not imply that $80\%$ of the variation is explained, does not have the units of either variable, and does not by itself establish causation.

If one wants a variance-explained statement in simple linear regression with an intercept, the corresponding coefficient of determination is

$$
R^2=r^2=0.64,
$$

but that interpretation belongs to the fitted simple linear regression and should not be substituted mechanically for the meaning of $r$.$solution_2$,
  $rubric_2$Full credit (6 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_2$,
  $errors_2$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_2$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-002'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_2_1$Use the centred-sum formula rather than trying to reconstruct the raw observations.$hint_2_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-002'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_2_2$The denominator is $\sqrt{S_{xx}S_{yy}}$; after computing $r$, interpret linear association rather than a causal effect.$hint_2_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-002'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_3$The slope is

$$
\hat\beta_1=r\frac{s_Y}{s_X},
$$

not generally $r$, and neither $r$ nor the fitted slope establishes causation without an appropriate design/identification argument.$final_3$,
  $solution_3$The statement contains two distinct errors.

First, Pearson correlation is unit-free, while a regression slope has units of “units of $Y$ per unit of $X$”. In simple linear regression with an intercept,

$$
\hat\beta_1
=
\frac{S_{xy}}{S_{xx}}.
$$

Because

$$
r
=
\frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}},
$$

and

$$
\frac{s_Y}{s_X}
=
\sqrt{\frac{S_{yy}}{S_{xx}}},
$$

we obtain

$$
\boxed{
\hat\beta_1
=
r\frac{s_Y}{s_X}
}.
$$

Therefore $\hat\beta_1=r$ only when $s_X=s_Y$ in the chosen measurement units, including the special case in which both variables have been standardised.

Second, the phrase “increasing $X$ ... increases $Y$” is causal language. A correlation and an observational regression slope describe association under the fitted model. A causal interpretation requires additional design or identification assumptions that are not supplied by $r=0.72$.$solution_3$,
  $rubric_3$Full credit (6 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_3$,
  $errors_3$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_3$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-003'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_3_1$Compare the units of correlation with the units of a regression coefficient.$hint_3_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-003'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_3_2$Express both $r$ and the simple-regression slope using $S_{xy}$ and $S_{xx}$, then eliminate $S_{xy}$.$hint_3_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-003'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_4$The distant point can have high leverage on the covariance and standard deviations, producing a large $r$ that does not represent the pattern among the other observations.$final_4$,
  $solution_4$Pearson correlation is built from sums of products of centred deviations:

$$
r
=
\frac{
\sum_i(x_i-\bar x)(y_i-\bar y)
}{
\sqrt{
\sum_i(x_i-\bar x)^2
\sum_i(y_i-\bar y)^2
}
}.
$$

A point far from both sample means can contribute a very large positive product

$$
(x_i-\bar x)(y_i-\bar y),
$$

so it can dominate the empirical covariance. Because the same point also affects both marginal sums of squares and the sample means, the net effect on $r$ can be dramatic.

The resulting value $r=0.78$ correctly describes the Pearson correlation **of the ten observed points**, but it does not establish that the main cloud follows a strong linear relationship, that the association is stable, or that the observation is erroneous. The point may represent a legitimate subgroup, a recording error, a rare but valid case, or a different data-generating regime.

Before reporting a single coefficient, inspect the scatterplot, verify the observation, compare estimates with and without the influential point as a sensitivity analysis, investigate scientifically meaningful subgroups, and consider robust/rank-based summaries if the estimand of interest is not adequately represented by ordinary Pearson correlation.$solution_4$,
  $rubric_4$Full credit (8 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_4$,
  $errors_4$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_4$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-004'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_4_1$Focus on the cross-product $(x_i-\bar x)(y_i-\bar y)$ for a point far from both means.$hint_4_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-004'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_4_2$Do not automatically delete the point; distinguish influence, data error, and a genuine but unusual observation.$hint_4_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-004'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_5$$$
\operatorname{Corr}(X^\star,Y^\star)
=
\operatorname{sign}(bd)\operatorname{Corr}(X,Y).
$$$final_5$,
  $solution_5$Using bilinearity of covariance,

$$
\operatorname{Cov}(X^\star,Y^\star)
=
\operatorname{Cov}(a+bX,c+dY)
=
bd\,\operatorname{Cov}(X,Y).
$$

The standard deviations satisfy

$$
\operatorname{SD}(X^\star)=|b|\operatorname{SD}(X),
$$

and

$$
\operatorname{SD}(Y^\star)=|d|\operatorname{SD}(Y).
$$

Therefore

$$
\begin{aligned}
\operatorname{Corr}(X^\star,Y^\star)
&=
\frac{
bd\,\operatorname{Cov}(X,Y)
}{
|b||d|\operatorname{SD}(X)\operatorname{SD}(Y)
}\\
&=
\frac{bd}{|bd|}
\operatorname{Corr}(X,Y)\\
&=
\operatorname{sign}(bd)\operatorname{Corr}(X,Y).
\end{aligned}
$$

Thus positive rescaling of both variables, or negative rescaling of both variables, preserves the sign and magnitude of the correlation. Reversing the direction of exactly one variable reverses the sign but leaves the magnitude unchanged.

Additive constants $a$ and $c$ have no effect because covariance and standard deviation are translation invariant.$solution_5$,
  $rubric_5$Full credit (9 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_5$,
  $errors_5$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_5$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-005'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_5_1$Treat covariance and standard deviations separately under affine transformation.$hint_5_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-005'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_5_2$Remember that standard deviations acquire absolute scale factors $|b|$ and $|d|$, not signed factors.$hint_5_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-005'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_6$Cauchy–Schwarz gives

$$
|\operatorname{Cov}(X,Y)|
\le
\sqrt{\operatorname{Var}(X)\operatorname{Var}(Y)},
$$

so $|\rho|\le1$. Equality holds exactly when the centred variables are linearly dependent almost surely.$final_6$,
  $solution_6$Define centred random variables

$$
U=X-E(X),
\qquad
V=Y-E(Y).
$$

Then

$$
\operatorname{Cov}(X,Y)=E(UV),
$$

$$
\operatorname{Var}(X)=E(U^2),
\qquad
\operatorname{Var}(Y)=E(V^2).
$$

Cauchy–Schwarz in the $L^2$ inner-product space gives

$$
|E(UV)|^2
\le
E(U^2)E(V^2).
$$

Taking square roots,

$$
|\operatorname{Cov}(X,Y)|
\le
\sqrt{
\operatorname{Var}(X)\operatorname{Var}(Y)
}.
$$

Since both variances are positive, division yields

$$
\left|
\frac{
\operatorname{Cov}(X,Y)
}{
\sqrt{\operatorname{Var}(X)\operatorname{Var}(Y)}
}
\right|
\le1.
$$

Therefore

$$
|\operatorname{Corr}(X,Y)|\le1.
$$

Equality in Cauchy–Schwarz holds if and only if $U$ and $V$ are linearly dependent almost surely: there exists a constant $\lambda\neq0$ such that

$$
Y-E(Y)=\lambda\{X-E(X)\}
$$

almost surely.

If $\lambda>0$, the correlation is $+1$; if $\lambda<0$, it is $-1$. Thus perfect correlation corresponds to an exact affine relationship with nonzero slope, not merely a vaguely “strong” association.$solution_6$,
  $rubric_6$Full credit (10 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_6$,
  $errors_6$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_6$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-006'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_6_1$Centre both variables first and view covariance as an inner product.$hint_6_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-006'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_6_2$Use the equality condition for Cauchy–Schwarz to characterise when $|
ho|=1$.$hint_6_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-006'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_7$$$
t
=
r\sqrt{\frac{n-2}{1-r^2}}
=
0.50\sqrt{\frac{23}{0.75}}
\approx2.77,
$$

with $23$ degrees of freedom under the classical bivariate-normal null model.$final_7$,
  $solution_7$Under the classical test of zero population correlation,

$$
t
=
r\sqrt{\frac{n-2}{1-r^2}}.
$$

Substituting $n=25$ and $r=0.50$,

$$
\begin{aligned}
t
&=
0.50
\sqrt{
\frac{25-2}{1-0.50^2}
}\\
&=
0.50
\sqrt{
\frac{23}{0.75}
}\\
&\approx
0.50(5.538)
\\
&\approx2.77.
\end{aligned}
$$

Under $H_0:\rho=0$ and the standard bivariate-normal sampling model,

$$
t\sim t_{n-2}=t_{23}.
$$

A two-sided $5\%$ critical value is about $2.07$, so $|2.77|$ exceeds the critical value and the null would be rejected at the $5\%$ level.

The exact finite-sample $t$ reference distribution is not a distribution-free fact about every possible paired dataset. It is tied to the classical normal linear-model/bivariate-normal setting. With heavy tails, strong contamination, clustering, or other dependence, alternative inferential procedures may be more defensible.$solution_7$,
  $rubric_7$Full credit (10 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_7$,
  $errors_7$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_7$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-007'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_7_1$Use $t=r\sqrt{(n-2)/(1-r^2)}$.$hint_7_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-007'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_7_2$The reference distribution is not automatically exact for arbitrary joint distributions; state the sampling model.$hint_7_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-007'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_8$The Fisher-scale interval is approximately

$$
0.409<z<0.978,
$$

which back-transforms to approximately

$$
0.388<\rho<0.752.
$$$final_8$,
  $solution_8$First transform the observed correlation:

$$
z_r
=
\operatorname{atanh}(0.60)
=
\frac12\log\left(\frac{1.6}{0.4}\right)
=
\frac12\log(4)
\approx0.6931.
$$

The approximate standard error is

$$
\operatorname{SE}(z_r)
=
\frac{1}{\sqrt{50-3}}
=
\frac{1}{\sqrt{47}}
\approx0.1459.
$$

A $95\%$ Fisher-scale interval is

$$
0.6931\pm1.96(0.1459),
$$

giving approximately

$$
(0.407,\;0.979).
$$

Back-transform each endpoint using

$$
\rho=\tanh(z).
$$

This gives approximately

$$
\tanh(0.407)\approx0.386,
$$

and

$$
\tanh(0.979)\approx0.753.
$$

Thus an approximate $95\%$ interval is

$$
\boxed{0.39<\rho<0.75}.
$$

The interval is asymmetric on the raw correlation scale because the Fisher transformation works on an approximately normal scale before back-transformation.$solution_8$,
  $rubric_8$Full credit (10 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_8$,
  $errors_8$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_8$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-008'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_8_1$Construct the interval on the Fisher-$z$ scale first; do not use $r\pm1.96/\sqrt{n}$.$hint_8_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-008'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_8_2$After obtaining the two $z$ endpoints, apply $\tanh(\cdot)$ separately to each endpoint.$hint_8_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-008'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_9$Because $E(X)=0$ and $E(X^3)=0$ by symmetry,

$$
\operatorname{Cov}(X,X^2)=E(X^3)-E(X)E(X^2)=0.
$$

Yet $Y=X^2$ is a deterministic function of $X$.$final_9$,
  $solution_9$Since $X$ is symmetric about zero,

$$
E(X)=0.
$$

Also,

$$
E(X^3)=0,
$$

because $x^3$ is an odd function integrated over the symmetric interval $[-1,1]$.

Now

$$
\operatorname{Cov}(X,Y)
=
\operatorname{Cov}(X,X^2)
=
E(X^3)-E(X)E(X^2)
=
0.
$$

Both variables have positive finite variance, so

$$
\operatorname{Corr}(X,Y)=0.
$$

Nevertheless,

$$
Y=X^2
$$

is completely determined by $X$. There is therefore strong—indeed deterministic—dependence.

Pearson correlation measures linear covariance after standardisation. It is not a universal measure of dependence. A scatterplot would immediately reveal the parabolic relationship even though the population Pearson correlation is exactly zero.$solution_9$,
  $rubric_9$Full credit (10 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_9$,
  $errors_9$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_9$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-009'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_9_1$Use symmetry of the uniform distribution on $[-1,1]$ to evaluate odd moments.$hint_9_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-009'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_9_2$Correlation is zero if covariance is zero, but then ask whether $Y$ is nevertheless determined by $X$.$hint_9_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-009'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_10$For every $a\in\mathbb R^p$,

$$
a^\top Ra
=
E\!\left[(a^\top Z)^2\right]\ge0,
$$

so $R$ is positive semidefinite.$final_10$,
  $solution_10$Take any deterministic vector $a\in\mathbb R^p$. Then

$$
a^\top R a
=
a^\top E(ZZ^\top)a.
$$

Linearity of expectation gives

$$
a^\top R a
=
E\!\left[
a^\top ZZ^\top a
\right].
$$

Because

$$
a^\top ZZ^\top a
=
(a^\top Z)(Z^\top a)
=
(a^\top Z)^2,
$$

we obtain

$$
\boxed{
a^\top R a
=
E\!\left[(a^\top Z)^2\right]
\ge0
}.
$$

Therefore $R$ is positive semidefinite.

This means pairwise correlations cannot be specified independently. A proposed set of pairwise values must assemble into a valid positive-semidefinite matrix with ones on the diagonal.

For three variables, for example,

$$
R=
\begin{pmatrix}
1&r_{12}&r_{13}\\
r_{12}&1&r_{23}\\
r_{13}&r_{23}&1
\end{pmatrix}
$$

must satisfy

$$
\det(R)
=
1+2r_{12}r_{13}r_{23}
-r_{12}^2-r_{13}^2-r_{23}^2
\ge0.
$$

Thus three individually plausible numbers in $[-1,1]$ may still be mutually incompatible as correlations from one joint distribution.$solution_10$,
  $rubric_10$Full credit (12 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_10$,
  $errors_10$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_10$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-010'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_10_1$Test positive semidefiniteness using $a^\top R a$ for an arbitrary vector $a$.$hint_10_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-010'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_10_2$Rewrite the quadratic form as the expected square of the scalar random variable $a^\top Z$.$hint_10_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-010'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_11$Inspect the geometry and data quality first; report sensitivity of the estimand to the two influential observations and use Pearson/Spearman only when their respective linear/monotone targets answer the scientific question.$final_11$,
  $solution_11$The first task is graphical and scientific diagnosis, not automatic substitution of one coefficient for another. Pearson correlation targets standardised linear covariance and can be highly sensitive to observations with extreme coordinates. The two points may therefore exert substantial influence.

Spearman correlation replaces raw values by ranks and targets monotone association. It is usually less sensitive to extreme numerical magnitude, but it is not immune to influential observations and it answers a different question.

A defensible workflow is:

1. inspect the scatterplot and marginal distributions;
2. verify whether the extreme observations are recording/processing errors or valid cases;
3. pre-specify or clearly label any sensitivity analysis;
4. calculate Pearson correlation for the raw-scale linear-association estimand;
5. calculate Spearman correlation when monotone rank association is scientifically meaningful;
6. compare results with and without the unusual cases without hiding either analysis;
7. report uncertainty, not only point estimates.

If Pearson and Spearman differ materially, that difference is itself diagnostic information about geometry, scale or influence. Deleting observations merely because they weaken the preferred conclusion would be methodologically indefensible.$solution_11$,
  $rubric_11$Full credit (12 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_11$,
  $errors_11$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_11$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-011'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_11_1$Separate data-quality questions from estimator-choice questions.$hint_11_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-011'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_11_2$Pearson and Spearman do not estimate exactly the same population feature, so disagreement is informative rather than proof that one is wrong.$hint_11_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-011'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_12$A correct answer must simulate repeated paired samples under both mechanisms, compare bias/variance/tails of $r$ and Fisher-$z$, and explain that classical Fisher approximations rely on stronger distributional conditions than the definition of correlation itself.$final_12$,
  $solution_12$One valid Python design is:

```python
import numpy as np

rng = np.random.default_rng(20261129)
rho = 0.5
Sigma = np.array([[1.0, rho], [rho, 1.0]])

def pearson(x, y):
    return np.corrcoef(x, y)[0, 1]

def one_run(n, heavy=False):
    z = rng.multivariate_normal([0, 0], Sigma, size=n)

    if heavy:
        # Common random scale creates a heavy-tailed elliptical sample.
        scale = np.sqrt(5 / rng.chisquare(5, size=n))
        z = z * scale[:, None]

    r = pearson(z[:, 0], z[:, 1])
    return r, np.arctanh(np.clip(r, -0.999999, 0.999999))

for n in [25, 100]:
    for heavy in [False, True]:
        draws = np.array([one_run(n, heavy) for _ in range(20000)])
        r_draws = draws[:, 0]
        z_draws = draws[:, 1]

        print(
            n,
            heavy,
            np.mean(r_draws),
            np.std(r_draws),
            np.quantile(r_draws, [0.025, 0.5, 0.975]),
            np.std(z_draws),
        )
```

The analysis should compare at least:

- empirical bias of $r$;
- variance/standard deviation;
- skewness and tail behaviour;
- empirical quantiles;
- the shape of $r$ versus Fisher-transformed values;
- how these features change with $n$.

Under bivariate normal sampling, Fisher's transform is designed to stabilise the variance and improve normal approximation:

$$
\operatorname{SE}\{\operatorname{atanh}(r)\}
\approx
\frac{1}{\sqrt{n-3}}.
$$

Heavy-tailed observations create more extreme sample covariances and variances, so the finite-sample distribution can have heavier tails and the textbook normal approximation may deteriorate. The simulation should diagnose that degradation rather than assume the same inferential calibration under both data-generating mechanisms.$solution_12$,
  $rubric_12$Full credit (14 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_12$,
  $errors_12$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_12$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-012'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_12_1$Keep the population dependence structure similar while changing tail behaviour; a scale mixture of normals is one convenient construction.$hint_12_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-012'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_12_2$Compare both raw $r$ and $\operatorname{atanh}(r)$, not just their means.$hint_12_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-012'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_13$Selection on a restricted range of $X$ changes the joint distribution and can attenuate or otherwise alter the observed correlation; the admitted-sample correlation is not automatically transportable to all applicants.$final_13$,
  $solution_13$Pearson correlation is a property of a joint distribution. Conditioning on admission changes that distribution.

If admission truncates the range of $X$, then the admitted group has smaller variability in $X$ than the applicant population. Since correlation standardises covariance by marginal standard deviations, restricting the predictor range can materially change both covariance and the denominator.

Under simple classical settings, range restriction often attenuates the observed correlation. However, the exact direction and magnitude depend on the selection mechanism and the joint distribution; selection can also induce more complicated distortions.

The observed admitted-sample correlation therefore estimates an association within the selected population:

$$
\operatorname{Corr}(X,Y\mid A=1),
$$

not automatically

$$
\operatorname{Corr}(X,Y)
$$

among all applicants.

Recovering the applicant-population association requires additional information or assumptions about the selection process and the unobserved/rejected applicants. The sample correlation alone cannot identify that target.

The issue is not a mathematical defect in Pearson correlation. It is an estimand and sampling-population problem.$solution_13$,
  $rubric_13$Full credit (12 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_13$,
  $errors_13$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_13$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-013'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_13_1$Write the observed target conditionally on admission, for example $\operatorname{Corr}(X,Y\mid A=1)$.$hint_13_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-013'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_13_2$Range restriction changes the joint distribution; do not assume the selected-sample coefficient automatically estimates the population coefficient.$hint_13_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-013'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_15$The classical test is model-based for zero population correlation; the simple permutation test is exact under an exchangeability/independence-type null for paired labels, which can be stronger than merely $
ho=0$.$final_15$,
  $solution_15$The classical statistic

$$
t
=
r\sqrt{\frac{n-2}{1-r^2}}
$$

has an exact $t_{n-2}$ null distribution under the standard bivariate-normal model when

$$
H_0:\rho=0.
$$

Outside that model, it may still be used asymptotically in some settings, but the finite-sample calibration is no longer guaranteed by the classical derivation.

A simple permutation test breaks the pairing by randomly permuting the $Y$ values and recomputing

$$
r^\pi.
$$

Its exactness depends on an exchangeability condition under the null. Under independence,

$$
X\perp Y,
$$

the pairing is arbitrary and permutation is naturally justified.

The important subtlety is that

$$
\rho=0
$$

does not imply independence. There are dependent distributions with zero Pearson correlation. Therefore a permutation procedure justified by independence/exchangeability can target a stronger null than “zero linear covariance.”

In a heavy-tailed dataset, a permutation approach may avoid relying on bivariate normality, but one must state the null it calibrates. A robust large-sample test of zero covariance, a bootstrap interval, or an alternative estimand may be preferable depending on the scientific question and sampling design.$solution_15$,
  $rubric_15$Full credit (14 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_15$,
  $errors_15$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_15$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-015'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_15_1$Do not equate the null $
ho=0$ with the null of independence.$hint_15_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-015'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_15_2$Ask what makes the observed pairings exchangeable under permutation.$hint_15_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-015'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select
  q.id,
  $final_16$Sensitivity does not make Pearson mathematically wrong; changing to a robust estimator can change both robustness properties and the population feature being estimated.$final_16$,
  $solution_16$Pearson correlation estimates the population quantity

$$
\rho
=
\frac{
\operatorname{Cov}(X,Y)
}{
\sigma_X\sigma_Y
},
$$

provided the required second moments exist. Extreme observations can have high influence on the empirical covariance and variances, making the sample estimator unstable under contamination or heavy tails. That is a robustness issue, not proof that the estimand is intrinsically wrong.

The first distinction is between **data errors** and **valid extremes**. Recording or processing errors should be corrected through data-quality procedures. Valid extreme observations should not be deleted merely because they influence the coefficient.

The second distinction is between the target and the estimator. A robust procedure may downweight extreme observations, target a transformed or central feature of the joint distribution, or have a different influence function. That can be desirable, but it may no longer estimate exactly the same $\rho$.

A defensible analysis therefore:

1. defines the scientific estimand;
2. inspects the joint data geometry;
3. evaluates influence and contamination sensitivity;
4. reports prespecified sensitivity analyses;
5. explains what each alternative estimator targets;
6. avoids presenting robustness as a purely mechanical correction.

Robustness is a design choice about stability under departures from an idealised model, not a licence to remove inconvenient data.$solution_16$,
  $rubric_16$Full credit (14 marks) requires a correct conclusion, mathematically/statistically justified reasoning, explicit assumptions where relevant, and interpretation on the correct scale. Method credit should be awarded for valid intermediate reasoning even when a minor arithmetic error affects the final numerical value.$rubric_16$,
  $errors_16$Common errors are specific to this question and should be diagnosed from the worked solution: confusing sample and population quantities; making causal claims from association alone; omitting assumptions; using formulas outside their model; or reporting a numerical coefficient without interpreting the statistical target.$errors_16$
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-016'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_16_1$Ask first whether the goal is to estimate the classical population correlation or a different robust association functional.$hint_16_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-016'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_16_2$Separate invalid observations from valid but influential observations; the statistical response is not the same.$hint_16_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-016'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'a','Derive the observed covariance',$part_14_a$Derive $\operatorname{Cov}(W,Y)$ under the stated assumptions.$part_14_a$,
       'proof','masters',4,'analyse','structured_working',
       5,8,10,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-014'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='a'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_a_1$Expand covariance using $W=X+U$.$phint_14_a_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_a_2$Use the independence assumption only where it is actually needed.$phint_14_a_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'a1','Worked solution · Derive the observed covariance',
       $step_14_a$Because $W=X+U$,

$$
\operatorname{Cov}(W,Y)
=
\operatorname{Cov}(X,Y)+\operatorname{Cov}(U,Y).
$$

Independence implies $\operatorname{Cov}(U,Y)=0$, so

$$
\boxed{\operatorname{Cov}(W,Y)=\operatorname{Cov}(X,Y)}.
$$$step_14_a$,
       5,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='a'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='a1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a1','derivation',
       $crit_14_a_1$Expands the covariance correctly.$crit_14_a_1$,
       2,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a2','assumption',
       $crit_14_a_2$Uses independence to set $\operatorname{Cov}(U,Y)=0$.$crit_14_a_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a3','interpretation',
       $crit_14_a_3$States that covariance is unchanged under this classical error model.$crit_14_a_3$,
       1,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'b','Derive the attenuation factor',$part_14_b$Derive $\operatorname{Corr}(W,Y)$ in terms of $\rho_{XY}$, $\operatorname{Var}(X)$ and $\sigma_U^2$. Show explicitly why the magnitude is attenuated when $\sigma_U^2>0$.$part_14_b$,
       'proof','masters',5,'analyse','structured_working',
       9,15,20,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-014'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='b'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_b_1$The covariance numerator is unchanged, but the variance of the measured variable is not.$phint_14_b_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_b_2$Factor $\sqrt{\operatorname{Var}(X)}$ from the denominator to expose a reliability term.$phint_14_b_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'b1','Worked solution · Derive the attenuation factor',
       $step_14_b$The variance of the observed covariate is

$$
\operatorname{Var}(W)
=
\operatorname{Var}(X)+\sigma_U^2,
$$

because $X$ and $U$ are independent.

Therefore

$$
\begin{aligned}
\operatorname{Corr}(W,Y)
&=
\frac{\operatorname{Cov}(X,Y)}
{\sqrt{(\operatorname{Var}(X)+\sigma_U^2)\operatorname{Var}(Y)}}\\
&=
\rho_{XY}
\sqrt{
\frac{\operatorname{Var}(X)}
{\operatorname{Var}(X)+\sigma_U^2}
}.
\end{aligned}
$$

Define the reliability ratio

$$
\lambda_X
=
\frac{\operatorname{Var}(X)}
{\operatorname{Var}(X)+\sigma_U^2}.
$$

Then

$$
\boxed{
\operatorname{Corr}(W,Y)
=
\rho_{XY}\sqrt{\lambda_X}
}.
$$

If $\sigma_U^2>0$, then $0<\lambda_X<1$, so the magnitude is attenuated toward zero.$step_14_b$,
       9,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='b'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='b1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b1','derivation',
       $crit_14_b_1$Derives $\operatorname{Var}(W)=\operatorname{Var}(X)+\sigma_U^2$.$crit_14_b_1$,
       2,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b2','derivation',
       $crit_14_b_2$Obtains the attenuation formula.$crit_14_b_2$,
       4,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b3','reasoning',
       $crit_14_b_3$Shows why the factor lies strictly between zero and one.$crit_14_b_3$,
       2,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b3'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b4','interpretation',
       $crit_14_b_4$Interprets attenuation on the correlation scale.$crit_14_b_4$,
       1,true,40
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b4'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'c','Interpretation and limits',$part_14_c$A researcher observes a correlation of $0.35$ between $W$ and $Y$ and concludes that the latent correlation between $X$ and $Y$ is weak.

Critique the conclusion. What additional information would be needed to recover or bound the latent correlation under this model, and why can the attenuation argument fail outside the stated assumptions?$part_14_c$,
       'extended_response','masters',5,'evaluate','extended_written',
       6,12,30,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-014'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='c'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_c_1$Solve the attenuation formula backwards and ask what unknown quantity remains.$phint_14_c_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_c_2$List which independence/additive-error assumptions were used in the derivation and consider violations.$phint_14_c_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'c1','Worked solution · Interpretation and limits',
       $step_14_c$The observed value $0.35$ need not equal the latent correlation.

Under the classical model,

$$
\rho_{WY}
=
\rho_{XY}\sqrt{\lambda_X},
$$

so

$$
\rho_{XY}
=
\frac{\rho_{WY}}{\sqrt{\lambda_X}}
$$

if the reliability $\lambda_X$ is known.

Recovering the latent correlation therefore requires external or replicated information about measurement-error variance or reliability.

The attenuation result can fail if measurement error is differential, correlated with $Y$, correlated with $X$, heteroskedastic, or if the observed variable is generated by a more complex nonlinear error mechanism. Selection and range restriction can also alter the relationship independently of measurement error.

Thus “measurement error attenuates correlation” is a model-dependent statement, not a universal law for every noisy measurement process.$step_14_c$,
       6,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='c'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='c1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c1','interpretation',
       $crit_14_c_1$Rejects direct identification of latent correlation from the observed coefficient.$crit_14_c_1$,
       2,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c2','method',
       $crit_14_c_2$Identifies reliability/error variance as additional information.$crit_14_c_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c3','assumption',
       $crit_14_c_3$Explains at least two ways the classical error assumptions can fail.$crit_14_c_3$,
       2,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-014' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'a','Factorisation when rho equals zero',$part_17_a$Set $\rho=0$. Starting from the bivariate-normal density, show that the joint density factors into the product of the marginal normal densities.$part_17_a$,
       'proof','advanced_masters',5,'analyse','structured_working',
       8,14,10,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-017'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='a'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_17_a_1$With $
ho=0$, inspect the covariance matrix before expanding the density.$phint_17_a_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_17_a_2$A diagonal covariance matrix makes the quadratic form separate into an $x$ term plus a $y$ term.$phint_17_a_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'a1','Worked solution · Factorisation when rho equals zero',
       $step_17_a$When $\rho=0$, the covariance matrix is diagonal:

$$
\Sigma
=
\begin{pmatrix}
\sigma_X^2&0\\
0&\sigma_Y^2
\end{pmatrix}.
$$

Hence

$$
|\Sigma|=\sigma_X^2\sigma_Y^2
$$

and

$$
\Sigma^{-1}
=
\begin{pmatrix}
\sigma_X^{-2}&0\\
0&\sigma_Y^{-2}
\end{pmatrix}.
$$

The joint density is therefore

$$
\begin{aligned}
f_{X,Y}(x,y)
&=
\frac{1}{2\pi\sigma_X\sigma_Y}
\exp\left[
-\frac12
\left\{
\frac{(x-\mu_X)^2}{\sigma_X^2}
+
\frac{(y-\mu_Y)^2}{\sigma_Y^2}
\right\}
\right]\\
&=
f_X(x)f_Y(y).
\end{aligned}
$$

Thus $X$ and $Y$ are independent.$step_17_a$,
       8,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='a'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='a1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a1','derivation',
       $crit_17_a_1$Obtains the diagonal covariance inverse and determinant.$crit_17_a_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a2','derivation',
       $crit_17_a_2$Separates the exponential quadratic form.$crit_17_a_2$,
       3,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a3','reasoning',
       $crit_17_a_3$Concludes independence from density factorisation.$crit_17_a_3$,
       2,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'b','Why the converse statement is special',$part_17_b$Explain why the result in part (a) does **not** justify the statement “uncorrelated variables are independent” outside the multivariate-normal family. Give one explicit counterexample.$part_17_b$,
       'extended_response','advanced_undergraduate',4,'evaluate','extended_written',
       5,8,20,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-017'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='b'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_17_b_1$Ask which step of the density-factorisation proof used normality.$phint_17_b_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_17_b_2$Use a symmetric $X$ and an even function such as $X^2$ for a concrete counterexample.$phint_17_b_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'b1','Worked solution · Why the converse statement is special',
       $step_17_b$The proof relies on the specific functional form of the multivariate-normal density. A diagonal covariance matrix causes that density to factorise, but arbitrary joint distributions are not determined by their first two moments.

For example, let

$$
X\sim\operatorname{Uniform}(-1,1),
\qquad
Y=X^2.
$$

Then $\operatorname{Cov}(X,Y)=0$ by symmetry, yet $Y$ is a deterministic function of $X$. Therefore the variables are dependent despite being uncorrelated.$step_17_b$,
       5,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='b'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='b1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b1','reasoning',
       $crit_17_b_1$Explains that covariance does not generally determine the joint law.$crit_17_b_1$,
       2,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b2','reasoning',
       $crit_17_b_2$Provides a correct dependent zero-correlation example.$crit_17_b_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b3','interpretation',
       $crit_17_b_3$States the scope of the normal-family result.$crit_17_b_3$,
       1,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'c','Inferential interpretation',$part_17_c$A sample from an unknown joint distribution gives $r\approx0$.

Explain why the bivariate-normal special case does not allow you to conclude empirical independence. Describe what further diagnostics or modelling would be appropriate if independence matters scientifically.$part_17_c$,
       'extended_response','advanced_masters',5,'evaluate','extended_written',
       7,13,30,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-017'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='c'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_17_c_1$Separate the sample statistic $r$ from the population parameter $
ho$.$phint_17_c_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_17_c_2$Then separate zero population correlation from independence; each implication needs assumptions.$phint_17_c_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'c1','Worked solution · Inferential interpretation',
       $step_17_c$A sample value near zero is not proof that the population correlation is exactly zero, and even a population value $\rho=0$ would imply independence only under an appropriate joint model such as bivariate normality.

If independence is scientifically important, one should inspect the scatterplot and other graphical structure, consider nonlinear dependence, examine whether a joint Gaussian model is plausible, and use methods targeted to the scientific null of independence rather than relying only on Pearson correlation.

Depending on the setting, this might include transformations, residual diagnostics, nonparametric dependence measures, permutation procedures calibrated for independence, or explicit joint modelling.

The key distinction is:

$$
r\approx0
\quad\not\Rightarrow\quad
\rho=0
\quad\not\Rightarrow\quad
X\perp Y
$$

without additional assumptions.$step_17_c$,
       7,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='c'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='c1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c1','interpretation',
       $crit_17_c_1$Distinguishes sample correlation, population correlation and independence.$crit_17_c_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c2','diagnostic',
       $crit_17_c_2$Proposes appropriate diagnostics for nonlinear dependence.$crit_17_c_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c3','assumption',
       $crit_17_c_3$States that Gaussian-model adequacy is an additional assumption.$crit_17_c_3$,
       2,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-017' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'a','Define estimands and data-generating mechanisms',$part_18_a$Define at least two scientifically defensible population association estimands and specify a family of data-generating mechanisms that separates:

1. heavy tails;
2. contamination;
3. range restriction;
4. measurement error;
5. missingness.

Explain which mechanisms change the estimand itself and which primarily change estimator performance for a fixed estimand.$part_18_a$,
       'extended_response','research',5,'create','extended_written',
       10,20,10,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-018'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='a'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_a_1$Write down the population quantity each estimator is supposed to learn before defining performance metrics.$phint_18_a_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_a_2$Treat selection and measurement error as data-generating changes, not merely as bigger standard errors.$phint_18_a_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'a1','Worked solution · Define estimands and data-generating mechanisms',
       $step_18_a$A valid design starts by separating estimands from estimators.

One estimand may be the classical latent Pearson correlation

$$
\rho_P
=
\frac{\operatorname{Cov}(X,Y)}{\sigma_X\sigma_Y}.
$$

A second may be a rank-based population association such as Spearman's

$$
\rho_S
=
\operatorname{Corr}\{F_X(X),F_Y(Y)\}.
$$

The simulation should then vary mechanisms independently where possible:

- heavy-tailed but uncontaminated elliptical distributions;
- mixture contamination with a specified contamination fraction and contaminating distribution;
- deterministic or probabilistic selection $A$ generating a restricted observed population;
- additive measurement error $W=X+U$ with controlled reliability;
- outcome missingness $R$ depending on observed covariates under a declared MAR mechanism.

Range restriction and measurement error can change the observed-population association relative to the latent/source-population target. Missingness can change the observed-data distribution unless appropriately addressed. Heavy tails and contamination may primarily expose estimator instability, but contamination can also motivate a different robust population functional. The protocol must therefore say which target is being held fixed in each comparison.$step_18_a$,
       10,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='a'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='a1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a1','research_judgement',
       $crit_18_a_1$Defines at least two explicit association estimands.$crit_18_a_1$,
       4,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a2','method',
       $crit_18_a_2$Separates the five mechanisms in the DGM.$crit_18_a_2$,
       3,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'a3','interpretation',
       $crit_18_a_3$Explains when the observed-data estimand differs from the latent/source target.$crit_18_a_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='a'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='a3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'b','Simulation factorial design',$part_18_b$Specify a factorial simulation design, including sample sizes, parameter values, number of Monte Carlo repetitions, and contamination/tail/missingness scenarios.

Explain how you will prevent an unmanageably large design while still detecting important interactions.$part_18_b$,
       'extended_response','research',5,'create','extended_written',
       8,18,20,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-018'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='b'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_b_1$A simulation protocol should justify the number of repetitions using Monte Carlo error, not just say '10,000'.$phint_18_b_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_b_2$Use a core factorial design plus targeted interaction experiments rather than crossing every possible factor blindly.$phint_18_b_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'b1','Worked solution · Simulation factorial design',
       $step_18_b$One defensible design uses staged factorial experiments rather than crossing every factor at every level.

For example:

- $n\in\{50,200,1000\}$;
- latent $\rho_P\in\{0,0.3,0.7\}$;
- Gaussian versus $t_\nu$ elliptical distributions with $\nu\in\{3,5\}$;
- contamination fractions $\epsilon\in\{0,0.01,0.05\}$ with directional and symmetric contamination;
- reliability $\lambda_X\in\{1,0.8,0.5\}$;
- selection strength chosen to retain approximately $100\%,50\%,20\%$ of the source population;
- missingness rates near $0\%,20\%,40\%$ under specified MAR models.

Use a core full-factorial subset for the main interactions and targeted secondary experiments for mechanisms unlikely to interact strongly. Monte Carlo repetitions should be chosen by Monte Carlo standard-error calculations rather than convention alone; for stable bias/coverage estimates, several thousand repetitions per core cell may be required.

Common random numbers or shared latent draws can improve efficiency when comparing estimators within the same scenario.$step_18_b$,
       8,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='b'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='b1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b1','method',
       $crit_18_b_1$Specifies realistic levels for sample size and association strength.$crit_18_b_1$,
       2,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b2','method',
       $crit_18_b_2$Includes tail, contamination, measurement error, selection and missingness scenarios.$crit_18_b_2$,
       3,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'b3','research_judgement',
       $crit_18_b_3$Uses a defensible strategy to control design size and Monte Carlo error.$crit_18_b_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='b'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='b3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'c','Performance measures and inferential calibration',$part_18_c$Define the performance measures you would report for each estimator and inferential procedure.

Include at least:

- bias relative to the declared estimand;
- root mean squared error;
- interval coverage;
- interval width;
- failure/instability rate;
- sensitivity to a small contamination fraction.

Explain why ranking methods only by RMSE can be misleading.$part_18_c$,
       'extended_response','research',5,'evaluate','extended_written',
       8,18,30,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-018'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='c'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_c_1$Separate point-estimation performance from confidence-interval performance.$phint_18_c_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_c_2$A robust method can deliberately trade ideal-model efficiency for stability; RMSE in one clean scenario is not a complete decision criterion.$phint_18_c_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'c1','Worked solution · Performance measures and inferential calibration',
       $step_18_c$For estimator $\hat\theta$ targeting $\theta$, report

$$
\operatorname{Bias}(\hat\theta)
=
E(\hat\theta)-\theta,
$$

and

$$
\operatorname{RMSE}(\hat\theta)
=
\sqrt{
E\{(\hat\theta-\theta)^2\}
}.
$$

For interval procedures, report empirical coverage

$$
P(\theta\in CI),
$$

average/median interval width, and the distribution of widths.

Also report numerical failure rates, undefined estimates, extreme estimates, and a contamination-sensitivity curve showing how performance changes as $\epsilon$ increases from zero.

RMSE alone mixes bias and variance and does not assess inferential calibration. A procedure with low RMSE can still produce badly under-covering confidence intervals. Conversely, a robust estimator may sacrifice some efficiency under the ideal Gaussian model to achieve much better worst-case stability under contamination.

The results should therefore be presented as a multi-criteria trade-off relative to the prespecified scientific estimand.$step_18_c$,
       8,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='c'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='c1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c1','method',
       $crit_18_c_1$Defines bias and RMSE relative to an explicit target.$crit_18_c_1$,
       2,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c2','method',
       $crit_18_c_2$Includes coverage, width and failure metrics.$crit_18_c_2$,
       3,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'c3','research_judgement',
       $crit_18_c_3$Explains the limitation of RMSE-only ranking.$crit_18_c_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='c'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='c3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'d','Missingness and analysis strategy',$part_18_d$Under a missing-at-random mechanism in which outcome missingness depends on observed baseline covariates, compare complete-case correlation with at least one principled missing-data strategy.

State what quantity each strategy targets and what assumptions are required.$part_18_d$,
       'extended_response','research',5,'evaluate','extended_written',
       7,16,40,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-018'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='d'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_d_1$Write the complete-case target explicitly before assuming it equals the full-data target.$phint_18_d_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='d'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_d_2$For MAR methods, simulate both correctly specified and misspecified analysis models if the aim is methodological stress testing.$phint_18_d_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='d'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'d1','Worked solution · Missingness and analysis strategy',
       $step_18_d$Complete-case Pearson correlation estimates the correlation in the complete-case distribution unless additional conditions make complete cases representative of the target population.

Under MAR given observed covariates $Z$,

$$
P(R=1\mid X,Y,Z)
=
P(R=1\mid X,Z),
$$

a principled analysis might use multiple imputation compatible with the joint analysis model, inverse-probability weighting, or a likelihood-based joint model.

The simulation should compare these strategies relative to the declared full-data estimand rather than merely comparing their complete-data sample sizes.

Each strategy introduces its own assumptions: correct imputation model, correct response-probability model, positivity, or correct joint likelihood specification. Those assumptions should be varied in sensitivity scenarios because a simulation that always generates data from the analysis model can make a method look unrealistically good.$step_18_d$,
       7,40
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='d'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='d1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'d1','interpretation',
       $crit_18_d_1$Identifies the complete-case estimand issue.$crit_18_d_1$,
       2,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='d'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='d1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'d2','method',
       $crit_18_d_2$Proposes at least one principled MAR-compatible strategy.$crit_18_d_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='d'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='d2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'d3','assumption',
       $crit_18_d_3$States identification/model assumptions and includes misspecification sensitivity.$crit_18_d_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='d'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='d3'
);


insert into public.academic_question_parts (
 question_id,part_key,title,prompt,question_type,academic_level,
 difficulty,cognitive_level,response_mode,marks,estimated_minutes,
 sort_order,source_note
)
select q.id,'e','Decision rule and reproducible reporting',$part_18_e$Specify how the simulation results would lead to a recommendation for a primary estimator and sensitivity estimators.

Describe the minimum reproducibility artefacts that should accompany the study so another methods team can audit and rerun it.$part_18_e$,
       'extended_response','research',5,'create','extended_written',
       7,18,50,'MAT Pearson Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-pearson-correlation-018'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='e'
on conflict do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_e_1$Define a decision rule before looking at which method wins the simulation.$phint_18_e_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='e'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
 part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_18_e_2$Reproducibility requires more than saving a script: preserve the scenario grid, environment, seeds, validation tests and result provenance.$phint_18_e_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='e'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
 question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'e1','Worked solution · Decision rule and reproducible reporting',
       $step_18_e$The decision rule should be prespecified and tied to the scientific estimand.

For example, ordinary Pearson correlation may remain primary if it targets the desired population feature, has acceptable finite-sample bias and coverage in plausible scenarios, and does not show unacceptable contamination sensitivity. Spearman or a robust estimator may be designated sensitivity analyses when they target complementary features or materially improve stability under plausible deviations.

If no single method performs adequately across credible scenarios, the recommendation should say so rather than choose a winner by average rank.

Minimum reproducibility artefacts include:

- frozen simulation protocol;
- version-controlled code;
- random-number seed strategy;
- machine-readable scenario grid;
- package/environment lockfile;
- automated validation tests for known special cases;
- raw simulation summaries or reproducible aggregation outputs;
- code that regenerates every table/figure;
- provenance linking results to code and parameter versions.

The final report should distinguish preplanned scenarios from exploratory additions and should report Monte Carlo uncertainty for key performance estimates.$step_18_e$,
       7,50
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='e'
and not exists (
  select 1 from public.academic_question_solution_steps s
  where s.question_id=q.id and s.part_id=p.id and s.step_key='e1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'e1','research_judgement',
       $crit_18_e_1$Links the recommendation explicitly to the prespecified estimand and plausible scenarios.$crit_18_e_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='e'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='e1'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'e2','communication',
       $crit_18_e_2$Specifies transparent primary/sensitivity reporting.$crit_18_e_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='e'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='e2'
);


insert into public.academic_question_rubric_criteria (
 question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order
)
select q.id,p.id,'e3','code',
       $crit_18_e_3$Lists sufficient reproducibility/provenance artefacts.$crit_18_e_3$,
       2,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-pearson-correlation-018' and p.part_key='e'
and not exists (
 select 1 from public.academic_question_rubric_criteria r
 where r.question_id=q.id and r.part_id=p.id and r.criterion_key='e3'
);


commit;
