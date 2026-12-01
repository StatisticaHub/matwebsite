-- ============================================================
-- BIOINF-UG-101 · Assessment 05
-- Midterm Examination
--
-- 12 original exam questions
-- Section A: 6 x 5 marks  = 30
-- Section B: 5 x 10 marks = 50
-- Section C: 1 x 20 marks = 20
-- Total: 100 marks
-- Total estimated time: 120 minutes
-- 24 progressive hints
-- 12 canonical solutions with marking guidance
--
-- Draft only. No review/publish/delivery transitions.
-- Scope: approximately Lessons 1-27.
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
    and a.title='Midterm Examination'
    and a.assessment_type='midterm'
    and a.marks=100
    and a.estimated_minutes=120
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'BIOINF Assessment 05 midterm container not found in expected draft state.';
  end if;

  select count(*) into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'BIOINF Assessment 05 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*) into v_existing_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-midterm-q%';

  if v_existing_questions<>0 then
    raise exception 'BIOINF Assessment 05 slug namespace is not empty. Existing questions=%',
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
'bioinf-ug-101-assessment-midterm-q01',
'Cellular compartment and molecular information',
$prompt1$
In a typical eukaryotic cell, state the principal cellular compartment in which each process occurs and give one sentence explaining why compartment matters for interpreting molecular data:

1. chromosomal DNA replication,
2. transcription of nuclear protein-coding genes,
3. translation of most cytosolic proteins.
$prompt1$,
'short_answer',
3,
'understand',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q02',
'pH, pKa and protonation',
$prompt2$
A weak acid group has $pK_a=4.0$ and is in a solution at pH 5.0.

Using the Henderson–Hasselbalch relationship,

$$
pH=pK_a+\log_{10}\left(\frac{[A^-]}{[HA]}\right),
$$

calculate the ratio $[A^-]/[HA]$ and state which form predominates.
$prompt2$,
'calculation',
3,
'apply',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q03',
'DNA complement and GC content',
$prompt3$
For the DNA strand

$$
5'-ATGCGCTA-3',
$$

(a) write the complementary strand directly beneath it in antiparallel orientation, and (b) calculate the GC percentage of the given strand.
$prompt3$,
'calculation',
3,
'apply',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q04',
'Why lagging-strand synthesis is discontinuous',
$prompt4$
Explain in no more than four sentences why the lagging daughter strand is synthesised discontinuously during DNA replication.
$prompt4$,
'short_answer',
4,
'analyse',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q05',
'Gene, transcript and CDS',
$prompt5$
Distinguish the terms **gene**, **mature transcript** and **coding sequence (CDS)** for a typical eukaryotic protein-coding locus.
$prompt5$,
'short_answer',
3,
'analyse',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q06',
'Coding DNA to peptide',
$prompt6$
A coding DNA strand is

$$
5'-ATG\;GGC\;TTC\;TGA-3'.
$$

Write the corresponding mRNA and translate the peptide using the standard genetic code.
$prompt6$,
'calculation',
3,
'apply',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q07',
'Genome architecture across bacteria and eukaryotes',
$prompt7$
Compare typical bacterial and eukaryotic genome organisation. Your answer should address chromosome structure, coding density, operons, introns, repetitive/non-coding DNA, plasmids or organellar genomes, and one limitation of treating these features as absolute rules.
$prompt7$,
'extended_response',
4,
'analyse',
10,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q08',
'Replication fidelity, damage and repair',
$prompt8$
A replicating cell accumulates the following molecular problems:

1. a polymerase misincorporates a base,
2. a cytosine is chemically deaminated,
3. UV exposure produces a bulky helix-distorting lesion,
4. a double-strand break occurs after fork collapse.

For each problem, identify the most relevant proofreading or repair logic and explain why **DNA damage** and **mutation** should not be treated as synonymous.
$prompt8$,
'interpretation',
4,
'analyse',
10,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q09',
'Transcription and RNA maturation',
$prompt9$
Compare bacterial and eukaryotic transcription, then trace a eukaryotic pre-mRNA through the major processing events that produce a mature protein-coding mRNA. Your answer should include promoter recognition, polymerase organisation, compartmentalisation, 5' capping, splicing and 3' end processing.
$prompt9$,
'extended_response',
4,
'analyse',
10,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q10',
'Alternative splicing, ORFs and protein evidence',
$prompt10$
A gene has exons E1-E2-E3-E4. RNA data show two mature transcripts:

- transcript A: E1-E2-E3-E4
- transcript B: E1-E3-E4

Exon E2 is 5 nucleotides long within the coding region.

Explain the likely reading-frame consequence of skipping E2 and give three reasons why observing transcript B does not by itself prove that a stable functional protein isoform exists.
$prompt10$,
'interpretation',
5,
'analyse',
10,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q11',
'Protein structure, domains and protein lifecycle',
$prompt11$
A protein contains a conserved catalytic domain and a short targeting motif. A missense variant replaces a buried hydrophobic residue with a charged residue. Explain how this change could affect folding, domain function, localisation and degradation, while also explaining why sequence change alone does not guarantee a particular phenotype.
$prompt11$,
'extended_response',
5,
'analyse',
10,
10,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-midterm-q12',
'From DNA variant to molecular phenotype',
$prompt12$
A researcher studies a eukaryotic gene encoding protein P. In a patient-derived cell line, the genomic coding strand contains a single-base substitution within exon 3. RNA abundance for the gene is reduced, one alternative splice isoform becomes more common, and total protein P is markedly lower. The substituted base also changes one codon in the canonical transcript.

Construct a rigorous molecular interpretation of these observations.

Your answer must:

1. distinguish the **DNA variant**, **RNA-level observations** and **protein-level observations**;
2. explain at least three different mechanisms that could connect the DNA change to reduced RNA abundance;
3. explain how the same genomic change could alter splicing;
4. explain how the codon change could affect the protein without assuming that it necessarily does;
5. distinguish evidence for an ORF/CDS from evidence for a stable functional protein;
6. propose at least four complementary experiments or measurements that would help determine the causal chain from DNA to RNA to protein.

You should explicitly state where the evidence is associative and where a causal conclusion would require additional testing.
$prompt12$,
'extended_response',
5,
'evaluate',
40,
20,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Midterm Examination. Human academic review required before approval/publication.',
'Draft midterm item. Validate biological accuracy, exam timing, scope, difficulty, mark allocation, marking guidance and accessibility before approval.',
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
('bioinf-ug-101-assessment-midterm-q01','Think nucleus versus cytoplasm/ribosome-associated space.',1,10),
('bioinf-ug-101-assessment-midterm-q01','Compartment can change which molecules, processing steps and measurements are biologically possible.',2,20),
('bioinf-ug-101-assessment-midterm-q02','Subtract pKa from pH before exponentiating base 10.',1,10),
('bioinf-ug-101-assessment-midterm-q02','A ratio above 1 means the deprotonated form is more abundant.',2,20),
('bioinf-ug-101-assessment-midterm-q03','Base-pair first, then label strand polarity explicitly.',1,10),
('bioinf-ug-101-assessment-midterm-q03','Count G and C bases and divide by the total number of bases.',2,20),
('bioinf-ug-101-assessment-midterm-q04','Use antiparallel parental strands and the 5''→3'' synthesis constraint.',1,10),
('bioinf-ug-101-assessment-midterm-q04','Relate fork movement to repeated priming and Okazaki fragments.',2,20),
('bioinf-ug-101-assessment-midterm-q05','The gene is a genomic entity; the mature transcript is an RNA product; the CDS is only the translated portion.',1,10),
('bioinf-ug-101-assessment-midterm-q05','UTRs can be exonic but are not part of the CDS.',2,20),
('bioinf-ug-101-assessment-midterm-q06','For a coding strand, replace T with U to obtain mRNA.',1,10),
('bioinf-ug-101-assessment-midterm-q06','Stop translation at the stop codon.',2,20),
('bioinf-ug-101-assessment-midterm-q07','Organise the answer feature-by-feature.',1,10),
('bioinf-ug-101-assessment-midterm-q07','Use ''typical'' or ''generally'' rather than universal claims.',2,20),
('bioinf-ug-101-assessment-midterm-q08','Think proofreading/mismatch repair, base-excision repair, nucleotide-excision repair and double-strand-break repair.',1,10),
('bioinf-ug-101-assessment-midterm-q08','A lesion can be repaired before it becomes a heritable sequence change.',2,20),
('bioinf-ug-101-assessment-midterm-q09','Separate transcription-system comparison from RNA maturation.',1,10),
('bioinf-ug-101-assessment-midterm-q09','Coupling of transcription and translation is a key bacterial/eukaryotic contrast.',2,20),
('bioinf-ug-101-assessment-midterm-q10','Use $5 \bmod 3$.',1,10),
('bioinf-ug-101-assessment-midterm-q10','Separate transcript detection from translation, RNA surveillance and protein stability/function.',2,20),
('bioinf-ug-101-assessment-midterm-q11','Connect primary-sequence change to tertiary structure and quality control.',1,10),
('bioinf-ug-101-assessment-midterm-q11','A targeting motif and catalytic domain are different kinds of functional features.',2,20),
('bioinf-ug-101-assessment-midterm-q12','Do not collapse DNA, transcript and protein into one level; treat them as linked but distinct observations.',1,10),
('bioinf-ug-101-assessment-midterm-q12','Consider splice-regulatory sequence, RNA surveillance, translation, protein stability and direct perturbation/validation.',2,20)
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
  $midq01a$
DNA replication and nuclear-gene transcription occur principally in the nucleus; translation of most cytosolic proteins occurs on cytosolic ribosomes. Compartment matters because molecular processes and measured molecules are spatially organised.
$midq01a$,
  $midq01b$
Chromosomal DNA replication occurs principally in the nucleus. Transcription of nuclear protein-coding genes also occurs in the nucleus. Translation of most cytosolic proteins occurs on cytosolic ribosomes.

Compartment matters because the same molecular species can have different processing states, partners or accessibility in different locations; for example, nuclear pre-mRNA and cytoplasmic mature mRNA are not interchangeable measurements.
$midq01b$,
  $midq01c$
5 marks: replication compartment (1), transcription compartment (1), translation compartment (1), correct spatial reasoning (1), clear data-interpretation consequence (1).
$midq01c$,
  $midq01d$
Placing nuclear DNA replication in the cytoplasm; implying all translation occurs in the nucleus; treating compartment as irrelevant to molecular measurements.
$midq01d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q01';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq02a$
$[A^-]/[HA]=10$. The deprotonated form $A^-$ predominates.
$midq02a$,
  $midq02b$
Substituting into Henderson–Hasselbalch,

$$
5.0=4.0+\log_{10}\left(\frac{[A^-]}{[HA]}\right).
$$

Therefore,

$$
1=\log_{10}\left(\frac{[A^-]}{[HA]}\right)
$$

and

$$
\frac{[A^-]}{[HA]}=10^1=10.
$$

Thus the deprotonated form is ten times as abundant as the protonated form under these conditions.
$midq02b$,
  $midq02c$
5 marks: correct substitution (1), log ratio = 1 (1), ratio = 10 (2), correct predominant form (1).
$midq02c$,
  $midq02d$
Reporting 0.1; saying the protonated form predominates when pH is above pKa.
$midq02d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q02';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq03a$
Complement: $3'-TACGCGAT-5'$. GC content = 50%.
$midq03a$,
  $midq03b$
The aligned complementary strand is

$$
3'-TACGCGAT-5'.
$$

The given strand contains four G/C bases out of eight total bases:

$$
\frac{4}{8}\times100=50\%.
$$
$midq03b$,
  $midq03c$
5 marks: correct complement bases (2), correct polarity (1), correct GC count/setup (1), 50% (1).
$midq03c$,
  $midq03d$
Giving the reverse complement without being asked; omitting strand orientation; counting A/T as GC.
$midq03d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q03';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq04a$
Because parental strands are antiparallel while DNA polymerases synthesise only 5'→3', one template can be copied continuously toward fork movement whereas the opposite template requires repeated 5'→3' synthesis away from the advancing fork, producing Okazaki fragments.
$midq04a$,
  $midq04b$
DNA strands are antiparallel, but DNA polymerase extends new DNA only in the 5'→3' direction. One template is therefore oriented so synthesis can proceed continuously as the fork opens. The opposite template is exposed in the wrong orientation for continuous fork-following synthesis, so new primers are repeatedly laid down and short Okazaki fragments are synthesised and later joined.
$midq04b$,
  $midq04c$
5 marks: antiparallel DNA (1), 5'→3' polymerase rule (1), leading/lagging geometry (1), repeated priming (1), Okazaki fragments/joining (1).
$midq04c$,
  $midq04d$
Saying the lagging strand is synthesised 3'→5'; omitting strand polarity.
$midq04d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q04';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq05a$
A gene is the genomic locus and associated transcribed/regulatory architecture; a mature transcript is the processed RNA product; the CDS is the subset of that transcript translated into protein.
$midq05a$,
  $midq05b$
A gene is a genomic locus that includes the DNA giving rise to one or more transcripts and may include regulatory and transcribed features. A mature transcript is the processed RNA molecule after events such as splicing and end processing. The CDS is the translated region of a protein-coding transcript from start to stop coding boundaries; untranslated regions can be present in the mature transcript but are not CDS.
$midq05b$,
  $midq05c$
5 marks: gene definition (2), mature transcript definition (1), CDS definition (1), UTR/exon distinction or equivalent precision (1).
$midq05c$,
  $midq05d$
Treating gene and CDS as synonyms; saying all exonic sequence is translated.
$midq05d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q05';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq06a$
mRNA: $5'-AUG\;GGC\;UUC\;UGA-3'$. Peptide: Met-Gly-Phe.
$midq06a$,
  $midq06b$
The coding strand and mRNA share the same 5'→3' base order except RNA contains U instead of T:

$$
5'-AUG\;GGC\;UUC\;UGA-3'.
$$

The codons encode Met-Gly-Phe, after which UGA terminates translation.
$midq06b$,
  $midq06c$
5 marks: correct mRNA (2), correct codon grouping (1), correct peptide (1), correct stop-codon handling (1).
$midq06c$,
  $midq06d$
Taking the complement of the coding strand; assigning an amino acid to UGA.
$midq06d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q06';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq07a$
Bacterial genomes are generally compact, coding-dense and often operon-rich, with plasmids common; eukaryotic nuclear genomes are typically distributed across multiple chromatinised linear chromosomes with more introns, non-coding and repetitive DNA, plus organellar genomes. These are trends, not universal rules.
$midq07a$,
  $midq07b$
Typical bacterial genomes are relatively compact and coding-dense, commonly use operons and may contain plasmids. Typical eukaryotic nuclear genomes are organised into multiple linear chromosomes packaged in chromatin, contain many introns and substantial non-coding/repetitive sequence, and coexist with organellar genomes such as mitochondrial DNA. Eukaryotic regulatory architecture is also often more spatially distributed. However, these are broad patterns: bacterial genomes can contain repeats and introns, eukaryotic genomes can be compact, and chromosome form is not absolutely uniform across all taxa.
$midq07b$,
  $midq07c$
10 marks: chromosome organisation (2), coding density/non-coding DNA (2), operons/introns (2), plasmid/organellar genomes (2), explicit caveat against absolutes (2).
$midq07c$,
  $midq07d$
Claiming all bacteria have one circular chromosome; saying genome size measures organismal complexity; treating mitochondrial DNA as nuclear DNA.
$midq07d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q07';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq08a$
Misincorporation: proofreading/mismatch repair; deaminated base: base-excision repair; bulky UV lesion: nucleotide-excision repair; double-strand break: homologous recombination or end joining depending on context. Damage is a chemical/structural lesion, whereas mutation is a sequence change that becomes fixed.
$midq08a$,
  $midq08b$
A polymerase misincorporation may first be corrected by polymerase proofreading and, if it escapes, by mismatch repair. A chemically altered base such as a deamination product is a typical substrate for base-excision repair. A bulky UV-induced helix distortion is handled by nucleotide-excision repair. A double-strand break can be repaired by homologous recombination when an appropriate homologous template is available or by end-joining pathways. DNA damage is a chemical or structural abnormality in DNA; it becomes a mutation only if repair fails or misrepair/replication converts the lesion into a stable sequence alteration.
$midq08b$,
  $midq08c$
10 marks: four correct pathway/logical matches (6), correct damage-versus-mutation distinction (2), clear fixation/repair reasoning (2).
$midq08c$,
  $midq08d$
Calling every lesion a mutation immediately; assigning bulky UV lesions to mismatch repair; implying double-strand-break repair has only one possible pathway.
$midq08d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q08';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq09a$
Bacteria typically use a principal RNA polymerase with sigma-factor promoter recognition and can couple transcription to translation; eukaryotes use multiple polymerases and transcription-factor/chromatin-dependent initiation in the nucleus. Eukaryotic pre-mRNA is capped, spliced and 3'-cleaved/polyadenylated before export and translation.
$midq09a$,
  $midq09b$
Bacterial transcription commonly uses a principal RNA polymerase whose promoter specificity is directed by sigma factors, and transcription can be coupled to translation because there is no nuclear compartment separating the processes. Eukaryotes use several RNA polymerases and general plus sequence-specific transcription factors within chromatin. Protein-coding pre-mRNA is produced in the nucleus, receives a 5' cap, has introns removed and exons joined by the spliceosome, and undergoes 3' cleavage and polyadenylation. These processing steps influence stability, export, translation and mature transcript identity.
$midq09b$,
  $midq09c$
10 marks: bacterial transcription organisation (2), eukaryotic transcription organisation (2), compartment/coupling contrast (1), 5' cap (1), splicing (2), 3' processing/poly(A) and functional significance (2).
$midq09c$,
  $midq09d$
Saying bacteria never process RNA; saying introns are removed from genomic DNA; saying the poly(A) tail is simply copied from a genomic poly-A run.
$midq09d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q09';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq10a$
Skipping a 5-nt coding exon is expected to shift the downstream reading frame because $5 \bmod 3=2$. Transcript B may be degraded, poorly translated, prematurely terminated, or encode an unstable/non-functional protein.
$midq10a$,
  $midq10b$
Because the skipped coding exon is five nucleotides long,

$$
5 \bmod 3=2,
$$

so exon skipping changes codon phase and is expected to create a frameshift downstream of the splice junction unless another compensating event occurs. The altered frame may introduce a premature termination codon and trigger RNA surveillance. Even if the RNA persists, it may be translated inefficiently, and any protein product may be unstable, misfolded or non-functional. RNA isoform evidence therefore does not automatically establish a stable functional protein isoform.
$midq10b$,
  $midq10c$
10 marks: correct modulo/frame conclusion (3), frameshift consequence/premature stop reasoning (2), three distinct transcript-to-protein limitations (3), explicit RNA-versus-protein evidence distinction (2).
$midq10c$,
  $midq10d$
Saying exon skipping deletes genomic DNA; assuming any observed transcript must produce a protein.
$midq10d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q10';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq11a$
A buried hydrophobic-to-charged substitution can destabilise folding or domain packing, indirectly impair catalysis, expose or disrupt localisation features and increase quality-control degradation; however, the effect depends on local structural and cellular context.
$midq11a$,
  $midq11b$
A buried hydrophobic residue often contributes to core packing. Replacing it with a charged residue can be energetically unfavourable and destabilise tertiary structure or local domain architecture. Misfolding can alter the catalytic domain even if the substituted residue is not itself catalytic, can interfere with exposure or recognition of localisation signals, and can trigger chaperone engagement or proteolytic quality control. However, proteins can tolerate some substitutions through solvent exposure, compensating interactions or local flexibility, so sequence change provides mechanistic evidence but not a deterministic phenotype.
$midq11b$,
  $midq11c$
10 marks: folding/core reasoning (2), domain/function consequence (2), localisation consequence (1), degradation/quality-control consequence (2), distinction between motif/domain concepts (1), uncertainty/context reasoning (2).
$midq11c$,
  $midq11d$
Assuming every missense variant destroys the protein; equating motif with domain; treating sequence alone as definitive phenotype proof.
$midq11d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q11';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $midq12a$
The DNA substitution is a genomic variant; altered RNA abundance/splicing and lower protein are downstream observations that may be related but do not by themselves prove one causal chain. Plausible mechanisms include altered splice regulation, generation of a premature stop followed by RNA surveillance, altered transcript stability or regulatory effects; protein consequences depend on codon effect and structural context. Causality requires orthogonal DNA/RNA/protein measurements and perturbational validation.
$midq12a$,
  $midq12b$
The single-base substitution is first a DNA-level sequence variant. Reduced RNA abundance, altered isoform proportion and reduced protein abundance are separate molecular phenotypes. Their co-occurrence is consistent with a causal chain but does not prove one.

At the RNA level, several mechanisms are plausible. The variant could alter an exonic splice-regulatory element and change exon recognition. If altered splicing introduces a premature termination codon, the transcript may become a substrate for RNA surveillance, reducing steady-state abundance. The variant could also alter RNA stability through sequence-dependent binding or structure, or it could be linked to another regulatory change. Therefore lower RNA abundance does not identify a unique mechanism.

At the splicing level, exonic sequence contributes not only codons but also recognition signals and binding sites for splicing regulators. A coding substitution can therefore affect exon inclusion even if the canonical amino-acid change seems modest.

At the protein level, the codon substitution might be synonymous or nonsynonymous depending on the exact bases. A nonsynonymous change could alter amino-acid chemistry, local folding, domain function, modification, localisation or stability; however, none of these outcomes is guaranteed from sequence alone.

An ORF or annotated CDS indicates coding potential or established coding annotation, but does not by itself prove that a particular altered transcript is efficiently translated into a stable functional protein.

Useful complementary measurements include: genomic resequencing to confirm the variant; isoform-aware RNA measurement to quantify splice forms; nascent-RNA or RNA-half-life measurements to distinguish transcription from RNA decay; targeted RT-PCR across splice junctions; ribosome-associated measurements to assess translation; quantitative protein assays such as immunoblotting or targeted proteomics; localisation assays; protein half-life measurements; and direct perturbation or correction of the variant to test whether the molecular phenotypes reverse.

The current observations are associative. Strong causal inference would come from experimentally changing or correcting the variant while holding other conditions constant and observing predicted RNA and protein changes.
$midq12b$,
  $midq12c$
20 marks: clear separation of DNA/RNA/protein levels (3); three plausible RNA-abundance mechanisms (4); splicing mechanism (3); cautious codon/protein interpretation (3); ORF/CDS versus stable protein distinction (2); four complementary experiments with appropriate purpose (4); explicit association-versus-causation statement (1).
$midq12c$,
  $midq12d$
Treating RNA decrease as proof of transcriptional repression; assuming a coding change cannot affect splicing; assuming every ORF yields a stable protein; claiming causality from correlation alone.
$midq12d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-midterm-q12';

with mapping(question_slug,section_label,marks_override,sort_order) as (
  values
('bioinf-ug-101-assessment-midterm-q01','Section A · Foundations',5,10),
('bioinf-ug-101-assessment-midterm-q02','Section A · Foundations',5,20),
('bioinf-ug-101-assessment-midterm-q03','Section A · Foundations',5,30),
('bioinf-ug-101-assessment-midterm-q04','Section A · Foundations',5,40),
('bioinf-ug-101-assessment-midterm-q05','Section A · Foundations',5,50),
('bioinf-ug-101-assessment-midterm-q06','Section A · Foundations',5,60),
('bioinf-ug-101-assessment-midterm-q07','Section B · Mechanisms & Interpretation',10,70),
('bioinf-ug-101-assessment-midterm-q08','Section B · Mechanisms & Interpretation',10,80),
('bioinf-ug-101-assessment-midterm-q09','Section B · Mechanisms & Interpretation',10,90),
('bioinf-ug-101-assessment-midterm-q10','Section B · Mechanisms & Interpretation',10,100),
('bioinf-ug-101-assessment-midterm-q11','Section B · Mechanisms & Interpretation',10,110),
('bioinf-ug-101-assessment-midterm-q12','Section C · Integrated Case',20,120)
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
  on a.title='Midterm Examination'
 and a.assessment_type='midterm'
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
    and a.title='Midterm Examination'
    and a.assessment_type='midterm';

  select count(*), coalesce(sum(marks),0), coalesce(sum(estimated_minutes),0)
  into v_questions,v_marks,v_minutes
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-midterm-q%';

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'bioinf-ug-101-assessment-midterm-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'bioinf-ug-101-assessment-midterm-q%';

  select count(*) into v_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_non_draft
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-midterm-q%'
    and lifecycle_status<>'draft';

  select count(*) into v_missing_solution
  from public.academic_questions q
  where q.slug like 'bioinf-ug-101-assessment-midterm-q%'
    and not exists (
      select 1
      from public.academic_question_solutions s
      where s.question_id=q.id
    );

  if v_questions<>12
     or v_marks<>100
     or v_minutes<>120
     or v_hints<>24
     or v_solutions<>12
     or v_mappings<>12
     or v_non_draft<>0
     or v_missing_solution<>0
  then
    raise exception
      'BIOINF Assessment 05 verification failed: questions=%, marks=%, minutes=%, hints=%, solutions=%, mappings=%, non_draft=%, missing_solution=%',
      v_questions,v_marks,v_minutes,v_hints,v_solutions,v_mappings,v_non_draft,v_missing_solution;
  end if;

  select coalesce(sum(marks_override),0)
  into v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_marks<>100 then
    raise exception 'BIOINF Assessment 05 mapped marks must equal 100; got %',v_marks;
  end if;
end;
$verify$;

commit;
