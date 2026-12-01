-- ============================================================
-- BIOINF-UG-101 · Assessment 03
-- Problem Set 2: Genes, RNA, Proteins & Regulation
--
-- 14 original multi-mark questions
-- 70 marks total
-- 180 minutes total estimated time
-- 28 progressive hints
-- 14 canonical solutions with marking guidance
-- 14 assessment mappings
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
    and a.title='Problem Set 2: Genes, RNA, Proteins & Regulation'
    and a.assessment_type='problem_set'
    and a.marks=70
    and a.estimated_minutes=180
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'BIOINF Assessment 03 container not found in expected draft state.';
  end if;

  select count(*) into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'BIOINF Assessment 03 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*) into v_existing_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-ps2-q%';

  if v_existing_questions<>0 then
    raise exception 'BIOINF Assessment 03 slug namespace is not empty. Existing questions=%',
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
'bioinf-ug-101-assessment-ps2-q01',
'Gene, transcript, exon and coding sequence',
$prompt1$
A eukaryotic gene contains a promoter, three exons, two introns, a 5' UTR, a coding sequence and a 3' UTR. Explain why the following statement is incorrect: **'The gene is simply the coding sequence, and every exon is translated.'**
$prompt1$,
'short_answer',
3,
'analyse',
10,
4,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q02',
'Motif match, binding and regulatory function',
$prompt2$
A promoter contains a strong match to a transcription-factor binding motif, but ChIP-based evidence shows no detectable binding in the cell type being studied. Give a mechanistic explanation for why the motif can be present without detectable binding, and explain what additional evidence would strengthen a claim of regulatory function.
$prompt2$,
'interpretation',
4,
'analyse',
10,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q03',
'Prokaryotic and eukaryotic transcription systems',
$prompt3$
Compare transcription in bacteria and eukaryotes with respect to RNA polymerase organisation, promoter recognition, transcription-factor requirements, RNA processing and coupling to translation.
$prompt3$,
'extended_response',
4,
'analyse',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q04',
'Tracing a pre-mRNA to mature RNA',
$prompt4$
A primary eukaryotic transcript contains exons E1-E2-E3 separated by introns I1 and I2. Trace the molecular processing steps that typically convert this transcript into a mature protein-coding mRNA, and explain how each major processing step affects RNA fate or function.
$prompt4$,
'extended_response',
4,
'apply',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q05',
'Isoform evidence and interpretation',
$prompt5$
RNA sequencing suggests that one gene produces two transcript isoforms: isoform A contains exons 1-2-3-4, whereas isoform B contains exons 1-3-4. Explain the molecular event that can generate isoform B, and give two reasons why observing transcript isoform B does not automatically prove the existence of a stable, functional protein isoform.
$prompt5$,
'interpretation',
4,
'analyse',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q06',
'Translating a coding sequence',
$prompt6$
Consider the coding DNA strand

$$
5'-ATG\;GAA\;TTC\;TAA-3'.
$$

(a) Write the corresponding mRNA sequence. (b) Identify the codons. (c) Translate the encoded peptide using the standard genetic code. (d) Explain the role of the final codon.
$prompt6$,
'calculation',
4,
'apply',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q07',
'ORF versus validated CDS',
$prompt7$
A genomic sequence contains a long open reading frame beginning with an AUG-equivalent start codon and ending at a stop codon. Explain why this observation alone is not sufficient to prove that the region is a biologically used protein-coding sequence.
$prompt7$,
'interpretation',
4,
'analyse',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q08',
'From amino-acid substitution to structural effect',
$prompt8$
A buried hydrophobic leucine in a globular protein is replaced by a charged aspartate. Explain why this substitution could affect tertiary structure, while also explaining why the molecular consequence cannot be predicted with certainty from this information alone.
$prompt8$,
'extended_response',
4,
'analyse',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q09',
'Domain, motif and active site',
$prompt9$
Distinguish a protein domain, a sequence motif and an active site. Then explain why finding a short motif match in a protein sequence is weaker evidence of function than identifying a well-conserved domain in the correct structural and biological context.
$prompt9$,
'short_answer',
3,
'understand',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q10',
'Protein localisation and turnover case',
$prompt10$
A protein is transcribed and translated at normal levels, but almost none of the mature protein is detected in its expected cellular compartment. Give four mechanistically distinct explanations involving folding, post-translational modification, trafficking/localisation or degradation.
$prompt10$,
'interpretation',
4,
'analyse',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q11',
'Inducible operon logic',
$prompt11$
A bacterial operon encodes enzymes needed only when nutrient X is present. In the absence of X, a repressor binds operator DNA and blocks transcription. X binds the repressor and reduces its DNA affinity. Predict operon expression when X is absent and when X is present, and explain the molecular logic.
$prompt11$,
'extended_response',
4,
'apply',
12,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
'bioinf-ug-101-assessment-ps2-q12',
'Enhancer-promoter communication',
$prompt12$
An enhancer located 80 kb from a gene promoter is deleted. The gene's expression falls strongly in one cell type but is unchanged in another. Explain how the same deletion can have different effects between cell types, and why linear genomic distance alone is insufficient to identify enhancer targets.
$prompt12$,
'interpretation',
5,
'analyse',
14,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps2-q13',
'DNA methylation and causality',
$prompt13$
A study finds that promoter DNA methylation is higher in cells where a gene is expressed at a lower level. Explain three different causal interpretations that are consistent with this association, and propose one type of experiment that would help distinguish correlation from causal regulation.
$prompt13$,
'extended_response',
5,
'evaluate',
18,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
'Draft problem-set item. Validate biological accuracy, notation, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-ps2-q14',
'From regulatory DNA to protein abundance',
$prompt14$
A differentiated cell type shows low abundance of protein P despite an intact protein-coding sequence. Build a mechanistic framework showing how reduced protein abundance could arise at **at least four distinct regulatory levels** between genomic DNA and mature protein. For each level, name one type of experimental measurement that could help localise the defect.
$prompt14$,
'extended_response',
5,
'evaluate',
20,
6,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Problem Set 2: Genes, RNA, Proteins & Regulation. Human academic review required before approval/publication.',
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
('bioinf-ug-101-assessment-ps2-q01','Separate the genomic locus from the mature transcript and from the translated CDS.',1,10),
('bioinf-ug-101-assessment-ps2-q01','Remember that UTR sequence can be exonic without being translated.',2,20),
('bioinf-ug-101-assessment-ps2-q02','A motif is sequence compatibility, not proof of occupancy.',1,10),
('bioinf-ug-101-assessment-ps2-q02','Consider chromatin accessibility, transcription-factor abundance and perturbation evidence.',2,20),
('bioinf-ug-101-assessment-ps2-q03','Organise the comparison around mechanisms, not just lists of named proteins.',1,10),
('bioinf-ug-101-assessment-ps2-q03','The strongest contrast is not ''simple versus complex'' but compartmental and regulatory organisation.',2,20),
('bioinf-ug-101-assessment-ps2-q04','Include 5'' capping, spliceosomal intron removal and 3'' end processing/polyadenylation.',1,10),
('bioinf-ug-101-assessment-ps2-q04','Connect processing to stability, export, translation or transcript structure.',2,20),
('bioinf-ug-101-assessment-ps2-q05','Identify which exon is skipped.',1,10),
('bioinf-ug-101-assessment-ps2-q05','Transcript existence, translation and protein stability are distinct biological questions.',2,20),
('bioinf-ug-101-assessment-ps2-q06','Coding DNA and mRNA have the same sequence except T is replaced by U.',1,10),
('bioinf-ug-101-assessment-ps2-q06','Translation begins at AUG and ends when a stop codon is encountered.',2,20),
('bioinf-ug-101-assessment-ps2-q07','An ORF is a sequence property; a CDS is a biological annotation supported by evidence.',1,10),
('bioinf-ug-101-assessment-ps2-q07','Consider transcription, frame usage, translation and organism-specific context.',2,20),
('bioinf-ug-101-assessment-ps2-q08','Think about the energetic environment of a buried hydrophobic core.',1,10),
('bioinf-ug-101-assessment-ps2-q08','Protein effects depend on local structure, compensating interactions and context.',2,20),
('bioinf-ug-101-assessment-ps2-q09','A domain is generally a larger modular unit; a motif is a shorter recurring pattern; an active site is a functional region where chemistry or binding occurs.',1,10),
('bioinf-ug-101-assessment-ps2-q09','Short patterns can occur by chance.',2,20),
('bioinf-ug-101-assessment-ps2-q10','Normal mRNA and translation do not guarantee normal mature protein abundance at the destination.',1,10),
('bioinf-ug-101-assessment-ps2-q10','Use different stages of the protein lifecycle rather than four versions of the same mechanism.',2,20),
('bioinf-ug-101-assessment-ps2-q11','Follow the causal chain: X → repressor state → operator occupancy → transcription.',1,10),
('bioinf-ug-101-assessment-ps2-q11','Do not describe the repressor as being ''turned into an activator'' unless the mechanism says so.',2,20),
('bioinf-ug-101-assessment-ps2-q12','Regulatory activity depends on transcription factors, chromatin state and three-dimensional contacts.',1,10),
('bioinf-ug-101-assessment-ps2-q12','Enhancers can skip nearby genes and communicate with more distant promoters.',2,20),
('bioinf-ug-101-assessment-ps2-q13','Correlation can reflect methylation causing expression change, expression/chromatin state causing methylation change, or a third process affecting both.',1,10),
('bioinf-ug-101-assessment-ps2-q13','Perturbation is more informative for causality than another cross-sectional correlation.',2,20),
('bioinf-ug-101-assessment-ps2-q14','Think across chromatin/regulatory DNA, transcription, RNA processing/stability, translation, localisation and degradation.',1,10),
('bioinf-ug-101-assessment-ps2-q14','The task is to connect molecular level to an informative measurement, not merely list assays.',2,20)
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
  $ps2q01a$
A gene is a genomic locus that includes transcribed and regulatory features; the CDS is only the translated portion of a mature transcript, and exons can contain untranslated sequence.
$ps2q01a$,
  $ps2q01b$
The gene is broader than its coding sequence. A eukaryotic gene includes a genomic region that can contain promoter and regulatory sequence, exons and introns. After transcription and RNA processing, the mature RNA contains exons but not the removed introns. The coding sequence is the subset of the mature transcript translated into protein. The 5' and 3' UTRs are typically exonic but untranslated, so 'exon' and 'coding sequence' are not synonyms.
$ps2q01b$,
  $ps2q01c$
4 marks: gene ≠ CDS (1); gene can include regulatory/transcribed architecture (1); mature transcript differs from genomic locus because introns are removed (1); exons can include untranslated regions (1).
$ps2q01c$,
  $ps2q01d$
Equating gene, transcript, exon and CDS; saying promoters are translated.
$ps2q01d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q01';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q02a$
Motif presence alone does not establish binding or function; cellular context can prevent occupancy, and functional claims require convergent evidence such as accessibility, binding, expression association or perturbation.
$ps2q02a$,
  $ps2q02b$
A motif match indicates that the DNA sequence is compatible with a transcription factor's binding preference, but occupancy depends on context. The region may be inaccessible in chromatin, the transcription factor may be absent or inactive, cofactors may be missing, or competing proteins may prevent binding. A stronger functional claim would combine evidence such as chromatin accessibility, direct binding, enhancer/promoter activity, expression correlation and perturbation showing that changing the element or factor alters transcription.
$ps2q02b$,
  $ps2q02c$
5 marks: motif ≠ occupancy (1); two plausible contextual reasons for absent binding (2); at least two forms of additional functional evidence (2).
$ps2q02c$,
  $ps2q02d$
Treating motifs as guaranteed active sites; assuming the nearest gene must be the regulatory target.
$ps2q02d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q02';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q03a$
Bacteria typically use a single main RNA polymerase with sigma-factor promoter recognition and can couple transcription to translation; eukaryotes use multiple nuclear RNA polymerases, general and sequence-specific transcription factors, chromatin-regulated initiation and extensive RNA processing before cytoplasmic translation.
$ps2q03a$,
  $ps2q03b$
Bacterial transcription commonly uses one principal RNA polymerase whose promoter recognition is directed by sigma factors. Because there is no nuclear membrane, translation can begin while an mRNA is still being transcribed. Eukaryotic nuclei contain several RNA polymerases with specialised roles, and transcription initiation involves general transcription factors, regulatory factors and chromatin context. Eukaryotic pre-mRNAs are typically capped, spliced and polyadenylated before export and translation. These are typical organisational contrasts rather than absolute rules for every organism.
$ps2q03b$,
  $ps2q03c$
5 marks: polymerase organisation (1), promoter recognition/factors (1), chromatin/regulation (1), RNA processing (1), coupling/compartmentalisation (1).
$ps2q03c$,
  $ps2q03d$
Saying bacteria never process RNA; saying eukaryotes use only one RNA polymerase.
$ps2q03d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q03';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q04a$
The transcript is capped at the 5' end, introns are removed and exons ligated by splicing, and the 3' end is cleaved and polyadenylated; these steps support RNA stability, export, translation and correct mature transcript structure.
$ps2q04a$,
  $ps2q04b$
The nascent pre-mRNA receives a 5' cap, which contributes to protection, processing, export and later translation initiation. The spliceosome recognises splice sites, removes introns I1 and I2 and joins E1-E2-E3. The transcript is cleaved at an appropriate 3' processing site and receives a poly(A) tail, which influences stability, export and translation. Mature transcript identity therefore reflects both the genomic template and post-transcriptional processing.
$ps2q04b$,
  $ps2q04c$
5 marks: 5' cap (1); splicing/intron removal (1); exon ligation (1); 3' cleavage/polyadenylation (1); functional consequence(s) of processing (1).
$ps2q04c$,
  $ps2q04d$
Saying the poly(A) tail is directly encoded as a long run of genomic adenines; saying introns are removed from DNA.
$ps2q04d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q04';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q05a$
Isoform B can arise by exon 2 skipping. A transcript may be non-coding, may contain a premature stop, may be poorly translated or may encode an unstable protein, so transcript evidence alone does not prove a stable functional protein.
$ps2q05a$,
  $ps2q05b$
Isoform B can be generated by alternative splicing in which exon 2 is skipped and exon 1 is joined directly to exon 3. Detecting the mature RNA establishes transcript evidence, but not necessarily a stable protein. The altered transcript may change the reading frame, introduce a premature termination codon, be subject to RNA surveillance, be inefficiently translated, or encode a protein that is rapidly degraded or non-functional.
$ps2q05b$,
  $ps2q05c$
5 marks: exon skipping mechanism (2); two distinct reasons transcript ≠ stable functional protein (2); clear distinction between RNA and protein evidence (1).
$ps2q05c$,
  $ps2q05d$
Saying exon 2 is deleted from genomic DNA; assuming every transcript is translated.
$ps2q05d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q05';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q06a$
mRNA: $5'-AUG\;GAA\;UUC\;UAA-3'$. Peptide: Met-Glu-Phe. UAA is a stop codon and does not encode an amino acid.
$ps2q06a$,
  $ps2q06b$
Because the sequence supplied is the coding strand, the mRNA sequence is

$$
5'-AUG\;GAA\;UUC\;UAA-3'.
$$

The codons are AUG, GAA, UUC and UAA. Under the standard genetic code, AUG encodes methionine, GAA glutamate and UUC phenylalanine. UAA is a termination codon recognised through release-factor-mediated termination rather than by a tRNA carrying an amino acid.
$ps2q06b$,
  $ps2q06c$
5 marks: mRNA sequence (1); correct codon grouping (1); Met-Glu-Phe (2); correct stop-codon interpretation (1).
$ps2q06c$,
  $ps2q06d$
Transcribing the coding strand as its complement; assigning an amino acid to UAA.
$ps2q06d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q06';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q07a$
A long ORF is only a potential coding region. A validated CDS requires biological evidence that the region is transcribed and translated in the relevant frame and context.
$ps2q07a$,
  $ps2q07b$
An ORF is defined by the absence of in-frame stop codons between a potential start and stop. Long ORFs can occur by chance, especially in large genomes. Biological coding annotation requires additional support such as transcript evidence, conserved coding patterns, ribosome occupancy, protein evidence, appropriate start-site context and consistency with gene structure. Therefore ORF and validated CDS are related but not equivalent concepts.
$ps2q07b$,
  $ps2q07c$
5 marks: ORF as sequence-defined potential (2); CDS as biologically supported coding annotation (1); at least two supporting evidence types (2).
$ps2q07c$,
  $ps2q07d$
Treating every long ORF as a gene; confusing genomic strand orientation with translation direction.
$ps2q07d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q07';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q08a$
Introducing a charged residue into a buried hydrophobic core can destabilise folding, but the actual effect depends on local structural context, solvent exposure, compensating interactions and the role of that position.
$ps2q08a$,
  $ps2q08b$
Protein tertiary structure reflects many interactions among amino-acid side chains and the solvent. A buried leucine is compatible with a hydrophobic core, whereas a charged aspartate can be energetically unfavourable if buried without compensating partners. This can destabilise local packing or the global fold. However, the residue may become solvent-exposed after rearrangement, form stabilising ionic interactions or occupy a structurally tolerant site. Sequence change therefore suggests a mechanism but does not determine the phenotype with certainty.
$ps2q08b$,
  $ps2q08c$
5 marks: hydrophobic-core reasoning (2); charged-residue energetic problem (1); at least two contextual reasons prediction is uncertain (2).
$ps2q08c$,
  $ps2q08d$
Claiming every non-conservative substitution destroys the protein; confusing primary and tertiary structure.
$ps2q08d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q08';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q09a$
A domain is a larger modular structural/functional unit, a motif is a shorter recurring pattern, and an active site is a functional region that directly mediates catalysis or binding. Short motif matches can occur by chance and require context.
$ps2q09a$,
  $ps2q09b$
Protein domains are relatively large modular regions that can fold and often carry identifiable structural or functional roles. Sequence motifs are shorter recurring sequence patterns associated with particular molecular properties or interactions. Active sites are specific three-dimensional functional regions that directly bind substrates or perform catalysis. A short motif may appear spuriously, whereas a conserved domain supported by multiple residues, structural organisation and biological context provides stronger functional evidence.
$ps2q09b$,
  $ps2q09c$
5 marks: domain definition (1); motif definition (1); active-site definition (1); chance occurrence/context limitation of motifs (1); why domain-level evidence is stronger (1).
$ps2q09c$,
  $ps2q09d$
Calling every motif a domain; assuming an active site must be a contiguous linear sequence.
$ps2q09d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q09';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q10a$
Possible causes include misfolding and quality-control degradation, failure of a required post-translational modification, defective localisation/targeting signals or transport machinery, and abnormally rapid proteolytic turnover.
$ps2q10a$,
  $ps2q10b$
Normal transcription and translation establish only early steps of protein production. The protein could misfold and be retained or degraded by quality-control systems; a required post-translational modification could fail, preventing maturation or interaction; a targeting signal or trafficking machinery could be defective, causing mislocalisation; or degradation could be accelerated by altered ubiquitination, protease activity or organelle-specific turnover. Each mechanism can lower mature protein abundance in the expected compartment without reducing transcript production.
$ps2q10b$,
  $ps2q10c$
5 marks: four mechanistically distinct explanations (4); explicit recognition that normal RNA/translation does not guarantee normal localisation/abundance (1).
$ps2q10c$,
  $ps2q10d$
Giving four transcriptional explanations despite the stated normal transcript level; treating localisation and degradation as the same process.
$ps2q10d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q10';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q11a$
Without X, repressor occupancy is high and transcription is low. With X, repressor binding is reduced, operator occupancy falls and transcription increases.
$ps2q11a$,
  $ps2q11b$
In the absence of X, the repressor binds the operator and interferes with productive transcription, so expression is low. When X is present, it binds the repressor and changes its regulatory state such that DNA affinity falls. The operator is therefore more often unoccupied, allowing RNA polymerase to transcribe the operon. The system links environmental nutrient availability to coordinated expression of genes required to use that nutrient.
$ps2q11b$,
  $ps2q11c$
5 marks: absent-X prediction (1); present-X prediction (1); repressor/operator mechanism (2); environmental-response logic (1).
$ps2q11c$,
  $ps2q11d$
Saying X directly binds RNA polymerase when not stated; saying induction requires a DNA sequence change.
$ps2q11d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q11';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q12a$
Enhancer activity is cell-type dependent because regulatory factors, chromatin accessibility and 3D contacts differ. Linear distance alone cannot establish target identity because chromatin looping and domain architecture determine regulatory communication.
$ps2q12a$,
  $ps2q12b$
A distal enhancer functions only in contexts where it is accessible, bound by appropriate regulatory factors and able to communicate with a compatible promoter. These conditions can differ between cell types, so deleting the same element can strongly affect expression in one context and have little effect in another. Genomic distance is not sufficient to assign targets because enhancers can bypass nearby promoters and act through three-dimensional chromatin contacts within regulatory domains.
$ps2q12b$,
  $ps2q12c$
5 marks: cell-type-specific factor/accessibility logic (2); 3D enhancer-promoter communication (1); linear distance limitation (1); target assignment/context conclusion (1).
$ps2q12c$,
  $ps2q12d$
Assuming the nearest gene must be the target; treating enhancers as universally active once present in the genome.
$ps2q12d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q12';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q13a$
Higher methylation could contribute to repression, could arise as a consequence of an already repressed chromatin state, or both variables could be driven by another regulatory process. Targeted perturbation of methylation or its machinery with measurement of expression can test causality.
$ps2q13a$,
  $ps2q13b$
One interpretation is that methylation at relevant promoter sites contributes mechanistically to reduced transcription. A second is reverse direction: transcriptional shutdown and chromatin reorganisation could create conditions that favour methylation, making methylation partly a consequence. A third is confounding or coordinated regulation, where another factor—such as cell state, transcription-factor occupancy or chromatin-remodelling activity—changes both methylation and expression. A causal test could use targeted epigenome editing or perturbation of methylation machinery at the locus, followed by measurement of expression while controlling other conditions.
$ps2q13b$,
  $ps2q13c$
5 marks: three distinct causal interpretations (3); suitable perturbational experiment (1); explicit correlation-versus-causation reasoning (1).
$ps2q13c$,
  $ps2q13d$
Claiming methylation always causes silencing; assuming every methylated promoter behaves identically in every context.
$ps2q13d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q13';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $ps2q14a$
Low protein abundance can arise through chromatin/regulatory repression, reduced transcription, altered RNA processing or stability, reduced translation, failed maturation/localisation or increased degradation. Measurements should be matched to each level.
$ps2q14a$,
  $ps2q14b$
A regulatory defect can occur at multiple layers. First, promoter/enhancer inaccessibility or altered regulatory-factor occupancy can reduce transcriptional competence; chromatin-accessibility, methylation or factor-binding assays can test this. Second, transcription initiation or elongation may be reduced; nascent-RNA measurements can distinguish this from post-transcriptional loss. Third, RNA processing or stability may be altered through splicing, 3' processing or decay; isoform-aware RNA measurements and RNA half-life assays are informative. Fourth, translation efficiency may fall despite preserved mRNA abundance; ribosome-associated measurements can test this. Fifth, the protein may misfold, fail modification or be mislocalised; proteomic and localisation assays can examine maturation. Sixth, degradation may be accelerated; protein half-life or turnover measurements can test this. An intact CDS therefore does not imply normal protein abundance because regulation acts across the entire information-flow pathway.
$ps2q14b$,
  $ps2q14c$
6 marks: four distinct regulatory levels with mechanism (4); at least four appropriately matched measurement strategies (1); integrated conclusion that intact CDS does not guarantee normal protein abundance (1).
$ps2q14c$,
  $ps2q14d$
Listing four assays without linking them to mechanisms; restricting regulation to transcription alone; assuming unchanged DNA sequence means unchanged gene expression.
$ps2q14d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-ps2-q14';

with mapping(question_slug,section_label,marks_override,sort_order) as (
  values
('bioinf-ug-101-assessment-ps2-q01','Gene architecture',4,10),
('bioinf-ug-101-assessment-ps2-q02','Promoters & regulatory DNA',5,20),
('bioinf-ug-101-assessment-ps2-q03','Transcription',5,30),
('bioinf-ug-101-assessment-ps2-q04','RNA processing',5,40),
('bioinf-ug-101-assessment-ps2-q05','Alternative splicing',5,50),
('bioinf-ug-101-assessment-ps2-q06','Genetic code & translation',5,60),
('bioinf-ug-101-assessment-ps2-q07','ORFs & coding sequences',5,70),
('bioinf-ug-101-assessment-ps2-q08','Protein structure',5,80),
('bioinf-ug-101-assessment-ps2-q09','Protein domains & motifs',5,90),
('bioinf-ug-101-assessment-ps2-q10','Protein lifecycle',5,100),
('bioinf-ug-101-assessment-ps2-q11','Prokaryotic regulation',5,110),
('bioinf-ug-101-assessment-ps2-q12','Eukaryotic regulation',5,120),
('bioinf-ug-101-assessment-ps2-q13','Epigenetic regulation',5,130),
('bioinf-ug-101-assessment-ps2-q14','Integrated regulation',6,140)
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
  on a.title='Problem Set 2: Genes, RNA, Proteins & Regulation'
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
    and a.title='Problem Set 2: Genes, RNA, Proteins & Regulation'
    and a.assessment_type='problem_set';

  select count(*), coalesce(sum(marks),0), coalesce(sum(estimated_minutes),0)
  into v_questions,v_marks,v_minutes
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-ps2-q%';

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'bioinf-ug-101-assessment-ps2-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'bioinf-ug-101-assessment-ps2-q%';

  select count(*) into v_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_non_draft
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-ps2-q%'
    and lifecycle_status<>'draft';

  select count(*) into v_missing_solution
  from public.academic_questions q
  where q.slug like 'bioinf-ug-101-assessment-ps2-q%'
    and not exists (
      select 1
      from public.academic_question_solutions s
      where s.question_id=q.id
    );

  if v_questions<>14
     or v_marks<>70
     or v_minutes<>180
     or v_hints<>28
     or v_solutions<>14
     or v_mappings<>14
     or v_non_draft<>0
     or v_missing_solution<>0
  then
    raise exception
      'BIOINF Assessment 03 verification failed: questions=%, marks=%, minutes=%, hints=%, solutions=%, mappings=%, non_draft=%, missing_solution=%',
      v_questions,v_marks,v_minutes,v_hints,v_solutions,v_mappings,v_non_draft,v_missing_solution;
  end if;

  select coalesce(sum(marks_override),0)
  into v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_marks<>70 then
    raise exception 'BIOINF Assessment 03 mapped marks must equal 70; got %',v_marks;
  end if;
end;
$verify$;

commit;
