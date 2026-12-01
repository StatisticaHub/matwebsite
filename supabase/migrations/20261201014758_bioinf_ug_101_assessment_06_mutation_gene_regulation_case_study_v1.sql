-- ============================================================
-- BIOINF-UG-101 · Assessment 06
-- Mutation & Gene Regulation Case Study
--
-- 8 linked case-study questions
-- 70 marks total
-- 180 minutes total estimated time
-- 16 progressive hints
-- 8 canonical solutions with marking guidance
--
-- Draft only. No review/publish/delivery transitions.
-- Case data are fictitious and created for teaching.
-- Scope: primarily Lessons 28-37.
-- ============================================================

begin;


do $preflight$
declare
  v_assessment_id uuid;
  v_existing_mappings integer;
  v_existing_questions integer;
begin
  select a.id
  into v_assessment_id
  from public.academic_course_assessments a
  join public.academic_courses c on c.id=a.course_id
  where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and c.code='BIOINF-UG-101'
    and c.lifecycle_status='draft'
    and a.title='Mutation & Gene Regulation Case Study'
    and a.assessment_type='case_study'
    and a.marks=70
    and a.estimated_minutes=180
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'BIOINF Assessment 06 case-study container not found in expected draft state.';
  end if;

  select count(*) into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'BIOINF Assessment 06 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*) into v_existing_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-case-q%';

  if v_existing_questions<>0 then
    raise exception 'BIOINF Assessment 06 slug namespace is not empty. Existing questions=%',
      v_existing_questions;
  end if;
end;
$preflight$;

insert into public.academic_questions
(
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,review_notes,
  academic_level,assessment_mode,response_mode,rigor_level,version_number,
  research_notes,authoring_standard
)
values
(
'bioinf-ug-101-assessment-case-q01',
'Classifying the two variants',
$prompt1$
### Case background

Researchers are studying a fictitious eukaryotic gene, **REGX1**, which encodes a nuclear regulatory protein. They compare reference cells with cells carrying two sequence variants:

- **Variant R**: a single-nucleotide substitution in a distal regulatory element 45 kb upstream of REGX1.
- **Variant C**: a single-nucleotide substitution in exon 4 of the REGX1 coding sequence.

The following simplified observations are available.

| Measurement | Reference | Variant R | Variant C |
|---|---:|---:|---:|
| Distal-element accessibility (relative units) | 1.00 | 0.42 | 0.98 |
| Distal-element DNA methylation (%) | 18 | 61 | 20 |
| REGX1 RNA abundance (relative units) | 1.00 | 0.38 | 0.93 |
| REGX1 protein abundance (relative units) | 1.00 | 0.35 | 0.51 |

Additional observations:

- The distal element contains a motif that can be bound by transcription factor **TF-A**.
- In reference cells, TF-A occupancy is detected at the distal element.
- In Variant R cells, TF-A occupancy is markedly reduced.
- Variant C changes a codon from `GAA` to `GAC`.
- REGX1 has a paralog, **REGX2**, elsewhere in the genome.
- Orthologous REGX1 coding sequence is strongly conserved across several related species.
- The distal regulatory element is conserved only in a subset of those species.

Treat all numbers above as educational case-study data, not as real biological measurements.

Classify Variant R and Variant C by **genomic location** and **molecular variant type**. Then explain why variant class alone is insufficient to determine biological consequence.
$prompt1$,
'interpretation',
3,
'apply',
15,
6,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · fictitious educational case for Mutation & Gene Regulation Case Study. Human academic review required before approval/publication.',
'Draft case-study item. Validate biological accuracy, causal language, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
'All case-study measurements and entities are fictitious and supplied solely for educational reasoning.',
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-case-q02',
'Interpreting accessibility, methylation and TF occupancy',
$prompt2$
### Case background

Researchers are studying a fictitious eukaryotic gene, **REGX1**, which encodes a nuclear regulatory protein. They compare reference cells with cells carrying two sequence variants:

- **Variant R**: a single-nucleotide substitution in a distal regulatory element 45 kb upstream of REGX1.
- **Variant C**: a single-nucleotide substitution in exon 4 of the REGX1 coding sequence.

The following simplified observations are available.

| Measurement | Reference | Variant R | Variant C |
|---|---:|---:|---:|
| Distal-element accessibility (relative units) | 1.00 | 0.42 | 0.98 |
| Distal-element DNA methylation (%) | 18 | 61 | 20 |
| REGX1 RNA abundance (relative units) | 1.00 | 0.38 | 0.93 |
| REGX1 protein abundance (relative units) | 1.00 | 0.35 | 0.51 |

Additional observations:

- The distal element contains a motif that can be bound by transcription factor **TF-A**.
- In reference cells, TF-A occupancy is detected at the distal element.
- In Variant R cells, TF-A occupancy is markedly reduced.
- Variant C changes a codon from `GAA` to `GAC`.
- REGX1 has a paralog, **REGX2**, elsewhere in the genome.
- Orthologous REGX1 coding sequence is strongly conserved across several related species.
- The distal regulatory element is conserved only in a subset of those species.

Treat all numbers above as educational case-study data, not as real biological measurements.

Using the regulatory data for Variant R, construct a mechanistic interpretation linking accessibility, DNA methylation, TF-A occupancy and REGX1 RNA abundance.

Your answer must distinguish **association** from **causation** and give at least two alternative causal orderings that remain possible from these data alone.
$prompt2$,
'interpretation',
4,
'analyse',
20,
8,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · fictitious educational case for Mutation & Gene Regulation Case Study. Human academic review required before approval/publication.',
'Draft case-study item. Validate biological accuracy, causal language, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
'All case-study measurements and entities are fictitious and supplied solely for educational reasoning.',
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-case-q03',
'Interpreting the GAA→GAC coding change',
$prompt3$
### Case background

Researchers are studying a fictitious eukaryotic gene, **REGX1**, which encodes a nuclear regulatory protein. They compare reference cells with cells carrying two sequence variants:

- **Variant R**: a single-nucleotide substitution in a distal regulatory element 45 kb upstream of REGX1.
- **Variant C**: a single-nucleotide substitution in exon 4 of the REGX1 coding sequence.

The following simplified observations are available.

| Measurement | Reference | Variant R | Variant C |
|---|---:|---:|---:|
| Distal-element accessibility (relative units) | 1.00 | 0.42 | 0.98 |
| Distal-element DNA methylation (%) | 18 | 61 | 20 |
| REGX1 RNA abundance (relative units) | 1.00 | 0.38 | 0.93 |
| REGX1 protein abundance (relative units) | 1.00 | 0.35 | 0.51 |

Additional observations:

- The distal element contains a motif that can be bound by transcription factor **TF-A**.
- In reference cells, TF-A occupancy is detected at the distal element.
- In Variant R cells, TF-A occupancy is markedly reduced.
- Variant C changes a codon from `GAA` to `GAC`.
- REGX1 has a paralog, **REGX2**, elsewhere in the genome.
- Orthologous REGX1 coding sequence is strongly conserved across several related species.
- The distal regulatory element is conserved only in a subset of those species.

Treat all numbers above as educational case-study data, not as real biological measurements.

Using the standard genetic code:

- `GAA` encodes glutamate (Glu),
- `GAC` encodes aspartate (Asp).

(a) Classify Variant C as synonymous or nonsynonymous.  
(b) State the amino-acid substitution.  
(c) Explain why the observed reduction in REGX1 protein abundance cannot be attributed to protein instability with certainty from the codon change alone.
$prompt3$,
'calculation',
4,
'apply',
20,
8,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · fictitious educational case for Mutation & Gene Regulation Case Study. Human academic review required before approval/publication.',
'Draft case-study item. Validate biological accuracy, causal language, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
'All case-study measurements and entities are fictitious and supplied solely for educational reasoning.',
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-case-q04',
'Alleles, genotype and molecular phenotype',
$prompt4$
### Case background

Researchers are studying a fictitious eukaryotic gene, **REGX1**, which encodes a nuclear regulatory protein. They compare reference cells with cells carrying two sequence variants:

- **Variant R**: a single-nucleotide substitution in a distal regulatory element 45 kb upstream of REGX1.
- **Variant C**: a single-nucleotide substitution in exon 4 of the REGX1 coding sequence.

The following simplified observations are available.

| Measurement | Reference | Variant R | Variant C |
|---|---:|---:|---:|
| Distal-element accessibility (relative units) | 1.00 | 0.42 | 0.98 |
| Distal-element DNA methylation (%) | 18 | 61 | 20 |
| REGX1 RNA abundance (relative units) | 1.00 | 0.38 | 0.93 |
| REGX1 protein abundance (relative units) | 1.00 | 0.35 | 0.51 |

Additional observations:

- The distal element contains a motif that can be bound by transcription factor **TF-A**.
- In reference cells, TF-A occupancy is detected at the distal element.
- In Variant R cells, TF-A occupancy is markedly reduced.
- Variant C changes a codon from `GAA` to `GAC`.
- REGX1 has a paralog, **REGX2**, elsewhere in the genome.
- Orthologous REGX1 coding sequence is strongly conserved across several related species.
- The distal regulatory element is conserved only in a subset of those species.

Treat all numbers above as educational case-study data, not as real biological measurements.

Suppose an individual has one reference REGX1 allele and one allele carrying Variant R.

Use the terms **allele**, **genotype**, **heterozygous**, **molecular phenotype** and **dominance** correctly to describe this situation. Explain why observing lower REGX1 RNA in the individual's cells would not by itself justify calling Variant R a 'dominant mutation'.
$prompt4$,
'extended_response',
4,
'analyse',
20,
8,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · fictitious educational case for Mutation & Gene Regulation Case Study. Human academic review required before approval/publication.',
'Draft case-study item. Validate biological accuracy, causal language, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
'All case-study measurements and entities are fictitious and supplied solely for educational reasoning.',
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-case-q05',
'Conservation, homology, orthology and paralogy',
$prompt5$
### Case background

Researchers are studying a fictitious eukaryotic gene, **REGX1**, which encodes a nuclear regulatory protein. They compare reference cells with cells carrying two sequence variants:

- **Variant R**: a single-nucleotide substitution in a distal regulatory element 45 kb upstream of REGX1.
- **Variant C**: a single-nucleotide substitution in exon 4 of the REGX1 coding sequence.

The following simplified observations are available.

| Measurement | Reference | Variant R | Variant C |
|---|---:|---:|---:|
| Distal-element accessibility (relative units) | 1.00 | 0.42 | 0.98 |
| Distal-element DNA methylation (%) | 18 | 61 | 20 |
| REGX1 RNA abundance (relative units) | 1.00 | 0.38 | 0.93 |
| REGX1 protein abundance (relative units) | 1.00 | 0.35 | 0.51 |

Additional observations:

- The distal element contains a motif that can be bound by transcription factor **TF-A**.
- In reference cells, TF-A occupancy is detected at the distal element.
- In Variant R cells, TF-A occupancy is markedly reduced.
- Variant C changes a codon from `GAA` to `GAC`.
- REGX1 has a paralog, **REGX2**, elsewhere in the genome.
- Orthologous REGX1 coding sequence is strongly conserved across several related species.
- The distal regulatory element is conserved only in a subset of those species.

Treat all numbers above as educational case-study data, not as real biological measurements.

Interpret the evolutionary information in the case.

Your answer must:

1. distinguish **homology**, **orthology** and **paralogy**;
2. explain the relationship between REGX1 and REGX2;
3. explain what strong conservation of REGX1 coding sequence may suggest;
4. explain why weaker conservation of the distal regulatory element does not prove that the element is unimportant;
5. avoid the phrase 'percentage homology' and explain why.
$prompt5$,
'extended_response',
4,
'analyse',
25,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · fictitious educational case for Mutation & Gene Regulation Case Study. Human academic review required before approval/publication.',
'Draft case-study item. Validate biological accuracy, causal language, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
'All case-study measurements and entities are fictitious and supplied solely for educational reasoning.',
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-case-q06',
'Selection, drift and allele frequency',
$prompt6$
### Case background

Researchers are studying a fictitious eukaryotic gene, **REGX1**, which encodes a nuclear regulatory protein. They compare reference cells with cells carrying two sequence variants:

- **Variant R**: a single-nucleotide substitution in a distal regulatory element 45 kb upstream of REGX1.
- **Variant C**: a single-nucleotide substitution in exon 4 of the REGX1 coding sequence.

The following simplified observations are available.

| Measurement | Reference | Variant R | Variant C |
|---|---:|---:|---:|
| Distal-element accessibility (relative units) | 1.00 | 0.42 | 0.98 |
| Distal-element DNA methylation (%) | 18 | 61 | 20 |
| REGX1 RNA abundance (relative units) | 1.00 | 0.38 | 0.93 |
| REGX1 protein abundance (relative units) | 1.00 | 0.35 | 0.51 |

Additional observations:

- The distal element contains a motif that can be bound by transcription factor **TF-A**.
- In reference cells, TF-A occupancy is detected at the distal element.
- In Variant R cells, TF-A occupancy is markedly reduced.
- Variant C changes a codon from `GAA` to `GAC`.
- REGX1 has a paralog, **REGX2**, elsewhere in the genome.
- Orthologous REGX1 coding sequence is strongly conserved across several related species.
- The distal regulatory element is conserved only in a subset of those species.

Treat all numbers above as educational case-study data, not as real biological measurements.

Assume Variant R is found at low frequency in a small isolated population but is very rare elsewhere.

Explain how **genetic drift**, **selection**, **founder effects** and **population size** could each contribute to this pattern. State clearly why the observed frequency pattern alone is insufficient to conclude that Variant R is beneficial or deleterious.
$prompt6$,
'extended_response',
5,
'analyse',
25,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · fictitious educational case for Mutation & Gene Regulation Case Study. Human academic review required before approval/publication.',
'Draft case-study item. Validate biological accuracy, causal language, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
'All case-study measurements and entities are fictitious and supplied solely for educational reasoning.',
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-case-q07',
'Designing a causal validation strategy',
$prompt7$
### Case background

Researchers are studying a fictitious eukaryotic gene, **REGX1**, which encodes a nuclear regulatory protein. They compare reference cells with cells carrying two sequence variants:

- **Variant R**: a single-nucleotide substitution in a distal regulatory element 45 kb upstream of REGX1.
- **Variant C**: a single-nucleotide substitution in exon 4 of the REGX1 coding sequence.

The following simplified observations are available.

| Measurement | Reference | Variant R | Variant C |
|---|---:|---:|---:|
| Distal-element accessibility (relative units) | 1.00 | 0.42 | 0.98 |
| Distal-element DNA methylation (%) | 18 | 61 | 20 |
| REGX1 RNA abundance (relative units) | 1.00 | 0.38 | 0.93 |
| REGX1 protein abundance (relative units) | 1.00 | 0.35 | 0.51 |

Additional observations:

- The distal element contains a motif that can be bound by transcription factor **TF-A**.
- In reference cells, TF-A occupancy is detected at the distal element.
- In Variant R cells, TF-A occupancy is markedly reduced.
- Variant C changes a codon from `GAA` to `GAC`.
- REGX1 has a paralog, **REGX2**, elsewhere in the genome.
- Orthologous REGX1 coding sequence is strongly conserved across several related species.
- The distal regulatory element is conserved only in a subset of those species.

Treat all numbers above as educational case-study data, not as real biological measurements.

Design a causal validation strategy for Variant R.

Propose at least **four complementary experimental or molecular measurements**, and for each one state the specific causal question it addresses. Your design should distinguish the effect of the DNA sequence change from correlated chromatin state.
$prompt7$,
'extended_response',
5,
'evaluate',
25,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · fictitious educational case for Mutation & Gene Regulation Case Study. Human academic review required before approval/publication.',
'Draft case-study item. Validate biological accuracy, causal language, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
'All case-study measurements and entities are fictitious and supplied solely for educational reasoning.',
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-case-q08',
'Ranking the evidence for Variant R and Variant C',
$prompt8$
### Case background

Researchers are studying a fictitious eukaryotic gene, **REGX1**, which encodes a nuclear regulatory protein. They compare reference cells with cells carrying two sequence variants:

- **Variant R**: a single-nucleotide substitution in a distal regulatory element 45 kb upstream of REGX1.
- **Variant C**: a single-nucleotide substitution in exon 4 of the REGX1 coding sequence.

The following simplified observations are available.

| Measurement | Reference | Variant R | Variant C |
|---|---:|---:|---:|
| Distal-element accessibility (relative units) | 1.00 | 0.42 | 0.98 |
| Distal-element DNA methylation (%) | 18 | 61 | 20 |
| REGX1 RNA abundance (relative units) | 1.00 | 0.38 | 0.93 |
| REGX1 protein abundance (relative units) | 1.00 | 0.35 | 0.51 |

Additional observations:

- The distal element contains a motif that can be bound by transcription factor **TF-A**.
- In reference cells, TF-A occupancy is detected at the distal element.
- In Variant R cells, TF-A occupancy is markedly reduced.
- Variant C changes a codon from `GAA` to `GAC`.
- REGX1 has a paralog, **REGX2**, elsewhere in the genome.
- Orthologous REGX1 coding sequence is strongly conserved across several related species.
- The distal regulatory element is conserved only in a subset of those species.

Treat all numbers above as educational case-study data, not as real biological measurements.

Write a final evidence-based synthesis comparing Variant R and Variant C.

For each variant:

- state the strongest evidence currently supporting a molecular effect,
- state the largest remaining uncertainty,
- identify the next most informative experiment,
- avoid labelling either variant as pathogenic, benign, adaptive or causal unless the case data justify that conclusion.

Finish by explaining why **mechanism**, **association**, **evolutionary evidence** and **experimental perturbation** should be considered together when interpreting sequence variants.
$prompt8$,
'extended_response',
5,
'evaluate',
30,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · fictitious educational case for Mutation & Gene Regulation Case Study. Human academic review required before approval/publication.',
'Draft case-study item. Validate biological accuracy, causal language, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
'All case-study measurements and entities are fictitious and supplied solely for educational reasoning.',
'MAT BIOINF-UG-101 Assessment Standard v1'
);

with hints(question_slug,hint_text,hint_level,sort_order) as (
  values
('bioinf-ug-101-assessment-case-q01','Separate where the variant occurs from what kind of nucleotide change it is.',1,10),
('bioinf-ug-101-assessment-case-q01','A regulatory-region substitution and a coding-region substitution can both be important, but neither is automatically harmful.',2,20),
('bioinf-ug-101-assessment-case-q02','The observations are mutually consistent with repression, but cross-sectional association does not establish which event came first.',1,10),
('bioinf-ug-101-assessment-case-q02','For example, methylation might contribute to reduced accessibility, or a pre-existing closed chromatin state might favour methylation.',2,20),
('bioinf-ug-101-assessment-case-q03','The two codons encode different amino acids.',1,10),
('bioinf-ug-101-assessment-case-q03','Glu and Asp are chemically related, but even a conservative substitution can have context-dependent effects.',2,20),
('bioinf-ug-101-assessment-case-q04','Genotype describes the pair of alleles; molecular phenotype describes a measured consequence.',1,10),
('bioinf-ug-101-assessment-case-q04','Dominance is a relationship between alleles and a defined phenotype, not a synonym for ''has an effect''.',2,20),
('bioinf-ug-101-assessment-case-q05','Orthologs diverge through speciation; paralogs arise through gene duplication.',1,10),
('bioinf-ug-101-assessment-case-q05','Homology is an evolutionary relationship, not a percentage scale.',2,20),
('bioinf-ug-101-assessment-case-q06','Drift is strongest in small populations.',1,10),
('bioinf-ug-101-assessment-case-q06','A high local frequency can arise through history and sampling, not only positive selection.',2,20),
('bioinf-ug-101-assessment-case-q07','Strong designs include direct sequence perturbation/correction plus measurements of TF binding, chromatin, RNA and perhaps reporter or allele-specific effects.',1,10),
('bioinf-ug-101-assessment-case-q07','A useful experiment has a clear prediction under the proposed mechanism.',2,20),
('bioinf-ug-101-assessment-case-q08','Variant R has convergent regulatory associations; Variant C has a defined amino-acid substitution plus reduced protein abundance.',1,10),
('bioinf-ug-101-assessment-case-q08','Neither case contains a completed causal rescue experiment or organismal phenotype evidence.',2,20)
)
insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order
from hints h
join public.academic_questions q on q.slug=h.question_slug;

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $caseq01a$
Both are single-nucleotide substitutions. Variant R is a non-coding distal regulatory-region variant; Variant C is a coding-region exonic substitution. Variant class does not determine functional consequence without molecular evidence.
$caseq01a$,
  $caseq01b$
Variant R is a single-nucleotide substitution in a distal non-coding regulatory element. Variant C is also a single-nucleotide substitution, but it lies within an exon and coding sequence.

These labels describe location and sequence-change class only. Functional consequence depends on whether the altered base changes regulatory-factor binding, chromatin state, transcription, RNA processing, codon meaning, protein structure or other context-dependent mechanisms. Therefore 'regulatory variant' or 'coding variant' is not itself a functional verdict.
$caseq01b$,
  $caseq01c$
6 marks: Variant R location (1), Variant R substitution class (1), Variant C coding/exonic location (1), Variant C substitution class (1), explanation that class ≠ consequence (2).
$caseq01c$,
  $caseq01d$
Calling every coding substitution pathogenic; calling Variant R an indel; equating non-coding with non-functional.
$caseq01d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-case-q01';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $caseq02a$
Variant R is associated with lower accessibility, higher methylation, reduced TF-A occupancy and lower REGX1 RNA. This is consistent with reduced regulatory activity, but the data do not establish a unique causal order.
$caseq02a$,
  $caseq02b$
Variant R cells show a coordinated regulatory pattern: the distal element is less accessible, more methylated, less occupied by TF-A and REGX1 RNA abundance is lower. One plausible model is that the sequence change weakens TF-A binding, which reduces maintenance of an open regulatory state and contributes to reduced transcription. Another is that the variant promotes or is associated with a more methylated/closed chromatin state, which secondarily reduces TF-A occupancy. A third possibility is that another regulatory process changes accessibility and methylation together, with the variant merely marking that state.

Thus the data support an association between Variant R and reduced regulatory activity, but do not by themselves establish whether methylation, accessibility or TF-A occupancy is the initiating causal event.
$caseq02b$,
  $caseq02c$
8 marks: coherent integration of all four observations (3), plausible mechanistic model (2), at least two alternative causal orderings (2), explicit association-versus-causation statement (1).
$caseq02c$,
  $caseq02d$
Claiming methylation must be the original cause; claiming TF-A loss is proven to cause all downstream changes; treating correlation as intervention evidence.
$caseq02d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-case-q02';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $caseq03a$
Variant C is nonsynonymous and changes Glu→Asp. The protein reduction could reflect altered stability, but sequence context, RNA effects, translation and other mechanisms must be tested.
$caseq03a$,
  $caseq03b$
Because GAA encodes glutamate and GAC encodes aspartate, Variant C is a nonsynonymous substitution producing a Glu→Asp amino-acid change.

Glutamate and aspartate are both acidic residues, so this is chemically conservative, but that does not determine the effect. The altered residue could be structurally unimportant, could affect a local interaction, could influence folding or degradation, or the nucleotide change could affect RNA processing or translation independently of the amino-acid substitution. The observed lower protein abundance is therefore consistent with altered protein stability but does not prove it.
$caseq03b$,
  $caseq03c$
8 marks: nonsynonymous classification (2), Glu→Asp (2), correct biochemical/context reasoning (2), at least one non-protein-stability alternative mechanism (1), explicit uncertainty statement (1).
$caseq03c$,
  $caseq03d$
Calling the change synonymous because both residues are acidic; assuming reduced protein abundance proves misfolding.
$caseq03d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-case-q03';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $caseq04a$
The individual is heterozygous, carrying one reference allele and one Variant R allele. Lower RNA is a molecular phenotype, but dominance requires comparison of phenotypes across genotypes for a defined trait.
$caseq04a$,
  $caseq04b$
The reference sequence and Variant R represent different REGX1 alleles. An individual carrying one of each has a heterozygous genotype at this locus. Reduced REGX1 RNA abundance is a molecular phenotype measured in the cells.

It would be incorrect to label Variant R 'dominant' solely because a heterozygote shows reduced RNA. Dominance describes how the heterozygous phenotype compares with the phenotypes of the two homozygous genotypes for a specified trait. Without those comparisons—and without defining whether the trait is RNA level, protein abundance or an organismal phenotype—the dominance relationship is not established.
$caseq04b$,
  $caseq04c$
8 marks: correct allele language (1), correct heterozygous genotype (2), molecular phenotype definition (1), correct dominance concept (2), explanation why heterozygote effect alone is insufficient (2).
$caseq04c$,
  $caseq04d$
Using allele and genotype interchangeably; defining dominance as 'the variant has an effect'; assuming molecular and organismal phenotypes are identical.
$caseq04d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-case-q04';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $caseq05a$
REGX1 and REGX2 are paralogs if they arose by duplication. REGX1 sequences in related species can be orthologs if separated by speciation. Strong coding conservation suggests functional constraint; weaker regulatory conservation does not imply no function because regulatory elements can evolve rapidly or be lineage-specific.
$caseq05a$,
  $caseq05b$
Homology means shared evolutionary ancestry. Orthologs are homologous genes separated by speciation, whereas paralogs are homologous genes produced by duplication within an evolutionary lineage. Thus REGX1 and REGX2 are paralogs if they derive from a duplication event, while REGX1 genes in different related species may be orthologs.

Strong coding-sequence conservation can indicate functional constraint because changes at many positions may be selectively disfavoured. However, conservation is evidence rather than proof of a specific function. The distal element's weaker or lineage-restricted conservation does not establish irrelevance: regulatory elements can turn over, shift sequence while preserving function, or acquire lineage-specific roles.

'Percentage homology' is inappropriate because homology is a binary evolutionary relationship—sequences are homologous or they are not—whereas percentage identity or similarity can be quantified.
$caseq05b$,
  $caseq05c$
10 marks: homology definition (2), orthology/paralogy distinction (2), REGX1/REGX2 relationship (1), coding conservation interpretation (2), regulatory conservation caveat (2), rejection of 'percentage homology' with correct alternative terminology (1).
$caseq05c$,
  $caseq05d$
Using homology as a similarity percentage; calling paralogs orthologs; assuming non-conserved regulatory sequence is non-functional.
$caseq05d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-case-q05';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $caseq06a$
A founder event and strong drift in a small population can elevate Variant R locally even without adaptive benefit. Selection could also change its frequency, but frequency differences alone do not reveal the sign or strength of selection.
$caseq06a$,
  $caseq06b$
In a small isolated population, random genetic drift can cause larger allele-frequency fluctuations than in a large population. If one or more founders happened to carry Variant R, a founder effect could make the allele more common from the start. Subsequent isolation and drift could further increase or decrease its frequency.

Selection could also contribute: a beneficial allele may rise, a deleterious allele may be removed, and weakly deleterious alleles can nevertheless persist or increase when drift is strong. Demography, migration and sampling also matter. Therefore the observed geographic frequency pattern does not by itself identify whether Variant R is beneficial, neutral or deleterious.
$caseq06b$,
  $caseq06c$
10 marks: drift explanation (2), population-size effect (2), founder effect (2), selection explanation including possible directions (2), explicit warning that frequency pattern alone does not identify fitness effect (2).
$caseq06c$,
  $caseq06d$
Assuming common means beneficial; treating drift as directional; ignoring population size.
$caseq06d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-case-q06';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $caseq07a$
A strong strategy combines direct editing of Variant R with regulatory readouts such as TF-A occupancy, chromatin accessibility/methylation, reporter activity and REGX1 transcription, ideally using reciprocal edit/correction and matched controls.
$caseq07a$,
  $caseq07b$
A rigorous strategy should perturb the sequence itself and observe predicted downstream effects.

One experiment is precise genome editing that introduces Variant R into reference cells; if the variant is causal, TF-A occupancy, accessibility and REGX1 expression should shift toward the Variant R state. A reciprocal correction of Variant R back to reference sequence provides a particularly strong rescue test.

Direct TF-A occupancy measurement asks whether the sequence change alters factor binding in its native chromatin context. Accessibility and methylation measurements test whether chromatin state changes after the edit rather than merely co-occurring with it. A reporter assay containing reference versus Variant R regulatory sequence can test sequence-dependent regulatory activity outside the full native locus, although reporter context is simplified. Allele-specific expression in heterozygous cells can test whether the variant acts in cis. Nascent-RNA measurement can help distinguish altered transcription from altered RNA stability.

Together, these experiments separate DNA-sequence causality from correlated epigenetic state and provide convergent evidence across mechanism levels.
$caseq07b$,
  $caseq07c$
10 marks: direct edit or reciprocal correction (2), four total complementary tests (4), explicit question/prediction for each (2), distinction of sequence causality from correlated chromatin state (2).
$caseq07c$,
  $caseq07d$
Proposing only observational correlations; listing assays without stating what they test; relying solely on a reporter assay to claim native-locus causality.
$caseq07d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-case-q07';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $caseq08a$
Variant R has stronger convergent regulatory evidence, while Variant C has a defined nonsynonymous change associated with lower protein abundance. Both remain mechanistically unresolved without targeted perturbation and rescue.
$caseq08a$,
  $caseq08b$
Variant R has the strongest current evidence at the regulatory level: reduced TF-A occupancy, lower accessibility, higher methylation and lower REGX1 RNA are mutually consistent with impaired regulatory activity. Its largest uncertainty is causal ordering—whether the sequence substitution directly changes TF binding or whether chromatin differences arise through another process. The most informative next step is precise introduction/correction of the variant with measurement of TF-A occupancy, chromatin state and transcription.

Variant C has a defined nonsynonymous Glu→Asp substitution and is associated with lower protein abundance while RNA remains relatively close to reference. This pattern is consistent with a post-transcriptional or protein-level effect, but it does not establish altered folding or degradation. A direct protein-stability or turnover experiment after controlled expression of reference and Variant C proteins, ideally coupled with variant correction in the native locus, would be highly informative.

The evidence does not justify describing either variant as pathogenic, benign or adaptive, because no organismal phenotype or fitness evidence is supplied. Interpretation is strongest when mechanistic plausibility, molecular association, evolutionary constraint and direct perturbational evidence are integrated rather than treated as interchangeable forms of proof.
$caseq08b$,
  $caseq08c$
10 marks: Variant R evidence (2), Variant R uncertainty/next experiment (2), Variant C evidence (2), Variant C uncertainty/next experiment (2), appropriately cautious terminology and integrated evidence framework (2).
$caseq08c$,
  $caseq08d$
Calling either variant pathogenic without phenotype evidence; equating conservation with causality; treating molecular association as proof.
$caseq08d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-case-q08';

with mapping(question_slug,section_label,marks_override,sort_order) as (
  values
('bioinf-ug-101-assessment-case-q01','Case Part 1 · Variant classification',6,10),
('bioinf-ug-101-assessment-case-q02','Case Part 2 · Regulatory evidence',8,20),
('bioinf-ug-101-assessment-case-q03','Case Part 3 · Coding consequence',8,30),
('bioinf-ug-101-assessment-case-q04','Case Part 4 · Genotype and inheritance language',8,40),
('bioinf-ug-101-assessment-case-q05','Case Part 5 · Evolutionary interpretation',10,50),
('bioinf-ug-101-assessment-case-q06','Case Part 6 · Population processes',10,60),
('bioinf-ug-101-assessment-case-q07','Case Part 7 · Causal experiments',10,70),
('bioinf-ug-101-assessment-case-q08','Case Part 8 · Integrated synthesis',10,80)
)
insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  m.section_label,
  true,
  m.marks_override,
  m.sort_order
from mapping m
join public.academic_questions q on q.slug=m.question_slug
join public.academic_course_assessments a
  on a.title='Mutation & Gene Regulation Case Study'
 and a.assessment_type='case_study'
join public.academic_courses c
  on c.id=a.course_id
 and c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
 and c.code='BIOINF-UG-101';


do $verify$
declare
  v_assessment_id uuid;
  v_questions integer;
  v_hints integer;
  v_solutions integer;
  v_mappings integer;
  v_marks numeric;
  v_minutes integer;
  v_non_draft integer;
  v_missing_solution integer;
begin
  select a.id into v_assessment_id
  from public.academic_course_assessments a
  join public.academic_courses c on c.id=a.course_id
  where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and c.code='BIOINF-UG-101'
    and a.title='Mutation & Gene Regulation Case Study'
    and a.assessment_type='case_study';

  select count(*), coalesce(sum(marks),0), coalesce(sum(estimated_minutes),0)
  into v_questions,v_marks,v_minutes
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-case-q%';

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'bioinf-ug-101-assessment-case-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'bioinf-ug-101-assessment-case-q%';

  select count(*) into v_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_non_draft
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-case-q%'
    and lifecycle_status<>'draft';

  select count(*) into v_missing_solution
  from public.academic_questions q
  where q.slug like 'bioinf-ug-101-assessment-case-q%'
    and not exists (
      select 1
      from public.academic_question_solutions s
      where s.question_id=q.id
    );

  if v_questions<>8
     or v_marks<>70
     or v_minutes<>180
     or v_hints<>16
     or v_solutions<>8
     or v_mappings<>8
     or v_non_draft<>0
     or v_missing_solution<>0
  then
    raise exception
      'BIOINF Assessment 06 verification failed: questions=%, marks=%, minutes=%, hints=%, solutions=%, mappings=%, non_draft=%, missing_solution=%',
      v_questions,v_marks,v_minutes,v_hints,v_solutions,v_mappings,v_non_draft,v_missing_solution;
  end if;

  select coalesce(sum(marks_override),0)
  into v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_marks<>70 then
    raise exception 'BIOINF Assessment 06 mapped marks must equal 70; got %',v_marks;
  end if;
end;
$verify$;

commit;
