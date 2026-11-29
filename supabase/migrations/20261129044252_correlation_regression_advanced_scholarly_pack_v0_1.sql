-- ============================================================
-- MAT CORRELATION & REGRESSION — ADVANCED SCHOLARLY PACK v0.1
-- Variable-depth design: 96 objectives · 140 scholarly blocks
-- BSc regression foundations -> MSc linear models -> research diagnostics
-- Includes 10 bespoke SVG visualisations
-- ============================================================

-- All new academic content is intentionally inserted as draft.
-- Visual assets expected under public/academic/correlation-regression/

-- ============================================================
-- LEARNING OBJECTIVES
-- ============================================================

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define population and sample Pearson correlation and relate correlation to covariance and standardized variables.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute and interpret Pearson correlation from raw data and summary statistics.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove invariance of correlation to positive location-scale changes and sign reversal under negative scaling.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish linear association from general dependence and recognise nonlinear relationships with near-zero correlation.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess sensitivity of Pearson correlation to outliers, leverage and restricted range.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the relationship between Pearson correlation and the simple-regression slope.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Fisher''s z transformation and sampling theory for correlation inference.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish correlation from agreement, causation and conditional association.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect correlation matrices to covariance geometry, multivariate modelling and positive semidefiniteness.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'pearson-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define Spearman rank correlation as Pearson correlation of ranks.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute Spearman correlation with and without ties.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret Spearman correlation as a measure of monotone rather than strictly linear association.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain invariance to strictly monotone transformations.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare Pearson and Spearman correlation under nonlinearity, outliers and heavy tails.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Spearman correlation to copulas and rank-based dependence.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use permutation or asymptotic inference for Spearman correlation.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise limitations caused by ties, discrete variables and non-monotone dependence.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'spearman-correlation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Formulate the simple and multiple linear regression models in conditional-mean and matrix notation.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive OLS estimators from minimisation of residual sum of squares.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the normal equations and residual orthogonality properties.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret OLS geometrically as orthogonal projection onto the column space of the design matrix.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the simple-regression formulas for slope and intercept.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Establish the decomposition SST = SSR + SSE under an intercept model.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute fitted values, residuals, leverage and R-squared.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the matrix estimator beta-hat = (X''X)^(-1)X''Y under full column rank.',
  'analyse',
  80
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'State the assumptions needed for unbiasedness, Gauss-Markov efficiency and exact normal-theory inference.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect OLS to maximum likelihood under Gaussian errors.',
  'analyse',
  100
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise rank deficiency, omitted-variable bias and model misspecification as distinct issues.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect least squares to weighted least squares, GLS, ridge regression and modern optimisation.',
  'evaluate',
  120
from public.academic_concepts c
where c.slug = 'least-squares'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret the regression intercept as the conditional mean when all predictors equal zero.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the simple-regression intercept estimator b0 = ybar - b1 xbar.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why the fitted line with an intercept passes through (xbar,ybar).',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess whether X=0 lies in the observed or scientifically meaningful range.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug = 'regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use centering to create an interpretable intercept at a chosen reference value.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret intercepts with categorical and multiple predictors.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish statistical necessity of an intercept from scientific meaning and understand consequences of forcing regression through the origin.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'regression-intercept'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret the slope as change in conditional mean per unit predictor increase under a linear model.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive b1 = Sxy/Sxx and connect it to covariance and correlation.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain slope units and transformations under rescaling of X and Y.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish marginal slope, adjusted slope and causal effect.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive standard errors, confidence intervals and t tests for a simple-regression slope.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect the slope test to the Pearson-correlation test in simple regression.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret slopes with interactions, nonlinear terms and transformed predictors.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise regression dilution from measurement error in X.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect slope estimates to local linear approximations and scientific effect scales.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'regression-slope'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Treat OLS coefficients as random estimators conditional on or jointly with the design matrix.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive conditional expectation and variance of OLS under the classical linear model.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove unbiasedness under zero conditional mean.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'State and interpret the Gauss-Markov theorem.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive Var(beta-hat|X)=sigma^2(X''X)^(-1).',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the unbiased residual variance estimator and its degrees of freedom.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Establish exact Gaussian sampling distributions for coefficient estimators and t/F statistics.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish fixed-X, random-X and conditional inference perspectives.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive omitted-variable bias in simple algebraic form.',
  'analyse',
  90
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain consistency and asymptotic normality under weaker conditions than exact normality.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use robust sandwich covariance when homoskedasticity fails.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect OLS sampling theory to M-estimation and influence-function ideas.',
  'evaluate',
  120
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret an adjusted coefficient conditionally on other model covariates.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use the Frisch-Waugh-Lovell theorem to derive a partial regression coefficient.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish marginal and conditional associations and explain why coefficients can change after adjustment.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise confounding, mediation and collider adjustment as different causal structures.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret coefficients with continuous, categorical and indicator-coded covariates.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand partial R-squared and incremental sums of squares.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret adjusted coefficients in the presence of interactions and nonlinear terms.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish covariate adjustment for precision from covariate adjustment for identification.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect adjusted regression to projection geometry and residualization.',
  'analyse',
  90
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess transportability and conditional-vs-population interpretation of adjusted effects.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define exact and near multicollinearity in terms of linear dependence among design-matrix columns.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use VIF, tolerance and condition indices to diagnose collinearity.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive how predictor correlation inflates coefficient variances.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why multicollinearity affects precision and stability without necessarily biasing OLS under exogeneity.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish structural collinearity from data-limited collinearity.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use centering and reparameterisation appropriately while understanding what they do and do not fix.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess ridge regression, principal-components regression and variable-combination strategies.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect collinearity to eigenvalues of X''X and numerical conditioning.',
  'analyse',
  80
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret coefficients cautiously when predictors encode nearly redundant scientific contrasts.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'multicollinearity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define raw, standardized, studentized and deleted residuals.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use residual-versus-fitted and residual-versus-predictor plots to assess model form.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why residuals have non-constant variance even under homoskedastic errors because of leverage.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Q-Q plots to assess normal-theory assumptions for small-sample inference.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define leverage through the hat matrix and relate leverage to design geometry.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Cook''s distance, DFBETAs and related measures to assess influence.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish outliers, high-leverage points and influential observations.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Diagnose nonlinearity, dependence and variance misspecification rather than treating residual plots as normality checks only.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand externally studentized residual distributions under Gaussian models.',
  'analyse',
  90
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect residual diagnostics to model revision, validation and sensitivity analysis.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'residual-analysis'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define heteroskedasticity as non-constant conditional error variance.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Show why OLS coefficients can remain unbiased under exogeneity while conventional homoskedastic standard errors fail.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise heteroskedasticity in residual plots and scale-location plots.',
  'apply',
  30
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Breusch-Pagan and White-type tests cautiously as formal diagnostics.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the sandwich covariance form for OLS under heteroskedasticity.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare HC0, HC1, HC2 and HC3 standard-error corrections.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use weighted least squares when the variance function is substantively modelled.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect heteroskedasticity to GLS and efficiency.',
  'analyse',
  80
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish heteroskedasticity from nonlinearity, clustering and serial correlation.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess transformations, variance models and robust inference as alternative responses to heteroskedasticity.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- PEARSON-CORRELATION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Pearson correlation: population and sample definitions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Pearson correlation: population and sample definitions',
  $mat_reg_pearson_correlation_100$
For random variables $X$ and $Y$ with finite positive variances, the population Pearson correlation is

$$
\rho_{XY}
=
\frac{\operatorname{Cov}(X,Y)}
{\sigma_X\sigma_Y}.
$$

The sample Pearson correlation is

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

Correlation is dimensionless and lies between $-1$ and $1$ by the Cauchy-Schwarz inequality.
  $mat_reg_pearson_correlation_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pearson correlation: population and sample definitions'
  );

-- ------------------------------------------------------------
-- 110 · Correlation as standardized covariance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Correlation as standardized covariance',
  $mat_reg_pearson_correlation_110$
Define standardized variables

$$
Z_X=\frac{X-\mu_X}{\sigma_X},
\qquad
Z_Y=\frac{Y-\mu_Y}{\sigma_Y}.
$$

Then

$$
E(Z_X)=E(Z_Y)=0
$$

and

$$
\rho_{XY}
=
E(Z_XZ_Y).
$$

Thus correlation is covariance after both variables have been placed on standard-deviation scales.
  $mat_reg_pearson_correlation_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Correlation as standardized covariance'
  );

-- ------------------------------------------------------------
-- 120 · Why absolute correlation cannot exceed one
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Why absolute correlation cannot exceed one',
  $mat_reg_pearson_correlation_120$
Cauchy-Schwarz gives

$$
[E(UV)]^2
\le
E(U^2)E(V^2).
$$

Take

$$
U=X-\mu_X,
\qquad
V=Y-\mu_Y.
$$

Then

$$
\operatorname{Cov}(X,Y)^2
\le
\sigma_X^2\sigma_Y^2,
$$

so

$$
|\rho_{XY}|\le1.
$$

Equality occurs when the centred variables are linearly dependent almost surely.
  $mat_reg_pearson_correlation_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Provide a rigorous proof of a structural property.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why absolute correlation cannot exceed one'
  );

-- ------------------------------------------------------------
-- 130 · Correlation measures linear association, not general dependence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Correlation measures linear association, not general dependence',
  $mat_reg_pearson_correlation_130$
If

$$
Y=X^2
$$

and $X$ has a symmetric distribution around zero, then $X$ and $Y$ are strongly dependent but may have

$$
\operatorname{Cov}(X,Y)=0.
$$

Hence

$$
\rho=0
$$

does not imply independence.

For jointly Gaussian variables, however, zero covariance does imply independence. This is a special Gaussian property.
  $mat_reg_pearson_correlation_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Correlation measures linear association, not general dependence'
  );

-- ------------------------------------------------------------
-- 140 · Location-scale transformations and units
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Location-scale transformations and units',
  $mat_reg_pearson_correlation_140$
For constants $a,c\ne0$,

$$
\operatorname{Corr}(aX+b,cY+d)
=
\operatorname{sign}(ac)\operatorname{Corr}(X,Y).
$$

Adding constants does not affect correlation.

Positive rescaling leaves it unchanged.

Negative rescaling reverses its sign.

This invariance explains why correlation is unit-free.
  $mat_reg_pearson_correlation_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Location-scale transformations and units'
  );

-- ------------------------------------------------------------
-- 150 · Pearson correlation and simple-regression slope
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Pearson correlation and simple-regression slope',
  $mat_reg_pearson_correlation_150$
In simple regression with an intercept,

$$
\hat\beta_1
=
\frac{S_{XY}}{S_{XX}}.
$$

Because

$$
r=\frac{S_{XY}}{\sqrt{S_{XX}S_{YY}}},
$$

we obtain

$$
\hat\beta_1
=
r\frac{s_Y}{s_X}.
$$

Thus correlation is the regression slope expressed on standardized-variable scales.
  $mat_reg_pearson_correlation_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pearson correlation and simple-regression slope'
  );

-- ------------------------------------------------------------
-- 160 · Inference for correlation and Fisher z transformation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Inference for correlation and Fisher z transformation',
  $mat_reg_pearson_correlation_160$
Under bivariate normal sampling, Fisher's transform

$$
z_r
=
\frac12
\log\left(
\frac{1+r}{1-r}
\right)
$$

is approximately normal with variance

$$
\frac1{n-3}.
$$

This transformation stabilizes variance and supports approximate confidence intervals for $\rho$.
  $mat_reg_pearson_correlation_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Inference for correlation and Fisher z transformation'
  );

-- ------------------------------------------------------------
-- 170 · Correlation matrices and positive semidefiniteness
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Correlation matrices and positive semidefiniteness',
  $mat_reg_pearson_correlation_170$
For standardized random vector $Z$, the correlation matrix is

$$
R=E(ZZ^\top).
$$

For any vector $a$,

$$
a^\top Ra
=
E[(a^\top Z)^2]\ge0.
$$

Therefore every valid correlation matrix is positive semidefinite.

Arbitrary pairwise correlations cannot always coexist in a coherent multivariate distribution.
  $mat_reg_pearson_correlation_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Correlation matrices and positive semidefiniteness'
  );

-- ------------------------------------------------------------
-- 180 · Outliers, leverage and restricted range
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Outliers, leverage and restricted range',
  $mat_reg_pearson_correlation_180$
Pearson correlation can change dramatically because of a single high-leverage point.

Restriction of range also tends to attenuate observed correlation because the available variability in one variable is reduced.

A strong correlation in a selected sample may therefore differ from the population correlation even without measurement error.
  $mat_reg_pearson_correlation_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Clarify a failure mode where standard interpretations or formulas break down.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Outliers, leverage and restricted range'
  );

-- ------------------------------------------------------------
-- 190 · Correlation is not agreement or causation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Correlation is not agreement or causation',
  $mat_reg_pearson_correlation_190$
Two measurement methods can have nearly perfect correlation while differing systematically by a constant or scale factor.

Likewise, correlation can arise from common causes, selection or trends.

Correlation answers a narrow question about linear association; it does not establish interchangeability of measurements or causal effect.
  $mat_reg_pearson_correlation_190$,
  190,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Correlation is not agreement or causation'
  );

-- ------------------------------------------------------------
-- 200 · Pearson correlation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Pearson correlation in R and Python',
  $mat_reg_pearson_correlation_200$
## R

```r
cor(x, y, method = "pearson")
cor.test(x, y, method = "pearson")
```

## Python

```python
from scipy.stats import pearsonr

r, p = pearsonr(x, y)
```

Inference should be accompanied by a scatterplot and assessment of influential observations.
  $mat_reg_pearson_correlation_200$,
  200,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pearson correlation in R and Python'
  );

-- ------------------------------------------------------------
-- 210 · Graphical intuition: correlation summarises linear orientation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: correlation summarises linear orientation',
  $mat_reg_pearson_correlation_210$
![Scatterplot illustrating linear association measured by Pearson correlation](/academic/correlation-regression/pearson-correlation.svg)

A tight elongated cloud around a straight line produces large $|r|$.

A diffuse or strongly curved cloud can produce much smaller $|r|$ even when variables are related.
  $mat_reg_pearson_correlation_210$,
  210,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: correlation summarises linear orientation'
  );

-- ------------------------------------------------------------
-- 220 · Common errors and mastery checks: Pearson correlation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Pearson correlation',
  $mat_reg_pearson_correlation_220$
Common errors include interpreting $r$ as a slope, treating zero correlation as independence, claiming causality, ignoring outliers, and comparing correlations without considering range restriction.

### Mastery check

Correlation is standardized covariance and measures linear association on a unit-free scale.
  $mat_reg_pearson_correlation_220$,
  220,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc association measures through multivariate covariance geometry.',
  'Covariance, variance, standardization and scatterplots.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'pearson-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Pearson correlation'
  );


-- ============================================================
-- SPEARMAN-CORRELATION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Spearman correlation as Pearson correlation of ranks
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Spearman correlation as Pearson correlation of ranks',
  $mat_reg_spearman_correlation_100$
Let $R_i$ and $S_i$ be the ranks of $X_i$ and $Y_i$.

Spearman's rank correlation is

$$
\rho_s
=
\operatorname{Corr}(R,S).
$$

Without ties, an equivalent formula is

$$
\rho_s
=
1-
\frac{6\sum_i d_i^2}
{n(n^2-1)},
$$

where

$$
d_i=R_i-S_i.
$$
  $mat_reg_spearman_correlation_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Spearman correlation as Pearson correlation of ranks'
  );

-- ------------------------------------------------------------
-- 110 · Monotone association rather than strictly linear association
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Monotone association rather than strictly linear association',
  $mat_reg_spearman_correlation_110$
Spearman correlation is high when observations preserve rank ordering, even if the relationship is nonlinear.

A strictly increasing transformation of one variable does not change ranks.

Therefore a strong curved monotone relationship can have high Spearman correlation while Pearson correlation is lower.
  $mat_reg_spearman_correlation_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Monotone association rather than strictly linear association'
  );

-- ------------------------------------------------------------
-- 120 · Ties and average ranks
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Ties and average ranks',
  $mat_reg_spearman_correlation_120$
With ties, identical values are commonly assigned average ranks.

The simple no-ties difference formula is then not exact.

The safest definition remains Pearson correlation applied to the rank variables themselves.
  $mat_reg_spearman_correlation_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Ties and average ranks'
  );

-- ------------------------------------------------------------
-- 130 · Invariance to strictly monotone transformations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Invariance to strictly monotone transformations',
  $mat_reg_spearman_correlation_130$
If $g$ is strictly increasing, then

$$
X_i<X_j
\iff
g(X_i)<g(X_j).
$$

Hence ranks are unchanged.

If $g$ is strictly decreasing, rank ordering reverses and the sign of Spearman correlation changes appropriately.

This gives robustness to nonlinear measurement scales.
  $mat_reg_spearman_correlation_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Provide a rigorous proof of a structural property.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Invariance to strictly monotone transformations'
  );

-- ------------------------------------------------------------
-- 140 · Pearson versus Spearman correlation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Pearson versus Spearman correlation',
  $mat_reg_spearman_correlation_140$
Pearson targets linear covariance structure.

Spearman targets monotone rank association.

Spearman is often less sensitive to extreme magnitudes because it discards spacing information, but it is not immune to influential rank patterns or data problems.

Choice should follow the scientific relationship of interest, not a mechanical normality test.
  $mat_reg_spearman_correlation_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Compare methods according to the association structure they target.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pearson versus Spearman correlation'
  );

-- ------------------------------------------------------------
-- 150 · Spearman correlation and copulas
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Spearman correlation and copulas',
  $mat_reg_spearman_correlation_150$
For continuous variables, ranks depend only on the joint copula rather than marginal measurement scales.

This connects Spearman correlation to dependence modelling.

It measures association in the probability-scale ordering structure and is therefore invariant to strictly monotone marginal transformations.
  $mat_reg_spearman_correlation_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Spearman correlation and copulas'
  );

-- ------------------------------------------------------------
-- 160 · Permutation inference for Spearman correlation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Permutation inference for Spearman correlation',
  $mat_reg_spearman_correlation_160$
Under exchangeability and a null of no association, permutation of one variable relative to the other generates a reference distribution for the rank statistic.

This yields exact or Monte Carlo permutation p-values without relying on a bivariate normal model.
  $mat_reg_spearman_correlation_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Permutation inference for Spearman correlation'
  );

-- ------------------------------------------------------------
-- 170 · Non-monotone dependence can defeat Spearman correlation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Non-monotone dependence can defeat Spearman correlation',
  $mat_reg_spearman_correlation_170$
If $Y$ is U-shaped in $X$, ranks decrease and then increase.

The opposing directions can cancel, producing a Spearman correlation near zero despite strong dependence.

Rank correlation is not a universal dependence measure.
  $mat_reg_spearman_correlation_170$,
  170,
  'draft',
  'research',
  5,
  10,
  'Clarify a failure mode where standard interpretations or formulas break down.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Non-monotone dependence can defeat Spearman correlation'
  );

-- ------------------------------------------------------------
-- 180 · When rank correlation is useful
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'When rank correlation is useful',
  $mat_reg_spearman_correlation_180$
Spearman correlation is useful for ordinal variables, monotone nonlinear relationships, heavy-tailed measurements and settings where magnitude differences are not directly comparable.

It remains a descriptive association measure rather than a causal estimator.
  $mat_reg_spearman_correlation_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'When rank correlation is useful'
  );

-- ------------------------------------------------------------
-- 190 · Spearman correlation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Spearman correlation in R and Python',
  $mat_reg_spearman_correlation_190$
## R

```r
cor(x, y, method = "spearman")
cor.test(x, y, method = "spearman", exact = FALSE)
```

## Python

```python
from scipy.stats import spearmanr

rho, p = spearmanr(x, y)
```
  $mat_reg_spearman_correlation_190$,
  190,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Spearman correlation in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: monotone curves can have strong rank correlation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: monotone curves can have strong rank correlation',
  $mat_reg_spearman_correlation_200$
![Monotone nonlinear association that Spearman correlation captures well](/academic/correlation-regression/spearman-correlation.svg)

The relationship is clearly monotone but curved.

Ranks preserve this ordering even though a straight line is not the natural model.
  $mat_reg_spearman_correlation_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: monotone curves can have strong rank correlation'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: Spearman correlation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Spearman correlation',
  $mat_reg_spearman_correlation_210$
Common errors include calling Spearman “nonparametric Pearson,” assuming it captures every nonlinear relation, ignoring ties, and interpreting rank association causally.

### Mastery check

Spearman correlation is Pearson correlation of ranks and primarily measures monotone association.
  $mat_reg_spearman_correlation_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc rank association through copula and permutation perspectives.',
  'Ranks, monotone functions and basic inference.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'spearman-correlation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Spearman correlation'
  );


-- ============================================================
-- LEAST-SQUARES
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Linear regression as a conditional-mean model
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Linear regression as a conditional-mean model',
  $mat_reg_least_squares_100$
The multiple linear model is

$$
Y=X\beta+\varepsilon,
$$

or observation-wise,

$$
Y_i=\beta_0+\beta_1X_{i1}+\cdots+\beta_pX_{ip}+\varepsilon_i.
$$

Under zero conditional mean,

$$
E(\varepsilon\mid X)=0,
$$

the conditional mean is

$$
E(Y\mid X)=X\beta.
$$

Linearity refers to linearity in the coefficients, not necessarily linearity in the raw predictors.
  $mat_reg_least_squares_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Linear regression as a conditional-mean model'
  );

-- ------------------------------------------------------------
-- 110 · The least-squares criterion
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'The least-squares criterion',
  $mat_reg_least_squares_110$
OLS chooses $\beta$ to minimise

$$
SSE(\beta)
=
(Y-X\beta)^\top(Y-X\beta).
$$

In simple regression,

$$
SSE(b_0,b_1)
=
\sum_i
(y_i-b_0-b_1x_i)^2.
$$

Squared residuals produce a differentiable convex criterion under full-rank conditions.
  $mat_reg_least_squares_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'The least-squares criterion'
  );

-- ------------------------------------------------------------
-- 120 · Normal equations from first principles
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Normal equations from first principles',
  $mat_reg_least_squares_120$
Differentiate

$$
SSE(\beta)
=
Y^\top Y-2\beta^\top X^\top Y+\beta^\top X^\top X\beta.
$$

The gradient is

$$
-2X^\top Y+2X^\top X\beta.
$$

Setting it to zero gives

$$
X^\top X\hat\beta=X^\top Y.
$$

These are the normal equations.
  $mat_reg_least_squares_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal equations from first principles'
  );

-- ------------------------------------------------------------
-- 130 · Matrix OLS estimator
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Matrix OLS estimator',
  $mat_reg_least_squares_130$
If $X$ has full column rank, then $X^\top X$ is invertible.

Therefore

$$
\hat\beta
=
(X^\top X)^{-1}X^\top Y.
$$

This is the unique least-squares minimiser.

If rank is deficient, the coefficient vector is not uniquely identified without additional constraints or generalized inverses.
  $mat_reg_least_squares_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Matrix OLS estimator'
  );

-- ------------------------------------------------------------
-- 140 · Simple-regression slope and intercept
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Simple-regression slope and intercept',
  $mat_reg_least_squares_140$
For

$$
Y_i=b_0+b_1x_i+e_i,
$$

the normal equations imply

$$
b_1
=
\frac{
\sum_i(x_i-\bar x)(y_i-\bar y)
}{
\sum_i(x_i-\bar x)^2
}
=
\frac{S_{xy}}{S_{xx}},
$$

and

$$
b_0=\bar y-b_1\bar x.
$$
  $mat_reg_least_squares_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Simple-regression slope and intercept'
  );

-- ------------------------------------------------------------
-- 150 · Residual orthogonality properties
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Residual orthogonality properties',
  $mat_reg_least_squares_150$
The normal equations imply

$$
X^\top e=0.
$$

Thus residuals are orthogonal to every column of the design matrix.

With an intercept,

$$
\sum_i e_i=0.
$$

Residuals are also orthogonal to fitted values because

$$
\hat Y=X\hat\beta
$$

lies in the column space of $X$.
  $mat_reg_least_squares_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Residual orthogonality properties'
  );

-- ------------------------------------------------------------
-- 160 · Projection geometry of OLS
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Projection geometry of OLS',
  $mat_reg_least_squares_160$
Define the hat matrix

$$
H=X(X^\top X)^{-1}X^\top.
$$

Then

$$
\hat Y=HY
$$

and

$$
e=(I-H)Y.
$$

The matrix $H$ is symmetric and idempotent:

$$
H^\top=H,
\qquad
H^2=H.
$$

OLS is therefore the orthogonal projection of $Y$ onto the column space of $X$.
  $mat_reg_least_squares_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Projection geometry of OLS'
  );

-- ------------------------------------------------------------
-- 170 · Sum-of-squares decomposition and R-squared
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Sum-of-squares decomposition and R-squared',
  $mat_reg_least_squares_170$
With an intercept,

$$
SST
=
\sum_i(y_i-\bar y)^2,
$$

$$
SSR
=
\sum_i(\hat y_i-\bar y)^2,
$$

and

$$
SSE
=
\sum_i(y_i-\hat y_i)^2.
$$

Orthogonality gives

$$
SST=SSR+SSE.
$$

Therefore

$$
R^2
=
1-\frac{SSE}{SST}
=
\frac{SSR}{SST}.
$$
  $mat_reg_least_squares_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sum-of-squares decomposition and R-squared'
  );

-- ------------------------------------------------------------
-- 180 · What assumptions support which conclusions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'What assumptions support which conclusions',
  $mat_reg_least_squares_180$
Different assumptions do different jobs.

Zero conditional mean supports unbiasedness.

Homoskedasticity supports the classical covariance formula.

No perfect collinearity ensures coefficient identification.

Normal errors provide exact finite-sample t and F distributions.

Independence or appropriate weak dependence supports common variance and asymptotic arguments.

Causal interpretation requires additional identification assumptions beyond the algebra of OLS.
  $mat_reg_least_squares_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'What assumptions support which conclusions'
  );

-- ------------------------------------------------------------
-- 190 · Gauss-Markov theorem in context
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Gauss-Markov theorem in context',
  $mat_reg_least_squares_190$
Under the classical linear model with

$$
E(\varepsilon\mid X)=0
$$

and

$$
\operatorname{Var}(\varepsilon\mid X)=\sigma^2I,
$$

OLS is the best linear unbiased estimator of $\beta$.

“Best” means minimum variance among linear unbiased estimators.

It does not mean minimum variance among all conceivable biased or nonlinear procedures.
  $mat_reg_least_squares_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Gauss-Markov theorem in context'
  );

-- ------------------------------------------------------------
-- 200 · OLS as Gaussian maximum likelihood
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'OLS as Gaussian maximum likelihood',
  $mat_reg_least_squares_200$
If

$$
\varepsilon\mid X
\sim
N(0,\sigma^2I),
$$

the log-likelihood contains

$$
-\frac1{2\sigma^2}
(Y-X\beta)^\top(Y-X\beta).
$$

Maximising likelihood with respect to $\beta$ is therefore equivalent to minimizing SSE.

This links least squares to likelihood theory.
  $mat_reg_least_squares_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'OLS as Gaussian maximum likelihood'
  );

-- ------------------------------------------------------------
-- 210 · Rank deficiency and identifiability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Rank deficiency and identifiability',
  $mat_reg_least_squares_210$
If columns of $X$ are exactly linearly dependent, then

$$
X^\top X
$$

is singular.

Multiple coefficient vectors produce the same fitted values.

Examples include including all category indicators plus an intercept or duplicating a predictor.

The problem is identification, not merely large standard errors.
  $mat_reg_least_squares_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Rank deficiency and identifiability'
  );

-- ------------------------------------------------------------
-- 220 · Weighted least squares and generalized least squares
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Weighted least squares and generalized least squares',
  $mat_reg_least_squares_220$
When

$$
\operatorname{Var}(\varepsilon\mid X)=\Omega
$$

is known up to scale, GLS minimizes

$$
(Y-X\beta)^\top\Omega^{-1}(Y-X\beta).
$$

The estimator is

$$
\hat\beta_{GLS}
=
(X^\top\Omega^{-1}X)^{-1}
X^\top\Omega^{-1}Y.
$$

Weighted least squares is a diagonal special case.
  $mat_reg_least_squares_220$,
  220,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Weighted least squares and generalized least squares'
  );

-- ------------------------------------------------------------
-- 230 · OLS, ridge regression and regularisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'OLS, ridge regression and regularisation',
  $mat_reg_least_squares_230$
Ridge regression minimizes

$$
\|Y-X\beta\|^2+\lambda\|\beta\|^2.
$$

The solution is

$$
\hat\beta_\lambda
=
(X^\top X+\lambda I)^{-1}X^\top Y.
$$

Regularisation introduces bias but can reduce variance and improve prediction under multicollinearity or high-dimensionality.
  $mat_reg_least_squares_230$,
  230,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'OLS, ridge regression and regularisation'
  );

-- ------------------------------------------------------------
-- 240 · Prediction versus explanation versus causal estimation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Prediction versus explanation versus causal estimation',
  $mat_reg_least_squares_240$
A regression model can serve different goals.

Prediction prioritizes out-of-sample accuracy.

Explanation emphasizes parameter interpretation.

Causal estimation requires identification assumptions about confounding, selection and measurement.

A model can predict well while yielding non-causal coefficients, or estimate a causal effect while having modest predictive $R^2$.
  $mat_reg_least_squares_240$,
  240,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Prediction versus explanation versus causal estimation'
  );

-- ------------------------------------------------------------
-- 250 · OLS in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'OLS in R and Python',
  $mat_reg_least_squares_250$
## R

```r
fit <- lm(y ~ x1 + x2, data = dat)
summary(fit)
model.matrix(fit)
residuals(fit)
```

## Python

```python
import statsmodels.api as sm

X = sm.add_constant(X)
fit = sm.OLS(y, X).fit()

fit.summary()
fit.resid
```
  $mat_reg_least_squares_250$,
  250,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'OLS in R and Python'
  );

-- ------------------------------------------------------------
-- 260 · Graphical intuition: OLS minimises squared vertical residuals
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: OLS minimises squared vertical residuals',
  $mat_reg_least_squares_260$
![Fitted line with representative vertical residuals](/academic/correlation-regression/least-squares.svg)

Each residual is a vertical difference

$$
e_i=y_i-\hat y_i.
$$

OLS chooses the line or hyperplane that minimises the sum of their squares.
  $mat_reg_least_squares_260$,
  260,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: OLS minimises squared vertical residuals'
  );

-- ------------------------------------------------------------
-- 270 · Common errors and mastery checks: ordinary least squares
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: ordinary least squares',
  $mat_reg_least_squares_270$
Common errors include assuming linear regression means variables themselves must be linear, confusing residuals with unobserved errors, interpreting high $R^2$ as causality, ignoring rank deficiency, and treating every assumption as necessary for every result.

### Mastery check

OLS is fundamentally a projection/minimisation method; its inferential properties require additional stochastic assumptions.
  $mat_reg_least_squares_270$,
  270,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc regression foundations through MSc linear-model geometry and research-level extensions.',
  'Linear algebra, calculus, expectation, variance and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'least-squares'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: ordinary least squares'
  );


-- ============================================================
-- REGRESSION-INTERCEPT
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Meaning of the regression intercept
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Meaning of the regression intercept',
  $mat_reg_regression_intercept_100$
In

$$
E(Y\mid X=x)=\beta_0+\beta_1x,
$$

the intercept is

$$
\beta_0=E(Y\mid X=0).
$$

Its scientific usefulness depends on whether $X=0$ is meaningful and supported by data.
  $mat_reg_regression_intercept_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Meaning of the regression intercept'
  );

-- ------------------------------------------------------------
-- 110 · Deriving b0 = ybar - b1 xbar
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving b0 = ybar - b1 xbar',
  $mat_reg_regression_intercept_110$
The first normal equation with an intercept is

$$
\sum_i(y_i-b_0-b_1x_i)=0.
$$

Therefore

$$
n\bar y-nb_0-b_1n\bar x=0,
$$

so

$$
b_0=\bar y-b_1\bar x.
$$
  $mat_reg_regression_intercept_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Deriving b0 = ybar - b1 xbar'
  );

-- ------------------------------------------------------------
-- 120 · Why the fitted line passes through the sample means
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Why the fitted line passes through the sample means',
  $mat_reg_regression_intercept_120$
Substitute $x=\bar x$:

$$
\hat y
=
b_0+b_1\bar x
=
\bar y-b_1\bar x+b_1\bar x
=
\bar y.
$$

Hence the OLS line with an intercept passes through

$$
(\bar x,\bar y).
$$
  $mat_reg_regression_intercept_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why the fitted line passes through the sample means'
  );

-- ------------------------------------------------------------
-- 130 · Extrapolation and meaningless zero values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Extrapolation and meaningless zero values',
  $mat_reg_regression_intercept_130$
If observed ages are 40–70 years, the intercept may represent predicted outcome at age zero.

That can be mathematically well-defined yet scientifically irrelevant.

Interpretation should distinguish algebraic meaning from substantive meaning.
  $mat_reg_regression_intercept_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Extrapolation and meaningless zero values'
  );

-- ------------------------------------------------------------
-- 140 · Centering predictors to improve intercept interpretation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Centering predictors to improve intercept interpretation',
  $mat_reg_regression_intercept_140$
Define

$$
X_c=X-c.
$$

Then

$$
E(Y\mid X_c)
=
\alpha_0+\alpha_1X_c,
$$

where

$$
\alpha_0=E(Y\mid X=c).
$$

Centering changes the intercept while leaving fitted values and slope unchanged.
  $mat_reg_regression_intercept_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Centering predictors to improve intercept interpretation'
  );

-- ------------------------------------------------------------
-- 150 · Intercepts with categorical predictors
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Intercepts with categorical predictors',
  $mat_reg_regression_intercept_150$
With indicator variable $D$,

$$
E(Y\mid D)
=
\beta_0+\beta_1D.
$$

Then $\beta_0$ is the mean for the reference group $D=0$ and $\beta_1$ is the mean difference between $D=1$ and $D=0$.
  $mat_reg_regression_intercept_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Intercepts with categorical predictors'
  );

-- ------------------------------------------------------------
-- 160 · Intercepts in multiple regression
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Intercepts in multiple regression',
  $mat_reg_regression_intercept_160$
In

$$
E(Y\mid X_1,\ldots,X_p)
=
\beta_0+\sum_j\beta_jX_j,
$$

the intercept is the conditional mean when every predictor equals zero.

Centering several continuous predictors can move this reference point to a more interpretable profile.
  $mat_reg_regression_intercept_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Intercepts in multiple regression'
  );

-- ------------------------------------------------------------
-- 170 · Regression through the origin
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Regression through the origin',
  $mat_reg_regression_intercept_170$
Forcing

$$
\beta_0=0
$$

changes the model and normal equations.

Residuals no longer generally sum to zero, the standard $R^2$ decomposition changes, and the slope can be strongly distorted if the true intercept is nonzero.

The constraint should come from scientific structure, not convenience.
  $mat_reg_regression_intercept_170$,
  170,
  'draft',
  'research',
  5,
  10,
  'Clarify a failure mode where standard interpretations or formulas break down.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Regression through the origin'
  );

-- ------------------------------------------------------------
-- 180 · Centering the intercept in software
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Centering the intercept in software',
  $mat_reg_regression_intercept_180$
## R

```r
dat$x_centered <- dat$x - 50
lm(y ~ x_centered, data = dat)
```

## Python

```python
df["x_centered"] = df["x"] - 50
fit = sm.OLS.from_formula(
    "y ~ x_centered",
    data=df
).fit()
```
  $mat_reg_regression_intercept_180$,
  180,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Centering the intercept in software'
  );

-- ------------------------------------------------------------
-- 190 · Graphical intuition: the intercept is the fitted value at X = 0
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: the intercept is the fitted value at X = 0',
  $mat_reg_regression_intercept_190$
![Regression line with the intercept highlighted at X equals zero](/academic/correlation-regression/regression-intercept.svg)

The highlighted point is the model's conditional mean at zero.

Whether this point deserves substantive interpretation depends on the predictor scale and data range.
  $mat_reg_regression_intercept_190$,
  190,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'BSc regression interpretation through reparameterisation and constrained-model reasoning.',
  'Simple and multiple linear regression.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-intercept'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: the intercept is the fitted value at X = 0'
  );


-- ============================================================
-- REGRESSION-SLOPE
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Regression slope as conditional mean change
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Regression slope as conditional mean change',
  $mat_reg_regression_slope_100$
In simple linear regression,

$$
E(Y\mid X=x)=\beta_0+\beta_1x.
$$

Therefore

$$
\beta_1
=
\frac{d}{dx}E(Y\mid X=x).
$$

For a one-unit increase in $X$, the conditional mean changes by $\beta_1$ units under the linear model.
  $mat_reg_regression_slope_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Regression slope as conditional mean change'
  );

-- ------------------------------------------------------------
-- 110 · Slope estimator b1 = Sxy/Sxx
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Slope estimator b1 = Sxy/Sxx',
  $mat_reg_regression_slope_110$
The least-squares normal equations yield

$$
b_1
=
\frac{
\sum_i(x_i-\bar x)(y_i-\bar y)
}{
\sum_i(x_i-\bar x)^2
}
=
\frac{S_{xy}}{S_{xx}}.
$$

The numerator measures joint centred variation and the denominator scales by predictor variation.
  $mat_reg_regression_slope_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Slope estimator b1 = Sxy/Sxx'
  );

-- ------------------------------------------------------------
-- 120 · Slope, covariance and Pearson correlation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Slope, covariance and Pearson correlation',
  $mat_reg_regression_slope_120$
Using sample covariance and standard deviations,

$$
b_1
=
r\frac{s_Y}{s_X}.
$$

Thus the regression slope combines standardized linear association with the measurement-scale ratio.
  $mat_reg_regression_slope_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Slope, covariance and Pearson correlation'
  );

-- ------------------------------------------------------------
-- 130 · Units and rescaling
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Units and rescaling',
  $mat_reg_regression_slope_130$
If $X$ is measured in years and $Y$ in mmHg, then $\beta_1$ has units mmHg per year.

If $X$ is rescaled from years to decades, the numerical slope is multiplied by ten while fitted predictions remain unchanged.
  $mat_reg_regression_slope_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Units and rescaling'
  );

-- ------------------------------------------------------------
-- 140 · Sampling variance and slope standard error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Sampling variance and slope standard error',
  $mat_reg_regression_slope_140$
Under homoskedastic simple regression conditional on $X$,

$$
\operatorname{Var}(\hat\beta_1\mid X)
=
\frac{\sigma^2}{S_{xx}}.
$$

Greater spread in $X$ improves slope precision because $S_{xx}$ increases.
  $mat_reg_regression_slope_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sampling variance and slope standard error'
  );

-- ------------------------------------------------------------
-- 150 · t test and confidence interval for the slope
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  't test and confidence interval for the slope',
  $mat_reg_regression_slope_150$
Under Gaussian classical assumptions,

$$
T
=
\frac{\hat\beta_1-\beta_{1,0}}
{\operatorname{SE}(\hat\beta_1)}
\sim t_{n-2}.
$$

A two-sided interval is

$$
\hat\beta_1
\pm
t_{n-2,1-\alpha/2}
\operatorname{SE}(\hat\beta_1).
$$
  $mat_reg_regression_slope_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 't test and confidence interval for the slope'
  );

-- ------------------------------------------------------------
-- 160 · Equivalence of the simple-regression slope test and correlation test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Equivalence of the simple-regression slope test and correlation test',
  $mat_reg_regression_slope_160$
With an intercept and one predictor, testing

$$
H_0:\beta_1=0
$$

is equivalent to testing

$$
H_0:\rho=0.
$$

The t statistic can be expressed

$$
t
=
r\sqrt{
\frac{n-2}{1-r^2}
}.
$$
  $mat_reg_regression_slope_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Equivalence of the simple-regression slope test and correlation test'
  );

-- ------------------------------------------------------------
-- 170 · Marginal slope versus adjusted slope
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Marginal slope versus adjusted slope',
  $mat_reg_regression_slope_170$
The simple-regression slope summarizes association without conditioning on additional predictors.

A multiple-regression slope conditions on the covariates included in the model.

These can differ because of confounding, suppression, mediation or collinearity.
  $mat_reg_regression_slope_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Marginal slope versus adjusted slope'
  );

-- ------------------------------------------------------------
-- 180 · Interactions change slope interpretation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Interactions change slope interpretation',
  $mat_reg_regression_slope_180$
If

$$
E(Y\mid X,Z)
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ,
$$

then the slope with respect to $X$ is

$$
\beta_1+\beta_3Z.
$$

There is no single universal $X$ effect when interaction is present.
  $mat_reg_regression_slope_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Interactions change slope interpretation'
  );

-- ------------------------------------------------------------
-- 190 · Nonlinear terms change marginal effects
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Nonlinear terms change marginal effects',
  $mat_reg_regression_slope_190$
For

$$
E(Y\mid X)
=
\beta_0+\beta_1X+\beta_2X^2,
$$

the derivative is

$$
\beta_1+2\beta_2X.
$$

The coefficient $\beta_1$ alone is therefore not the overall slope.
  $mat_reg_regression_slope_190$,
  190,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Nonlinear terms change marginal effects'
  );

-- ------------------------------------------------------------
-- 200 · Measurement error and regression dilution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Measurement error and regression dilution',
  $mat_reg_regression_slope_200$
Classical measurement error in $X$ can attenuate a simple-regression slope toward zero.

The phenomenon arises because observed predictor variance contains noise while covariance with $Y$ reflects only the signal component under classical assumptions.
  $mat_reg_regression_slope_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Measurement error and regression dilution'
  );

-- ------------------------------------------------------------
-- 210 · Slope estimation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Slope estimation in R and Python',
  $mat_reg_regression_slope_210$
## R

```r
fit <- lm(y ~ x, data = dat)
coef(fit)
confint(fit, "x")
```

## Python

```python
fit = sm.OLS.from_formula(
    "y ~ x",
    data=df
).fit()

fit.params
fit.conf_int()
```
  $mat_reg_regression_slope_210$,
  210,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Slope estimation in R and Python'
  );

-- ------------------------------------------------------------
-- 220 · Graphical intuition: slope controls rate of change
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: slope controls rate of change',
  $mat_reg_regression_slope_220$
![Two regression lines with different slopes](/academic/correlation-regression/regression-slope.svg)

Steeper lines correspond to larger change in the fitted conditional mean per unit change in $X$.

Slope magnitude is inseparable from measurement units.
  $mat_reg_regression_slope_220$,
  220,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'BSc slope derivation through inference, interactions and measurement-error considerations.',
  'OLS, covariance, standard errors and conditional means.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'regression-slope'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: slope controls rate of change'
  );


-- ============================================================
-- OLS-SAMPLING-PROPERTIES
-- ============================================================

-- ------------------------------------------------------------
-- 100 · OLS estimators as random variables
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'OLS estimators as random variables',
  $mat_reg_ols_sampling_properties_100$
Given

$$
Y=X\beta+\varepsilon,
$$

the OLS estimator is

$$
\hat\beta
=
(X^\top X)^{-1}X^\top Y.
$$

Because $Y$ is random, $\hat\beta$ is random even when $X$ is treated as fixed.
  $mat_reg_ols_sampling_properties_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'OLS estimators as random variables'
  );

-- ------------------------------------------------------------
-- 110 · Conditional expectation of OLS
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Conditional expectation of OLS',
  $mat_reg_ols_sampling_properties_110$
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

This is conditional unbiasedness.
  $mat_reg_ols_sampling_properties_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditional expectation of OLS'
  );

-- ------------------------------------------------------------
-- 120 · Conditional covariance matrix of OLS
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Conditional covariance matrix of OLS',
  $mat_reg_ols_sampling_properties_120$
If

$$
\operatorname{Var}(\varepsilon\mid X)=\sigma^2I,
$$

then

$$
\operatorname{Var}(\hat\beta\mid X)
=
\sigma^2(X^\top X)^{-1}.
$$

The geometry of $X$ therefore directly determines estimator precision.
  $mat_reg_ols_sampling_properties_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditional covariance matrix of OLS'
  );

-- ------------------------------------------------------------
-- 130 · Gauss-Markov theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Gauss-Markov theorem',
  $mat_reg_ols_sampling_properties_130$
Under linearity, full rank, zero conditional mean and homoskedastic uncorrelated errors, OLS is BLUE.

For any other linear unbiased estimator

$$
\tilde\beta=AY,
$$

the covariance difference

$$
\operatorname{Var}(\tilde\beta\mid X)
-
\operatorname{Var}(\hat\beta\mid X)
$$

is positive semidefinite.
  $mat_reg_ols_sampling_properties_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Gauss-Markov theorem'
  );

-- ------------------------------------------------------------
-- 140 · Residual variance estimator and degrees of freedom
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Residual variance estimator and degrees of freedom',
  $mat_reg_ols_sampling_properties_140$
The residual sum of squares is

$$
SSE=e^\top e.
$$

Under the classical model,

$$
E(SSE\mid X)
=
(n-p)\sigma^2
$$

when $p$ denotes the number of estimated coefficients including the intercept.

Hence

$$
s^2
=
\frac{SSE}{n-p}
$$

is unbiased for $\sigma^2$.
  $mat_reg_ols_sampling_properties_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Residual variance estimator and degrees of freedom'
  );

-- ------------------------------------------------------------
-- 150 · Exact normal sampling distribution of beta-hat
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Exact normal sampling distribution of beta-hat',
  $mat_reg_ols_sampling_properties_150$
If

$$
\varepsilon\mid X
\sim
N(0,\sigma^2I),
$$

then

$$
\hat\beta\mid X
\sim
N\left(
\beta,
\sigma^2(X^\top X)^{-1}
\right).
$$

This exact normality is stronger than the large-sample asymptotic normality available under weaker conditions.
  $mat_reg_ols_sampling_properties_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact normal sampling distribution of beta-hat'
  );

-- ------------------------------------------------------------
-- 160 · Exact t and F inference under Gaussian errors
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Exact t and F inference under Gaussian errors',
  $mat_reg_ols_sampling_properties_160$
For coefficient $j$,

$$
\frac{
\hat\beta_j-\beta_j
}{
s\sqrt{[(X^\top X)^{-1}]_{jj}}
}
\sim t_{n-p}.
$$

Joint linear restrictions

$$
R\beta=r
$$

lead to F statistics with numerator degrees of freedom equal to the number of restrictions.
  $mat_reg_ols_sampling_properties_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact t and F inference under Gaussian errors'
  );

-- ------------------------------------------------------------
-- 170 · Fixed-X versus random-X inference
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Fixed-X versus random-X inference',
  $mat_reg_ols_sampling_properties_170$
Classical derivations often condition on the observed design matrix.

With random covariates, one can still derive unconditional properties by iterated expectation if conditional assumptions hold.

The conditional perspective is especially useful because inference is then calibrated for the realized covariate configuration.
  $mat_reg_ols_sampling_properties_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Fixed-X versus random-X inference'
  );

-- ------------------------------------------------------------
-- 180 · Omitted-variable bias formula
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Omitted-variable bias formula',
  $mat_reg_ols_sampling_properties_180$
Suppose the true model is

$$
Y=\beta_0+\beta_1X+\beta_2Z+u
$$

but $Z$ is omitted.

The simple-regression coefficient on $X$ has expectation shifted by approximately

$$
\beta_2
\frac{\operatorname{Cov}(X,Z)}
{\operatorname{Var}(X)}.
$$

Bias requires both an outcome effect of $Z$ and association between $X$ and $Z$.
  $mat_reg_ols_sampling_properties_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Omitted-variable bias formula'
  );

-- ------------------------------------------------------------
-- 190 · Consistency under weaker assumptions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Consistency under weaker assumptions',
  $mat_reg_ols_sampling_properties_190$
Exact normal errors are not required for consistency.

Under suitable moment, exogeneity and law-of-large-numbers conditions,

$$
\hat\beta\xrightarrow{p}\beta.
$$

This follows because sample cross-products converge to their population counterparts.
  $mat_reg_ols_sampling_properties_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Consistency under weaker assumptions'
  );

-- ------------------------------------------------------------
-- 200 · Asymptotic normality of OLS
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Asymptotic normality of OLS',
  $mat_reg_ols_sampling_properties_200$
Under regularity,

$$
\sqrt n(\hat\beta-\beta)
\Rightarrow
N(0,Q^{-1}\Omega Q^{-1}),
$$

where

$$
Q=E(X_iX_i^\top)
$$

and

$$
\Omega=E(X_iX_i^\top\varepsilon_i^2).
$$

Under homoskedasticity this simplifies substantially.
  $mat_reg_ols_sampling_properties_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Asymptotic normality of OLS'
  );

-- ------------------------------------------------------------
-- 210 · Heteroskedasticity-robust covariance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Heteroskedasticity-robust covariance',
  $mat_reg_ols_sampling_properties_210$
A sandwich estimator has schematic form

$$
(X^\top X)^{-1}
X^\top\widehat\Omega X
(X^\top X)^{-1}.
$$

It provides asymptotically valid covariance estimation without assuming constant error variance.
  $mat_reg_ols_sampling_properties_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Heteroskedasticity-robust covariance'
  );

-- ------------------------------------------------------------
-- 220 · Cluster dependence and OLS sampling theory
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Cluster dependence and OLS sampling theory',
  $mat_reg_ols_sampling_properties_220$
When errors are correlated within clusters, the independence-based sandwich is insufficient.

Cluster-robust covariance aggregates score contributions at the cluster level.

The effective asymptotic dimension is driven more by the number of independent clusters than by the row count.
  $mat_reg_ols_sampling_properties_220$,
  220,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Cluster dependence and OLS sampling theory'
  );

-- ------------------------------------------------------------
-- 230 · Influence functions and OLS
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Influence functions and OLS',
  $mat_reg_ols_sampling_properties_230$
OLS has an influence representation driven by products of covariates and residuals.

Large residuals combined with high leverage can have substantial effect on estimates.

This connects classical influence diagnostics to modern M-estimation.
  $mat_reg_ols_sampling_properties_230$,
  230,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Influence functions and OLS'
  );

-- ------------------------------------------------------------
-- 240 · Simulation of OLS sampling distributions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Simulation of OLS sampling distributions',
  $mat_reg_ols_sampling_properties_240$
## R

```r
set.seed(5)

B <- 10000
b1 <- replicate(B, {
  x <- rnorm(50)
  y <- 1 + 2*x + rnorm(50)
  coef(lm(y ~ x))[2]
})

mean(b1)
sd(b1)
```

## Python

```python
import numpy as np

rng=np.random.default_rng(5)
B=10000
vals=[]

for _ in range(B):
    x=rng.normal(size=50)
    y=1+2*x+rng.normal(size=50)
    vals.append(np.polyfit(x,y,1)[0])

np.mean(vals), np.std(vals,ddof=1)
```
  $mat_reg_ols_sampling_properties_240$,
  240,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Simulation of OLS sampling distributions'
  );

-- ------------------------------------------------------------
-- 250 · Graphical intuition: sampling distributions narrow with information
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: sampling distributions narrow with information',
  $mat_reg_ols_sampling_properties_250$
![Sampling distributions of a slope estimator at different information levels](/academic/correlation-regression/ols-sampling-properties.svg)

As information increases, the estimator concentrates around the true coefficient.

Unbiasedness concerns the centre; precision concerns the spread.
  $mat_reg_ols_sampling_properties_250$,
  250,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: sampling distributions narrow with information'
  );

-- ------------------------------------------------------------
-- 260 · Common errors and mastery checks: OLS sampling properties
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: OLS sampling properties',
  $mat_reg_ols_sampling_properties_260$
Common errors include assuming normal errors are required for unbiasedness, treating homoskedasticity as a condition for unbiased coefficients, confusing residual variance with coefficient variance, and interpreting BLUE as global optimality.

### Mastery check

Zero conditional mean drives unbiasedness; homoskedasticity drives the classical variance formula and Gauss-Markov efficiency.
  $mat_reg_ols_sampling_properties_260$,
  260,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'Upper-BSc mathematical regression through MSc exact theory and research asymptotics.',
  'Matrix OLS, probability, sampling distributions and linear algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'ols-sampling-properties'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: OLS sampling properties'
  );


-- ============================================================
-- ADJUSTED-COEFFICIENT
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Meaning of an adjusted regression coefficient
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Meaning of an adjusted regression coefficient',
  $mat_reg_adjusted_coefficient_100$
In

$$
E(Y\mid X,Z)
=
\beta_0+\beta_1X+\beta_2Z,
$$

$\beta_1$ is the expected change in $Y$ per unit increase in $X$ while holding $Z$ fixed under the linear conditional-mean model.
  $mat_reg_adjusted_coefficient_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Meaning of an adjusted regression coefficient'
  );

-- ------------------------------------------------------------
-- 110 · Frisch-Waugh-Lovell theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Frisch-Waugh-Lovell theorem',
  $mat_reg_adjusted_coefficient_110$
To obtain the coefficient on $X$ adjusted for $Z$:

1. regress $X$ on $Z$ and keep residuals $r_X$;
2. regress $Y$ on $Z$ and keep residuals $r_Y$;
3. regress $r_Y$ on $r_X$.

The resulting slope equals the multiple-regression coefficient on $X$.
  $mat_reg_adjusted_coefficient_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Frisch-Waugh-Lovell theorem'
  );

-- ------------------------------------------------------------
-- 120 · Projection interpretation of adjustment
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Projection interpretation of adjustment',
  $mat_reg_adjusted_coefficient_120$
Residualization removes the component of $X$ linearly explained by $Z$.

The adjusted coefficient then uses only variation in $X$ orthogonal to the span of $Z$.

This gives a geometric interpretation of “holding other variables constant.”
  $mat_reg_adjusted_coefficient_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Projection interpretation of adjustment'
  );

-- ------------------------------------------------------------
-- 130 · Marginal versus conditional association
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Marginal versus conditional association',
  $mat_reg_adjusted_coefficient_130$
The marginal regression of $Y$ on $X$ averages over the distribution of other variables.

The adjusted coefficient conditions on included covariates.

The two need not match, and neither is automatically causal.
  $mat_reg_adjusted_coefficient_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Marginal versus conditional association'
  );

-- ------------------------------------------------------------
-- 140 · Confounding and omitted-variable bias
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Confounding and omitted-variable bias',
  $mat_reg_adjusted_coefficient_140$
If $Z$ predicts $Y$ and is associated with $X$, omitting $Z$ can shift the estimated coefficient on $X$.

Adjustment can reduce confounding bias only when the chosen covariates and causal structure justify conditioning.
  $mat_reg_adjusted_coefficient_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Confounding and omitted-variable bias'
  );

-- ------------------------------------------------------------
-- 150 · Collider and mediator adjustment can introduce bias
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Collider and mediator adjustment can introduce bias',
  $mat_reg_adjusted_coefficient_150$
Conditioning on a collider can create spurious association between its causes.

Conditioning on a mediator changes the estimand from total effect toward a direct-effect-like quantity under additional assumptions.

“Adjust for everything available” is therefore not a valid causal strategy.
  $mat_reg_adjusted_coefficient_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify a failure mode where standard interpretations or formulas break down.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Collider and mediator adjustment can introduce bias'
  );

-- ------------------------------------------------------------
-- 160 · Categorical covariates and reference groups
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Categorical covariates and reference groups',
  $mat_reg_adjusted_coefficient_160$
With dummy-coded categories, an adjusted coefficient compares groups at the same values of other included covariates.

The intercept and coefficients depend on the chosen reference category and coding scheme, while fitted values remain invariant under equivalent reparameterisations.
  $mat_reg_adjusted_coefficient_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Categorical covariates and reference groups'
  );

-- ------------------------------------------------------------
-- 170 · Interactions change adjusted coefficient interpretation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Interactions change adjusted coefficient interpretation',
  $mat_reg_adjusted_coefficient_170$
With

$$
E(Y\mid X,Z)
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ,
$$

the conditional slope of $X$ is

$$
\beta_1+\beta_3Z.
$$

The coefficient $\beta_1$ is the slope only at $Z=0$.
  $mat_reg_adjusted_coefficient_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Interactions change adjusted coefficient interpretation'
  );

-- ------------------------------------------------------------
-- 180 · Partial R-squared and incremental information
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Partial R-squared and incremental information',
  $mat_reg_adjusted_coefficient_180$
Partial $R^2$ quantifies the fraction of residual outcome variation, after adjustment for other covariates, explained by adding a predictor or block of predictors.

It connects coefficient testing to nested-model sums of squares.
  $mat_reg_adjusted_coefficient_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Partial R-squared and incremental information'
  );

-- ------------------------------------------------------------
-- 190 · Adjustment for precision versus adjustment for identification
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Adjustment for precision versus adjustment for identification',
  $mat_reg_adjusted_coefficient_190$
In randomized trials, baseline prognostic covariates may be adjusted for to improve precision even when they are not confounders.

In observational studies, covariate choice may be needed for identification of causal effects.

These are different reasons for adjustment.
  $mat_reg_adjusted_coefficient_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Adjustment for precision versus adjustment for identification'
  );

-- ------------------------------------------------------------
-- 200 · Standardization and marginal effects after adjustment
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Standardization and marginal effects after adjustment',
  $mat_reg_adjusted_coefficient_200$
Conditional regression coefficients need not equal population-average effects.

Standardization or g-computation can average model predictions over a target covariate distribution to produce marginal estimands.
  $mat_reg_adjusted_coefficient_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Standardization and marginal effects after adjustment'
  );

-- ------------------------------------------------------------
-- 210 · Adjusted coefficients in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Adjusted coefficients in R and Python',
  $mat_reg_adjusted_coefficient_210$
## R

```r
fit <- lm(y ~ x + age + sex, data = dat)
summary(fit)
```

## Python

```python
fit = sm.OLS.from_formula(
    "y ~ x + age + C(sex)",
    data=df
).fit()

fit.summary()
```
  $mat_reg_adjusted_coefficient_210$,
  210,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Adjusted coefficients in R and Python'
  );

-- ------------------------------------------------------------
-- 220 · Graphical intuition: adjustment as residualization
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: adjustment as residualization',
  $mat_reg_adjusted_coefficient_220$
![Partial regression after residualizing both X and Y on Z](/academic/correlation-regression/adjusted-coefficient.svg)

The plot uses only the parts of $X$ and $Y$ left after linear adjustment for $Z$.

The slope of this residual-on-residual relationship equals the adjusted coefficient by FWL.
  $mat_reg_adjusted_coefficient_220$,
  220,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: adjustment as residualization'
  );

-- ------------------------------------------------------------
-- 230 · Common errors and mastery checks: adjusted coefficients
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: adjusted coefficients',
  $mat_reg_adjusted_coefficient_230$
Common errors include treating adjusted as causal, interpreting a coefficient without reference to included interactions, adding covariates mechanically, and confusing conditional with population-average effects.

### Mastery check

Adjustment changes the estimand's conditioning structure and may change both bias and precision.
  $mat_reg_adjusted_coefficient_230$,
  230,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc multiple regression through FWL, causal-structure and standardization perspectives.',
  'Multiple regression, projections and conditional association.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'adjusted-coefficient'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: adjusted coefficients'
  );


-- ============================================================
-- MULTICOLLINEARITY
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Exact and near multicollinearity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Exact and near multicollinearity',
  $mat_reg_multicollinearity_100$
Exact multicollinearity occurs when one design-matrix column is an exact linear combination of others.

Then $X$ is rank deficient and coefficients are not uniquely identified.

Near multicollinearity means predictors are almost linearly dependent, producing unstable and imprecise estimates.
  $mat_reg_multicollinearity_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact and near multicollinearity'
  );

-- ------------------------------------------------------------
-- 110 · Why collinearity inflates variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Why collinearity inflates variance',
  $mat_reg_multicollinearity_110$
OLS covariance is

$$
\sigma^2(X^\top X)^{-1}.
$$

When predictor columns are nearly dependent, $X^\top X$ has very small eigenvalues.

Its inverse then has large eigenvalues, inflating coefficient variances.
  $mat_reg_multicollinearity_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why collinearity inflates variance'
  );

-- ------------------------------------------------------------
-- 120 · Variance inflation factor
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Variance inflation factor',
  $mat_reg_multicollinearity_120$
For predictor $X_j$, regress it on the other predictors and obtain $R_j^2$.

Then

$$
VIF_j
=
\frac1{1-R_j^2}.
$$

For two standardized predictors with correlation $\rho$,

$$
VIF
=
\frac1{1-\rho^2}.
$$
  $mat_reg_multicollinearity_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Variance inflation factor'
  );

-- ------------------------------------------------------------
-- 130 · Collinearity does not automatically bias OLS
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Collinearity does not automatically bias OLS',
  $mat_reg_multicollinearity_130$
Under exogeneity, high predictor correlation does not itself create bias.

It inflates uncertainty and makes individual coefficients sensitive to small perturbations.

Prediction can remain accurate even while coefficient interpretation becomes unstable.
  $mat_reg_multicollinearity_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Collinearity does not automatically bias OLS'
  );

-- ------------------------------------------------------------
-- 140 · Condition numbers and eigenvalue diagnostics
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Condition numbers and eigenvalue diagnostics',
  $mat_reg_multicollinearity_140$
The condition number compares large and small singular values of the design matrix.

Large condition numbers indicate directions in parameter space that are weakly informed.

Scaling matters, so standardized or appropriately scaled designs are often used for diagnostics.
  $mat_reg_multicollinearity_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Condition numbers and eigenvalue diagnostics'
  );

-- ------------------------------------------------------------
-- 150 · Structural versus data-limited collinearity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Structural versus data-limited collinearity',
  $mat_reg_multicollinearity_150$
Polynomial terms and interaction terms can create structural correlation by construction.

Small or homogeneous samples can create accidental near-dependence.

The remedy depends on the source rather than on a universal VIF cutoff.
  $mat_reg_multicollinearity_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Structural versus data-limited collinearity'
  );

-- ------------------------------------------------------------
-- 160 · Centering helps interpretation, not fundamental identification
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Centering helps interpretation, not fundamental identification',
  $mat_reg_multicollinearity_160$
Centering can reduce correlation between lower-order and interaction/polynomial terms and improve numerical interpretation.

It does not fix genuine lack of information when predictors are intrinsically redundant.
  $mat_reg_multicollinearity_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Centering helps interpretation, not fundamental identification'
  );

-- ------------------------------------------------------------
-- 170 · Ridge regression under multicollinearity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Ridge regression under multicollinearity',
  $mat_reg_multicollinearity_170$
Ridge replaces

$$
(X^\top X)^{-1}
$$

with

$$
(X^\top X+\lambda I)^{-1}.
$$

This stabilizes small-eigenvalue directions by introducing shrinkage bias.

The trade-off can improve prediction and MSE.
  $mat_reg_multicollinearity_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Ridge regression under multicollinearity'
  );

-- ------------------------------------------------------------
-- 180 · Principal-components regression
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Principal-components regression',
  $mat_reg_multicollinearity_180$
Principal-components regression rotates predictors into orthogonal directions and may discard low-variance components.

It addresses numerical collinearity but can remove directions that are weakly variable yet scientifically important.
  $mat_reg_multicollinearity_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Principal-components regression'
  );

-- ------------------------------------------------------------
-- 190 · VIF diagnostics in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'VIF diagnostics in R and Python',
  $mat_reg_multicollinearity_190$
## R

```r
library(car)
fit <- lm(y ~ x1 + x2 + x3, data = dat)
vif(fit)
```

## Python

```python
from statsmodels.stats.outliers_influence import variance_inflation_factor

[
    variance_inflation_factor(X.values, j)
    for j in range(X.shape[1])
]
```
  $mat_reg_multicollinearity_190$,
  190,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'VIF diagnostics in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: VIF explodes as predictor correlation approaches one
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: VIF explodes as predictor correlation approaches one',
  $mat_reg_multicollinearity_200$
![Variance inflation factor as correlation approaches perfect collinearity](/academic/correlation-regression/multicollinearity.svg)

Near-perfect correlation leaves little independent variation with which to separate predictor effects.

That is why standard errors can grow rapidly even though fitted values may remain stable.
  $mat_reg_multicollinearity_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: VIF explodes as predictor correlation approaches one'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: multicollinearity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: multicollinearity',
  $mat_reg_multicollinearity_210$
Common errors include treating a VIF threshold as a universal law, claiming multicollinearity biases OLS, dropping scientifically required variables solely to lower VIF, and assuming centering solves all collinearity.

### Mastery check

Multicollinearity is fundamentally an information and conditioning problem in the design matrix.
  $mat_reg_multicollinearity_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc diagnostics through matrix conditioning and regularization.',
  'Multiple regression, matrices and variance of OLS.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'multicollinearity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: multicollinearity'
  );


-- ============================================================
-- RESIDUAL-ANALYSIS
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Errors, residuals and fitted values
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Errors, residuals and fitted values',
  $mat_reg_residual_analysis_100$
The unobserved model error is

$$
\varepsilon_i
=
Y_i-E(Y_i\mid X_i).
$$

The residual is observable after fitting:

$$
e_i
=
y_i-\hat y_i.
$$

Residuals are estimates of errors but have different covariance structure because model parameters were estimated from the same data.
  $mat_reg_residual_analysis_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Errors, residuals and fitted values'
  );

-- ------------------------------------------------------------
-- 110 · Hat matrix and leverage
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Hat matrix and leverage',
  $mat_reg_residual_analysis_110$
With

$$
\hat Y=HY,
$$

the diagonal element

$$
h_{ii}
$$

measures leverage.

Under homoskedastic errors,

$$
\operatorname{Var}(e_i\mid X)
=
\sigma^2(1-h_{ii}).
$$

High-leverage observations therefore have smaller raw residual variance.
  $mat_reg_residual_analysis_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Hat matrix and leverage'
  );

-- ------------------------------------------------------------
-- 120 · Raw, standardized and studentized residuals
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Raw, standardized and studentized residuals',
  $mat_reg_residual_analysis_120$
Raw residuals are not directly comparable because their variances differ with leverage.

A standardized residual divides by an estimate of

$$
\sigma\sqrt{1-h_{ii}}.
$$

Externally studentized residuals use a variance estimate obtained after deleting the observation, improving outlier assessment.
  $mat_reg_residual_analysis_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Raw, standardized and studentized residuals'
  );

-- ------------------------------------------------------------
-- 130 · Residual-versus-fitted plots
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Residual-versus-fitted plots',
  $mat_reg_residual_analysis_130$
Under an adequate linear mean model, residuals should fluctuate around zero without systematic curvature.

Curvature suggests missing nonlinear structure.

A fan shape suggests non-constant variance.

Clusters or bands may reflect omitted groups or discreteness.
  $mat_reg_residual_analysis_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Residual-versus-fitted plots'
  );

-- ------------------------------------------------------------
-- 140 · Residual-versus-predictor plots
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Residual-versus-predictor plots',
  $mat_reg_residual_analysis_140$
Plotting residuals against each predictor can reveal local misspecification hidden in the overall fitted-value plot.

This is especially useful for identifying nonlinear terms, thresholds or interactions.
  $mat_reg_residual_analysis_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Residual-versus-predictor plots'
  );

-- ------------------------------------------------------------
-- 150 · Normal Q-Q plots and their proper role
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Normal Q-Q plots and their proper role',
  $mat_reg_residual_analysis_150$
Normality of residuals is mainly relevant to exact small-sample t/F inference under the Gaussian linear model.

OLS unbiasedness does not require normal errors.

Large-sample robust inference may remain useful despite non-normal residuals.
  $mat_reg_residual_analysis_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal Q-Q plots and their proper role'
  );

-- ------------------------------------------------------------
-- 160 · Cook's distance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Cook''s distance',
  $mat_reg_residual_analysis_160$
Cook's distance summarizes how much the fitted coefficient vector changes when observation $i$ is deleted.

A common form is

$$
D_i
=
\frac{
e_i^2
}{
ps^2
}
\frac{
h_{ii}
}{
(1-h_{ii})^2
}.
$$

It combines residual magnitude with leverage.
  $mat_reg_residual_analysis_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Cook''s distance'
  );

-- ------------------------------------------------------------
-- 170 · DFBETAs and case-deletion diagnostics
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'DFBETAs and case-deletion diagnostics',
  $mat_reg_residual_analysis_170$
DFBETAs assess how deleting observation $i$ changes coefficient $j$, standardized by an estimated coefficient SE.

They are more targeted than a single global influence measure when the scientific focus is on particular coefficients.
  $mat_reg_residual_analysis_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'DFBETAs and case-deletion diagnostics'
  );

-- ------------------------------------------------------------
-- 180 · Outlier, leverage and influence are distinct
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Outlier, leverage and influence are distinct',
  $mat_reg_residual_analysis_180$
An outlier has an unusual outcome relative to the fitted model.

A leverage point has unusual predictor values.

An influential point materially changes fitted results.

An observation can have high leverage without a large residual, or a large residual without strong leverage.
  $mat_reg_residual_analysis_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop precise interpretation and separate commonly conflated ideas.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Outlier, leverage and influence are distinct'
  );

-- ------------------------------------------------------------
-- 190 · Residual dependence and time/cluster structure
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Residual dependence and time/cluster structure',
  $mat_reg_residual_analysis_190$
Residual patterns across time, subject or spatial location can indicate dependence.

Ordinary residual-versus-fitted plots may not diagnose serial correlation adequately.

Autocorrelation plots, cluster-level summaries and model-specific diagnostics may be required.
  $mat_reg_residual_analysis_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Residual dependence and time/cluster structure'
  );

-- ------------------------------------------------------------
-- 200 · Partial residuals and component-plus-residual plots
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Partial residuals and component-plus-residual plots',
  $mat_reg_residual_analysis_200$
Partial-residual plots combine the fitted contribution of a predictor with residuals.

They can help visualize nonlinear departures for one predictor while approximately accounting for others.
  $mat_reg_residual_analysis_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Partial residuals and component-plus-residual plots'
  );

-- ------------------------------------------------------------
-- 210 · Diagnostics are model criticism, not mechanical pass/fail tests
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Diagnostics are model criticism, not mechanical pass/fail tests',
  $mat_reg_residual_analysis_210$
Formal tests can become over-sensitive in huge datasets and under-powered in small ones.

Graphical diagnostics should be interpreted alongside scientific context, effect on target estimates and sensitivity analyses.

The goal is understanding model adequacy, not collecting green checkmarks.
  $mat_reg_residual_analysis_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Diagnostics are model criticism, not mechanical pass/fail tests'
  );

-- ------------------------------------------------------------
-- 220 · Regression diagnostics in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Regression diagnostics in R and Python',
  $mat_reg_residual_analysis_220$
## R

```r
fit <- lm(y ~ x1 + x2, data = dat)
par(mfrow = c(2,2))
plot(fit)
```

## Python

```python
import statsmodels.api as sm

influence = fit.get_influence()
summary = influence.summary_frame()

summary[[
    "hat_diag",
    "student_resid",
    "cooks_d"
]]
```
  $mat_reg_residual_analysis_220$,
  220,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Regression diagnostics in R and Python'
  );

-- ------------------------------------------------------------
-- 230 · Graphical intuition: residual structure reveals mean-model misspecification
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: residual structure reveals mean-model misspecification',
  $mat_reg_residual_analysis_230$
![Residual-versus-fitted plot with curvature](/academic/correlation-regression/residual-analysis.svg)

The systematic curvature indicates that a straight-line mean function is missing structure.

Random scatter around zero would be more consistent with the fitted linear mean model.
  $mat_reg_residual_analysis_230$,
  230,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: residual structure reveals mean-model misspecification'
  );

-- ------------------------------------------------------------
-- 240 · Common errors and mastery checks: residual analysis
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: residual analysis',
  $mat_reg_residual_analysis_240$
Common errors include equating residuals with true errors, using normality as the only diagnostic, deleting influential points automatically, and interpreting formal diagnostic tests without considering effect on inference.

### Mastery check

Residual diagnostics should identify how and where the fitted model fails, then motivate principled revision or sensitivity analysis.
  $mat_reg_residual_analysis_240$,
  240,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc diagnostics through leverage, influence and model criticism.',
  'OLS fit, residuals, hat matrix and sampling assumptions.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'residual-analysis'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: residual analysis'
  );


-- ============================================================
-- HETEROSKEDASTICITY
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Heteroskedasticity as non-constant conditional variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Heteroskedasticity as non-constant conditional variance',
  $mat_reg_heteroskedasticity_100$
Heteroskedasticity means

$$
\operatorname{Var}(\varepsilon_i\mid X_i)
=
\sigma_i^2
$$

depends on covariates or fitted level.

The classical homoskedastic assumption

$$
\operatorname{Var}(\varepsilon\mid X)=\sigma^2I
$$

is therefore violated.
  $mat_reg_heteroskedasticity_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the core regression or association object and its formal meaning.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Heteroskedasticity as non-constant conditional variance'
  );

-- ------------------------------------------------------------
-- 110 · OLS unbiasedness can survive heteroskedasticity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'OLS unbiasedness can survive heteroskedasticity',
  $mat_reg_heteroskedasticity_110$
If

$$
E(\varepsilon\mid X)=0,
$$

then

$$
E(\hat\beta\mid X)=\beta
$$

regardless of whether conditional error variance is constant.

Thus heteroskedasticity does not automatically bias OLS coefficients.
  $mat_reg_heteroskedasticity_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'State and explain a reusable linear-model theorem and its assumptions.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'OLS unbiasedness can survive heteroskedasticity'
  );

-- ------------------------------------------------------------
-- 120 · Why the classical covariance formula fails
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Why the classical covariance formula fails',
  $mat_reg_heteroskedasticity_120$
Under general conditional covariance

$$
\Omega,
$$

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

is valid only when

$$
\Omega=\sigma^2I.
$$
  $mat_reg_heteroskedasticity_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from least-squares, covariance or matrix algebra.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why the classical covariance formula fails'
  );

-- ------------------------------------------------------------
-- 130 · Visual diagnosis with residual plots
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Visual diagnosis with residual plots',
  $mat_reg_heteroskedasticity_130$
A fan-shaped residual-versus-fitted plot suggests variance increasing with the mean level.

Other patterns can include decreasing spread, group-specific spread or variance depending on a particular predictor.

Visual diagnosis should distinguish variance patterns from curvature in the conditional mean.
  $mat_reg_heteroskedasticity_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Visual diagnosis with residual plots'
  );

-- ------------------------------------------------------------
-- 140 · Breusch-Pagan test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Breusch-Pagan test',
  $mat_reg_heteroskedasticity_140$
The Breusch-Pagan test examines whether squared residuals are systematically related to predictors or fitted values.

Under suitable conditions, an auxiliary-regression statistic has an asymptotic chi-square reference distribution.

A significant result indicates evidence against constant variance but does not identify the best corrective model.
  $mat_reg_heteroskedasticity_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Breusch-Pagan test'
  );

-- ------------------------------------------------------------
-- 150 · White test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'White test',
  $mat_reg_heteroskedasticity_150$
White's test allows a broader auxiliary variance model using predictors, squares and cross-products.

It can detect general forms of heteroskedasticity but may consume many degrees of freedom and be unstable in modest samples.
  $mat_reg_heteroskedasticity_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'White test'
  );

-- ------------------------------------------------------------
-- 160 · Sandwich covariance under heteroskedasticity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Sandwich covariance under heteroskedasticity',
  $mat_reg_heteroskedasticity_160$
A heteroskedasticity-consistent covariance estimator is

$$
(X^\top X)^{-1}
X^\top
\widehat\Omega
X
(X^\top X)^{-1},
$$

where $\widehat\Omega$ is constructed from squared residuals, possibly with leverage corrections.
  $mat_reg_heteroskedasticity_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sandwich covariance under heteroskedasticity'
  );

-- ------------------------------------------------------------
-- 170 · HC0, HC1, HC2 and HC3 corrections
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'HC0, HC1, HC2 and HC3 corrections',
  $mat_reg_heteroskedasticity_170$
HC0 uses raw squared residuals.

HC1 applies a degrees-of-freedom scaling.

HC2 and HC3 adjust for leverage, with HC3 using stronger inflation roughly based on

$$
(1-h_{ii})^{-2}.
$$

HC3 often performs well in smaller samples with leverage.
  $mat_reg_heteroskedasticity_170$,
  170,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'HC0, HC1, HC2 and HC3 corrections'
  );

-- ------------------------------------------------------------
-- 180 · Weighted least squares
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Weighted least squares',
  $mat_reg_heteroskedasticity_180$
If

$$
\operatorname{Var}(\varepsilon_i\mid X_i)
=
\sigma^2/w_i,
$$

weighted least squares minimizes

$$
\sum_i
w_i(y_i-x_i^\top\beta)^2.
$$

Correct weights can improve efficiency relative to unweighted OLS.
  $mat_reg_heteroskedasticity_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Weighted least squares'
  );

-- ------------------------------------------------------------
-- 190 · Generalized least squares
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Generalized least squares',
  $mat_reg_heteroskedasticity_190$
For known covariance structure $\Omega$,

$$
\hat\beta_{GLS}
=
(X^\top\Omega^{-1}X)^{-1}
X^\top\Omega^{-1}Y.
$$

GLS addresses both heteroskedasticity and correlation when $\Omega$ includes off-diagonal dependence.
  $mat_reg_heteroskedasticity_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Generalized least squares'
  );

-- ------------------------------------------------------------
-- 200 · Variance-stabilizing transformations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Variance-stabilizing transformations',
  $mat_reg_heteroskedasticity_200$
Logarithmic or square-root transformations can sometimes make variance more stable while also changing mean structure and coefficient interpretation.

A transformation should be justified by the measurement process and modelling objective, not applied solely to make a plot look homoskedastic.
  $mat_reg_heteroskedasticity_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect the mathematics to realistic modelling and scientific interpretation.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Variance-stabilizing transformations'
  );

-- ------------------------------------------------------------
-- 210 · Heteroskedasticity versus clustering and serial correlation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Heteroskedasticity versus clustering and serial correlation',
  $mat_reg_heteroskedasticity_210$
A sandwich estimator that handles independent heteroskedastic observations does not automatically handle within-cluster or serial dependence.

Cluster-robust, HAC or explicit covariance models may be required.

Variance misspecification has multiple forms.
  $mat_reg_heteroskedasticity_210$,
  210,
  'draft',
  'research',
  5,
  10,
  'Clarify a failure mode where standard interpretations or formulas break down.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Heteroskedasticity versus clustering and serial correlation'
  );

-- ------------------------------------------------------------
-- 220 · Efficiency versus valid inference
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Efficiency versus valid inference',
  $mat_reg_heteroskedasticity_220$
Robust standard errors can repair asymptotic covariance estimation without changing OLS coefficients.

They do not make OLS efficient under a known heteroskedastic variance model.

WLS or GLS can improve efficiency if the variance structure is modelled correctly.
  $mat_reg_heteroskedasticity_220$,
  220,
  'draft',
  'research',
  5,
  13,
  'Bridge the core result to advanced regression, asymptotic, geometric or robust methods.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Efficiency versus valid inference'
  );

-- ------------------------------------------------------------
-- 230 · Robust standard errors in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Robust standard errors in R and Python',
  $mat_reg_heteroskedasticity_230$
## R

```r
library(sandwich)
library(lmtest)

fit <- lm(y ~ x1 + x2, data = dat)

coeftest(
  fit,
  vcov = vcovHC(fit, type = "HC3")
)
```

## Python

```python
fit = sm.OLS.from_formula(
    "y ~ x1 + x2",
    data=df
).fit(cov_type="HC3")

fit.summary()
```
  $mat_reg_heteroskedasticity_230$,
  230,
  'draft',
  'masters',
  4,
  10,
  'Connect mathematical theory to reproducible R and Python workflows.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Robust standard errors in R and Python'
  );

-- ------------------------------------------------------------
-- 240 · Graphical intuition: heteroskedasticity changes residual spread
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: heteroskedasticity changes residual spread',
  $mat_reg_heteroskedasticity_240$
![Fan-shaped residual pattern with increasing variance](/academic/correlation-regression/heteroskedasticity.svg)

The conditional mean may still be correctly centered while uncertainty increases with the fitted level.

That is why coefficient estimates can remain centered correctly while conventional standard errors fail.
  $mat_reg_heteroskedasticity_240$,
  240,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving exact statistical interpretation.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: heteroskedasticity changes residual spread'
  );

-- ------------------------------------------------------------
-- 250 · Common errors and mastery checks: heteroskedasticity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: heteroskedasticity',
  $mat_reg_heteroskedasticity_250$
Common errors include claiming heteroskedasticity automatically biases OLS, using robust SEs as a cure for nonlinear mean misspecification, confusing heteroskedasticity with clustering, and assuming a significant BP test dictates one unique remedy.

### Mastery check

Under exogeneity, heteroskedasticity primarily threatens the classical variance formula and efficiency, not the algebraic OLS coefficient itself.
  $mat_reg_heteroskedasticity_250$,
  250,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'Upper-BSc regression diagnostics through robust covariance and GLS.',
  'OLS sampling theory, variance estimation and matrix algebra.',
  'MAT Advanced Correlation & Regression Standard v0.1. Canonical synthesis spanning BSc regression foundations, MSc linear-model theory and research-level diagnostics, robust inference, geometry and model-misspecification reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'heteroskedasticity'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: heteroskedasticity'
  );
