-- ============================================================
-- BIOINF-UG-101 · Assessment 02
-- Problem Set 1: DNA, Genomes & Replication
--
-- 12 original multi-mark questions
-- 60 marks total
-- 150 minutes total estimated time
-- 24 progressive hints
-- 12 canonical solutions with marking guidance
-- 12 assessment mappings
--
-- Draft only. No review/publish/delivery transitions.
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
    and a.title='Problem Set 1: DNA, Genomes & Replication'
    and a.assessment_type='problem_set'
    and a.marks=60
    and a.estimated_minutes=150
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'BIOINF Assessment 02 container not found in expected draft state.';
  end if;

  select count(*) into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'BIOINF Assessment 02 must be empty before install. Existing mappings=%', v_existing_mappings;
  end if;

  select count(*) into v_existing_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-ps1-q%';

  if v_existing_questions<>0 then
    raise exception 'BIOINF Assessment 02 slug namespace is not empty. Existing questions=%', v_existing_questions;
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
'bioinf-ug-101-assessment-ps1-q01',
'Antiparallel complement and reverse complement',
$prompt1$
A DNA strand is

$$
5'-ATGCCGTA-3'.
$$

(a) Write the complementary strand directly beneath it in antiparallel orientation. (b) Write the reverse-complement sequence in standard 5'→3' notation.
$prompt1$,
'short_answer',
2,
'apply',
8,
4,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
2,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q02',
'GC content and duplex stability',
$prompt2$
A 20-base-pair DNA duplex has 12 G·C base pairs and 8 A·T base pairs. (a) Calculate the GC percentage. (b) Explain why a higher GC percentage often—but not always—corresponds to greater duplex thermal stability.
$prompt2$,
'calculation',
3,
'apply',
8,
4,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q03',
'Prokaryotic and eukaryotic genome architecture',
$prompt3$
Compare a typical bacterial genome with a typical eukaryotic nuclear genome. Discuss coding density, operons, introns, repetitive DNA, chromosome organisation and the presence of extra-chromosomal or organellar genomes.
$prompt3$,
'extended_response',
3,
'analyse',
10,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q04',
'Chromatin accessibility and genome function',
$prompt4$
A genomic region becomes more nuclease-accessible after cell differentiation, but the nearest gene shows no detectable increase in RNA abundance. Explain why this observation is not contradictory and give at least three biologically plausible explanations.
$prompt4$,
'interpretation',
4,
'analyse',
10,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q05',
'Centromeres and telomeres',
$prompt5$
Explain the distinct roles of centromeres and telomeres in chromosome stability. Your answer should connect each structure to the molecular problem it solves.
$prompt5$,
'extended_response',
3,
'understand',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q06',
'Replication enzyme failure analysis',
$prompt6$
For each perturbation below, predict the immediate replication problem and briefly justify your answer:

1. Helicase activity is lost.
2. Primase activity is lost.
3. DNA ligase activity is strongly reduced.
4. Topoisomerase activity ahead of the fork is inhibited.
$prompt6$,
'interpretation',
4,
'analyse',
14,
6,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q07',
'Deriving discontinuous synthesis',
$prompt7$
Derive, rather than merely state, why one daughter strand is synthesised continuously and the other discontinuously at a conventional bidirectional replication fork. Your explanation must use strand polarity and polymerase directionality.
$prompt7$,
'extended_response',
4,
'analyse',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q08',
'Error-rate scaling across a genome',
$prompt8$
A haploid genome contains $3\times10^9$ base pairs. Suppose the effective post-proofreading and repair replication error rate is $1\times10^{-10}$ errors per copied base per cell division.

(a) Calculate the expected number of replication errors per copied haploid genome. (b) Interpret why an expected value below 1 does not mean that every replication is error-free.
$prompt8$,
'calculation',
4,
'apply',
14,
6,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q09',
'Matching lesions to repair logic',
$prompt9$
Match each problem to the repair pathway or repair logic most directly associated with it, and explain the match:

1. A base is chemically deaminated but the helix is only locally disturbed.
2. A bulky UV-induced lesion distorts the DNA helix.
3. A replication-generated base mismatch escapes polymerase proofreading.
4. A clean double-strand break occurs.
$prompt9$,
'extended_response',
4,
'analyse',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q10',
'From lesion to fixed mutation',
$prompt10$
A guanine base is oxidatively damaged. Explain two possible molecular outcomes: one in which no mutation remains, and one in which a mutation becomes fixed in the descendant DNA sequence.
$prompt10$,
'interpretation',
4,
'analyse',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q11',
'Homologous recombination: repair and variation',
$prompt11$
Explain how homologous recombination can contribute both to genome stability and to genetic variation. Include one normal biological context and one way recombination can contribute to genome rearrangement.
$prompt11$,
'extended_response',
4,
'analyse',
14,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps1-q12',
'Replication-stress case study',
$prompt12$
A proliferating cell line is exposed to a compound that inhibits topoisomerase activity. Soon afterwards, investigators observe slower replication-fork progression, increased double-strand breaks and a rise in large chromosomal rearrangements.

Construct a mechanistic explanation connecting these observations from the level of DNA topology to genome-scale structural change. Your answer should identify at least one point where repair can restore stability and one point where repair or recombination can itself generate rearrangement.
$prompt12$,
'extended_response',
5,
'evaluate',
24,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 1: DNA, Genomes & Replication. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
);

with hints(question_slug,hint_text,hint_level,sort_order) as (
  values
('bioinf-ug-101-assessment-ps1-q01','First pair A with T and G with C while preserving the aligned antiparallel orientation.',1,10),
('bioinf-ug-101-assessment-ps1-q01','For the reverse complement, take the aligned complement and read it 5''→3''.',2,20),
('bioinf-ug-101-assessment-ps1-q02','GC percentage is the fraction of base pairs that are G·C multiplied by 100.',1,10),
('bioinf-ug-101-assessment-ps1-q02','Do not explain stability using hydrogen-bond count alone; include base stacking and sequence/solution context.',2,20),
('bioinf-ug-101-assessment-ps1-q03','Organise the answer feature-by-feature rather than as two unrelated lists.',1,10),
('bioinf-ug-101-assessment-ps1-q03','Avoid absolutes: some bacteria contain introns and repeats, and some eukaryotes have compact genomes.',2,20),
('bioinf-ug-101-assessment-ps1-q04','Accessibility indicates potential access, not guaranteed transcription.',1,10),
('bioinf-ug-101-assessment-ps1-q04','Consider distal regulation, timing, factor availability and whether the accessible element regulates the nearest gene at all.',2,20),
('bioinf-ug-101-assessment-ps1-q05','Centromeres address chromosome segregation; telomeres address chromosome ends.',1,10),
('bioinf-ug-101-assessment-ps1-q05','For telomeres, distinguish a natural chromosome end from an accidental double-strand break.',2,20),
('bioinf-ug-101-assessment-ps1-q06','Match each enzyme to the physical or chemical problem it solves at the fork.',1,10),
('bioinf-ug-101-assessment-ps1-q06','Think separately about strand separation, primer formation, fragment joining and torsional stress.',2,20),
('bioinf-ug-101-assessment-ps1-q07','Begin with antiparallel parental strands.',1,10),
('bioinf-ug-101-assessment-ps1-q07','DNA polymerase extends only 5''→3'', so ask how each template is oriented relative to fork movement.',2,20),
('bioinf-ug-101-assessment-ps1-q08','Use expected errors = number of copied bases × error probability per base.',1,10),
('bioinf-ug-101-assessment-ps1-q08','An expectation is an average over many replication events, not a statement that fractional errors literally occur in one genome.',2,20),
('bioinf-ug-101-assessment-ps1-q09','Think in terms of what is recognised: abnormal base chemistry, helix distortion, post-replicative mismatch, or broken chromosome continuity.',1,10),
('bioinf-ug-101-assessment-ps1-q09','For a double-strand break, more than one pathway may be possible depending on context.',2,20),
('bioinf-ug-101-assessment-ps1-q10','Distinguish lesion formation, repair, replication and fixation.',1,10),
('bioinf-ug-101-assessment-ps1-q10','A lesion is not automatically equivalent to a mutation.',2,20),
('bioinf-ug-101-assessment-ps1-q11','Use repair and meiosis as distinct contexts.',1,10),
('bioinf-ug-101-assessment-ps1-q11','Recombination between non-allelic repeated sequences can produce abnormal structural outcomes.',2,20),
('bioinf-ug-101-assessment-ps1-q12','Start with torsional stress ahead of an unwinding replication fork.',1,10),
('bioinf-ug-101-assessment-ps1-q12','Then connect fork stalling/collapse to double-strand breaks and finally to repair pathway outcomes.',2,20)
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
  $ps1q01a$
(a) $3'-TACGGCAT-5'$. (b) $5'-TACGGCAT-3'$.
$ps1q01a$,
  $ps1q01b$
Base pairing gives the aligned complementary strand

$$
3'-TACGGCAT-5'.
$$

The reverse complement is the complementary sequence written in the conventional 5'→3' direction:

$$
5'-TACGGCAT-3'.
$$
$ps1q01b$,
  $ps1q01c$
4 marks: 2 for correct aligned complement including polarity; 2 for correct reverse complement in 5'→3' notation.
$ps1q01c$,
  $ps1q01d$
Giving the same sequence for complement and reverse complement without considering orientation; omitting 5'/3' labels.
$ps1q01d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q01';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q02a$
GC content = 60%. Higher GC content often increases stability, but duplex stability also depends on stacking, sequence context, ionic conditions and length.
$ps1q02a$,
  $ps1q02b$
The GC percentage is

$$
\frac{12}{20}\times100=60\%.
$$

G·C-rich duplexes often have higher melting temperatures, but the mechanism is not simply 'three hydrogen bonds versus two'. Base-stacking interactions, nearest-neighbour sequence context, ionic strength, strand concentration and duplex length also contribute.
$ps1q02b$,
  $ps1q02c$
4 marks: 2 for 60%; 2 for a nuanced stability explanation that goes beyond hydrogen-bond counting alone.
$ps1q02c$,
  $ps1q02d$
Reporting 12%; claiming hydrogen bonds are the only determinant of melting temperature.
$ps1q02d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q02';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q03a$
Bacterial genomes are generally compact and coding-dense, often use operons and may carry plasmids; eukaryotic nuclear genomes are generally larger, intron-rich, repeat-rich and organised into multiple chromatinised chromosomes, with separate organellar genomes.
$ps1q03a$,
  $ps1q03b$
Typical bacterial genomes are relatively compact, have high coding density, commonly organise functionally related genes into operons and may include plasmids. Typical eukaryotic nuclear genomes contain multiple linear chromosomes packaged into chromatin, extensive non-coding and repetitive DNA, intron-containing genes and more dispersed regulatory architecture. Eukaryotic cells also contain mitochondrial genomes and, in plants and algae, plastid genomes. These are broad tendencies rather than universal rules.
$ps1q03b$,
  $ps1q03c$
5 marks: coding density (1), operons/introns (1), repetitive/non-coding DNA (1), chromosome/chromatin organisation (1), plasmids or organellar genomes plus appropriate caveat (1).
$ps1q03c$,
  $ps1q03d$
Saying all bacterial genomes are circular; saying eukaryotic genome size directly measures organismal complexity; treating organellar DNA as part of the nuclear genome.
$ps1q03d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q03';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q04a$
Increased accessibility does not guarantee transcription. The region may be poised, may regulate another gene, may lack necessary transcription factors, may act only transiently, or may require additional chromatin/regulatory changes.
$ps1q04a$,
  $ps1q04b$
Chromatin accessibility is evidence that a region is more physically available to proteins, but transcription depends on additional regulatory conditions. The accessible region may be a poised enhancer, may regulate a more distant gene, may not recruit the required transcription factors in this cell state, may act at a different time point, or may require promoter contact and co-activator recruitment. Therefore accessibility and expression are related but not deterministically equivalent.
$ps1q04b$,
  $ps1q04c$
5 marks: 2 for explaining accessibility ≠ expression; 3 for three distinct plausible mechanisms.
$ps1q04c$,
  $ps1q04d$
Assuming nearest-gene assignment is always correct; treating open chromatin as proof of active transcription.
$ps1q04d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q04';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q05a$
Centromeres support kinetochore formation and accurate chromosome segregation; telomeres protect chromosome ends, prevent end-to-end fusion and help solve end-replication problems.
$ps1q05a$,
  $ps1q05b$
Centromeres define chromosomal regions that assemble kinetochores and enable spindle attachment during cell division, helping sister chromatids segregate accurately. Telomeres form specialised terminal structures that protect chromosome ends from being processed as DNA breaks, reduce end-to-end fusion and interact with telomerase or alternative mechanisms that counter incomplete end replication.
$ps1q05b$,
  $ps1q05c$
5 marks: centromere/kinetochore role (2), telomere end protection (2), end-replication or fusion problem (1).
$ps1q05c$,
  $ps1q05d$
Saying centromeres are simply the geometric midpoint of every chromosome; treating telomeres as protein-coding genes.
$ps1q05d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q05';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q06a$
Helicase loss blocks strand separation; primase loss prevents primer formation; ligase loss leaves nicks between fragments; topoisomerase inhibition causes unresolved torsional stress/supercoiling ahead of the fork.
$ps1q06a$,
  $ps1q06b$
Helicase unwinds parental DNA, so its loss prevents efficient fork opening. Primase synthesises primers that provide a 3' hydroxyl for polymerase, so new synthesis cannot initiate normally without it. DNA ligase seals phosphodiester nicks, especially between processed Okazaki fragments, so reduced ligase leaves discontinuities. Topoisomerases relieve overwinding and torsional stress generated by helicase-driven unwinding, so inhibition causes positive supercoiling and fork stalling or breakage.
$ps1q06b$,
  $ps1q06c$
6 marks: approximately 1.5 marks per perturbation for correct predicted defect plus mechanism.
$ps1q06c$,
  $ps1q06d$
Assigning primer synthesis to helicase; saying ligase synthesises Okazaki fragments; saying topoisomerase separates the two strands directly.
$ps1q06d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q06';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q07a$
Because parental strands are antiparallel while DNA polymerase synthesises only 5'→3', one template supports continuous synthesis toward fork movement whereas the opposite template must be copied in repeated 5'→3' segments as new template is exposed.
$ps1q07a$,
  $ps1q07b$
The parental strands are antiparallel. DNA polymerase can add nucleotides only to a 3' end, so new DNA synthesis proceeds 5'→3'. At a fork, the template oriented 3'→5' in the direction of fork movement can be copied continuously. The opposite template is exposed in the opposite orientation, so synthesis must repeatedly restart on newly exposed template, producing Okazaki fragments that are processed and ligated.
$ps1q07b$,
  $ps1q07c$
5 marks: antiparallel templates (1), 5'→3' polymerase rule (1), leading template geometry (1), lagging geometry/repeated priming (1), Okazaki fragment joining (1).
$ps1q07c$,
  $ps1q07d$
Saying the lagging strand is synthesised overall 3'→5'; confusing template direction with daughter-strand synthesis direction.
$ps1q07d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q07';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q08a$
(a) $3\times10^9\times10^{-10}=0.3$ expected errors per copied haploid genome. (b) Across many replications, some genomes may have zero errors and some one or more; the long-run average is 0.3.
$ps1q08a$,
  $ps1q08b$
The expectation is

$$
E(M)=G\mu=(3\times10^9)(1\times10^{-10})=0.3.
$$

This is a long-run mean. A single replicated genome cannot contain 0.3 of a mutation; rather, many replications may produce zero new errors while a smaller fraction produce one or more. The expected value summarises the average count across repeated replication events.
$ps1q08b$,
  $ps1q08c$
6 marks: correct setup (2), correct value 0.3 (2), correct probabilistic interpretation (2).
$ps1q08c$,
  $ps1q08d$
Reporting 30 errors; interpreting 0.3 as '30% of every genome is mutated'; assuming expectation below 1 guarantees zero errors.
$ps1q08d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q08';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q09a$
1 base-excision repair; 2 nucleotide-excision repair; 3 mismatch repair; 4 homologous recombination or end joining depending on context.
$ps1q09a$,
  $ps1q09b$
Base-excision repair removes chemically altered or inappropriate individual bases, making it suitable for many deamination products. Nucleotide-excision repair recognises helix-distorting bulky lesions such as UV photoproducts. Mismatch repair corrects replication-associated mismatches that remain after proofreading. Double-strand breaks can be repaired by homologous recombination when an appropriate homologous template is available or by end-joining pathways, which reconnect DNA ends with different trade-offs in sequence fidelity.
$ps1q09b$,
  $ps1q09c$
5 marks: 1 mark each for the four correct pathway matches, plus 1 mark for recognising context dependence in double-strand-break repair.
$ps1q09c$,
  $ps1q09d$
Assigning bulky UV lesions to mismatch repair; assuming homologous recombination is always available in every cell-cycle phase.
$ps1q09d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q09';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q10a$
If repair restores the original guanine before replication, no mutation remains. If the lesion persists and causes mispairing during replication, a sequence change can become fixed after subsequent copying.
$ps1q10a$,
  $ps1q10b$
Oxidative damage creates a chemical lesion. If a repair pathway recognises and replaces the damaged base using the intact complementary strand as information before replication, the original sequence is restored. If the lesion persists into replication and promotes misincorporation, the daughter molecule may contain a mismatched base. After another round of replication, that altered base pair can become a stable sequence change—a fixed mutation.
$ps1q10b$,
  $ps1q10c$
5 marks: lesion vs mutation distinction (1), successful repair path (2), misreplication/fixation path (2).
$ps1q10c$,
  $ps1q10d$
Calling the initial chemical lesion itself a fixed mutation; omitting replication from the fixation mechanism.
$ps1q10d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q10';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q11a$
Homologous recombination can accurately repair DNA using homologous sequence and also generates meiotic crossover variation; recombination between misaligned or non-allelic repeats can cause deletions, duplications or other rearrangements.
$ps1q11a$,
  $ps1q11b$
Homologous recombination promotes genome stability when a damaged DNA molecule uses a homologous template to restore missing or broken sequence with relatively high fidelity. During meiosis, crossover between homologous chromosomes reshuffles parental haplotypes and generates genetic variation. If similar repeated sequences align incorrectly, non-allelic homologous recombination can instead generate structural rearrangements such as deletions, duplications or inversions.
$ps1q11b$,
  $ps1q11c$
5 marks: repair/stability role (2), meiotic variation role (1), abnormal rearrangement mechanism (2).
$ps1q11c$,
  $ps1q11d$
Treating all recombination as harmful; assuming crossover changes the DNA sequence at every nucleotide involved.
$ps1q11d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q11';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps1q12a$
Topoisomerase inhibition allows torsional stress and positive supercoiling to accumulate ahead of forks, slowing or stalling replication. Persistent stress can promote fork collapse and double-strand breaks. Accurate homologous repair may restore continuity, whereas misrepair or recombination between inappropriate homologous/repetitive sequences can generate large rearrangements.
$ps1q12a$,
  $ps1q12b$
Helicase-driven unwinding changes DNA topology and creates torsional stress ahead of the replication fork. Topoisomerases normally resolve this stress by transiently breaking and resealing DNA. Inhibition therefore allows overwinding and positive supercoiling to accumulate, mechanically opposing fork movement. Prolonged stalling can destabilise replication intermediates and promote fork collapse, producing one-ended or two-ended double-strand breaks. If an appropriate homologous template is available, homologous recombination can restart or repair the damaged fork and preserve genome integrity. However, end joining can reconnect incorrect ends, and recombination between repeated non-allelic sequences can create deletions, duplications, inversions or translocations. Thus the same repair systems that preserve chromosome continuity can generate structural variation when partner choice or end joining is incorrect.
$ps1q12b$,
  $ps1q12c$
5 marks: topology/topoisomerase link (1), fork slowing/stalling (1), collapse/DSB formation (1), accurate repair route (1), rearrangement-generating misrepair/recombination route (1).
$ps1q12c$,
  $ps1q12d$
Saying topoisomerase directly synthesises DNA; treating all double-strand-break repair as error-free; skipping the causal link from topology to fork failure.
$ps1q12d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps1-q12';

with mapping(question_slug,section_label,marks_override,sort_order) as (
  values
('bioinf-ug-101-assessment-ps1-q01','DNA structure',4,10),
('bioinf-ug-101-assessment-ps1-q02','DNA stability',4,20),
('bioinf-ug-101-assessment-ps1-q03','Genome organisation',5,30),
('bioinf-ug-101-assessment-ps1-q04','Chromosomes & chromatin',5,40),
('bioinf-ug-101-assessment-ps1-q05','Chromosome stability',5,50),
('bioinf-ug-101-assessment-ps1-q06','Replication fork',6,60),
('bioinf-ug-101-assessment-ps1-q07','Leading & lagging synthesis',5,70),
('bioinf-ug-101-assessment-ps1-q08','Replication fidelity',6,80),
('bioinf-ug-101-assessment-ps1-q09','DNA repair',5,90),
('bioinf-ug-101-assessment-ps1-q10','DNA damage & mutation',5,100),
('bioinf-ug-101-assessment-ps1-q11','Recombination',5,110),
('bioinf-ug-101-assessment-ps1-q12','Integrated problem',5,120)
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
  on a.title='Problem Set 1: DNA, Genomes & Replication'
 and a.assessment_type='problem_set'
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
    and a.title='Problem Set 1: DNA, Genomes & Replication'
    and a.assessment_type='problem_set';

  select count(*), coalesce(sum(marks),0), coalesce(sum(estimated_minutes),0)
  into v_questions,v_marks,v_minutes
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-ps1-q%';

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'bioinf-ug-101-assessment-ps1-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'bioinf-ug-101-assessment-ps1-q%';

  select count(*) into v_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_non_draft
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-ps1-q%'
    and lifecycle_status<>'draft';

  select count(*) into v_missing_solution
  from public.academic_questions q
  where q.slug like 'bioinf-ug-101-assessment-ps1-q%'
    and not exists (
      select 1
      from public.academic_question_solutions s
      where s.question_id=q.id
    );

  if v_questions<>12
     or v_marks<>60
     or v_minutes<>150
     or v_hints<>24
     or v_solutions<>12
     or v_mappings<>12
     or v_non_draft<>0
     or v_missing_solution<>0
  then
    raise exception
      'BIOINF Assessment 02 verification failed: questions=%, marks=%, minutes=%, hints=%, solutions=%, mappings=%, non_draft=%, missing_solution=%',
      v_questions,v_marks,v_minutes,v_hints,v_solutions,v_mappings,v_non_draft,v_missing_solution;
  end if;

  select coalesce(sum(marks_override),0)
  into v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_marks<>60 then
    raise exception 'BIOINF Assessment 02 mapped marks must equal 60; got %',v_marks;
  end if;
end;
$verify$;

commit;
