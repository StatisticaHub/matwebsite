begin;

-- ================================================================
-- MAT DEEP CONTENT V2 — CORRELATION & REGRESSION
-- Full draft replacement for the listed concepts.
-- Non-draft content is preserved.
-- ================================================================

delete from public.academic_content_blocks
where lifecycle_status='draft'
  and concept_id in (
    select id from public.academic_concepts
    where slug in (
      'pearson-correlation', 'spearman-correlation', 'least-squares', 'regression-intercept', 'regression-slope', 'ols-sampling-properties', 'adjusted-coefficient', 'multicollinearity', 'residual-analysis', 'heteroskedasticity'
    )
  );

delete from public.academic_learning_objectives
where concept_id in (
  select id from public.academic_concepts
  where slug in (
    'pearson-correlation', 'spearman-correlation', 'least-squares', 'regression-intercept', 'regression-slope', 'ols-sampling-properties', 'adjusted-coefficient', 'multicollinearity', 'residual-analysis', 'heteroskedasticity'
  )
);

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define covariance and Pearson correlation at population and sample levels, including existence conditions.',
  'understand',
  10
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove the Cauchy–Schwarz bound |rho| <= 1 and characterize equality.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compute Pearson correlation from raw, standardized and summary-statistic representations.',
  'apply',
  30
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive transformation properties under shifts, rescaling and sign changes.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish linear association, dependence, agreement and causation.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Construct nonlinear counterexamples with zero Pearson correlation.',
  'analyse',
  60
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the exact relationship between Pearson correlation and the simple-regression slope.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use Fisher''s z transformation for confidence intervals and testing under bivariate-normal assumptions.',
  'apply',
  80
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Assess sensitivity to outliers, leverage, range restriction and measurement error.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect covariance and correlation matrices to positive-semidefinite geometry.',
  'analyse',
  100
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret partial and conditional correlation cautiously in observational settings.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug='pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define Spearman''s rho as Pearson correlation applied to ranks.',
  'understand',
  10
from public.academic_concepts c
where c.slug='spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compute ranks, midranks and Spearman correlation with ties.',
  'apply',
  20
from public.academic_concepts c
where c.slug='spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove invariance to strictly monotone transformations.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish monotone from linear and non-monotone dependence.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug='spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect Spearman correlation to copula-based dependence for continuous variables.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use exact/permutation and asymptotic inference appropriately.',
  'apply',
  60
from public.academic_concepts c
where c.slug='spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compare Pearson and Spearman under heavy tails, outliers and nonlinear structure.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug='spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Recognise limitations with many ties, ordinal scales and heterogeneous subgroups.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug='spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Formulate simple and multiple linear regression in scalar and matrix notation.',
  'understand',
  10
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the OLS normal equations from the residual-sum-of-squares objective.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove the matrix OLS solution under full column rank.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret OLS as orthogonal projection and derive hat-matrix properties.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove residual orthogonality and the classical sum-of-squares decomposition.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive simple-regression slope/intercept estimators and connect them to covariance/correlation.',
  'apply',
  60
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Separate assumptions required for identification, unbiasedness, classical variance and exact normal theory.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect OLS to Gaussian maximum likelihood.',
  'analyse',
  80
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Diagnose rank deficiency and identifiability failures.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect OLS to weighted least squares, GLS, ridge and penalized least squares.',
  'analyse',
  100
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish prediction, association and causal estimation goals.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Implement and verify OLS manually and using R/Python.',
  'apply',
  120
from public.academic_concepts c
where c.slug='least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret the intercept as a reference conditional mean rather than an automatically meaningful baseline.',
  'understand',
  10
from public.academic_concepts c
where c.slug='regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive b0 = ybar - b1 xbar and prove the fitted line passes through the sample means.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use centering and reparameterisation to create scientifically meaningful reference points.',
  'apply',
  30
from public.academic_concepts c
where c.slug='regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Recognise extrapolation when zero is outside the data range.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug='regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret intercepts with categorical predictors and multiple covariates.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Understand the consequences of fitting a model through the origin.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug='regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret slope as conditional mean change per predictor unit on the model scale.',
  'understand',
  10
from public.academic_concepts c
where c.slug='regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive b1 = Sxy/Sxx and b1 = r sy/sx.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the conditional variance and standard error of the simple-regression slope.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Construct t tests and confidence intervals for a slope.',
  'apply',
  40
from public.academic_concepts c
where c.slug='regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove equivalence of the simple-regression slope test and Pearson-correlation test.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret slopes under rescaling, interactions, polynomial terms and transformations.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug='regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Understand attenuation from classical measurement error in X.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug='regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish marginal, adjusted and causal slopes.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug='regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive E(beta-hat|X) and Var(beta-hat|X) under the classical linear model.',
  'analyse',
  10
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Prove unbiasedness under zero conditional mean.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'State and prove the Gauss–Markov theorem using the decomposition of a linear unbiased estimator.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the unbiased residual variance estimator and its degrees of freedom.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive exact Gaussian distributions of beta-hat, t statistics and F statistics.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish fixed-X, random-X and conditional inferential perspectives.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive omitted-variable bias algebraically.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Establish consistency and asymptotic normality under weaker assumptions.',
  'analyse',
  80
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive heteroskedasticity-robust sandwich covariance conceptually.',
  'analyse',
  90
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect OLS to M-estimation, estimating equations and influence functions.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Verify sampling theory by simulation in R and Python.',
  'apply',
  110
from public.academic_concepts c
where c.slug='ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret adjusted coefficients as conditional contrasts defined by the full regression specification.',
  'understand',
  10
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'State and prove the Frisch–Waugh–Lovell theorem.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use projection geometry to explain residualization and partial regression.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish confounding adjustment, precision adjustment, mediation and collider adjustment.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive omitted-variable-bias relationships linking marginal and adjusted coefficients.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret categorical, continuous and interaction coefficients conditionally.',
  'apply',
  60
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use partial R-squared and incremental sums of squares to quantify adjusted contribution.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish conditional coefficients from marginal standardized effects.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect regression adjustment to causal estimands and identification assumptions.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define exact and near multicollinearity using rank and near-linear dependence of design columns.',
  'understand',
  10
from public.academic_concepts c
where c.slug='multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive variance inflation in a two-predictor model and the VIF formula.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect multicollinearity to eigenvalues, singular values and numerical conditioning.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain why collinearity inflates uncertainty without automatically biasing OLS.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug='multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use VIF, tolerance, condition indices and coefficient sensitivity diagnostics.',
  'apply',
  50
from public.academic_concepts c
where c.slug='multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish structural, design-induced and sample-specific collinearity.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug='multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Compare centering, reparameterisation, ridge and principal-components approaches.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Interpret coefficients under scientifically redundant predictor sets.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug='multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish unobserved errors from fitted residuals and derive residual covariance structure.',
  'understand',
  10
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive Var(e|X)=sigma^2(I-H) under the homoskedastic linear model.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define leverage and prove basic hat-matrix trace and diagonal properties.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use residual-vs-fitted, residual-vs-predictor and Q-Q plots for targeted model criticism.',
  'apply',
  40
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive standardized, internally studentized and externally studentized residuals.',
  'analyse',
  50
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Use Cook''s distance, DFBETAs and case-deletion diagnostics.',
  'apply',
  60
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish outliers, leverage and influence.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Diagnose nonlinearity, dependence, heteroskedasticity and omitted structure.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Connect residual diagnostics to partial residuals, added-variable plots and sensitivity analysis.',
  'analyse',
  90
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Avoid mechanical delete-and-refit practices and formal-test overuse.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug='residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Define heteroskedasticity as nonconstant conditional error variance.',
  'understand',
  10
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Show why OLS remains unbiased under zero conditional mean despite heteroskedasticity.',
  'analyse',
  20
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the general conditional covariance of OLS under Var(epsilon|X)=Omega.',
  'analyse',
  30
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain why conventional homoskedastic standard errors become invalid.',
  'analyse',
  40
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Diagnose variance patterns graphically and distinguish them from mean misspecification.',
  'apply',
  50
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Explain Breusch–Pagan and White tests and their limitations.',
  'analyse',
  60
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive the sandwich covariance estimator and HC0–HC3 leverage corrections conceptually.',
  'analyse',
  70
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Derive weighted least squares and GLS as variance-aware transformations.',
  'analyse',
  80
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Distinguish heteroskedasticity from clustering and serial correlation.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select c.id,
  'Choose among robust inference, transformation, WLS/GLS and model revision.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug='heteroskedasticity'
on conflict (concept_id, objective) do nothing;


-- ===== pearson-correlation =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Pearson correlation: formal definition, existence and geometry',
  $mat_deep_v2_pearson_correlation_100$
## 1. Population definition

Let $X$ and $Y$ be random variables with finite, strictly positive variances. The population covariance is

$$
\operatorname{Cov}(X,Y)=E[(X-E X)(Y-E Y)],
$$

and the Pearson correlation is the standardized covariance

$$
\rho_{XY}
=
\frac{\operatorname{Cov}(X,Y)}
{\sqrt{\operatorname{Var}(X)\operatorname{Var}(Y)}}.
$$

The conditions $\operatorname{Var}(X)>0$ and $\operatorname{Var}(Y)>0$ matter. Correlation is undefined for a degenerate variable because standardization would divide by zero. Finite second moments are also required for the classical definition.

Define standardized variables

$$
Z_X=\frac{X-\mu_X}{\sigma_X},
\qquad
Z_Y=\frac{Y-\mu_Y}{\sigma_Y}.
$$

Then $E(Z_X)=E(Z_Y)=0$, both have variance one, and

$$
\rho_{XY}=E(Z_XZ_Y).
$$

So correlation is the inner product of two centered, standardized random variables in the Hilbert-space geometry induced by $E(UV)$. This geometric viewpoint immediately explains several properties: the bound $|\rho|\le 1$, the interpretation of $\rho$ as an angle-like quantity, and the special role of linear dependence.

## 2. Sample version

For observations $(x_i,y_i)$, $i=1,\ldots,n$,

$$
r
=
\frac{\sum_{i=1}^n (x_i-\bar x)(y_i-\bar y)}
{\sqrt{\sum_{i=1}^n(x_i-\bar x)^2\sum_{i=1}^n(y_i-\bar y)^2}}.
$$

Whether one divides each covariance/variance term by $n$ or $n-1$ is irrelevant because the common factors cancel.

A useful equivalent form is

$$
r=\frac{s_{xy}}{s_xs_y},
$$

where $s_{xy}$ is the sample covariance and $s_x,s_y$ are sample standard deviations.

## 3. What correlation measures

Pearson correlation measures **linear co-movement on standardized scales**. It does not measure arbitrary dependence, agreement, causal effect, or slope in the original units.

Three distinct questions are often confused:

- **Linear association:** are large $X$ values systematically paired with large or small $Y$ values along an approximately linear trend?
- **Agreement:** do two measurements give approximately the same numerical value?
- **Causation:** would intervening on $X$ change $Y$?

Pearson correlation answers only the first question.

![Linear correlation](/academic/correlation-regression/pearson-linear.svg)

A tight cloud around an increasing straight line produces $r$ near $1$; a decreasing line produces $r$ near $-1$; diffuse clouds produce values nearer zero.
  $mat_deep_v2_pearson_correlation_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Proof of the correlation bound and characterization of equality',
  $mat_deep_v2_pearson_correlation_200$
The inequality

$$
|\rho_{XY}|\le 1
$$

is not merely a convention. It follows from Cauchy–Schwarz.

Let

$$
U=X-E(X),\qquad V=Y-E(Y).
$$

Cauchy–Schwarz for square-integrable random variables states

$$
[E(UV)]^2\le E(U^2)E(V^2).
$$

Substituting the centered variables gives

$$
\operatorname{Cov}(X,Y)^2
\le
\operatorname{Var}(X)\operatorname{Var}(Y).
$$

Because the variances are positive, divide both sides by their product:

$$
\rho_{XY}^2\le 1.
$$

Hence

$$
-1\le\rho_{XY}\le1.
$$

### Equality condition

Equality in Cauchy–Schwarz occurs if and only if $V=aU$ almost surely for some constant $a$. Thus $|\rho|=1$ precisely when the centered variables are perfectly linearly related:

$$
Y-E(Y)=a[X-E(X)]
$$

almost surely.

Equivalently,

$$
Y=aX+b
$$

with probability one for constants $a\neq0$ and $b$.

If $a>0$, then $\rho=1$; if $a<0$, then $\rho=-1$.

This proof is useful because it reveals what “perfect correlation” really means: not that two variables are identical, but that one is an exact affine transformation of the other.
  $mat_deep_v2_pearson_correlation_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Transformation properties and relation to regression slope',
  $mat_deep_v2_pearson_correlation_300$
## 1. Affine transformations

Let

$$
X^*=aX+b,\qquad Y^*=cY+d,
$$

with $a,c\neq0$.

Using covariance bilinearity,

$$
\operatorname{Cov}(X^*,Y^*)
=
ac\,\operatorname{Cov}(X,Y).
$$

Also,

$$
\operatorname{SD}(X^*)=|a|\operatorname{SD}(X),
\qquad
\operatorname{SD}(Y^*)=|c|\operatorname{SD}(Y).
$$

Therefore

$$
\operatorname{Corr}(X^*,Y^*)
=
\frac{ac}{|a||c|}\rho
=
\operatorname{sign}(ac)\rho.
$$

So translations do nothing; positive rescaling does nothing; reversing one scale reverses the sign.

## 2. Relation to simple-regression slope

The OLS slope is

$$
\hat\beta_1
=
\frac{\sum_i(x_i-\bar x)(y_i-\bar y)}
{\sum_i(x_i-\bar x)^2}.
$$

Multiply and divide by the sample standard deviations:

$$
\hat\beta_1
=
r\frac{s_y}{s_x}.
$$

Thus Pearson correlation is the simple-regression slope after both variables have been standardized.

This identity clarifies why slope and correlation are different. The slope has units $Y/X$ and changes when variables are rescaled. Correlation is unitless.

## 3. Standardized regression

If both $X$ and $Y$ are replaced by z-scores, the fitted simple-regression slope is exactly $r$. Therefore correlation can be interpreted as the expected standardized change in $Y$ per one standardized unit increase in $X$ under the best-fitting simple linear relation.
  $mat_deep_v2_pearson_correlation_300$,
  300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'Zero correlation does not imply independence: constructive counterexamples',
  $mat_deep_v2_pearson_correlation_400$
A central conceptual error is

> $r=0$ means the variables are unrelated.

That is false.

### Example 1: quadratic dependence

Let $X$ be symmetric around zero with finite fourth moment and define

$$
Y=X^2.
$$

Then $Y$ is completely determined by $X$, so the variables are maximally dependent in a deterministic sense. Yet

$$
\operatorname{Cov}(X,X^2)
=
E(X^3)-E(X)E(X^2).
$$

Symmetry gives $E(X)=E(X^3)=0$, so the covariance is zero and therefore

$$
\rho_{X,Y}=0.
$$

![Nonlinear zero-correlation example](/academic/correlation-regression/pearson-zero-nonlinear.svg)

### Example 2: symmetric mixture

Let $X$ be equally likely to lie near a line $Y=X$ or $Y=-X$. The two linear patterns can cancel in covariance even though the joint distribution is highly structured.

### When zero correlation does imply independence

If $(X,Y)$ are jointly multivariate normal, zero covariance implies independence. This is a special property of the Gaussian family, not a general fact.

The correct hierarchy is:

- independence implies zero covariance whenever second moments exist;
- zero covariance does **not** generally imply independence;
- under joint normality, zero covariance and independence coincide.
  $mat_deep_v2_pearson_correlation_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Sampling inference, Fisher z transformation and robustness limits',
  $mat_deep_v2_pearson_correlation_500$
Suppose $(X_i,Y_i)$ are iid from a bivariate normal distribution with population correlation $\rho$.

The finite-sample distribution of $r$ is not normal, especially when $|\rho|$ is large. Fisher introduced the transformation

$$
z=\operatorname{atanh}(r)
=
\frac12\log\left(\frac{1+r}{1-r}\right).
$$

For moderate to large $n$,

$$
z
\approx
N\left(
\operatorname{atanh}(\rho),
\frac{1}{n-3}
\right).
$$

An approximate confidence interval for the transformed parameter is

$$
z\pm z_{1-\alpha/2}\frac{1}{\sqrt{n-3}},
$$

which is then transformed back using $\tanh(\cdot)$.

### Why this works

The transformation approximately stabilizes the variance and makes the sampling distribution more symmetric. It is an early example of the general principle of transforming a statistic to obtain more nearly Gaussian asymptotics.

### Sensitivity

Pearson correlation is non-robust in several senses.

**Outliers.** One high-leverage observation can rotate the empirical covariance ellipse and change $r$ dramatically.

**Range restriction.** Sampling only a narrow range of $X$ values reduces observed covariance and often attenuates correlation.

**Measurement error.** Classical measurement error in either variable tends to attenuate observed correlation.

**Mixtures and subgroups.** Aggregating distinct subpopulations can create or reverse correlation patterns.

For these reasons, a numerical $r$ should normally be accompanied by a scatterplot, a description of the sampling design and sensitivity checks.
  $mat_deep_v2_pearson_correlation_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Three worked Pearson-correlation examples from calculation to interpretation',
  $mat_deep_v2_pearson_correlation_600$
## Example 1: manual computation

Consider

| $x$ | $y$ |
|---:|---:|
| 1 | 2 |
| 2 | 3 |
| 3 | 5 |
| 4 | 4 |
| 5 | 7 |

The means are

$$
\bar x=3,\qquad \bar y=4.2.
$$

Compute centered cross-products and sums of squares:

$$
S_{xy}=\sum(x_i-\bar x)(y_i-\bar y)=11,
$$

$$
S_{xx}=10,
\qquad
S_{yy}=14.8.
$$

Therefore

$$
r=
\frac{11}{\sqrt{10(14.8)}}
\approx0.904.
$$

This is a strong positive **linear** association in the sample. It does not establish a causal effect.

The simple-regression slope is

$$
\hat\beta_1
=
\frac{S_{xy}}{S_{xx}}
=
1.1.
$$

If $s_y/s_x\approx1.216$, then indeed

$$
r\frac{s_y}{s_x}
\approx0.904(1.216)
\approx1.10.
$$

## Example 2: rescaling

Suppose height is recorded in metres rather than centimetres. Replacing $X$ by $X/100$ does not change $r$. However, the regression slope multiplies by $100$ because the predictor unit is now one metre rather than one centimetre.

## Example 3: apparently small $r$ with strong structure

Let $Y=X^2+\varepsilon$ for symmetric $X$. A scatterplot shows a clear U-shaped relation, but Pearson correlation can be near zero. The correct response is not “no relationship”; it is “little linear association.” A nonlinear regression, spline or dependence measure would better describe the pattern.
  $mat_deep_v2_pearson_correlation_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: correlation, confidence interval, outlier sensitivity and nonlinear failure',
  $mat_deep_v2_pearson_correlation_700$
The goal is not merely to call `cor()` or `pearsonr()`, but to verify the statistic, visualize assumptions and perform sensitivity analysis.

## R

```r
set.seed(706)

n <- 120
x <- rnorm(n)
y <- 0.8*x + rnorm(n, sd = 0.55)

# Scatterplot first
plot(x, y, pch = 19, col = rgb(0,0,0,0.45))
abline(lm(y ~ x), lwd = 2)

# Pearson correlation and test
cor(x, y)
cor.test(x, y, method = "pearson")

# Manual verification
r_manual <- sum((x-mean(x))*(y-mean(y))) /
  sqrt(sum((x-mean(x))^2) * sum((y-mean(y))^2))

r_manual

# Add one leverage point
x2 <- c(x, 6)
y2 <- c(y, -5)

cor(x2, y2)
```

Compare the original correlation with the contaminated version. A single extreme point can materially alter the statistic.

Now construct nonlinear dependence:

```r
x3 <- runif(300, -3, 3)
y3 <- x3^2 + rnorm(300, sd = 0.5)

cor(x3, y3)
plot(x3, y3, pch = 19, col = rgb(0,0,0,0.4))
```

## Python

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import pearsonr

rng = np.random.default_rng(706)

n = 120
x = rng.normal(size=n)
y = 0.8*x + rng.normal(scale=0.55, size=n)

r, p = pearsonr(x, y)
print(r, p)

# Manual verification
r_manual = np.sum((x-x.mean())*(y-y.mean())) / np.sqrt(
    np.sum((x-x.mean())**2) *
    np.sum((y-y.mean())**2)
)
print(r_manual)

# Leverage sensitivity
x2 = np.r_[x, 6]
y2 = np.r_[y, -5]
print(pearsonr(x2, y2))

# Nonlinear relation
x3 = rng.uniform(-3, 3, 300)
y3 = x3**2 + rng.normal(scale=0.5, size=300)

print(pearsonr(x3, y3))

plt.scatter(x3, y3, alpha=.5)
plt.show()
```

### Interpretation checklist

For every reported correlation, state:

1. the variables and units;
2. whether the relationship appears approximately linear;
3. the sample size;
4. the estimate and uncertainty;
5. whether influential observations are present;
6. why causal language is or is not justified.
  $mat_deep_v2_pearson_correlation_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with complete solutions: Pearson correlation',
  $mat_deep_v2_pearson_correlation_800$
## Problem 1 — proof

Show that if $Y=aX+b$ almost surely with $a\neq0$, then $|\rho_{XY}|=1$.

### Solution

Because

$$
Y-EY=a(X-EX),
$$

we have

$$
\operatorname{Cov}(X,Y)
=
a\operatorname{Var}(X),
$$

and

$$
\operatorname{SD}(Y)=|a|\operatorname{SD}(X).
$$

Therefore

$$
\rho
=
\frac{a\operatorname{Var}(X)}
{|a|\operatorname{Var}(X)}
=
\operatorname{sign}(a).
$$

Hence $|\rho|=1$.

## Problem 2 — transformation

If $r(X,Y)=0.6$, find $r(2X+5,-3Y+7)$.

### Solution

Positive scaling of $X$ preserves sign; negative scaling of $Y$ reverses sign. Translation has no effect. Thus

$$
r(2X+5,-3Y+7)=-0.6.
$$

## Problem 3 — nonlinear counterexample

Let $X\sim N(0,1)$ and $Y=X^2$. Compute $\operatorname{Cov}(X,Y)$.

### Solution

$$
\operatorname{Cov}(X,X^2)
=
E(X^3)-E(X)E(X^2)=0-0(1)=0.
$$

Yet $Y$ is a deterministic function of $X$. Zero correlation therefore does not imply independence.

## Problem 4 — regression link

A dataset has $r=0.4$, $s_X=2$ and $s_Y=10$. Find the simple-regression slope of $Y$ on $X$.

### Solution

$$
\hat\beta_1
=
r\frac{s_Y}{s_X}
=
0.4\frac{10}{2}
=
2.
$$

The slope is two $Y$ units per one $X$ unit.

## Problem 5 — critical interpretation

A study finds $r=0.82$ between tutoring hours and exam marks. List at least four reasons this does not establish a causal tutoring effect.

### Solution

Possible reasons include confounding by prior attainment or motivation, reverse causation in study behaviour, selection into tutoring, measurement error, common time trends, and unmeasured socioeconomic factors. Correlation summarizes association in the observed data; causal interpretation requires a design or assumptions that identify an intervention effect.
  $mat_deep_v2_pearson_correlation_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Correlation matrices, partial correlation and multivariate geometry',
  $mat_deep_v2_pearson_correlation_900$
## Correlation matrices are constrained objects

For a random vector

$$
Z=(Z_1,\ldots,Z_p)^\top
$$

of standardized variables, the correlation matrix is

$$
R=E(ZZ^\top).
$$

For any vector $a$,

$$
a^\top Ra
=
E[(a^\top Z)^2]\ge0.
$$

Therefore every valid correlation matrix must be positive semidefinite. This has an important practical consequence: one cannot freely choose all pairwise correlations independently. A proposed set of pairwise values may be algebraically impossible because the resulting matrix has a negative eigenvalue.

In three variables, for example, the determinant condition

$$
1+2\rho_{12}\rho_{13}\rho_{23}
-\rho_{12}^2-\rho_{13}^2-\rho_{23}^2
\ge0
$$

must hold.

## Eigenvalue interpretation

The eigenvalues of $R$ describe variance along orthogonal standardized directions. This is the basis of principal components analysis. If one eigenvalue is very small, some linear combination of variables has little variability, which is closely related to multicollinearity in regression.

## Partial correlation

Suppose we want the linear association between $X$ and $Y$ after removing their linear relationships with $Z$.

Regress $X$ on $Z$ and obtain residual $R_X$; regress $Y$ on $Z$ and obtain residual $R_Y$. The partial correlation is

$$
\rho_{XY\cdot Z}
=
\operatorname{Corr}(R_X,R_Y).
$$

For three standardized variables,

$$
\rho_{XY\cdot Z}
=
\frac{
\rho_{XY}-\rho_{XZ}\rho_{YZ}
}{
\sqrt{(1-\rho_{XZ}^2)(1-\rho_{YZ}^2)}
}.
$$

This formula is the correlation analogue of the Frisch–Waugh–Lovell theorem.

## Precision matrices

For a multivariate normal vector with correlation matrix $R$, let

$$
\Omega=R^{-1}.
$$

Then the partial correlation between variables $i$ and $j$ given all remaining variables is

$$
\rho_{ij\cdot -ij}
=
-\frac{\Omega_{ij}}
{\sqrt{\Omega_{ii}\Omega_{jj}}}.
$$

This link between inverse covariance matrices and conditional dependence motivates Gaussian graphical models.

## Critical interpretation

Partial correlation is not automatically a causal effect. Conditioning can remove confounding, but it can also condition on mediators, colliders or consequences of selection. The algebra answers a conditional linear-association question; causal meaning comes from design and assumptions.
  $mat_deep_v2_pearson_correlation_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Attenuation, range restriction and measurement reliability',
  $mat_deep_v2_pearson_correlation_1000$
Observed correlation is often smaller than the underlying association because variables are measured imperfectly.

Suppose

$$
X=X^*+U,
\qquad
Y=Y^*+V,
$$

with classical measurement errors independent of the true variables and of one another. Let reliabilities be

$$
\lambda_X
=
\frac{\operatorname{Var}(X^*)}{\operatorname{Var}(X)}
$$

and

$$
\lambda_Y
=
\frac{\operatorname{Var}(Y^*)}{\operatorname{Var}(Y)}.
$$

Under classical assumptions,

$$
\rho_{XY}
=
\rho_{X^*Y^*}\sqrt{\lambda_X\lambda_Y}.
$$

Thus measurement error attenuates correlation toward zero.

This formula explains why low reliability can create apparently weak relationships even when latent variables are strongly associated.

### Correction for attenuation

If reliabilities are known,

$$
\rho_{X^*Y^*}
\approx
\frac{\rho_{XY}}
{\sqrt{\lambda_X\lambda_Y}}.
$$

But this correction is only as credible as the measurement-error assumptions and reliability estimates. It can yield impossible values above one if the model or inputs are inconsistent.

### Range restriction

Suppose a university studies correlation between entrance scores and later performance only among admitted students. Admission truncates the predictor range. Even if the population relationship is strong, the observed correlation in the selected group can be substantially smaller.

Selection can also induce new dependence. Conditioning on admission, employment, hospitalization or other selection variables can change the correlation structure, so comparing correlations across selected populations requires care.

### Heterogeneous subgroups

If two subpopulations have different means, slopes or covariance structures, pooled correlation can differ radically from within-group correlations. A pooled value is therefore not necessarily a meaningful summary of all subgroups.

A mature analysis reports the sampling frame, reliability of measurement, range restriction and subgroup structure, not only a coefficient.
  $mat_deep_v2_pearson_correlation_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_pearson_correlation_1100$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_pearson_correlation_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_pearson_correlation_1200$
## Advanced problem set

### 1. Correlation matrix feasibility

Can the matrix

$$
R=
\begin{pmatrix}
1&0.9&0.9\\
0.9&1&-0.9\\
0.9&-0.9&1
\end{pmatrix}
$$

be a valid correlation matrix?

**Solution.** A valid correlation matrix must be positive semidefinite. Its determinant is

$$
1+2(0.9)(0.9)(-0.9)-0.9^2-0.9^2-(-0.9)^2,
$$

which is negative. Therefore at least one eigenvalue is negative and the proposed set of pairwise correlations is impossible.

### 2. Partial correlation

Suppose

$$
\rho_{XY}=0.6,\quad
\rho_{XZ}=0.5,\quad
\rho_{YZ}=0.4.
$$

Compute $\rho_{XY\cdot Z}$.

**Solution.**

$$
\rho_{XY\cdot Z}
=
\frac{0.6-(0.5)(0.4)}
{\sqrt{(1-0.25)(1-0.16)}}
=
\frac{0.4}{\sqrt{0.63}}
\approx0.504.
$$

The conditional linear association is weaker than the marginal association.

### 3. Attenuation

Observed correlation is 0.48 and reliabilities are 0.64 and 0.81. Estimate the disattenuated correlation.

**Solution.**

$$
\frac{0.48}{\sqrt{0.64(0.81)}}
=
\frac{0.48}{0.72}
=
0.667.
$$

The calculation is only meaningful if the classical-error assumptions and reliability estimates are credible.

### 4. Fisher interval

Given $r=0.5$ and $n=50$, compute the approximate Fisher-z standard error.

**Solution.**

$$
SE_z=\frac1{\sqrt{47}}\approx0.146.
$$

Transform $r$ using $\operatorname{atanh}(0.5)$, form the normal interval, then transform endpoints back with $\tanh$.

### 5. Interpretation

Why can a very high correlation coexist with poor agreement?

**Solution.** Correlation is unchanged by adding a large constant or multiplying one measurement by a positive constant. Two devices can track ordering nearly perfectly while one is systematically biased relative to the other.
  $mat_deep_v2_pearson_correlation_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='pearson-correlation';


-- ===== spearman-correlation =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Spearman rank correlation: definition, midranks and monotone association',
  $mat_deep_v2_spearman_correlation_100$
Spearman's rank correlation is Pearson correlation applied to the ranks.

Given paired observations $(x_i,y_i)$, replace each variable by its rank vector $R_i,S_i$ and compute

$$
\rho_s
=
\operatorname{Corr}(R,S).
$$

When there are no ties, the familiar shortcut is

$$
\rho_s
=
1-\frac{6\sum_i d_i^2}{n(n^2-1)},
\qquad
d_i=R_i-S_i.
$$

The shortcut is a derived special case; the rank-correlation definition is fundamental and remains valid when ties are handled with midranks.

### What it measures

Spearman correlation measures the degree to which one variable is a **monotone** function of the other. A strictly increasing but curved relationship can have $\rho_s$ close to one even when Pearson correlation is materially smaller.

![Monotone association](/academic/correlation-regression/spearman-monotone.svg)

A monotone relationship need not be linear. This is why rank correlation is useful for ordinal variables, nonlinear monotone relationships and situations where raw distances are not scientifically meaningful.
  $mat_deep_v2_spearman_correlation_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Proof of invariance to strictly monotone transformations',
  $mat_deep_v2_spearman_correlation_200$
Let $g$ be strictly increasing. For any two observations,

$$
x_i<x_j
\iff
g(x_i)<g(x_j).
$$

Thus the rank ordering is unchanged:

$$
R(g(X_i))=R(X_i).
$$

Therefore Spearman correlation is invariant to strictly increasing transformations.

If $g$ is strictly decreasing, every rank is reversed. With $n$ observations,

$$
R(g(X_i))=n+1-R(X_i).
$$

Correlation with an affine transformation of ranks having negative slope changes sign. Hence a strictly decreasing transformation reverses the sign of $\rho_s$.

This property is much stronger than Pearson's invariance to affine transformations. It shows that Spearman correlation depends only on order information, not on the metric spacing between observations.
  $mat_deep_v2_spearman_correlation_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'No-ties formula and tie handling',
  $mat_deep_v2_spearman_correlation_300$
When ranks are $1,\ldots,n$ without ties, both rank variables have mean

$$
\bar R=\bar S=\frac{n+1}{2}
$$

and the same sum of squared deviations

$$
\sum_i(R_i-\bar R)^2
=
\frac{n(n^2-1)}{12}.
$$

Starting from Pearson correlation of ranks and expanding

$$
d_i^2=(R_i-S_i)^2,
$$

one obtains

$$
\sum_i d_i^2
=
2\sum_i(R_i-\bar R)^2
-
2\sum_i(R_i-\bar R)(S_i-\bar S).
$$

Rearranging yields

$$
\rho_s
=
1-\frac{6\sum_i d_i^2}{n(n^2-1)}.
$$

### Ties

When ties occur, identical values receive average ranks. The simple $d_i^2$ shortcut no longer has its exact no-tie form. Compute Pearson correlation of the midrank vectors directly.

Ties also alter the null variance used in asymptotic testing. Software accounts for this; hand calculations must not silently use no-tie formulas.
  $mat_deep_v2_spearman_correlation_300$,
  300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'What Spearman correlation still cannot detect',
  $mat_deep_v2_spearman_correlation_400$
Rank correlation is not a universal dependence measure.

### U-shaped relation

If

$$
Y=X^2
$$

with $X$ symmetric around zero, the relation decreases on the negative half of the $X$ range and increases on the positive half. The two monotone directions can cancel. Spearman correlation may therefore be near zero despite strong deterministic dependence.

### Mixtures

Suppose half the sample follows a strong increasing relationship and half a strong decreasing relationship. The pooled rank correlation can be small even though subgroup structure is pronounced.

### Many ties

With an ordinal variable having only three categories, there are many tied ranks. Spearman remains computable, but its attainable values and null distribution are constrained by the discrete support.

The lesson is methodological: choose a dependence summary because it targets the scientific structure of interest, not because it is labelled “nonparametric.”
  $mat_deep_v2_spearman_correlation_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Copula interpretation, inference and efficiency',
  $mat_deep_v2_spearman_correlation_500$
For continuous variables, define probability transforms

$$
U=F_X(X),\qquad V=F_Y(Y).
$$

Then $U$ and $V$ are uniform on $(0,1)$, and the dependence between them is described by the copula.

Spearman's population rho can be written

$$
\rho_s
=
12E(UV)-3.
$$

Equivalently, it depends only on the copula, not on the marginal measurement scales. This formalizes the invariance to monotone transformations.

### Inference

Under independence, permutation of one variable's ranks relative to the other provides an exact finite-sample reference distribution when there are no complications from the sampling design.

For larger samples, asymptotic approximations are commonly used. Ties require variance corrections.

### Efficiency

Compared with Pearson correlation under a perfectly bivariate-normal model, rank procedures can sacrifice some efficiency because they discard metric spacing. Under heavy tails or contamination, they may be more stable. Robustness is therefore not free; it exchanges some model-specific efficiency for reduced sensitivity to magnitude extremes.
  $mat_deep_v2_spearman_correlation_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Worked Spearman example with ties and method comparison',
  $mat_deep_v2_spearman_correlation_600$
Suppose five students have study-time ranks and satisfaction scores

| Student | Study time | Satisfaction |
|---|---:|---:|
| A | 1 | 2 |
| B | 2 | 4 |
| C | 3 | 4 |
| D | 4 | 7 |
| E | 5 | 9 |

The satisfaction value $4$ is tied for positions 2 and 3, so each receives midrank $2.5$.

Thus

$$
R_X=(1,2,3,4,5)
$$

and

$$
R_Y=(1,2.5,2.5,4,5).
$$

Compute Pearson correlation of these rank vectors. Because the ordering is nearly perfect, $\rho_s$ is close to one.

Now imagine replacing satisfaction by its logarithm. Since logarithm is strictly increasing on positive values, the ranks are unchanged and therefore Spearman correlation is exactly unchanged.

Pearson correlation need not be unchanged because logarithm is nonlinear.

This example illustrates the core distinction: Pearson depends on linear geometry of the observed measurement scale; Spearman depends on relative ordering.
  $mat_deep_v2_spearman_correlation_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: Pearson versus Spearman under linear, monotone and U-shaped relations',
  $mat_deep_v2_spearman_correlation_700$
## R

```r
set.seed(42)

n <- 250

# Linear
x1 <- rnorm(n)
y1 <- 0.8*x1 + rnorm(n, sd=.6)

c(
  pearson = cor(x1,y1,method="pearson"),
  spearman = cor(x1,y1,method="spearman")
)

# Monotone nonlinear
x2 <- runif(n,-2.5,2.5)
y2 <- exp(.7*x2) + rnorm(n,sd=.2)

c(
  pearson = cor(x2,y2,method="pearson"),
  spearman = cor(x2,y2,method="spearman")
)

# U-shaped
x3 <- runif(n,-3,3)
y3 <- x3^2 + rnorm(n,sd=.4)

c(
  pearson = cor(x3,y3,method="pearson"),
  spearman = cor(x3,y3,method="spearman")
)

cor.test(x2,y2,method="spearman",exact=FALSE)
```

## Python

```python
import numpy as np
from scipy.stats import pearsonr, spearmanr

rng=np.random.default_rng(42)
n=250

x1=rng.normal(size=n)
y1=.8*x1+rng.normal(scale=.6,size=n)

print(pearsonr(x1,y1))
print(spearmanr(x1,y1))

x2=rng.uniform(-2.5,2.5,n)
y2=np.exp(.7*x2)+rng.normal(scale=.2,size=n)

print(pearsonr(x2,y2))
print(spearmanr(x2,y2))

x3=rng.uniform(-3,3,n)
y3=x3**2+rng.normal(scale=.4,size=n)

print(pearsonr(x3,y3))
print(spearmanr(x3,y3))
```

The U-shaped example is especially important: both common correlation coefficients can be near zero even though the variables are strongly dependent. Always inspect the joint distribution.
  $mat_deep_v2_spearman_correlation_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with solutions: Spearman correlation',
  $mat_deep_v2_spearman_correlation_800$
## Problem 1

Explain why taking logarithms of both positive variables leaves Spearman correlation unchanged.

### Solution

Logarithm is strictly increasing, so it preserves all pairwise order relations. The rank vectors are unchanged; Pearson correlation of those ranks is therefore unchanged.

## Problem 2

Why is the shortcut

$$
1-\frac{6\sum d_i^2}{n(n^2-1)}
$$

unsafe with ties?

### Solution

Its derivation assumes both rank vectors are permutations of $1,\ldots,n$ with the standard no-tie sum of squares. Ties replace ranks by midranks and alter that algebra. Compute Pearson correlation of the rank vectors instead.

## Problem 3

Construct a strong deterministic relationship with Spearman correlation near zero.

### Solution

Take $Y=X^2$ with $X$ symmetric around zero. The relation is decreasing for negative $X$ and increasing for positive $X$, so global monotone association cancels.

## Problem 4

A researcher says “Spearman is better because the data are not normal.” Critique the statement.

### Solution

Normality of the raw variables is not the criterion. The choice depends on the association structure, scale, robustness needs and inferential assumptions. Pearson can be meaningful for non-normal variables if linear covariance is the target; Spearman can be inappropriate for strongly non-monotone dependence.
  $mat_deep_v2_spearman_correlation_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Exact null reasoning, permutation inference and tie structure',
  $mat_deep_v2_spearman_correlation_900$
## Exchangeability under the null

Under a null hypothesis that the paired variables are independent, and when the pairs are iid, the ranks of one variable may be permuted relative to the other without changing the null distribution.

For small $n$, an exact test can enumerate all

$$
n!
$$

permutations of one rank vector and recompute Spearman's statistic.

The exact two-sided p-value depends on the convention used to define “as extreme” in a discrete distribution. Software may differ slightly because of exact-versus-asymptotic choice, tie handling and continuity conventions.

## Monte Carlo permutation

When $n!$ is too large, sample $B$ random permutations. A valid Monte Carlo p-value commonly uses

$$
\hat p
=
\frac{1+\#\{|T_b|\ge|T_{obs}|\}}
{B+1}.
$$

The $+1$ construction avoids zero p-values and yields proper finite-simulation calibration when the observed arrangement is treated symmetrically with sampled permutations.

## Ties change the reference distribution

With ties, the space of possible rank configurations is restricted. Midranks preserve the coefficient definition, but exact null enumeration must respect the observed tie pattern.

This matters especially for ordinal variables with only a few categories. In that setting, treating the coefficient as though ranks were continuously distributed can give misleading standard errors.

## Confidence intervals

There is no single universally preferred exact confidence interval for population Spearman correlation across all settings. Bootstrap methods are common, but the resampling unit must reflect the sampling design. Clustered observations require cluster-level resampling rather than naive row bootstrap.

## Research perspective

The statistic is simple; its inferential validity is design-dependent. Exchangeability assumptions, dependence between observations and ties can matter more than whether the raw variables “look normal.”
  $mat_deep_v2_spearman_correlation_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Extended rank analysis: ties, monotone transformation and disagreement with Pearson',
  $mat_deep_v2_spearman_correlation_1000$
Consider the data

| Person | $X$ | $Y$ |
|---|---:|---:|
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 3 | 4 |
| 4 | 4 | 8 |
| 5 | 5 | 16 |
| 6 | 6 | 32 |

The relation is exponential and perfectly increasing.

The rank vectors are identical:

$$
R_X=R_Y=(1,2,3,4,5,6).
$$

Therefore

$$
\rho_s=1.
$$

Pearson correlation is less than one because the points do not lie exactly on an affine line.

Now replace $Y$ by

$$
Y^*=\log_2Y.
$$

The transformed values are

$$
0,1,2,3,4,5,
$$

which lie exactly on a straight line with $X$. Pearson correlation becomes one. Spearman remains one because ranks never changed.

### Add ties

Replace the final values by

$$
1,2,4,8,8,8.
$$

The final three observations share the same rank. Their midrank is

$$
(4+5+6)/3=5.
$$

So

$$
R_Y=(1,2,3,5,5,5).
$$

Compute Pearson correlation of $R_X$ and $R_Y$ for the tied Spearman coefficient.

The coefficient remains strongly positive but below one because ordering information among the final observations has been lost.

### Interpretation

This example shows three distinct roles of the measurement scale:

1. Pearson depends on distances and linearity on the chosen scale.
2. Spearman depends only on ordering.
3. Ties reduce available ordering information.

Choosing between the statistics is therefore an estimand decision, not simply a reaction to a normality test.
  $mat_deep_v2_spearman_correlation_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_spearman_correlation_1100$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_spearman_correlation_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_spearman_correlation_1200$
## Why rank correlation exists

Pearson correlation uses the actual distances between observations. Spearman correlation deliberately throws those distances away and retains only order. That is not a weaker version of Pearson; it is a different estimand.

Suppose income is measured in pounds and wellbeing is recorded on a 1–10 ordinal scale. The numerical gap between wellbeing 8 and 9 need not represent the same psychological change as the gap between 3 and 4. Ranking asks a more modest question: do individuals with larger values of one variable tend to occupy larger positions on the other?

## Population formulation

For continuous random variables define

$$
U=F_X(X),\qquad V=F_Y(Y).
$$

Then $U,V$ are uniform on $(0,1)$ and population Spearman correlation is

$$
\rho_S=12E(UV)-3.
$$

This shows that Spearman correlation depends on the copula, the dependence structure after marginal scales have been removed.

If $X$ and $Y$ are independent, then

$$
E(UV)=E(U)E(V)=\frac14
$$

and $\rho_S=0$.

The converse is not generally true. As with Pearson correlation, zero Spearman correlation does not imply independence.

## Sample statistic

Given data, replace each observation by its rank. With no ties the rank vectors are permutations of $1,\dots,n$. Pearson correlation of those ranks gives the coefficient.

The shortcut based on squared rank differences is derived from the fixed mean and variance of the no-tie rank sequence. It should not be memorized as the definition.

## Ties and discrete variables

Ties are not a small technical nuisance in ordinal data. If a variable has only four categories, much of the order information is intrinsically tied. Midranks are standard, but the attainable statistic and null distribution differ from the continuous case.

For heavily discrete variables, report the scale and tie prevalence. A rank coefficient may still be useful, but claims such as “strong monotone dependence” should reflect the limited resolution.

## Inference by permutation

Under iid sampling and independence, the pairing between the two rank vectors is arbitrary under the null. Permuting one vector therefore creates a valid reference distribution.

Exact enumeration is conceptually simple:

1. hold one rank vector fixed;
2. enumerate every permutation of the other;
3. compute $\rho_S$ for each;
4. locate the observed statistic in that distribution.

For moderate $n$, Monte Carlo permutations approximate this distribution.

## Comparison with Pearson

If the true relation is exactly linear with light-tailed bivariate-normal data, Pearson is tailored to that geometry and is efficient.

If the relation is monotone but curved, Spearman can better represent the scientific pattern.

If contamination produces extreme magnitudes but preserves ordering, Spearman is more stable because ranks cap the impact of distance extremes.

If the relation is U-shaped, neither coefficient is a good summary.

## Interpretation discipline

A value such as $\rho_S=0.75$ means that the ranked variables have strong positive linear association. Equivalently, high positions on one variable tend to coincide with high positions on the other.

It does not mean that a one-unit increase in $X$ causes a 0.75-unit increase in $Y$, nor that 75% of variability is explained.

## Reporting template

A strong report contains:

- the coefficient;
- uncertainty or p-value when inferential claims are made;
- a scatterplot or rank-aware visualization;
- treatment of ties;
- rationale for choosing a monotone association measure;
- a warning if subgroup structure or non-monotone patterns are present.
  $mat_deep_v2_spearman_correlation_1200$,
  1200,
  'draft',
  'masters',
  5,
  3,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_spearman_correlation_1300$
## Advanced problem set

### 1. Midranks

Values $2,2,5,9,9,9$ have what ranks?

**Solution.** The two 2s occupy ranks 1 and 2, so each gets 1.5. The 5 gets 3. The three 9s occupy ranks 4,5,6, so each gets 5.

### 2. Strictly decreasing transform

If $\rho_S(X,Y)=0.7$, what is $\rho_S(-X,Y)$ when there are no complications from ties?

**Solution.** Multiplication by $-1$ reverses rank order, so the sign changes: $-0.7$.

### 3. U-shaped dependence

Why can $\rho_S$ be near zero for $Y=X^2$ with symmetric $X$?

**Solution.** Rank association is decreasing on the negative half of the range and increasing on the positive half. These monotone directions cancel globally.

### 4. Exact permutation test

What assumption justifies permuting $Y$ ranks relative to $X$ ranks under an independence null?

**Solution.** Under iid sampling and independence, the pairing is exchangeable under the null. Every permissible pairing has the same null probability.

### 5. Choosing Pearson versus Spearman

A biomarker relation is monotone but strongly curved and contains two magnitude outliers. Which coefficient better summarizes monotone association?

**Solution.** Spearman is usually better aligned with monotone ordering and less sensitive to raw magnitude extremes, though the scatterplot and scientific scale should still be reported.
  $mat_deep_v2_spearman_correlation_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='spearman-correlation';


-- ===== least-squares =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'The linear model, estimand and least-squares objective',
  $mat_deep_v2_least_squares_100$
## Scalar form

For observation $i$,

$$
Y_i=\beta_0+\beta_1X_{i1}+\cdots+\beta_pX_{ip}+\varepsilon_i.
$$

The coefficients describe a linear conditional-mean specification when

$$
E(\varepsilon_i\mid X_i)=0.
$$

Linearity is in the unknown coefficients. Predictors may include transformations such as $X^2$, $\log X$ or spline bases while the model remains linear in $\beta$.

## Matrix form

Collect outcomes into $Y\in\mathbb R^n$, predictors into design matrix $X\in\mathbb R^{n\times k}$ and coefficients into $\beta\in\mathbb R^k$:

$$
Y=X\beta+\varepsilon.
$$

Ordinary least squares chooses $b$ to minimize

$$
Q(b)
=
(Y-Xb)^\top(Y-Xb)
=
\sum_{i=1}^n(Y_i-X_i^\top b)^2.
$$

This optimization definition is deterministic. Sampling assumptions enter later when we ask what $\hat\beta$ estimates, whether it is unbiased, how variable it is and how inference should be calibrated.

## Distinguish four objects

- $\beta$: target coefficient vector in the model or best linear projection.
- $\hat\beta$: estimated coefficient vector from observed data.
- $\varepsilon$: unobserved population errors.
- $e=Y-X\hat\beta$: fitted residuals.

Conflating these objects is the source of many regression mistakes.
  $mat_deep_v2_least_squares_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Derivation of the normal equations and matrix OLS estimator',
  $mat_deep_v2_least_squares_200$
Expand the criterion:

$$
Q(b)
=
Y^\top Y
-
2b^\top X^\top Y
+
b^\top X^\top Xb.
$$

Differentiate with respect to $b$:

$$
\nabla_bQ(b)
=
-2X^\top Y+2X^\top Xb.
$$

At an interior minimum,

$$
X^\top X\hat\beta=X^\top Y.
$$

These are the **normal equations**.

If $X$ has full column rank $k$, then $X^\top X$ is positive definite and invertible. Hence

$$
\hat\beta
=
(X^\top X)^{-1}X^\top Y.
$$

### Why this is a minimum

The Hessian is

$$
\nabla^2Q(b)=2X^\top X.
$$

Under full column rank, for every nonzero vector $a$,

$$
a^\top X^\top Xa
=
\|Xa\|^2>0.
$$

Thus the Hessian is positive definite and the stationary point is the unique global minimizer.

### Rank-deficient case

If columns of $X$ are linearly dependent, $X^\top X$ is singular. Fitted values can still be uniquely defined as projection onto $\mathcal C(X)$, but coefficient representations need not be unique. A generalized inverse or explicit constraint can choose one representative, but the underlying identifiability problem remains.
  $mat_deep_v2_least_squares_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Projection geometry, hat matrix and residual orthogonality',
  $mat_deep_v2_least_squares_300$
The normal equations imply

$$
X^\top(Y-X\hat\beta)=0.
$$

Because

$$
e=Y-\hat Y,
\qquad
\hat Y=X\hat\beta,
$$

we have

$$
X^\top e=0.
$$

Thus the residual vector is orthogonal to every column of $X$.

Define the hat matrix

$$
H=X(X^\top X)^{-1}X^\top.
$$

Then

$$
\hat Y=HY,
\qquad
e=(I-H)Y.
$$

### Symmetry

$$
H^\top
=
[X(X^\top X)^{-1}X^\top]^\top
=
X(X^\top X)^{-1}X^\top
=
H.
$$

### Idempotence

$$
H^2
=
X(X^\top X)^{-1}X^\top X(X^\top X)^{-1}X^\top
=
H.
$$

A symmetric idempotent matrix is an orthogonal projection matrix.

![Projection geometry](/academic/correlation-regression/ols-projection.svg)

Hence OLS decomposes $Y$ into two perpendicular components:

$$
Y=\hat Y+e,
$$

with $\hat Y\in\mathcal C(X)$ and $e\perp\mathcal C(X)$.

This geometry is not merely elegant. It drives the sum-of-squares decomposition, leverage, degrees of freedom and the distribution theory of quadratic forms.
  $mat_deep_v2_least_squares_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Simple-regression formulas and sum-of-squares decomposition',
  $mat_deep_v2_least_squares_400$
For

$$
Y_i=b_0+b_1x_i+e_i,
$$

the two normal equations are

$$
\sum e_i=0,
\qquad
\sum x_ie_i=0.
$$

Solving yields

$$
\hat\beta_1
=
\frac{\sum(x_i-\bar x)(y_i-\bar y)}
{\sum(x_i-\bar x)^2}
=
\frac{S_{xy}}{S_{xx}},
$$

and

$$
\hat\beta_0
=
\bar y-\hat\beta_1\bar x.
$$

### Sum-of-squares identity

With an intercept,

$$
Y_i-\bar Y
=
(\hat Y_i-\bar Y)+e_i.
$$

Squaring and summing,

$$
SST=SSR+SSE
$$

because the cross-product vanishes by residual orthogonality.

Therefore

$$
R^2
=
\frac{SSR}{SST}
=
1-\frac{SSE}{SST}.
$$

$R^2$ is a geometric fit measure, not evidence of causality or correct specification.
  $mat_deep_v2_least_squares_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'assumption',
  'What each linear-model assumption actually buys you',
  $mat_deep_v2_least_squares_500$
Regression assumptions are often taught as one undifferentiated checklist. That obscures their logical roles.

### Full column rank

Required for unique coefficient identification in the chosen parameterisation.

### Zero conditional mean

$$
E(\varepsilon\mid X)=0.
$$

This is the key condition for conditional unbiasedness of OLS for the specified coefficient vector. In observational work it is often the strongest and least automatically credible assumption because omitted common causes can violate it.

### Homoskedasticity

$$
\operatorname{Var}(\varepsilon\mid X)=\sigma^2I.
$$

This gives the classical covariance formula and Gauss–Markov efficiency among linear unbiased estimators. It is not required for OLS to be algebraically computable or, by itself, for coefficient unbiasedness.

### Normality

$$
\varepsilon\mid X\sim N(0,\sigma^2I).
$$

This yields exact finite-sample normal, t and F distributions. Large-sample inference can be available without normality.

### Independence / dependence structure

Independence is often sufficient, not universally necessary. Clustered or serially correlated data require covariance methods that reflect dependence.

### Correct mean specification

A linear predictor must adequately represent the conditional mean for the chosen interpretation. Residual diagnostics and substantive knowledge address this issue.

Different inferential statements therefore require different subsets of assumptions.
  $mat_deep_v2_least_squares_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'OLS as Gaussian MLE, best linear projection and generalized least squares',
  $mat_deep_v2_least_squares_600$
## Gaussian maximum likelihood

If

$$
Y\mid X\sim N(X\beta,\sigma^2I),
$$

the log-likelihood is

$$
\ell(\beta,\sigma^2)
=
-\frac n2\log(2\pi\sigma^2)
-
\frac{1}{2\sigma^2}(Y-X\beta)^\top(Y-X\beta).
$$

For fixed $\sigma^2$, maximizing likelihood in $\beta$ is exactly equivalent to minimizing SSE. Thus OLS and the Gaussian MLE for $\beta$ coincide.

## Best linear projection without a literally true linear model

Even if

$$
E(Y\mid X)
$$

is not exactly linear, one can define the population coefficient

$$
\beta^*
=
\arg\min_b E[(Y-X^\top b)^2].
$$

This is the **best linear projection**. OLS can estimate this projection under suitable sampling conditions. The estimand then becomes an approximation target rather than a structural truth.

## GLS

If

$$
\operatorname{Var}(\varepsilon\mid X)=\Omega
$$

is known up to parameters, generalized least squares minimizes

$$
(Y-Xb)^\top\Omega^{-1}(Y-Xb).
$$

Its solution is

$$
\hat\beta_{GLS}
=
(X^\top\Omega^{-1}X)^{-1}X^\top\Omega^{-1}Y.
$$

OLS is the special case $\Omega=\sigma^2I$.

## Ridge

Ridge minimizes

$$
\|Y-Xb\|^2+\lambda\|b\|^2.
$$

The solution

$$
(X^\top X+\lambda I)^{-1}X^\top Y
$$

trades bias for stability. This is a fundamentally different objective from unbiased classical inference.
  $mat_deep_v2_least_squares_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Full worked OLS example: manual calculation, fitted values, residuals and R-squared',
  $mat_deep_v2_least_squares_700$
Consider

| $x$ | $y$ |
|---:|---:|
| 1 | 2 |
| 2 | 3 |
| 3 | 5 |
| 4 | 4 |
| 5 | 7 |

We previously found

$$
\bar x=3,\quad \bar y=4.2,
$$

$$
S_{xy}=11,\quad S_{xx}=10.
$$

Therefore

$$
\hat\beta_1=1.1
$$

and

$$
\hat\beta_0
=
4.2-1.1(3)
=
0.9.
$$

The fitted line is

$$
\hat y=0.9+1.1x.
$$

Predictions are

$$
2.0,\ 3.1,\ 4.2,\ 5.3,\ 6.4.
$$

Residuals are

$$
0,\ -0.1,\ 0.8,\ -1.3,\ 0.6.
$$

Verify

$$
\sum e_i=0
$$

and

$$
\sum x_ie_i=0.
$$

The residual sum of squares is

$$
SSE
=
0^2+(-0.1)^2+0.8^2+(-1.3)^2+0.6^2
=
2.70.
$$

The total sum of squares is

$$
SST=14.8.
$$

Hence

$$
R^2
=
1-\frac{2.70}{14.8}
\approx0.818.
$$

About 81.8% of the sample variation around the sample mean is explained by the fitted linear projection. This is not the probability that the model is true and not a causal effect measure.
  $mat_deep_v2_least_squares_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: verify matrix OLS against software',
  $mat_deep_v2_least_squares_800$
## R

```r
dat <- data.frame(
  x = c(1,2,3,4,5),
  y = c(2,3,5,4,7)
)

X <- cbind(1, dat$x)
Y <- as.matrix(dat$y)

beta_manual <- solve(t(X) %*% X) %*% t(X) %*% Y
beta_manual

fit <- lm(y ~ x, data=dat)
coef(fit)

# Hat matrix
H <- X %*% solve(t(X)%*%X) %*% t(X)
fitted_manual <- H %*% Y
resid_manual <- (diag(nrow(X))-H) %*% Y

t(X) %*% resid_manual   # should be numerically zero
```

## Python

```python
import numpy as np
import statsmodels.api as sm

x=np.array([1,2,3,4,5],dtype=float)
y=np.array([2,3,5,4,7],dtype=float)

X=np.column_stack([np.ones(len(x)),x])

beta=np.linalg.inv(X.T@X)@X.T@y
print(beta)

fit=sm.OLS(y,X).fit()
print(fit.params)

H=X@np.linalg.inv(X.T@X)@X.T
resid=(np.eye(len(x))-H)@y

print(X.T@resid)
```

### Extension

Replace the design with two nearly collinear predictors and inspect the eigenvalues of $X^\top X$. The fitted values may remain stable while individual coefficients become unstable. This links OLS geometry directly to multicollinearity.
  $mat_deep_v2_least_squares_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'Three failure modes: omitted variables, extrapolation and rank deficiency',
  $mat_deep_v2_least_squares_900$
## 1. Omitted-variable bias

Suppose the true conditional mean is

$$
E(Y\mid X,Z)=\beta_0+\beta_1X+\beta_2Z
$$

but $Z$ is omitted and correlated with $X$. Then the simple-regression coefficient generally absorbs part of the $Z$ relationship. A clean fit does not rescue the causal interpretation.

## 2. Extrapolation

A perfectly fitted linear relation over ages 40–70 does not justify prediction at age 5. The algebra produces a number; the design provides no empirical support there.

## 3. Rank deficiency

If a model includes an intercept and all three dummy variables for a three-category factor, the dummy columns sum to the intercept. The coefficient vector is not uniquely identified. Software may silently drop a column or use a generalized inverse.

These failures have different causes:

- omitted-variable bias is an estimand/identification problem;
- extrapolation is a support problem;
- rank deficiency is an algebraic identification problem.

Treating all three as generic “assumption violations” hides their distinct remedies.
  $mat_deep_v2_least_squares_900$,
  900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery set with full solutions: ordinary least squares',
  $mat_deep_v2_least_squares_1000$
## Problem 1 — normal equations

Show that with an intercept, OLS residuals sum to zero.

### Solution

The intercept column of $X$ is the all-ones vector. From

$$
X^\top e=0,
$$

the component corresponding to the intercept is

$$
\mathbf 1^\top e=\sum_i e_i=0.
$$

## Problem 2 — projection

Prove that $H$ is idempotent.

### Solution

$$
H^2
=
X(X^\top X)^{-1}X^\top X(X^\top X)^{-1}X^\top
=
X(X^\top X)^{-1}X^\top
=
H.
$$

## Problem 3 — rank

Why does exact multicollinearity destroy unique coefficient identification?

### Solution

If $Xa=0$ for some nonzero $a$, then

$$
X(\beta+a)=X\beta.
$$

Different coefficient vectors therefore generate identical fitted values.

## Problem 4 — assumptions

Which assumption is central for unbiasedness of OLS conditional on $X$?

### Solution

$$
E(\varepsilon\mid X)=0.
$$

Homoskedasticity is not required for the expectation calculation.

## Problem 5 — maximum likelihood

Explain why Gaussian MLE and OLS give the same coefficient estimate.

### Solution

For fixed variance, the Gaussian log-likelihood differs from

$$
-\frac1{2\sigma^2}SSE(\beta)
$$

only by constants, so maximizing likelihood is equivalent to minimizing SSE.

## Problem 6 — interpretation

Can a regression with $R^2=0.95$ be badly misspecified?

### Solution

Yes. $R^2$ measures in-sample squared-error fit relative to an intercept-only baseline. It does not verify linearity, independence, causal identification, calibration outside the observed support or absence of influential observations.
  $mat_deep_v2_least_squares_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'QR decomposition, numerical linear algebra and stable least-squares computation',
  $mat_deep_v2_least_squares_1100$
The formula

$$
\hat\beta=(X^\top X)^{-1}X^\top Y
$$

is excellent for theoretical derivation but is not the preferred numerical algorithm.

Forming $X^\top X$ squares the condition number:

$$
\kappa(X^\top X)\approx\kappa(X)^2.
$$

This can magnify floating-point error in ill-conditioned problems.

## QR decomposition

If $X$ has full column rank, write

$$
X=QR,
$$

where columns of $Q$ are orthonormal and $R$ is upper triangular.

Then the least-squares problem

$$
\min_\beta\|Y-X\beta\|^2
$$

becomes

$$
\min_\beta\|Q^\top Y-R\beta\|^2
$$

plus an orthogonal residual component.

The solution satisfies

$$
R\hat\beta=Q^\top Y.
$$

Because $R$ is triangular, solve by back substitution rather than matrix inversion.

## Singular value decomposition

For rank-deficient or nearly rank-deficient problems,

$$
X=UDV^\top.
$$

The pseudoinverse is

$$
X^+=VD^+U^\top.
$$

This reveals precisely which parameter directions are weakly identified and underlies minimum-norm least-squares solutions.

## Why this belongs in statistical education

A statistician should know both the algebraic formula and the computational method. Large regression problems are numerical linear-algebra problems as well as statistical problems.

Software generally uses QR, Cholesky or SVD-type algorithms rather than explicitly computing $(X^\top X)^{-1}$.
  $mat_deep_v2_least_squares_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_least_squares_1200$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_least_squares_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Prediction, mean-response intervals and extrapolation',
  $mat_deep_v2_least_squares_1300$
Suppose a new covariate vector is $x_0$.

The fitted mean response is

$$
\hat\mu_0=x_0^\top\hat\beta.
$$

Under the classical homoskedastic model,

$$
\operatorname{Var}(\hat\mu_0\mid X)
=
\sigma^2x_0^\top(X^\top X)^{-1}x_0.
$$

Replacing $\sigma$ by $s$ gives a confidence interval for the **mean response** at $x_0$.

For a new individual outcome

$$
Y_0=x_0^\top\beta+\varepsilon_0,
$$

prediction variance includes irreducible noise:

$$
\operatorname{Var}(Y_0-\hat\mu_0\mid X)
=
\sigma^2\left[
1+x_0^\top(X^\top X)^{-1}x_0
\right].
$$

Therefore prediction intervals are wider than confidence intervals for the mean.

## Leverage and extrapolation

The quantity

$$
x_0^\top(X^\top X)^{-1}x_0
$$

grows for predictor configurations far from the design cloud.

A narrow residual standard deviation does not justify confident extrapolation. Functional-form error can dominate the formal interval outside the observed support.

## Prediction versus causal effect

Accurate prediction does not imply causal interpretation. A variable can be highly predictive because it is a proxy, consequence or collider without being a valid intervention target.

This distinction is central in modern statistical learning: prediction evaluates out-of-sample performance under a data distribution; causal estimation asks what would happen under intervention.
  $mat_deep_v2_least_squares_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Linear restrictions, nested models and the general F test',
  $mat_deep_v2_least_squares_1400$
Many regression questions can be written

$$
H_0:R\beta=r,
$$

where $R$ is a $q\times k$ restriction matrix.

Examples include:

- a single coefficient equals zero;
- several treatment indicators are jointly zero;
- two coefficients are equal;
- polynomial terms jointly vanish.

Under Gaussian homoskedastic errors, the general F statistic is

$$
F
=
\frac{
(R\hat\beta-r)^\top
[R(X^\top X)^{-1}R^\top]^{-1}
(R\hat\beta-r)/q
}{
s^2
}.
$$

An equivalent nested-model form is

$$
F
=
\frac{(SSE_R-SSE_F)/q}
{SSE_F/(n-k_F)}.
$$

The numerator measures loss of fit imposed by the restrictions; the denominator estimates noise variance.

This framework unifies:

- the simple t test, because $t^2=F$ for one restriction;
- ANOVA treatment tests;
- joint significance tests in multiple regression;
- polynomial and interaction tests.

Thinking in terms of linear restrictions is more general than memorizing separate formulas.
  $mat_deep_v2_least_squares_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_least_squares_1500$
## A unified view of least squares

Ordinary least squares is simultaneously an optimization problem, a geometric projection, a method-of-moments estimator, a Gaussian maximum-likelihood estimator under stronger assumptions, and a special case of estimating-equation theory.

The same formula appears in all these views, but the interpretation changes with assumptions.

### Optimization view

Choose

$$
\hat\beta
=
\arg\min_b \|Y-Xb\|^2.
$$

This requires no stochastic model. It defines the best approximation to the observed response vector within the column space of $X$.

### Geometric view

The fitted vector

$$
\hat Y=HY
$$

is the orthogonal projection of $Y$ onto $\mathcal C(X)$. Residuals occupy the orthogonal complement.

That gives

$$
Y=\hat Y+e,
\qquad
\hat Y^\top e=0.
$$

The Pythagorean identity yields the sum-of-squares decomposition when an intercept is present.

### Statistical view

Introduce

$$
Y=X\beta+\varepsilon.
$$

Now questions become probabilistic.

If

$$
E(\varepsilon\mid X)=0,
$$

the OLS estimator is conditionally unbiased.

If additionally

$$
\operatorname{Var}(\varepsilon\mid X)=\sigma^2I,
$$

its conditional variance is

$$
\sigma^2(X^\top X)^{-1}.
$$

If errors are Gaussian, exact t and F inference follows.

This hierarchy matters because real analyses frequently satisfy some assumptions more plausibly than others.

## The design matrix is the model

A formula such as

```text
y ~ x + z + x:z
```

is shorthand for columns in $X$.

Categorical coding, transformations, splines, interactions and polynomial terms are all encoded through design columns.

Understanding $X$ makes apparently different regression models algebraically unified.

### Categorical predictor

A three-level factor contributes indicator columns.

### Interaction

An $XZ$ interaction contributes a column formed by elementwise product of $X$ and $Z$.

### Polynomial

A quadratic regression includes columns $X$ and $X^2$.

The model is still linear in coefficients.

## Full rank and estimability

If $X$ lacks full rank, the data do not uniquely determine every coefficient.

This happens with redundant indicators, exact algebraic relationships or too many parameters.

The issue is not simply “large standard errors.” There are infinitely many coefficient vectors with the same fitted values.

A mature analysis asks which contrasts are estimable rather than merely relying on software to drop a column.

## Least squares under misspecification

A linear model need not be literally true for OLS to be useful.

Define the population best linear projection

$$
\beta^*
=
\arg\min_b E[(Y-X^\top b)^2].
$$

Then OLS can estimate $\beta^*$ under random sampling and moment conditions.

But $\beta^*$ depends on the distribution of predictors. If the conditional mean is nonlinear, two populations with different $X$ distributions can have different best linear slopes even if the underlying response function is identical.

## Prediction

For a new $x_0$, the fitted mean is

$$
x_0^\top\hat\beta.
$$

Uncertainty about the mean and uncertainty about a new observation are different.

A mean-response interval contains only coefficient-estimation uncertainty.

A prediction interval also contains new outcome noise.

## Numerical computation

The normal-equation formula is a theorem, not the best numerical algorithm.

QR decomposition avoids explicitly inverting $X^\top X$ and is numerically more stable.

SVD is especially useful near rank deficiency and reveals weak directions in parameter space.

## OLS and causal inference

Regression algebra alone never establishes causation.

For a coefficient to estimate a causal effect, the scientific estimand must be identified by design or assumptions. Confounders, mediators, colliders, measurement error and selection can all change what the coefficient means.

Thus the professional workflow is:

1. define the question;
2. define the estimand;
3. justify identification;
4. choose the regression specification;
5. fit and diagnose;
6. quantify uncertainty;
7. perform sensitivity analysis;
8. report effect magnitude and limitations.
  $mat_deep_v2_least_squares_1500$,
  1500,
  'draft',
  'masters',
  5,
  3,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_least_squares_1600$
## Advanced problem set

### 1. Convexity

Show that $Q(b)=\|Y-Xb\|^2$ is strictly convex if $X$ has full column rank.

**Solution.** The Hessian is $2X^\top X$. For nonzero $a$,

$$
a^\top X^\top Xa=\|Xa\|^2>0
$$

under full rank. Hence the Hessian is positive definite.

### 2. Orthogonality

Why is $e^\top\hat Y=0$?

**Solution.** $\hat Y=X\hat\beta$ lies in $\mathcal C(X)$ and the normal equations give $X^\top e=0$. Therefore

$$
e^\top\hat Y=e^\top X\hat\beta=0.
$$

### 3. Trace of H

Prove $\operatorname{tr}(H)=k$ for full-rank $X$ with $k$ columns.

**Solution.** An idempotent projection has eigenvalues only 0 or 1. Its rank is the number of eigenvalues equal to one. Trace equals the sum of eigenvalues, hence rank $k$.

### 4. Nested model

A reduced model has SSE 150, a full model has SSE 120, the full model estimates 8 coefficients from $n=100$, and the reduced model imposes 3 restrictions. Compute the F statistic.

**Solution.**

$$
F=
\frac{(150-120)/3}{120/(100-8)}
=
\frac{10}{1.3043}
\approx7.67.
$$

### 5. Prediction interval

Why is a prediction interval wider than a mean-response confidence interval at the same $x_0$?

**Solution.** Prediction includes both coefficient-estimation uncertainty and the irreducible new error variance $\sigma^2$.

### 6. Numerical linear algebra

Why is explicit inversion of $X^\top X$ discouraged computationally?

**Solution.** Forming $X^\top X$ squares the condition number and can amplify floating-point error. QR or SVD methods are more stable.
  $mat_deep_v2_least_squares_1600$,
  1600,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='least-squares';


-- ===== regression-intercept =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Intercept as a reference conditional mean',
  $mat_deep_v2_regression_intercept_100$
For

$$
E(Y\mid X=x)=\beta_0+\beta_1x,
$$

the intercept is

$$
\beta_0=E(Y\mid X=0).
$$

That algebraic statement is always the starting point. Whether it is scientifically meaningful depends on what $X=0$ means and whether zero lies inside the support of the data.

With multiple predictors,

$$
E(Y\mid X_1,\ldots,X_p)
=
\beta_0+\sum_{j=1}^p\beta_jX_j,
$$

the intercept is the fitted conditional mean when **every modeled predictor is zero** and categorical predictors are at their reference levels.

This may describe a real reference subject, an impossible combination, or an extrapolation. Interpretation must be tied to the coding.
  $mat_deep_v2_regression_intercept_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Deriving the intercept estimator and the mean-point property',
  $mat_deep_v2_regression_intercept_200$
In simple regression the first normal equation is

$$
\sum_i(y_i-b_0-b_1x_i)=0.
$$

Therefore

$$
n\bar y-nb_0-b_1n\bar x=0,
$$

so

$$
\hat\beta_0
=
\bar y-\hat\beta_1\bar x.
$$

Substitute $x=\bar x$ into the fitted line:

$$
\hat y(\bar x)
=
\hat\beta_0+\hat\beta_1\bar x
=
\bar y.
$$

Hence the fitted OLS line with an intercept passes through the point

$$
(\bar x,\bar y).
$$

This result follows from least-squares orthogonality, not from a special distributional assumption.
  $mat_deep_v2_regression_intercept_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Centering and reparameterisation for meaningful intercepts',
  $mat_deep_v2_regression_intercept_300$
Suppose age ranges from 40 to 80. An intercept at age zero is usually not substantively useful.

Define

$$
A_c=A-60.
$$

Then

$$
E(Y\mid A_c)
=
\alpha_0+\alpha_1A_c,
$$

where

$$
\alpha_0=E(Y\mid A=60).
$$

The slope is unchanged:

$$
\alpha_1=\beta_1.
$$

Only the reference point changes.

Centering is especially useful when interactions are present. In

$$
Y=\beta_0+\beta_1X+\beta_2Z+\beta_3XZ+\varepsilon,
$$

$\beta_1$ is the $X$ slope at $Z=0$. Centering $Z$ at a meaningful value changes that reference without changing fitted values.
  $mat_deep_v2_regression_intercept_300$,
  300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Regression through the origin: what changes mathematically',
  $mat_deep_v2_regression_intercept_400$
Imposing

$$
\beta_0=0
$$

is not a cosmetic choice. It changes the model space.

For through-origin simple regression,

$$
\hat\beta_1
=
\frac{\sum x_iy_i}{\sum x_i^2},
$$

not the centered covariance formula.

Residuals no longer generally satisfy

$$
\sum e_i=0,
$$

and the usual centered decomposition

$$
SST=SSR+SSE
$$

does not hold in the same form.

A through-origin model is justified only when scientific structure genuinely requires the mean response to be zero at zero predictor. Forcing it merely because the fitted intercept is “not significant” is not a valid modelling principle.
  $mat_deep_v2_regression_intercept_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Worked intercept interpretations under continuous and categorical coding',
  $mat_deep_v2_regression_intercept_500$
## Example 1 — centered age

Suppose

$$
E(Y\mid A)=120+0.8A.
$$

At $A=0$, the fitted mean is $120$. If observed ages are 50–80, this is extrapolative.

Let $A_c=A-65$. Then

$$
E(Y\mid A_c)
=
172+0.8A_c.
$$

Now the intercept $172$ is the fitted mean at age 65.

## Example 2 — categorical predictor

Let $D=1$ for treatment and $0$ for control:

$$
E(Y\mid D)
=
\beta_0+\beta_1D.
$$

Then

$$
\beta_0=E(Y\mid D=0)
$$

is the control-group mean, while

$$
\beta_0+\beta_1
$$

is the treatment-group mean.

The interpretation is determined by coding, not by the word “intercept.”
  $mat_deep_v2_regression_intercept_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with solutions: regression intercept',
  $mat_deep_v2_regression_intercept_600$
## Problem 1

Given $\bar x=10$, $\bar y=25$ and $\hat\beta_1=1.8$, find the intercept.

### Solution

$$
\hat\beta_0
=
25-1.8(10)
=
7.
$$

## Problem 2

Why does centering $X$ not change fitted values?

### Solution

Write $X_c=X-c$. Then

$$
\beta_0+\beta_1X
=
(\beta_0+\beta_1c)+\beta_1X_c.
$$

The parameterisation changes but the linear predictor does not.

## Problem 3

A researcher removes the intercept because its p-value is 0.42. Critique.

### Solution

A non-significant intercept test does not establish that the true intercept is exactly zero or that a through-origin restriction is scientifically correct. The restriction should be justified by the data-generating mechanism.
  $mat_deep_v2_regression_intercept_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_regression_intercept_700$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_regression_intercept_700$,
  700,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Intercepts under coding schemes, interactions and transformed predictors',
  $mat_deep_v2_regression_intercept_800$
The intercept changes under reparameterisation even when the fitted model is identical.

## Treatment coding

With a factor having levels A, B and C and A as reference,

$$
E(Y)=\beta_0+\beta_BI(B)+\beta_CI(C).
$$

Then $\beta_0$ is the fitted mean for A.

Under sum-to-zero contrasts, the intercept may instead represent a grand-mean-like quantity. Coefficients change, but fitted values do not.

## Interactions

Consider

$$
Y=\beta_0+\beta_1X+\beta_2Z+\beta_3XZ+\varepsilon.
$$

The intercept is the fitted mean at

$$
X=0,\quad Z=0.
$$

If either zero is arbitrary, centering is important for interpretation.

## Log-transformed predictor

For

$$
E(Y\mid X)=\beta_0+\beta_1\log X,
$$

the intercept corresponds to

$$
\log X=0
\iff
X=1.
$$

The reference is one, not zero on the original scale.

## Polynomial basis

With orthogonal polynomial coding, the intercept may correspond to a basis-specific average rather than a directly obvious raw-predictor value.

The general lesson is that intercept interpretation is always tied to the coordinate system in which the model is written.
  $mat_deep_v2_regression_intercept_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Extended centering example with interactions and categorical reference levels',
  $mat_deep_v2_regression_intercept_900$
Suppose systolic blood pressure is modelled as

$$
E(Y)
=
\beta_0+\beta_1A+\beta_2T+\beta_3AT,
$$

where $A$ is age in years and $T=1$ for treatment.

If age is uncentered, $\beta_0$ is the control-group mean at age zero and $\beta_2$ is the treatment-control difference at age zero. Neither may be clinically relevant.

Define

$$
A_c=A-60.
$$

Substitute $A=A_c+60$:

$$
E(Y)
=
\beta_0+\beta_1(A_c+60)+\beta_2T+\beta_3(A_c+60)T.
$$

Collect terms:

$$
E(Y)
=
(\beta_0+60\beta_1)
+
\beta_1A_c
+
(\beta_2+60\beta_3)T
+
\beta_3A_cT.
$$

The new intercept is the control-group mean at age 60.

The new treatment coefficient is the treatment-control contrast at age 60.

The interaction coefficient is unchanged.

This example shows that centering can transform otherwise meaningless lower-order coefficients into scientifically interpretable reference contrasts without changing the fitted surface.
  $mat_deep_v2_regression_intercept_900$,
  900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_regression_intercept_1000$
## The intercept is a coordinate-dependent parameter

Students often ask whether the intercept is “important.” A better question is: what reference configuration does it represent?

In a regression written

$$
E(Y\mid X)=\beta_0+\beta_1X,
$$

the intercept is the mean at $X=0$.

Change the coordinate system and the intercept changes.

If

$$
X_c=X-c,
$$

then the same fitted line can be written

$$
E(Y\mid X_c)
=
(\beta_0+\beta_1c)+\beta_1X_c.
$$

The slope is preserved, the intercept becomes the mean at $X=c$.

This makes the intercept a parameterization device as well as a scientific quantity.

## Why including an intercept is usually structurally important

With an intercept, OLS residuals sum to zero. The fitted mean equals the observed mean. The standard centered sum-of-squares decomposition holds.

Removing the intercept changes all of these properties.

A through-origin fit should therefore be treated as a restricted model with scientific content, not as a harmless simplification.

## Multiple regression

If age, treatment and sex are included, the intercept refers to age zero, the treatment reference arm and the sex reference category unless continuous variables are centered.

This can create impossible reference profiles.

Centering continuous covariates and choosing sensible categorical reference groups improves interpretation without changing fitted values.

## Interactions

Lower-order coefficients in an interaction model are reference-level effects.

If

$$
Y=\beta_0+\beta_1X+\beta_2Z+\beta_3XZ+\varepsilon,
$$

then:

- $\beta_0$ is the mean at $X=0,Z=0$;
- $\beta_1$ is the $X$ slope at $Z=0$;
- $\beta_2$ is the $Z$ slope at $X=0$.

Centering can move those reference points into the scientific region of interest.

## Statistical testing of the intercept

Testing

$$
H_0:\beta_0=0
$$

is rarely the central scientific question.

A large p-value does not justify deleting the intercept.

The restriction $\beta_0=0$ should come from theory or design, such as a physical law that truly forces the response to be zero when the predictor is zero.
  $mat_deep_v2_regression_intercept_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_regression_intercept_1100$
## Advanced problem set

### 1. Re-centering

Original model is

$$
Y=5+2X+\varepsilon.
$$

Let $X_c=X-10$. Rewrite the model.

**Solution.**

$$
X=X_c+10,
$$

so

$$
Y=5+2(X_c+10)+\varepsilon
=
25+2X_c+\varepsilon.
$$

### 2. Interaction reference

In

$$
Y=\beta_0+\beta_1X+\beta_2Z+\beta_3XZ+\varepsilon,
$$

what does $\beta_0$ mean?

**Solution.** It is the fitted conditional mean at $X=0,Z=0$ and all other coded predictors at their reference values.

### 3. Through-origin model

Name two properties lost when an intercept is removed.

**Solution.** Residuals need not sum to zero, and the usual centered SST=SSR+SSE decomposition need not hold.

### 4. Scientific reference point

Why is centering at the sample mean not always best?

**Solution.** The sample mean may not correspond to a clinically or scientifically meaningful reference. A guideline threshold, baseline value or standard dose may be preferable.
  $mat_deep_v2_regression_intercept_1100$,
  1100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: centering, reference categories and through-origin comparison',
  $mat_deep_v2_regression_intercept_1200$
## R

```r
fit_raw <- lm(y ~ age + treatment, data=dat)

dat$age60 <- dat$age - 60
fit_centred <- lm(y ~ age60 + treatment, data=dat)

coef(fit_raw)
coef(fit_centred)

# Through-origin model for comparison only
fit_origin <- lm(y ~ age - 1, data=dat)

sum(residuals(fit_raw))
sum(residuals(fit_origin))
```

The fitted values from the raw and centered models should match exactly. The intercept changes because its reference point changes.

For a categorical factor:

```r
dat$treatment <- relevel(
  factor(dat$treatment),
  ref="Control"
)

fit <- lm(y ~ age60 + treatment, data=dat)
```

Changing the reference category changes coefficients but not fitted group means.

## Python

```python
import statsmodels.formula.api as smf

df["age60"] = df["age"] - 60

fit_raw = smf.ols(
    "y ~ age + C(treatment)",
    data=df
).fit()

fit_centred = smf.ols(
    "y ~ age60 + C(treatment)",
    data=df
).fit()

print(fit_raw.params)
print(fit_centred.params)

print(
    (fit_raw.fittedvalues - fit_centred.fittedvalues)
    .abs()
    .max()
)
```

The maximum fitted-value difference should be numerical roundoff only.
  $mat_deep_v2_regression_intercept_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-intercept';


-- ===== regression-slope =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Slope as a derivative of the conditional mean',
  $mat_deep_v2_regression_slope_100$
For the simple linear model

$$
E(Y\mid X=x)=\beta_0+\beta_1x,
$$

the slope is

$$
\frac{d}{dx}E(Y\mid X=x)=\beta_1.
$$

Thus $\beta_1$ is the expected change in outcome mean for a one-unit increase in $X$ under the model.

Its units are

$$
\frac{\text{units of }Y}{\text{units of }X}.
$$

This unit dependence is a feature, not a nuisance: scientific interpretation requires stating the scale of the predictor.
  $mat_deep_v2_regression_slope_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Deriving the slope estimator and its covariance form',
  $mat_deep_v2_regression_slope_200$
From the normal equations,

$$
\hat\beta_1
=
\frac{\sum_i(x_i-\bar x)(y_i-\bar y)}
{\sum_i(x_i-\bar x)^2}.
$$

Using sample covariance and variance,

$$
\hat\beta_1
=
\frac{s_{xy}}{s_x^2}.
$$

Since

$$
r=\frac{s_{xy}}{s_xs_y},
$$

we obtain

$$
\hat\beta_1
=
r\frac{s_y}{s_x}.
$$

The slope therefore combines standardized linear association with the relative measurement scales.
  $mat_deep_v2_regression_slope_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Sampling variance, standard error and exact t inference',
  $mat_deep_v2_regression_slope_300$
Under

$$
Y_i=\beta_0+\beta_1x_i+\varepsilon_i,
$$

with fixed $x_i$, zero-mean independent homoskedastic errors of variance $\sigma^2$,

$$
\hat\beta_1
=
\beta_1+
\frac{\sum_i(x_i-\bar x)\varepsilon_i}{S_{xx}}.
$$

Therefore

$$
E(\hat\beta_1\mid X)=\beta_1
$$

and

$$
\operatorname{Var}(\hat\beta_1\mid X)
=
\frac{\sigma^2}{S_{xx}}.
$$

Greater spread in predictor values increases $S_{xx}$ and improves slope precision.

With Gaussian errors and estimated residual variance $s^2$,

$$
T
=
\frac{\hat\beta_1-\beta_{1,0}}
{s/\sqrt{S_{xx}}}
\sim t_{n-2}.
$$

This yields both tests and confidence intervals.
  $mat_deep_v2_regression_slope_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Equivalence of the simple-regression slope test and Pearson-correlation test',
  $mat_deep_v2_regression_slope_400$
When there is one predictor and an intercept,

$$
\hat\beta_1
=
r\frac{s_y}{s_x}.
$$

The standard error of the slope can be related to the residual variance, which in turn satisfies

$$
SSE=(1-r^2)S_{yy}.
$$

After algebra,

$$
t
=
\frac{\hat\beta_1}{SE(\hat\beta_1)}
=
r\sqrt{\frac{n-2}{1-r^2}}.
$$

This is exactly the usual t statistic for testing

$$
H_0:\rho=0
$$

under bivariate-normal assumptions.

Therefore the two-sided slope test for $H_0:\beta_1=0$ and the Pearson-correlation test for $H_0:\rho=0$ give the same p-value in simple regression with an intercept.
  $mat_deep_v2_regression_slope_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Rescaling, interactions and nonlinear terms',
  $mat_deep_v2_regression_slope_500$
### Rescaling

If $X^*=X/10$, so one unit of $X^*$ equals ten units of $X$, then the slope with respect to $X^*$ is ten times the original slope.

### Interaction

For

$$
E(Y\mid X,Z)
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ,
$$

the $X$ slope is

$$
\frac{\partial E(Y\mid X,Z)}{\partial X}
=
\beta_1+\beta_3Z.
$$

There is no single universal $X$ slope.

### Quadratic term

For

$$
E(Y\mid X)
=
\beta_0+\beta_1X+\beta_2X^2,
$$

the local slope is

$$
\beta_1+2\beta_2X.
$$

Reporting $\beta_1$ alone as “the effect of X” is incomplete.
  $mat_deep_v2_regression_slope_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Measurement error, attenuation and causal interpretation',
  $mat_deep_v2_regression_slope_600$
Suppose the true predictor is $X^*$ but we observe

$$
X=X^*+U,
$$

where $U$ is classical measurement error independent of $X^*$ and the outcome error.

In simple regression, the observed slope is attenuated approximately by the reliability ratio

$$
\lambda
=
\frac{\operatorname{Var}(X^*)}
{\operatorname{Var}(X^*)+\operatorname{Var}(U)}.
$$

Thus

$$
E(\hat\beta_{obs})
\approx
\lambda\beta_{true}.
$$

This is regression dilution.

### Causal slope?

Even with no measurement error, a regression slope is not automatically causal. In an observational setting, identifying a causal effect requires assumptions about confounding, selection, consistency, positivity and model form. The coefficient is first an associational/conditional-model parameter; causal language requires additional justification.
  $mat_deep_v2_regression_slope_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Worked slope example with uncertainty and interaction',
  $mat_deep_v2_regression_slope_700$
Suppose a simple regression gives

$$
\hat\beta_1=2.4,\qquad SE(\hat\beta_1)=0.7,\qquad n=42.
$$

For testing $H_0:\beta_1=0$,

$$
t=\frac{2.4}{0.7}=3.429.
$$

With $40$ degrees of freedom this is strong evidence against a zero linear slope.

An approximate 95% confidence interval using $t_{40,0.975}\approx2.021$ is

$$
2.4\pm2.021(0.7)
=
[0.985,\ 3.815].
$$

Interpretation: within the fitted simple linear model, the expected outcome increases by about 2.4 units per one-unit increase in $X$, with plausible values around 1.0–3.8.

Now suppose the model includes interaction

$$
Y=\beta_0+\beta_1X+\beta_2Z+\beta_3XZ+\varepsilon
$$

with $\beta_1=2.4$ and $\beta_3=-0.5$.

At $Z=0$, the $X$ slope is $2.4$.

At $Z=2$, it is

$$
2.4-0.5(2)=1.4.
$$

The coefficient $\beta_1$ is therefore a reference-level slope, not a universal effect.
  $mat_deep_v2_regression_slope_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Elasticities, log transformations and scale-dependent slopes',
  $mat_deep_v2_regression_slope_800$
Regression slopes change meaning under transformations.

## Log outcome

If

$$
\log Y=\beta_0+\beta_1X+\varepsilon,
$$

then a one-unit increase in $X$ multiplies the conditional geometric mean of $Y$ by approximately

$$
e^{\beta_1}.
$$

For small $\beta_1$, $100\beta_1$ is an approximate percentage change, but the exact percentage is

$$
100(e^{\beta_1}-1).
$$

## Log predictor

If

$$
Y=\beta_0+\beta_1\log X+\varepsilon,
$$

then increasing $X$ by a multiplicative factor changes the mean additively. A 1% increase in $X$ corresponds approximately to a change of

$$
0.01\beta_1
$$

in $Y$.

## Log-log model

If

$$
\log Y=\beta_0+\beta_1\log X+\varepsilon,
$$

$\beta_1$ is an elasticity: approximately the percentage change in $Y$ associated with a 1% change in $X$.

These interpretations show why “one-unit slope” is not universal. The model scale defines the estimand.
  $mat_deep_v2_regression_slope_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'Why a single slope can hide heterogeneous or nonlinear relationships',
  $mat_deep_v2_regression_slope_900$
Suppose two subgroups have slopes

$$
\beta_{1A}=3
$$

and

$$
\beta_{1B}=-1.
$$

If the groups are pooled without interaction, the fitted common slope may be near one. That number describes neither subgroup well.

Likewise, if

$$
E(Y\mid X)=X^2,
$$

a fitted global linear slope depends strongly on the distribution and range of $X$. Restricting the sample to positive $X$ can yield a positive slope; using a symmetric range around zero can yield a slope near zero.

The OLS slope is therefore a property of both the conditional mean and the predictor distribution when the linear model is only an approximation.

This matters in observational comparisons across populations: the same nonlinear response function can produce different best linear slopes in populations with different covariate distributions.
  $mat_deep_v2_regression_slope_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with full solutions: regression slope',
  $mat_deep_v2_regression_slope_1000$
## Problem 1

If $r=0.6$, $s_X=4$ and $s_Y=10$, find the simple-regression slope.

### Solution

$$
\hat\beta_1
=
0.6\frac{10}{4}
=
1.5.
$$

## Problem 2

How does the slope change if $X$ is converted from years to months?

### Solution

One year equals 12 months, so one month is $1/12$ of the original unit. The slope per month is the yearly slope divided by 12.

## Problem 3

Why does increasing spread in $X$ improve slope precision?

### Solution

Conditional variance is

$$
\sigma^2/S_{xx}.
$$

Larger $S_{xx}$ reduces the variance, provided the model is appropriate and observations remain informative.

## Problem 4

A model contains $X$, $Z$ and $XZ$. What is the slope of $X$?

### Solution

$$
\beta_1+\beta_3Z.
$$

The answer depends on $Z$.
  $mat_deep_v2_regression_slope_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_regression_slope_1100$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_regression_slope_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_regression_slope_1200$
## The slope is a model-scale derivative

In a simple linear model, slope is constant.

In richer models, “the slope” may depend on covariates or predictor level.

For

$$
m(x,z)=E(Y\mid X=x,Z=z),
$$

the local slope with respect to $x$ is

$$
\frac{\partial m(x,z)}{\partial x}.
$$

Only in a simple additive linear specification is this equal to a single constant coefficient.

## Units determine interpretation

Suppose a blood-pressure slope is $0.8$ mmHg per year of age.

The same relation is $8$ mmHg per decade.

The science did not change; the coefficient scale did.

Standardizing predictors produces slopes per standard deviation, which can aid comparison but sacrifices original-unit interpretation.

## Statistical uncertainty

Under classical simple regression,

$$
\operatorname{Var}(\hat\beta_1\mid X)
=
\frac{\sigma^2}{S_{xx}}.
$$

Thus slope information increases when:

- noise variance falls;
- sample size increases;
- predictor spread increases.

But predictor spread is useful only where the same regression relation is scientifically credible.

## Interactions

An interaction makes the slope conditional.

For

$$
m(x,z)=\beta_0+\beta_1x+\beta_2z+\beta_3xz,
$$

$$
\frac{\partial m}{\partial x}
=
\beta_1+\beta_3z.
$$

Testing $\beta_1=0$ tests the slope only at $z=0$, not the absence of all $X$ association.

## Nonlinearity

With a quadratic,

$$
m(x)=\beta_0+\beta_1x+\beta_2x^2,
$$

the local slope is

$$
\beta_1+2\beta_2x.
$$

A plot of marginal effects over the observed range is usually more informative than quoting $\beta_1$ alone.

## Measurement error

Noise in $X$ is especially important because standard OLS conditions treat predictors as measured without classical error.

Under classical additive measurement error, simple-regression slopes are attenuated.

This differs from noise in $Y$, which under classical assumptions increases variance but does not attenuate the expected slope.

## Causal versus associational slope

A slope answers “how the conditional mean changes across observed predictor values” under the fitted model.

A causal slope answers “how the outcome would change under intervention.”

Bridging those statements requires identification assumptions, not merely a small p-value.
  $mat_deep_v2_regression_slope_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_regression_slope_1300$
## Advanced problem set

### 1. Scaling

A slope is 6 units per metre. Express it per centimetre.

**Solution.** One metre is 100 cm, so the slope is $6/100=0.06$ units per cm.

### 2. Interaction

If $\beta_1=1.2$ and $\beta_3=-0.3$, what is the $X$ slope at $Z=2$?

**Solution.**

$$
1.2-0.3(2)=0.6.
$$

### 3. Quadratic derivative

For

$$
m(x)=4+2x-0.1x^2,
$$

find the local slope at $x=5$.

**Solution.**

$$
m'(x)=2-0.2x,
$$

so $m'(5)=1$.

### 4. Measurement error

Why does classical error in $X$ commonly attenuate the simple-regression slope?

**Solution.** Observed predictor variance contains signal plus noise, while covariance with outcome reflects the signal component, reducing the covariance-to-variance ratio.

### 5. Causal language

A slope is significant after covariate adjustment. What additional argument is needed before calling it causal?

**Solution.** A defensible causal estimand and identification assumptions, including appropriate confounding control, consistency, positivity, selection and measurement considerations.
  $mat_deep_v2_regression_slope_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: slope inference, rescaling and interactions',
  $mat_deep_v2_regression_slope_1400$
## R

```r
fit <- lm(y ~ x, data=dat)

summary(fit)
confint(fit, "x")

# Rescale X from units to tens of units
dat$x10 <- dat$x / 10
fit10 <- lm(y ~ x10, data=dat)

coef(fit)["x"]
coef(fit10)["x10"]
```

The second slope should be ten times the first because one $x10$ unit equals ten original $x$ units.

Interaction:

```r
fit_int <- lm(
  y ~ x * z,
  data=dat
)

coef(fit_int)

# slope of x at z = 2
b <- coef(fit_int)
slope_z2 <- b["x"] + 2*b["x:z"]
```

## Python

```python
import statsmodels.formula.api as smf

fit = smf.ols("y ~ x", data=df).fit()
print(fit.summary())

df["x10"] = df["x"]/10
fit10 = smf.ols("y ~ x10", data=df).fit()

fit_int = smf.ols("y ~ x*z", data=df).fit()

b = fit_int.params
slope_z2 = b["x"] + 2*b["x:z"]
```

Always interpret a coefficient using the units and interaction structure actually fitted.
  $mat_deep_v2_regression_slope_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='regression-slope';


-- ===== ols-sampling-properties =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Exact expectation and covariance of OLS conditional on X',
  $mat_deep_v2_ols_sampling_properties_100$
Starting from

$$
Y=X\beta+\varepsilon,
$$

the OLS estimator is

$$
\hat\beta
=
(X^\top X)^{-1}X^\top Y.
$$

Substitute the model:

$$
\hat\beta
=
\beta
+
(X^\top X)^{-1}X^\top\varepsilon.
$$

If

$$
E(\varepsilon\mid X)=0,
$$

then

$$
E(\hat\beta\mid X)=\beta.
$$

For general conditional error covariance

$$
\operatorname{Var}(\varepsilon\mid X)=\Omega,
$$

$$
\operatorname{Var}(\hat\beta\mid X)
=
(X^\top X)^{-1}
X^\top\Omega X
(X^\top X)^{-1}.
$$

Under homoskedasticity $\Omega=\sigma^2I$ this reduces to

$$
\sigma^2(X^\top X)^{-1}.
$$

This derivation is the central organizing result for classical regression uncertainty.
  $mat_deep_v2_ols_sampling_properties_100$,
  100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Gauss–Markov theorem: full proof',
  $mat_deep_v2_ols_sampling_properties_200$
Assume the classical linear model with full column rank,

$$
E(\varepsilon\mid X)=0,
\qquad
\operatorname{Var}(\varepsilon\mid X)=\sigma^2I.
$$

Let $\tilde\beta=AY$ be any linear unbiased estimator.

Unbiasedness requires

$$
AX=I.
$$

OLS can be written

$$
\hat\beta=CY,
\qquad
C=(X^\top X)^{-1}X^\top.
$$

Write

$$
A=C+D.
$$

Because $AX=I$ and $CX=I$,

$$
DX=0.
$$

The covariance of $\tilde\beta$ is

$$
\sigma^2AA^\top
=
\sigma^2(C+D)(C+D)^\top.
$$

Expand:

$$
\sigma^2(CC^\top+CD^\top+DC^\top+DD^\top).
$$

Now

$$
CD^\top
=
(X^\top X)^{-1}X^\top D^\top
=
(X^\top X)^{-1}(DX)^\top
=
0,
$$

and similarly $DC^\top=0$.

Hence

$$
\operatorname{Var}(\tilde\beta\mid X)
=
\operatorname{Var}(\hat\beta\mid X)
+
\sigma^2DD^\top.
$$

Because $DD^\top$ is positive semidefinite,

$$
\operatorname{Var}(\tilde\beta\mid X)
-
\operatorname{Var}(\hat\beta\mid X)
\succeq0.
$$

Therefore OLS has minimum covariance among all linear unbiased estimators.

### What the theorem does not say

It does not prove that OLS has minimum mean-squared error among biased estimators. Ridge regression can have lower MSE by accepting bias. Nor does it establish causal validity or robustness to misspecification.
  $mat_deep_v2_ols_sampling_properties_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Residual variance, degrees of freedom and chi-square distribution',
  $mat_deep_v2_ols_sampling_properties_300$
The residual vector is

$$
e=MY,
\qquad
M=I-H.
$$

Under the model,

$$
e=M\varepsilon
$$

because $MX=0$.

The residual sum of squares is

$$
SSE=e^\top e
=
\varepsilon^\top M\varepsilon.
$$

For a full-rank model with $k$ coefficients,

$$
\operatorname{rank}(H)=k,
\qquad
\operatorname{rank}(M)=n-k.
$$

If

$$
\varepsilon\mid X\sim N(0,\sigma^2I),
$$

then the quadratic-form theorem gives

$$
\frac{SSE}{\sigma^2}
\sim
\chi^2_{n-k}.
$$

Therefore

$$
E(SSE\mid X)=(n-k)\sigma^2,
$$

so

$$
s^2=\frac{SSE}{n-k}
$$

is unbiased for $\sigma^2$.

The degrees of freedom are geometric: they equal the dimension of the residual subspace.
  $mat_deep_v2_ols_sampling_properties_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'theorem',
  'Exact Gaussian t and F distributions',
  $mat_deep_v2_ols_sampling_properties_400$
Under Gaussian errors,

$$
\hat\beta\mid X
\sim
N\left(
\beta,\sigma^2(X^\top X)^{-1}
\right).
$$

Moreover, $\hat\beta$ and $SSE$ are independent because they arise from orthogonal Gaussian projections.

For coefficient $j$,

$$
\frac{\hat\beta_j-\beta_j}
{s\sqrt{[(X^\top X)^{-1}]_{jj}}}
\sim
t_{n-k}.
$$

For $q$ linear restrictions

$$
H_0:R\beta=r,
$$

the statistic

$$
F
=
\frac{
(R\hat\beta-r)^\top
[R(X^\top X)^{-1}R^\top]^{-1}
(R\hat\beta-r)/q
}{
s^2
}
$$

has

$$
F_{q,n-k}
$$

distribution under the null.

These are exact finite-sample results. Without Gaussianity, analogous procedures are often justified asymptotically.
  $mat_deep_v2_ols_sampling_properties_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Omitted-variable bias formula',
  $mat_deep_v2_ols_sampling_properties_500$
Suppose the true model is

$$
Y=\beta_0+\beta_1X+\beta_2Z+u,
$$

with

$$
E(u\mid X,Z)=0.
$$

If we regress $Y$ only on $X$, the population simple-regression slope is

$$
\tilde\beta_1
=
\frac{\operatorname{Cov}(X,Y)}
{\operatorname{Var}(X)}.
$$

Substitute the true model:

$$
\operatorname{Cov}(X,Y)
=
\beta_1\operatorname{Var}(X)
+
\beta_2\operatorname{Cov}(X,Z).
$$

Therefore

$$
\tilde\beta_1
=
\beta_1
+
\beta_2
\frac{\operatorname{Cov}(X,Z)}
{\operatorname{Var}(X)}.
$$

The bias term requires both:

1. $Z$ is associated with the outcome after conditioning on $X$ through $\beta_2$;
2. $Z$ is associated with $X$.

This formula is algebraically simple but causally subtle: whether $Z$ should be adjusted for depends on the scientific causal structure.
  $mat_deep_v2_ols_sampling_properties_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Consistency and asymptotic normality under weaker assumptions',
  $mat_deep_v2_ols_sampling_properties_600$
Write the OLS estimation error as

$$
\hat\beta-\beta
=
\left(\frac{X^\top X}{n}\right)^{-1}
\left(\frac{X^\top\varepsilon}{n}\right).
$$

Under suitable law-of-large-numbers conditions,

$$
\frac{X^\top X}{n}\xrightarrow{p}Q
$$

with nonsingular $Q$, and exogeneity implies

$$
\frac{X^\top\varepsilon}{n}\xrightarrow{p}0.
$$

Therefore

$$
\hat\beta\xrightarrow{p}\beta.
$$

For asymptotic normality,

$$
\sqrt n(\hat\beta-\beta)
=
\left(\frac{X^\top X}{n}\right)^{-1}
\frac{1}{\sqrt n}\sum_iX_i\varepsilon_i.
$$

A multivariate central limit theorem gives

$$
\sqrt n(\hat\beta-\beta)
\Rightarrow
N(0,Q^{-1}\Omega Q^{-1}),
$$

where

$$
\Omega=E(X_iX_i^\top\varepsilon_i^2).
$$

This is the foundation of heteroskedasticity-robust inference.
  $mat_deep_v2_ols_sampling_properties_600$,
  600,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Sandwich covariance, estimating equations and influence representation',
  $mat_deep_v2_ols_sampling_properties_700$
OLS solves the estimating equation

$$
\sum_i X_i(Y_i-X_i^\top\beta)=0.
$$

The empirical derivative or “bread” is related to

$$
\sum_i X_iX_i^\top,
$$

while the variance of score contributions or “meat” depends on

$$
\sum_i X_iX_i^\top e_i^2.
$$

This yields the sandwich structure

$$
\widehat{\operatorname{Var}}(\hat\beta)
=
(X^\top X)^{-1}
\left(
\sum_i X_iX_i^\top \hat e_i^2
\right)
(X^\top X)^{-1}
$$

up to finite-sample corrections.

The same bread–meat–bread architecture appears throughout M-estimation, generalized estimating equations and semiparametric theory.

An asymptotic linear representation expresses

$$
\hat\beta-\beta
$$

as an average of observation-level influence contributions plus a remainder. This explains why observations with unusual covariates and residuals can exert large influence.
  $mat_deep_v2_ols_sampling_properties_700$,
  700,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Sampling-theory example: effect of predictor spread on slope precision',
  $mat_deep_v2_ols_sampling_properties_800$
Suppose two studies use the same simple linear model with error variance

$$
\sigma^2=16.
$$

### Study A

$$
S_{xx}=25.
$$

Then

$$
SE(\hat\beta_1)
=
\sqrt{\frac{16}{25}}
=
0.8.
$$

### Study B

$$
S_{xx}=100.
$$

Then

$$
SE(\hat\beta_1)
=
\sqrt{\frac{16}{100}}
=
0.4.
$$

Study B has the same sample size and same noise variance, but the predictor values span a wider informative range. The slope SE is halved.

This illustrates a design principle: information about a slope depends not only on $n$ but on where predictor values lie.

However, deliberately extending predictor range must remain scientifically valid. Extreme extrapolative or structurally different subjects can introduce model misspecification even while nominal $S_{xx}$ increases.
  $mat_deep_v2_ols_sampling_properties_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'Simulation lab: unbiasedness, variance, non-normality and robust inference',
  $mat_deep_v2_ols_sampling_properties_900$
## R

```r
set.seed(11)

B <- 20000
n <- 50

simulate_once <- function() {
  x <- rnorm(n)
  e <- rnorm(n, sd=2)
  y <- 1 + 1.5*x + e
  coef(lm(y ~ x))[2]
}

b1 <- replicate(B, simulate_once())

mean(b1)
var(b1)
```

The empirical mean should be close to $1.5$.

Now introduce heteroskedasticity:

```r
simulate_het <- function() {
  x <- runif(n,-2,2)
  e <- rnorm(n, sd = .5 + abs(x))
  y <- 1 + 1.5*x + e
  fit <- lm(y ~ x)
  c(beta=coef(fit)[2])
}

mean(replicate(B, simulate_het()))
```

The slope can remain centered near the truth even though the classical SE formula is no longer correct.

## Python

```python
import numpy as np
import statsmodels.api as sm

rng=np.random.default_rng(11)

B=20000
n=50
vals=[]

for _ in range(B):
    x=rng.normal(size=n)
    e=rng.normal(scale=2,size=n)
    y=1+1.5*x+e
    X=sm.add_constant(x)
    vals.append(sm.OLS(y,X).fit().params[1])

print(np.mean(vals), np.var(vals,ddof=1))
```

For heteroskedastic data, compare

```python
fit = sm.OLS(y,X).fit()
fit_hc3 = fit.get_robustcov_results(cov_type="HC3")
```

The coefficient point estimate is the same; the estimated covariance changes.
  $mat_deep_v2_ols_sampling_properties_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with solutions: OLS sampling theory',
  $mat_deep_v2_ols_sampling_properties_1000$
## Problem 1

Derive $E(\hat\beta\mid X)$ from the matrix formula.

### Solution

$$
\hat\beta
=
\beta+(X^\top X)^{-1}X^\top\varepsilon.
$$

Take conditional expectation and use $E(\varepsilon\mid X)=0$.

## Problem 2

Why is homoskedasticity not required for unbiasedness?

### Solution

The expectation calculation uses only the conditional mean of the error. Heteroskedasticity affects the covariance, not the expectation, provided zero conditional mean remains true.

## Problem 3

Why does $n-k$ appear in the unbiased residual variance estimator?

### Solution

Residuals lie in an $(n-k)$-dimensional subspace because projection onto a $k$-dimensional fitted space removes $k$ degrees of freedom.

## Problem 4

Under heteroskedasticity, write the correct conditional covariance of OLS.

### Solution

$$
(X^\top X)^{-1}X^\top\Omega X(X^\top X)^{-1}.
$$

## Problem 5

Explain why Gauss–Markov does not rule out ridge regression having lower MSE.

### Solution

Gauss–Markov compares **linear unbiased** estimators. Ridge is biased, so it lies outside the theorem's comparison class.
  $mat_deep_v2_ols_sampling_properties_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Random-design OLS and the best linear projection',
  $mat_deep_v2_ols_sampling_properties_1100$
When $X_i$ are random rather than fixed, it is often useful to define the population best linear projection

$$
\beta^*
=
\arg\min_b E[(Y-X^\top b)^2].
$$

The first-order condition is

$$
E[X(Y-X^\top\beta^*)]=0.
$$

If

$$
Q=E(XX^\top)
$$

is nonsingular,

$$
\beta^*=Q^{-1}E(XY).
$$

The residual

$$
u=Y-X^\top\beta^*
$$

satisfies

$$
E(Xu)=0,
$$

but generally not

$$
E(u\mid X)=0.
$$

This distinction is important.

OLS can consistently estimate the best linear projection even when the conditional mean is nonlinear, provided the required moment conditions hold.

However, coefficient interpretation changes: $\beta^*$ is the best linear approximation under the population distribution of $X$, not necessarily a structural causal coefficient.
  $mat_deep_v2_ols_sampling_properties_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Clustered dependence and effective sample size',
  $mat_deep_v2_ols_sampling_properties_1200$
Suppose observations are grouped into clusters $g=1,\ldots,G$ and errors may be correlated within clusters.

Write the cluster score contribution as

$$
S_g=X_g^\top e_g.
$$

A cluster-robust sandwich estimator has the form

$$
(X^\top X)^{-1}
\left(
\sum_{g=1}^G S_gS_g^\top
\right)
(X^\top X)^{-1}
$$

with finite-sample corrections in practical implementations.

The key asymptotic unit is the number of independent clusters, not merely the number of rows.

A dataset with 10,000 observations nested inside 20 schools does not contain 10,000 independent units for school-level dependence.

With few clusters, conventional cluster-robust asymptotics can be poor. Small-sample corrections, wild cluster bootstrap or design-specific methods may be needed.

This is a crucial extension of OLS sampling theory: the coefficient formula can remain unchanged while the uncertainty calculation must respect the dependence structure.
  $mat_deep_v2_ols_sampling_properties_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_ols_sampling_properties_1300$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_ols_sampling_properties_1300$,
  1300,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Exact versus asymptotic inference: what changes when normality is removed',
  $mat_deep_v2_ols_sampling_properties_1400$
Under Gaussian homoskedastic errors, the statistic

$$
T=
\frac{\hat\beta_j-\beta_j}
{s\sqrt{[(X^\top X)^{-1}]_{jj}}}
$$

has an exact Student t distribution.

Now suppose errors are skewed but independent, homoskedastic and have finite variance.

### What survives exactly?

The OLS coefficient remains unbiased under zero conditional mean.

The covariance formula remains valid under homoskedasticity.

### What no longer holds exactly?

The finite-sample t distribution is no longer exact.

### What can hold asymptotically?

Under regularity and increasing information,

$$
\sqrt n(\hat\beta-\beta)
$$

is asymptotically normal.

Replacing unknown variance with a consistent estimator leads to asymptotically standard-normal/t-like statistics.

This separation is important in advanced inference: a procedure can be exactly valid under a strong model and approximately valid under weaker assumptions.
  $mat_deep_v2_ols_sampling_properties_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_ols_sampling_properties_1500$
## Sampling theory organizes what regression output means

The fitted coefficient vector is one realization of a random estimator.

Sampling theory asks what would happen if the data-generating process were repeated.

The central identity

$$
\hat\beta-\beta
=
(X^\top X)^{-1}X^\top\varepsilon
$$

shows that every sampling property of OLS is inherited from the errors and design.

## Conditional versus unconditional inference

Classical textbooks condition on the realized $X$.

Then the only randomness comes from $Y$ or $\varepsilon$.

In random-design statistics, $X$ also varies across repeated samples.

Conditional inference is often attractive because it calibrates uncertainty for the covariate configuration actually observed.

Unconditional inference averages over possible designs.

Under correct conditional assumptions, both perspectives can lead to consistent procedures, but they answer slightly different repeated-sampling questions.

## Exact Gaussian theory

Normality gives much more than unbiasedness.

Because $\hat\beta$ is a linear transformation of Gaussian errors, it is exactly multivariate normal.

Because fitted and residual projections are orthogonal, their Gaussian components are independent.

Because residual sum of squares is a quadratic form in a projection of rank $n-k$, scaled SSE is chi-square.

These facts combine to create exact Student t and F distributions.

## Without normality

Unbiasedness remains if zero conditional mean holds.

Classical variance remains if homoskedasticity holds.

Exact t/F calibration disappears.

Large-sample central-limit arguments can replace exact distribution theory.

This layered logic is one of the most important habits in advanced statistics: never use a stronger assumption than the conclusion requires.

## Misspecification and projection targets

When the conditional mean is nonlinear, OLS may estimate a best linear projection rather than a structural parameter.

Robust standard errors can quantify uncertainty around that projection under heteroskedasticity.

But robust SEs do not make a misspecified coefficient equal to a causal or mechanistic effect.

## Dependence

If observations are clustered, repeated or serially correlated, the score contributions are dependent.

The variance estimator must aggregate at the independence unit.

In cluster trials or panel data, row count can dramatically overstate information if cluster structure is ignored.

## Simulation as proof-checking

Regression theory is ideal for simulation.

One can verify unbiasedness, compare empirical estimator variance with formulas, deliberately violate homoskedasticity or normality, and examine coverage of classical versus robust confidence intervals.

Simulation does not replace proof; it builds intuition about what each theorem predicts.
  $mat_deep_v2_ols_sampling_properties_1500$,
  1500,
  'draft',
  'masters',
  5,
  3,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_ols_sampling_properties_1600$
## Advanced problem set

### 1. General covariance

Starting from

$$
\hat\beta-\beta=C\varepsilon,
\qquad
C=(X^\top X)^{-1}X^\top,
$$

derive the covariance.

**Solution.**

$$
\operatorname{Var}(\hat\beta\mid X)
=
C\Omega C^\top
=
(X^\top X)^{-1}X^\top\Omega X(X^\top X)^{-1}.
$$

### 2. Gaussian projection independence

Why are $\hat\beta$ and residual SSE independent under Gaussian errors?

**Solution.** They depend on orthogonal linear projections of a multivariate-normal vector. Orthogonal Gaussian components are independent.

### 3. Best linear projection

What moment condition characterizes $\beta^*$?

**Solution.**

$$
E[X(Y-X^\top\beta^*)]=0.
$$

### 4. Clustered data

Why can 10,000 rows in 20 clusters provide much less independent information than 10,000 iid rows?

**Solution.** Within-cluster score contributions are correlated. Asymptotic information is driven heavily by the number of independent clusters.

### 5. Robust covariance

What problem does a heteroskedasticity-consistent sandwich estimator solve?

**Solution.** It consistently estimates coefficient covariance when conditional error variance is not constant, under suitable independence and moment assumptions. It does not fix bias from a wrong conditional mean.
  $mat_deep_v2_ols_sampling_properties_1600$,
  1600,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'When robust uncertainty is valid but the coefficient target is wrong',
  $mat_deep_v2_ols_sampling_properties_1700$
Consider data generated from

$$
Y=X^2+\varepsilon
$$

with $E(\varepsilon\mid X)=0$.

Fit the misspecified linear model

$$
Y=\beta_0+\beta_1X+u.
$$

A heteroskedasticity-robust covariance estimator can consistently quantify uncertainty for the **best linear projection coefficient** under suitable sampling conditions.

It does not make the linear conditional-mean model true.

If the population distribution of $X$ changes, the best linear projection slope can change even though the underlying function $X^2$ is unchanged.

Thus robust standard errors solve an uncertainty-estimation problem, not a target-definition problem.

A second example is omitted confounding. If

$$
E(u\mid X)\neq0,
$$

HC3 can estimate the variability of the biased OLS estimator but cannot remove its bias.

This is why robustness must be specified: robust to what feature, for what estimand?
  $mat_deep_v2_ols_sampling_properties_1700$,
  1700,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='ols-sampling-properties';


-- ===== adjusted-coefficient =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Adjusted coefficients: conditional meaning and model dependence',
  $mat_deep_v2_adjusted_coefficient_100$
In

$$
E(Y\mid X,Z)
=
\beta_0+\beta_1X+\beta_2Z,
$$

$\beta_1$ is the conditional mean contrast associated with a one-unit increase in $X$ at fixed $Z$.

This interpretation depends on the model specification. Change the conditioning variables, functional form or interactions and the coefficient may target a different conditional contrast.

“Adjusted” is therefore incomplete language unless one states **adjusted for what, how, and why**.
  $mat_deep_v2_adjusted_coefficient_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Frisch–Waugh–Lovell theorem: proof by projection matrices',
  $mat_deep_v2_adjusted_coefficient_200$
Partition the design into target predictor $x$ and nuisance covariates $Z$:

$$
Y=x\beta_x+Z\gamma+\varepsilon.
$$

Let

$$
M_Z=I-Z(Z^\top Z)^{-1}Z^\top
$$

be the residual-maker for $Z$.

The FWL theorem states that the multiple-regression coefficient on $x$ equals the simple-regression coefficient from regressing residualized outcome $M_ZY$ on residualized predictor $M_Zx$:

$$
\hat\beta_x
=
\frac{x^\top M_ZY}
{x^\top M_Zx}.
$$

### Proof sketch

The full normal equations include

$$
x^\top(Y-x\beta_x-Z\gamma)=0
$$

and

$$
Z^\top(Y-x\beta_x-Z\gamma)=0.
$$

For any fixed $\beta_x$, the second equation gives the least-squares nuisance fit of $Y-x\beta_x$ on $Z$. Applying $M_Z$ removes the component in $\mathcal C(Z)$:

$$
M_ZY=M_Zx\,\beta_x+M_Z\varepsilon.
$$

OLS on this residualized equation yields

$$
\hat\beta_x
=
[(M_Zx)^\top(M_Zx)]^{-1}(M_Zx)^\top M_ZY.
$$

Since $M_Z$ is symmetric idempotent, this reduces to the stated formula.

![FWL residualization](/academic/correlation-regression/fwl.svg)

The theorem turns “holding $Z$ constant” into a precise geometric operation.
  $mat_deep_v2_adjusted_coefficient_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Marginal versus adjusted coefficients and omitted-variable bias',
  $mat_deep_v2_adjusted_coefficient_300$
Suppose the true model is

$$
Y=\beta_0+\beta_1X+\beta_2Z+u.
$$

The marginal slope from regressing $Y$ on $X$ alone is

$$
\tilde\beta_1
=
\beta_1
+
\beta_2
\frac{\operatorname{Cov}(X,Z)}
{\operatorname{Var}(X)}.
$$

Hence the marginal and adjusted slopes differ when $Z$ is both associated with $X$ and associated with $Y$ through $\beta_2$.

This algebra explains coefficient change but not its causal meaning. A variable can be:

- a confounder that should be adjusted for;
- a mediator where adjustment changes the estimand;
- a collider where adjustment can introduce association;
- a precision variable useful in randomized studies;
- a proxy whose inclusion has complex consequences.

Causal diagrams and substantive assumptions are needed to decide which interpretation applies.
  $mat_deep_v2_adjusted_coefficient_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'counterexample',
  'Why ''adjust for everything'' can be wrong: collider and mediator examples',
  $mat_deep_v2_adjusted_coefficient_400$
## Collider example

Suppose

$$
X\rightarrow C\leftarrow U\rightarrow Y.
$$

Before conditioning on $C$, $X$ and $U$ may be independent. Conditioning on the common effect $C$ can induce statistical association between them. Because $U$ affects $Y$, the adjusted $X$ coefficient can become biased.

## Mediator example

Suppose

$$
X\rightarrow M\rightarrow Y.
$$

A regression adjusting for $M$ does not estimate the same target as a regression omitting $M$. Under strong causal assumptions, the unadjusted contrast may relate to total effect while adjustment can move toward a direct-effect estimand.

The lesson is that adjustment is not a generic “bias reduction” operation. It changes conditioning and often changes the estimand itself.
  $mat_deep_v2_adjusted_coefficient_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Partial R-squared, added-variable plots and conditional information',
  $mat_deep_v2_adjusted_coefficient_500$
The FWL theorem also motivates partial $R^2$.

Let $SSE_R$ be residual sum of squares from a reduced model excluding $X$, and $SSE_F$ from the full model including $X$. The partial contribution can be summarized as

$$
R^2_{partial}
=
\frac{SSE_R-SSE_F}{SSE_R}.
$$

This is the proportion of residual variation left by the reduced model that is explained by adding $X$.

Added-variable plots graph

$$
M_ZY
$$

against

$$
M_ZX.
$$

Their slope equals the adjusted coefficient. They also reveal leverage and nonlinear structure in the unique variation of the target predictor after adjustment.
  $mat_deep_v2_adjusted_coefficient_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Interactions, standardization and marginal effects after adjustment',
  $mat_deep_v2_adjusted_coefficient_600$
For

$$
E(Y\mid X,Z)
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ,
$$

the conditional $X$ slope is

$$
\beta_1+\beta_3Z.
$$

Therefore reporting only $\beta_1$ is insufficient.

If the scientific target is a population-average effect rather than a coefficient conditional on exact covariate values, one can use standardization:

1. fit a conditional model;
2. predict outcomes under specified exposure values for each subject;
3. average predictions over a target covariate distribution;
4. contrast the averaged predictions.

This separates the model used for estimation from the marginal estimand ultimately reported.
  $mat_deep_v2_adjusted_coefficient_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: verify FWL and compare crude versus adjusted coefficients',
  $mat_deep_v2_adjusted_coefficient_700$
## R

```r
set.seed(21)

n <- 500
z <- rnorm(n)
x <- .8*z + rnorm(n)
y <- 1 + 1.5*x + 2*z + rnorm(n)

fit_crude <- lm(y ~ x)
fit_adj   <- lm(y ~ x + z)

coef(fit_crude)["x"]
coef(fit_adj)["x"]

# FWL
rx <- resid(lm(x ~ z))
ry <- resid(lm(y ~ z))

coef(lm(ry ~ rx - 1))["rx"]
```

The FWL coefficient should equal the adjusted coefficient numerically.

## Python

```python
import numpy as np
import statsmodels.api as sm

rng=np.random.default_rng(21)
n=500

z=rng.normal(size=n)
x=.8*z+rng.normal(size=n)
y=1+1.5*x+2*z+rng.normal(size=n)

crude=sm.OLS(y,sm.add_constant(x)).fit()
adj=sm.OLS(y,sm.add_constant(np.column_stack([x,z]))).fit()

rx=sm.OLS(x,sm.add_constant(z)).fit().resid
ry=sm.OLS(y,sm.add_constant(z)).fit().resid

fwl=sm.OLS(ry,rx).fit()

print(crude.params)
print(adj.params)
print(fwl.params)
```

Then modify the simulation so $z$ is unrelated to $x$. The crude and adjusted coefficients should become much closer even though $z$ remains prognostic for $y$.
  $mat_deep_v2_adjusted_coefficient_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with solutions: adjusted regression coefficients',
  $mat_deep_v2_adjusted_coefficient_800$
## Problem 1

State the FWL theorem in words.

### Solution

The coefficient of $X$ in a multiple regression of $Y$ on $X$ and $Z$ equals the slope obtained after removing the linear component of $Z$ from both $X$ and $Y$ and regressing the resulting residuals.

## Problem 2

If $\beta_2=3$, $\operatorname{Cov}(X,Z)=2$ and $\operatorname{Var}(X)=4$, what is the omitted-variable bias term?

### Solution

$$
3\frac{2}{4}=1.5.
$$

## Problem 3

Why can an adjusted coefficient differ from an unadjusted coefficient even if adjustment is not correcting confounding?

### Solution

Adjustment changes the conditional estimand and can also change precision or induce conditioning effects. In nonlinear models, non-collapsibility adds another mechanism. Coefficient change alone is not proof of confounding.

## Problem 4

What is wrong with interpreting $\beta_1$ as a universal effect when an $XZ$ interaction is included?

### Solution

The $X$ slope is $\beta_1+\beta_3Z$, so it varies with $Z$.
  $mat_deep_v2_adjusted_coefficient_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Causal adjustment sets, back-door reasoning and estimand discipline',
  $mat_deep_v2_adjusted_coefficient_900$
Regression adjustment can estimate causal effects only if the conditioning set supports identification.

In a causal directed acyclic graph, a back-door adjustment set blocks noncausal paths from exposure $X$ to outcome $Y$ while avoiding descendants that would introduce bias.

Suppose

$$
C\rightarrow X,\qquad C\rightarrow Y.
$$

Then $C$ is a confounder. Under exchangeability conditional on $C$,

$$
Y(x)\perp X\mid C,
$$

plus consistency and positivity, standardization over $C$ can identify a causal effect.

But the coefficient of $X$ in a linear model is a causal effect only under additional assumptions about effect homogeneity and functional form.

A more general strategy is:

1. define the causal estimand;
2. identify it using design/causal assumptions;
3. choose an outcome or treatment model as an estimation tool;
4. standardize or weight as required;
5. conduct diagnostics and sensitivity analysis.

This ordering prevents the common mistake of letting a convenient regression coefficient define the scientific question after the fact.
  $mat_deep_v2_adjusted_coefficient_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_adjusted_coefficient_1000$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_adjusted_coefficient_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Suppression, sign reversal and Simpson-type phenomena',
  $mat_deep_v2_adjusted_coefficient_1100$
Adjusted coefficients can become larger, smaller or even reverse sign relative to marginal coefficients.

Suppose the true model is

$$
Y=\beta_1X+\beta_2Z+u.
$$

The crude slope is

$$
\tilde\beta_1
=
\beta_1
+
\beta_2
\frac{\operatorname{Cov}(X,Z)}
{\operatorname{Var}(X)}.
$$

If the bias term has the opposite sign from $\beta_1$, the marginal coefficient may be attenuated or reversed.

This algebra explains statistical suppression and some forms of Simpson's paradox.

A sign reversal is not automatically evidence that the adjusted model is “correct.” It tells us that conditioning materially changes the contrast. We still need substantive reasoning about whether $Z$ is a confounder, mediator, collider, proxy or selection variable.
  $mat_deep_v2_adjusted_coefficient_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Full FWL worked example with numerical residualization',
  $mat_deep_v2_adjusted_coefficient_1200$
Suppose

$$
X=(1,2,3,4)^\top,
\qquad
Z=(0,0,1,1)^\top,
$$

and

$$
Y=(2,3,7,9)^\top.
$$

We want the coefficient of $X$ adjusted for group indicator $Z$.

### Step 1: residualize X on Z

Within $Z=0$, mean $X$ is $1.5$.

Within $Z=1$, mean $X$ is $3.5$.

Therefore residualized $X$ is

$$
R_X=(-0.5,0.5,-0.5,0.5).
$$

### Step 2: residualize Y on Z

Within $Z=0$, mean $Y$ is $2.5$.

Within $Z=1$, mean $Y$ is $8$.

Thus

$$
R_Y=(-0.5,0.5,-1,1).
$$

### Step 3: regress residualized Y on residualized X

Because both residual vectors have zero mean,

$$
\hat\beta_X
=
\frac{R_X^\top R_Y}{R_X^\top R_X}.
$$

The numerator is

$$
0.25+0.25+0.5+0.5=1.5.
$$

The denominator is

$$
0.25+0.25+0.25+0.25=1.
$$

Therefore

$$
\hat\beta_X=1.5.
$$

Fitting the full regression $Y$ on an intercept, $X$ and $Z$ gives the same coefficient. This is FWL in concrete form.
  $mat_deep_v2_adjusted_coefficient_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_adjusted_coefficient_1300$
## Adjustment is a projection operation and an estimand choice

The phrase “holding other variables constant” is often used casually.

The FWL theorem gives it exact algebraic meaning: the adjusted coefficient of $X$ depends on the part of $X$ that cannot be linearly predicted from the adjustment variables and the corresponding residual part of $Y$.

This means adjustment changes which variation identifies the coefficient.

## Confounding

If a pre-treatment variable causes both exposure and outcome, crude association mixes the exposure relationship with differences in the confounder.

Adjustment can isolate comparison among units with similar confounder profiles under appropriate identification assumptions.

## Precision variables

In randomized experiments, a baseline variable may be independent of treatment by design yet strongly predictive of outcome.

Adjustment can improve precision without correcting confounding.

## Mediators

If treatment causes $M$ which causes outcome, adjusting for $M$ changes the question.

A total effect and a direct-effect-like contrast are not the same estimand.

## Colliders

Conditioning on a common effect of exposure and another outcome cause can open a noncausal path.

This can create bias where none existed marginally.

Therefore automatic stepwise “control for all covariates” strategies are scientifically unsafe.

## Conditional versus marginal effects

A coefficient is conditional on modeled covariates.

A marginal effect averages over a population covariate distribution.

For linear additive models without interaction, some contrasts coincide conveniently.

In nonlinear models such as logistic regression, conditional and marginal effects can differ even without confounding.

## Standardization

To report a population-average contrast, fit a conditional model and predict each person under alternative exposure settings.

Average those predictions.

This separates the regression model from the ultimate estimand.

## Sensitivity

If the adjusted coefficient changes substantially after adding a covariate, investigate why.

Possible explanations include confounding, suppression, nonlinearity, interaction, measurement error, selection or pure sampling variability.

Coefficient change alone does not diagnose the causal structure.
  $mat_deep_v2_adjusted_coefficient_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_adjusted_coefficient_1400$
## Advanced problem set

### 1. FWL

What are the three operational steps of FWL?

**Solution.** Regress $X$ on $Z$ and retain residuals; regress $Y$ on $Z$ and retain residuals; regress residualized $Y$ on residualized $X$.

### 2. Bias sign

If omitted $Z$ has $\beta_2>0$ and $\operatorname{Cov}(X,Z)<0$, what direction is the omitted-variable bias?

**Solution.** Negative, because the bias term is their product divided by positive $\operatorname{Var}(X)$.

### 3. Collider

Why can adjustment create bias?

**Solution.** Conditioning on a common effect can induce association between its causes, opening a noncausal path from exposure to outcome.

### 4. Precision variable

Can adjustment be useful in a randomized trial even without confounding?

**Solution.** Yes. A strong baseline outcome predictor can reduce residual variance and improve precision.

### 5. Marginalization

How can one obtain a population-average risk or mean contrast from a conditional regression model?

**Solution.** Predict each subject's outcome under each exposure setting and average predictions over the target covariate distribution.
  $mat_deep_v2_adjusted_coefficient_1400$,
  1400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='adjusted-coefficient';


-- ===== multicollinearity =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Exact versus near multicollinearity and identifiability',
  $mat_deep_v2_multicollinearity_100$
Exact multicollinearity occurs when some nonzero vector $a$ satisfies

$$
Xa=0.
$$

Then columns of $X$ are linearly dependent and the coefficient vector is not uniquely identified.

Near multicollinearity means there are directions $a$ for which

$$
\|Xa\|
$$

is very small relative to $\|a\|$. Coefficients are technically identifiable but weakly determined by the data.

This distinction matters: exact collinearity is an algebraic identification failure; near collinearity is an information/precision problem.
  $mat_deep_v2_multicollinearity_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Variance inflation factor in the two-predictor model',
  $mat_deep_v2_multicollinearity_200$
For standardized predictors $X_1$ and $X_2$ with correlation $\rho$, the design cross-product matrix is proportional to

$$
\begin{pmatrix}
1 & \rho\\
\rho & 1
\end{pmatrix}.
$$

Its inverse is proportional to

$$
\frac{1}{1-\rho^2}
\begin{pmatrix}
1 & -\rho\\
-\rho & 1
\end{pmatrix}.
$$

Thus coefficient variances contain the factor

$$
\frac{1}{1-\rho^2}.
$$

More generally, if $R_j^2$ is obtained by regressing predictor $X_j$ on all other predictors,

$$
VIF_j
=
\frac{1}{1-R_j^2}.
$$

![VIF curve](/academic/correlation-regression/vif.svg)

As $R_j^2\to1$, the information unique to $X_j$ vanishes and its variance inflates without bound.
  $mat_deep_v2_multicollinearity_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Eigenvalues, singular values and condition numbers',
  $mat_deep_v2_multicollinearity_300$
Let the singular value decomposition be

$$
X=UDV^\top,
$$

where diagonal entries of $D$ are singular values

$$
d_1\ge\cdots\ge d_k\ge0.
$$

Then

$$
X^\top X
=
VD^2V^\top.
$$

Small singular values correspond to nearly unsupported linear combinations of coefficients.

A condition number such as

$$
\kappa=\frac{d_1}{d_k}
$$

measures numerical sensitivity.

The eigenvector associated with a tiny eigenvalue identifies the coefficient direction that is poorly informed. This perspective is richer than examining pairwise correlations because multicollinearity can involve combinations of several predictors even when no pair is extremely correlated.
  $mat_deep_v2_multicollinearity_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'explanation',
  'Why multicollinearity increases uncertainty without automatically creating bias',
  $mat_deep_v2_multicollinearity_400$
Under the classical zero-conditional-mean assumption,

$$
E(\hat\beta\mid X)=\beta
$$

regardless of how correlated the columns of $X$ are, provided full rank holds.

Collinearity changes

$$
(X^\top X)^{-1},
$$

and therefore the covariance of $\hat\beta$.

Consequences include:

- large standard errors;
- unstable coefficient signs across nearby samples;
- strong sensitivity to small data perturbations;
- difficulty attributing shared predictive information to one variable;
- relatively stable fitted values despite unstable individual coefficients.

Thus “multicollinearity biases OLS” is usually wrong. The main classical problem is lack of precision and interpretability.
  $mat_deep_v2_multicollinearity_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Diagnostics and why universal VIF cutoffs are poor practice',
  $mat_deep_v2_multicollinearity_500$
Common diagnostics include:

- VIF and tolerance;
- condition numbers;
- eigenvalue decomposition;
- coefficient sensitivity to perturbation;
- correlation matrices;
- variance-decomposition proportions.

A VIF of 5 or 10 is not a universal scientific law. Whether collinearity is problematic depends on the goal.

For prediction, correlated predictors may be acceptable if out-of-sample performance is stable.

For estimating the unique effect of one predictor, collinearity may be devastating because the data contain little unique variation.

For causal analysis, dropping an essential confounder solely to reduce VIF can increase bias even as standard errors shrink.
  $mat_deep_v2_multicollinearity_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Remedies: centering, reparameterisation, ridge and principal components',
  $mat_deep_v2_multicollinearity_600$
### Centering

Centering can reduce nonessential correlation between a variable and interaction/polynomial terms. It does not create new information if two underlying predictors are genuinely redundant.

### Reparameterisation

Scientifically meaningful combinations, such as total dose and composition contrast, can replace nearly redundant raw variables.

### Ridge

Ridge uses

$$
(X^\top X+\lambda I)^{-1}
$$

and stabilizes weak eigen-directions by shrinkage. It changes the estimation target through bias.

### Principal-components regression

PCR rotates predictors into orthogonal principal components and may discard low-variance components. But low predictor variance does not necessarily mean low outcome relevance.

Every remedy encodes a different inferential goal.
  $mat_deep_v2_multicollinearity_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with solutions: multicollinearity',
  $mat_deep_v2_multicollinearity_700$
## Problem 1

If $R_j^2=0.90$, calculate VIF.

### Solution

$$
VIF=\frac1{1-.90}=10.
$$

## Problem 2

Can pairwise correlations all be moderate while severe multicollinearity exists?

### Solution

Yes. One predictor can be nearly a linear combination of several others even if no single pair is extremely correlated.

## Problem 3

Why might removing a confounder to reduce VIF be a bad causal-analysis strategy?

### Solution

The resulting estimator can become less variable but more biased because the zero-conditional-mean/identification assumptions are violated.

## Problem 4

Explain why fitted predictions can remain stable while coefficients fluctuate.

### Solution

Different coefficient combinations can produce nearly the same linear predictor in directions where design columns are highly correlated. The model predicts the shared signal well but cannot reliably allocate it among predictors.
  $mat_deep_v2_multicollinearity_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Collinearity, estimability and variance of linear contrasts',
  $mat_deep_v2_multicollinearity_800$
Even when individual coefficients are unstable, some linear combinations can be estimated precisely.

Suppose $X_1$ and $X_2$ are highly correlated. The separate coefficients $\beta_1$ and $\beta_2$ may have large variances, yet the sum

$$
\beta_1+\beta_2
$$

can be well estimated if the data strongly inform the combined direction.

For any contrast

$$
c^\top\beta,
$$

the OLS variance is

$$
\sigma^2c^\top(X^\top X)^{-1}c.
$$

Collinearity is therefore contrast-specific.

This explains why a model can estimate total effects of a grouped predictor set well while failing to allocate effects among its components.

In rank-deficient models, a contrast is estimable if it is invariant across all coefficient vectors that produce the same mean vector. Formally, $c^\top\beta$ is estimable when $c$ lies in the row space of $X$.

This classical estimability viewpoint is deeper than simply asking whether VIF exceeds a cutoff.
  $mat_deep_v2_multicollinearity_800$,
  800,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_multicollinearity_900$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_multicollinearity_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Numerical illustration: stable predictions with unstable coefficients',
  $mat_deep_v2_multicollinearity_1000$
Suppose true data are generated by

$$
Y=2+X_1+X_2+\varepsilon,
$$

but

$$
X_2=X_1+\delta
$$

where $\delta$ has very small variance.

Then the data strongly identify the combined direction $X_1+X_2$ but contain little information distinguishing which variable receives the coefficient.

Across repeated samples, estimates might look like

$$
(\hat\beta_1,\hat\beta_2)
=
(1.8,0.2),
$$

then

$$
(-0.4,2.4),
$$

then

$$
(1.1,0.9).
$$

The individual coefficients vary greatly, but their sums remain near two.

Predicted values for observations where $X_1\approx X_2$ can therefore be stable.

This is why coefficient instability and predictive instability are not equivalent.
  $mat_deep_v2_multicollinearity_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_multicollinearity_1100$
## Multicollinearity is a geometry problem

Regression separates effects by exploiting directions in predictor space.

When predictor columns nearly lie in the same direction, the data contain little information for distinguishing their coefficients.

The problem is visible in the singular values of $X$.

Large singular values correspond to well-supported directions.

Tiny singular values correspond to weakly supported contrasts.

## Why standard errors inflate

The covariance contains

$$
(X^\top X)^{-1}.
$$

Taking an inverse turns small eigenvalues of $X^\top X$ into large eigenvalues.

Thus uncertainty explodes in poorly supported coefficient directions.

## VIF

For predictor $X_j$,

$$
VIF_j=\frac{1}{1-R_j^2},
$$

where $R_j^2$ comes from regressing that predictor on the others.

The formula quantifies how much variance is inflated relative to an orthogonal design.

But it is not a universal decision threshold.

## Interpretation versus prediction

If two biomarkers measure almost the same latent process, their individual coefficients may be unstable.

The combined predicted signal can still be stable.

This is why multicollinearity can be serious for scientific attribution but modest for prediction.

## Remedies depend on purpose

Dropping a predictor is appropriate only if the resulting estimand remains scientifically meaningful.

Centering can help with nonessential collinearity induced by interactions but cannot solve true redundancy.

Ridge regularization stabilizes weak directions by shrinking coefficients.

Principal-components regression changes the coordinate system.

Bayesian priors can regularize in a probabilistically explicit way.

No remedy creates information that the design never collected.

## Experimental design perspective

The best solution is often upstream.

Choose predictor ranges, treatment combinations or sampling strata that create informative variation.

Statistical regularization cannot fully replace a well-conditioned design.
  $mat_deep_v2_multicollinearity_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_multicollinearity_1200$
## Advanced problem set

### 1. Exact dependence

If $X_3=X_1+X_2$, what happens to rank?

**Solution.** The design columns are linearly dependent, so rank drops and the corresponding coefficient representation is not unique.

### 2. VIF

If $R_j^2=.96$, compute VIF.

**Solution.**

$$
VIF=1/(1-.96)=25.
$$

### 3. Condition number

What does a tiny singular value imply?

**Solution.** Some coefficient direction changes the linear predictor very little, so the data contain weak information about that direction.

### 4. Ridge

Why can ridge stabilize estimates?

**Solution.** Adding $\lambda I$ prevents inversion from exploding in weak eigen-directions, at the price of shrinkage bias.

### 5. Scientific interpretation

Why can dropping a collinear variable be dangerous?

**Solution.** It changes the estimand and can introduce omitted-variable bias if the removed variable is needed for identification.
  $mat_deep_v2_multicollinearity_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: VIF, singular values and ridge stabilization',
  $mat_deep_v2_multicollinearity_1300$
## R

```r
set.seed(9)

n <- 200
x1 <- rnorm(n)
x2 <- x1 + rnorm(n, sd=.08)
x3 <- rnorm(n)

y <- 1 + x1 + x2 + .5*x3 + rnorm(n)

fit <- lm(y ~ x1 + x2 + x3)

summary(fit)

library(car)
vif(fit)

X <- model.matrix(fit)
svd(X)$d
kappa(X)
```

Now perturb the data slightly and refit. Compare individual coefficients and fitted values.

Ridge:

```r
library(glmnet)

Xg <- model.matrix(
  ~ x1 + x2 + x3
)[,-1]

cv <- cv.glmnet(
  Xg,
  y,
  alpha=0
)
```

## Python

```python
import numpy as np
import statsmodels.api as sm
from sklearn.linear_model import Ridge

X = np.column_stack([x1,x2,x3])
Xc = sm.add_constant(X)

fit = sm.OLS(y,Xc).fit()

singular = np.linalg.svd(
    Xc,
    compute_uv=False
)

condition = singular.max()/singular.min()

ridge = Ridge(alpha=1.0).fit(X,y)
```

The goal is to observe that ridge stabilizes weak directions while changing the estimator through shrinkage.
  $mat_deep_v2_multicollinearity_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Dummy-variable traps, compositional predictors and perfect algebraic dependence',
  $mat_deep_v2_multicollinearity_1400$
### Dummy-variable trap

For a categorical variable with levels A, B and C, including:

- intercept;
- indicator A;
- indicator B;
- indicator C

creates the identity

$$
1=I_A+I_B+I_C.
$$

The design is rank deficient.

One category must be used as a reference or another contrast constraint imposed.

### Compositional predictors

If percentages satisfy

$$
X_1+X_2+X_3=100,
$$

including all three with an intercept creates exact dependence.

Compositional-data methods may be more appropriate because changing one component necessarily changes another.

### Derived totals

Including both weight components and their exact total can create redundancy.

These examples show that multicollinearity can be caused by model coding rather than natural correlation in the sampled population.
  $mat_deep_v2_multicollinearity_1400$,
  1400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='multicollinearity';


-- ===== residual-analysis =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Errors versus residuals and the residual-maker matrix',
  $mat_deep_v2_residual_analysis_100$
The population error is

$$
\varepsilon=Y-E(Y\mid X)
$$

under a correctly specified conditional-mean model.

The fitted residual is

$$
e=Y-\hat Y.
$$

With OLS,

$$
e=(I-H)Y=MY.
$$

Because $MX=0$,

$$
e=M\varepsilon.
$$

Residuals are therefore filtered versions of the unobserved errors. They are neither independent nor identically distributed even when the original errors are.
  $mat_deep_v2_residual_analysis_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Residual covariance and leverage',
  $mat_deep_v2_residual_analysis_200$
Under homoskedastic errors,

$$
\operatorname{Var}(\varepsilon\mid X)=\sigma^2I.
$$

Since

$$
e=M\varepsilon,
$$

$$
\operatorname{Var}(e\mid X)
=
\sigma^2MM^\top.
$$

Because $M$ is symmetric and idempotent,

$$
\operatorname{Var}(e\mid X)=\sigma^2M.
$$

Thus

$$
\operatorname{Var}(e_i\mid X)
=
\sigma^2(1-h_{ii}),
$$

and for $i\neq j$,

$$
\operatorname{Cov}(e_i,e_j\mid X)
=
-\sigma^2h_{ij}.
$$

Raw residuals therefore have different variances depending on leverage.
  $mat_deep_v2_residual_analysis_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'theorem',
  'Hat-matrix leverage properties',
  $mat_deep_v2_residual_analysis_300$
The leverage of observation $i$ is

$$
h_{ii}.
$$

Because $H$ is a projection matrix,

$$
0\le h_{ii}\le1.
$$

Also,

$$
\sum_i h_{ii}
=
\operatorname{tr}(H)
=
\operatorname{rank}(H)
=
k.
$$

Hence average leverage is

$$
k/n.
$$

An observation has high leverage when its predictor vector is unusual relative to the design cloud.

![Leverage point](/academic/correlation-regression/leverage.svg)

Leverage is about the **predictors**, not the outcome residual. A point can have enormous leverage while lying almost exactly on the fitted regression surface.
  $mat_deep_v2_residual_analysis_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Residual plots as targeted model criticism',
  $mat_deep_v2_residual_analysis_400$
### Residual versus fitted

Curvature suggests mean misspecification.

![Residual curvature](/academic/correlation-regression/residual-curvature.svg)

A fan shape suggests heteroskedasticity.

Clusters can indicate omitted categorical structure.

### Residual versus predictor

This can reveal misspecification tied to one predictor even when the global fitted-value plot is ambiguous.

### Q-Q plot

This is relevant to the shape of the error distribution, especially exact small-sample Gaussian inference. It is not a universal test of whether regression is valid.

### Time/order plot

Patterns across observation order can reveal serial dependence, drift or batch effects.

Diagnostics should be linked to specific assumptions rather than summarized as “the residuals look normal.”
  $mat_deep_v2_residual_analysis_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Standardized, internally studentized and externally studentized residuals',
  $mat_deep_v2_residual_analysis_500$
Because

$$
\operatorname{Var}(e_i\mid X)=\sigma^2(1-h_{ii}),
$$

a leverage-adjusted residual is

$$
r_i
=
\frac{e_i}
{s\sqrt{1-h_{ii}}}.
$$

This is an internally studentized residual because $s$ is estimated using all observations including $i$.

For externally studentized residuals, estimate variance after deleting observation $i$:

$$
t_i
=
\frac{e_i}
{s_{(i)}\sqrt{1-h_{ii}}}.
$$

Under Gaussian linear-model assumptions, externally studentized residuals have an exact t-related distribution, making them useful for formal outlier assessment.

The distinction matters because an extreme observation can inflate the full-sample variance estimate and partially mask its own unusualness.
  $mat_deep_v2_residual_analysis_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Cook''s distance and coefficient influence',
  $mat_deep_v2_residual_analysis_600$
Influence combines residual size and leverage.

Cook's distance can be written

$$
D_i
=
\frac{
(\hat\beta-\hat\beta_{(i)})^\top X^\top X(\hat\beta-\hat\beta_{(i)})
}{
ks^2
}.
$$

An equivalent expression is

$$
D_i
=
\frac{e_i^2}{ks^2}
\frac{h_{ii}}{(1-h_{ii})^2}.
$$

A large residual alone is not sufficient for strong influence; leverage amplifies the effect of changing one case.

DFBETAs focus on how deletion changes a particular coefficient:

$$
DFBETA_{ij}
=
\frac{
\hat\beta_j-\hat\beta_{j(i)}
}{
SE_{(i)}(\hat\beta_j)
}.
$$

These are diagnostic measures, not automatic deletion rules.
  $mat_deep_v2_residual_analysis_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Added-variable plots, partial residuals and sensitivity analysis',
  $mat_deep_v2_residual_analysis_700$
An added-variable plot for predictor $X_j$ graphs residuals from regressing $Y$ on the other predictors against residuals from regressing $X_j$ on the others.

By FWL, its slope equals the adjusted coefficient.

Partial-residual plots add back the fitted contribution of a predictor to help visualize nonlinear functional form.

Modern sensitivity analysis goes further: rather than delete an influential point automatically, report how the target estimate changes under justified perturbations, alternative specifications or robust procedures.

This is closer to scientific model criticism than a pass/fail diagnostic checklist.
  $mat_deep_v2_residual_analysis_700$,
  700,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: leverage, studentized residuals, Cook''s distance and model curvature',
  $mat_deep_v2_residual_analysis_800$
## R

```r
fit <- lm(y ~ x1 + x2, data=dat)

infl <- influence.measures(fit)
hatvalues(fit)
rstudent(fit)
cooks.distance(fit)

par(mfrow=c(2,2))
plot(fit)
```

For added-variable plots:

```r
library(car)
avPlots(fit)
```

## Python

```python
import statsmodels.api as sm

fit = sm.OLS(y,X).fit()
inf = fit.get_influence()
frame = inf.summary_frame()

frame[[
    "hat_diag",
    "student_resid",
    "cooks_d"
]]
```

### Simulation exercise

Generate

$$
Y=2+X+0.12X^2+\varepsilon
$$

but fit only a straight line. Plot residuals against fitted values. Increase $n$ while keeping curvature fixed. The systematic pattern becomes easier—not harder—to see as data accumulate.
  $mat_deep_v2_residual_analysis_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with solutions: regression diagnostics',
  $mat_deep_v2_residual_analysis_900$
## Problem 1

Why do raw residuals have smaller variance at high-leverage observations?

### Solution

$$
\operatorname{Var}(e_i\mid X)=\sigma^2(1-h_{ii}).
$$

As $h_{ii}$ increases, the fitted value uses more of observation $i$ itself, mechanically reducing its raw residual variance.

## Problem 2

Distinguish outlier, leverage and influence.

### Solution

Outlier refers to unusual outcome relative to the fitted model; leverage refers to unusual predictor configuration; influence refers to material change in fitted results if the case changes or is removed.

## Problem 3

Why is deleting every point with large Cook's distance poor practice?

### Solution

Influential points may be valid and scientifically informative. Deletion should depend on data quality, target estimand and sensitivity analysis, not a universal cutoff.

## Problem 4

What residual pattern suggests omitted nonlinearity?

### Solution

Systematic curvature around zero in residual-versus-fitted or residual-versus-predictor plots.
  $mat_deep_v2_residual_analysis_900$,
  900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'Formal deletion formulas and influence without refitting n models',
  $mat_deep_v2_residual_analysis_1000$
Many case-deletion quantities can be derived algebraically from the full fit.

For observation $i$, the deleted residual satisfies

$$
e_{(i),i}
=
\frac{e_i}{1-h_{ii}}.
$$

This shows why high leverage magnifies deletion effects.

The leave-one-out fitted value error can be computed without fitting $n$ separate models.

This identity is also central to PRESS:

$$
PRESS
=
\sum_i
\left(
\frac{e_i}{1-h_{ii}}
\right)^2.
$$

PRESS approximates leave-one-out predictive error for linear regression.

The deleted coefficient vector satisfies

$$
\hat\beta_{(i)}
=
\hat\beta
-
\frac{
(X^\top X)^{-1}x_ie_i
}{
1-h_{ii}
}.
$$

This formula shows influence explicitly:

- large residual $e_i$ increases impact;
- extreme predictor vector $x_i$ increases impact;
- leverage near one amplifies the denominator.

Cook's distance and DFBETAs are summaries of this underlying deletion geometry.
  $mat_deep_v2_residual_analysis_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Diagnostics in large samples: why every test can reject',
  $mat_deep_v2_residual_analysis_1100$
With very large $n$, formal tests of normality, homoskedasticity or functional form can detect departures that are statistically undeniable but scientifically negligible.

Conversely, with very small $n$, tests can fail to detect serious misspecification.

A better diagnostic workflow asks:

1. What assumption is relevant to the target estimand and inference?
2. How large is the departure?
3. Does it materially change coefficients, predictions or uncertainty?
4. Is the pattern systematic or driven by data-quality errors?
5. Would a different model change the scientific conclusion?

For example, slight residual non-normality may be inconsequential for a large-sample mean coefficient with robust SEs, while mild-looking nonlinear confounding can be devastating for causal interpretation.

Diagnostic importance is therefore target-dependent, not determined by a universal p-value threshold.
  $mat_deep_v2_residual_analysis_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_residual_analysis_1200$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_residual_analysis_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Integrated diagnostic case study: curvature, leverage and influence',
  $mat_deep_v2_residual_analysis_1300$
Imagine 100 observations generated from

$$
Y=2+X+0.08X^2+\varepsilon.
$$

A linear model $Y\sim X$ is fitted.

### Residual-versus-fitted plot

The plot shows a shallow U-shape. This indicates omitted curvature in the conditional mean.

### One extreme predictor value

An additional observation at $X=12$ lies close to the extrapolated linear trend. Its residual is small but its leverage is high.

### Another observation

A point near the center of the $X$ distribution has an unusually large outcome. It has a large residual but modest leverage.

Which point is more influential depends on the product of outcome discrepancy and predictor leverage.

### Model revision

Add a quadratic term:

$$
Y=\beta_0+\beta_1X+\beta_2X^2+\varepsilon.
$$

Reinspect residuals.

If the curvature disappears and the target conclusions stabilize, the revised model is better supported.

If the high-leverage point strongly changes $\hat\beta_2$, report sensitivity with and without it, verify data quality and consider whether the observed support justifies estimating curvature that far from the main data cloud.
  $mat_deep_v2_residual_analysis_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_residual_analysis_1400$
## Residual analysis is model criticism

A residual is not merely the leftover number after prediction.

It is the part of the observed response that the fitted model could not represent.

Patterns in residuals therefore reveal structure missing from the model.

## Mean structure

Curvature in residual-versus-fitted plots suggests the fitted conditional mean is too simple.

Adding polynomial terms mechanically is not the only response. Splines, transformations, interactions or a different scientific model may be appropriate.

## Variance structure

Increasing spread suggests heteroskedasticity.

But apparent variance change can also be caused by wrong mean structure. A curved mean can create a fan-like residual pattern.

## Dependence

Runs over time, subject or location can reveal correlated errors.

Independent-row standard errors then understate uncertainty.

## Distributional shape

Q-Q plots evaluate tail and shape behaviour relative to a reference distribution.

Exact Gaussian t/F theory is sensitive to distributional assumptions in small samples, while robust/asymptotic methods can reduce dependence on normality.

## Leverage and influence

Leverage is determined by predictors.

Residual size is determined by outcome discrepancy.

Influence combines both.

A high-leverage point near the regression surface can have a tiny residual but still determine the fitted slope.

A large-residual point at average predictor values can be an outlier without dominating coefficients.

## Deletion is not diagnosis

Automatic rules such as “delete Cook's D above 4/n” are not scientific reasoning.

Investigate data quality, the sampling population, whether the observation is in scope and how conclusions change under sensitivity analyses.

## Validation

Residual diagnostics assess in-sample model structure.

Predictive validation asks whether the model generalizes.

A model can have clean residuals and poor external validity if the deployment population differs from the training population.
  $mat_deep_v2_residual_analysis_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_residual_analysis_1500$
## Advanced problem set

### 1. Residual covariance

Under homoskedasticity, what is $\operatorname{Cov}(e_i,e_j\mid X)$ for $i\neq j$?

**Solution.**

$$
-\sigma^2h_{ij}.
$$

Residuals are generally correlated even when original errors are independent.

### 2. Average leverage

A model has 6 coefficients and $n=120$. What is average leverage?

**Solution.**

$$
6/120=0.05.
$$

### 3. PRESS

Why can leave-one-out residuals be computed as $e_i/(1-h_{ii})$?

**Solution.** Case-deletion algebra for linear regression gives this exact relationship, so refitting every model is unnecessary.

### 4. High leverage, small residual

Can such a point be influential?

**Solution.** Yes. Its predictor configuration strongly affects the fitted surface; small outcome perturbations can change coefficients materially.

### 5. Q-Q plot

Does a non-normal Q-Q plot prove OLS coefficients are biased?

**Solution.** No. Bias is driven by the conditional mean/exogeneity assumption, not error normality.
  $mat_deep_v2_residual_analysis_1500$,
  1500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='residual-analysis';


-- ===== heteroskedasticity =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'definition',
  'Heteroskedasticity and the general linear-model covariance',
  $mat_deep_v2_heteroskedasticity_100$
Heteroskedasticity means

$$
\operatorname{Var}(\varepsilon_i\mid X)
$$

is not constant across observations.

In matrix notation,

$$
\operatorname{Var}(\varepsilon\mid X)=\Omega
$$

with unequal diagonal entries even if off-diagonal covariances are zero.

The classical homoskedastic model is the special case

$$
\Omega=\sigma^2I.
$$

![Heteroskedastic residual pattern](/academic/correlation-regression/heteroskedasticity.svg)

A fan-shaped residual pattern is one visual signature, but variance can depend on predictors in many forms.
  $mat_deep_v2_heteroskedasticity_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'proof',
  'Why heteroskedasticity does not by itself bias OLS',
  $mat_deep_v2_heteroskedasticity_200$
Recall

$$
\hat\beta
=
\beta+(X^\top X)^{-1}X^\top\varepsilon.
$$

If

$$
E(\varepsilon\mid X)=0,
$$

then regardless of $\Omega$,

$$
E(\hat\beta\mid X)
=
\beta.
$$

No constant-variance assumption appears in this expectation calculation.

Therefore heteroskedasticity alone is not a source of OLS coefficient bias.

However, if the variance pattern is a symptom of omitted mean structure, selection or measurement problems, zero conditional mean may also fail. One must distinguish heteroskedasticity itself from broader misspecification.
  $mat_deep_v2_heteroskedasticity_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Correct OLS covariance under heteroskedasticity',
  $mat_deep_v2_heteroskedasticity_300$
Using

$$
\hat\beta-\beta
=
(X^\top X)^{-1}X^\top\varepsilon,
$$

the conditional covariance is

$$
\operatorname{Var}(\hat\beta\mid X)
=
(X^\top X)^{-1}
X^\top\Omega X
(X^\top X)^{-1}.
$$

The classical formula

$$
\sigma^2(X^\top X)^{-1}
$$

is obtained only when

$$
\Omega=\sigma^2I.
$$

If we estimate uncertainty using the classical formula when variance is heterogeneous, standard errors, t statistics and confidence intervals can be systematically wrong even when coefficient point estimates remain centered correctly.
  $mat_deep_v2_heteroskedasticity_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'HC0–HC3 sandwich estimators and leverage corrections',
  $mat_deep_v2_heteroskedasticity_400$
A basic heteroskedasticity-consistent estimator replaces unknown error variances by squared residuals:

$$
\widehat V_{HC0}
=
(X^\top X)^{-1}
X^\top
\operatorname{diag}(e_i^2)
X
(X^\top X)^{-1}.
$$

HC1 multiplies by a degrees-of-freedom factor.

HC2 uses

$$
\frac{e_i^2}{1-h_{ii}},
$$

while HC3 uses roughly

$$
\frac{e_i^2}{(1-h_{ii})^2}.
$$

HC3 provides stronger protection against leverage-induced downward bias in residual variance estimates and is often attractive in modest samples.

These are asymptotic covariance estimators. They do not change the OLS coefficient itself.
  $mat_deep_v2_heteroskedasticity_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Breusch–Pagan, White and graphical diagnostics',
  $mat_deep_v2_heteroskedasticity_500$
The Breusch–Pagan idea is to ask whether squared residuals are systematically related to predictors.

A typical implementation regresses a residual-variance proxy on candidate variance predictors and uses an asymptotic chi-square statistic.

White's test uses a richer auxiliary specification including squares and cross-products.

### Limitations

- In large samples, trivial variance departures can become statistically significant.
- In small samples, tests may have low power.
- A significant test does not tell you whether the mean model is correct.
- Variance tests do not distinguish independent heteroskedasticity from clustering or serial dependence.

Graphical diagnosis and substantive variance modelling are therefore important complements.
  $mat_deep_v2_heteroskedasticity_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'derivation',
  'Weighted least squares and generalized least squares',
  $mat_deep_v2_heteroskedasticity_600$
Suppose

$$
\operatorname{Var}(\varepsilon_i\mid X)=\frac{\sigma^2}{w_i}.
$$

Premultiply the equation by $\sqrt{w_i}$:

$$
\sqrt{w_i}Y_i
=
\sqrt{w_i}X_i^\top\beta
+
\sqrt{w_i}\varepsilon_i.
$$

The transformed errors have constant variance $\sigma^2$.

OLS on the transformed data is weighted least squares, minimizing

$$
\sum_iw_i(Y_i-X_i^\top\beta)^2.
$$

More generally, if covariance is $\Omega$, choose a matrix $C$ such that

$$
C^\top C=\Omega^{-1}.
$$

OLS on $CY=CX\beta+C\varepsilon$ yields GLS:

$$
\hat\beta_{GLS}
=
(X^\top\Omega^{-1}X)^{-1}
X^\top\Omega^{-1}Y.
$$

When the variance model is correct, GLS can be more efficient than OLS.
  $mat_deep_v2_heteroskedasticity_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'edge_case',
  'Robust SEs do not fix clustering, serial correlation or mean misspecification',
  $mat_deep_v2_heteroskedasticity_700$
Three problems are often confused.

### Independent heteroskedasticity

Variance differs by observation but errors are conditionally uncorrelated. HC estimators target this case.

### Cluster dependence

Errors within a subject, school, hospital or geographic unit are correlated. Cluster-robust covariance must aggregate score contributions at the cluster level.

### Serial correlation

Errors across time are dependent. HAC estimators or explicit time-series covariance models may be required.

### Wrong conditional mean

If the fitted mean function is wrong, robust SEs do not repair the coefficient estimand or functional-form bias.

Thus “use robust standard errors” is not a universal regression fix.
  $mat_deep_v2_heteroskedasticity_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'computational_example',
  'R and Python lab: compare classical, HC3 and weighted inference',
  $mat_deep_v2_heteroskedasticity_800$
## R

```r
set.seed(8)

n <- 400
x <- runif(n,0,10)
sd_i <- .5 + .25*x
y <- 2 + 1.5*x + rnorm(n,sd=sd_i)

fit <- lm(y ~ x)

summary(fit)

library(sandwich)
library(lmtest)

coeftest(fit, vcov = vcovHC(fit, type="HC3"))

# If the variance structure is approximately known:
w <- 1/(sd_i^2)
fit_wls <- lm(y ~ x, weights=w)
summary(fit_wls)
```

## Python

```python
import numpy as np
import statsmodels.api as sm

rng=np.random.default_rng(8)

n=400
x=rng.uniform(0,10,n)
sd=.5+.25*x
y=2+1.5*x+rng.normal(scale=sd,size=n)

X=sm.add_constant(x)

ols=sm.OLS(y,X).fit()
hc3=ols.get_robustcov_results(cov_type="HC3")
wls=sm.WLS(y,X,weights=1/sd**2).fit()

print(ols.summary())
print(hc3.summary())
print(wls.summary())
```

The point estimate from OLS and HC3 is identical; only uncertainty changes. WLS also changes the point estimate because it changes the objective function.
  $mat_deep_v2_heteroskedasticity_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Mastery problems with solutions: heteroskedasticity',
  $mat_deep_v2_heteroskedasticity_900$
## Problem 1

Under what condition does heteroskedasticity leave OLS unbiased?

### Solution

Zero conditional mean:

$$
E(\varepsilon\mid X)=0.
$$

## Problem 2

Write the general OLS covariance under conditional error covariance $\Omega$.

### Solution

$$
(X^\top X)^{-1}X^\top\Omega X(X^\top X)^{-1}.
$$

## Problem 3

Why might HC3 be preferable to HC0 in a modest sample with leverage?

### Solution

HC3 inflates residual variance contributions for high-leverage observations, counteracting the fact that their raw residuals are mechanically shrunk by fitting.

## Problem 4

If heteroskedasticity is correctly described by known inverse-variance weights, which procedure can improve efficiency?

### Solution

Weighted least squares, equivalently a diagonal GLS model.

## Problem 5

Do heteroskedasticity-robust SEs fix omitted-variable bias?

### Solution

No. They address covariance estimation under variance misspecification, not zero-conditional-mean failure.
  $mat_deep_v2_heteroskedasticity_900$,
  900,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'research_connection',
  'White''s sandwich as a consequence of asymptotic score variability',
  $mat_deep_v2_heteroskedasticity_1000$
OLS satisfies

$$
\sum_iX_i(Y_i-X_i^\top\hat\beta)=0.
$$

Linearize the estimating equation around the population coefficient:

$$
0
\approx
\sum_iX_i\varepsilon_i
-
\left(\sum_iX_iX_i^\top\right)(\hat\beta-\beta).
$$

Therefore

$$
\hat\beta-\beta
\approx
\left(\sum_iX_iX_i^\top\right)^{-1}
\sum_iX_i\varepsilon_i.
$$

The variance of the score sum is

$$
\sum_i
E(X_iX_i^\top\varepsilon_i^2)
$$

under independence.

Replacing expectations with empirical analogues yields the sandwich estimator.

This derivation makes clear why the “meat” contains squared residuals and why the outer matrices are inverse information-like terms.

The same logic generalizes far beyond OLS to M-estimators, generalized estimating equations and many semiparametric estimators.
  $mat_deep_v2_heteroskedasticity_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'application',
  'Choosing between transformation, HC inference, WLS and explicit variance models',
  $mat_deep_v2_heteroskedasticity_1100$
There is no single correct response to heteroskedasticity.

## Robust covariance only

Use when the mean model and coefficient estimand are satisfactory and the primary problem is uncertainty estimation. HC methods leave coefficients unchanged.

## Transformation

A log or square-root transformation can stabilize variance, improve linearity and change scientific interpretation simultaneously. It is appropriate when the transformed scale is meaningful, not merely because a diagnostic plot looks cleaner.

## Weighted least squares

Use when a credible variance function is available, for example measurement precision known from instrumentation or repeated-count variance tied to exposure time.

## Generalized linear models

If variance naturally depends on the mean because the outcome is binary, count or positive continuous, a GLM may be more coherent than forcing a constant-variance Gaussian model.

## Explicit heteroskedastic regression

One can jointly model

$$
E(Y\mid X)
$$

and

$$
\operatorname{Var}(Y\mid X).
$$

This is useful when variance itself is scientifically interesting.

The choice should follow the data-generating mechanism and target, not a generic “fix heteroskedasticity” recipe.
  $mat_deep_v2_heteroskedasticity_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'further_reading',
  'Further reading and extension pathway',
  $mat_deep_v2_heteroskedasticity_1200$
This concept sits within a larger mathematical-statistics and statistical-modelling literature. Useful advanced references include:

- A. C. Davison, *Statistical Models*.
- J. J. Faraway, *Linear Models with R*.
- C. R. Rao, *Linear Statistical Inference and Its Applications*.
- G. A. F. Seber and A. J. Lee, *Linear Regression Analysis*.
- D. A. Freedman, *Statistical Models: Theory and Practice*.
- F. E. Harrell, *Regression Modeling Strategies*.

Use references to deepen proofs, asymptotics, design implications and modelling judgement. MAT material is an independent synthesis rather than a reproduction of any university's notes.
  $mat_deep_v2_heteroskedasticity_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'worked_example',
  'Worked comparison of classical and robust uncertainty',
  $mat_deep_v2_heteroskedasticity_1300$
Suppose a fitted slope is

$$
\hat\beta_1=1.20.
$$

The classical homoskedastic SE is

$$
0.18,
$$

while HC3 gives

$$
0.31.
$$

The point estimate does not change.

### Classical interval

Using an approximate 1.96 multiplier,

$$
1.20\pm1.96(0.18)
=
[0.847,\ 1.553].
$$

### HC3 interval

$$
1.20\pm1.96(0.31)
=
[0.592,\ 1.808].
$$

The robust interval is substantially wider.

The scientific conclusion should not be “HC3 made the effect weaker.” The estimated slope is unchanged. What changed is our estimate of sampling uncertainty after relaxing the constant-variance assumption.

If a well-justified WLS model yields a different coefficient, that is because the estimation criterion now gives different observations different weights.
  $mat_deep_v2_heteroskedasticity_1300$,
  1300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_deep_v2_heteroskedasticity_1400$
## Variance is part of the model

A regression model is not only a statement about

$$
E(Y\mid X).
$$

It also makes, explicitly or implicitly, claims about

$$
\operatorname{Var}(Y\mid X).
$$

Homoskedastic OLS assumes that conditional error variance is constant.

Heteroskedasticity means uncertainty changes across predictor configurations.

## Why coefficient estimates can survive

OLS minimizes squared residuals without using a variance model.

If the conditional mean is correct and errors have zero conditional mean, coefficients remain centered correctly.

The efficiency and covariance calculations change.

## Why conventional SEs fail

Under general variance

$$
\Omega,
$$

the OLS covariance is the sandwich form with $X^\top\Omega X$ in the middle.

Replacing this by $\sigma^2X^\top X$ is wrong if variances differ.

Confidence intervals can be too narrow or too wide depending on the design and variance pattern.

## Robust covariance

HC estimators estimate the unknown middle matrix from residuals.

HC2 and HC3 specifically recognize that high-leverage observations have artificially shrunken raw residuals.

Robust covariance is often a strong default for independent cross-sectional data, but it is not magic.

## Model the variance when useful

If variance grows approximately with the square of a mean, a log transform may produce a more coherent scale.

If measurement precision is known, inverse-variance weighting can improve efficiency.

If the outcome is inherently binary or count-valued, a GLM can model a mean-variance relationship directly.

## Dependence is different

Cluster correlation and serial correlation are off-diagonal covariance phenomena.

HC0–HC3 primarily address unequal diagonal variances under independent observations.

Use cluster-robust, HAC or explicit covariance models when dependence is present.

## Reporting

A strong report says what was observed, what inferential method was used, and what changed.

For example:

> Residual spread increased with fitted values. Coefficient estimates were therefore reported with HC3 heteroskedasticity-consistent standard errors; point estimates were unchanged but uncertainty increased.

This is more informative than stating only that “heteroskedasticity was corrected.”
  $mat_deep_v2_heteroskedasticity_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select c.id,
  'exam_strategy',
  'Extended mastery set with worked solutions',
  $mat_deep_v2_heteroskedasticity_1500$
## Advanced problem set

### 1. Expectation

Why does unequal variance not appear in the proof of OLS unbiasedness?

**Solution.** The proof uses only $E(\varepsilon\mid X)=0$. Variance enters the covariance calculation, not the conditional mean.

### 2. HC methods

What remains identical between conventional OLS and HC3 output?

**Solution.** Coefficient point estimates and fitted values. The covariance matrix, SEs, tests and intervals change.

### 3. WLS

If observation variance is proportional to $v_i$, what weights are natural?

**Solution.** Inverse-variance weights proportional to $1/v_i$.

### 4. Cluster dependence

Why is HC3 not enough for repeated observations on the same patient?

**Solution.** Repeated observations create off-diagonal covariance. HC3 addresses heteroskedasticity under row independence, not within-patient correlation.

### 5. Mean misspecification

Can robust SEs repair an omitted quadratic term?

**Solution.** No. They change uncertainty estimation, not the fitted conditional mean.
  $mat_deep_v2_heteroskedasticity_1500$,
  1500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Deep chapter treatment with proofs, derivations, applications, computational verification, failure modes and mastery.',
  'Undergraduate foundations through MSc and research-level statistical modelling.',
  'Probability, estimation, hypothesis testing, matrix algebra and prior regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Correlation & Regression. University-level chapter treatment spanning mathematical statistics, linear-model theory, computation and research practice. Independent MAT material; not affiliated with or endorsed by Harvard University, the University of Oxford, or any other university.'
from public.academic_concepts c
where c.slug='heteroskedasticity';

commit;
