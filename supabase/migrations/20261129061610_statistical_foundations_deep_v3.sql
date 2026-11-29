begin;

-- MAT FOUNDATIONAL CORE V3 — STATISTICAL FOUNDATIONS
-- Safe policy: preserve every existing learning-objective row/ID.
-- Replace only lifecycle_status='draft' academic content for this domain.

do $preflight$
declare
  match_count integer;
begin
  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'data-types' or name = 'Data Types';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Data Types (data-types) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'levels-of-measurement' or name = 'Levels of Measurement';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Levels of Measurement (levels-of-measurement) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'population-and-sample' or name = 'Population and Sample';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Population and Sample (population-and-sample) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'parameter-and-statistic' or name = 'Parameter and Statistic';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Parameter and Statistic (parameter-and-statistic) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'confounding' or name = 'Confounding';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Confounding (confounding) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'bias' or name = 'Bias';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Bias (bias) resolved to % rows, expected exactly 1', match_count;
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
      (slug = 'data-types' or name = 'Data Types')
      or       (slug = 'levels-of-measurement' or name = 'Levels of Measurement')
      or       (slug = 'population-and-sample' or name = 'Population and Sample')
      or       (slug = 'parameter-and-statistic' or name = 'Parameter and Statistic')
      or       (slug = 'confounding' or name = 'Confounding')
      or       (slug = 'bias' or name = 'Bias')
  );

-- Existing learning objectives are intentionally preserved.
-- Only selected early concepts receive additional v3 objectives.

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'Distinguish observations, variables, values and units of analysis.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'Classify variables as categorical or quantitative and as discrete or continuous where meaningful.',
  'understand',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'Distinguish variable type from storage type and from the role a variable plays in an analysis.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'Recognise binary, count, proportion, rate, time-to-event and compositional variables as structurally distinct.',
  'analyse',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'Assess whether coding and measurement choices preserve the scientific meaning of a variable.',
  'evaluate',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'Choose summaries, visualisations and model families appropriate to variable structure.',
  'apply',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'Identify data-type errors that can invalidate statistical analysis.',
  'evaluate',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'Define nominal, ordinal, interval and ratio measurement scales.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'Identify which transformations preserve meaning on each measurement scale.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'Distinguish measurement scale from variable distribution and software coding.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'Assess when arithmetic summaries are defensible for ordinal data.',
  'evaluate',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'Select meaningful comparisons, transformations and summaries for a measurement scale.',
  'apply',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'Connect measurement scale to invariance principles in statistical modelling.',
  'analyse',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'Recognise measurement error and construct validity as separate issues from scale level.',
  'evaluate',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'Distinguish target population, source population, sampling frame and realised sample.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'Explain how sampling mechanisms determine generalisability.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'Distinguish probability sampling from convenience and self-selected sampling.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'Define inclusion/exclusion criteria and a target population for a scientific question.',
  'apply',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'Recognise selection bias and coverage error.',
  'evaluate',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'Connect finite-population sampling with superpopulation modelling.',
  'analyse',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'Distinguish representativeness of a sample from precision within that sample.',
  'evaluate',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'Distinguish population parameters, estimands, statistics and estimates.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'Explain why a parameter is fixed in frequentist inference while its estimator is random.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'Distinguish descriptive finite-population quantities from superpopulation model parameters.',
  'analyse',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'Define an estimand before choosing an estimator.',
  'apply',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'Recognise when two statistics target different parameters despite similar notation.',
  'evaluate',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'Connect estimator properties to bias, variance, consistency and efficiency.',
  'analyse',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'Distinguish parameter uncertainty from data variability and prediction uncertainty.',
  'evaluate',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'Define confounding as mixing of causal effects due to common causes of exposure and outcome.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'Use causal diagrams to distinguish confounders, mediators and colliders.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'Compute crude and stratified associations and identify Simpson-type reversals.',
  'apply',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'Choose adjustment variables based on causal structure rather than statistical significance.',
  'evaluate',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'Connect confounding control to standardisation, regression and weighting.',
  'analyse',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'Recognise residual and unmeasured confounding.',
  'evaluate',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'State exchangeability assumptions required for causal interpretation.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'Define systematic error and distinguish it from random sampling error.',
  'understand',
  10
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'Differentiate selection, information/measurement and confounding biases.',
  'analyse',
  20
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'Identify the direction and likely mechanism of bias in a study design.',
  'evaluate',
  30
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'Distinguish estimator bias from study-design bias.',
  'analyse',
  40
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'Use design and analysis strategies to reduce common biases.',
  'apply',
  50
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'Recognise collider, attrition, recall, misclassification and immortal-time biases.',
  'evaluate',
  60
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'Use sensitivity analysis to assess robustness to plausible bias mechanisms.',
  'analyse',
  70
)
on conflict (concept_id, objective) do nothing;


-- ------------------------------------------------------------
-- Data Types · data-types
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'definition',
  'Data, observations, variables and the unit of analysis',
  $mat_v3_data_types_100$
A statistical dataset is not simply a rectangular table. It is a representation of a scientific system.

An **observation** is a recorded unit in the dataset. A **variable** is a characteristic recorded for that unit. A **value** is the realised measurement or category for one observation-variable pair.

The most important question is often not “What type is this column?” but:

> What is the scientific unit represented by one row?

Rows might represent patients, visits, households, schools, laboratory specimens, countries, person-days, genes or trials. The unit determines what can reasonably be treated as independent and what an estimator means.

For example, if each row is a clinic visit, 1,000 rows from 100 patients do not constitute 1,000 independent patients. A data-type classification that ignores the unit of analysis can lead directly to incorrect standard errors and estimands.

Variables also have **roles**. A numerical variable may be an outcome, exposure, confounder, mediator, identifier, offset, time variable or sampling weight. Type and role are different dimensions of meaning.

## Visual intuition

![Data Types](/academic/statistical-foundations/data-types.svg)
  $mat_v3_data_types_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'definition',
  'Categorical, quantitative, discrete and continuous variables',
  $mat_v3_data_types_200$
A **categorical** variable records membership in qualitative classes. Examples include blood group, treatment arm and region.

A **quantitative** variable represents numerical magnitude for which arithmetic operations have scientific meaning.

Quantitative variables are often described as **discrete** or **continuous**.

A discrete variable has values on a finite or countable set. Counts such as

$$
0,1,2,\ldots
$$

are discrete even when large.

A continuous variable is modelled as taking values over a continuum, although instruments record finite precision.

The distinction is about the underlying measurement model, not merely how many decimal places appear in a file.

For example, age recorded as completed years appears integer-valued but often represents an underlying continuous time duration. Conversely, a Likert item stored as `1,2,3,4,5` remains ordinal categorical data simply because it is encoded numerically.
  $mat_v3_data_types_200$,
  200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'explanation',
  'Storage type is not statistical type',
  $mat_v3_data_types_300$
Software storage classes can be misleading.

An identifier such as

```text
100023
```

may be stored as an integer, but arithmetic averaging of patient IDs has no scientific interpretation.

A factor such as treatment group may be stored as character text or integer codes.

A date may be stored internally as a number of days since an origin, but its statistical interpretation depends on whether we analyse calendar time, duration or season.

A common data-science error is to infer statistical meaning from machine representation:

- integer → assumed quantitative;
- character → assumed categorical;
- floating point → assumed continuous.

Statistical type must instead be inferred from the measurement process and scientific question.
  $mat_v3_data_types_300$,
  300,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'explanation',
  'Special data structures: binary, counts, proportions, rates and compositions',
  $mat_v3_data_types_400$
Several common variables deserve more structure than the broad label “numerical.”

A **binary** variable has two states, often coded 0/1. Its mean equals the sample proportion coded 1.

A **count** is nonnegative integer-valued and often linked to an exposure period or opportunity count.

A **proportion** lies in $[0,1]$ and may represent a binomial numerator divided by a denominator. The denominator matters: a proportion based on 2 of 4 trials has different precision from 500 of 1,000.

A **rate** has an exposure unit in its denominator, such as infections per person-year.

A **time-to-event** outcome contains both duration and event/censoring status.

A **composition** consists of parts constrained to sum to a constant, often 1 or 100%. Standard Euclidean analyses can become misleading because components are mathematically dependent.

Recognising these structures leads naturally to binomial, Poisson, survival and compositional methods later in the curriculum.
  $mat_v3_data_types_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'worked_example',
  'Worked classification: one clinical dataset, many variable structures',
  $mat_v3_data_types_500$
Suppose a cohort dataset contains:

| Variable | Example | Structure |
|---|---|---|
| patient_id | 10482 | identifier |
| sex_at_birth | female | categorical |
| disease_stage | III | ordinal categorical |
| age_years | 63.4 | quantitative continuous |
| admissions | 2 | count |
| smoker | 1 | binary |
| positive_tests | 3 | binomial numerator |
| tests_total | 5 | binomial denominator |
| follow_up_days | 820 | duration |
| died | 0 | event indicator |
| clinic | Bristol | clustering variable |

Several mistakes are now visible.

Averaging `patient_id` is meaningless.

Treating disease stage as a continuous covariate assumes equally spaced effects unless a model explicitly justifies that coding.

Analysing `positive_tests/tests_total` as an ordinary continuous response ignores varying denominators.

Using only `follow_up_days` without `died` loses censoring information.

Ignoring `clinic` may understate uncertainty if outcomes cluster within clinics.

Correct analysis begins before model fitting, with structural interpretation of every variable.
  $mat_v3_data_types_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'counterexample',
  'Why continuous-looking numbers can be categorical',
  $mat_v3_data_types_600$
Consider postcode sector codes:

$$
1,\ 2,\ 3,\ 4.
$$

The numeric coding does not imply that sector 4 is “twice” sector 2.

Now consider a five-point response:

1 = strongly disagree, ..., 5 = strongly agree.

The order is meaningful, but the difference between 1 and 2 need not equal the difference between 4 and 5.

If an analyst fits a linear model using the numbers directly, they impose a particular spacing assumption.

That may be an acceptable approximation for a multi-item validated scale, but it is not automatically justified for one ordinal item.

The error comes from confusing **coding** with **measurement geometry**.
  $mat_v3_data_types_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'research_connection',
  'Data types as constraints on likelihoods and estimands',
  $mat_v3_data_types_700$
In modern statistics, variable structure constrains the probability model.

A binary outcome naturally suggests a Bernoulli likelihood.

A count can motivate Poisson or negative-binomial models.

A bounded proportion with known denominator can motivate binomial likelihood.

A positive skewed quantity may motivate gamma or log-normal models.

A censored event time requires survival likelihood contributions.

But distribution choice is not determined by type alone. Two count datasets can require very different models because of exposure, overdispersion, zero inflation or dependence.

The deeper principle is:

> variable structure restricts plausible models; the scientific data-generating process selects among them.

This distinction becomes crucial in generalized linear models, hierarchical models and causal inference.
  $mat_v3_data_types_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'computational_example',
  'R and Python audit of variable structure',
  $mat_v3_data_types_800$
## R

```r
str(dat)
summary(dat)

sapply(dat, class)
sapply(dat, function(x) length(unique(x)))

# Example checks
stopifnot(all(dat$admissions >= 0, na.rm=TRUE))
stopifnot(all(dat$smoker %in% c(0,1,NA)))
```

## Python

```python
dat.dtypes
dat.nunique(dropna=False)
dat.describe(include="all")

assert dat["admissions"].dropna().ge(0).all()
assert set(dat["smoker"].dropna().unique()) <= {0,1}
```

These commands inspect storage and empirical values. They do **not** determine scientific type automatically.

A reproducible data dictionary should additionally record:

- scientific definition;
- unit;
- allowed values;
- missing codes;
- role;
- denominator/exposure if relevant;
- repeated-measure or clustering structure.
  $mat_v3_data_types_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mastery problems with solutions',
  $mat_v3_data_types_900$
### Problem 1

A variable records tumour stage as 1, 2, 3, 4. Is it quantitative discrete?

**Solution:** The storage is numeric, but the measurement is ordinal categorical unless a scientific model justifies numerical spacing.

### Problem 2

A dataset records number of infections during follow-up. Two participants have follow-up of 1 month and 24 months. Why is the raw count alone incomplete?

**Solution:** Event opportunity differs. An incidence-rate model should account for exposure time, often with an offset.

### Problem 3

A variable records `0.25` for 1 positive test out of 4 and `0.25` for 250 positives out of 1,000. Are the observations statistically equivalent?

**Solution:** No. Same proportion, very different denominator and precision.

### Problem 4

Why is “continuous” not the same as “normally distributed”?

**Solution:** Continuity concerns support/measurement scale. Normality is one particular probability distribution over a continuum.

### Problem 5

Give one example in which the same physical quantity could play different variable roles.

**Solution:** Age can be the exposure of interest, a confounder, a stratification variable or the analysis time scale in survival analysis.
  $mat_v3_data_types_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'summary',
  'Deep chapter synthesis: data type is a scientific modelling decision',
  $mat_v3_data_types_1000$
The earliest statistical decision is not which test to run. It is deciding what each recorded value actually represents.

A robust workflow separates five ideas:

1. **unit of analysis** — what one observation represents;
2. **measurement structure** — categorical, ordinal, quantitative, count, proportion, duration and so on;
3. **software representation** — integer, floating point, string, date;
4. **analytical role** — outcome, exposure, confounder, identifier, cluster, weight;
5. **sampling dependence** — whether rows are independent, repeated or nested.

Many downstream errors arise because these layers are collapsed.

Treating IDs as numbers creates meaningless summaries. Treating repeated visits as independent subjects understates uncertainty. Treating proportions with different denominators as equally precise discards information. Treating survival duration without event status destroys the censoring structure.

The concept of “data type” therefore extends far beyond a beginner taxonomy. It is the first interface between scientific measurement and probability modelling.
  $mat_v3_data_types_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_data_types_1100$
A serious treatment of data types begins by separating the physical world, the measurement process and the statistical representation.

A patient's true blood pressure is not the same object as the value stored in a spreadsheet. The physical quantity is continuous in principle, the device records it with finite precision, the database stores it as a number, and the analyst assigns it a role in a model. Each layer can introduce assumptions.

## 1. Unit of analysis comes first

Before classifying variables, define what one observational unit represents.

Examples:

- one patient;
- one hospital admission;
- one blood sample;
- one gene;
- one school;
- one person-year;
- one country-year.

This matters because independence, clustering and weighting are properties of the observational structure.

If a longitudinal dataset contains ten visits per patient, the row count is not the patient count. Treating rows as independent changes the effective sample size and standard errors.

The unit of analysis can also differ from the unit of inference. A study may analyse repeated measurements but target an effect among people, not among visits.

## 2. Variable structure is not a single binary classification

A variable can be described along several dimensions.

### Categorical versus quantitative

Categorical values identify classes.

Quantitative values encode magnitude.

But this distinction can depend on purpose. A postcode is stored as a number or string but remains categorical. A disease-stage variable has numerical labels but usually represents ordered categories rather than a measured distance.

### Discrete versus continuous

A count has countable support.

A continuous variable is idealised as taking values on an interval.

Measurement precision can disguise this distinction. Height measured to the nearest centimetre appears discrete in the file but models an underlying continuous characteristic.

### Boundedness

Some variables have natural bounds:

$$
0\le p\le1
$$

for proportions.

Others are nonnegative but unbounded, such as waiting time or cost.

Ignoring support can produce impossible model predictions.

### Exposure structure

Counts are often meaningful only relative to opportunity.

Five infections in one person-year is different from five infections in ten person-years.

The model may therefore require an exposure offset.

### Denominator structure

A proportion should often retain its numerator and denominator.

Observed proportions

$$
1/4
$$

and

$$
250/1000
$$

have the same value but very different sampling precision.

### Censoring structure

A survival outcome requires at least:

- follow-up time;
- event indicator;
- possibly entry time and competing-event information.

A single “time” column is insufficient to reconstruct censoring.

## 3. Identifiers deserve special treatment

Identifiers are neither ordinary categorical variables nor quantitative measurements.

They exist to link records.

Including a numeric ID in a predictive model can introduce meaningless pattern learning, especially if IDs encode time, geography or source system.

Identifiers should usually be excluded from statistical summaries except for integrity checks.

## 4. Variable roles are separate from types

The same quantitative variable can act as:

- exposure;
- outcome;
- confounder;
- mediator;
- effect modifier;
- stratification factor;
- offset;
- time scale.

Type tells us what operations are possible.

Role tells us what scientific meaning the model assigns.

A causal analysis can be invalid even when every variable has been correctly typed if their roles are misunderstood.

## 5. Missingness is not a data type

Missing values should not be treated as an additional ordinary category unless that is scientifically intended.

A code such as `999` or `-1` may represent missingness but will contaminate means and regressions if interpreted numerically.

The data dictionary must distinguish:

- structurally missing;
- not applicable;
- refused;
- unknown;
- below detection limit;
- not measured.

These mechanisms can imply different statistical treatments.

## 6. Dates and times are structured objects

Dates are commonly stored as strings or integer timestamps.

Their useful representation depends on the scientific question.

Examples:

- age at event;
- calendar period;
- day of week;
- time since exposure;
- season;
- time to failure.

Converting a date mechanically to a number does not define the relevant time scale.

## 7. Compositional data

If components satisfy

$$
X_1+\cdots+X_D=1,
$$

they are constrained.

An increase in one component necessarily forces decreases elsewhere.

Ordinary correlation on raw percentages can therefore create artefacts.

Log-ratio methods analyse relative information such as

$$
\log(X_i/X_j).
$$

This is an example where recognising the data structure changes the geometry of the analysis.

## 8. Statistical modelling follows structure

There is no one-to-one rule from type to model, but structure narrows the plausible choices.

Binary outcomes suggest Bernoulli likelihoods.

Counts suggest Poisson-like mechanisms.

Positive continuous outcomes may suggest gamma or log-normal models.

Ordered categories motivate ordinal regression.

Censored durations require survival methods.

But distribution choice must still consider dependence, overdispersion, zero generation, nonlinearity and scientific mechanism.

## 9. Data dictionaries are statistical infrastructure

A high-quality data dictionary should record:

- variable name;
- scientific definition;
- unit;
- valid range;
- coding;
- missing-value codes;
- source;
- transformation history;
- measurement timing;
- role;
- denominator/exposure;
- repeated-measure structure.

This is not administrative documentation. It is part of the statistical model specification.

## 10. Final principle

The best analysts do not ask only:

> What type is this column?

They ask:

> What scientific object does this column encode, what measurement process generated it, what constraints does it obey, and what assumptions are required before I use it in a statistical model?

That question is the true foundation of data analysis.
  $mat_v3_data_types_1100$,
  1100,
  'draft',
  'masters',
  5,
  5,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'data-types' or c2.name = 'Data Types' order by case when c2.slug = 'data-types' then 0 else 1 end limit 1),
  'derivation',
  'How variable support constrains admissible probability models',
  $mat_v3_data_types_1200$
Let $Y$ denote an outcome.

A statistical model assigns a probability distribution whose support must contain every scientifically possible value of $Y$.

If $Y$ is binary,

$$
Y\in\{0,1\},
$$

then a Bernoulli model assigns

$$
P(Y=1)=p,
\qquad
P(Y=0)=1-p.
$$

Its conditional mean is

$$
E(Y\mid X)=P(Y=1\mid X),
$$

so modelling the mean of a binary outcome is equivalent to modelling a probability.

A linear mean model

$$
E(Y\mid X)=X^\top\beta
$$

can produce values below 0 or above 1.

A logistic model instead maps the real-valued linear predictor through

$$
p(X)
=
\frac{
e^{X^\top\beta}
}{
1+e^{X^\top\beta}
},
$$

which respects the binary probability support.

Now consider a count outcome

$$
Y\in\{0,1,2,\ldots\}.
$$

A Gaussian model assigns positive probability density over negative values, whereas a Poisson model has support exactly on nonnegative integers.

For a proportion with numerator $K$ and denominator $n$,

$$
K\sim Binomial(n,p)
$$

retains the denominator and therefore the sampling variance

$$
Var(K/n)
=
\frac{
p(1-p)
}{
n
}.
$$

Treating $K/n$ as an ordinary continuous response discards that denominator information.

These examples derive an important modelling rule:

> the support and generating structure of a variable constrain which likelihoods can represent it coherently.

Variable type does not uniquely determine a model, but it rules out models whose implied support or information structure contradicts the measurement process.
  $mat_v3_data_types_1200$,
  1200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Levels of Measurement · levels-of-measurement
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'definition',
  'Nominal, ordinal, interval and ratio scales',
  $mat_v3_levels_of_measurement_100$
Measurement theory asks which numerical operations preserve scientific meaning.

**Nominal:** categories have identity but no intrinsic order. Examples: blood group, country.

**Ordinal:** categories have order, but distances between adjacent levels are not assumed equal. Examples: disease severity categories, single Likert items.

**Interval:** differences are meaningful but zero is arbitrary. Temperature in Celsius is the classical example.

**Ratio:** differences and ratios are meaningful because zero represents absence of the measured quantity. Examples can include mass, duration and absolute temperature.

This hierarchy concerns permissible interpretations of transformations and comparisons. It is not a rule that every real-world variable fits perfectly into one box.

## Visual intuition

![Levels of Measurement](/academic/statistical-foundations/levels-of-measurement.svg)
  $mat_v3_levels_of_measurement_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'derivation',
  'Permissible transformations and invariance',
  $mat_v3_levels_of_measurement_200$
A measurement statement should remain meaningful under transformations that preserve the scale.

For a nominal scale, any one-to-one relabelling preserves information.

For an ordinal scale, any strictly increasing transformation preserves order.

For an interval scale, admissible transformations are affine:

$$
y=a+bx,\qquad b>0.
$$

Differences transform by

$$
y_2-y_1=b(x_2-x_1),
$$

so equality of differences is preserved, but ratios generally are not.

For a ratio scale, admissible transformations are positive rescalings:

$$
y=bx,\qquad b>0.
$$

Then

$$
\frac{y_2}{y_1}
=
\frac{x_2}{x_1},
$$

so ratios remain invariant.

This invariance perspective is more rigorous than memorising examples.
  $mat_v3_levels_of_measurement_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'worked_example',
  'Celsius, Kelvin and why ratio statements can fail',
  $mat_v3_levels_of_measurement_300$
Suppose one day is 10°C and another is 20°C.

The statement

> 20°C is twice as hot as 10°C

is not invariant under a change of origin.

Convert to Kelvin:

$$
10^\circ C = 283.15K,
$$

$$
20^\circ C = 293.15K.
$$

The ratio is now approximately

$$
293.15/283.15\approx1.035,
$$

not 2.

Differences, however, behave correctly:

$$
20-10=10^\circ C,
$$

and

$$
293.15-283.15=10K.
$$

This is why Celsius is an interval scale for many measurement-theory purposes, whereas Kelvin has a physically meaningful absolute zero.
  $mat_v3_levels_of_measurement_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'explanation',
  'Ordinal data: when are means useful?',
  $mat_v3_levels_of_measurement_400$
A common rule says “never calculate a mean for ordinal data.” That is too simplistic.

For a single ordinal item, equal spacing between categories is not guaranteed. Median, category frequencies or ordinal models may be more faithful.

For a multi-item psychometric score created by summing many ordered items, approximate interval behaviour may be empirically defensible if the scale has been validated.

The correct question is therefore not:

> Is the variable labelled ordinal?

but:

> What numerical structure is supported by the measurement instrument and intended interpretation?

Using means for ordinal scores can be reasonable as an approximation; claiming the category distances are objectively equal without justification is not.
  $mat_v3_levels_of_measurement_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'counterexample',
  'A ratio-looking variable with an arbitrary zero',
  $mat_v3_levels_of_measurement_500$
Calendar year is numerical and differences are meaningful:

$$
2020-2010=10.
$$

But the ratio

$$
2020/1010=2
$$

has no meaningful interpretation that 2020 is “twice” 1010.

The zero point of the calendar is conventional.

This illustrates why simply having positive numeric values does not make a variable ratio-scale.
  $mat_v3_levels_of_measurement_500$,
  500,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'research_connection',
  'Measurement invariance, latent constructs and psychometrics',
  $mat_v3_levels_of_measurement_600$
Many scientific variables are not observed directly.

Depression severity, socioeconomic status and cognitive ability are latent constructs measured through instruments.

A scale can have numerical scores while still requiring evidence of **measurement invariance** across groups.

If an item behaves differently by language, sex or culture at the same latent trait level, comparisons of total scores may be biased.

Item-response theory and confirmatory factor analysis formalise these ideas.

Thus the nominal/ordinal/interval/ratio framework is only the beginning of measurement science. Valid inference also requires construct validity, reliability and comparability across populations.
  $mat_v3_levels_of_measurement_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'application',
  'Scale choice and statistical modelling',
  $mat_v3_levels_of_measurement_700$
Measurement scale influences sensible models.

Nominal outcomes with more than two categories can motivate multinomial models.

Ordered categories can motivate proportional-odds or other ordinal regression.

Interval/ratio continuous outcomes may use linear models if other assumptions are appropriate.

But the scale alone never determines the model. Distribution shape, dependence, censoring, exposure and scientific estimand still matter.

A ratio-scale variable can be strongly skewed; an interval-scale variable can be bounded; an ordinal variable can have many categories and behave approximately continuously.

Measurement scale restricts interpretation, not all of probability theory.
  $mat_v3_levels_of_measurement_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python coding that preserves measurement meaning',
  $mat_v3_levels_of_measurement_800$
## R

```r
dat$stage <- ordered(
  dat$stage,
  levels=c("I","II","III","IV")
)

table(dat$stage)
```

## Python

```python
import pandas as pd

stage_type = pd.CategoricalDtype(
    categories=["I","II","III","IV"],
    ordered=True
)

dat["stage"] = dat["stage"].astype(stage_type)
```

Encoding an ordinal variable as an ordered factor preserves information that plain integers do not communicate.

A data dictionary should document both the labels and the meaning of order.
  $mat_v3_levels_of_measurement_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mastery problems with solutions',
  $mat_v3_levels_of_measurement_900$
### Problem 1

Why is a postcode nominal even if stored numerically?

**Solution:** Numeric labels identify categories; arithmetic difference or ratio has no geographic meaning.

### Problem 2

What transformations preserve an interval scale?

**Solution:** Positive affine transformations $y=a+bx$.

### Problem 3

Why are ratios not meaningful in Celsius?

**Solution:** The zero point is arbitrary; ratios change when the origin changes.

### Problem 4

Can a validated 40-item clinical score be analysed with means even if component items are ordinal?

**Solution:** Potentially yes, if the resulting score has evidence supporting approximate interval interpretation. The label “ordinal items” does not settle the measurement behaviour of the composite.

### Problem 5

Name one issue not solved by identifying the scale level.

**Solution:** Reliability, measurement error, construct validity, differential item functioning, distributional shape or confounding.
  $mat_v3_levels_of_measurement_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'summary',
  'Deep chapter synthesis: measurement determines which numerical claims survive recoding',
  $mat_v3_levels_of_measurement_1000$
Measurement scale is fundamentally an invariance question.

A scientifically meaningful claim should survive every transformation that leaves the measurement scale unchanged.

This insight explains why nominal labels support equality/inequality but not ordering, ordinal scales support order but not guaranteed equal spacing, interval scales support differences, and ratio scales support ratios.

The framework protects against seductive but meaningless arithmetic.

However, applied statistics requires a second layer: measurement quality. A variable can be ratio-scale yet measured unreliably. A questionnaire can yield a numeric total yet fail measurement invariance across groups. A category coding can preserve order while collapsing clinically important distinctions.

Good statistical practice therefore asks both:

> What operations are meaningful on this scale?

and

> Does the instrument measure the intended construct reliably and comparably?

The first question is classical measurement theory; the second connects directly to modern psychometrics, measurement error and study validity.
  $mat_v3_levels_of_measurement_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'levels-of-measurement' or c2.name = 'Levels of Measurement' order by case when c2.slug = 'levels-of-measurement' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_levels_of_measurement_1100$
The classical nominal–ordinal–interval–ratio hierarchy is useful when treated as a theory of meaningful transformations rather than a rigid taxonomy.

The central question is:

> Which statements about a measurement remain true if we change its admissible representation?

This invariance perspective gives the hierarchy its mathematical content.

## 1. Nominal scales

Nominal values distinguish identity only.

Any one-to-one relabelling preserves information.

If blood groups are labelled

$$
A,B,AB,O,
$$

we could replace them with

$$
1,2,3,4
$$

without changing category membership.

But arithmetic on those labels has no intrinsic meaning.

The mean of codes is therefore an artefact of coding.

Appropriate summaries include frequencies, proportions and category-specific risks.

## 2. Ordinal scales

Ordinal scales preserve ordering.

If

$$
A<B<C,
$$

a strictly increasing transformation preserves that order.

However, distances are not fixed.

A one-category difference between mild and moderate disease need not represent the same latent change as moderate to severe.

Ordinal variables support:

- ranks;
- medians;
- cumulative probabilities;
- ordinal regression.

Means can sometimes be useful approximations, but they require stronger assumptions than order alone.

## 3. Interval scales

For an interval scale, differences are meaningful.

Admissible transformations are

$$
Y=a+bX,\qquad b>0.
$$

Equal differences remain equal because

$$
Y_2-Y_1
=
b(X_2-X_1).
$$

But ratios are not invariant under shifts.

Celsius temperature is the classic illustration.

A 10°C change has the same magnitude whether it is from 0 to 10 or 20 to 30, but 20°C is not “twice” 10°C in a physically invariant sense.

## 4. Ratio scales

Ratio scales have a meaningful zero.

Admissible transformations are

$$
Y=bX,\qquad b>0.
$$

Ratios are preserved:

$$
Y_2/Y_1=X_2/X_1.
$$

Mass, duration and absolute temperature are examples under appropriate measurement interpretation.

But ratio-scale status does not imply normality, linear relationships or homoskedasticity.

## 5. Why the hierarchy is not enough

Real scientific variables often challenge the textbook boxes.

A pain score from 0–10 has an ordered numeric scale but unclear equal spacing.

A psychometric total score may combine many ordinal items and behave approximately continuously.

Income has a meaningful zero but extreme skew.

Time since diagnosis is ratio-scale but may require censoring-aware analysis.

Thus scale level informs interpretation but does not determine the full statistical method.

## 6. Measurement error is different from scale type

A variable can be ratio-scale and still measured poorly.

Suppose true exposure is $X$ but observed value is

$$
W=X+U.
$$

The scale type remains quantitative, yet measurement error can attenuate regression slopes.

Measurement theory therefore has at least two questions:

1. what numerical operations are meaningful?
2. how accurately does the observed instrument capture the target construct?

## 7. Construct validity

Many variables are operationalisations of latent concepts.

“Socioeconomic status” can be represented by income, education, occupation or an index.

The scale properties of the recorded variable do not guarantee it measures the intended construct.

Construct validity asks whether the measurement corresponds to the scientific concept.

## 8. Measurement invariance

Suppose a questionnaire is used in two language groups.

If individuals with the same latent depression severity respond differently to an item because of translation or cultural interpretation, the scale may not be invariant across groups.

Comparing total scores can then be biased.

Modern psychometrics tests such invariance through latent-variable models.

## 9. Model implications

Nominal outcomes can motivate multinomial models.

Ordinal outcomes can motivate cumulative-link models.

Continuous interval or ratio outcomes may use linear models if conditional mean/variance assumptions are appropriate.

But model choice also depends on:

- outcome distribution;
- dependence;
- censoring;
- clustering;
- target estimand.

## 10. Reporting discipline

A report should avoid overclaiming measurement meaning.

For example, rather than saying:

> Group A had twice the depression of Group B

because mean score was 20 versus 10, say:

> Mean score was 10 points higher on the specified instrument.

The latter statement stays within the scale actually measured.

## 11. Final principle

Measurement scale is not a bureaucratic label.

It defines which numerical statements are invariant to legitimate recoding.

The stronger the scientific claim—difference, ratio, linear trend—the stronger the measurement structure required to support it.
  $mat_v3_levels_of_measurement_1100$,
  1100,
  'draft',
  'masters',
  5,
  4,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Population and Sample · population-and-sample
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'definition',
  'Target population, source population, sampling frame and sample',
  $mat_v3_population_and_sample_100$
The phrase “population and sample” hides several layers.

The **target population** is the set of units to which the scientific conclusion is intended to apply.

The **source population** is the population from which eligible study units could actually arise.

The **sampling frame** is the operational list or mechanism through which units can be selected.

The **sample** is the realised set of observed units.

These can differ dramatically.

A trial conducted in specialist hospitals may enrol from a source population that is healthier, younger or more engaged than the target population of all patients with the disease.

Sampling validity therefore depends on the path from target population to observed sample.

## Visual intuition

![Population and Sample](/academic/statistical-foundations/population-and-sample.svg)
  $mat_v3_population_and_sample_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'explanation',
  'Probability samples and inclusion probabilities',
  $mat_v3_population_and_sample_200$
In probability sampling, units have known or design-governed inclusion probabilities.

For simple random sampling without replacement from $N$ units, every sample of size $n$ has equal probability.

For unequal-probability designs, unit $i$ may have inclusion probability

$$
\pi_i=P(i\text{ is sampled}).
$$

A design weight is often

$$
w_i=1/\pi_i.
$$

These weights allow sample observations to represent different numbers of population units.

Convenience samples usually do not have known inclusion probabilities. Their precision can be high while population generalisability remains poor.
  $mat_v3_population_and_sample_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'derivation',
  'Finite-population mean estimation under simple random sampling',
  $mat_v3_population_and_sample_300$
Let a finite population contain values

$$
Y_1,\ldots,Y_N.
$$

The finite-population mean is

$$
\bar Y_N=\frac1N\sum_{i=1}^NY_i.
$$

Under simple random sampling without replacement, the sample mean

$$
\bar y=\frac1n\sum_{i\in s}Y_i
$$

is unbiased for $\bar Y_N$.

Its variance is

$$
\operatorname{Var}(\bar y)
=
\left(1-\frac nN\right)
\frac{S_N^2}{n},
$$

under a common finite-population variance convention.

The factor

$$
1-\frac nN
$$

is the finite-population correction.

This result arises from the sampling design, not from assuming the population values were generated by a normal distribution.
  $mat_v3_population_and_sample_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'counterexample',
  'A huge sample can be precisely wrong',
  $mat_v3_population_and_sample_400$
Suppose an online poll receives 200,000 voluntary responses.

The sample proportion may have an extremely small naive binomial standard error.

But if participation is much more likely among politically engaged individuals, the sampling mechanism can systematically distort the estimate.

Increasing the number of self-selected respondents reduces random noise around the **selected-sample** quantity. It does not necessarily reduce selection bias for the target population.

This is the key distinction:

$$
\text{precision}\ne\text{representativeness}.
$$
  $mat_v3_population_and_sample_400$,
  400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'worked_example',
  'Defining the target population for a health study',
  $mat_v3_population_and_sample_500$
Question:

> What is the 5-year risk of cardiovascular disease among adults with newly diagnosed type 2 diabetes in the UK?

A defensible population specification might include:

- adults aged 18+;
- newly diagnosed type 2 diabetes during a defined calendar period;
- resident in the UK at diagnosis;
- free of prior cardiovascular disease if incident risk is the estimand.

If data come from one hospital trust, the realised sample is not automatically the UK target population.

Generalisation requires arguing that the conditional outcome process can be transported from the sampled clinical population to the target population, possibly using standardisation or weighting.
  $mat_v3_population_and_sample_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'research_connection',
  'Design-based versus model-based inference',
  $mat_v3_population_and_sample_600$
Survey sampling often treats finite population values as fixed and randomness as arising from sample selection.

This is **design-based inference**.

Classical regression often imagines observations as draws from a probability model or superpopulation.

This is **model-based inference**.

Modern analyses can combine both perspectives.

For example, survey-weighted regression can account for design probabilities while modelling outcome relationships.

Neither framework is inherently superior. The relevant randomness depends on the scientific design and target.

Understanding the distinction prevents the common mistake of applying iid model-based formulas to complex survey samples while ignoring strata, clusters and weights.
  $mat_v3_population_and_sample_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'application',
  'External validity and transportability',
  $mat_v3_population_and_sample_700$
External validity asks whether an effect or descriptive quantity applies beyond the observed sample.

For treatment effects, transportability can require assumptions such as conditional exchangeability across sampling/participation status.

If $S=1$ indicates study participation, one may require that after conditioning on covariates $X$,

$$
Y^a\perp S\mid X
$$

for the target causal outcome $Y^a$.

This motivates inverse odds of sampling weights or standardisation.

The practical message is that “representative sample” is not a magical binary property. Generalisability is estimand-specific and can sometimes be improved analytically when the sampling mechanism and target covariates are measured.
  $mat_v3_population_and_sample_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python: sampling frames, weights and diagnostics',
  $mat_v3_population_and_sample_800$
A useful workflow checks whether the sample composition differs from a known target.

## R

```r
prop.table(table(sample$age_group))
prop.table(table(target$age_group))
```

## Python

```python
sample["age_group"].value_counts(normalize=True)
target["age_group"].value_counts(normalize=True)
```

If sampling weights are available, weighted summaries should use those weights rather than treating each sampled unit as representing one target unit.

Diagnostics should compare important baseline distributions before and after weighting.
  $mat_v3_population_and_sample_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mastery problems with solutions',
  $mat_v3_population_and_sample_900$
### Problem 1

Differentiate target population and sampling frame.

**Solution:** Target population is the scientific population of inference; sampling frame is the operational set/mechanism from which units can actually be selected.

### Problem 2

Can a convenience sample estimate a within-sample regression precisely?

**Solution:** Yes. Internal precision and external representativeness are separate.

### Problem 3

Why does sampling 80% of a finite population give smaller uncertainty than iid sampling with replacement?

**Solution:** Without-replacement observations are negatively dependent; the finite-population correction reduces variance.

### Problem 4

What is a design weight?

**Solution:** Typically the inverse of a unit's inclusion probability.

### Problem 5

Why is “the sample is large” not a defence against selection bias?

**Solution:** Larger $n$ reduces random sampling error under the observed selection process, not systematic differences between participants and the target.
  $mat_v3_population_and_sample_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'summary',
  'Deep chapter synthesis: sampling defines what population claims are justified',
  $mat_v3_population_and_sample_1000$
A sample is not merely a smaller population.

It is the output of a selection mechanism.

To interpret any estimate, specify the chain:

$$
\text{target population}
\rightarrow
\text{source population}
\rightarrow
\text{sampling frame}
\rightarrow
\text{eligible units}
\rightarrow
\text{participants}
\rightarrow
\text{analysed sample}.
$$

At each transition, units can be excluded, fail to participate, be lost, or have missing data.

Random sampling protects against some selection mechanisms by design. Convenience sampling does not.

Large sample size improves precision conditional on the sample mechanism but cannot by itself restore representativeness.

The concept therefore connects introductory sampling terminology directly to survey theory, external validity, inverse-probability weighting and transportability.
  $mat_v3_population_and_sample_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'population-and-sample' or c2.name = 'Population and Sample' order by case when c2.slug = 'population-and-sample' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_population_and_sample_1100$
Every inferential statement has an implicit population.

Making that population explicit is one of the most important acts in statistics.

## 1. Target population

The target population is the set of units for which the final scientific statement is intended.

A target population should be defined with enough precision to determine eligibility in principle.

For example:

> adults aged 18–75 living in the UK with newly diagnosed type 2 diabetes during 2026 and no previous cardiovascular disease.

This is far more informative than “patients with diabetes.”

## 2. Source population

The source population is the population from which observed participants can realistically arise.

A specialist tertiary hospital may draw from a very different case mix than the national target.

The source population therefore mediates external validity.

## 3. Sampling frame

The frame is the operational mechanism used to identify/select units.

Examples:

- electoral register;
- GP patient list;
- school registry;
- electronic health-record system.

Coverage error occurs when the frame misses parts of the target population or includes ineligible units.

## 4. Probability sampling

In probability sampling, inclusion is governed by known design probabilities.

Under simple random sampling, every unit has equal chance.

Under stratified sampling, selection occurs separately within strata.

Cluster sampling selects groups and then units within groups.

Unequal probability designs deliberately oversample some units.

These choices change the estimator and variance.

## 5. Design weights

If unit $i$ has inclusion probability $\pi_i$, a basic weight is

$$
w_i=1/\pi_i.
$$

Weighted estimators reconstruct population totals or means.

But weights can increase variance if highly variable, creating a bias–variance or representativeness–precision trade-off.

## 6. Nonprobability sampling

Convenience, volunteer and platform samples have unknown inclusion probabilities.

This does not make them useless.

They can support internal comparisons under assumptions.

But estimating population prevalence from them requires stronger modelling or calibration assumptions.

## 7. Precision versus generalisability

Suppose a biased online platform collects one million responses.

Sampling variance can be tiny.

Yet if participation probability depends strongly on the outcome, the population estimate can remain badly biased.

Therefore

$$
\text{large }n
$$

does not imply external validity.

## 8. Selection after sampling

Even a good initial sample can become selective through:

- nonresponse;
- attrition;
- missing measurements;
- exclusions;
- complete-case analysis.

The final analysed sample may differ materially from the originally sampled population.

A flow diagram is therefore a statistical object.

## 9. Finite-population versus superpopulation views

In design-based sampling, the finite population values are treated as fixed and randomness comes from which units are sampled.

In model-based inference, observed units are often imagined as draws from a larger stochastic population.

Both perspectives can be valid.

What matters is aligning the source of randomness with the inferential claim.

## 10. External validity of causal effects

Even a perfectly randomised trial may have limited external validity if participants differ from the target population in treatment-effect modifiers.

Transportability methods can standardise trial-specific conditional effects to a target covariate distribution.

This requires assumptions beyond randomisation.

## 11. Sampling and missing data share a structure

Participation can be represented by indicator

$$
S.
$$

If target inference requires

$$
Y\perp S\mid X,
$$

then weighting by participation odds or standardising over $X$ can recover target quantities under positivity and correct models.

The same mathematics appears in missing-data adjustment.

## 12. Reporting standard

Every study should communicate:

- target population;
- recruitment/source population;
- sampling mechanism;
- participation rate;
- exclusions;
- attrition;
- weighting;
- differences between sample and target.

## 13. Final principle

A statistic computed from a sample does not automatically inherit the word “population.”

Population inference must be earned by design or by explicit assumptions linking the observed sample to the target.
  $mat_v3_population_and_sample_1100$,
  1100,
  'draft',
  'masters',
  5,
  4,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Parameter and Statistic · parameter-and-statistic
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'definition',
  'Parameter, estimand, estimator, statistic and estimate',
  $mat_v3_parameter_and_statistic_100$
A **statistic** is any function of observed data that does not depend on unknown parameters.

An **estimator** is a statistic deliberately used to estimate a target quantity.

An **estimate** is the numerical value taken by that estimator in one realised dataset.

A **parameter** is a quantity indexing a population distribution or finite population.

An **estimand** is the precisely defined target of inference.

The distinction matters because one parameter can have multiple estimators and one statistic can target different quantities under different assumptions.

## Visual intuition

![Parameter and Statistic](/academic/statistical-foundations/parameter-and-statistic.svg)
  $mat_v3_parameter_and_statistic_100$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'worked_example',
  'One mean, four different objects',
  $mat_v3_parameter_and_statistic_200$
Suppose a population has mean

$$
\mu=70.
$$

Before data collection, the sample mean

$$
\bar X
$$

is a random variable.

After observing

$$
68,\ 72,\ 74,\ 69,\ 67,
$$

the realised estimate is

$$
\bar x=70.
$$

Here:

- parameter: $\mu$;
- estimator/statistic: $\bar X$;
- estimate: $70$.

The equality of estimate and parameter in this one sample is accidental. Repeated samples would produce different $\bar X$ values.
  $mat_v3_parameter_and_statistic_200$,
  200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'explanation',
  'Estimands come before estimators',
  $mat_v3_parameter_and_statistic_300$
Consider a treatment study.

Possible targets include:

- intention-to-treat mean difference;
- per-protocol effect;
- risk ratio at 12 months;
- odds ratio;
- hazard ratio;
- RMST difference;
- average treatment effect in the treated.

These are different estimands.

No amount of mathematical precision in estimating the wrong estimand answers the intended scientific question.

A rigorous workflow therefore writes the target quantity before selecting a model.
  $mat_v3_parameter_and_statistic_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'derivation',
  'Frequentist randomness and repeated sampling',
  $mat_v3_parameter_and_statistic_400$
Suppose

$$
X_1,\ldots,X_n
$$

are random observations from a model indexed by fixed parameter $\theta$.

An estimator is

$$
\hat\theta=T(X_1,\ldots,X_n).
$$

Because the data are random before observation,

$$
\hat\theta
$$

has a sampling distribution.

Its bias is

$$
E_\theta(\hat\theta)-\theta,
$$

and variance is

$$
E_\theta[
(\hat\theta-E_\theta\hat\theta)^2
].
$$

The parameter does not fluctuate across repeated samples in the frequentist framework; the estimator does.

This conceptual distinction is what makes standard errors meaningful.
  $mat_v3_parameter_and_statistic_400$,
  400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'counterexample',
  'The same statistic can answer the wrong question',
  $mat_v3_parameter_and_statistic_500$
Suppose a clinical trial has substantial treatment crossover.

The difference in observed outcomes by treatment actually received is a statistic.

But it does not automatically estimate the causal effect of treatment received because treatment switching may depend on prognosis.

The intention-to-treat difference by randomized assignment estimates a different causal contrast and preserves randomization.

Thus a simple-looking statistic can be mathematically well-defined while targeting an unintended or biased estimand.
  $mat_v3_parameter_and_statistic_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'research_connection',
  'Estimands in modern causal and regulatory statistics',
  $mat_v3_parameter_and_statistic_600$
Modern clinical-trial guidance increasingly emphasises explicit estimands.

An estimand can specify:

- population;
- treatment condition;
- outcome variable;
- summary measure;
- strategy for intercurrent events.

In causal notation, an average treatment effect can be written

$$
E[Y^1-Y^0].
$$

The observed-data estimator must then be justified by assumptions linking observed outcomes to counterfactuals.

This shows how the elementary parameter/statistic distinction evolves into the modern requirement to define the scientific target before analysis.
  $mat_v3_parameter_and_statistic_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'explanation',
  'Parameter uncertainty, outcome variability and prediction uncertainty',
  $mat_v3_parameter_and_statistic_700$
Three types of variation are often confused.

**Outcome variability:** individuals differ.

**Estimator uncertainty:** a fitted parameter would change across repeated samples.

**Prediction uncertainty:** a future individual's outcome is uncertain both because the model parameters are estimated and because individuals vary around the model.

A regression coefficient can be estimated very precisely while individual predictions remain highly variable.

Similarly, a population mean can be known accurately even though the population itself is heterogeneous.

Statistical communication should identify which uncertainty is being described.
  $mat_v3_parameter_and_statistic_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'computational_example',
  'Simulation: fixed parameter, random estimator',
  $mat_v3_parameter_and_statistic_800$
## R

```r
set.seed(1)

mu <- 10
B <- 10000
n <- 20

means <- replicate(
  B,
  mean(rnorm(n,mu,3))
)

mean(means)
sd(means)
```

## Python

```python
import numpy as np

rng=np.random.default_rng(1)

mu=10
x=rng.normal(mu,3,size=(10000,20))
means=x.mean(axis=1)

means.mean()
means.std(ddof=1)
```

The parameter `mu` remains fixed at 10. The sample mean varies from sample to sample.
  $mat_v3_parameter_and_statistic_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mastery problems with solutions',
  $mat_v3_parameter_and_statistic_900$
### Problem 1

Is a p-value a parameter or statistic?

**Solution:** A statistic; it is computed from observed data under a specified null model.

### Problem 2

What is the difference between an estimator and estimate?

**Solution:** Estimator is the random rule/function before data are observed; estimate is its realised numerical value.

### Problem 3

Why is an estimand more specific than saying “the treatment effect”?

**Solution:** Treatment effects can be defined on many scales, populations, time points and intercurrent-event strategies.

### Problem 4

Can two unbiased estimators target the same parameter but have different usefulness?

**Solution:** Yes; they can differ in variance, robustness, computation and finite-sample behaviour.

### Problem 5

Why does a narrow confidence interval for a mean not imply low individual variability?

**Solution:** It quantifies uncertainty in the mean parameter, not spread of individual outcomes.
  $mat_v3_parameter_and_statistic_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'summary',
  'Deep chapter synthesis: statistical inference is a map from data to a pre-defined target',
  $mat_v3_parameter_and_statistic_1000$
The parameter/statistic distinction is the conceptual backbone of inferential statistics.

A parameter or estimand says **what** we want to know.

An estimator says **how** observed data are converted into information about that target.

A sampling distribution says **how the estimator behaves** under repeated data generation.

An estimate is the one realised output we actually observe.

This hierarchy prevents a common failure mode: fitting a model first and deciding afterward what its coefficient supposedly means.

In rigorous statistical work, the target is defined first, assumptions are stated, an estimator is justified, and uncertainty is calculated for that estimator.

The same logic extends from the sample mean to Cox regression, causal inference and high-dimensional machine learning.
  $mat_v3_parameter_and_statistic_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'parameter-and-statistic' or c2.name = 'Parameter and Statistic' order by case when c2.slug = 'parameter-and-statistic' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_parameter_and_statistic_1100$
Statistical inference is easiest to understand when four objects are never conflated:

- estimand;
- parameter;
- estimator/statistic;
- estimate.

## 1. Estimand

The estimand is the precise target question.

Examples:

$$
E(Y),
$$

$$
P(Y=1),
$$

$$
E(Y^1-Y^0),
$$

$$
S(5),
$$

$$
\beta_1
$$

in a specified regression model.

A vague phrase such as “effect of treatment” is not yet an estimand.

## 2. Parameter

A parameter is a fixed quantity characterising a population distribution or finite population.

In a normal model:

$$
\mu,\sigma^2
$$

are parameters.

In logistic regression:

$$
\beta
$$

is a parameter vector.

In finite-population survey inference, the population total itself can be a parameter.

## 3. Statistic

A statistic is any function of observed data only.

Examples:

$$
\bar X,
$$

$$
S^2,
$$

the sample median, a t statistic, a p-value.

A statistic need not be an estimator.

A goodness-of-fit statistic may be used only for model checking.

## 4. Estimator

An estimator is a statistic assigned the job of estimating a target.

Before sampling it is random because it depends on random data.

For target $\theta$, notation is often

$$
\hat\theta.
$$

## 5. Estimate

Once data are observed,

$$
\hat\theta
$$

takes a realised value.

This number is an estimate.

Confusing estimator with estimate hides repeated-sampling uncertainty.

## 6. Sampling distribution

The estimator's distribution across hypothetical repetitions gives:

- bias;
- variance;
- standard error;
- confidence procedures;
- hypothesis tests.

For the sample mean,

$$
E(\bar X)=\mu
$$

and under iid sampling

$$
\operatorname{Var}(\bar X)=\sigma^2/n.
$$

## 7. Multiple estimators for one parameter

Population variance can be estimated by:

- denominator-$n$ MLE under normality;
- denominator-$n-1$ unbiased estimator;
- robust scale estimators;
- Bayesian posterior summaries.

They target related quantities but optimise different criteria.

There is rarely a universally best estimator without specifying loss and assumptions.

## 8. Same statistic, different target

A regression coefficient may represent:

- descriptive association;
- best linear projection;
- conditional mean slope;
- causal effect under identification assumptions.

The algebraic statistic can be identical while the interpretation changes with the model and design.

## 9. Nuisance parameters

Inference about $\theta$ often involves additional parameters $\eta$.

For a normal mean with unknown variance, $\sigma^2$ is nuisance when $\mu$ is the target.

Methods such as Studentisation or profile likelihood handle nuisance parameters.

## 10. Prediction is not parameter estimation

A model can estimate a population mean precisely but predict individual outcomes poorly.

Parameter uncertainty and individual outcome noise are different.

Prediction intervals usually include both.

## 11. Bayesian perspective

In Bayesian inference, parameters are assigned probability distributions.

A posterior

$$
\pi(\theta\mid y)
$$

represents uncertainty conditional on prior and likelihood.

This differs conceptually from frequentist sampling distributions, though large-sample approximations can look similar.

## 12. Causal estimands

Potential-outcome notation makes estimands explicit.

For example:

$$
ATE=E(Y^1-Y^0).
$$

An observed regression coefficient estimates this only under additional causal assumptions.

This is why “define the estimand first” has become a central principle in modern statistics.

## 13. Final principle

A model is not an estimand.

A coefficient is not automatically an effect.

A number output by software has scientific meaning only after the target, estimator and assumptions have been linked explicitly.
  $mat_v3_parameter_and_statistic_1100$,
  1100,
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
-- Confounding · confounding
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'definition',
  'Confounding is a causal-structure problem, not just a coefficient change',
  $mat_v3_confounding_100$
A variable $C$ can confound the association between exposure $A$ and outcome $Y$ when it is a common cause, or part of a common-cause structure, that creates a noncausal pathway between $A$ and $Y$.

In a simple causal diagram,

$$
C\rightarrow A,
\qquad
C\rightarrow Y.
$$

The observed association between $A$ and $Y$ can then combine the causal effect of $A$ with differences in $C$ between exposure groups.

Confounding is therefore not defined merely by whether an adjusted regression coefficient differs from a crude one.

## Visual intuition

![Confounding](/academic/statistical-foundations/confounding.svg)
  $mat_v3_confounding_100$,
  100,
  'draft',
  'introductory_undergraduate',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'derivation',
  'Backdoor paths and exchangeability',
  $mat_v3_confounding_200$
Suppose the causal effect target is

$$
E[Y^a].
$$

A common identification condition is conditional exchangeability:

$$
Y^a\perp A\mid C.
$$

Together with consistency and positivity, this allows the g-formula:

$$
E[Y^a]
=
\sum_c
E[Y\mid A=a,C=c]P(C=c)
$$

for discrete $C$.

This formula standardises stratum-specific outcomes to a common covariate distribution.

The role of confounder adjustment is therefore to block noncausal backdoor paths so that exposed and unexposed individuals are comparable conditional on $C$.
  $mat_v3_confounding_200$,
  200,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'worked_example',
  'Simpson''s paradox from unequal age composition',
  $mat_v3_confounding_300$
Suppose treatment success is:

### Younger patients

- Treatment A: 90/100 = 90%
- Treatment B: 19/20 = 95%

### Older patients

- Treatment A: 18/20 = 90%
- Treatment B: 80/100 = 80%

Within younger patients, B performs better.

Within older patients, A performs better.

But crude rates are:

- A: 108/120 = 90%
- B: 99/120 = 82.5%

The crude association is dominated by different age composition.

The lesson is not that stratification always solves everything; it is that marginal associations can mix within-stratum effects with differences in covariate distribution.
  $mat_v3_confounding_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'counterexample',
  'Why adjusting for every available variable can create bias',
  $mat_v3_confounding_400$
Suppose

$$
A\rightarrow M\rightarrow Y
$$

where $M$ is a mediator.

Adjusting for $M$ changes the estimand from total effect toward a direct-effect-type quantity.

Now suppose

$$
A\rightarrow C\leftarrow U\rightarrow Y.
$$

Here $C$ is a collider.

Conditioning on $C$ can open the noncausal path

$$
A\leftrightarrow U\rightarrow Y
$$

and induce association.

Therefore “more adjustment” is not automatically better.

Covariate selection requires causal reasoning.
  $mat_v3_confounding_400$,
  400,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'application',
  'Confounding control by stratification, regression, standardisation and weighting',
  $mat_v3_confounding_500$
Several methods can control measured confounding under appropriate assumptions.

**Stratification:** compare exposure groups within levels of confounders.

**Regression adjustment:** model outcome conditional on exposure and confounders.

**Standardisation/g-computation:** predict potential outcomes under each exposure and average over a target covariate distribution.

**Inverse-probability weighting:** create a pseudo-population in which measured confounders are balanced across exposure groups.

These methods can target the same causal estimand under compatible models but behave differently under misspecification and positivity problems.
  $mat_v3_confounding_500$,
  500,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'research_connection',
  'Residual confounding and quantitative sensitivity analysis',
  $mat_v3_confounding_600$
Adjustment cannot control variables that were not measured adequately.

Residual confounding can remain because of:

- unmeasured confounders;
- coarse categorisation;
- measurement error;
- incorrect functional form;
- time-varying confounding.

Sensitivity analyses quantify how strong an unmeasured confounder would need to be to explain an observed association.

Methods include bias formulas, E-values for particular effect scales, negative controls and probabilistic bias analysis.

No regression output can empirically prove absence of unmeasured confounding from observational data alone.
  $mat_v3_confounding_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'explanation',
  'Confounding versus effect modification',
  $mat_v3_confounding_700$
Confounding and effect modification answer different questions.

Confounding is a bias/identification issue: is the exposure-outcome comparison causally distorted?

Effect modification means the causal or associational effect differs across levels of another variable.

A variable can be both a confounder and an effect modifier.

For example, age may need adjustment to obtain an unbiased overall treatment effect while also defining clinically meaningful age-specific effects.

One should not decide whether to retain an interaction merely by whether the variable was a confounder.
  $mat_v3_confounding_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python: crude, stratified and adjusted comparisons',
  $mat_v3_confounding_800$
A practical analysis can compare crude and standardised estimates while checking balance.

## R

```r
glm(
  outcome ~ exposure + age + sex,
  data=dat,
  family=binomial()
)
```

## Python

```python
import statsmodels.formula.api as smf
import statsmodels.api as sm

fit = smf.glm(
    "outcome ~ exposure + age + sex",
    data=dat,
    family=sm.families.Binomial()
).fit()
```

The presence of covariates in a regression does not by itself establish causal validity. The adjustment set should be justified before interpreting the exposure coefficient causally.
  $mat_v3_confounding_800$,
  800,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mastery problems with solutions',
  $mat_v3_confounding_900$
### Problem 1

What is the causal diagram for a simple confounder?

**Solution:** $C\to A$ and $C\to Y$.

### Problem 2

Why can a mediator be a poor adjustment variable for a total effect?

**Solution:** Conditioning blocks part of the causal pathway and changes the estimand.

### Problem 3

What is collider bias?

**Solution:** Bias induced by conditioning on a common effect of two variables, thereby opening an otherwise blocked path.

### Problem 4

Does coefficient change prove confounding?

**Solution:** No. Change can arise from non-collapsibility, model form or conditioning on other structures.

### Problem 5

State three assumptions for identifying $E[Y^a]$ using measured confounders.

**Solution:** Consistency, conditional exchangeability and positivity.
  $mat_v3_confounding_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'summary',
  'Deep chapter synthesis: confounding is about comparability of counterfactual outcomes',
  $mat_v3_confounding_1000$
The central causal problem is that exposed and unexposed groups can differ in ways that also affect outcome.

Confounding control seeks a comparison that mimics, under assumptions, the comparability created by randomisation.

This perspective clarifies why confounder selection cannot be delegated to p-values, stepwise regression or automated variable screening.

A good adjustment set blocks backdoor paths without conditioning unnecessarily on mediators or colliders.

Measured confounding can be addressed by design and analysis. Unmeasured confounding requires sensitivity analysis, stronger designs or additional assumptions.

The concept therefore connects introductory observational-study bias directly to DAGs, exchangeability, standardisation, propensity methods and causal inference.
  $mat_v3_confounding_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confounding' or c2.name = 'Confounding' order by case when c2.slug = 'confounding' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_confounding_1100$
Confounding is often introduced as “a third variable affects both exposure and outcome.”

That is a useful start but an incomplete definition.

Modern causal inference treats confounding as a problem of identifying causal contrasts from observational data.

## 1. Counterfactual target

Let

$$
Y^a
$$

be the outcome that would occur under exposure level $a$.

A causal estimand might be

$$
E(Y^1-Y^0).
$$

For one person, both outcomes cannot usually be observed.

This is the fundamental causal missing-data problem.

## 2. Exchangeability

In a randomised experiment,

$$
A\perp(Y^0,Y^1)
$$

by design, approximately or exactly depending on randomisation.

In observational studies, treatment/exposure is often associated with prognosis.

Conditional exchangeability assumes

$$
(Y^0,Y^1)\perp A\mid C.
$$

The covariates $C$ must be sufficient to control confounding.

## 3. DAG representation

A simple confounder has structure

$$
A\leftarrow C\rightarrow Y.
$$

This creates a backdoor path from $A$ to $Y$.

Conditioning on $C$ blocks that path.

The graphical language helps distinguish confounding from other structures.

## 4. Mediators

If

$$
A\rightarrow M\rightarrow Y,
$$

then $M$ lies on the causal pathway.

Adjusting for $M$ removes part of the total causal effect.

This may be desired for direct-effect estimation, but it is not ordinary confounding control.

## 5. Colliders

If

$$
A\rightarrow C\leftarrow U\rightarrow Y,
$$

$C$ is a collider.

Conditioning on $C$ opens a noncausal path and can create bias.

This explains selection bias in hospital samples, case-only studies and conditioning on post-treatment events.

## 6. Simpson's paradox

Marginal and conditional associations can reverse because exposure groups have different covariate distributions.

The phenomenon is not inherently paradoxical once the target is clear.

A marginal causal effect and a conditional causal effect are different quantities.

## 7. Regression adjustment

A model such as

$$
E(Y\mid A,C)
$$

can estimate a causal effect if:

- adjustment set is sufficient;
- model is correctly specified enough for the target;
- positivity holds;
- consistency holds.

Merely including many covariates does not guarantee these assumptions.

## 8. Standardisation

The g-formula averages conditional outcomes over a common covariate distribution.

For discrete $C$:

$$
E(Y^a)
=
\sum_c
E(Y\mid A=a,C=c)P(C=c).
$$

This separates outcome modelling from target-population composition.

## 9. Propensity scores and weighting

The propensity score is

$$
e(C)=P(A=1\mid C).
$$

Inverse-probability weighting uses weights such as

$$
A/e(C)
+
(1-A)/(1-e(C)).
$$

The goal is a pseudo-population where measured confounders are balanced.

Extreme probabilities create unstable weights and expose positivity problems.

## 10. Matching

Matching attempts to compare exposed and unexposed units with similar confounder profiles.

It is a design-stage strategy, not merely a regression technique.

Balance should be assessed after matching.

## 11. Residual confounding

Adjustment can fail because of:

- unmeasured confounders;
- poor measurement;
- coarse categorisation;
- incorrect functional form;
- time-varying confounding.

Statistical significance of covariates does not diagnose adequacy.

## 12. Negative controls and sensitivity analysis

Negative-control outcomes/exposures can detect some hidden bias structures.

Quantitative bias analysis can ask:

> How strong would an unmeasured confounder need to be to explain the result?

Such methods make causal uncertainty more explicit.

## 13. Confounding versus non-collapsibility

Odds ratios and hazard ratios can change after covariate adjustment even without confounding because they are non-collapsible.

Therefore “the coefficient changed by 10%” is not a universal definition of confounding.

## 14. Final principle

Confounding is fundamentally about whether the observed comparison reproduces the counterfactual comparison required by the causal estimand.

Covariate adjustment is one tool for achieving that—not the definition itself.
  $mat_v3_confounding_1100$,
  1100,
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
-- Bias · bias
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'definition',
  'Bias as systematic deviation from the target',
  $mat_v3_bias_100$
In broad scientific usage, **bias** is a systematic mechanism that makes an estimate or conclusion differ from the intended target.

This is distinct from random sampling error.

With repeated sampling, random error may average toward zero. Systematic bias can persist even with enormous sample size.

One must distinguish:

- **estimator bias**: a mathematical property such as $E(\hat\theta)-\theta$ under a model;
- **study bias**: distortion caused by selection, measurement, confounding, missingness or analysis decisions.

The two concepts share the idea of systematic deviation but arise at different levels.

## Visual intuition

![Bias](/academic/statistical-foundations/bias.svg)
  $mat_v3_bias_100$,
  100,
  'draft',
  'introductory_undergraduate',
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'explanation',
  'A taxonomy of study bias',
  $mat_v3_bias_200$
**Selection bias:** analysed participants differ from the target comparison because inclusion depends on causes of exposure and outcome or their descendants.

**Information bias:** exposure, outcome or covariates are measured differently or inaccurately.

**Confounding:** common causes create a noncausal exposure-outcome association.

**Attrition bias:** loss to follow-up depends on prognosis or treatment in ways not handled correctly.

**Recall bias:** retrospective reporting differs systematically by outcome or exposure status.

**Immortal-time bias:** exposure definition creates a period during which the outcome could not have occurred for classified exposed subjects.

**Publication/reporting bias:** the visible evidence base depends on statistical results.

These mechanisms require different remedies.
  $mat_v3_bias_200$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'worked_example',
  'Immortal-time bias in treatment survival',
  $mat_v3_bias_300$
Suppose patients are classified as “treated” if they receive a drug at any time during the first 90 days after diagnosis.

To enter the treated group, a patient must survive long enough to receive the drug.

The period between diagnosis and drug initiation is therefore “immortal” with respect to death for eventual treated patients: anyone dying before treatment is necessarily classified untreated.

If follow-up begins at diagnosis but treatment is analysed as a fixed baseline label, the treated group receives guaranteed survival time.

A time-dependent exposure definition or target-trial-style design is needed.

This bias can produce dramatic apparent treatment benefit even if the drug has no effect.
  $mat_v3_bias_300$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'derivation',
  'Misclassification and attenuation in a simple measurement-error model',
  $mat_v3_bias_400$
Suppose a continuous exposure is observed with classical measurement error:

$$
W=X+U,
$$

where

$$
E(U)=0,
\qquad
U\perp X,Y.
$$

In a simple linear model

$$
Y=\alpha+\beta X+\varepsilon,
$$

regressing $Y$ on $W$ yields, approximately,

$$
\beta_W
=
\beta
\frac{\operatorname{Var}(X)}
{\operatorname{Var}(X)+\operatorname{Var}(U)}.
$$

The multiplicative factor lies between zero and one.

This is **attenuation bias** toward zero under classical assumptions.

But measurement error does not always bias toward zero; differential error or complex models can create other directions.
  $mat_v3_bias_400$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'counterexample',
  'Why larger samples do not eliminate systematic bias',
  $mat_v3_bias_500$
Imagine a blood-pressure device that reads 8 mmHg too high for every participant.

With 20 participants, the sample mean is noisy and biased.

With 2,000,000 participants, the mean becomes extraordinarily precise—but remains about 8 mmHg too high.

As $n$ grows,

$$
SE(\bar X)\to0,
$$

while the systematic measurement offset remains.

The result becomes **precisely wrong**.

This is why data quality and design matter at least as much as sample size.
  $mat_v3_bias_500$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'research_connection',
  'Bias decomposition and sensitivity analysis',
  $mat_v3_bias_600$
A useful conceptual decomposition is

$$
\hat\theta-\theta
=
\text{systematic bias}
+
\text{random error}.
$$

In complex observational studies, systematic bias may itself combine confounding, selection and measurement components.

Probabilistic bias analysis specifies distributions for uncertain bias parameters—such as sensitivity, specificity or unmeasured-confounder associations—and propagates them through the effect estimate.

Negative controls can detect some residual bias mechanisms.

Bounding approaches can show the range of causal effects consistent with limited assumptions.

The key principle is that uncertainty analysis should sometimes include uncertainty about the study's validity assumptions, not only sampling variance.
  $mat_v3_bias_600$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'application',
  'Design strategies that prevent bias before modelling',
  $mat_v3_bias_700$
Analysis cannot repair every design failure.

Useful preventive strategies include:

- randomisation;
- allocation concealment;
- blinding;
- prospective measurement;
- validated instruments;
- common outcome ascertainment;
- protocolised follow-up;
- complete sampling frames;
- clear time zero and eligibility;
- pre-specified analysis;
- high retention;
- appropriate missing-data collection.

The cheapest bias to handle statistically is often the bias prevented by design.
  $mat_v3_bias_700$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'computational_example',
  'Sensitivity to outcome misclassification',
  $mat_v3_bias_800$
Suppose a binary outcome is measured with sensitivity $Se$ and specificity $Sp$.

Observed prevalence satisfies approximately

$$
p_{obs}
=
Se\,p
+
(1-Sp)(1-p).
$$

Solving,

$$
p
=
\frac{
p_{obs}+Sp-1
}{
Se+Sp-1
},
$$

provided $Se+Sp>1$.

A sensitivity analysis can repeat this correction over plausible $Se,Sp$ values rather than pretending measurement is perfect.
  $mat_v3_bias_800$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mastery problems with solutions',
  $mat_v3_bias_900$
### Problem 1

Distinguish random error from bias.

**Solution:** Random error varies across repetitions; bias is systematic deviation from the target.

### Problem 2

Why is differential outcome ascertainment a form of information bias?

**Solution:** Measurement quality depends on exposure/group status, creating systematic comparison distortion.

### Problem 3

Give an example of selection bias caused by conditioning on a collider.

**Solution:** Restricting analysis to hospitalised patients when both exposure and disease severity affect hospitalisation.

### Problem 4

Can a robust standard error fix confounding bias?

**Solution:** No. Robust SEs change uncertainty estimation, not the causal identification problem.

### Problem 5

What design change prevents immortal-time bias?

**Solution:** Align eligibility, treatment assignment/classification and time zero; often model treatment as time-varying or emulate a target trial.
  $mat_v3_bias_900$,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'summary',
  'Deep chapter synthesis: validity requires modelling how errors enter the study',
  $mat_v3_bias_1000$
Bias is not one phenomenon.

Different biases enter at different stages:

$$
\text{target population}
\rightarrow
\text{selection}
\rightarrow
\text{measurement}
\rightarrow
\text{follow-up}
\rightarrow
\text{analysis}
\rightarrow
\text{reporting}.
$$

A model can be perfectly fitted to biased data and still estimate the wrong quantity.

The first task is therefore to identify the mechanism of distortion.

Selection problems require thinking about participation and conditioning. Measurement problems require reliability/validation information. Confounding requires causal adjustment. Missing follow-up requires assumptions about censoring or missingness. Immortal time requires correct time alignment.

Bias analysis is ultimately the study of whether the observed-data process preserves the scientific comparison we intend to make.
  $mat_v3_bias_1000$,
  1000,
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
  (select c2.id from public.academic_concepts c2 where c2.slug = 'bias' or c2.name = 'Bias' order by case when c2.slug = 'bias' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_bias_1100$
Bias is systematic departure from the intended target.

The key word is systematic.

A study can have tiny random error and severe bias.

## 1. Bias across the study lifecycle

Potential bias enters at many stages:

1. target population definition;
2. recruitment;
3. exposure measurement;
4. outcome measurement;
5. follow-up;
6. missing data;
7. model specification;
8. analysis selection;
9. reporting/publication.

A final confidence interval typically quantifies only some of these uncertainties.

## 2. Selection bias

Selection bias occurs when inclusion in the analysed sample depends on variables that distort the target comparison.

Examples:

- volunteer participation;
- case-control selection handled incorrectly;
- complete-case analysis;
- survival to study entry;
- conditioning on hospitalisation.

A DAG can reveal selection as collider conditioning.

## 3. Information bias

Measurement error can affect exposure, outcome or confounders.

### Nondifferential misclassification

For binary variables, nondifferential misclassification is often said to bias toward the null, but this is not universally true for all measures/designs.

### Differential misclassification

If measurement quality depends on exposure or outcome, bias can move unpredictably.

Examples include recall bias and observer bias.

## 4. Confounding

Confounding is systematic mixing of causal and noncausal pathways.

It deserves separate treatment because its remedy is based on comparability/identification rather than measurement correction.

## 5. Attrition and informative missingness

Loss to follow-up is biased when the probability of observation depends on unobserved outcomes after accounting for the analysis model.

Inverse-probability weighting, multiple imputation and sensitivity analysis target different assumptions.

## 6. Immortal-time bias

If exposure classification requires surviving a period of follow-up, treated subjects receive guaranteed event-free time.

Correct time zero and time-varying exposure definitions are essential.

This is common in pharmacoepidemiology.

## 7. Lead-time and length bias

Screening can appear to improve survival merely by diagnosing earlier without changing death time.

Length-biased sampling overrepresents slower-progressing disease because such cases spend longer in the detectable preclinical phase.

These are design/time-scale biases, not regression coefficient issues.

## 8. Model bias

A linear model for a strongly nonlinear conditional mean can yield biased predictions.

Omitted interactions or wrong link functions can create systematic errors.

Robust SEs do not fix mean-model bias.

## 9. Estimator bias

Within a correct statistical model, one can define

$$
Bias(\hat\theta)=E(\hat\theta)-\theta.
$$

This is conceptually different from epidemiological bias.

An estimator can be unbiased under its model while the study is biased for the scientific target.

## 10. Publication and selective-reporting bias

If studies or outcomes are visible based on statistical significance, the published literature becomes a selected sample.

Effect estimates among published studies are then systematically exaggerated.

Pre-registration and reporting standards reduce, but do not eliminate, these mechanisms.

## 11. Bias cannot be solved by sample size

As

$$
n\rightarrow\infty,
$$

random error can vanish while a fixed systematic offset remains.

Large biased studies can therefore produce extremely confident wrong answers.

## 12. Sensitivity analysis

Rather than treating bias as absent/present, sensitivity analysis varies plausible bias parameters.

Examples:

- unmeasured confounder strength;
- sensitivity/specificity;
- missing-not-at-random departure;
- censoring model;
- exposure timing.

This creates an uncertainty envelope around assumptions not identified from the observed data.

## 13. Prevention

The strongest bias control is often design:

- randomisation;
- blinding;
- allocation concealment;
- validated measurement;
- clear eligibility/time zero;
- prospective data capture;
- standardised follow-up;
- high retention.

## 14. Final principle

Bias analysis asks:

> Under what mechanism could the observed data systematically differ from the data needed to answer the target question?

Only after that mechanism is articulated can an appropriate correction or sensitivity analysis be chosen.
  $mat_v3_bias_1100$,
  1100,
  'draft',
  'masters',
  5,
  4,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

commit;
