-- ============================================================
-- BIOINF-UG-101 · Assessment 01
-- Molecular Biology Foundations Diagnostic
--
-- 15 original diagnostic questions
-- 40 multiple-choice options
-- 30 progressive hints
-- 15 canonical solutions
-- 15 assessment mappings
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
  where c.code='BIOINF-UG-101'
    and c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and c.lifecycle_status='draft'
    and a.slug='molecular-biology-foundations-diagnostic'
    and a.title='Molecular Biology Foundations Diagnostic'
    and a.assessment_type='diagnostic'
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'BIOINF diagnostic assessment container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'BIOINF diagnostic assessment must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-diag-q%';

  if v_existing_questions<>0 then
    raise exception 'BIOINF diagnostic question slug namespace is not empty. Existing questions=%',
      v_existing_questions;
  end if;
end;
$preflight$;

insert into public.academic_questions
(
  slug,
  title,
  prompt,
  question_type,
  difficulty,
  cognitive_level,
  estimated_minutes,
  marks,
  lifecycle_status,
  source_note,
  review_notes,
  academic_level,
  assessment_mode,
  response_mode,
  rigor_level,
  version_number,
  research_notes,
  authoring_standard
)
values
(
'bioinf-ug-101-assessment-diag-q01',
'Cellular compartment and molecular process',
$q1$
In a typical eukaryotic cell, which compartment is the principal site of chromosomal DNA replication?
$q1$,
'multiple_choice',1,'understand',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',1,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q02',
'Hydrogen bonding and DNA base pairing',
$q2$
Which statement best describes the role of hydrogen bonding in Watson–Crick DNA base pairing?
$q2$,
'multiple_choice',2,'understand',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',2,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q03',
'Complementary strand orientation',
$q3$
A DNA strand is written 5′-AGTCGA-3′. Which is the correctly written complementary strand in antiparallel orientation?
$q3$,
'multiple_choice',2,'apply',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',2,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q04',
'Chromatin and accessibility',
$q4$
Which statement best reflects the relationship between chromatin organisation and gene activity?
$q4$,
'multiple_choice',2,'understand',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',2,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q05',
'Leading and lagging strand logic',
$q5$
Why is one newly synthesised DNA strand produced discontinuously as Okazaki fragments at a replication fork?
$q5$,
'multiple_choice',3,'apply',3,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',3,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q06',
'DNA damage versus mutation',
$q6$
A cytosine base in a cell is chemically damaged, but a repair enzyme restores the original cytosine before DNA replication. Has a mutation necessarily occurred? Explain briefly.
$q6$,
'interpretation',3,'analyse',3,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',3,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q07',
'Gene, exon and coding sequence',
$q7$
Which statement is most accurate for a typical eukaryotic protein-coding gene?
$q7$,
'multiple_choice',2,'understand',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',2,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q08',
'Alternative splicing and isoforms',
$q8$
What is the main consequence of alternative splicing?
$q8$,
'multiple_choice',2,'understand',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',2,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q09',
'Reading-frame consequence of a coding insertion',
$q9$
A 5-nucleotide insertion occurs inside the coding sequence of a transcript. Assuming no compensating change, will it preserve the original reading frame? Explain using the insertion length.
$q9$,
'calculation',3,'apply',3,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',3,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q10',
'Motif evidence versus regulatory function',
$q10$
A promoter contains a sequence that matches a known transcription-factor motif. Is that motif match alone sufficient to prove that the transcription factor binds there and regulates the gene in this cell type? Explain.
$q10$,
'interpretation',4,'analyse',3,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',4,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q11',
'Variant class versus pathogenicity',
$q11$
A single-nucleotide variant changes one amino acid in a protein. Which conclusion is justified from this information alone?
$q11$,
'multiple_choice',3,'analyse',3,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',3,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q12',
'Allele and genotype distinction',
$q12$
In one or two sentences, distinguish an allele from a genotype at a diploid locus.
$q12$,
'short_answer',2,'understand',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',2,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q13',
'Similarity and homology terminology',
$q13$
Two proteins are 78% identical across a well-aligned region and strong evidence supports descent from a common ancestral sequence. Which wording is most precise?
$q13$,
'multiple_choice',3,'understand',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',3,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q14',
'Biological versus technical replication',
$q14$
RNA is extracted once from a single cell culture, and the same RNA preparation is used to create three sequencing libraries. For inference about variation among independently treated cultures, what is the biological sample size represented here?
$q14$,
'multiple_choice',3,'apply',2,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',3,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-diag-q15',
'Phred quality interpretation',
$q15$
A sequencing base has Phred quality score $Q=20$, where

$$
Q=-10\log_{10}(P_e).
$$

What is the corresponding estimated base-call error probability $P_e$?
$q15$,
'calculation',3,'apply',3,1,
'draft','MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Biology Foundations Diagnostic. Human academic review required before approval/publication.','Draft diagnostic item. Validate biological accuracy, terminology, distractor quality, accessibility, marking guidance and delivery conditions before approval.',
'unclassified','single_item','mixed',3,1,null,
'MAT BIOINF-UG-101 Assessment Standard v1'
);

with options(question_slug,option_key,option_text,is_correct,explanation,sort_order) as (
  values
('bioinf-ug-101-assessment-diag-q01','A','Cytosol',false,'Most chromosomal DNA is not replicated in the cytosol.',10),
('bioinf-ug-101-assessment-diag-q01','B','Nucleus',true,'Eukaryotic nuclear chromosomes are replicated in the nucleus.',20),
('bioinf-ug-101-assessment-diag-q01','C','Golgi apparatus',false,'The Golgi modifies and sorts proteins and lipids; it is not the main site of chromosomal DNA replication.',30),
('bioinf-ug-101-assessment-diag-q01','D','Lysosome',false,'Lysosomes are degradative organelles, not sites of chromosomal DNA replication.',40),
('bioinf-ug-101-assessment-diag-q02','A','Hydrogen bonds create the covalent phosphodiester backbone.',false,'The phosphodiester backbone is covalent and chemically distinct from base-pair hydrogen bonding.',10),
('bioinf-ug-101-assessment-diag-q02','B','Hydrogen bonds contribute to complementary recognition between paired bases.',true,'Hydrogen-bond donors and acceptors contribute to specific A–T and G–C pairing.',20),
('bioinf-ug-101-assessment-diag-q02','C','Hydrogen bonds are the only source of DNA duplex stability.',false,'Base stacking and other interactions also contribute substantially to duplex stability.',30),
('bioinf-ug-101-assessment-diag-q02','D','Hydrogen bonds join adjacent nucleotides on the same strand.',false,'Adjacent nucleotides on one strand are connected by phosphodiester bonds.',40),
('bioinf-ug-101-assessment-diag-q03','A','5′-TCAGCT-3′',false,'This gives complementary bases but writes them in the same left-to-right orientation as the original.',10),
('bioinf-ug-101-assessment-diag-q03','B','3′-TCAGCT-5′',true,'This is complementary and antiparallel to 5′-AGTCGA-3′.',20),
('bioinf-ug-101-assessment-diag-q03','C','3′-AGTCGA-5′',false,'This reverses orientation without taking the complementary bases.',30),
('bioinf-ug-101-assessment-diag-q03','D','5′-AGTCGA-3′',false,'This is the original sequence, not its complementary strand.',40),
('bioinf-ug-101-assessment-diag-q04','A','All chromatin is permanently inaccessible to proteins.',false,'Chromatin accessibility is dynamic and context dependent.',10),
('bioinf-ug-101-assessment-diag-q04','B','Chromatin packaging can influence access of regulatory and transcriptional machinery to DNA.',true,'Nucleosome positioning and higher-order chromatin state can alter DNA accessibility.',20),
('bioinf-ug-101-assessment-diag-q04','C','Only DNA sequence, never chromatin state, influences transcription.',false,'Transcription depends on both sequence and regulatory/chromatin context.',30),
('bioinf-ug-101-assessment-diag-q04','D','Open chromatin guarantees that every nearby gene is highly expressed.',false,'Accessibility is evidence of regulatory potential, not a deterministic guarantee of expression.',40),
('bioinf-ug-101-assessment-diag-q05','A','DNA polymerase can synthesise DNA only in the 3′→5′ direction.',false,'DNA polymerase synthesises new DNA 5′→3′.',10),
('bioinf-ug-101-assessment-diag-q05','B','The two template strands are parallel.',false,'The parental DNA strands are antiparallel.',20),
('bioinf-ug-101-assessment-diag-q05','C','DNA polymerase synthesises 5′→3′ while the templates are antiparallel, forcing one strand to be made in segments.',true,'This is the central mechanistic reason for lagging-strand discontinuity.',30),
('bioinf-ug-101-assessment-diag-q05','D','Ligase prevents continuous DNA synthesis on one strand.',false,'Ligase joins fragments after synthesis; it does not cause discontinuous synthesis.',40),
('bioinf-ug-101-assessment-diag-q07','A','Every exon consists entirely of protein-coding sequence.',false,'Exons can contain untranslated regions as well as coding sequence.',10),
('bioinf-ug-101-assessment-diag-q07','B','Introns are always retained in the mature mRNA.',false,'Most introns are removed by splicing in canonical mature mRNAs.',20),
('bioinf-ug-101-assessment-diag-q07','C','A gene can contain exons, introns and untranslated regions, and not every exonic base is part of the coding sequence.',true,'This distinguishes gene structure from CDS.',30),
('bioinf-ug-101-assessment-diag-q07','D','The promoter is translated into the protein product.',false,'Promoters regulate transcription and are not normally part of the translated coding sequence.',40),
('bioinf-ug-101-assessment-diag-q08','A','It changes the genomic DNA sequence in every cell.',false,'Alternative splicing changes RNA processing, not the underlying genomic sequence.',10),
('bioinf-ug-101-assessment-diag-q08','B','It allows one gene to produce different mature transcript isoforms.',true,'Different exon combinations or splice choices can generate distinct mature RNAs.',20),
('bioinf-ug-101-assessment-diag-q08','C','It guarantees that every transcript isoform produces a stable protein.',false,'Some isoforms are non-coding or unstable.',30),
('bioinf-ug-101-assessment-diag-q08','D','It occurs only in prokaryotic operons.',false,'Alternative splicing is especially prominent in eukaryotic RNA processing.',40),
('bioinf-ug-101-assessment-diag-q11','A','The variant is pathogenic.',false,'Missense status alone does not establish pathogenicity.',10),
('bioinf-ug-101-assessment-diag-q11','B','The variant is a missense coding change in the relevant transcript.',true,'A nucleotide change that changes the encoded amino acid is a missense consequence.',20),
('bioinf-ug-101-assessment-diag-q11','C','The protein is completely non-functional.',false,'Functional impact can range from negligible to severe and requires evidence.',30),
('bioinf-ug-101-assessment-diag-q11','D','The variant must have been positively selected.',false,'Molecular consequence does not establish evolutionary history.',40),
('bioinf-ug-101-assessment-diag-q13','A','The proteins are 78% homologous.',false,'Homology is an evolutionary relationship, not a percentage.',10),
('bioinf-ug-101-assessment-diag-q13','B','The proteins show 78% sequence identity and are homologous.',true,'This separates the measured similarity from the inferred evolutionary relationship.',20),
('bioinf-ug-101-assessment-diag-q13','C','The proteins are necessarily orthologs.',false,'Homology does not establish whether divergence followed speciation or duplication.',30),
('bioinf-ug-101-assessment-diag-q13','D','The proteins must have identical functions.',false,'Homologous proteins can diverge functionally.',40),
('bioinf-ug-101-assessment-diag-q14','A','1',true,'All three libraries derive from the same biological culture, so they are technical rather than biological replication.',10),
('bioinf-ug-101-assessment-diag-q14','B','3',false,'Three libraries are three technical preparations, not three independent biological units.',20),
('bioinf-ug-101-assessment-diag-q14','C','6',false,'There are not six independent units in the design.',30),
('bioinf-ug-101-assessment-diag-q14','D','It cannot be smaller than the number of FASTQ files.',false,'File count does not determine biological sample size.',40)
)
insert into public.academic_question_options
(question_id,option_key,option_text,is_correct,explanation,sort_order)
select q.id,o.option_key,o.option_text,o.is_correct,o.explanation,o.sort_order
from options o
join public.academic_questions q on q.slug=o.question_slug;

with hints(question_slug,hint_text,hint_level,sort_order) as (
  values
('bioinf-ug-101-assessment-diag-q01','Identify where eukaryotic chromosomes are physically located.',1,10),
('bioinf-ug-101-assessment-diag-q01','Replication of nuclear chromosomes occurs in the same compartment that houses those chromosomes.',2,20),
('bioinf-ug-101-assessment-diag-q02','Separate interactions between bases across two strands from covalent bonds within one strand.',1,10),
('bioinf-ug-101-assessment-diag-q02','Think about complementarity rather than the sugar–phosphate backbone.',2,20),
('bioinf-ug-101-assessment-diag-q03','Pair A with T and G with C.',1,10),
('bioinf-ug-101-assessment-diag-q03','Keep the two strands antiparallel: if one is 5′→3′ from left to right, the other is 3′→5′.',2,20),
('bioinf-ug-101-assessment-diag-q04','Ask whether DNA packaging can change how easily proteins reach DNA.',1,10),
('bioinf-ug-101-assessment-diag-q04','Avoid deterministic statements such as ''always'' and ''guarantees''.',2,20),
('bioinf-ug-101-assessment-diag-q05','Start with the direction in which DNA polymerase adds nucleotides.',1,10),
('bioinf-ug-101-assessment-diag-q05','Combine polymerase directionality with antiparallel template strands at a moving fork.',2,20),
('bioinf-ug-101-assessment-diag-q06','Distinguish a chemical lesion from a heritable sequence change.',1,10),
('bioinf-ug-101-assessment-diag-q06','Ask whether the nucleotide sequence remained altered after repair and replication.',2,20),
('bioinf-ug-101-assessment-diag-q07','Separate ''exon'' from ''coding sequence''.',1,10),
('bioinf-ug-101-assessment-diag-q07','Remember that 5′ and 3′ UTRs may be exonic but untranslated.',2,20),
('bioinf-ug-101-assessment-diag-q08','Focus on RNA processing after transcription.',1,10),
('bioinf-ug-101-assessment-diag-q08','Ask whether different exon combinations can emerge from one primary transcript.',2,20),
('bioinf-ug-101-assessment-diag-q09','A codon contains three nucleotides.',1,10),
('bioinf-ug-101-assessment-diag-q09','Check the insertion length modulo 3.',2,20),
('bioinf-ug-101-assessment-diag-q10','Separate sequence compatibility from observed molecular binding.',1,10),
('bioinf-ug-101-assessment-diag-q10','Consider chromatin accessibility, cell type, protein abundance and experimental evidence.',2,20),
('bioinf-ug-101-assessment-diag-q11','Classify what changed before inferring biological effect.',1,10),
('bioinf-ug-101-assessment-diag-q11','Amino-acid substitution describes molecular consequence, not clinical significance.',2,20),
('bioinf-ug-101-assessment-diag-q12','One term refers to a sequence state; the other refers to the combination carried by an individual.',1,10),
('bioinf-ug-101-assessment-diag-q12','For alleles A and a, think about A or a versus AA, Aa or aa.',2,20),
('bioinf-ug-101-assessment-diag-q13','Use a percentage for a measurable sequence comparison.',1,10),
('bioinf-ug-101-assessment-diag-q13','Use ''homologous'' for shared ancestry, not as a graded percentage.',2,20),
('bioinf-ug-101-assessment-diag-q14','Count independent biological units, not files or repeated measurements.',1,10),
('bioinf-ug-101-assessment-diag-q14','Ask how many independently cultured and treated samples exist.',2,20),
('bioinf-ug-101-assessment-diag-q15','Rearrange to $P_e=10^{-Q/10}$.',1,10),
('bioinf-ug-101-assessment-diag-q15','Substitute $Q=20$.',2,20)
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
  $diag01a$
Nucleus.
$diag01a$,
  $diag01b$
Eukaryotic nuclear chromosomes reside in the nucleus, and their DNA is replicated there during S phase. Mitochondria also replicate their own genomes, but the question asks about the principal site of chromosomal DNA replication.
$diag01b$,
  $diag01c$
Award credit for identifying the nucleus. A stronger explanation distinguishes nuclear chromosomes from mitochondrial DNA.
$diag01c$,
  $diag01d$
Choosing the cytosol because protein synthesis occurs there; forgetting that mitochondria have a separate genome.
$diag01d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q01';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag02a$
Hydrogen bonds contribute to complementary recognition between paired bases.
$diag02a$,
  $diag02b$
Watson–Crick base pairs form characteristic hydrogen-bonding patterns that support complementary recognition. However, DNA duplex stability is not explained by hydrogen bonds alone; base stacking and solvent-dependent interactions are also important.
$diag02b$,
  $diag02c$
Credit the complementarity role. Full reasoning should reject the claim that hydrogen bonds are the sole source of duplex stability.
$diag02c$,
  $diag02d$
Confusing hydrogen bonds with phosphodiester bonds; saying G–C stability is explained only by the number of hydrogen bonds.
$diag02d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q02';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag03a$
3′-TCAGCT-5′.
$diag03a$,
  $diag03b$
Complementary pairing gives T-C-A-G-C-T opposite A-G-T-C-G-A. Because DNA strands are antiparallel, the complement is written 3′-TCAGCT-5′ when aligned directly beneath the original 5′-AGTCGA-3′ strand.
$diag03b$,
  $diag03c$
Require both correct base complementarity and correct strand orientation.
$diag03c$,
  $diag03d$
Producing the reverse complement when the question asks for the aligned antiparallel complement; ignoring 5′ and 3′ labels.
$diag03d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q03';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag04a$
Chromatin packaging can influence access of regulatory and transcriptional machinery to DNA.
$diag04a$,
  $diag04b$
Chromatin is a regulated physical state. Nucleosome occupancy, remodelling and associated proteins can change DNA accessibility and thereby influence transcriptional regulation. Accessibility supports regulatory potential but does not guarantee expression.
$diag04b$,
  $diag04c$
Credit the accessibility mechanism and reject deterministic open-chromatin interpretations.
$diag04c$,
  $diag04d$
Treating open chromatin as equivalent to active transcription; assuming chromatin is merely passive packaging.
$diag04d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q04';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag05a$
DNA polymerase synthesises 5′→3′ while the templates are antiparallel, forcing one strand to be made in segments.
$diag05a$,
  $diag05b$
DNA polymerase extends a new strand only 5′→3′. Because the parental templates are antiparallel, one new strand can be synthesised continuously toward the fork, while the other must be initiated repeatedly as the fork opens, generating Okazaki fragments that are later joined.
$diag05b$,
  $diag05c$
Full credit requires both 5′→3′ synthesis and antiparallel-template reasoning.
$diag05c$,
  $diag05d$
Saying polymerase synthesises 3′→5′; attributing discontinuity to ligase or helicase alone.
$diag05d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q05';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag06a$
No. DNA damage occurred, but the original sequence was restored before the change became fixed as a mutation.
$diag06a$,
  $diag06b$
DNA damage is a chemical or structural lesion. A mutation is a sequence change that becomes fixed in a lineage of DNA molecules or cells. Here the lesion was repaired back to the original cytosine before replication, so the event involved damage without a necessary mutation.
$diag06b$,
  $diag06c$
Require explicit separation of damage from mutation. Award full credit if the learner states that repair restored the original sequence before fixation.
$diag06c$,
  $diag06d$
Calling every DNA lesion a mutation; assuming any exposure automatically creates a heritable sequence change.
$diag06d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q06';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag07a$
A gene can contain exons, introns and untranslated regions, and not every exonic base is part of the coding sequence.
$diag07a$,
  $diag07b$
Eukaryotic genes commonly contain promoters, exons, introns and untranslated regions. The coding sequence is the subset of transcript sequence translated into protein. Exons can include 5′ or 3′ UTR sequence, so exon and CDS are not synonyms.
$diag07b$,
  $diag07c$
Credit precise distinction among gene, exon, intron, UTR and CDS.
$diag07c$,
  $diag07d$
Equating exon with coding sequence; assuming promoters are translated.
$diag07d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q07';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag08a$
It allows one gene to produce different mature transcript isoforms.
$diag08a$,
  $diag08b$
Alternative splice-site choices can include or exclude exons or alter exon boundaries, producing multiple mature transcript isoforms from the same gene. These isoforms may encode different proteins, differ in untranslated regions or have non-coding roles.
$diag08b$,
  $diag08c$
Credit transcript diversity from one gene. Do not require all isoforms to be protein coding.
$diag08c$,
  $diag08d$
Saying alternative splicing changes DNA; assuming one gene always produces one transcript and one protein.
$diag08d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q08';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag09a$
No. Since $5 \bmod 3 = 2$, the insertion causes a frameshift.
$diag09a$,
  $diag09b$
The reading frame is preserved only when the inserted or deleted length is divisible by three. Here

$$
5 \bmod 3 = 2,
$$

so downstream codon grouping changes and the variant is a frameshift insertion.
$diag09b$,
  $diag09c$
Require the divisibility-by-three rule and the conclusion that the reading frame shifts.
$diag09c$,
  $diag09d$
Calling every insertion a frameshift; forgetting that 3-, 6- or 9-nucleotide coding indels can preserve the frame.
$diag09d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q09';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag10a$
No. A motif match is evidence of sequence compatibility, not proof of binding or regulatory function.
$diag10a$,
  $diag10b$
A motif match identifies a sequence compatible with a transcription factor's binding preference. Actual binding depends on cellular context, chromatin accessibility, competing factors and protein availability. Functional regulation requires additional evidence such as binding assays, accessibility data, expression association or perturbation.
$diag10b$,
  $diag10c$
Full credit requires distinguishing motif prediction from binding and function.
$diag10c$,
  $diag10d$
Treating every motif occurrence as an active binding site; assuming nearest-gene regulation without evidence.
$diag10d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q10';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag11a$
The variant is a missense coding change in the relevant transcript.
$diag11a$,
  $diag11b$
A coding substitution that changes an encoded amino acid is classified as missense for that transcript. Pathogenicity, functional impact and evolutionary history require additional evidence such as population frequency, conservation, functional studies and phenotype data.
$diag11b$,
  $diag11c$
Credit only the sequence-level consequence. Explicitly reject pathogenicity inference from missense status alone.
$diag11c$,
  $diag11d$
Equating missense with harmful; treating variant class as proof of phenotype.
$diag11d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q11';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag12a$
An allele is a particular sequence state at a locus; a genotype is the combination of allele copies carried by an individual at that locus.
$diag12a$,
  $diag12b$
An allele is one alternative molecular sequence state at a locus. In a diploid individual, the genotype records the pair of alleles present on the two homologous chromosome copies, for example $AA$, $Aa$ or $aa$.
$diag12b$,
  $diag12c$
Require both definitions and their relationship. Examples are optional.
$diag12c$,
  $diag12d$
Calling an allele a phenotype; using allele and genotype as interchangeable terms.
$diag12d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q12';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag13a$
The proteins show 78% sequence identity and are homologous.
$diag13a$,
  $diag13b$
Sequence identity is measurable and can be reported as 78%. Homology is a qualitative evolutionary relationship indicating common ancestry. Orthology versus paralogy requires additional information about speciation and duplication history.
$diag13b$,
  $diag13c$
Credit the distinction between sequence identity and homology.
$diag13c$,
  $diag13d$
Using 'percent homology'; assuming all homologs are orthologs or functionally identical.
$diag13d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q13';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag14a$
1.
$diag14a$,
  $diag14b$
The experiment contains one independent biological culture. Creating three libraries from the same extracted RNA provides technical replication or repeated preparation, but it does not create three independent biological replicates.
$diag14b$,
  $diag14c$
Require identification of one biological replicate and recognition that the three libraries are technical repeats.
$diag14c$,
  $diag14d$
Equating number of libraries, lanes or FASTQ files with biological sample size.
$diag14d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q14';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $diag15a$
$P_e=10^{-2}=0.01$, or 1%.
$diag15a$,
  $diag15b$
Rearranging the Phred definition gives

$$
P_e=10^{-Q/10}.
$$

For $Q=20$,

$$
P_e=10^{-20/10}=10^{-2}=0.01.
$$

Thus the estimated base-call error probability is 1%.
$diag15b$,
  $diag15c$
Credit 0.01 or 1%. The learner should not interpret this as a guarantee that exactly 1% of Q20 bases are wrong.
$diag15c$,
  $diag15d$
Reporting 20% error; confusing error probability with probability of a correct base call.
$diag15d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-diag-q15';

with mapping(question_slug,section_label,sort_order) as (
  values
('bioinf-ug-101-assessment-diag-q01','Molecular foundations',10),
('bioinf-ug-101-assessment-diag-q02','Molecular foundations',20),
('bioinf-ug-101-assessment-diag-q03','DNA & genomes',30),
('bioinf-ug-101-assessment-diag-q04','DNA & genomes',40),
('bioinf-ug-101-assessment-diag-q05','Replication & repair',50),
('bioinf-ug-101-assessment-diag-q06','Replication & repair',60),
('bioinf-ug-101-assessment-diag-q07','Genes & RNA',70),
('bioinf-ug-101-assessment-diag-q08','Genes & RNA',80),
('bioinf-ug-101-assessment-diag-q09','Translation & proteins',90),
('bioinf-ug-101-assessment-diag-q10','Regulation',100),
('bioinf-ug-101-assessment-diag-q11','Mutation & variation',110),
('bioinf-ug-101-assessment-diag-q12','Inheritance',120),
('bioinf-ug-101-assessment-diag-q13','Evolution',130),
('bioinf-ug-101-assessment-diag-q14','Experimental design',140),
('bioinf-ug-101-assessment-diag-q15','Experimental data',150)
)
insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  m.section_label,
  true,
  null,
  m.sort_order
from mapping m
join public.academic_questions q on q.slug=m.question_slug
join public.academic_course_assessments a
  on a.slug='molecular-biology-foundations-diagnostic'
join public.academic_courses c
  on c.id=a.course_id
 and c.code='BIOINF-UG-101';


do $verify$
declare
  v_assessment_id uuid;
  v_questions integer;
  v_options integer;
  v_hints integer;
  v_solutions integer;
  v_mappings integer;
  v_non_draft integer;
  v_bad_mcq integer;
  v_bad_correct integer;
begin
  select a.id into v_assessment_id
  from public.academic_course_assessments a
  join public.academic_courses c on c.id=a.course_id
  where c.code='BIOINF-UG-101'
    and a.slug='molecular-biology-foundations-diagnostic';

  select count(*) into v_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-diag-q%';

  select count(*) into v_options
  from public.academic_question_options o
  join public.academic_questions q on q.id=o.question_id
  where q.slug like 'bioinf-ug-101-assessment-diag-q%';

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'bioinf-ug-101-assessment-diag-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'bioinf-ug-101-assessment-diag-q%';

  select count(*) into v_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_non_draft
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-diag-q%'
    and lifecycle_status<>'draft';

  select count(*) into v_bad_mcq
  from public.academic_questions q
  where q.slug like 'bioinf-ug-101-assessment-diag-q%'
    and q.question_type='multiple_choice'
    and (
      select count(*)
      from public.academic_question_options o
      where o.question_id=q.id
    )<>4;

  select count(*) into v_bad_correct
  from public.academic_questions q
  where q.slug like 'bioinf-ug-101-assessment-diag-q%'
    and q.question_type='multiple_choice'
    and (
      select count(*)
      from public.academic_question_options o
      where o.question_id=q.id
        and o.is_correct
    )<>1;

  if v_questions<>15
     or v_options<>40
     or v_hints<>30
     or v_solutions<>15
     or v_mappings<>15
     or v_non_draft<>0
     or v_bad_mcq<>0
     or v_bad_correct<>0
  then
    raise exception
      'BIOINF diagnostic verification failed: questions=%, options=%, hints=%, solutions=%, mappings=%, non_draft=%, bad_mcq=%, bad_correct=%',
      v_questions,v_options,v_hints,v_solutions,v_mappings,v_non_draft,v_bad_mcq,v_bad_correct;
  end if;
end;
$verify$;

commit;
