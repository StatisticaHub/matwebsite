-- ============================================================
-- BIOINF-UG-101 · Assessment 07
-- Final Examination
--
-- 12 original full-course questions
-- Section A: 6 x 5 marks  = 30
-- Section B: 4 x 10 marks = 40
-- Section C: 2 x 15 marks = 30
-- Total: 100 marks
-- Total estimated time: 180 minutes
-- 24 progressive hints
-- 12 canonical solutions with marking guidance
--
-- Draft only. No review/publish/delivery transitions.
-- Scope: Lessons 1-42 / Modules M01-M08.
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
    and a.title='Final Examination'
    and a.assessment_type='final_exam'
    and a.marks=100
    and a.estimated_minutes=180
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'BIOINF Assessment 07 final-exam container not found in expected draft state.';
  end if;

  select count(*) into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'BIOINF Assessment 07 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*) into v_existing_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-final-q%';

  if v_existing_questions<>0 then
    raise exception 'BIOINF Assessment 07 slug namespace is not empty. Existing questions=%',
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
'bioinf-ug-101-assessment-final-q01',
'Molecular interactions and biological stability',
$prompt1$
Explain how **hydrogen bonding**, the **hydrophobic effect** and **electrostatic interactions** can each contribute to biological macromolecular structure or stability. Give one concrete example for each and avoid treating any single interaction as universally dominant.
$prompt1$,
'short_answer',
3,
'understand',
8,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q02',
'DNA orientation, complementarity and GC content',
$prompt2$
For the DNA strand

$$
5'-ACGTTGCAAGGC-3',
$$

(a) write the complementary strand directly beneath it in antiparallel orientation,  
(b) write the reverse complement in 5'→3' orientation, and  
(c) calculate the GC percentage of the original strand.
$prompt2$,
'calculation',
3,
'apply',
8,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q03',
'Replication error, DNA damage and repair',
$prompt3$
A DNA polymerase inserts the wrong nucleotide during replication. Later, a UV-induced bulky lesion forms elsewhere in the genome.

State the most relevant correction/repair logic for each event and explain why a DNA lesion is not automatically a mutation.
$prompt3$,
'interpretation',
4,
'analyse',
8,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q04',
'Gene structure, splicing and mature RNA',
$prompt4$
Distinguish **gene**, **exon**, **intron**, **mature transcript**, **UTR** and **CDS** in a typical eukaryotic protein-coding locus. Include one statement explaining why an exon is not synonymous with translated sequence.
$prompt4$,
'short_answer',
4,
'analyse',
8,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q05',
'Reading frame, translation and protein interpretation',
$prompt5$
A coding DNA sequence is

$$
5'-ATG\;AAA\;GGC\;TTC\;TAA-3'.
$$

(a) write the mRNA,  
(b) translate the peptide, and  
(c) explain why finding this ORF in genomic sequence is not, by itself, proof that a stable functional protein is produced.
$prompt5$,
'calculation',
4,
'apply',
8,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q06',
'Layered gene regulation and epigenetic evidence',
$prompt6$
A gene shows lower transcription in cell type B than in cell type A. Cell type B also has lower promoter accessibility and higher promoter DNA methylation.

Give a biologically careful interpretation of these observations. Explain why the measurements are compatible with repression but do not, on their own, establish that DNA methylation caused the transcriptional decrease.
$prompt6$,
'interpretation',
4,
'analyse',
8,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q07',
'Variant classes and molecular consequences',
$prompt7$
Compare the possible molecular consequences of a synonymous substitution, missense substitution, nonsense substitution, 1-nt coding deletion, 6-nt coding deletion and distal regulatory substitution. Distinguish **variant class** from **functional consequence**.
$prompt7$,
'extended_response',
4,
'analyse',
20,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q08',
'Homology, conservation and evolutionary inference',
$prompt8$
Explain **homology**, **orthology**, **paralogy** and **sequence conservation**. Then describe what strong cross-species conservation can and cannot tell you about molecular function. Include why the phrase '75% homology' is inappropriate.
$prompt8$,
'extended_response',
4,
'analyse',
20,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q09',
'PCR, controls and experimental interpretation',
$prompt9$
A qPCR experiment compares expression of gene X between control and treated biological samples.

Describe an appropriate experimental logic including biological replicates, technical replicates, a negative control, a positive or process control, a reference/normalisation strategy, and one source of bias that replication alone cannot fix.

Explain why three technical replicates from one biological sample do not equal three independent biological replicates.
$prompt9$,
'extended_response',
4,
'analyse',
20,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q10',
'Sequencing quality and the path from molecule to data',
$prompt10$
A sequencing instrument assigns a base call a Phred score of $Q=30$.

(a) Using

$$
Q=-10\log_{10}(P_e),
$$

calculate the estimated error probability and percent error.

(b) Trace, at a high conceptual level, how a biological DNA or RNA molecule becomes a digital sequence observation. Include at least three points where technical or biological variation can enter.
$prompt10$,
'calculation',
4,
'analyse',
20,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q11',
'From regulatory variant to molecular phenotype',
$prompt11$
A eukaryotic gene **GENE-A** is expressed at lower levels in one cell population. Compared with reference cells, the population shows:

- one single-nucleotide substitution in an enhancer,
- lower enhancer accessibility,
- reduced transcription-factor occupancy,
- higher local DNA methylation,
- lower mature mRNA,
- lower protein abundance.

Construct a rigorous interpretation.

Your answer must separate DNA-level, chromatin-level, RNA-level and protein-level observations; give at least three plausible causal models; explain why the enhancer substitution is not yet proven causal; propose at least four complementary experiments or measurements; and state what outcome from a direct editing/rescue experiment would be especially persuasive.
$prompt11$,
'extended_response',
5,
'evaluate',
26,
15,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-final-q12',
'From biological question to bioinformatics-ready dataset',
$prompt12$
You are asked to design the molecular and data-generation logic for a study testing whether a treatment changes expression of a target gene in human cells.

Trace the study from biological question to a **bioinformatics-ready dataset**.

Your answer must include experimental units and biological replication; treatment and control design; sample collection and molecular extraction; an appropriate RNA measurement strategy; technical controls and major sources of variation; metadata that must accompany the molecular data; the distinction between raw molecular observations and later computational/statistical interpretation; and at least two quality checks before biological conclusions are made.

Do not describe a full downstream RNA-seq pipeline; focus on the biological and experimental foundations needed before such analysis.
$prompt12$,
'extended_response',
5,
'evaluate',
26,
15,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Final Examination. Human academic review required before approval/publication.',
'Draft final-exam item. Validate biological accuracy, full-course coverage, exam timing, difficulty, mark allocation, marking guidance and accessibility before approval.',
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
('bioinf-ug-101-assessment-final-q01','Use DNA base pairing, protein core formation and charged-group interactions as possible examples.',1,10),
('bioinf-ug-101-assessment-final-q01','Macromolecular stability usually reflects several interaction classes acting together.',2,20),
('bioinf-ug-101-assessment-final-q02','First construct the antiparallel complement, then reverse it for a 5''→3'' reverse complement.',1,10),
('bioinf-ug-101-assessment-final-q02','Count G and C bases and divide by total sequence length.',2,20),
('bioinf-ug-101-assessment-final-q03','Think proofreading/mismatch repair versus nucleotide-excision repair.',1,10),
('bioinf-ug-101-assessment-final-q03','A lesion can be removed before a permanent sequence change is fixed.',2,20),
('bioinf-ug-101-assessment-final-q04','Some exonic sequence can be untranslated.',1,10),
('bioinf-ug-101-assessment-final-q04','The mature transcript is an RNA product; the gene is a genomic entity.',2,20),
('bioinf-ug-101-assessment-final-q05','For coding DNA, replace T with U to obtain mRNA.',1,10),
('bioinf-ug-101-assessment-final-q05','ORF evidence is sequence-based; stable protein production requires additional biological evidence.',2,20),
('bioinf-ug-101-assessment-final-q06','Association between methylation and expression does not reveal causal direction.',1,10),
('bioinf-ug-101-assessment-final-q06','Chromatin accessibility, transcription-factor occupancy and methylation can influence one another.',2,20),
('bioinf-ug-101-assessment-final-q07','Use reading-frame logic for coding indels.',1,10),
('bioinf-ug-101-assessment-final-q07','Even synonymous and non-coding variants can have effects in some contexts.',2,20),
('bioinf-ug-101-assessment-final-q08','Homology is shared ancestry; orthology and paralogy are subtypes based on evolutionary history.',1,10),
('bioinf-ug-101-assessment-final-q08','Percentage identity or similarity can be quantified; homology itself is not a percentage.',2,20),
('bioinf-ug-101-assessment-final-q09','Biological replicates represent independent biological units; technical replicates repeat measurement of the same unit.',1,10),
('bioinf-ug-101-assessment-final-q09','Controls and normalisation address different problems.',2,20),
('bioinf-ug-101-assessment-final-q10','Rearrange to $P_e=10^{-Q/10}$.',1,10),
('bioinf-ug-101-assessment-final-q10','Think sample collection, extraction/library preparation, amplification, sequencing chemistry and base calling.',2,20),
('bioinf-ug-101-assessment-final-q11','Avoid collapsing correlated regulatory measurements into a single proven chain.',1,10),
('bioinf-ug-101-assessment-final-q11','Direct introduction or correction of the sequence variant is stronger than observing naturally co-occurring differences.',2,20),
('bioinf-ug-101-assessment-final-q12','A useful dataset needs both molecular measurements and metadata describing how the samples were generated.',1,10),
('bioinf-ug-101-assessment-final-q12','Separate generating reliable observations from later statistical inference.',2,20)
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
  $finalq01a$
Hydrogen bonds support directional molecular recognition such as base pairing; the hydrophobic effect drives non-polar groups away from water, helping form protein cores and membranes; electrostatic interactions act between charged groups and are strongly environment-dependent.
$finalq01a$,
  $finalq01b$
Hydrogen bonds provide directional interactions, for example between complementary DNA bases and within protein secondary structure. The hydrophobic effect favours burial or clustering of non-polar groups away from water, contributing to protein-core formation and membrane assembly. Electrostatic interactions occur between charged groups, for example oppositely charged amino-acid side chains, and depend strongly on distance, solvent and ionic conditions.

Biological structure is usually stabilised by the combined effects of many interactions rather than by one universally dominant force.
$finalq01b$,
  $finalq01c$
5 marks: hydrogen-bond explanation/example (1), hydrophobic-effect explanation/example (1), electrostatic explanation/example (1), recognition of environmental/context dependence (1), explicit multi-interaction synthesis (1).
$finalq01c$,
  $finalq01d$
Equating hydrogen bonds with the only source of DNA stability; describing the hydrophobic effect as a covalent bond; treating all electrostatic interactions as equally strong in every environment.
$finalq01d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q01';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq02a$
Complement: $3'-TGCAACGTTCCG-5'$. Reverse complement: $5'-GCCTTGCAACGT-3'$. GC content = 50%.
$finalq02a$,
  $finalq02b$
The complementary antiparallel strand is

$$
3'-TGCAACGTTCCG-5'.
$$

Writing that complementary strand in the conventional 5'→3' orientation gives

$$
5'-GCCTTGCAACGT-3'.
$$

There are 6 G/C bases among 12 total bases, so the GC percentage is

$$
\frac{6}{12}\times100=50\%.
$$
$finalq02b$,
  $finalq02c$
5 marks: correct aligned complement (1), correct polarity (1), correct reverse complement (1), correct GC count/setup (1), 50% result (1).
$finalq02c$,
  $finalq02d$
Giving the same answer for complement and reverse complement; omitting polarity; using the paired-duplex length as denominator.
$finalq02d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q02';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq03a$
Replication misincorporation is addressed by proofreading and/or mismatch repair; a bulky UV lesion is a typical substrate for nucleotide-excision repair. DNA damage is a chemical/structural abnormality and becomes a mutation only if converted into a stable sequence change.
$finalq03a$,
  $finalq03b$
Polymerase proofreading can remove an immediately misincorporated base, while mismatch repair can correct mismatches that escape proofreading. A bulky UV-induced helix-distorting lesion is handled by nucleotide-excision repair. DNA damage describes a chemical or structural abnormality; if it is accurately repaired, no mutation results. A mutation is a stable sequence alteration that has become fixed.
$finalq03b$,
  $finalq03c$
5 marks: proofreading/mismatch logic (2), nucleotide-excision repair (1), damage definition (1), mutation/fixation distinction (1).
$finalq03c$,
  $finalq03d$
Calling every DNA lesion a mutation; assigning bulky UV damage to mismatch repair.
$finalq03d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q03';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq04a$
A gene is the genomic locus; exons are sequences retained in a mature transcript, introns are removed during splicing, UTRs are untranslated exonic regions, the mature transcript is the processed RNA, and the CDS is the translated portion. Therefore not all exon sequence is CDS.
$finalq04a$,
  $finalq04b$
A gene is the genomic locus that gives rise to one or more RNA products and includes transcribed structure plus associated regulatory context. Exons are transcript segments retained after splicing, whereas introns are removed from the pre-mRNA. The mature transcript is the processed RNA product. UTRs are exonic regions present in mature mRNA but not translated. The CDS is specifically the portion translated into protein. Therefore exon and CDS are not synonyms.
$finalq04b$,
  $finalq04c$
5 marks: gene/transcript distinction (1), exon/intron distinction (1), mature transcript (1), UTR/CDS distinction (1), explicit exon ≠ translated-sequence statement (1).
$finalq04c$,
  $finalq04d$
Saying all exons are translated; saying introns are deleted from genomic DNA during RNA processing.
$finalq04d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q04';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq05a$
mRNA: $5'-AUG\;AAA\;GGC\;UUC\;UAA-3'$. Peptide: Met-Lys-Gly-Phe. An ORF establishes coding potential, not expression, translation, stability or function.
$finalq05a$,
  $finalq05b$
The mRNA is

$$
5'-AUG\;AAA\;GGC\;UUC\;UAA-3'.
$$

Translation gives Met-Lys-Gly-Phe, followed by termination at UAA.

An ORF is a sequence-defined feature. Demonstrating a biologically used CDS or stable functional protein generally requires supporting evidence such as transcript structure, conservation, translation evidence, protein detection, localisation or functional validation.
$finalq05b$,
  $finalq05c$
5 marks: correct mRNA (1), correct peptide (2), ORF-versus-CDS/protein distinction (1), one appropriate evidence example (1).
$finalq05c$,
  $finalq05d$
Translating the stop codon as an amino acid; equating any ORF with a validated gene product.
$finalq05d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q05';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq06a$
The pattern is consistent with a less active regulatory state in cell type B, but cross-sectional association cannot determine whether methylation caused repression, followed repression, or changed alongside another regulatory process.
$finalq06a$,
  $finalq06b$
Lower accessibility, higher methylation and lower transcription are mutually consistent with a less active promoter state. However, the measurements do not determine causal order. Increased methylation could contribute to reduced accessibility or factor binding, but reduced transcriptional activity could also permit or accompany methylation, or both could arise from another regulatory change. Direct perturbation or time-resolved evidence is required for stronger causal inference.
$finalq06b$,
  $finalq06c$
5 marks: correct integrated interpretation (2), clear association-versus-causation distinction (1), at least one alternative causal ordering (1), need for perturbational/time-resolved evidence (1).
$finalq06c$,
  $finalq06d$
Saying methylation always switches genes off; claiming causality from correlated measurements.
$finalq06d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q06';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq07a$
The classes differ in immediate sequence consequence, but no class alone determines functional impact. A 1-nt coding deletion usually frameshifts, whereas a 6-nt coding deletion preserves frame; regulatory variants can alter expression without changing protein sequence.
$finalq07a$,
  $finalq07b$
A synonymous substitution changes a codon without changing the encoded amino acid, although RNA processing, stability or translation can still be affected. A missense substitution changes one amino acid and may or may not alter protein structure/function. A nonsense substitution creates a stop codon and can truncate the protein or trigger RNA surveillance. A 1-nt coding deletion usually changes downstream reading frame, whereas a 6-nt coding deletion removes two codons while preserving frame. A distal regulatory substitution can alter transcription-factor binding or regulatory activity without changing protein sequence. Variant class describes the immediate molecular change; functional consequence requires context and evidence.
$finalq07b$,
  $finalq07c$
10 marks: synonymous (1), missense (1), nonsense (2), 1-nt deletion (2), 6-nt deletion (1), regulatory substitution (1), explicit class-versus-consequence distinction (2).
$finalq07c$,
  $finalq07d$
Calling every synonymous variant harmless; saying every coding deletion frameshifts; assuming non-coding means non-functional.
$finalq07d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q07';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq08a$
Homology denotes shared ancestry; orthologs diverge through speciation and paralogs through duplication. Conservation can indicate functional constraint but does not prove a particular mechanism. Use percentage identity/similarity, not percentage homology.
$finalq08a$,
  $finalq08b$
Homology is an evolutionary relationship indicating common ancestry. Orthologs are homologous sequences separated by speciation, whereas paralogs arise through duplication. Conservation describes retention of sequence or features across evolutionary time and can suggest functional constraint because some changes may be selectively disfavoured. However, conservation does not prove a particular biochemical function, and weak conservation does not automatically imply no function. '75% homology' is inappropriate because homology is not a graded percentage; percentage identity or similarity is the appropriate quantitative description.
$finalq08b$,
  $finalq08c$
10 marks: homology (2), orthology (1), paralogy (1), conservation (2), functional-constraint interpretation (2), limitation/caveat (1), rejection of percentage homology (1).
$finalq08c$,
  $finalq08d$
Using homology as a similarity score; assuming conservation proves exact function; confusing paralogs with orthologs.
$finalq08d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q08';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq09a$
The design needs independent biological replicates, optional technical repeat measurements, appropriate negative/positive controls and justified normalisation. Technical replicates estimate measurement variability but do not increase biological sample size.
$finalq09a$,
  $finalq09b$
Independent biological replicates should come from distinct biological units under each condition. Technical replicates repeat measurement of the same extracted sample or reaction and help assess measurement precision, but they remain dependent observations. A no-template or equivalent negative control can detect contamination, while a positive/process control checks that amplification and workflow components function. A validated reference strategy can support normalisation. Bias from poor sampling, confounding, systematic batch effects or inappropriate sample handling is not removed merely by repeating the same measurement. Therefore three technical replicates from one sample still represent one biological replicate.
$finalq09b$,
  $finalq09c$
10 marks: biological replicates (2), technical replicates (1), negative control (1), positive/process control (1), normalisation (2), bias example (1), explicit pseudoreplication explanation (2).
$finalq09c$,
  $finalq09d$
Counting technical repeats as independent organisms/samples; treating normalisation as a substitute for controls; assuming replication removes systematic bias.
$finalq09d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q09';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq10a$
For Q30, $P_e=10^{-3}=0.001$, or 0.1%. Biological molecules pass through sampling, extraction/library preparation, sequencing chemistry and base calling, with variation possible at each stage.
$finalq10a$,
  $finalq10b$
For Q30,

$$
P_e=10^{-30/10}=10^{-3}=0.001,
$$

so the estimated error percentage is

$$
0.001\times100=0.1\%.
$$

Conceptually, biological material is sampled, nucleic acid is extracted, converted into a sequencing-compatible library, molecules are amplified or otherwise prepared depending on technology, sequencing chemistry generates signals, and software converts those signals into digital base calls with quality scores. Variation can arise from biological heterogeneity, sampling, extraction efficiency, amplification bias, library composition, sequencing chemistry, instrument effects and base-calling uncertainty.
$finalq10b$,
  $finalq10c$
10 marks: correct probability (2), correct percent error (1), coherent molecule-to-digital-data chain (4), three valid sources of variation (3).
$finalq10c$,
  $finalq10d$
Interpreting Q30 as 30% error; treating sequence files as direct unprocessed copies of molecules; ignoring sample/library preparation.
$finalq10d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q10';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq11a$
The data provide convergent evidence for a repressed regulatory state associated with the enhancer substitution, but they do not establish causal order. Direct variant editing/correction plus TF-binding, chromatin, transcription and protein measurements would provide stronger causal evidence.
$finalq11a$,
  $finalq11b$
The enhancer substitution is a DNA-level observation. Accessibility, transcription-factor occupancy and methylation are chromatin/regulatory observations. Mature mRNA and protein abundance are downstream molecular phenotypes. One model is that the substitution directly weakens factor binding, leading to reduced enhancer activity and transcription. A second is that the variant alters chromatin state first, which then reduces factor occupancy. A third is that another regulatory difference drives chromatin and expression changes while the sequence variant is merely associated. Additional possibilities include altered cell state or linked variation. The substitution is not proven causal because all measurements are observational. Stronger evidence would include precise introduction of the variant into reference cells, reciprocal correction in variant cells, direct factor-occupancy assays, accessibility/methylation measurements after editing, nascent-transcription assays, allele-specific expression, reporter experiments and quantitative protein measurements. Particularly persuasive evidence would be reciprocal editing in which introduction recreates the phenotype and correction rescues it in the predicted direction.
$finalq11b$,
  $finalq11c$
15 marks: separation of molecular levels (3), three plausible causal models (3), explanation of why causality is unproven (2), four complementary experiments with purpose (4), persuasive edit/rescue criterion (2), appropriately cautious conclusion (1).
$finalq11c$,
  $finalq11d$
Claiming methylation is necessarily the initiating cause; treating co-occurrence as proof; relying only on a reporter assay; failing to distinguish RNA from protein evidence.
$finalq11d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q11';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $finalq12a$
A bioinformatics-ready dataset requires independent biological units, controlled treatment assignment, documented sample handling, appropriate RNA measurement, technical controls, sequencing/measurement QC and complete metadata linking each digital observation to its biological origin.
$finalq12a$,
  $finalq12b$
The study should begin with clearly defined independent biological units and treatment/control allocation, with enough biological replication to represent biological variability rather than repeated technical measurement. Cells should be collected using a consistent protocol, with RNA extracted under conditions that minimise degradation and batch-related differences. Expression can be measured using a suitable method such as targeted qPCR or RNA sequencing depending on study goals. Technical controls should detect contamination, workflow failure and measurement problems. Important sources of variation include cell-state heterogeneity, extraction efficiency, batch, library preparation, amplification and instrument effects.

The dataset must contain metadata linking each molecular observation to sample identity, treatment, biological replicate, collection time, batch, processing information and relevant technical factors. Raw molecular observations—such as Ct values or sequence reads/base calls—are measurements generated by the assay; statistical and computational interpretation comes later and should not be confused with the measurements themselves. Before biological conclusions, checks should include sample identity/metadata consistency, RNA or library quality, control performance, sequencing/base-call quality where relevant, replicate consistency and evidence of major batch or contamination problems. The goal at this stage is a trustworthy, traceable set of molecular observations with sufficient contextual metadata for later analysis.
$finalq12b$,
  $finalq12c$
15 marks: experimental units/biological replication (2), treatment/control logic (2), collection/extraction (2), RNA measurement strategy (2), controls/variation (2), metadata (2), raw-observation versus analysis distinction (1), at least two QC checks (2).
$finalq12c$,
  $finalq12d$
Counting technical replicates as biological units; omitting metadata; assuming raw sequence files are already interpreted biological results; describing downstream modelling while ignoring experimental design.
$finalq12d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-final-q12';

with mapping(question_slug,section_label,marks_override,sort_order) as (
  values
('bioinf-ug-101-assessment-final-q01','Section A · Core Molecular Foundations',5,10),
('bioinf-ug-101-assessment-final-q02','Section A · Core Molecular Foundations',5,20),
('bioinf-ug-101-assessment-final-q03','Section A · Core Molecular Foundations',5,30),
('bioinf-ug-101-assessment-final-q04','Section A · Core Molecular Foundations',5,40),
('bioinf-ug-101-assessment-final-q05','Section A · Core Molecular Foundations',5,50),
('bioinf-ug-101-assessment-final-q06','Section A · Core Molecular Foundations',5,60),
('bioinf-ug-101-assessment-final-q07','Section B · Variation, Evolution & Molecular Evidence',10,70),
('bioinf-ug-101-assessment-final-q08','Section B · Variation, Evolution & Molecular Evidence',10,80),
('bioinf-ug-101-assessment-final-q09','Section B · Experimental Molecular Biology',10,90),
('bioinf-ug-101-assessment-final-q10','Section B · Experimental Molecular Biology',10,100),
('bioinf-ug-101-assessment-final-q11','Section C · Integrated Molecular Case',15,110),
('bioinf-ug-101-assessment-final-q12','Section C · Integrated Experiment-to-Data Synthesis',15,120)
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
  on a.title='Final Examination'
 and a.assessment_type='final_exam'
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
    and a.title='Final Examination'
    and a.assessment_type='final_exam';

  select count(*), coalesce(sum(marks),0), coalesce(sum(estimated_minutes),0)
  into v_questions,v_marks,v_minutes
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-final-q%';

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'bioinf-ug-101-assessment-final-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'bioinf-ug-101-assessment-final-q%';

  select count(*) into v_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_non_draft
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-final-q%'
    and lifecycle_status<>'draft';

  select count(*) into v_missing_solution
  from public.academic_questions q
  where q.slug like 'bioinf-ug-101-assessment-final-q%'
    and not exists (
      select 1 from public.academic_question_solutions s
      where s.question_id=q.id
    );

  if v_questions<>12
     or v_marks<>100
     or v_minutes<>180
     or v_hints<>24
     or v_solutions<>12
     or v_mappings<>12
     or v_non_draft<>0
     or v_missing_solution<>0
  then
    raise exception
      'BIOINF Assessment 07 verification failed: questions=%, marks=%, minutes=%, hints=%, solutions=%, mappings=%, non_draft=%, missing_solution=%',
      v_questions,v_marks,v_minutes,v_hints,v_solutions,v_mappings,v_non_draft,v_missing_solution;
  end if;

  select coalesce(sum(marks_override),0)
  into v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_marks<>100 then
    raise exception 'BIOINF Assessment 07 mapped marks must equal 100; got %',v_marks;
  end if;
end;
$verify$;

commit;
