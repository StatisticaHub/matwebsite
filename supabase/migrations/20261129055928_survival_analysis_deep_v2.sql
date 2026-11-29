begin;

-- MAT Deep Scholarly v2
-- Existing learning objectives are preserved to protect question-objective foreign keys.

do $preflight$
declare
  missing_count integer;
begin
  select count(*) into missing_count
  from (values
    ('bf6073a8-6629-4f96-a469-482da6024d1a'::uuid),
    ('888f6160-0bd1-40d5-a606-f4660f89d242'::uuid),
    ('5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid),
    ('93893b18-3ded-4046-b02f-207c59f65652'::uuid),
    ('1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid),
    ('ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid),
    ('737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid)
  ) expected(id)
  where not exists (
    select 1
    from public.academic_concepts c
    where c.id = expected.id
  );

  if missing_count <> 0 then
    raise exception 'MAT v2 preflight failed: % concept UUID(s) missing for survival_analysis', missing_count;
  end if;
end
$preflight$;

-- Replace only prior draft teaching blocks. Preserve review/approved/published content.
delete from public.academic_content_blocks
where lifecycle_status = 'draft'
  and concept_id in (
    'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
    '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
    '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
    '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
    '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
    'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
    '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid
  );

-- Learning objectives are additive; existing objective IDs remain untouched.

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'Distinguish event time, censoring time, observed time and event indicator.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'Derive the observed-data representation T=min(T*,C) and delta=I(T*<=C).',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'Explain independent/non-informative censoring assumptions and their conditional forms.',
  'evaluate',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'Distinguish right, left and interval censoring from truncation.',
  'analyse',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'Recognise informative censoring, administrative censoring and loss to follow-up.',
  'evaluate',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'Construct risk sets and encode censored survival data in R/Python.',
  'apply',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'Connect censoring assumptions to identifiability of survival and hazard functions.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'Define survival function S(t)=P(T>t) and establish its core properties.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'Derive relationships among survival, CDF, density, hazard and cumulative hazard.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'Interpret conditional survival probabilities.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'Compute survival probabilities for exponential, Weibull and empirical settings.',
  'apply',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'Derive quantiles such as median survival from S(t).',
  'analyse',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'Distinguish marginal, conditional and standardized survival curves.',
  'evaluate',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'Connect survival functions to competing risks and restricted mean survival time.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'Define hazard as an instantaneous event rate among those still at risk.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'Derive h(t)=f(t)/S(t) and H(t)=-log S(t).',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'Distinguish hazard from probability and risk.',
  'evaluate',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'Interpret constant, increasing and decreasing hazards.',
  'analyse',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'Compute hazards for exponential and Weibull distributions.',
  'apply',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'Connect hazard ratios to cumulative hazards and survival functions.',
  'analyse',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'Recognise non-collapsibility and time dependence of hazard-based comparisons.',
  'evaluate',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'Define the Kaplan–Meier product-limit estimator from risk sets and event counts.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'Derive the estimator as a product of conditional survival probabilities.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'Compute Greenwood variance and confidence intervals.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'Explain handling of censoring and tied event times.',
  'evaluate',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'Construct Kaplan–Meier curves manually and in R/Python.',
  'apply',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'Estimate medians and time-specific survival from the curve.',
  'analyse',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'Recognise independent-censoring and competing-risk limitations.',
  'evaluate',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'Connect Kaplan–Meier to Nelson–Aalen and product-integral ideas.',
  'analyse',
  80
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'Define the log-rank test through observed-minus-expected events across risk sets.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'Derive expected events under equal group hazards and the chi-square statistic.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'Connect log-rank testing to score testing in the Cox model.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'Understand weighting toward event times and sensitivity to non-proportional hazards.',
  'evaluate',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'Perform manual and software log-rank tests.',
  'apply',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'Distinguish statistical significance from survival-effect magnitude.',
  'evaluate',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'Compare standard and weighted log-rank tests.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'Define proportional hazards as a time-constant hazard ratio.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'Show implications for cumulative hazard and log-minus-log survival curves.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'Diagnose PH using Schoenfeld residuals and time interactions.',
  'evaluate',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'Distinguish non-PH from nonlinearity, misspecification and censoring problems.',
  'analyse',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'Fit time-varying coefficients and stratified Cox models.',
  'apply',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'Interpret average hazard ratios when PH fails.',
  'evaluate',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'Connect PH diagnostics to substantive effect modification by time.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'Define the Cox semiparametric hazard model and interpret coefficients.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'Derive the partial likelihood from conditional event probabilities within risk sets.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'Derive score, information and asymptotic coefficient inference conceptually.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'Understand baseline hazard estimation and adjusted survival prediction.',
  'evaluate',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'Fit and interpret Cox models in R/Python.',
  'apply',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'Handle ties, stratification, interactions and nonlinear covariate effects.',
  'analyse',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'Diagnose PH, influential observations and functional-form misspecification.',
  'evaluate',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'Connect Cox regression to counting-process and causal survival frameworks.',
  'analyse',
  80
)
on conflict (concept_id, objective) do nothing;

-- ===== Right Censoring =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'definition',
  'Observed survival data under right censoring',
  $matv2_right_censoring_100$
Let $T^*$ denote the true event time and $C$ the censoring time. Under right censoring we observe

$$
T=\min(T^*,C)
$$

and event indicator

$$
\Delta=I(T^*\le C).
$$

If $\Delta=1$, the event time is observed. If $\Delta=0$, we only know that

$$
T^*>C=T.
$$

The observation is therefore incomplete but not useless: the subject is known to have survived event-free up to the censoring time.

Right censoring occurs naturally at administrative study end, loss to follow-up, withdrawal, or competing observation limits. The inferential challenge is that the missing portion of each censored lifetime cannot simply be treated as an ordinary missing value.

![Right Censoring](/academic/survival-analysis/right-censoring.svg)
  $matv2_right_censoring_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'derivation',
  'Likelihood contributions for events and censored observations',
  $matv2_right_censoring_200$
Suppose an event time has density $f(t)$ and survival function

$$
S(t)=P(T^*>t).
$$

For an observed event at time $t$, the likelihood contribution is

$$
f(t).
$$

For a right-censored observation at time $c$, the information is only that the event exceeds $c$, so the contribution is

$$
S(c).
$$

Combining both cases,

$$
L_i
=
f(t_i)^{\delta_i}
S(t_i)^{1-\delta_i}.
$$

Using

$$
f(t)=h(t)S(t),
$$

we can rewrite

$$
L_i
=
h(t_i)^{\delta_i}S(t_i).
$$

This compact expression explains why both hazard and survival enter censored-data likelihoods and why censored individuals remain informative up to the time they leave the risk set.
  $matv2_right_censoring_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'assumption',
  'Independent censoring: what is actually required?',
  $matv2_right_censoring_300$
A common informal statement is that censoring must be "non-informative." The precise requirement depends on the estimator and covariates.

For Kaplan–Meier estimation within a group, a useful condition is that, conditional on being at risk, the future event process for those censored at time $t$ is comparable to that for those remaining under observation.

In regression, censoring may depend on measured covariates if the model conditions on them appropriately. For example, censoring can be more common in older participants without invalidating inference if, conditional on age and other included information, censoring is independent of the event process.

The dangerous situation is **informative censoring**: people at especially high or low future event risk leave observation for reasons not adequately captured by the analysis.

No amount of ordinary Kaplan–Meier or Cox modelling automatically repairs unmeasured informative censoring.
  $matv2_right_censoring_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'counterexample',
  'Why treating censored times as event times is biased',
  $matv2_right_censoring_400$
Suppose five patients have observed follow-up

$$
2^+,\ 3,\ 5^+,\ 6,\ 8^+,
$$

where $+$ indicates censoring.

If the censored observations are incorrectly treated as events, the estimated survival curve drops at 2, 5 and 8 even though no events occurred there.

If they are simply deleted, the analysis discards valid knowledge that those patients remained event-free up to those times.

Correct survival methods do neither. Censored individuals contribute to risk sets until censoring and then leave without creating an event.
  $matv2_right_censoring_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'research_connection',
  'Censoring versus truncation, interval censoring and IPCW',
  $matv2_right_censoring_500$
Censoring and truncation are fundamentally different.

With left truncation/delayed entry, subjects are observable only if they survive beyond an entry time $L$. Risk sets must include a subject only after entry.

Interval censoring means the event is known to occur within

$$
(L,R],
$$

not at an exact time. Standard Kaplan–Meier is not directly appropriate.

When censoring is conditionally independent given measured history but depends strongly on that history, inverse-probability-of-censoring weighting (IPCW) can reweight observed individuals by estimated probabilities of remaining uncensored.

In longitudinal settings, censoring weights can be time-varying and must be estimated from the observed history. Positivity, correct models and weight stability become critical.

This connects survival analysis to missing-data theory and causal inference.
  $matv2_right_censoring_500$,
  500,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'worked_example',
  'Risk-set construction with censoring',
  $matv2_right_censoring_600$
Consider four subjects:

| Subject | Observed time | Event? |
|---|---:|---:|
| A | 2 | 1 |
| B | 3 | 0 |
| C | 5 | 1 |
| D | 7 | 0 |

Immediately before time 2, all four are at risk. A experiences the event.

B remains at risk through time 3 and is then censored.

Immediately before time 5, C and D remain at risk, so the event at time 5 occurs in a risk set of size 2.

D is censored at time 7.

The censored observations do not create survival drops, but they alter subsequent risk-set denominators.
  $matv2_right_censoring_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'computational_example',
  'R and Python: encode censored survival data',
  $matv2_right_censoring_700$
## R

```r
library(survival)

dat <- data.frame(
  time   = c(2,3,5,7),
  status = c(1,0,1,0)
)

Surv(dat$time, dat$status)
```

## Python

```python
import pandas as pd

dat = pd.DataFrame({
    "time": [2,3,5,7],
    "event": [1,0,1,0]
})
```

In both ecosystems the key distinction is between observed follow-up time and event indicator. Never infer event status from the time variable itself.
  $matv2_right_censoring_700$,
  700,
  'draft',
  'masters',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'exam_strategy',
  'Right-censoring mastery set',
  $matv2_right_censoring_800$
1. Define $T^*$, $C$, $T$ and $\Delta$.
2. Explain why a censored participant remains informative before censoring.
3. Derive the likelihood contribution for an event and a censoring.
4. Distinguish right censoring from left truncation.
5. Give an example of informative censoring.
6. Explain why deleting censored observations biases risk sets.
7. State how administrative censoring differs conceptually from outcome-related loss to follow-up.
  $matv2_right_censoring_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'summary',
  'Canonical synthesis: censoring as partial observation, not missingness',
  $matv2_right_censoring_900$
Right censoring should be understood as a structured observation mechanism. We do not know the exact lifetime, but we know it exceeds a censoring boundary. This partial ordering information is precisely what Kaplan–Meier, Nelson–Aalen and censored likelihoods exploit.

The validity of survival inference therefore depends on two linked objects: the event process and the observation process. Administrative censoring at a pre-specified study end is often easier to defend than dropout related to deteriorating health. Conditional independence may be plausible after adjustment, but it must be argued rather than assumed.

A rigorous analysis documents censoring mechanisms, shows follow-up distributions, distinguishes events from competing events, checks whether censoring differs across groups, and uses sensitivity analyses or IPCW where appropriate.

The central principle is simple: censoring changes what is observed, not what happened biologically. Statistical methods must respect that distinction.
  $matv2_right_censoring_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'research_connection',
  'Identifiability under independent censoring',
  $matv2_right_censoring_1000$
Observed right-censored data identify the event-time distribution only under assumptions linking event and censoring processes.

Let $G(t)=P(C>t)$ denote the censoring survival function. Under independent censoring,

$$
P(T\in dt,\Delta=1)
=
f_T(t)G(t)\,dt.
$$

Observed events are therefore filtered by the probability of remaining uncensored.

Likewise,

$$
P(T\ge t)
=
P(T^*\ge t,C\ge t)
=
S_T(t)G(t)
$$

under independence.

This factorization explains why risk-set methods can recover event survival despite censoring: the censoring mechanism removes subjects without preferentially selecting future event risk after conditioning on the information used in the analysis.

If censoring depends on unobserved future prognosis, the observed-data law generally cannot identify the full event-time distribution without additional assumptions or sensitivity parameters.

This is an identifiability issue, not merely a standard-error issue. More data from the same biased observation mechanism do not repair it.
  $matv2_right_censoring_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_right_censoring_1100$
For **Right Censoring**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_right_censoring_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'bf6073a8-6629-4f96-a469-482da6024d1a'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_right_censoring_1200$
## Chapter synthesis: the observation process is part of the statistical model

Survival analysis begins with a distinction that ordinary regression often hides: the scientific event time and the observed data are not the same object.

Let

$$
T^*
$$

be the latent event time and

$$
C
$$

the censoring time. What enters the dataset is

$$
T=\min(T^*,C),
\qquad
\Delta=I(T^*\le C).
$$

The pair $(T,\Delta)$ is therefore generated jointly by an event process and an observation process.

### Why censoring is not ordinary missing data

If a laboratory value is missing, we may know nothing about its magnitude. Under right censoring at time $c$, we know something exact:

$$
T^*>c.
$$

This inequality is scientifically meaningful information.

Survival methods exploit it through risk sets and likelihood contributions.

### Administrative censoring

Suppose a trial closes on 31 December. A participant recruited late may be censored after only six months even though nothing about their prognosis caused follow-up to stop.

This kind of censoring is often plausibly independent of future event risk after conditioning on recruitment calendar time and study design.

### Loss to follow-up

Now suppose patients with worsening symptoms are more likely to disengage from follow-up.

Censoring may then be associated with their unobserved future event risk.

The conventional Kaplan–Meier assumption can fail.

The problem is not that these observations have less information; it is that the remaining observed risk set may no longer represent those who would have remained under complete follow-up.

### Conditional independence

Unconditional independence,

$$
T^*\perp C,
$$

is often stronger than necessary.

A more realistic assumption may be

$$
T^*\perp C\mid X,
$$

for measured baseline covariates $X$.

For time-varying histories $L(t)$, the corresponding condition may involve censoring independent of future event processes given observed history.

This motivates inverse-probability-of-censoring weighting.

### Positivity

Even if censoring is conditionally independent, estimation requires sufficient probability of remaining observed.

If a covariate subgroup is always censored before the event-relevant time window, its survival cannot be learned nonparametrically from the data.

This is a positivity problem.

### Censoring versus truncation

Right censoring:

> subject is observed from entry, but the event is not seen before follow-up ends.

Left truncation/delayed entry:

> subject enters observation only after surviving to an entry time.

For delayed entry, the risk indicator becomes

$$
Y_i(t)=I(L_i\le t\le T_i),
$$

so the individual contributes only after $L_i$.

Confusing truncation with censoring produces incorrect risk sets.

### Interval censoring

If examination occurs at visits and disease onset is known only to occur between visits,

$$
L<T^*\le R.
$$

Assigning the event to the midpoint is generally an approximation, not exact likelihood analysis.

Interval-censored likelihood methods use the probability

$$
P(L<T^*\le R)=S(L)-S(R).
$$

### Practical analysis checklist

For every time-to-event dataset identify:

1. time origin;
2. event definition;
3. censoring definition;
4. administrative end date;
5. delayed entry;
6. competing events;
7. loss-to-follow-up mechanisms;
8. whether censoring differs by exposure/group;
9. whether censoring depends on post-baseline information;
10. whether sensitivity analyses are needed.

A survival model that ignores the observation process can be mathematically sophisticated and still scientifically biased.
  $matv2_right_censoring_1200$,
  1200,
  'draft',
  'masters',
  5,
  3,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

-- ===== Survival Function =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'definition',
  'Survival function and its mathematical properties',
  $matv2_survival_function_100$
For nonnegative event time $T$,

$$
S(t)=P(T>t).
$$

Since

$$
F(t)=P(T\le t),
$$

we have

$$
S(t)=1-F(t).
$$

A valid survival function is non-increasing, right-continuous, satisfies $S(0)\le1$, and approaches zero as $t\to\infty$ when eventual failure occurs with probability one.

For a continuous distribution,

$$
f(t)=-S'(t).
$$

The survival function directly answers clinically meaningful questions such as the probability of remaining alive, relapse-free or device-failure-free beyond a specified time.

![Survival Function](/academic/survival-analysis/survival-function.svg)
  $matv2_survival_function_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'derivation',
  'Conditional survival and the cumulative hazard identity',
  $matv2_survival_function_200$
For $s,t\ge0$,

$$
P(T>s+t\mid T>s)
=
\frac{S(s+t)}{S(s)}.
$$

Define cumulative hazard

$$
H(t)=\int_0^th(u)\,du.
$$

Since

$$
h(t)=\frac{f(t)}{S(t)}
=
-\frac{S'(t)}{S(t)},
$$

we obtain

$$
\frac{d}{dt}\log S(t)=-h(t).
$$

Integrating,

$$
\log S(t)=-H(t),
$$

so

$$
S(t)=\exp[-H(t)].
$$

This identity is central to Cox regression: covariates act multiplicatively on hazard, while survival is obtained by exponentiating the integrated hazard.
  $matv2_survival_function_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'worked_example',
  'Median survival and conditional survival',
  $matv2_survival_function_300$
Suppose

$$
S(2)=0.80,\qquad S(5)=0.50,\qquad S(8)=0.30.
$$

The median survival time is the earliest time at which survival reaches or falls below 0.5, so it is approximately 5 time units.

Conditional probability of surviving beyond 8 given survival beyond 5 is

$$
P(T>8\mid T>5)
=
\frac{S(8)}{S(5)}
=
0.30/0.50
=
0.60.
$$

This conditional statement differs from the marginal 8-unit survival probability of 0.30.
  $matv2_survival_function_300$,
  300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'research_connection',
  'Restricted mean survival time and area under S(t)',
  $matv2_survival_function_400$
The restricted mean survival time (RMST) up to horizon $\tau$ is

$$
\mu(\tau)
=
E[\min(T,\tau)]
=
\int_0^\tau S(t)\,dt.
$$

Thus the area under the survival curve has a direct time-unit interpretation.

For two groups,

$$
\Delta_{RMST}(\tau)
=
\int_0^\tau
[S_1(t)-S_0(t)]\,dt
$$

measures average event-free time gained up to $\tau$.

RMST is particularly useful when proportional hazards is doubtful because it does not require a constant hazard ratio. The chosen horizon must be clinically meaningful and supported by follow-up.
  $matv2_survival_function_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'counterexample',
  'Equal survival at one time does not imply equal survival distributions',
  $matv2_survival_function_500$
Two treatment groups can satisfy

$$
S_1(12)=S_0(12)=0.70
$$

while having very different survival experiences before and after 12 months.

One group may have early harm followed by later benefit; another may have a smooth decline.

A single survival probability is therefore a pointwise summary, not a complete comparison of time-to-event distributions.

Similarly, equal medians do not imply equal hazards or equal curves.
  $matv2_survival_function_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'computational_example',
  'R/Python: parametric survival functions and RMST intuition',
  $matv2_survival_function_600$
## R

```r
lambda <- 0.2
t <- seq(0,10,by=.1)

S <- exp(-lambda*t)

plot(t,S,type="l",
     xlab="Time",
     ylab="S(t)")

# approximate RMST to tau=5
tau <- 5
idx <- t <= tau
sum(diff(t[idx]) *
    (head(S[idx],-1)+tail(S[idx],-1))/2)
```

## Python

```python
import numpy as np

lam=0.2
t=np.linspace(0,10,101)

S=np.exp(-lam*t)

tau=5
mask=t<=tau
rmst=np.trapz(S[mask],t[mask])
```
  $matv2_survival_function_600$,
  600,
  'draft',
  'masters',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'exam_strategy',
  'Survival-function mastery',
  $matv2_survival_function_700$
1. State the relationship between $F$, $S$, $f$, $h$ and $H$.
2. Prove $S(t)=e^{-H(t)}$.
3. Interpret $S(5)=0.7$ in words.
4. Derive conditional survival beyond $s+t$ given survival to $s$.
5. Explain median survival.
6. Derive RMST as an area under $S(t)$.
7. Explain why one point on a survival curve cannot summarize the whole distribution.
  $matv2_survival_function_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'summary',
  'Canonical synthesis: survival as a probability curve over time',
  $matv2_survival_function_800$
The survival function is the most interpretable global object in time-to-event analysis. It expresses how event-free probability evolves with time and provides direct estimates of medians, percentiles, conditional survival and restricted mean survival.

Its mathematical relationship with cumulative hazard means survival-based and hazard-based models are two views of the same event-time distribution. However, their interpretations differ: survival is a probability state at time $t$, whereas hazard is an instantaneous rate among those still at risk.

Marginal survival curves can be estimated nonparametrically by Kaplan–Meier, modelled parametrically, or standardized from regression models. In causal analyses, treatment-specific survival curves require identification assumptions beyond ordinary regression.

A strong analysis reports clinically meaningful time-point survival with uncertainty, considers RMST when appropriate, and does not reduce an entire curve to one median or one hazard ratio.
  $matv2_survival_function_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'research_connection',
  'Competing-risk survival and cumulative incidence',
  $matv2_survival_function_900$
With competing causes $k=1,\ldots,K$, overall event-free survival is determined by the sum of cause-specific hazards:

$$
S(t)
=
\exp\left[
-\sum_k H_k(t)
\right].
$$

The cumulative incidence function for cause $k$ is

$$
F_k(t)
=
P(T\le t,J=k)
=
\int_0^t
S(u^-)\,dH_k(u).
$$

This expression shows why a cause-specific hazard is not itself a cause-specific risk. The cumulative incidence of one cause depends on the hazards of all causes because competing events remove individuals from future risk.

Consequently, reducing one competing cause can paradoxically increase the observed cumulative incidence of another by keeping more people alive and at risk for it.

Survival analysis therefore requires precise definition of the event estimand whenever competing events are possible.
  $matv2_survival_function_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_survival_function_1000$
For **Survival Function**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_survival_function_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '888f6160-0bd1-40d5-a606-f4660f89d242'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_survival_function_1100$
## Chapter synthesis: survival probability as the global event-time distribution

The survival function

$$
S(t)=P(T>t)
$$

is often the most directly interpretable population quantity in event-history analysis.

Unlike a hazard, it is an absolute probability.

### Relationship with the CDF

Because

$$
F(t)=P(T\le t),
$$

we have

$$
S(t)=1-F(t).
$$

For continuous event times,

$$
f(t)=F'(t)=-S'(t).
$$

Thus density measures how probability mass is distributed over time, while survival measures how much remains beyond each time.

### Quantiles

The $p$th event-time quantile can be written through survival.

Median survival $m$ satisfies approximately

$$
S(m)=0.5.
$$

A 25th percentile of event time corresponds to survival near 0.75.

When the estimated survival curve never falls below 0.5, median survival is not estimable from the observed follow-up. Reporting "median not reached" is preferable to extrapolating it without a model.

### Conditional survival

For $u>t$,

$$
P(T>u\mid T>t)
=
\frac{S(u)}{S(t)}.
$$

This has direct dynamic interpretation.

For example, five-year survival from diagnosis and five-year survival conditional on already surviving two years are different quantities.

### Residual lifetime

Conditional survival defines the distribution of residual lifetime

$$
T-t\mid T>t.
$$

For the exponential distribution this residual distribution is unchanged because of memorylessness.

For most survival distributions it changes with elapsed time.

### Relationship to hazard

Since

$$
S(t)=e^{-H(t)},
$$

a small difference in cumulative hazard can produce a survival difference whose magnitude depends on baseline cumulative hazard.

This is one reason hazard ratios do not translate into one universal risk difference.

### RMST

For nonnegative event time,

$$
E[\min(T,\tau)]
=
\int_0^\tau S(t)\,dt.
$$

This is the restricted mean survival time.

Its units are time and it can be interpreted as average event-free time accumulated over the chosen horizon.

RMST can provide a clinically intuitive alternative to hazard ratios, especially under non-proportional hazards.

### Marginal versus conditional survival

A Cox model gives survival conditional on covariates:

$$
S(t\mid X=x).
$$

A population-level marginal survival curve averages over a covariate distribution:

$$
S_m(t)
=
E_X[S(t\mid X)].
$$

These are not generally identical to evaluating the model at mean covariate values.

Standardization over observed covariates is usually more interpretable for population-average effects.

### Confidence and support

Survival estimates near the tail can be extremely uncertain because risk sets shrink.

A curve extending far in time does not imply strong evidence there.

Numbers at risk and confidence bands are therefore part of the statistical interpretation, not merely plotting decoration.

### Competing risks

When multiple mutually exclusive event types exist, event-free survival is

$$
S(t)=P(T>t\text{ from every cause}).
$$

Cause-specific cumulative incidence must then be distinguished from the complement of a cause-specific Kaplan–Meier curve.

Survival is one global distribution object; event-type probability requires additional structure.
  $matv2_survival_function_1100$,
  1100,
  'draft',
  'masters',
  5,
  3,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

-- ===== Hazard Function =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'definition',
  'Hazard is an instantaneous rate, not a probability',
  $matv2_hazard_function_100$
For continuous event time,

$$
h(t)
=
\lim_{\Delta t\downarrow0}
\frac{
P(t\le T<t+\Delta t\mid T\ge t)
}{
\Delta t
}.
$$

Equivalently,

$$
h(t)=\frac{f(t)}{S(t)}.
$$

Hazard has units of inverse time. It can exceed 1 because it is a rate, not a probability.

The phrase "among individuals still at risk" is essential: the risk set changes over time as events and censorings occur.

![Hazard Function](/academic/survival-analysis/hazard-function.svg)
  $matv2_hazard_function_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'derivation',
  'Hazard, cumulative hazard and survival',
  $matv2_hazard_function_200$
From

$$
f(t)=-S'(t),
$$

and

$$
h(t)=f(t)/S(t),
$$

we have

$$
h(t)
=
-\frac{d}{dt}\log S(t).
$$

Therefore

$$
H(t)
=
\int_0^th(u)\,du
=
-\log S(t),
$$

and

$$
S(t)=e^{-H(t)}.
$$

A hazard model therefore implies a survival model once the cumulative hazard is integrated.
  $matv2_hazard_function_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'worked_example',
  'Exponential and Weibull hazard shapes',
  $matv2_hazard_function_300$
For an exponential model with rate $\lambda$,

$$
S(t)=e^{-\lambda t}
$$

and

$$
h(t)=\lambda,
$$

so hazard is constant.

For Weibull survival

$$
S(t)=\exp[-\lambda t^k],
$$

the hazard is

$$
h(t)=\lambda k t^{k-1}.
$$

If $k>1$, hazard increases with time.

If $k<1$, hazard decreases.

If $k=1$, Weibull reduces to exponential.

Thus Weibull shape parameter gives a simple model for duration dependence.
  $matv2_hazard_function_300$,
  300,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'counterexample',
  'A hazard ratio is not a risk ratio',
  $matv2_hazard_function_400$
Suppose at a given instant group A has twice the hazard of group B:

$$
HR=2.
$$

This does not imply

$$
P(T\le t\mid A)
=
2P(T\le t\mid B).
$$

Risk accumulates over time through the entire hazard history.

Under proportional hazards,

$$
S_A(t)
=
S_B(t)^{HR},
$$

when A is coded relative to B and the baseline relationship is exact.

This nonlinear relationship shows why hazard ratios should never be translated mechanically into percentage changes in absolute event probability.
  $matv2_hazard_function_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'research_connection',
  'Hazard interpretation, selection and non-collapsibility',
  $matv2_hazard_function_500$
Hazard comparisons are conditional on remaining event-free to time $t$.

If treatment changes who survives to later times, the risk sets being compared can become compositionally different, even in randomized trials.

This dynamic selection complicates causal interpretation of hazards.

Hazard ratios are also non-collapsible: conditional and marginal hazard ratios can differ even without classical confounding.

For causal communication, absolute survival curves, cumulative incidence or RMST may therefore complement or outperform a single hazard ratio.
  $matv2_hazard_function_500$,
  500,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'computational_example',
  'R/Python: visualize Weibull hazards',
  $matv2_hazard_function_600$
## R

```r
t <- seq(.01,10,length.out=500)

haz <- function(t,lambda,k)
  lambda*k*t^(k-1)

plot(t,haz(t,.1,.6),type="l")
lines(t,haz(t,.1,1))
lines(t,haz(t,.1,2))
```

## Python

```python
import numpy as np
import matplotlib.pyplot as plt

t=np.linspace(.01,10,500)

def hazard(t,lam,k):
    return lam*k*t**(k-1)

for k in [.6,1,2]:
    plt.plot(t,hazard(t,.1,k),label=f"k={k}")

plt.legend()
```
  $matv2_hazard_function_600$,
  600,
  'draft',
  'masters',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'exam_strategy',
  'Hazard-function mastery',
  $matv2_hazard_function_700$
1. Define hazard using a limit.
2. State its units.
3. Prove $H(t)=-\log S(t)$.
4. Explain why hazard may exceed one.
5. Contrast hazard and cumulative risk.
6. Derive exponential and Weibull hazards.
7. Explain why a hazard ratio is not an absolute-risk ratio.
  $matv2_hazard_function_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'summary',
  'Canonical synthesis: hazard as local event intensity',
  $matv2_hazard_function_800$
Hazard is the local intensity of event occurrence among subjects who have survived event-free to the current time. This conditioning makes it mathematically powerful and scientifically subtle.

The hazard determines survival through integration, but the same survival pattern can be communicated more directly with absolute survival probabilities. Hazard-based models are especially convenient for regression because multiplicative effects can be represented compactly.

A rigorous interpretation always states the time scale, event definition, at-risk population and whether the hazard ratio is assumed constant. When hazards cross or treatment effects evolve, time-varying effects, RMST or flexible parametric models may be more informative than one average hazard ratio.
  $matv2_hazard_function_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'research_connection',
  'Cause-specific, subdistribution and marginal hazards',
  $matv2_hazard_function_900$
In competing-risk settings, several hazard concepts coexist.

The cause-specific hazard for event $k$ is

$$
h_k(t)
=
\lim_{\Delta t\to0}
\frac{
P(t\le T<t+\Delta t,J=k\mid T\ge t)
}{
\Delta t
}.
$$

Fine–Gray modelling instead uses a subdistribution hazard linked directly to the cumulative incidence function by retaining subjects with competing events in a modified risk set.

These hazards answer different questions and their regression coefficients are not interchangeable.

Cause-specific hazard models are often natural for etiologic/process questions. Subdistribution models can align more directly with prediction of cumulative incidence.

For decision-making, absolute cumulative incidence curves often remain easier to interpret than either hazard ratio.
  $matv2_hazard_function_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_hazard_function_1000$
For **Hazard Function**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_hazard_function_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '5797e64b-3d7b-49ab-b950-78ec4884cc2c'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_hazard_function_1100$
## Chapter synthesis: hazard is a conditional rate describing event intensity

The hazard is one of the most frequently misinterpreted quantities in medical statistics.

Its definition

$$
h(t)
=
\lim_{\Delta t\to0}
\frac{
P(t\le T<t+\Delta t\mid T\ge t)
}{
\Delta t
}
$$

contains two crucial ideas:

- conditioning on survival to time $t$;
- dividing by an infinitesimal time interval.

Hence hazard is a rate.

### Units

If time is measured in years, hazard has units $1/\text{year}$.

A hazard of 2 per year is not a 200% annual probability.

For small interval $\Delta t$,

$$
P(t\le T<t+\Delta t\mid T\ge t)
\approx
h(t)\Delta t.
$$

The approximation is local.

### Cumulative hazard

Integrating hazard gives

$$
H(t)=\int_0^th(u)\,du.
$$

Unlike cumulative incidence, $H(t)$ is not bounded by 1.

The survival relationship

$$
S(t)=e^{-H(t)}
$$

shows how an unbounded cumulative rate maps to a probability between zero and one.

### Shape interpretation

Increasing hazard can represent ageing, wear or accumulating disease risk.

Decreasing hazard can represent early depletion of vulnerable subjects or recovery from an acute high-risk phase.

A bathtub hazard can show early failures, a stable period and later wear-out.

The hazard shape should be interpreted within the scientific time scale.

### Hazard ratios

Under proportional hazards,

$$
h_1(t)=\theta h_0(t),
$$

so

$$
HR=\theta.
$$

Cumulative hazards satisfy

$$
H_1(t)=\theta H_0(t).
$$

Then

$$
S_1(t)=S_0(t)^\theta.
$$

This formula proves that one constant hazard ratio induces time-varying absolute survival differences depending on baseline survival.

### Conditional nature of hazards

At late follow-up, the individuals still at risk are survivors of earlier hazards.

If treatment affects early survival, late risk sets can differ in composition.

This means hazard comparisons can be difficult to interpret causally even in randomized settings.

### Cause-specific hazards

For competing event type $k$,

$$
h_k(t)
$$

describes instantaneous rate of cause $k$ among those still free of all competing events.

The overall hazard is

$$
h(t)=\sum_k h_k(t).
$$

But cause-specific cumulative incidence is not simply

$$
1-e^{-H_k(t)}
$$

because competing hazards alter who remains available to experience cause $k$.

### Model selection

The exponential model assumes constant hazard.

Weibull imposes monotonic hazard.

Gompertz gives exponential hazard change.

Flexible parametric models use splines for cumulative hazard or related transformations.

Cox regression avoids specifying baseline-hazard shape altogether while imposing structure on relative covariate effects.

A hazard model should be chosen for the scientific and inferential target, not because hazard is intrinsically more fundamental than survival.
  $matv2_hazard_function_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

-- ===== Kaplan-Meier Estimator =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'definition',
  'Kaplan–Meier product-limit estimator',
  $matv2_kaplan_meier_estimator_100$
Let distinct event times be

$$
t_{(1)}<\cdots<t_{(k)}.
$$

At event time $t_j$, let

- $n_j$ = number at risk immediately before $t_j$;
- $d_j$ = number of events at $t_j$.

The Kaplan–Meier estimator is

$$
\hat S(t)
=
\prod_{t_j\le t}
\left(
1-\frac{d_j}{n_j}
\right).
$$

Censorings do not cause drops. They only reduce later risk sets.

![Kaplan-Meier Estimator](/academic/survival-analysis/kaplan-meier-estimator.svg)
  $matv2_kaplan_meier_estimator_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'derivation',
  'Why Kaplan–Meier is a product of conditional survival probabilities',
  $matv2_kaplan_meier_estimator_200$
Surviving beyond $t_j$ can be decomposed into survival through successive event times.

Conditional on being at risk just before $t_j$, empirical probability of surviving that event time is

$$
1-\frac{d_j}{n_j}.
$$

Multiplying conditional survival fractions gives

$$
\hat S(t)
=
\prod_{t_j\le t}
P(\text{survive }t_j\mid\text{at risk at }t_j)
$$

estimated by observed risk-set proportions.

This is the product-limit construction.

Without censoring, the estimator reduces to the empirical survival distribution.
  $matv2_kaplan_meier_estimator_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'derivation',
  'Greenwood variance and transformed confidence intervals',
  $matv2_kaplan_meier_estimator_300$
A classic variance estimator is Greenwood's formula:

$$
\widehat{\operatorname{Var}}[\hat S(t)]
\approx
\hat S(t)^2
\sum_{t_j\le t}
\frac{d_j}{n_j(n_j-d_j)}.
$$

Direct symmetric intervals

$$
\hat S(t)\pm zSE
$$

can leave the valid probability range $[0,1]$.

Transformations such as complementary log-log,

$$
\log[-\log \hat S(t)],
$$

often produce better-behaved intervals, which are then transformed back to the survival scale.
  $matv2_kaplan_meier_estimator_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'worked_example',
  'Manual Kaplan–Meier calculation',
  $matv2_kaplan_meier_estimator_400$
Suppose event/censor sequence is

$$
2E,\ 3C,\ 5E,\ 7C.
$$

At time 2:

$$
n_1=4,\quad d_1=1,
$$

so

$$
\hat S(2)=1-\frac14=\frac34.
$$

At time 3 a censoring occurs; survival does not change.

Immediately before time 5, two subjects remain at risk:

$$
n_2=2,\quad d_2=1.
$$

Therefore

$$
\hat S(5)
=
\frac34
\left(1-\frac12\right)
=
\frac38
=
0.375.
$$

The censoring at 7 causes no further drop.
  $matv2_kaplan_meier_estimator_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'counterexample',
  'Why Kaplan–Meier overestimates event-free probability with competing risks',
  $matv2_kaplan_meier_estimator_500$
If death from another cause prevents the event of interest, treating that death as ordinary censoring assumes the individual could still experience the target event later.

That counterfactual is impossible after death.

Standard Kaplan–Meier censoring of competing events therefore estimates a hypothetical net-risk quantity and can overestimate real-world cumulative incidence.

For competing risks, cause-specific hazards and cumulative incidence functions should be considered explicitly.
  $matv2_kaplan_meier_estimator_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'research_connection',
  'Nelson–Aalen, product integrals and asymptotics',
  $matv2_kaplan_meier_estimator_600$
The Nelson–Aalen estimator of cumulative hazard is

$$
\hat H(t)
=
\sum_{t_j\le t}
\frac{d_j}{n_j}.
$$

A survival estimator can then be formed as

$$
\exp[-\hat H(t)].
$$

Kaplan–Meier instead uses the exact product

$$
\prod_j(1-d_j/n_j).
$$

For small increments,

$$
\log(1-x)\approx-x,
$$

explaining their close relationship.

In counting-process notation, both estimators arise naturally through martingale theory and stochastic integrals. This framework supports modern asymptotic survival analysis.
  $matv2_kaplan_meier_estimator_600$,
  600,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'computational_example',
  'R and Python: Kaplan–Meier estimation',
  $matv2_kaplan_meier_estimator_700$
## R

```r
library(survival)

dat <- data.frame(
  time=c(2,3,5,7),
  status=c(1,0,1,0)
)

fit <- survfit(
  Surv(time,status) ~ 1,
  data=dat
)

summary(fit)
plot(fit,conf.int=TRUE)
```

## Python

```python
from lifelines import KaplanMeierFitter

kmf=KaplanMeierFitter()

kmf.fit(
    durations=[2,3,5,7],
    event_observed=[1,0,1,0]
)

kmf.survival_function_
kmf.plot_survival_function()
```
  $matv2_kaplan_meier_estimator_700$,
  700,
  'draft',
  'masters',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'exam_strategy',
  'Kaplan–Meier mastery',
  $matv2_kaplan_meier_estimator_800$
1. Define risk set $n_j$ and event count $d_j$.
2. Derive the product-limit estimator.
3. Calculate a small curve by hand.
4. Explain why censorings do not cause jumps.
5. State Greenwood's formula.
6. Explain how median survival is read from the curve.
7. Explain the competing-risk limitation.
8. Compare Kaplan–Meier with Nelson–Aalen.
  $matv2_kaplan_meier_estimator_800$,
  800,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'summary',
  'Canonical synthesis: nonparametric survival estimation under censoring',
  $matv2_kaplan_meier_estimator_900$
Kaplan–Meier estimation reconstructs a survival curve by multiplying observed conditional survival proportions over event times. Its elegance comes from using each censored subject for exactly as long as their follow-up remains informative.

The method is nonparametric with respect to the event-time distribution, but it is not assumption-free. Independent censoring, correct event definitions and appropriate treatment of delayed entry remain essential.

Confidence bands, numbers at risk, event counts and median survival should accompany plots. For sparse late follow-up, curves become unstable as risk sets shrink, so apparent tail differences require caution.

In competing-risk settings, ordinary Kaplan–Meier is generally not the appropriate estimator of actual event probability. The method must therefore be matched to the estimand, not used automatically for every censored endpoint.
  $matv2_kaplan_meier_estimator_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'research_connection',
  'Influence-function view and simultaneous confidence bands',
  $matv2_kaplan_meier_estimator_1000$
Pointwise confidence intervals answer uncertainty at one time $t$. A full survival curve involves many correlated time points.

Simultaneous confidence bands aim to control coverage across an interval of follow-up rather than separately at each time.

Asymptotically, Kaplan–Meier can be represented through an influence function or martingale integral. This representation supports robust covariance estimation, two-sample comparisons and functional central-limit theorems.

The practical lesson is that uncertainty in a survival curve is highly correlated over time. Reading many pointwise 95% intervals as though they jointly form a 95% band is incorrect.

Late follow-up is especially unstable because few individuals remain at risk. Reports should therefore display numbers at risk and avoid overinterpreting tail behavior supported by only a handful of subjects.
  $matv2_kaplan_meier_estimator_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_kaplan_meier_estimator_1100$
For **Kaplan-Meier Estimator**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_kaplan_meier_estimator_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '93893b18-3ded-4046-b02f-207c59f65652'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_kaplan_meier_estimator_1200$
## Chapter synthesis: Kaplan–Meier as conditional probability multiplication over evolving risk sets

The Kaplan–Meier estimator is a nonparametric maximum-likelihood estimator under standard independent right censoring.

Its logic is easier to understand from conditional survival than from memorizing the product formula.

Suppose distinct event times are

$$
t_1<t_2<\cdots<t_K.
$$

To survive beyond $t_k$, a subject must survive each preceding event time.

Therefore

$$
S(t_k)
=
\prod_{j\le k}
P(T>t_j\mid T\ge t_j).
$$

At event time $t_j$, empirical conditional survival is

$$
1-\frac{d_j}{n_j}.
$$

Hence

$$
\hat S(t)
=
\prod_{t_j\le t}
\left(
1-\frac{d_j}{n_j}
\right).
$$

### Why censoring changes denominators but not numerators

A censored subject has no observed event.

Therefore censoring creates no drop in $\hat S$.

But after the censoring time, that subject can no longer contribute to knowledge about future event risk, so they leave future risk sets.

The exact ordering of censoring and tied events matters. Standard software uses well-defined conventions consistent with the event-time likelihood.

### Variance

Greenwood's approximation is

$$
\widehat{\operatorname{Var}}[\hat S(t)]
=
\hat S(t)^2
\sum_{t_j\le t}
\frac{d_j}{n_j(n_j-d_j)}.
$$

The variance accumulates over event times.

Late survival is often imprecise because small $n_j$ values increase variance contributions.

### Confidence intervals

A raw Wald interval can leave $[0,1]$.

The complementary log-log transformation

$$
g(S)=\log[-\log(S)]
$$

maps $(0,1)$ to the real line and often yields more appropriate asymmetric intervals.

### Median survival

The Kaplan–Meier median is

$$
\inf\{t:\hat S(t)\le0.5\}.
$$

It can be undefined within follow-up if fewer than half the estimated population experiences the event.

### Group-specific curves

Stratified Kaplan–Meier curves are descriptive group comparisons.

They do not adjust for confounding.

A visible difference between observational groups may reflect covariate imbalance rather than a causal group effect.

### Left truncation

With delayed entry, risk sets must include only subjects under observation and at risk at each event time.

Most survival software can accommodate start-stop notation.

### Competing risks

If a competing event prevents the event of interest, ordinary censoring of that event violates the interpretation needed for real-world cause-specific probability.

The cumulative incidence function is then the proper estimator of actual cause-specific risk.

### Reporting standard

A serious Kaplan–Meier figure includes:

- labeled event;
- time units;
- confidence intervals/bands;
- numbers at risk;
- censoring marks when useful;
- group sample sizes;
- follow-up context;
- no extrapolation beyond support.

The tail of a curve with two subjects at risk should not be given the same evidential weight as the center supported by hundreds.
  $matv2_kaplan_meier_estimator_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

-- ===== Log-Rank Test =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'definition',
  'Log-rank test as accumulated observed-minus-expected events',
  $matv2_log_rank_test_100$
At each distinct event time $t_j$, suppose

- $n_{1j}$ and $n_{0j}$ are numbers at risk;
- $d_j$ total events occur;
- $d_{1j}$ events occur in group 1.

Under equal hazards, expected group-1 events are

$$
e_{1j}
=
d_j\frac{n_{1j}}{n_j}.
$$

The log-rank test accumulates

$$
O_1-E_1
=
\sum_j(d_{1j}-e_{1j}),
$$

scaled by its null variance.

The resulting statistic is asymptotically chi-square with one degree of freedom for two groups.

![Log-Rank Test](/academic/survival-analysis/log-rank-test.svg)
  $matv2_log_rank_test_100$,
  100,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'derivation',
  'Null variance and chi-square construction',
  $matv2_log_rank_test_200$
With tied event count $d_j$, a hypergeometric argument gives approximate variance

$$
v_j
=
\frac{
n_{1j}n_{0j}d_j(n_j-d_j)
}{
n_j^2(n_j-1)
}.
$$

Summing over event times,

$$
V=\sum_jv_j.
$$

The standardized statistic

$$
Z
=
\frac{O_1-E_1}{\sqrt V}
$$

is asymptotically standard normal under the null.

Equivalently,

$$
\chi^2=Z^2
$$

has approximately one degree of freedom.
  $matv2_log_rank_test_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'research_connection',
  'Log-rank as the Cox score test',
  $matv2_log_rank_test_300$
For a Cox model with a single binary group covariate,

$$
h(t\mid X)=h_0(t)e^{\beta X},
$$

testing

$$
H_0:\beta=0
$$

via the score evaluated at zero produces the log-rank statistic.

This is a profound connection: the nonparametric two-group log-rank test is the score test from the semiparametric proportional-hazards model.

It also explains why log-rank is especially efficient against approximately proportional-hazards alternatives.
  $matv2_log_rank_test_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'counterexample',
  'Crossing hazards can make the ordinary log-rank test underpowered',
  $matv2_log_rank_test_400$
Suppose treatment reduces early hazard but increases late hazard.

Observed-minus-expected contributions from early times can have one sign and later contributions the opposite sign.

When summed, they may cancel, yielding a weak log-rank statistic even when survival curves differ substantially.

This is not a defect in arithmetic: the standard log-rank test targets a particular kind of persistent hazard difference.

When non-proportional effects are plausible, weighted log-rank tests, RMST comparisons or flexible time-varying-effect models may better match the scientific question.
  $matv2_log_rank_test_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'worked_example',
  'Observed versus expected event contribution',
  $matv2_log_rank_test_500$
At one event time suppose

$$
n_1=30,\quad n_0=20,\quad d=5,
$$

and group 1 experiences

$$
d_1=4
$$

events.

Under equal hazards,

$$
e_1
=
5\frac{30}{50}
=
3.
$$

Contribution to observed-minus-expected is

$$
4-3=1.
$$

The full log-rank test sums such contributions across all event times and scales by their joint variance.
  $matv2_log_rank_test_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'research_connection',
  'Weighted log-rank family',
  $matv2_log_rank_test_600$
A general weighted statistic takes the form

$$
U
=
\sum_jw(t_j)
(d_{1j}-e_{1j}).
$$

The ordinary log-rank uses approximately equal event-time weighting through $w(t)=1$.

Gehan/Breslow-type weights emphasize earlier times because they depend on risk-set size.

Fleming–Harrington weights use estimated survival:

$$
w(t)
=
\hat S(t^-)^\rho
[1-\hat S(t^-)]^\gamma.
$$

Different weights target different alternative patterns. Choosing them after seeing curves compromises nominal testing properties, so weighting should be justified prospectively where confirmatory inference is intended.
  $matv2_log_rank_test_600$,
  600,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'computational_example',
  'R and Python: log-rank comparison',
  $matv2_log_rank_test_700$
## R

```r
library(survival)

survdiff(
  Surv(time,status) ~ group,
  data=dat
)
```

## Python

```python
from lifelines.statistics import logrank_test

res = logrank_test(
    time_A,
    time_B,
    event_observed_A=event_A,
    event_observed_B=event_B
)

res.print_summary()
```

A test result should be paired with Kaplan–Meier curves, numbers at risk and an effect estimate rather than reported in isolation.
  $matv2_log_rank_test_700$,
  700,
  'draft',
  'masters',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'exam_strategy',
  'Log-rank mastery',
  $matv2_log_rank_test_800$
1. Derive expected events in one risk set.
2. Explain the hypergeometric intuition.
3. Construct $O-E$ and its variance.
4. State the asymptotic reference distribution.
5. Explain the Cox score-test connection.
6. Describe what crossing hazards can do to power.
7. Explain why a p-value does not quantify survival benefit.
  $matv2_log_rank_test_800$,
  800,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'summary',
  'Canonical synthesis: a global rank-like comparison of event processes',
  $matv2_log_rank_test_900$
The log-rank test compares group event experience across the entire follow-up by repeatedly contrasting observed and expected events within contemporaneous risk sets.

It uses censoring correctly under standard independent-censoring conditions and is closely tied to the Cox model. Its greatest efficiency arises when relative hazards are reasonably stable over time.

A statistically significant log-rank test says that survival experiences differ in a way detectable by the chosen weighting; it does not tell how large, clinically important or time-dependent that difference is.

Interpretation should therefore include survival curves, absolute probabilities, RMST or hazard-ratio estimates as appropriate. When hazards cross, an ordinary log-rank result can be incomplete or misleading if used as the sole summary.
  $matv2_log_rank_test_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'research_connection',
  'Local alternatives and optimal weighting',
  $matv2_log_rank_test_1000$
Weighted log-rank tests can be studied under local alternatives where the log hazard ratio changes with time by an amount of order $n^{-1/2}$.

Different weight functions $w(t)$ produce different noncentrality parameters and hence different asymptotic power against different time-varying alternatives.

This means there is no uniformly best weighting for all possible non-proportional effects.

Choosing a weight that emphasizes early events can be powerful for delayed separation in one direction and poor for late effects in another.

Modern trial designs sometimes pre-specify multiple weighted log-rank statistics and combine them with multiplicity-controlled procedures to gain robustness to uncertain effect timing.

The analysis plan must determine these choices before inspecting treatment-specific event patterns if confirmatory Type I error is to remain valid.
  $matv2_log_rank_test_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_log_rank_test_1100$
For **Log-Rank Test**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_log_rank_test_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '1f60d325-2bac-4afd-830e-4dd9f3e65e03'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_log_rank_test_1200$
## Chapter synthesis: the log-rank test is a risk-set score test

The log-rank test compares survival groups by repeatedly asking whether observed event allocation matches what would be expected under equal hazards.

At event time $t_j$, group 1 occupies fraction

$$
\frac{n_{1j}}{n_j}
$$

of the risk set.

If $d_j$ events occur and hazards are equal, expected group-1 events are

$$
e_{1j}
=
d_j\frac{n_{1j}}{n_j}.
$$

The statistic accumulates

$$
U=\sum_j(d_{1j}-e_{1j}).
$$

### Variance

Under the hypergeometric allocation conditional on the risk set and event total,

$$
V
=
\sum_j
\frac{
n_{1j}n_{0j}d_j(n_j-d_j)
}{
n_j^2(n_j-1)
}.
$$

Then

$$
Z=U/\sqrt V
$$

is asymptotically standard normal under the null.

### What null is tested?

A common interpretation is equality of survival distributions/hazards over follow-up under the risk-set framework.

Its optimality is especially connected to proportional hazards alternatives.

It is not a direct test that medians are equal.

It is not a direct test that survival at one selected time is equal.

### Cox connection

With one binary group variable, the score of the Cox partial likelihood at

$$
\beta=0
$$

is the log-rank score.

This connects a classical nonparametric test with semiparametric regression.

### Weighting

The standard test treats event-time score contributions with a weighting favorable to sustained proportional differences.

Weighted variants alter sensitivity.

Fleming–Harrington weights

$$
\hat S(t^-)^\rho
[1-\hat S(t^-)]^\gamma
$$

can emphasize early or late portions.

There is no universally most powerful weighting under arbitrary non-PH.

### Crossing hazards

When treatment benefits early and harms late, positive and negative score contributions can cancel.

A non-significant ordinary log-rank test can therefore coexist with clinically important time-varying differences.

### Multiplicity

If several weighted tests are examined and the most favorable one reported, ordinary p-values are no longer calibrated.

Max-combo procedures can combine pre-specified weighted tests with appropriate multiplicity adjustment.

### Interpretation

A log-rank p-value provides evidence of a distributional difference under the test's weighting structure.

It does not provide effect magnitude.

Always pair it with survival probabilities, RMST or regression effect estimates.
  $matv2_log_rank_test_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

-- ===== Proportional Hazards Assumption =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'definition',
  'What proportional hazards means',
  $matv2_proportional_hazards_assumption_100$
For two covariate profiles $x_1$ and $x_0$, proportional hazards means

$$
\frac{h(t\mid x_1)}{h(t\mid x_0)}
$$

does not depend on time.

In a Cox model,

$$
h(t\mid x)=h_0(t)e^{x^\top\beta},
$$

so the hazard ratio for a one-unit change in covariate $x_j$ is

$$
e^{\beta_j},
$$

constant over follow-up if PH holds.

PH is an assumption about **relative hazards**, not about constant hazards themselves. Both groups may have strongly changing hazards while maintaining a constant ratio.

![Proportional Hazards Assumption](/academic/survival-analysis/proportional-hazards-assumption.svg)
  $matv2_proportional_hazards_assumption_100$,
  100,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'derivation',
  'Implications for cumulative hazard and log-minus-log survival',
  $matv2_proportional_hazards_assumption_200$
Under PH,

$$
H(t\mid x)
=
H_0(t)e^{x^\top\beta}.
$$

Since

$$
S(t\mid x)=\exp[-H(t\mid x)],
$$

we have

$$
-\log S(t\mid x)
=
H_0(t)e^{x^\top\beta}.
$$

Taking logs,

$$
\log[-\log S(t\mid x)]
=
\log H_0(t)+x^\top\beta.
$$

Thus log-minus-log survival curves for groups should be approximately parallel under PH.

This graphical idea is useful but should not be treated as a definitive formal test.
  $matv2_proportional_hazards_assumption_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'research_connection',
  'Schoenfeld residuals and time-varying coefficients',
  $matv2_proportional_hazards_assumption_300$
At each event time, the Schoenfeld residual for covariate $j$ compares the observed covariate value for the event subject with the risk-set weighted expected covariate.

Under PH, scaled Schoenfeld residuals should show no systematic association with time.

A model can explicitly allow

$$
\beta_j(t)
=
\beta_j+\gamma g(t),
$$

so

$$
h(t\mid x)
=
h_0(t)\exp[
\beta_jx+\gamma xg(t)+\cdots
].
$$

Testing

$$
H_0:\gamma=0
$$

evaluates a specified form of time-varying effect.
  $matv2_proportional_hazards_assumption_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'counterexample',
  'A significant PH test does not automatically require abandoning Cox regression',
  $matv2_proportional_hazards_assumption_400$
With very large datasets, tiny departures from proportionality can produce highly significant Schoenfeld-residual tests.

The scientific question is whether the departure materially changes interpretation or prediction.

Conversely, a small study may have little power to detect severe non-PH.

Therefore PH assessment combines:

- graphical patterns;
- residual tests;
- effect estimates over time;
- biological plausibility;
- sensitivity of conclusions.

The p-value from a PH diagnostic should not be used as an automatic model-selection switch.
  $matv2_proportional_hazards_assumption_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'application',
  'Strategies when proportional hazards fails',
  $matv2_proportional_hazards_assumption_500$
Options depend on why PH fails.

**Time-varying coefficient:** model an exposure-by-time interaction.

**Stratified Cox model:** allow different baseline hazards by a nuisance factor while estimating common coefficients for other covariates.

**Piecewise effects:** estimate hazard ratios within clinically defined periods.

**Flexible parametric survival models:** model log cumulative hazard or other scales smoothly.

**RMST:** compare average event-free time up to a horizon without requiring PH.

The alternative should match the estimand. A stratified model, for example, no longer estimates a coefficient for the stratification variable itself.
  $matv2_proportional_hazards_assumption_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'computational_example',
  'R and Python: proportional-hazards diagnostics',
  $matv2_proportional_hazards_assumption_600$
## R

```r
library(survival)

fit <- coxph(
  Surv(time,status) ~ treatment + age,
  data=dat,
  x=TRUE
)

cox.zph(fit)
plot(cox.zph(fit))
```

A time interaction can be specified with `tt()` or an explicit transformed-time covariate.

## Python

```python
from lifelines import CoxPHFitter
from lifelines.statistics import proportional_hazard_test

cph=CoxPHFitter()
cph.fit(dat,
        duration_col="time",
        event_col="status")

test=proportional_hazard_test(
    cph,
    dat,
    time_transform="rank"
)

test.print_summary()
```
  $matv2_proportional_hazards_assumption_600$,
  600,
  'draft',
  'masters',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'exam_strategy',
  'PH-assumption mastery',
  $matv2_proportional_hazards_assumption_700$
1. Define PH mathematically.
2. Explain why hazards themselves need not be constant.
3. Derive the log-minus-log implication.
4. Explain Schoenfeld residual logic.
5. Give two reasons a PH test may mislead.
6. Describe at least three modelling responses to non-PH.
7. Explain what estimand is lost when a variable is used only for stratification.
  $matv2_proportional_hazards_assumption_700$,
  700,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'summary',
  'Canonical synthesis: proportional hazards is an effect-shape assumption',
  $matv2_proportional_hazards_assumption_800$
Proportional hazards is best viewed as an assumption about how a covariate effect behaves over time. The baseline hazard may vary arbitrarily, but the multiplicative relative effect is constrained to remain constant.

That constraint is often approximately useful but should be checked scientifically and statistically. Non-proportionality may represent treatment effects that wane, delayed benefit, early toxicity, changing risk-set composition or model misspecification.

A modern survival analysis does not merely report a global PH diagnostic. It asks whether a constant hazard ratio is a scientifically defensible summary, examines residuals and time-specific effects, and uses RMST or flexible models when the time pattern itself is important.
  $matv2_proportional_hazards_assumption_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'research_connection',
  'Time-scale choice can create or remove apparent non-proportionality',
  $matv2_proportional_hazards_assumption_900$
Proportionality is defined relative to a chosen analysis time scale.

Age, time since diagnosis, time since randomization and calendar time can produce different baseline-hazard structures.

A model may show non-PH on one scale but approximate PH on another because the underlying risk process evolves according to a different biological clock.

Delayed entry is particularly important when using attained age as the time scale: subjects enter risk sets at their age at study entry rather than at time zero.

Therefore PH diagnostics should be interpreted together with time-scale choice. A statistical violation may reveal that the model's clock is scientifically misaligned rather than merely that a coefficient needs an interaction with time.
  $matv2_proportional_hazards_assumption_900$,
  900,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_proportional_hazards_assumption_1000$
For **Proportional Hazards Assumption**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_proportional_hazards_assumption_1000$,
  1000,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_proportional_hazards_assumption_1100$
## Chapter synthesis: proportional hazards is an assumption about relative effect constancy

A Cox model can allow the baseline hazard to change arbitrarily over time:

$$
h_0(t).
$$

Proportional hazards constrains the covariate multiplier:

$$
h(t\mid X)=h_0(t)e^{X\beta}.
$$

For a one-unit difference in $X$,

$$
HR(t)=e^\beta.
$$

The absence of $t$ from $\beta$ is the PH assumption.

### What PH does not mean

PH does **not** mean:

- constant hazard;
- parallel survival curves;
- equal absolute risk differences over time;
- constant cumulative incidence difference.

Two hazards can both increase steeply while maintaining a constant ratio.

### Graphical diagnostics

Under PH,

$$
\log[-\log S(t\mid X)]
=
\log H_0(t)+X\beta.
$$

Group log-minus-log curves should therefore differ by an approximately constant vertical amount.

But empirical curves are noisy, especially late in follow-up.

### Schoenfeld residuals

For subject failing at time $t_j$, the Schoenfeld residual compares observed covariate with risk-set weighted expectation under the fitted model.

If coefficient effects are constant, residuals should not show systematic time structure.

Scaled Schoenfeld residuals are commonly regressed or smoothed against transformed time.

### Time-varying effects

A flexible extension is

$$
h(t\mid X)
=
h_0(t)
\exp[
X\beta(t)
].
$$

For example,

$$
\beta(t)=\beta_0+\beta_1\log t.
$$

Then

$$
HR(t)=
\exp[
\beta_0+\beta_1\log t
].
$$

This makes effect evolution explicit.

### Stratification

If a nuisance variable violates PH but its coefficient is not of interest, one can fit

$$
h_s(t\mid X)
=
h_{0s}(t)e^{X\beta},
$$

allowing stratum-specific baseline hazards.

The stratification variable itself then has no single estimated hazard ratio.

### Flexible parametric alternatives

Royston-Parmar-style flexible parametric survival models can model log cumulative hazard with splines and allow time-dependent effects naturally.

AFT models parameterize event-time acceleration rather than hazard ratios.

RMST contrasts avoid a PH assumption altogether.

### Interpreting a Cox coefficient under non-PH

A fitted constant coefficient can behave like a weighted average of time-varying log hazard ratios, but the weights depend on risk sets and event patterns.

Calling it "the hazard ratio" without acknowledging non-PH can conceal clinically meaningful temporal structure.

### Diagnostics are not rituals

The goal is not to obtain $p>0.05$ from `cox.zph`.

The goal is to determine whether the constant relative-effect summary answers the scientific question adequately.

Sample size, follow-up length, event frequency and treatment mechanism must inform that judgment.
  $matv2_proportional_hazards_assumption_1100$,
  1100,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  'ffe4dbf0-a84c-46ca-b628-ae53636e2b3f'::uuid,
  'worked_example',
  'Worked time-varying hazard-ratio example',
  $matv2_proportional_hazards_assumption_1200$
Suppose treatment and control hazards are estimated at three clinically important periods:

| Time period | Treatment hazard | Control hazard | Hazard ratio |
|---|---:|---:|---:|
| 0–3 months | 0.04 | 0.08 | 0.50 |
| 3–12 months | 0.06 | 0.06 | 1.00 |
| >12 months | 0.08 | 0.05 | 1.60 |

A single proportional-hazards model would attempt to summarize these changing ratios with one constant coefficient.

That summary would conceal three different phases:

1. strong early treatment benefit;
2. little intermediate difference;
3. possible late treatment harm.

A better model could include treatment-by-time interaction, for example

$$
h(t\mid A)
=
h_0(t)
\exp[
\beta A+\gamma A I(t>12)
].
$$

If the scientific question concerns total event-free time rather than a constant relative hazard, an RMST contrast may be more interpretable.

The worked example demonstrates that PH is not merely a technical diagnostic. It determines whether one hazard ratio is a scientifically coherent summary.
  $matv2_proportional_hazards_assumption_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

-- ===== Cox Proportional Hazards Model =====

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'definition',
  'The Cox proportional hazards model',
  $matv2_cox_proportional_hazards_model_100$
The Cox model specifies

$$
h(t\mid x)
=
h_0(t)\exp(x^\top\beta).
$$

The baseline hazard $h_0(t)$ is left unspecified, making the model semiparametric.

For two profiles differing by $\Delta x$,

$$
HR
=
\exp(\Delta x^\top\beta).
$$

The coefficient $\beta_j$ is a log hazard ratio conditional on other model covariates.

This is not an absolute-risk effect and, because hazards condition on remaining event-free, causal interpretation requires additional assumptions.

![Cox Proportional Hazards Model](/academic/survival-analysis/cox-proportional-hazards-model.svg)
  $matv2_cox_proportional_hazards_model_100$,
  100,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'derivation',
  'Partial likelihood from conditional event probabilities',
  $matv2_cox_proportional_hazards_model_200$
Suppose one event occurs at time $t_j$ for subject $i$ in risk set $R_j$.

Conditional on exactly one event occurring at $t_j$, Cox's model gives probability that subject $i$ is the one who fails:

$$
\frac{
h_0(t_j)e^{x_i^\top\beta}
}{
\sum_{k\in R_j}
h_0(t_j)e^{x_k^\top\beta}
}
=
\frac{
e^{x_i^\top\beta}
}{
\sum_{k\in R_j}e^{x_k^\top\beta}
}.
$$

The unknown baseline hazard cancels.

Multiplying these conditional probabilities over event times gives the partial likelihood

$$
L_p(\beta)
=
\prod_j
\frac{
e^{x_{i_j}^\top\beta}
}{
\sum_{k\in R_j}e^{x_k^\top\beta}
}.
$$

This is the defining insight of Cox regression.
  $matv2_cox_proportional_hazards_model_200$,
  200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'derivation',
  'Score and information from the partial log-likelihood',
  $matv2_cox_proportional_hazards_model_300$
The partial log-likelihood is

$$
\ell_p(\beta)
=
\sum_j
\left[
x_{i_j}^\top\beta
-
\log
\sum_{k\in R_j}e^{x_k^\top\beta}
\right].
$$

Differentiating gives the score

$$
U(\beta)
=
\sum_j
[
x_{i_j}
-
\bar x(\beta,t_j)
],
$$

where $\bar x(\beta,t_j)$ is the risk-set weighted covariate mean.

Thus estimation solves an observed-minus-expected covariate balance equation across event times.

The negative Hessian supplies observed information and, under regularity, the inverse information matrix yields asymptotic covariance for $\hat\beta$.
  $matv2_cox_proportional_hazards_model_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'research_connection',
  'Baseline hazard and adjusted survival prediction',
  $matv2_cox_proportional_hazards_model_400$
After estimating $\beta$, the baseline cumulative hazard can be estimated, for example by the Breslow estimator:

$$
\hat H_0(t)
=
\sum_{t_j\le t}
\frac{
d_j
}{
\sum_{k\in R_j}
e^{x_k^\top\hat\beta}
}.
$$

Then

$$
\hat S_0(t)
=
\exp[-\hat H_0(t)].
$$

For covariate profile $x$,

$$
\hat S(t\mid x)
=
\hat S_0(t)^{\exp(x^\top\hat\beta)}.
$$

This converts relative-hazard modelling into absolute survival predictions, although uncertainty and generalizability must also be considered.
  $matv2_cox_proportional_hazards_model_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'application',
  'Ties, nonlinearity, interactions and stratification',
  $matv2_cox_proportional_hazards_model_500$
Real data often contain tied event times.

Common tie approximations include Breslow and Efron; Efron is typically more accurate when ties are appreciable.

Continuous covariates should not automatically be assumed linear on the log-hazard scale. Restricted cubic splines can model

$$
f(x)
$$

within

$$
h(t\mid x)=h_0(t)e^{f(x)+\cdots}.
$$

Interactions allow one covariate effect to depend on another.

Stratification lets baseline hazards differ across strata while retaining common coefficients for other covariates.
  $matv2_cox_proportional_hazards_model_500$,
  500,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'counterexample',
  'Adjusted hazard ratios can be precise but scientifically misleading',
  $matv2_cox_proportional_hazards_model_600$
Suppose treatment has a large early benefit and no late effect.

A single Cox coefficient may average these periods into one hazard ratio such as 0.75.

That number can fit the partial likelihood reasonably well while concealing the clinically important time pattern.

Likewise, a very precise hazard ratio can coexist with tiny absolute survival differences when baseline risk is low.

Cox output should therefore be complemented by PH diagnostics and absolute survival summaries.
  $matv2_cox_proportional_hazards_model_600$,
  600,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'research_connection',
  'Counting-process formulation and robust variance',
  $matv2_cox_proportional_hazards_model_700$
Let $N_i(t)$ count observed events and $Y_i(t)$ indicate whether subject $i$ is at risk.

The Cox intensity can be written

$$
\lambda_i(t)
=
Y_i(t)
h_0(t)
e^{x_i(t)^\top\beta}.
$$

This counting-process formulation naturally handles time-dependent covariates and repeated risk-set updating.

Martingale residuals arise from

$$
M_i(t)
=
N_i(t)
-
\int_0^t\lambda_i(u)\,du.
$$

Robust sandwich covariance can account for within-cluster dependence under suitable asymptotics.

The framework connects Cox regression to recurrent-event models, multi-state models and modern semiparametric survival theory.
  $matv2_cox_proportional_hazards_model_700$,
  700,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'computational_example',
  'R and Python: fit, diagnose and predict with Cox regression',
  $matv2_cox_proportional_hazards_model_800$
## R

```r
library(survival)

fit <- coxph(
  Surv(time,status) ~
    treatment + age + sex,
  data=dat,
  x=TRUE
)

summary(fit)
cox.zph(fit)

sf <- survfit(
  fit,
  newdata=data.frame(
    treatment=1,
    age=60,
    sex=0
  )
)

plot(sf)
```

## Python

```python
from lifelines import CoxPHFitter

cph=CoxPHFitter()

cph.fit(
    dat,
    duration_col="time",
    event_col="status",
    formula="treatment + age + sex"
)

cph.print_summary()

surv = cph.predict_survival_function(
    dat.iloc[[0]]
)
```

Interpret coefficients on the hazard-ratio scale and predictions on the survival-probability scale.
  $matv2_cox_proportional_hazards_model_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'exam_strategy',
  'Cox-model mastery set',
  $matv2_cox_proportional_hazards_model_900$
1. State the Cox hazard model.
2. Derive the partial-likelihood event probability.
3. Explain why $h_0(t)$ cancels.
4. Interpret a coefficient and hazard ratio.
5. Derive the score as observed minus risk-set expected covariate.
6. Explain Breslow baseline cumulative hazard estimation.
7. Describe ties, nonlinearity, stratification and time-varying effects.
8. Explain why Cox regression is semiparametric.
9. State why a hazard ratio is not automatically causal.
  $matv2_cox_proportional_hazards_model_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'summary',
  'Canonical synthesis: Cox regression as risk-set conditional modelling',
  $matv2_cox_proportional_hazards_model_1000$
Cox regression models relative event intensity while leaving baseline hazard unspecified. Its partial likelihood learns coefficients by repeatedly asking which at-risk subject experiences each event, making the method naturally compatible with right censoring.

Its elegance should not hide its assumptions. The analyst must address proportionality, functional form, interactions, ties, clustering, censoring and the distinction between conditional hazard ratios and absolute survival effects.

A high-quality Cox analysis reports coefficients with confidence intervals, PH diagnostics, adjusted survival predictions where useful, and sensitivity analyses for time-varying effects. In causal settings, careful adjustment-set design and censoring assumptions are required; the partial likelihood alone does not identify causal effects.

Cox regression is therefore best understood not as a button for survival data but as a semiparametric model embedded in a broader event-history analysis strategy.
  $matv2_cox_proportional_hazards_model_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'research_connection',
  'Causal Cox modelling, standardization and marginal survival',
  $matv2_cox_proportional_hazards_model_1100$
A conventional adjusted Cox coefficient is conditional on the covariates in the hazard model and is generally non-collapsible.

For causal questions, the target may instead be a marginal treatment-specific survival curve

$$
S^a(t)
=
P(T^a>t),
$$

or an RMST contrast.

One strategy fits an outcome model and standardizes predicted survival over the empirical covariate distribution:

$$
\hat S^a(t)
=
\frac1n
\sum_{i=1}^n
\hat S(t\mid A=a,X_i).
$$

Under consistency, exchangeability, positivity and correct modelling, this targets a marginal causal survival quantity.

Inverse-probability weighting and doubly robust estimators provide alternatives.

This distinction is important: a conditional Cox hazard ratio can be statistically valid yet not equal the marginal causal effect that clinicians or policy makers actually want.
  $matv2_cox_proportional_hazards_model_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'exam_strategy',
  'Extended oral-exam and research prompts',
  $matv2_cox_proportional_hazards_model_1200$
For **Cox Proportional Hazards Model**, demonstrate mastery beyond formula recall:

1. State the estimand or mathematical object precisely.
2. Derive the central formula from first principles.
3. Identify which assumptions are required for identification, which for estimation, and which only for convenient inference.
4. Construct one realistic failure mode.
5. Work one numerical example by hand.
6. Reproduce the analysis in R or Python and explain software defaults.
7. Connect this concept to at least two neighboring topics in the MAT curriculum.
8. Explain what conclusion would remain defensible if the strongest modelling assumption failed.
9. Give one scientifically misleading reporting sentence and rewrite it correctly.
10. Describe one research-level extension that changes the estimand, model or uncertainty calculation.

A distinction-level answer should combine mathematics, computation and statistical judgment.
  $matv2_cox_proportional_hazards_model_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'summary',
  'Deep chapter synthesis',
  $matv2_cox_proportional_hazards_model_1300$
## Chapter synthesis: Cox regression separates baseline event dynamics from covariate relative effects

The Cox model

$$
h(t\mid x)
=
h_0(t)e^{x^\top\beta}
$$

contains two conceptually distinct pieces.

The unspecified function $h_0(t)$ captures how baseline event intensity evolves over time.

The finite-dimensional coefficient vector $\beta$ captures multiplicative covariate effects.

This semiparametric separation is the source of the model's flexibility.

### Partial likelihood derivation

At event time $t_j$, condition on one event occurring among risk set $R_j$.

Subject $i$ has hazard

$$
h_0(t_j)e^{x_i^\top\beta}.
$$

Conditional probability that $i$ is the event subject is proportional to this hazard:

$$
P(i\text{ fails}\mid R_j,\text{ one failure})
=
\frac{
e^{x_i^\top\beta}
}{
\sum_{k\in R_j}e^{x_k^\top\beta}
}.
$$

The baseline hazard cancels.

Multiplying across event times gives Cox's partial likelihood.

### Why "partial"?

It is not the full likelihood for both $\beta$ and $h_0$.

It extracts the component containing information about relative covariate effects without specifying the nuisance baseline hazard.

### Score

Differentiating partial log likelihood gives

$$
U(\beta)
=
\sum_j
\left[
x_{i_j}
-
\frac{
\sum_{k\in R_j}x_ke^{x_k^\top\beta}
}{
\sum_{k\in R_j}e^{x_k^\top\beta}
}
\right].
$$

Each term is observed event covariate minus risk-set expected covariate.

Estimation balances these differences to zero.

### Information

The negative Hessian is a sum of risk-set weighted covariate covariance matrices.

This provides both Newton-Raphson updates and asymptotic covariance estimates.

### Ties

If multiple events share the same recorded time, exact partial likelihood becomes combinatorially expensive.

Breslow approximation treats the tied risk set simply.

Efron progressively removes expected tied-event contributions and is generally more accurate.

The choice can matter when time is recorded coarsely.

### Continuous predictors

The linear predictor assumes

$$
\log h(t\mid x)
$$

changes linearly with a continuous covariate unless transformed.

Restricted cubic splines can model nonlinear effects while preserving smoothness.

Categorizing a continuous predictor discards information and can create arbitrary thresholds.

### Interactions

An interaction

$$
X_1X_2
$$

allows the hazard ratio for one variable to depend on another.

Interpretation must then be conditional on the interacting covariate.

### Baseline survival

After estimating $\beta$, Breslow's baseline cumulative hazard is

$$
\hat H_0(t)
=
\sum_{t_j\le t}
\frac{d_j}
{\sum_{k\in R_j}e^{x_k^\top\hat\beta}}.
$$

Then

$$
\hat S(t\mid x)
=
\exp[
-\hat H_0(t)e^{x^\top\hat\beta}
].
$$

This gives adjusted absolute predictions.

### Model diagnostics

Check:

- PH with Schoenfeld residuals/time interactions;
- functional form with splines or residuals;
- influence/deviance residuals;
- tied-event handling;
- censoring plausibility;
- clustering;
- calibration of predicted survival.

### Robust variance

Cluster-correlated observations can use sandwich covariance under enough independent clusters.

But a robust SE does not repair an incorrect mean/hazard structure.

### Time-dependent covariates

Covariates may change over follow-up:

$$
X_i(t).
$$

The model becomes

$$
h_i(t)
=
h_0(t)e^{X_i(t)^\top\beta}.
$$

Data are usually represented in start-stop intervals.

Care is needed to avoid immortal-time bias when defining time-varying exposures.

### Causal interpretation

Adjustment in a Cox model does not automatically control confounding.

One needs an appropriate causal estimand and adjustment set.

Time-varying confounders affected by prior exposure may require marginal structural models rather than conventional time-dependent Cox adjustment.

### Communication

A hazard ratio should be paired with:

- baseline/adjusted survival probabilities;
- time horizon;
- uncertainty;
- PH diagnostics;
- absolute differences where relevant.

A technically correct Cox model is only one component of a defensible survival analysis.
  $matv2_cox_proportional_hazards_model_1300$,
  1300,
  'draft',
  'masters',
  5,
  3,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  '737a5aa5-746f-4a22-8453-5c198b8c399f'::uuid,
  'worked_example',
  'Worked Cox coefficient, hazard ratio and survival prediction',
  $matv2_cox_proportional_hazards_model_1400$
Suppose a fitted Cox model is

$$
h(t\mid A,\text{age})
=
h_0(t)
\exp[
-0.40A+0.03(\text{age}-60)
].
$$

For treatment indicator $A$, the adjusted hazard ratio is

$$
e^{-0.40}\approx0.67.
$$

Thus, under proportional hazards and conditional on model covariates, the treated group has about 33% lower instantaneous hazard at each time.

For a 10-year age increase,

$$
HR=e^{0.03(10)}=e^{0.30}\approx1.35.
$$

Now suppose estimated baseline survival at 2 years for a 60-year-old control is

$$
\hat S_0(2)=0.80.
$$

For a 60-year-old treated patient,

$$
\hat S(2\mid A=1)
=
0.80^{e^{-0.40}}
\approx
0.80^{0.67}
\approx0.86.
$$

The same coefficient therefore supports two different interpretations:

- relative event intensity through the hazard ratio;
- model-based absolute survival through baseline survival.

The survival difference of roughly six percentage points is often easier to communicate clinically than the hazard ratio alone.
  $matv2_cox_proportional_hazards_model_1400$,
  1400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Develop university-level mastery through formal theory, derivation, interpretation, computation, failure modes, research extensions and assessment.',
  'Undergraduate through MSc/research learners in statistics, biostatistics, health data science and related quantitative fields.',
  'Earlier MAT probability, estimation, hypothesis-testing and regression concepts as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Survival Analysis. Independent MAT material spanning censoring, nonparametric survival estimation, log-rank inference, Cox regression, diagnostics and research extensions; prepared for human academic review.'
);

commit;
