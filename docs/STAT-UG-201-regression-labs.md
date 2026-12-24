# MAT R04 — Interactive Regression Laboratory catalogue

48 interactive experiment configurations across 12 modules; each tied to an exact R02 lesson ID. The remaining 12 chapters keep their existing textbook material. This stage adds no database rows, grading, enrolments, or release transitions. All examples are synthetic/theoretical.

## Experiment inventory

| Lesson | Curriculum chapter | Interactive experiment |
|---|---|---|
| L01 | Regression as a statistical model | Conditional mean and noise |
| L02 | Vectors, matrices and design matrices | Design matrix and predictions |
| L03 | Inner products, norms and orthogonal projections | Orthogonal projection |
| L05 | QR, singular values and numerical conditioning | Singular values and conditioning |
| L06 | Population regression and conditional mean assumptions | Population mean versus fitted line |
| L07 | Least squares from first principles | Least-squares objective |
| L08 | Covariance, correlation and slope | Correlation versus slope |
| L09 | Fitted values, residuals and sums of squares | Residual sums of squares |
| L11 | The general linear model | Multiple regression surface slice |
| L13 | Partial regression and Frisch-Waugh-Lovell | Frisch–Waugh–Lovell |
| L14 | Omitted variables, confounding and estimands | Omitted variable bias |
| L15 | Interactions, centring and polynomial terms | Interaction and centring |
| L16 | Hat matrices and residual makers | Hat matrix leverage |
| L17 | Orthogonal decomposition and degrees of freedom | Orthogonal sums of squares |
| L18 | Rank deficiency and generalised inverses | Alias and minimum norm |
| L19 | Estimable functions and identifiability | Estimable contrasts |
| L21 | Expectation and covariance of OLS | Sampling covariance |
| L22 | The Gauss-Markov theorem | Gauss–Markov competing estimators |
| L23 | Error variance estimation and quadratic forms | Variance estimation |
| L25 | Gaussian likelihood and estimator risk | Shrinkage risk |
| L26 | Coefficient t tests and confidence intervals | Coefficient confidence interval |
| L28 | Nested-model tests and partial R-squared | Nested-model comparison |
| L29 | Mean-response confidence intervals and prediction intervals | Confidence versus prediction intervals |
| L30 | Simultaneous inference and confidence bands | Pointwise and familywise coverage |
| L32 | One-way ANOVA as a linear model | One-way ANOVA |
| L33 | Factor coding and planned contrasts | Factor contrasts |
| L34 | Two-way factorial models and interactions | Factorial interactions |
| L36 | Multiple comparisons and estimated marginal means | Estimated marginal means |
| L37 | Residual diagnostics and model misspecification | Residual curvature |
| L38 | Leverage, studentised residuals and influence | Influential observations |
| L39 | Heteroscedasticity and sandwich covariance | Classical and sandwich SE |
| L40 | Dependence, clustered observations and inference | Cluster design effect |
| L42 | Multicollinearity, VIF and condition indices | Variance inflation |
| L43 | Response and predictor transformations | Lognormal retransformation |
| L44 | Polynomial bases and regression splines | Spline basis |
| L45 | Model specification and information criteria | AIC versus BIC |
| L47 | Weighted least squares and variance models | Precision-weighted regression |
| L48 | Generalised least squares and whitening | AR(1) whitening |
| L49 | Feasible GLS and estimated covariance | Misspecified weights |
| L50 | Correlated errors and applied GLS | Correlated-error forecasting |
| L51 | Prediction risk and bias-variance decomposition | Prediction bias–variance |
| L52 | Ridge regression and spectral shrinkage | Ridge spectral shrinkage |
| L53 | Lasso and elastic net | LASSO and Elastic Net |
| L54 | Cross-validation, tuning and leakage | Validation selection optimism |
| L56 | Research questions, data quality and analysis plans | Confounding and research estimands |
| L57 | Health and biostatistics case study | Health population standardisation |
| L58 | Economics and social-science case study | Within and between group slopes |
| L60 | Capstone defence and transition to advanced models | Capstone prediction audit |

## Verification and scope

- Model and catalogue compiled with TypeScript strict mode.
- All 1,585 valid discrete slider settings produced finite metrics and chart coordinates; 48 distinct lesson IDs and four labs per module.
- Numerical identity checks include FWL, residual SS decomposition, alias invariance, Cook distance, WLS/GLS equivalence under independence, standardisation and shrinkage risk.
- TSX syntax parsed and guarded integration patch tested against the known learning hierarchy wrapper shape.
- Full Next.js typecheck/build, authenticated navigation, mobile layout, accessibility and browser interaction must still be verified on the actual MAT repository.
- Development preview only when NODE_ENV=development and MAT_REGRESSION_LOCAL_PREVIEW=1. This preview uses no database records; published course access is unchanged.

## Local installation

Run the installer in the actual MAT repository. It refuses new-file collisions or unexpected wrapper shape, backs up existing affected files, runs numerical tests and project typecheck/build, and restores changed source if a check fails. No automatic staging, commit, push, or deployment.

Run `node scripts/mat-regression-labs-test.cjs` to repeat the numeric checks after installation.

## Preview

Use `MAT_REGRESSION_LOCAL_PREVIEW=1 npm run dev -- --port 3001`, then visit `http://localhost:3001/dev/regression-labs`. The route returns 404 in production or when the preview flag is absent (subject to the existing middleware).
