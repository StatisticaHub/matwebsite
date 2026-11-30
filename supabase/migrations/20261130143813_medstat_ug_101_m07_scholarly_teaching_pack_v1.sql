-- MAT MEDSTAT-UG-101 M07 · Association & Regression in Health Research
-- 132 scholarly sections · 96 teaching-intelligence records · 12 custom visuals
begin;


do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M07'
    and l.lesson_number between 33 and 38;

  if v_count <> 6 then
    raise exception 'MEDSTAT M07 identity gate failed: expected lessons 33-38, found %.', v_count;
  end if;
end;
$identity$;


with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (33,255,5,'Develop covariance and correlation from first principles; compare Pearson and Spearman; use graphical diagnostics; enforce strict association-versus-causation boundaries.','Calculate and interpret covariance/correlation, distinguish linear from monotonic association, identify outlier/nonlinear structure, and avoid causal overinterpretation.'),
  (34,280,5,'Derive simple OLS from the least-squares criterion, connect slope with covariance/correlation, develop inference and prediction, and enforce assumption-aware interpretation.','Derive OLS slope/intercept, interpret coefficients and residuals, distinguish confidence from prediction intervals, and diagnose simple-regression assumptions.'),
  (35,295,5,'Extend OLS to multiple predictors and matrix form; teach conditional coefficients, confounding, causal covariate roles, multicollinearity and principled adjustment.','Interpret adjusted coefficients, derive matrix OLS, distinguish confounding from mediation/collider adjustment, and diagnose collinearity and overadjustment.'),
  (36,285,5,'Teach indicator coding, reference groups, interactions, nonlinear terms and effect modification with precise conditional interpretation and visualisation.','Encode factors, interpret interaction models, calculate subgroup-specific slopes and contrasts, and distinguish effect modification from confounding.'),
  (37,295,5,'Treat diagnostics as targeted model checks; cover residual structure, heteroscedasticity, leverage, influence, transformations, robust SEs and internal/external validation.','Diagnose model failures, distinguish leverage from influence, choose transformations/robust methods appropriately, and evaluate generalisability.'),
  (38,310,5,'Derive logistic regression from odds and Bernoulli likelihood; develop coefficient/OR interpretation, likelihood inference, interactions, separation, calibration and prediction.','Fit and interpret logistic models, convert logits to probabilities, understand maximum likelihood and adjusted ORs, and evaluate discrimination/calibration and sparse-data problems.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u
join public.academic_course_modules m on m.module_key='M07'
join public.academic_courses c on c.id=m.course_id and c.code='MEDSTAT-UG-101'
where l.module_id=m.id
  and l.lesson_number=u.lesson_number;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Association is a structural question',
  $med_m07_l33_s1_body$
Association asks how variables vary together. A single coefficient is never the whole analysis: the direction, functional form, spread, clusters and influential observations should first be understood graphically.

For random variables $X$ and $Y$,

$$
\operatorname{Cov}(X,Y)=E[(X-\mu_X)(Y-\mu_Y)].
$$

Pearson correlation standardises covariance:

$$
\rho_{XY}=
\frac{\operatorname{Cov}(X,Y)}{\sigma_X\sigma_Y}.
$$

### Biomedical interpretation
Examples include age with systolic blood pressure, biomarker concentration with disease severity, or dose with physiological response.

### Interpretation safeguard
Association does not identify a causal mechanism.

![Covariance and correlation geometry](/academic/medstat-ug-101/m07/covariance-correlation.svg)
$med_m07_l33_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $med_m07_l33_s2_body$
Before proceeding, the learner should understand expectation, variance, standard deviation and centred deviations.

Ask why the product

$$
(X-\mu_X)(Y-\mu_Y)
$$

is positive when both variables lie on the same side of their means and negative when they lie on opposite sides.

### Biomedical interpretation
The sign of centred cross-products is the intuitive engine of covariance.

### Interpretation safeguard
Failure to distinguish variance from covariance should be corrected before correlation is introduced.
$med_m07_l33_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'covariance',
  'theory',
  'Population covariance',
  $med_m07_l33_s3_body$
Covariance measures average joint deviation from the two means. Positive covariance indicates concordant movement; negative covariance indicates discordant movement.

$$
\operatorname{Cov}(X,Y)
=
E[(X-\mu_X)(Y-\mu_Y)].
$$

### Biomedical interpretation
If older participants tend to have higher systolic BP, age and BP may show positive covariance.

### Interpretation safeguard
Covariance magnitude depends on measurement units and therefore is not directly comparable across differently scaled variables.
$med_m07_l33_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cov-identity',
  'theory',
  'Covariance identity',
  $med_m07_l33_s4_body$
Expanding the centred product yields a useful computational identity.

$$
\begin{aligned}
\operatorname{Cov}(X,Y)
&=
E[(X-\mu_X)(Y-\mu_Y)]\\
&=
E[XY]-E[X]E[Y].
\end{aligned}
$$

### Biomedical interpretation
This identity appears repeatedly in regression derivations and variance calculations.

### Interpretation safeguard
It requires finite expectations for the relevant terms.
$med_m07_l33_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sample-cov',
  'theory',
  'Sample covariance',
  $med_m07_l33_s5_body$
Sample covariance estimates population covariance from paired observations.

$$
s_{XY}
=
\frac{1}{n-1}
\sum_{i=1}^{n}
(x_i-\bar x)(y_i-\bar y).
$$

### Biomedical interpretation
The denominator $n-1$ parallels the unbiased sample-variance correction.

### Interpretation safeguard
Always preserve pairing: $x_i$ must be paired with the corresponding $y_i$.
$med_m07_l33_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'pearson',
  'theory',
  'Pearson correlation',
  $med_m07_l33_s6_body$
Pearson correlation converts covariance to a dimensionless measure of linear association.

$$
r=
\frac{s_{XY}}{s_Xs_Y},
\qquad
-1\le r\le1.
$$

### Biomedical interpretation
A value near $1$ indicates strong positive linear pattern; near $-1$, strong negative linear pattern.

### Interpretation safeguard
A value near zero does not rule out a strong nonlinear relationship.
$med_m07_l33_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'bound',
  'theory',
  'Why correlation is bounded',
  $med_m07_l33_s7_body$
The Cauchy–Schwarz inequality provides the mathematical bound on correlation.

$$
|\operatorname{Cov}(X,Y)|
\le
\sigma_X\sigma_Y
\quad\Longrightarrow\quad
|\rho|\le1.
$$

### Biomedical interpretation
Perfect correlation occurs only under an exact linear relationship, up to sign and scale.

### Interpretation safeguard
Near-perfect correlation in empirical medical data should trigger checks for duplicated variables or deterministic transformations.
$med_m07_l33_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'scale',
  'theory',
  'Scale invariance',
  $med_m07_l33_s8_body$
Positive linear rescaling changes covariance but not correlation.

If $U=a+bX$ and $V=c+dY$ with $b,d>0$,

$$
\operatorname{Corr}(U,V)=\operatorname{Corr}(X,Y).
$$

### Biomedical interpretation
Changing age from years to months does not alter Pearson correlation.

### Interpretation safeguard
Reversing one scale changes the correlation sign.
$med_m07_l33_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'zero-independence',
  'theory',
  'Zero correlation is not independence',
  $med_m07_l33_s9_body$
Independence implies zero covariance under finite moments, but zero covariance does not generally imply independence.

A classic nonlinear example is

$$
Y=X^2
$$

with a symmetric distribution of $X$ around zero, for which $\operatorname{Cov}(X,Y)$ can be zero despite deterministic dependence.

### Biomedical interpretation
This matters when biomarkers have U-shaped or threshold relationships with outcomes.

### Interpretation safeguard
Do not interpret $r\approx0$ as evidence that variables are unrelated.
$med_m07_l33_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'scatter',
  'application',
  'Scatterplots before coefficients',
  $med_m07_l33_s10_body$
A scatterplot should precede correlation calculation. It reveals curvature, clusters, unequal spread, restricted range and outliers.

### Biomedical interpretation
Plotting biomarker against outcome may show a plateau that a single correlation coefficient hides.

### Interpretation safeguard
Numerical summaries can be identical across datasets with very different geometry.
$med_m07_l33_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'outlier',
  'application',
  'Outlier sensitivity',
  $med_m07_l33_s11_body$
Pearson correlation is sensitive to influential observations because extreme values affect both covariance and standard deviations.

### Biomedical interpretation
A single recording error in a laboratory measurement can create or erase an apparent association.

### Interpretation safeguard
Outliers should be investigated, not automatically deleted.
$med_m07_l33_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'spearman',
  'theory',
  'Spearman rank correlation',
  $med_m07_l33_s12_body$
Spearman correlation applies Pearson correlation to ranks and therefore targets monotonic rather than strictly linear association.

If $R_i$ and $S_i$ are the ranks,

$$
r_s=\operatorname{Corr}(R,S).
$$

### Biomedical interpretation
Useful when a biomarker–response relationship is monotonic but nonlinear.

### Interpretation safeguard
Spearman correlation is not assumption-free and can be affected by ties.
$med_m07_l33_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'monotonic',
  'theory',
  'Linear versus monotonic relationships',
  $med_m07_l33_s13_body$
A monotonic relationship preserves ordering while allowing curvature.

### Biomedical interpretation
A steadily increasing dose-response curve that flattens at high doses may have high Spearman but lower Pearson correlation.

### Interpretation safeguard
Choose the coefficient according to the scientific structure, not a normality-test result.
$med_m07_l33_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'correlation-r2',
  'theory',
  'Correlation and simple-regression R-squared',
  $med_m07_l33_s14_body$
In simple linear regression with an intercept, squared Pearson correlation equals the model $R^2$.

$$
R^2=r_{XY}^2.
$$

### Biomedical interpretation
This links two summaries of the same one-predictor linear geometry.

### Interpretation safeguard
The identity does not extend naively to every multivariable or nonlinear setting.
$med_m07_l33_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'confounding',
  'application',
  'Confounding can create crude correlation',
  $med_m07_l33_s15_body$
A third variable can generate or mask a crude association between two measured variables.

### Biomedical interpretation
If age influences both physical activity and blood pressure, the activity–BP correlation can partly reflect age structure.

### Interpretation safeguard
Correlation adjustment alone does not establish causality.
$med_m07_l33_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ecological',
  'application',
  'Ecological correlation',
  $med_m07_l33_s16_body$
Group-level correlations need not reproduce individual-level relationships.

### Biomedical interpretation
A country-level correlation between dietary exposure and disease rate cannot automatically be interpreted as an individual risk relationship.

### Interpretation safeguard
The unit of analysis must match the scientific claim.
$med_m07_l33_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'restriction',
  'application',
  'Range restriction',
  $med_m07_l33_s17_body$
Correlation depends on the variability represented in the sampled population.

### Biomedical interpretation
Restricting a study to normotensive participants can attenuate an age–BP correlation.

### Interpretation safeguard
Comparing correlations across populations with different ranges can be misleading.
$med_m07_l33_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'agreement',
  'application',
  'Correlation is not agreement',
  $med_m07_l33_s18_body$
Two measurement methods can be highly correlated but systematically disagree.

If

$$
Y=X+20,
$$

then correlation can be $1$ even though one method is biased upward by 20 units.

### Biomedical interpretation
Agreement requires methods such as difference analysis or Bland–Altman approaches.

### Interpretation safeguard
Do not use high correlation as proof that two devices are interchangeable.
$med_m07_l33_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'inference',
  'theory',
  'Inference for correlation',
  $med_m07_l33_s19_body$
Under suitable assumptions, correlation estimates can be accompanied by confidence intervals or tests.

For testing zero Pearson correlation under bivariate Normal assumptions,

$$
t=
\frac{r\sqrt{n-2}}{\sqrt{1-r^2}}
$$

has a $t_{n-2}$ distribution under $H_0:\rho=0$.

### Biomedical interpretation
An interval communicates uncertainty better than a significance label.

### Interpretation safeguard
A statistically significant tiny correlation may still be clinically negligible.
$med_m07_l33_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python workflow',
  $med_m07_l33_s20_body$
Computation should accompany graphical inspection.

```r
plot(x, y)
cov(x, y)
cor(x, y, method = "pearson")
cor(x, y, method = "spearman")
```

```python
from scipy.stats import pearsonr, spearmanr
pearsonr(x, y)
spearmanr(x, y)
```

### Biomedical interpretation
Report the coefficient with a plot and, where appropriate, a confidence interval.

### Interpretation safeguard
Do not report significance stars alone.
$med_m07_l33_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'misconception',
  'misconception',
  'Common association misconceptions',
  $med_m07_l33_s21_body$
Typical errors include treating correlation as causation, interpreting zero correlation as independence, equating correlation with agreement, and ignoring nonlinear structure.

### Biomedical interpretation
These mistakes are especially dangerous in observational health datasets with strong confounding.

### Interpretation safeguard
Always state what the coefficient does and does not measure.
$med_m07_l33_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery synthesis',
  $med_m07_l33_s22_body$
Mastery requires moving between centred cross-products, covariance, standardisation, scatterplot geometry and scientific interpretation.

The learner should be able to derive

$$
\operatorname{Cov}(X,Y)=E[XY]-E[X]E[Y]
$$

and explain why

$$
r=\frac{s_{XY}}{s_Xs_Y}
$$

captures linear association.

### Biomedical interpretation
They should also justify Pearson versus Spearman and recognise confounding, range restriction and outlier sensitivity.

### Interpretation safeguard
Association must remain distinct from causal explanation.
$med_m07_l33_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Regression models a conditional mean',
  $med_m07_l34_s1_body$
Simple linear regression represents how the expected outcome changes with a predictor.

$$
E[Y\mid X=x]=\beta_0+\beta_1x,
$$

or equivalently

$$
Y_i=\beta_0+\beta_1X_i+\varepsilon_i.
$$

### Biomedical interpretation
Example: fitted mean systolic BP as a function of age.

### Interpretation safeguard
The model describes a mean relationship, not a deterministic individual rule.

![Simple regression geometry](/academic/medstat-ug-101/m07/simple-regression-geometry.svg)
$med_m07_l34_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $med_m07_l34_s2_body$
The learner should understand covariance, variance, conditional means and residual variation.

Ask them to identify $\beta_0$, $\beta_1$ and $\varepsilon_i$ in

$$
Y_i=\beta_0+\beta_1X_i+\varepsilon_i.
$$

### Biomedical interpretation
The slope is an average conditional contrast on the outcome scale.

### Interpretation safeguard
Do not proceed if error terms are being interpreted as measurement error only.
$med_m07_l34_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'criterion',
  'theory',
  'Least-squares criterion',
  $med_m07_l34_s3_body$
OLS chooses the line that minimises the sum of squared vertical residuals.

$$
SSE(b_0,b_1)
=
\sum_{i=1}^{n}
(y_i-b_0-b_1x_i)^2.
$$

### Biomedical interpretation
Squared loss gives larger penalty to large residuals.

### Interpretation safeguard
OLS is therefore sensitive to extreme outcome values.
$med_m07_l34_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'normal-equations',
  'theory',
  'Normal equations',
  $med_m07_l34_s4_body$
Differentiating SSE with respect to $b_0$ and $b_1$ produces the first-order conditions.

$$
\sum_i(y_i-b_0-b_1x_i)=0,
$$

$$
\sum_i x_i(y_i-b_0-b_1x_i)=0.
$$

### Biomedical interpretation
These equations characterise the least-squares optimum.

### Interpretation safeguard
Calling them 'normal' does not mean they assume Normal data.
$med_m07_l34_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'intercept',
  'theory',
  'Deriving the intercept',
  $med_m07_l34_s5_body$
The first normal equation implies the fitted line passes through the data centroid.

$$
\hat\beta_0
=
\bar y-\hat\beta_1\bar x.
$$

### Biomedical interpretation
Centering $X$ can make the intercept correspond to a clinically meaningful reference value.

### Interpretation safeguard
An intercept at $X=0$ may be meaningless when zero lies far outside the data range.
$med_m07_l34_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'slope',
  'theory',
  'Deriving the slope',
  $med_m07_l34_s6_body$
Substituting the intercept result into the second normal equation gives the OLS slope.

$$
\hat\beta_1
=
\frac{
\sum_i(x_i-\bar x)(y_i-\bar y)
}{
\sum_i(x_i-\bar x)^2
}.
$$

### Biomedical interpretation
The numerator captures joint variation; the denominator captures predictor variation.

### Interpretation safeguard
A slope is undefined when the predictor has no variation.
$med_m07_l34_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'slope-cov',
  'theory',
  'Slope as covariance over variance',
  $med_m07_l34_s7_body$
The slope can be expressed using sample covariance and variance.

$$
\hat\beta_1
=
\frac{s_{XY}}{s_X^2}.
$$

### Biomedical interpretation
This creates a direct bridge between association measures and regression.

### Interpretation safeguard
Regression retains units whereas correlation standardises both variables.
$med_m07_l34_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'slope-r',
  'theory',
  'Slope and correlation',
  $med_m07_l34_s8_body$
Using $s_{XY}=rs_Xs_Y$ gives a useful identity.

$$
\hat\beta_1
=
r\frac{s_Y}{s_X}.
$$

### Biomedical interpretation
Strong correlation can correspond to very different slopes depending on measurement scales.

### Interpretation safeguard
Do not compare raw slopes across differently scaled predictors without context.
$med_m07_l34_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'fitted-residual',
  'theory',
  'Fitted values and residuals',
  $med_m07_l34_s9_body$
Each observation decomposes into fitted mean plus residual.

$$
\hat y_i=\hat\beta_0+\hat\beta_1x_i,
\qquad
e_i=y_i-\hat y_i.
$$

### Biomedical interpretation
Residuals estimate unexplained deviation from the fitted conditional mean.

### Interpretation safeguard
Residuals are not identical to unobservable true errors.
$med_m07_l34_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'residual-properties',
  'theory',
  'OLS residual identities',
  $med_m07_l34_s10_body$
With an intercept, OLS residuals satisfy important orthogonality properties.

$$
\sum_i e_i=0,
$$

and

$$
\sum_i x_i e_i=0.
$$

### Biomedical interpretation
These follow from the normal equations.

### Interpretation safeguard
They are algebraic properties of the fitted sample, not evidence that assumptions are true.
$med_m07_l34_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sumsquares',
  'theory',
  'Sums-of-squares decomposition',
  $med_m07_l34_s11_body$
Outcome variability can be partitioned into fitted and residual components.

$$
SST=\sum_i(y_i-\bar y)^2,
$$

$$
SSE=\sum_i(y_i-\hat y_i)^2,
$$

$$
SSR=SST-SSE.
$$

### Biomedical interpretation
This decomposition underpins $R^2$.

### Interpretation safeguard
Explained variation is not equivalent to causal explanation.
$med_m07_l34_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'r2',
  'theory',
  'Coefficient of determination',
  $med_m07_l34_s12_body$
$R^2$ describes the proportion of sample outcome variation accounted for by the fitted linear model.

$$
R^2
=
1-\frac{SSE}{SST}.
$$

### Biomedical interpretation
In simple regression with an intercept, $R^2=r^2$.

### Interpretation safeguard
High $R^2$ does not guarantee transportability or causal validity.
$med_m07_l34_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'assumptions',
  'theory',
  'Core OLS assumptions',
  $med_m07_l34_s13_body$
Key assumptions concern conditional mean structure, exogeneity, independence and variance.

A central condition is

$$
E[\varepsilon_i\mid X_i]=0.
$$

Classical homoscedastic inference also assumes

$$
\operatorname{Var}(\varepsilon_i\mid X_i)=\sigma^2.
$$

### Biomedical interpretation
Normality is mainly relevant for exact small-sample t/F inference.

### Interpretation safeguard
Do not confuse linearity with Normality.
$med_m07_l34_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'var-slope',
  'theory',
  'Variance of the slope estimator',
  $med_m07_l34_s14_body$
Under independent homoscedastic errors, slope precision depends on residual variance and predictor spread.

$$
\operatorname{Var}(\hat\beta_1\mid X)
=
\frac{\sigma^2}{
\sum_i(x_i-\bar x)^2
}.
$$

### Biomedical interpretation
Greater predictor spread increases information about the slope.

### Interpretation safeguard
Restricted-range studies may estimate slopes imprecisely.
$med_m07_l34_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'resid-var',
  'theory',
  'Residual variance estimate',
  $med_m07_l34_s15_body$
Because two regression parameters are estimated, residual variance uses $n-2$ degrees of freedom.

$$
s^2
=
\frac{SSE}{n-2}.
$$

### Biomedical interpretation
$s$ estimates the residual SD around the line.

### Interpretation safeguard
It should not be confused with the SD of raw outcomes.
$med_m07_l34_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'se-slope',
  'theory',
  'Standard error and t inference',
  $med_m07_l34_s16_body$
The estimated slope SE is

$$
SE(\hat\beta_1)
=
\frac{s}{
\sqrt{\sum_i(x_i-\bar x)^2}
}.
$$

For $H_0:\beta_1=0$,

$$
t=
\frac{\hat\beta_1}{SE(\hat\beta_1)}
\sim t_{n-2}
$$

under the classical Normal-error model.

### Biomedical interpretation
The CI communicates plausible slope magnitudes in outcome units per predictor unit.

### Interpretation safeguard
A small p-value does not make the association clinically important.
$med_m07_l34_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked',
  'worked_example',
  'Worked OLS derivation',
  $med_m07_l34_s17_body$
Suppose centred cross-products and predictor squares are available.

If

$$
\sum(x_i-\bar x)(y_i-\bar y)=120
$$

and

$$
\sum(x_i-\bar x)^2=200,
$$

then

$$
\hat\beta_1=0.60.
$$

If $\bar x=50$ and $\bar y=130$,

$$
\hat\beta_0=100.
$$

### Biomedical interpretation
The fitted mean is therefore $\hat y=100+0.60x$.

### Interpretation safeguard
The slope remains associational unless stronger assumptions justify a causal interpretation.
$med_m07_l34_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mean-ci',
  'theory',
  'Confidence interval for mean response',
  $med_m07_l34_s18_body$
At $x_0$, regression can estimate the conditional mean outcome and its uncertainty.

$$
\hat y_0
=
\hat\beta_0+\hat\beta_1x_0.
$$

### Biomedical interpretation
A mean-response CI describes uncertainty around $E[Y\mid X=x_0]$.

### Interpretation safeguard
It does not describe individual outcome variability.
$med_m07_l34_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prediction',
  'theory',
  'Prediction interval',
  $med_m07_l34_s19_body$
Prediction for a new individual includes both mean-estimation uncertainty and residual variability.

### Biomedical interpretation
Prediction intervals are wider than confidence intervals for the mean response.

### Interpretation safeguard
These two intervals answer different questions.

![Mean CI versus prediction interval](/academic/medstat-ug-101/m07/mean-vs-prediction.svg)
$med_m07_l34_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'extrapolation',
  'application',
  'Extrapolation',
  $med_m07_l34_s20_body$
Regression predictions outside the observed predictor range require unverified assumptions that the fitted functional form continues.

### Biomedical interpretation
Physiological relationships often flatten, accelerate or reverse outside observed ranges.

### Interpretation safeguard
A precise extrapolated prediction can still be scientifically unjustified.
$med_m07_l34_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python simple regression',
  $med_m07_l34_s21_body$
Software should be used after the algebraic structure is understood.

```r
fit <- lm(y ~ x, data = dat)
summary(fit)
confint(fit)
```

```python
import statsmodels.formula.api as smf
fit = smf.ols("y ~ x", data=dat).fit()
print(fit.summary())
```

### Biomedical interpretation
Inspect coefficient units, CI, residual diagnostics and data range.

### Interpretation safeguard
Do not interpret significance stars in isolation.
$med_m07_l34_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery synthesis',
  $med_m07_l34_s22_body$
Mastery requires deriving and interpreting the fitted line rather than treating regression as a software routine.

The learner should be able to derive

$$
\hat\beta_1=
\frac{\sum(x-\bar x)(y-\bar y)}
{\sum(x-\bar x)^2}
$$

and

$$
\hat\beta_0=\bar y-\hat\beta_1\bar x.
$$

### Biomedical interpretation
They should also distinguish residual SD, slope SE, mean-response CI and prediction interval.

### Interpretation safeguard
Regression coefficients must be interpreted within the model and study design.
$med_m07_l34_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Multiple regression models conditional structure',
  $med_m07_l35_s1_body$
Multiple regression estimates the conditional mean of $Y$ given several predictors.

$$
E[Y\mid X_1,\ldots,X_p]
=
\beta_0+\beta_1X_1+\cdots+\beta_pX_p.
$$

### Biomedical interpretation
Adjusted coefficients compare individuals at common values of the other included predictors.

### Interpretation safeguard
Conditional association is not automatically causal.

![Crude versus adjusted association](/academic/medstat-ug-101/m07/crude-adjusted.svg)
$med_m07_l35_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $med_m07_l35_s2_body$
The learner should already interpret a simple slope and understand confounding conceptually.

Ask what $\beta_1$ means in

$$
Y=\beta_0+\beta_1X+\beta_2Z+\varepsilon.
$$

### Biomedical interpretation
The answer must include 'holding $Z$ fixed'.

### Interpretation safeguard
If the learner interprets $\beta_1$ as a crude association, revisit conditioning.
$med_m07_l35_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'matrix',
  'theory',
  'Matrix model',
  $med_m07_l35_s3_body$
Multiple regression can be written compactly in matrix form.

$$
\mathbf{Y}
=
\mathbf{X}\boldsymbol{\beta}
+
\boldsymbol{\varepsilon}.
$$

### Biomedical interpretation
Rows correspond to observations and columns to model terms.

### Interpretation safeguard
The design matrix depends on coding choices.
$med_m07_l35_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'matrix-sse',
  'theory',
  'Matrix least squares',
  $med_m07_l35_s4_body$
OLS minimises the quadratic loss

$$
SSE
=
(\mathbf{Y}-\mathbf{X}\boldsymbol{\beta})^\top
(\mathbf{Y}-\mathbf{X}\boldsymbol{\beta}).
$$

### Biomedical interpretation
This is the multivariable extension of squared vertical residuals.

### Interpretation safeguard
The objective alone does not determine causal interpretation.
$med_m07_l35_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'matrix-derivation',
  'theory',
  'Deriving the OLS matrix estimator',
  $med_m07_l35_s5_body$
Differentiating the quadratic criterion yields the matrix normal equations.

$$
\mathbf{X}^\top\mathbf{X}\hat{\boldsymbol{\beta}}
=
\mathbf{X}^\top\mathbf{Y}.
$$

If $\mathbf{X}^\top\mathbf{X}$ is invertible,

$$
\hat{\boldsymbol{\beta}}
=
(\mathbf{X}^\top\mathbf{X})^{-1}
\mathbf{X}^\top\mathbf{Y}.
$$

### Biomedical interpretation
This formula underpins standard linear-model software.

### Interpretation safeguard
Near-singularity produces unstable coefficients.
$med_m07_l35_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'conditional',
  'theory',
  'Conditional coefficient interpretation',
  $med_m07_l35_s6_body$
For continuous $X_j$, $\beta_j$ describes the expected outcome difference per unit $X_j$ while other model predictors are held fixed.

### Biomedical interpretation
Example: an age coefficient adjusted for BMI compares people of different ages at the same fitted BMI value.

### Interpretation safeguard
Holding variables fixed is a model contrast, not necessarily a feasible intervention.
$med_m07_l35_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'fwl',
  'theory',
  'Frisch–Waugh–Lovell theorem intuition',
  $med_m07_l35_s7_body$
A multiple-regression coefficient can be understood through residualisation.

Conceptually:

1. remove from $X_1$ the linear part explained by the other predictors;
2. remove from $Y$ the linear part explained by those predictors;
3. regress residualised $Y$ on residualised $X_1$.

### Biomedical interpretation
This shows that adjusted coefficients use variation in $X_1$ not linearly shared with the adjustment variables.

### Interpretation safeguard
Residualisation is a mathematical decomposition, not a causal guarantee.
$med_m07_l35_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'confounding',
  'theory',
  'Confounding',
  $med_m07_l35_s8_body$
Confounding occurs when a third variable creates distortion in an exposure–outcome association because of the data-generating structure.

### Biomedical interpretation
Age may confound an association between medication use and mortality if age influences both treatment assignment and mortality.

### Interpretation safeguard
Statistical association alone is insufficient for deciding whether a variable is a confounder.
$med_m07_l35_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'crude-adjusted',
  'application',
  'Crude versus adjusted estimates',
  $med_m07_l35_s9_body$
Comparing crude and adjusted coefficients can show how conditioning changes an estimate.

For example,

$$
\hat\beta_{\text{crude}}=-4.0,
\qquad
\hat\beta_{\text{adjusted}}=-1.5.
$$

### Biomedical interpretation
Adjustment may remove some confounding or may introduce other changes.

### Interpretation safeguard
A coefficient change is not a formal proof of confounding.
$med_m07_l35_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'causal-roles',
  'application',
  'Covariates have different causal roles',
  $med_m07_l35_s10_body$
Potential covariates include confounders, mediators, colliders, instruments and precision variables.

### Biomedical interpretation
Each role has different implications for adjustment.

### Interpretation safeguard
More covariates do not automatically mean less bias.
$med_m07_l35_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mediator',
  'application',
  'Mediator adjustment changes the estimand',
  $med_m07_l35_s11_body$
If exposure affects mediator and mediator affects outcome, controlling for the mediator blocks part of the pathway.

A simple structure is

$$
X\rightarrow M\rightarrow Y.
$$

### Biomedical interpretation
Adjustment for $M$ may move from total-effect estimation toward a direct-effect estimand.

### Interpretation safeguard
Do not label mediator-adjusted estimates as total effects.
$med_m07_l35_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'collider',
  'application',
  'Collider bias',
  $med_m07_l35_s12_body$
Conditioning on a common effect of two variables can create an association between them.

$$
X\rightarrow C\leftarrow U.
$$

### Biomedical interpretation
If $U$ also affects the outcome, adjustment for $C$ can bias the $X$ coefficient.

### Interpretation safeguard
Collider adjustment is a central reason automated 'include everything' strategies can fail.
$med_m07_l35_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'precision',
  'application',
  'Precision variables',
  $med_m07_l35_s13_body$
A covariate strongly related to outcome but not exposure can improve precision without being a confounder.

### Biomedical interpretation
Baseline outcome adjustment in randomised trials is a common example.

### Interpretation safeguard
Precision adjustment and confounding control are different motivations.
$med_m07_l35_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'varcov',
  'theory',
  'Coefficient variance–covariance matrix',
  $med_m07_l35_s14_body$
Under independent homoscedastic errors,

$$
\operatorname{Var}(\hat{\boldsymbol{\beta}}\mid\mathbf{X})
=
\sigma^2
(\mathbf{X}^\top\mathbf{X})^{-1}.
$$

### Biomedical interpretation
Diagonal entries determine coefficient variances; off-diagonal entries quantify covariance between estimates.

### Interpretation safeguard
Uncertainty depends on predictor geometry, not only sample size.
$med_m07_l35_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'multicollinearity',
  'theory',
  'Multicollinearity',
  $med_m07_l35_s15_body$
Strong linear dependence among predictors makes coefficients unstable and inflates their SEs.

### Biomedical interpretation
Age and years-since-diagnosis may be strongly related in some cohorts.

### Interpretation safeguard
Collinearity does not necessarily harm prediction, but it can harm coefficient interpretation.
$med_m07_l35_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'vif',
  'theory',
  'Variance inflation factor',
  $med_m07_l35_s16_body$
VIF quantifies how much predictor redundancy inflates a coefficient variance.

$$
VIF_j
=
\frac{1}{1-R_j^2},
$$

where $R_j^2$ comes from regressing $X_j$ on the other predictors.

### Biomedical interpretation
A high VIF signals unstable partial information.

### Interpretation safeguard
There is no universal cutoff that replaces scientific judgement.
$med_m07_l35_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked',
  'worked_example',
  'Worked adjusted-model interpretation',
  $med_m07_l35_s17_body$
Suppose the fitted model is

$$
\widehat{SBP}
=
90+0.55(\text{age})+0.80(\text{BMI}).
$$

A 10-year age difference at fixed BMI corresponds to

$$
10(0.55)=5.5\text{ mmHg}.
$$

### Biomedical interpretation
A 5-unit BMI difference at fixed age corresponds to 4.0 mmHg.

### Interpretation safeguard
These are conditional fitted contrasts, not automatically causal effects.
$med_m07_l35_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'categorical',
  'application',
  'Categorical adjustment variables',
  $med_m07_l35_s18_body$
A $k$-level factor is typically represented using $k-1$ indicator variables plus a reference category.

### Biomedical interpretation
Changing the reference category changes coefficient labels but not fitted values.

### Interpretation safeguard
Interpret each contrast relative to the stated reference.
$med_m07_l35_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'standardised',
  'application',
  'Standardised coefficients',
  $med_m07_l35_s19_body$
Standardising variables can put coefficients on SD-based scales.

If $Z_X=(X-\bar X)/s_X$, a coefficient for $Z_X$ describes change in outcome per one-SD predictor difference.

### Biomedical interpretation
This can help numerical comparison.

### Interpretation safeguard
Standardised coefficients are not universal measures of causal or clinical importance.
$med_m07_l35_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'selection',
  'application',
  'Data-driven variable selection',
  $med_m07_l35_s20_body$
Repeated stepwise testing can produce unstable models, biased coefficients and optimistic p-values.

### Biomedical interpretation
Prespecification and subject-matter reasoning are usually preferable for explanatory modelling.

### Interpretation safeguard
Selection uncertainty should not be ignored.
$med_m07_l35_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python multiple regression',
  $med_m07_l35_s21_body$
Software should be used to verify an explicitly stated model.

```r
fit <- lm(
  y ~ exposure + age + bmi + sex,
  data = dat
)
summary(fit)
```

```python
fit = smf.ols(
    "y ~ exposure + age + bmi + C(sex)",
    data=dat
).fit()
```

### Biomedical interpretation
Inspect adjusted estimates, CIs, diagnostics and coding.

### Interpretation safeguard
Do not equate adjusted with unbiased.
$med_m07_l35_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery synthesis',
  $med_m07_l35_s22_body$
Mastery requires matrix OLS, conditional interpretation and causal-role reasoning.

The learner should derive

$$
\hat{\boldsymbol{\beta}}
=
(\mathbf{X}^\top\mathbf{X})^{-1}\mathbf{X}^\top\mathbf{Y}
$$

and explain

$$
\operatorname{Var}(\hat{\boldsymbol{\beta}}\mid X)
=
\sigma^2(X^\top X)^{-1}.
$$

### Biomedical interpretation
They should distinguish confounders, mediators, colliders, precision variables and multicollinearity.

### Interpretation safeguard
Adjustment strategy must follow the estimand and data-generating structure.
$med_m07_l35_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Regression can represent groups and heterogeneous effects',
  $med_m07_l36_s1_body$
Categorical predictors enter regression through coding, while interactions allow one association to vary with another variable.

A basic interaction model is

$$
E[Y\mid X,Z]
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ.
$$

### Biomedical interpretation
Treatment effects may differ by baseline severity, age or biomarker level.

### Interpretation safeguard
Interactions are scale-specific.

![Interaction slopes](/academic/medstat-ug-101/m07/interaction-slopes.svg)
$med_m07_l36_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $med_m07_l36_s2_body$
The learner should understand conditional coefficients in multiple regression.

Ask what $\beta_2$ means in

$$
Y=\beta_0+\beta_1X+\beta_2Z
$$

when $Z$ is coded 0/1.

### Biomedical interpretation
The answer should be a conditional group contrast.

### Interpretation safeguard
If reference coding is unclear, revisit dummy variables.
$med_m07_l36_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'binary',
  'theory',
  'Binary indicator coding',
  $med_m07_l36_s3_body$
Let $Z=1$ denote the exposed group and $Z=0$ the reference.

$$
E[Y\mid Z=0]=\beta_0,
$$

$$
E[Y\mid Z=1]=\beta_0+\beta_1.
$$

### Biomedical interpretation
Thus $\beta_1$ is the mean group difference.

### Interpretation safeguard
The interpretation depends on which group is coded as reference.
$med_m07_l36_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'multilevel',
  'theory',
  'Multi-level categorical predictors',
  $med_m07_l36_s4_body$
A factor with $k$ categories typically uses $k-1$ indicators with an intercept.

### Biomedical interpretation
Each coefficient compares one category with the reference category.

### Interpretation safeguard
Do not interpret individual dummy coefficients as the overall factor test.
$med_m07_l36_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'reference',
  'application',
  'Reference categories',
  $med_m07_l36_s5_body$
Changing the reference category changes parameterisation but not fitted values.

### Biomedical interpretation
Choose clinically meaningful reference groups whenever possible.

### Interpretation safeguard
Always state the reference category in reports.
$med_m07_l36_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'overall',
  'theory',
  'Joint test of a factor',
  $med_m07_l36_s6_body$
A multi-level factor can be tested through a joint null hypothesis.

$$
H_0:
\beta_1=\beta_2=\cdots=\beta_{k-1}=0.
$$

### Biomedical interpretation
This evaluates whether the factor contributes to the model as a whole.

### Interpretation safeguard
Multiple individual p-values do not substitute for the overall test.
$med_m07_l36_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'interaction',
  'theory',
  'Continuous-by-binary interaction',
  $med_m07_l36_s7_body$
With $Z\in\{0,1\}$, the interaction coefficient changes the slope of $X$.

If

$$
E[Y]
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ,
$$

then the slope for $Z=0$ is

$$
\beta_1,
$$

and for $Z=1$ is

$$
\beta_1+\beta_3.
$$

### Biomedical interpretation
$\beta_3$ is the difference between slopes.

### Interpretation safeguard
The main effect $\beta_1$ is conditional on $Z=0$.
$med_m07_l36_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'main-effects',
  'theory',
  'Main effects become conditional',
  $med_m07_l36_s8_body$
Once an interaction is included, lower-order coefficients no longer represent average effects.

The group difference at predictor value $X=x$ is

$$
\beta_2+\beta_3x.
$$

### Biomedical interpretation
This contrast can vary substantially across the predictor range.

### Interpretation safeguard
Do not interpret $\beta_2$ without stating the value of $X$.
$med_m07_l36_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'centering',
  'application',
  'Centering for interpretation',
  $med_m07_l36_s9_body$
Centering a predictor moves the reference point without changing fitted values.

Define

$$
X_c=X-c.
$$

### Biomedical interpretation
Choosing $c=50$ for age makes the group main effect represent the contrast at age 50.

### Interpretation safeguard
Centering does not solve confounding or nonlinearity.
$med_m07_l36_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'effect-modification',
  'theory',
  'Effect modification',
  $med_m07_l36_s10_body$
Effect modification means the exposure effect differs across levels of another variable.

### Biomedical interpretation
This is often scientifically interesting rather than a nuisance.

### Interpretation safeguard
It should be described on a clearly named scale.
$med_m07_l36_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'confounding',
  'application',
  'Effect modification is not confounding',
  $med_m07_l36_s11_body$
Confounding concerns bias/distortion; effect modification concerns genuine heterogeneity of association.

### Biomedical interpretation
A variable can be a confounder, an effect modifier, both or neither.

### Interpretation safeguard
These concepts require different interpretation.
$med_m07_l36_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked',
  'worked_example',
  'Worked interaction model',
  $med_m07_l36_s12_body$
Suppose

$$
\widehat{Y}
=
100+0.5X+4Z-0.2XZ.
$$

For $Z=0$, slope is

$$
0.5.
$$

For $Z=1$, slope is

$$
0.5-0.2=0.3.
$$

### Biomedical interpretation
The fitted group contrast at $X=x$ is $4-0.2x$.

### Interpretation safeguard
The interaction means the group contrast changes with $X$.
$med_m07_l36_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cat-cat',
  'theory',
  'Categorical-by-categorical interaction',
  $med_m07_l36_s13_body$
For binary factors $A$ and $B$,

$$
E[Y]
=
\beta_0+\beta_1A+\beta_2B+\beta_3AB.
$$

### Biomedical interpretation
$\beta_3$ measures departure from additivity on the outcome scale.

### Interpretation safeguard
Interpretation changes under other model links such as logit.
$med_m07_l36_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'scale',
  'theory',
  'Interaction is scale-dependent',
  $med_m07_l36_s14_body$
An effect can be homogeneous on one scale but heterogeneous on another.

### Biomedical interpretation
For binary outcomes, no interaction on the odds-ratio scale does not imply no interaction on the risk-difference scale.

### Interpretation safeguard
Always name the scale when discussing effect modification.
$med_m07_l36_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'quadratic',
  'theory',
  'Quadratic terms',
  $med_m07_l36_s15_body$
Curvature can be represented with polynomial terms.

$$
E[Y\mid X]
=
\beta_0+\beta_1X+\beta_2X^2.
$$

The local slope is

$$
\frac{dE[Y]}{dX}
=
\beta_1+2\beta_2X.
$$

### Biomedical interpretation
The effect of $X$ changes across its range.

### Interpretation safeguard
Do not interpret $\beta_1$ alone as a constant slope.
$med_m07_l36_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'splines',
  'application',
  'Splines',
  $med_m07_l36_s16_body$
Splines provide flexible smooth relationships without imposing a single global polynomial.

### Biomedical interpretation
They are often preferable for nonlinear continuous risk factors.

### Interpretation safeguard
Individual spline coefficients are rarely clinically interpretable; plots and contrasts are more useful.
$med_m07_l36_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'hierarchy',
  'application',
  'Hierarchy principle',
  $med_m07_l36_s17_body$
Models with interaction terms should generally retain their constituent lower-order terms.

### Biomedical interpretation
This preserves coherent interpretation and avoids unnecessary constraints.

### Interpretation safeguard
Do not remove a main effect simply because its p-value is large when an interaction involving it remains.
$med_m07_l36_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'predictions',
  'application',
  'Predicted contrasts',
  $med_m07_l36_s18_body$
Complex interaction models are often best communicated through predicted outcomes at clinically meaningful covariate combinations.

For example,

$$
E[Y\mid X=40,Z=1]
-
E[Y\mid X=40,Z=0].
$$

### Biomedical interpretation
This directly answers a clinical comparison at age 40.

### Interpretation safeguard
Predicted contrasts should include uncertainty.
$med_m07_l36_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'visual',
  'application',
  'Visualising interactions',
  $med_m07_l36_s19_body$
Plots of fitted means or slopes across interacting variables reveal structure that coefficient tables hide.

### Biomedical interpretation
Use uncertainty bands and clinically relevant ranges.

### Interpretation safeguard
Do not plot far outside the observed data support.
$med_m07_l36_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python interaction syntax',
  $med_m07_l36_s20_body$
Interaction syntax should reflect the scientific hypothesis.

```r
fit <- lm(y ~ age * treatment + sex, data = dat)
```

```python
fit = smf.ols(
    "y ~ age * treatment + C(sex)",
    data=dat
).fit()
```

### Biomedical interpretation
Generate predictions across the interaction grid.

### Interpretation safeguard
Never interpret the interaction coefficient without lower-order terms.
$med_m07_l36_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'misconception',
  'misconception',
  'Common interaction mistakes',
  $med_m07_l36_s21_body$
Typical errors include comparing subgroup significance instead of testing interaction, interpreting main effects as averages, deleting lower-order terms and assuming interaction is scale-invariant.

### Biomedical interpretation
These errors can reverse substantive conclusions.

### Interpretation safeguard
Difference in significance is not significance of difference.
$med_m07_l36_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery synthesis',
  $med_m07_l36_s22_body$
Mastery requires coding, algebra and clinical interpretation of conditional effects.

The learner should derive subgroup slopes from

$$
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ
$$

and explain the contrast

$$
\beta_2+\beta_3x.
$$

### Biomedical interpretation
They should distinguish effect modification from confounding and use plots/predicted contrasts.

### Interpretation safeguard
Interaction interpretation must always specify the model scale.
$med_m07_l36_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Diagnostics target specific assumptions',
  $med_m07_l37_s1_body$
Regression diagnostics ask which part of the model may be inadequate: mean structure, variance, independence, tail behaviour or influential observations.

### Biomedical interpretation
Different plots and statistics answer different diagnostic questions.

### Interpretation safeguard
No single test can certify that a model is correct.

![Regression diagnostic map](/academic/medstat-ug-101/m07/regression-diagnostics.svg)
$med_m07_l37_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $med_m07_l37_s2_body$
The learner should define fitted values and residuals.

$$
e_i=y_i-\hat y_i.
$$

### Biomedical interpretation
Ask which residual pattern would suggest curvature versus changing variance.

### Interpretation safeguard
Residual Normality and linearity are distinct assumptions.
$med_m07_l37_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'resid-fitted',
  'application',
  'Residuals versus fitted values',
  $med_m07_l37_s3_body$
A residual–fitted plot checks whether systematic structure remains after fitting.

### Biomedical interpretation
A U-shaped pattern suggests nonlinear mean structure; a funnel suggests heteroscedasticity.

### Interpretation safeguard
Random-looking residuals are reassuring but not proof of correctness.
$med_m07_l37_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'hetero',
  'theory',
  'Heteroscedasticity',
  $med_m07_l37_s4_body$
Classical linear regression assumes constant conditional error variance.

$$
\operatorname{Var}(\varepsilon_i\mid X_i)=\sigma^2.
$$

### Biomedical interpretation
Biomedical outcomes often show larger variability at higher mean levels.

### Interpretation safeguard
Unequal variance can invalidate classical SEs even if coefficient estimates remain unbiased under exogeneity.
$med_m07_l37_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'robust',
  'theory',
  'Heteroscedasticity-robust standard errors',
  $med_m07_l37_s5_body$
Sandwich estimators allow variance to differ across observations while retaining the OLS coefficients.

### Biomedical interpretation
HC-type robust SEs are common when homoscedasticity is doubtful.

### Interpretation safeguard
Robust SEs do not fix nonlinear mean structure or confounding.
$med_m07_l37_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'normality',
  'application',
  'Residual Normality',
  $med_m07_l37_s6_body$
Normal residuals support exact small-sample t/F inference under the classical model.

### Biomedical interpretation
Q–Q plots are generally more informative than binary normality-test decisions.

### Interpretation safeguard
Large samples can make trivial deviations statistically significant.
$med_m07_l37_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'qq',
  'application',
  'Q–Q plot interpretation',
  $med_m07_l37_s7_body$
A Q–Q plot compares ordered residuals with theoretical Normal quantiles.

### Biomedical interpretation
Tail curvature can indicate skewness, heavy tails or outliers.

### Interpretation safeguard
Minor departures should not trigger automatic transformation.
$med_m07_l37_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'hat',
  'theory',
  'Hat matrix',
  $med_m07_l37_s8_body$
OLS fitted values can be written as a linear transformation of outcomes.

$$
\hat{\mathbf Y}
=
\mathbf H\mathbf Y,
$$

where

$$
\mathbf H
=
\mathbf X
(\mathbf X^\top\mathbf X)^{-1}
\mathbf X^\top.
$$

### Biomedical interpretation
The matrix $\mathbf H$ maps observed outcomes to fitted outcomes.

### Interpretation safeguard
This structure underlies leverage diagnostics.

![Hat matrix and leverage](/academic/medstat-ug-101/m07/hat-matrix.svg)
$med_m07_l37_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'leverage',
  'theory',
  'Leverage',
  $med_m07_l37_s9_body$
The diagonal element $h_{ii}$ measures how unusual observation $i$ is in predictor space.

$$
0\le h_{ii}\le1,
\qquad
\sum_i h_{ii}=p,
$$

where $p$ is the number of fitted coefficients.

### Biomedical interpretation
Average leverage is $p/n$.

### Interpretation safeguard
High leverage does not automatically imply an observation is erroneous.
$med_m07_l37_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'influence',
  'theory',
  'Influence',
  $med_m07_l37_s10_body$
Influence combines unusual predictor position with disagreement from the fitted model.

### Biomedical interpretation
An observation can have high leverage but little influence if it lies close to the regression surface.

### Interpretation safeguard
Influence should be assessed by change in fitted results, not leverage alone.
$med_m07_l37_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cooks',
  'theory',
  'Cook''s distance',
  $med_m07_l37_s11_body$
Cook's distance summarises how much fitted coefficients/predictions change when an observation is removed.

### Biomedical interpretation
Large values deserve investigation.

### Interpretation safeguard
Thresholds are heuristics, not deletion rules.
$med_m07_l37_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'studentised',
  'theory',
  'Studentised residuals',
  $med_m07_l37_s12_body$
Studentising adjusts residuals for their varying standard errors.

### Biomedical interpretation
This makes unusual outcome deviations more comparable across leverage levels.

### Interpretation safeguard
Large studentised residuals can indicate outlying outcomes.
$med_m07_l37_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'transform-y',
  'application',
  'Transforming the outcome',
  $med_m07_l37_s13_body$
For positive outcomes with multiplicative variation, log transformation can stabilise variance and create meaningful relative interpretations.

$$
\log Y
=
\beta_0+\beta_1X+\varepsilon.
$$

### Biomedical interpretation
Exponentiating $\beta_1$ gives a multiplicative effect on the geometric-mean scale.

### Interpretation safeguard
Transformations should follow scientific scale and model needs.
$med_m07_l37_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'percent',
  'theory',
  'Interpreting log-outcome coefficients',
  $med_m07_l37_s14_body$
If $\log Y$ is modelled linearly, then one-unit increase in $X$ multiplies fitted outcome by $e^{\beta_1}$.

For small $|\beta_1|$,

$$
100\beta_1\%
$$

is an approximate percentage change.

### Biomedical interpretation
For larger coefficients, use $100(e^{\beta_1}-1)\%$.

### Interpretation safeguard
Do not report the linear coefficient as an absolute unit change.
$med_m07_l37_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'transform-x',
  'application',
  'Transforming predictors',
  $med_m07_l37_s15_body$
A log predictor models outcome changes per multiplicative exposure change.

$$
Y=\beta_0+\beta_1\log X+\varepsilon.
$$

### Biomedical interpretation
Doubling effects can be obtained by multiplying $\beta_1$ by $\log 2$.

### Interpretation safeguard
Ensure $X>0$ and choose transformation for a scientific reason.
$med_m07_l37_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'splines',
  'application',
  'Flexible functional forms',
  $med_m07_l37_s16_body$
Restricted cubic splines can capture nonlinear relationships without arbitrary categorisation.

### Biomedical interpretation
Use predicted curves and confidence bands for interpretation.

### Interpretation safeguard
Categorising continuous predictors loses information and creates artificial thresholds.
$med_m07_l37_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'training',
  'theory',
  'Apparent performance is optimistic',
  $med_m07_l37_s17_body$
A model evaluated on the same data used to fit it tends to look better than it will in new data.

### Biomedical interpretation
Optimism grows with model complexity and data-driven tuning.

### Interpretation safeguard
Training-set $R^2$ or AUC is not enough for prediction claims.
$med_m07_l37_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cv',
  'application',
  'Cross-validation',
  $med_m07_l37_s18_body$
$K$-fold cross-validation repeatedly fits the model on $K-1$ folds and evaluates it on the held-out fold.

### Biomedical interpretation
This approximates out-of-sample performance.

### Interpretation safeguard
All preprocessing and tuning should occur within the resampling loop.
$med_m07_l37_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'bootstrap',
  'application',
  'Bootstrap validation',
  $med_m07_l37_s19_body$
Bootstrap validation estimates optimism by comparing performance in resampled fitting data with performance in the original dataset.

### Biomedical interpretation
It can be statistically efficient for internal validation.

### Interpretation safeguard
Bootstrap validation does not replace true external validation.
$med_m07_l37_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'external',
  'application',
  'External validation',
  $med_m07_l37_s20_body$
External validation tests a model in a different population, setting, geography or time period.

### Biomedical interpretation
Performance can change because case mix, measurement practices and baseline risk change.

### Interpretation safeguard
Transportability should be demonstrated, not assumed.
$med_m07_l37_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python diagnostics',
  $med_m07_l37_s21_body$
Diagnostic tools should be tied to the assumption being checked.

```r
plot(fit)
car::influencePlot(fit)
sandwich::vcovHC(fit, type = "HC3")
```

```python
influence = fit.get_influence()
summary_frame = influence.summary_frame()
```

### Biomedical interpretation
Inspect plots, not only automated test p-values.

### Interpretation safeguard
Diagnostics should guide model revision, not ritual box-ticking.
$med_m07_l37_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery synthesis',
  $med_m07_l37_s22_body$
Mastery requires mapping each diagnostic to a specific model weakness.

The learner should understand

$$
\mathbf H
=
\mathbf X(\mathbf X^\top\mathbf X)^{-1}\mathbf X^\top
$$

and distinguish leverage from residual magnitude and influence.

### Biomedical interpretation
They should also justify robust SEs, transformations, splines and validation strategies.

### Interpretation safeguard
Diagnostics improve transparency but do not create causal validity.
$med_m07_l37_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Why binary outcomes need a link function',
  $med_m07_l38_s1_body$
For binary $Y$, the conditional mean is a probability and must remain in $[0,1]$.

Logistic regression models

$$
\operatorname{logit}(p)
=
\log\left(
\frac{p}{1-p}
\right)
=
\beta_0+\beta_1X_1+\cdots+\beta_pX_p.
$$

### Biomedical interpretation
Examples include death, response, disease presence or readmission.

### Interpretation safeguard
The model is linear in log-odds, not in probability.

![Logistic curve](/academic/medstat-ug-101/m07/logistic-curve.svg)
$med_m07_l38_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $med_m07_l38_s2_body$
The learner should convert between probability and odds.

$$
\text{odds}=\frac{p}{1-p},
\qquad
p=\frac{\text{odds}}{1+\text{odds}}.
$$

### Biomedical interpretation
Ask what odds equal when $p=0.5$.

### Interpretation safeguard
If odds and risk are confused, revisit M06 before proceeding.
$med_m07_l38_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'logit',
  'theory',
  'The logit transformation',
  $med_m07_l38_s3_body$
The logit maps probabilities from $(0,1)$ onto the whole real line.

$$
\operatorname{logit}(p)
=
\log\left(\frac{p}{1-p}\right).
$$

### Biomedical interpretation
This allows an unconstrained linear predictor.

### Interpretation safeguard
Log-odds are mathematically convenient but less intuitive clinically.
$med_m07_l38_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'inverse',
  'theory',
  'Inverse logit',
  $med_m07_l38_s4_body$
To recover probability from linear predictor $\eta$,

$$
p
=
\frac{e^\eta}{1+e^\eta}
=
\frac{1}{1+e^{-\eta}}.
$$

### Biomedical interpretation
This produces the characteristic S-shaped probability curve.

### Interpretation safeguard
Equal changes in $\eta$ do not produce equal changes in probability.
$med_m07_l38_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'coef',
  'theory',
  'Coefficient interpretation',
  $med_m07_l38_s5_body$
A one-unit increase in $X_j$ changes log-odds by $\beta_j$, holding other predictors fixed.

Exponentiation gives

$$
OR_j=e^{\beta_j}.
$$

### Biomedical interpretation
$e^{\beta_j}$ is a conditional odds ratio.

### Interpretation safeguard
It is not a risk ratio unless special approximations apply.
$med_m07_l38_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prob-change',
  'theory',
  'Probability changes are baseline-dependent',
  $med_m07_l38_s6_body$
A constant odds ratio corresponds to different absolute probability changes at different baseline risks.

### Biomedical interpretation
The same OR may produce a large risk difference near middle probabilities and a small difference near 0 or 1.

### Interpretation safeguard
Report predicted probabilities or marginal effects when clinically useful.
$med_m07_l38_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'bernoulli',
  'theory',
  'Bernoulli model',
  $med_m07_l38_s7_body$
For each observation,

$$
Y_i\sim\operatorname{Bernoulli}(p_i).
$$

Thus

$$
P(Y_i=y_i)
=
p_i^{y_i}(1-p_i)^{1-y_i}.
$$

### Biomedical interpretation
This probability model replaces the Normal-error model of linear regression.

### Interpretation safeguard
Outcome independence assumptions still matter.
$med_m07_l38_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'likelihood',
  'theory',
  'Likelihood',
  $med_m07_l38_s8_body$
Assuming independent observations, the likelihood is

$$
L(\boldsymbol{\beta})
=
\prod_{i=1}^{n}
p_i^{y_i}
(1-p_i)^{1-y_i}.
$$

### Biomedical interpretation
Maximum likelihood chooses coefficients that make the observed binary outcomes most probable under the model.

### Interpretation safeguard
Likelihood is a function of parameters for fixed observed data.

![Logistic likelihood](/academic/medstat-ug-101/m07/logistic-likelihood.svg)
$med_m07_l38_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'loglik',
  'theory',
  'Log-likelihood',
  $med_m07_l38_s9_body$
Taking logs converts products to sums.

$$
\ell(\boldsymbol{\beta})
=
\sum_i
\left[
y_i\log p_i
+
(1-y_i)\log(1-p_i)
\right].
$$

### Biomedical interpretation
Numerical optimisation is easier on the log-likelihood scale.

### Interpretation safeguard
Unlike OLS, there is generally no closed-form coefficient solution.
$med_m07_l38_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'score',
  'theory',
  'Score equations',
  $med_m07_l38_s10_body$
Differentiation yields score equations.

$$
\mathbf X^\top(\mathbf Y-\mathbf p)=0.
$$

### Biomedical interpretation
These resemble linear-model normal equations but depend nonlinearly on $\boldsymbol{\beta}$ through $\mathbf p$.

### Interpretation safeguard
Iterative optimisation is required.
$med_m07_l38_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'wald',
  'theory',
  'Wald inference',
  $med_m07_l38_s11_body$
Large-sample inference often uses asymptotic Normality of $\hat\beta_j$.

$$
z
=
\frac{\hat\beta_j}{SE(\hat\beta_j)}.
$$

A 95% CI is approximately

$$
\hat\beta_j\pm1.96SE(\hat\beta_j).
$$

### Biomedical interpretation
Exponentiating endpoints gives an OR interval.

### Interpretation safeguard
Wald inference can be poor with sparse data or extreme estimates.
$med_m07_l38_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'lrtest',
  'theory',
  'Likelihood-ratio test',
  $med_m07_l38_s12_body$
Nested logistic models can be compared through log-likelihood difference.

$$
2\left[
\ell_{\text{full}}
-
\ell_{\text{reduced}}
\right]
\overset{approx}{\sim}
\chi^2_{df}.
$$

### Biomedical interpretation
This provides an overall test for multi-parameter terms.

### Interpretation safeguard
Regularity conditions matter.
$med_m07_l38_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked-or',
  'worked_example',
  'Worked odds-ratio interpretation',
  $med_m07_l38_s13_body$
Suppose the age coefficient is $0.04$ per year.

For a 10-year difference,

$$
\Delta\eta=10(0.04)=0.40.
$$

Thus

$$
OR=e^{0.40}\approx1.49.
$$

### Biomedical interpretation
The fitted odds are about 49% higher per 10-year age difference.

### Interpretation safeguard
This is not a 49% increase in probability.
$med_m07_l38_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked-prob',
  'worked_example',
  'Worked predicted probability',
  $med_m07_l38_s14_body$
Suppose

$$
\eta=-2+0.04(\text{age}).
$$

At age 50,

$$
\eta=0
$$

and therefore

$$
p=0.5.
$$

At age 70,

$$
\eta=0.8,
\qquad
p\approx0.69.
$$

### Biomedical interpretation
Predicted probability interpretation is usually more intuitive clinically than log-odds.

### Interpretation safeguard
These predictions remain model-based and conditional.
$med_m07_l38_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'categorical',
  'application',
  'Categorical predictors',
  $med_m07_l38_s15_body$
Indicator coding in logistic regression works analogously to linear regression.

### Biomedical interpretation
For binary treatment, $e^{\beta_T}$ is the adjusted treatment-to-reference odds ratio.

### Interpretation safeguard
State the outcome coding and reference group.
$med_m07_l38_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'interaction',
  'application',
  'Interactions in logistic models',
  $med_m07_l38_s16_body$
An interaction term allows the log-odds association of one predictor to depend on another.

$$
\operatorname{logit}(p)
=
\beta_0+\beta_1X+\beta_2Z+\beta_3XZ.
$$

### Biomedical interpretation
Exponentiating $\beta_3$ gives a ratio of odds ratios.

### Interpretation safeguard
Interaction on the log-odds scale does not translate directly to interaction on the risk-difference scale.
$med_m07_l38_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'noncollapsibility',
  'theory',
  'Odds-ratio non-collapsibility',
  $med_m07_l38_s17_body$
Conditional and marginal odds ratios can differ even in the absence of classical confounding.

### Biomedical interpretation
This is a mathematical property of odds ratios.

### Interpretation safeguard
Do not infer confounding solely because an adjusted OR differs from a crude OR.
$med_m07_l38_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'separation',
  'theory',
  'Separation',
  $med_m07_l38_s18_body$
Complete separation occurs when predictors perfectly distinguish outcome classes.

### Biomedical interpretation
Maximum-likelihood coefficients may diverge, producing huge estimates and SEs.

### Interpretation safeguard
Penalised methods such as Firth logistic regression can address separation.
$med_m07_l38_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sparse',
  'application',
  'Sparse events and overfitting',
  $med_m07_l38_s19_body$
Model information is driven strongly by the number and distribution of events, not only total sample size.

### Biomedical interpretation
Too many parameters relative to events produces unstable coefficients and optimistic predictions.

### Interpretation safeguard
Penalisation and shrinkage may improve stability.
$med_m07_l38_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'calibration',
  'application',
  'Calibration',
  $med_m07_l38_s20_body$
Calibration assesses agreement between predicted probabilities and observed event frequencies.

### Biomedical interpretation
Useful summaries include calibration plots, intercept and slope.

### Interpretation safeguard
AUC does not measure calibration.
$med_m07_l38_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'discrimination',
  'application',
  'Discrimination and validation',
  $med_m07_l38_s21_body$
Discrimination measures ranking ability and is commonly summarised by ROC AUC.

### Biomedical interpretation
A model can discriminate well yet be badly calibrated.

### Interpretation safeguard
Prediction models require internal and preferably external validation.

![Association, prediction and causation](/academic/medstat-ug-101/m07/association-causation.svg)
$med_m07_l38_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'M07 integrated mastery',
  $med_m07_l38_s22_body$
Mastery requires both regression derivation and interpretation across linear and logistic models.

The learner should understand

$$
\hat{\boldsymbol{\beta}}
=
(X^\top X)^{-1}X^\top Y
$$

for OLS and

$$
\ell(\boldsymbol{\beta})
=
\sum_i
\left[
y_i\log p_i+(1-y_i)\log(1-p_i)
\right]
$$

for logistic regression.

### Biomedical interpretation
They should interpret interactions, adjusted effects, diagnostics, calibration and validation.

### Interpretation safeguard
Association, prediction and causation must remain conceptually distinct.
$med_m07_l38_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


delete from public.academic_teaching_intelligence ti
using public.academic_lessons l,
      public.academic_course_modules m,
      public.academic_courses c
where ti.lesson_id=l.id
  and l.module_id=m.id
  and m.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number between 33 and 38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L33 · Teaching progression',
  $med_m07_l33_ti1_body$
Teach Correlation, Covariance & Association in Health Data from the scientific question and conditional estimand through algebra, graphical structure, computation, diagnostics and interpretation. Do not begin with software output.
$med_m07_l33_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L33 · Intuitive explanation',
  $med_m07_l33_ti2_body$
Begin with a biomedical scatterplot, grouped comparison or probability model so the learner can describe the relationship verbally before introducing coefficient notation.
$med_m07_l33_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L33 · Formal derivation explanation',
  $med_m07_l33_ti3_body$
Require a full derivation central to Correlation, Covariance & Association in Health Data. Every covariance term, matrix expression, derivative or link transformation must be connected to its statistical meaning.
$med_m07_l33_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M07 · L33 · Misconception diagnostic',
  $med_m07_l33_ti4_body$
Diagnose confusion among association, causation, prediction, agreement, confounding, mediation, interaction, calibration and discrimination.
$med_m07_l33_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L33 · Conceptual diagnostic',
  $med_m07_l33_ti5_body$
Give a model statement and ask the learner to identify outcome, predictors, target coefficient, conditioning set and interpretation scale before looking at estimates.
$med_m07_l33_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L33 · Derivation diagnostic',
  $med_m07_l33_ti6_body$
Require the learner to reproduce one key estimator or inferential result from first principles rather than memorising software formulas.
$med_m07_l33_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L33 · Interpretation diagnostic',
  $med_m07_l33_ti7_body$
Give a published-style coefficient table and require a complete clinical interpretation including units, reference category and conditioning variables.
$med_m07_l33_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L33 · Assumption diagnostic',
  $med_m07_l33_ti8_body$
Ask which assumptions justify unbiasedness/consistency, which justify classical standard errors and which are used for exact finite-sample inference.
$med_m07_l33_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M07 · L33 · Intervention strategy',
  $med_m07_l33_ti9_body$
If the learner is stuck, reduce to a two-variable or tiny-data example and reconstruct centred sums, fitted values and residuals manually.
$med_m07_l33_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M07 · L33 · Socratic sequence',
  $med_m07_l33_ti10_body$
Ask sequentially: What is being conditioned on? What is held fixed? Is the functional form linear on this scale? What causal claim would require extra assumptions?
$med_m07_l33_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L33 · Computation diagnostic',
  $med_m07_l33_ti11_body$
Require hand calculation or simulation plus R/Python verification. The learner must predict coefficient direction, residual pattern or probability change before running software.
$med_m07_l33_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L33 · Visual teaching protocol',
  $med_m07_l33_ti12_body$
Use the linked M07 visual as a model map; then hide it and require reconstruction of slopes, residuals, interactions, diagnostics or logit transformations.
$med_m07_l33_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L33 · Workshop protocol',
  $med_m07_l33_ti13_body$
Workshop protocol: scientific question → estimand → plot → model equation → derivation → fit → coefficient interpretation → diagnostics → uncertainty → validation → conclusion.
$med_m07_l33_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L33 · Research-paper critique protocol',
  $med_m07_l33_ti14_body$
Research-paper critique: identify model family, outcome scale, covariate selection, functional form, interactions, diagnostics, missingness, validation and unsupported causal language.
$med_m07_l33_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L33 · Software-output interpretation protocol',
  $med_m07_l33_ti15_body$
Software-output protocol: ignore significance stars initially. Identify coefficient scale, reference groups, CI/SE, model fit, diagnostics and predicted quantities before p-values.
$med_m07_l33_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M07 · L33 · Mastery criterion',
  $med_m07_l33_ti16_body$
Mastery requires derivation, precise clinical interpretation, assumption checking, confounding awareness, diagnostic reasoning, software verification and separation of association, prediction and causation.
$med_m07_l33_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=33;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L34 · Teaching progression',
  $med_m07_l34_ti1_body$
Teach Simple Linear Regression & Least-Squares Estimation from the scientific question and conditional estimand through algebra, graphical structure, computation, diagnostics and interpretation. Do not begin with software output.
$med_m07_l34_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L34 · Intuitive explanation',
  $med_m07_l34_ti2_body$
Begin with a biomedical scatterplot, grouped comparison or probability model so the learner can describe the relationship verbally before introducing coefficient notation.
$med_m07_l34_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L34 · Formal derivation explanation',
  $med_m07_l34_ti3_body$
Require a full derivation central to Simple Linear Regression & Least-Squares Estimation. Every covariance term, matrix expression, derivative or link transformation must be connected to its statistical meaning.
$med_m07_l34_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M07 · L34 · Misconception diagnostic',
  $med_m07_l34_ti4_body$
Diagnose confusion among association, causation, prediction, agreement, confounding, mediation, interaction, calibration and discrimination.
$med_m07_l34_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L34 · Conceptual diagnostic',
  $med_m07_l34_ti5_body$
Give a model statement and ask the learner to identify outcome, predictors, target coefficient, conditioning set and interpretation scale before looking at estimates.
$med_m07_l34_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L34 · Derivation diagnostic',
  $med_m07_l34_ti6_body$
Require the learner to reproduce one key estimator or inferential result from first principles rather than memorising software formulas.
$med_m07_l34_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L34 · Interpretation diagnostic',
  $med_m07_l34_ti7_body$
Give a published-style coefficient table and require a complete clinical interpretation including units, reference category and conditioning variables.
$med_m07_l34_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L34 · Assumption diagnostic',
  $med_m07_l34_ti8_body$
Ask which assumptions justify unbiasedness/consistency, which justify classical standard errors and which are used for exact finite-sample inference.
$med_m07_l34_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M07 · L34 · Intervention strategy',
  $med_m07_l34_ti9_body$
If the learner is stuck, reduce to a two-variable or tiny-data example and reconstruct centred sums, fitted values and residuals manually.
$med_m07_l34_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M07 · L34 · Socratic sequence',
  $med_m07_l34_ti10_body$
Ask sequentially: What is being conditioned on? What is held fixed? Is the functional form linear on this scale? What causal claim would require extra assumptions?
$med_m07_l34_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L34 · Computation diagnostic',
  $med_m07_l34_ti11_body$
Require hand calculation or simulation plus R/Python verification. The learner must predict coefficient direction, residual pattern or probability change before running software.
$med_m07_l34_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L34 · Visual teaching protocol',
  $med_m07_l34_ti12_body$
Use the linked M07 visual as a model map; then hide it and require reconstruction of slopes, residuals, interactions, diagnostics or logit transformations.
$med_m07_l34_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L34 · Workshop protocol',
  $med_m07_l34_ti13_body$
Workshop protocol: scientific question → estimand → plot → model equation → derivation → fit → coefficient interpretation → diagnostics → uncertainty → validation → conclusion.
$med_m07_l34_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L34 · Research-paper critique protocol',
  $med_m07_l34_ti14_body$
Research-paper critique: identify model family, outcome scale, covariate selection, functional form, interactions, diagnostics, missingness, validation and unsupported causal language.
$med_m07_l34_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L34 · Software-output interpretation protocol',
  $med_m07_l34_ti15_body$
Software-output protocol: ignore significance stars initially. Identify coefficient scale, reference groups, CI/SE, model fit, diagnostics and predicted quantities before p-values.
$med_m07_l34_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M07 · L34 · Mastery criterion',
  $med_m07_l34_ti16_body$
Mastery requires derivation, precise clinical interpretation, assumption checking, confounding awareness, diagnostic reasoning, software verification and separation of association, prediction and causation.
$med_m07_l34_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=34;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L35 · Teaching progression',
  $med_m07_l35_ti1_body$
Teach Multiple Linear Regression, Adjustment & Confounding from the scientific question and conditional estimand through algebra, graphical structure, computation, diagnostics and interpretation. Do not begin with software output.
$med_m07_l35_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L35 · Intuitive explanation',
  $med_m07_l35_ti2_body$
Begin with a biomedical scatterplot, grouped comparison or probability model so the learner can describe the relationship verbally before introducing coefficient notation.
$med_m07_l35_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L35 · Formal derivation explanation',
  $med_m07_l35_ti3_body$
Require a full derivation central to Multiple Linear Regression, Adjustment & Confounding. Every covariance term, matrix expression, derivative or link transformation must be connected to its statistical meaning.
$med_m07_l35_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M07 · L35 · Misconception diagnostic',
  $med_m07_l35_ti4_body$
Diagnose confusion among association, causation, prediction, agreement, confounding, mediation, interaction, calibration and discrimination.
$med_m07_l35_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L35 · Conceptual diagnostic',
  $med_m07_l35_ti5_body$
Give a model statement and ask the learner to identify outcome, predictors, target coefficient, conditioning set and interpretation scale before looking at estimates.
$med_m07_l35_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L35 · Derivation diagnostic',
  $med_m07_l35_ti6_body$
Require the learner to reproduce one key estimator or inferential result from first principles rather than memorising software formulas.
$med_m07_l35_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L35 · Interpretation diagnostic',
  $med_m07_l35_ti7_body$
Give a published-style coefficient table and require a complete clinical interpretation including units, reference category and conditioning variables.
$med_m07_l35_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L35 · Assumption diagnostic',
  $med_m07_l35_ti8_body$
Ask which assumptions justify unbiasedness/consistency, which justify classical standard errors and which are used for exact finite-sample inference.
$med_m07_l35_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M07 · L35 · Intervention strategy',
  $med_m07_l35_ti9_body$
If the learner is stuck, reduce to a two-variable or tiny-data example and reconstruct centred sums, fitted values and residuals manually.
$med_m07_l35_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M07 · L35 · Socratic sequence',
  $med_m07_l35_ti10_body$
Ask sequentially: What is being conditioned on? What is held fixed? Is the functional form linear on this scale? What causal claim would require extra assumptions?
$med_m07_l35_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L35 · Computation diagnostic',
  $med_m07_l35_ti11_body$
Require hand calculation or simulation plus R/Python verification. The learner must predict coefficient direction, residual pattern or probability change before running software.
$med_m07_l35_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L35 · Visual teaching protocol',
  $med_m07_l35_ti12_body$
Use the linked M07 visual as a model map; then hide it and require reconstruction of slopes, residuals, interactions, diagnostics or logit transformations.
$med_m07_l35_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L35 · Workshop protocol',
  $med_m07_l35_ti13_body$
Workshop protocol: scientific question → estimand → plot → model equation → derivation → fit → coefficient interpretation → diagnostics → uncertainty → validation → conclusion.
$med_m07_l35_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L35 · Research-paper critique protocol',
  $med_m07_l35_ti14_body$
Research-paper critique: identify model family, outcome scale, covariate selection, functional form, interactions, diagnostics, missingness, validation and unsupported causal language.
$med_m07_l35_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L35 · Software-output interpretation protocol',
  $med_m07_l35_ti15_body$
Software-output protocol: ignore significance stars initially. Identify coefficient scale, reference groups, CI/SE, model fit, diagnostics and predicted quantities before p-values.
$med_m07_l35_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M07 · L35 · Mastery criterion',
  $med_m07_l35_ti16_body$
Mastery requires derivation, precise clinical interpretation, assumption checking, confounding awareness, diagnostic reasoning, software verification and separation of association, prediction and causation.
$med_m07_l35_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=35;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L36 · Teaching progression',
  $med_m07_l36_ti1_body$
Teach Categorical Predictors, Interactions & Effect Modification from the scientific question and conditional estimand through algebra, graphical structure, computation, diagnostics and interpretation. Do not begin with software output.
$med_m07_l36_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L36 · Intuitive explanation',
  $med_m07_l36_ti2_body$
Begin with a biomedical scatterplot, grouped comparison or probability model so the learner can describe the relationship verbally before introducing coefficient notation.
$med_m07_l36_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L36 · Formal derivation explanation',
  $med_m07_l36_ti3_body$
Require a full derivation central to Categorical Predictors, Interactions & Effect Modification. Every covariance term, matrix expression, derivative or link transformation must be connected to its statistical meaning.
$med_m07_l36_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M07 · L36 · Misconception diagnostic',
  $med_m07_l36_ti4_body$
Diagnose confusion among association, causation, prediction, agreement, confounding, mediation, interaction, calibration and discrimination.
$med_m07_l36_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L36 · Conceptual diagnostic',
  $med_m07_l36_ti5_body$
Give a model statement and ask the learner to identify outcome, predictors, target coefficient, conditioning set and interpretation scale before looking at estimates.
$med_m07_l36_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L36 · Derivation diagnostic',
  $med_m07_l36_ti6_body$
Require the learner to reproduce one key estimator or inferential result from first principles rather than memorising software formulas.
$med_m07_l36_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L36 · Interpretation diagnostic',
  $med_m07_l36_ti7_body$
Give a published-style coefficient table and require a complete clinical interpretation including units, reference category and conditioning variables.
$med_m07_l36_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L36 · Assumption diagnostic',
  $med_m07_l36_ti8_body$
Ask which assumptions justify unbiasedness/consistency, which justify classical standard errors and which are used for exact finite-sample inference.
$med_m07_l36_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M07 · L36 · Intervention strategy',
  $med_m07_l36_ti9_body$
If the learner is stuck, reduce to a two-variable or tiny-data example and reconstruct centred sums, fitted values and residuals manually.
$med_m07_l36_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M07 · L36 · Socratic sequence',
  $med_m07_l36_ti10_body$
Ask sequentially: What is being conditioned on? What is held fixed? Is the functional form linear on this scale? What causal claim would require extra assumptions?
$med_m07_l36_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L36 · Computation diagnostic',
  $med_m07_l36_ti11_body$
Require hand calculation or simulation plus R/Python verification. The learner must predict coefficient direction, residual pattern or probability change before running software.
$med_m07_l36_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L36 · Visual teaching protocol',
  $med_m07_l36_ti12_body$
Use the linked M07 visual as a model map; then hide it and require reconstruction of slopes, residuals, interactions, diagnostics or logit transformations.
$med_m07_l36_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L36 · Workshop protocol',
  $med_m07_l36_ti13_body$
Workshop protocol: scientific question → estimand → plot → model equation → derivation → fit → coefficient interpretation → diagnostics → uncertainty → validation → conclusion.
$med_m07_l36_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L36 · Research-paper critique protocol',
  $med_m07_l36_ti14_body$
Research-paper critique: identify model family, outcome scale, covariate selection, functional form, interactions, diagnostics, missingness, validation and unsupported causal language.
$med_m07_l36_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L36 · Software-output interpretation protocol',
  $med_m07_l36_ti15_body$
Software-output protocol: ignore significance stars initially. Identify coefficient scale, reference groups, CI/SE, model fit, diagnostics and predicted quantities before p-values.
$med_m07_l36_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M07 · L36 · Mastery criterion',
  $med_m07_l36_ti16_body$
Mastery requires derivation, precise clinical interpretation, assumption checking, confounding awareness, diagnostic reasoning, software verification and separation of association, prediction and causation.
$med_m07_l36_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=36;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L37 · Teaching progression',
  $med_m07_l37_ti1_body$
Teach Regression Diagnostics, Transformations & Model Validation from the scientific question and conditional estimand through algebra, graphical structure, computation, diagnostics and interpretation. Do not begin with software output.
$med_m07_l37_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L37 · Intuitive explanation',
  $med_m07_l37_ti2_body$
Begin with a biomedical scatterplot, grouped comparison or probability model so the learner can describe the relationship verbally before introducing coefficient notation.
$med_m07_l37_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L37 · Formal derivation explanation',
  $med_m07_l37_ti3_body$
Require a full derivation central to Regression Diagnostics, Transformations & Model Validation. Every covariance term, matrix expression, derivative or link transformation must be connected to its statistical meaning.
$med_m07_l37_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M07 · L37 · Misconception diagnostic',
  $med_m07_l37_ti4_body$
Diagnose confusion among association, causation, prediction, agreement, confounding, mediation, interaction, calibration and discrimination.
$med_m07_l37_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L37 · Conceptual diagnostic',
  $med_m07_l37_ti5_body$
Give a model statement and ask the learner to identify outcome, predictors, target coefficient, conditioning set and interpretation scale before looking at estimates.
$med_m07_l37_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L37 · Derivation diagnostic',
  $med_m07_l37_ti6_body$
Require the learner to reproduce one key estimator or inferential result from first principles rather than memorising software formulas.
$med_m07_l37_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L37 · Interpretation diagnostic',
  $med_m07_l37_ti7_body$
Give a published-style coefficient table and require a complete clinical interpretation including units, reference category and conditioning variables.
$med_m07_l37_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L37 · Assumption diagnostic',
  $med_m07_l37_ti8_body$
Ask which assumptions justify unbiasedness/consistency, which justify classical standard errors and which are used for exact finite-sample inference.
$med_m07_l37_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M07 · L37 · Intervention strategy',
  $med_m07_l37_ti9_body$
If the learner is stuck, reduce to a two-variable or tiny-data example and reconstruct centred sums, fitted values and residuals manually.
$med_m07_l37_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M07 · L37 · Socratic sequence',
  $med_m07_l37_ti10_body$
Ask sequentially: What is being conditioned on? What is held fixed? Is the functional form linear on this scale? What causal claim would require extra assumptions?
$med_m07_l37_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L37 · Computation diagnostic',
  $med_m07_l37_ti11_body$
Require hand calculation or simulation plus R/Python verification. The learner must predict coefficient direction, residual pattern or probability change before running software.
$med_m07_l37_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L37 · Visual teaching protocol',
  $med_m07_l37_ti12_body$
Use the linked M07 visual as a model map; then hide it and require reconstruction of slopes, residuals, interactions, diagnostics or logit transformations.
$med_m07_l37_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L37 · Workshop protocol',
  $med_m07_l37_ti13_body$
Workshop protocol: scientific question → estimand → plot → model equation → derivation → fit → coefficient interpretation → diagnostics → uncertainty → validation → conclusion.
$med_m07_l37_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L37 · Research-paper critique protocol',
  $med_m07_l37_ti14_body$
Research-paper critique: identify model family, outcome scale, covariate selection, functional form, interactions, diagnostics, missingness, validation and unsupported causal language.
$med_m07_l37_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L37 · Software-output interpretation protocol',
  $med_m07_l37_ti15_body$
Software-output protocol: ignore significance stars initially. Identify coefficient scale, reference groups, CI/SE, model fit, diagnostics and predicted quantities before p-values.
$med_m07_l37_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M07 · L37 · Mastery criterion',
  $med_m07_l37_ti16_body$
Mastery requires derivation, precise clinical interpretation, assumption checking, confounding awareness, diagnostic reasoning, software verification and separation of association, prediction and causation.
$med_m07_l37_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=37;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L38 · Teaching progression',
  $med_m07_l38_ti1_body$
Teach Logistic Regression for Binary Health Outcomes from the scientific question and conditional estimand through algebra, graphical structure, computation, diagnostics and interpretation. Do not begin with software output.
$med_m07_l38_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L38 · Intuitive explanation',
  $med_m07_l38_ti2_body$
Begin with a biomedical scatterplot, grouped comparison or probability model so the learner can describe the relationship verbally before introducing coefficient notation.
$med_m07_l38_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L38 · Formal derivation explanation',
  $med_m07_l38_ti3_body$
Require a full derivation central to Logistic Regression for Binary Health Outcomes. Every covariance term, matrix expression, derivative or link transformation must be connected to its statistical meaning.
$med_m07_l38_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M07 · L38 · Misconception diagnostic',
  $med_m07_l38_ti4_body$
Diagnose confusion among association, causation, prediction, agreement, confounding, mediation, interaction, calibration and discrimination.
$med_m07_l38_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L38 · Conceptual diagnostic',
  $med_m07_l38_ti5_body$
Give a model statement and ask the learner to identify outcome, predictors, target coefficient, conditioning set and interpretation scale before looking at estimates.
$med_m07_l38_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L38 · Derivation diagnostic',
  $med_m07_l38_ti6_body$
Require the learner to reproduce one key estimator or inferential result from first principles rather than memorising software formulas.
$med_m07_l38_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L38 · Interpretation diagnostic',
  $med_m07_l38_ti7_body$
Give a published-style coefficient table and require a complete clinical interpretation including units, reference category and conditioning variables.
$med_m07_l38_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L38 · Assumption diagnostic',
  $med_m07_l38_ti8_body$
Ask which assumptions justify unbiasedness/consistency, which justify classical standard errors and which are used for exact finite-sample inference.
$med_m07_l38_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M07 · L38 · Intervention strategy',
  $med_m07_l38_ti9_body$
If the learner is stuck, reduce to a two-variable or tiny-data example and reconstruct centred sums, fitted values and residuals manually.
$med_m07_l38_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M07 · L38 · Socratic sequence',
  $med_m07_l38_ti10_body$
Ask sequentially: What is being conditioned on? What is held fixed? Is the functional form linear on this scale? What causal claim would require extra assumptions?
$med_m07_l38_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M07 · L38 · Computation diagnostic',
  $med_m07_l38_ti11_body$
Require hand calculation or simulation plus R/Python verification. The learner must predict coefficient direction, residual pattern or probability change before running software.
$med_m07_l38_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L38 · Visual teaching protocol',
  $med_m07_l38_ti12_body$
Use the linked M07 visual as a model map; then hide it and require reconstruction of slopes, residuals, interactions, diagnostics or logit transformations.
$med_m07_l38_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M07 · L38 · Workshop protocol',
  $med_m07_l38_ti13_body$
Workshop protocol: scientific question → estimand → plot → model equation → derivation → fit → coefficient interpretation → diagnostics → uncertainty → validation → conclusion.
$med_m07_l38_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L38 · Research-paper critique protocol',
  $med_m07_l38_ti14_body$
Research-paper critique: identify model family, outcome scale, covariate selection, functional form, interactions, diagnostics, missingness, validation and unsupported causal language.
$med_m07_l38_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M07 · L38 · Software-output interpretation protocol',
  $med_m07_l38_ti15_body$
Software-output protocol: ignore significance stars initially. Identify coefficient scale, reference groups, CI/SE, model fit, diagnostics and predicted quantities before p-values.
$med_m07_l38_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M07 · L38 · Mastery criterion',
  $med_m07_l38_ti16_body$
Mastery requires derivation, precise clinical interpretation, assumption checking, confounding awareness, diagnostic reasoning, software verification and separation of association, prediction and causation.
$med_m07_l38_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M07'
  and l.lesson_number=38;


do $verify$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
  v_min_sections integer;
  v_max_sections integer;
  v_min_ti integer;
  v_max_ti integer;
  v_bad_sections integer;
  v_bad_ti integer;
begin
  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M07'
    and l.lesson_number between 33 and 38;

  if v_lessons <> 6 then
    raise exception 'MEDSTAT M07 expected 6 lessons, found %.',v_lessons;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M07'
    and l.lesson_number between 33 and 38;

  if v_sections <> 132 then
    raise exception 'MEDSTAT M07 expected 132 sections, found %.',v_sections;
  end if;

  select min(n),max(n)
  into v_min_sections,v_max_sections
  from (
    select l.id,count(s.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M07'
      and l.lesson_number between 33 and 38
    group by l.id
  ) q;

  if v_min_sections <> 22 or v_max_sections <> 22 then
    raise exception 'MEDSTAT M07 expected exactly 22 sections per lesson, found range %-%',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M07'
    and l.lesson_number between 33 and 38;

  if v_ti <> 96 then
    raise exception 'MEDSTAT M07 expected 96 TI records, found %.',v_ti;
  end if;

  select min(n),max(n)
  into v_min_ti,v_max_ti
  from (
    select l.id,count(ti.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M07'
      and l.lesson_number between 33 and 38
    group by l.id
  ) q;

  if v_min_ti <> 16 or v_max_ti <> 16 then
    raise exception 'MEDSTAT M07 expected exactly 16 TI per lesson, found range %-%',
      v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M07'
    and l.lesson_number between 33 and 38
    and s.lifecycle_status<>'draft';

  select count(*) into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M07'
    and l.lesson_number between 33 and 38
    and ti.lifecycle_status<>'draft';

  if v_bad_sections<>0 or v_bad_ti<>0 then
    raise exception 'MEDSTAT M07 lifecycle gate failed: sections %, TI % outside draft.',
      v_bad_sections,v_bad_ti;
  end if;
end;
$verify$;

commit;
