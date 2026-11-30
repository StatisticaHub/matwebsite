begin;

-- BIOINF-UG-101 M01 fresh teaching pack
-- Generated from the reviewed lesson manuscripts in this package.

do $preflight$
begin
  if not exists (select 1 from public.academic_courses where id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and code='BIOINF-UG-101') then
    raise exception 'BIOINF-UG-101 architecture missing; install architecture migration first';
  end if;
  if (select count(*) from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01') <> 5 then
    raise exception 'Expected exactly 5 M01 lessons';
  end if;
end;
$preflight$;

delete from public.academic_teaching_intelligence ti where ti.lesson_id in (
  select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01');

delete from public.academic_lesson_sections s where s.lesson_id in (
  select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01');

-- Lesson 1
update public.academic_lessons l
set title=$title1$Molecular Biology for Bioinformatics: Scope & Biological Information$title1$, summary=$summary1$This lesson establishes the intellectual framework for the whole BIOINF programme. Students learn to distinguish physical biological entities, experimental measurements, computational representations, annotations, inferences and biological conclusions. The central discipline is to trace every dataset back to the biological system and experiment that produced it.$summary1$, rigor_level=4, lifecycle_status='draft'
from public.academic_course_modules m
where m.id=l.module_id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s01-why-biology-comes-before-computation','orientation',$h1_1$Why biology comes before computation$h1_1$,$b1_1$Bioinformatics is not simply “biology done on a computer.” A computational result is meaningful only when the analyst understands what biological entity was sampled, what molecular feature was measured, how that measurement became data and which biological claims are justified by the evidence.

Throughout the course we repeatedly use the chain

$$
\text{biological system}
\rightarrow
\text{molecular state}
\rightarrow
\text{measurement}
\rightarrow
\text{data representation}
\rightarrow
\text{interpretation}.
$$

A sequence file, expression matrix or variant table is therefore not the biological system itself. It is a representation produced through an experimental and computational pipeline.

![Biological information hierarchy](/academic/bioinf-ug-101/m01/biological-information-hierarchy.svg)$b1_1$,10,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s02-entities-before-files','prerequisite_check',$h1_2$Entities before files$h1_2$,$b1_2$Before introducing file formats, define the physical objects: organism, cell, chromosome, DNA molecule, gene, RNA molecule and protein. A useful test is whether the definition still makes sense if no computer exists.

A **DNA molecule** is a physical polymer. A **DNA sequence** is an ordered representation of nucleotide identity. A **protein** is a physical macromolecule with structure and chemistry; an amino-acid string is one representation of its primary sequence.

This distinction prevents category errors later with FASTA, GFF/GTF, VCF and expression matrices.$b1_2$,20,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s03-levels-of-biological-organisation','theory',$h1_3$Levels of biological organisation$h1_3$,$b1_3$Biology operates across nested levels: atoms form molecules; molecules form macromolecular assemblies; assemblies operate within organelles and cells; cells interact within tissues; tissues form organs and organisms.

A genomic variant is a molecular-level difference while disease risk is an organism-level outcome. Between them may lie altered transcription, RNA processing, protein abundance, molecular interactions, cell state and tissue physiology. Mechanistic reasoning therefore requires an explicit chain rather than a jump from sequence to phenotype.$b1_3$,30,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s04-physical-entities-measurements-and-representatio','theory',$h1_4$Physical entities, measurements and representations$h1_4$,$b1_4$| Biological entity | Possible measurement | Computational representation |
|---|---|---|
| DNA molecule | sequencing | nucleotide reads / sequence |
| RNA population | RNA sequencing | reads / count matrix |
| protein mixture | mass spectrometry | peptide intensities |
| cell population | flow/imaging assay | feature matrix |
| genomic difference | sequencing + comparison | variant record |

A FASTA record preserves sequence characters and identifiers, but not automatically tissue of origin, extraction method, molecule count, cellular context or phenotype. Those details often live in metadata.

![Biology to data pipeline](/academic/bioinf-ug-101/m01/biology-to-data-pipeline.svg)$b1_4$,40,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s05-observation-metadata-annotation-inference-and-co','theory',$h1_5$Observation, metadata, annotation, inference and conclusion$h1_5$,$b1_5$**Observation** is what the measurement directly provides. **Metadata** describe the experimental context. **Annotation** attaches prior biological knowledge. **Inference** is a reasoned or model-based conclusion. A **biological conclusion** is the claim ultimately made about mechanism, function or phenotype.

Suppose sequencing reveals an $A\rightarrow G$ difference at one genomic coordinate. That does not by itself establish that the change lies in a gene, alters a codon, changes protein function or causes disease. Each additional statement requires annotation or further evidence.

![Observation to conclusion](/academic/bioinf-ug-101/m01/observation-annotation-inference.svg)$b1_5$,50,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s06-experimental-provenance','application',$h1_6$Experimental provenance$h1_6$,$b1_6$A dataset should be traceable to the biological material that generated it:

$$
\text{patient}
\rightarrow
\text{tissue biopsy}
\rightarrow
\text{RNA extraction}
\rightarrow
\text{library preparation}
\rightarrow
\text{sequencer}
\rightarrow
\text{raw reads}
\rightarrow
\text{processed counts}.
$$

At every transition something is selected, transformed or lost. The biopsy samples only part of a tissue. Extraction favours recoverable molecules. Library preparation can introduce bias. Sequencing produces reads rather than complete molecules. Processing maps, filters and summarises those reads.$b1_6$,60,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s07-metadata-are-part-of-the-scientific-evidence','theory',$h1_7$Metadata are part of the scientific evidence$h1_7$,$b1_7$Metadata can include organism, tissue, disease status, treatment, time point, extraction protocol, batch, platform and replicate structure. Without such context, a numerically complete matrix may still be scientifically uninterpretable.

Two columns with different expression profiles could represent two tissues, two treatments, two sequencing batches or technical replicates. Data values without experimental context are incomplete evidence.$b1_7$,70,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s08-biological-and-technical-variation','theory',$h1_8$Biological and technical variation$h1_8$,$b1_8$Observed differences arise from biological and technical sources. Biological variation can reflect genotype, cell type, developmental stage, disease or environment. Technical variation can reflect sampling, extraction, storage, library preparation, sequencing depth, instrument effects or computational processing.

The analyst must understand the study design well enough to decide which variation is relevant to the scientific question and which may distort inference.

![Sources of variation](/academic/bioinf-ug-101/m01/variation-sources.svg)$b1_8$,80,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s09-dna-sequence-file-what-is-actually-known','worked_example',$h1_9$DNA sequence file: what is actually known?$h1_9$,$b1_9$A researcher sends:

`ATGGCTACCGT...`

Directly, we know that a digital record contains those nucleotide characters in that order. Without more context we do not know the organism, chromosome, genomic coordinate, strand, reference build, gene, transcript, coding status or phenotype.

If a header supplies a coordinate, that is metadata. If an annotation database maps the coordinate to an exon, that is annotation. If a codon change is predicted, that is inference. If the variant is claimed to cause disease, the claim requires additional evidence.$b1_9$,90,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s10-does-1000-counts-mean-twice-the-expression','worked_example',$h1_10$Does 1000 counts mean twice the expression?$h1_10$,$b1_10$Suppose a gene has count $1000$ in sample A and $500$ in sample B. It is tempting to state that biological expression in A is exactly twice that in B. Raw counts alone do not justify that conclusion.

The samples may differ in sequencing depth, library composition, RNA quality, cell mixture or other technical factors. Counts are measurements produced by a pipeline, not automatically direct molecule counts.$b1_10$,100,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s11-from-association-to-mechanism','application',$h1_11$From association to mechanism$h1_11$,$b1_11$A statistical association or repeated observation does not automatically identify a biological mechanism. A mechanistic argument might take the form

$$
\text{sequence change}
\rightarrow
\text{altered interaction or structure}
\rightarrow
\text{changed cellular process}
\rightarrow
\text{phenotypic consequence}.
$$

Each arrow requires evidence. Bioinformatics should make uncertainty explicit rather than conceal missing steps behind confident language.$b1_11$,110,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s12-common-category-errors','misconception',$h1_12$Common category errors$h1_12$,$b1_12$Reject these errors explicitly:

- a sequence file is the DNA molecule;
- one gene always maps to one transcript and one protein;
- every observed difference is biological;
- metadata are optional;
- annotation is direct measurement;
- association proves mechanism;
- computational prediction equals experimental validation.

These are not vocabulary mistakes; they can generate incorrect scientific conclusions even when code is technically correct.$b1_12$,120,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s13-reasoning-studio-classify-the-claim','practice',$h1_13$Reasoning studio: classify the claim$h1_13$,$b1_13$Classify each statement as observation, metadata, annotation, inference or biological conclusion.

1. “The sequencing file contains an A at position 104.”
2. “The sample came from liver tissue.”
3. “Position 104 overlaps exon 3 of transcript X.”
4. “The variant is predicted to change glycine to aspartate.”
5. “The substitution reduces enzymatic activity.”
6. “The patient phenotype is caused by this variant.”

For each statement, identify what evidence would be required to move one step further toward mechanism.$b1_13$,130,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s14-mastery-standard','mastery_check',$h1_14$Mastery standard$h1_14$,$b1_14$A student has mastered the lesson when they can take an unfamiliar dataset and answer:

1. What biological system produced it?
2. What molecular or cellular feature was measured?
3. What transformations occurred before the digital representation was created?
4. Which statements are observations and which are annotations or inferences?
5. What important context is missing?

A high-quality answer states uncertainty rather than filling gaps with assumptions.$b1_14$,140,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'bioinf-m01-l01-s15-lesson-synthesis','summary',$h1_15$Lesson synthesis$h1_15$,$b1_15$Bioinformatics begins with biological meaning, not software. Every dataset sits in a chain connecting a biological system to an experiment, a measurement, a representation and an interpretation. Provenance, metadata awareness and separation of observation from inference are foundational skills for every later BIOINF module.$b1_15$,150,'draft');

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'diagnostic_question',$tih1_1$Opening diagnostic$tih1_1$,$tib1_1$Ask: If I give you a DNA sequence file, what exactly do you possess, and what information about the original biological system is missing?$tib1_1$,'tutor_and_ai','undergraduate',4,'draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'misconception',$tih1_2$Representation is not the entity$tih1_2$,$tib1_2$Target the belief that a FASTA record is the DNA molecule itself. Require the learner to name the physical entity, measurement and representation separately.$tib1_2$,'tutor_and_ai','undergraduate',4,'draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'teaching_strategy',$tih1_3$Provenance first$tih1_3$,$tib1_3$For every new data object, reconstruct the chain from biological source to assay to raw output to processed representation before discussing computation.$tib1_3$,'tutor_and_ai','undergraduate',4,'draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'explanation_variant',$tih1_4$Three-language explanation$tih1_4$,$tib1_4$Explain an important term in three ways: physically, experimentally and computationally.$tib1_4$,'tutor_and_ai','undergraduate',4,'draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'socratic_sequence',$tih1_5$Observation to mechanism$tih1_5$,$tib1_5$Ask: What was observed? What metadata are known? What annotation is being used? What inference follows? What evidence would establish mechanism?$tib1_5$,'tutor_and_ai','undergraduate',4,'draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'example_ladder',$tih1_6$Sequence-to-claim ladder$tih1_6$,$tib1_6$Begin with a bare sequence string, then add metadata, coordinate, annotation and phenotype evidence one step at a time.$tib1_6$,'tutor_and_ai','undergraduate',4,'draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'intervention_strategy',$tih1_7$Stop over-interpretation$tih1_7$,$tib1_7$If the learner jumps from a digital value to phenotype, require the missing molecular and experimental steps explicitly.$tib1_7$,'tutor_and_ai','undergraduate',4,'draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=1),'mastery_criterion',$tih1_8$Dataset interpretation mastery$tih1_8$,$tib1_8$Give an unfamiliar dataset and require biological source, measured entity, processing steps, representation, missing context and justified conclusions.$tib1_8$,'tutor_and_ai','undergraduate',4,'draft',80);

-- Lesson 2
update public.academic_lessons l
set title=$title2$Cells, Organelles & Cellular Organisation$title2$, summary=$summary2$This lesson explains the cell as the operating context of molecular biology. Students learn how prokaryotic and eukaryotic organisation, compartmentalisation, cell type, cell state and tissue heterogeneity affect the meaning of molecular measurements.$summary2$, rigor_level=4, lifecycle_status='draft'
from public.academic_course_modules m
where m.id=l.module_id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s01-the-cell-is-the-context-in-which-molecules-act','orientation',$h2_1$The cell is the context in which molecules act$h2_1$,$b2_1$DNA, RNA and proteins do not act in isolation. Their behaviour depends on cellular location, molecular partners, membrane boundaries, organelles and physiological state. The guiding question is therefore: **where can this process occur, and what cellular structures must be present for it to happen?**$b2_1$,10,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s02-cells-as-bounded-biochemical-systems','theory',$h2_2$Cells as bounded biochemical systems$h2_2$,$b2_2$Cells maintain an internal environment separated from the external environment by a membrane. Within that boundary, metabolism, information processing, biosynthesis, signalling and homeostasis occur.

A cell is not a bag of molecules. Spatial organisation changes reaction rates, molecular access and regulatory possibilities.$b2_2$,20,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s03-prokaryotic-organisation','theory',$h2_3$Prokaryotic organisation$h2_3$,$b2_3$Bacteria and archaea are prokaryotic organisms. Their genomic DNA is not enclosed in a membrane-bound nucleus. A typical bacterial cell contains a plasma membrane, cytoplasm, ribosomes and a nucleoid region containing the chromosome; many species also contain plasmids, cell walls and external structures.

Transcription and translation can be spatially coupled because newly synthesised RNA does not first need to leave a nucleus.

![Prokaryotic versus eukaryotic organisation](/academic/bioinf-ug-101/m01/prokaryotic-vs-eukaryotic-cell.svg)$b2_3$,30,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s04-eukaryotic-organisation','theory',$h2_4$Eukaryotic organisation$h2_4$,$b2_4$Eukaryotic cells contain a membrane-bound nucleus and extensive internal compartmentalisation. Major structures include the nucleus, mitochondria, endoplasmic reticulum, Golgi apparatus, lysosomes, peroxisomes, cytoskeleton and plasma membrane.

Compartmentalisation allows different chemical environments and reaction systems to coexist within one cell.$b2_4$,40,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s05-the-nucleus-and-genome-compartmentalisation','theory',$h2_5$The nucleus and genome compartmentalisation$h2_5$,$b2_5$The nucleus contains most eukaryotic genomic DNA and separates transcription from cytoplasmic translation. Nuclear pores regulate traffic between nucleus and cytoplasm. This separation creates additional regulatory steps involving RNA processing, export and quality control.

A sequencing experiment that measures total RNA may therefore contain different proportions of nuclear and cytoplasmic RNA depending on sample preparation.$b2_5$,50,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s06-mitochondria-and-organelle-genomes','theory',$h2_6$Mitochondria and organelle genomes$h2_6$,$b2_6$Mitochondria are central to cellular energy metabolism and contain their own DNA. Mitochondrial sequences can contribute substantially to sequencing datasets, especially in some tissues and library preparations.

This illustrates why “the genome” is not always a single physical compartment and why bioinformatics pipelines often distinguish nuclear and mitochondrial sequence.$b2_6$,60,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s07-endoplasmic-reticulum-golgi-and-trafficking','theory',$h2_7$Endoplasmic reticulum, Golgi and trafficking$h2_7$,$b2_7$The rough endoplasmic reticulum is associated with ribosomes producing proteins destined for secretion, membranes or particular organelles. Proteins may fold and undergo modification before moving through the Golgi apparatus for further processing and sorting.

Protein localisation is part of function. A mutation may leave protein abundance unchanged yet still disrupt localisation or trafficking.

![Organelle function map](/academic/bioinf-ug-101/m01/organelle-function-map.svg)$b2_7$,70,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s08-membranes-create-selective-boundaries','theory',$h2_8$Membranes create selective boundaries$h2_8$,$b2_8$Biological membranes are mainly lipid bilayers containing proteins and other molecules. They create selective boundaries while allowing controlled transport and signalling.

Later, when students encounter transmembrane domains or localisation signals in protein sequences, those sequence features will be meaningful because they correspond to this physical architecture.$b2_8$,80,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s09-biological-scale','intuition',$h2_9$Biological scale$h2_9$,$b2_9$Tissues, cells, organelles, proteins and covalent bonds occupy very different scales. A typical animal cell is measured in micrometres, many proteins in nanometres and chemical bonds in fractions of a nanometre.

The purpose is not to memorise one exact size for every structure. The purpose is to understand how a tissue-level observation can emerge from molecular events many orders of magnitude smaller.

![Biological scale](/academic/bioinf-ug-101/m01/cellular-scale.svg)$b2_9$,90,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s10-cell-type-versus-cell-state','theory',$h2_10$Cell type versus cell state$h2_10$,$b2_10$A **cell type** describes relatively stable biological identity, such as neuron, hepatocyte or T cell. A **cell state** describes a dynamic condition, such as activated, proliferating, stressed or hypoxic.

Two cells of the same type can therefore show different molecular profiles because they occupy different states. Two different cell types can also share some state-associated programmes.$b2_10$,100,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s11-tissue-heterogeneity-and-bulk-measurements','theory',$h2_11$Tissue heterogeneity and bulk measurements$h2_11$,$b2_11$Most tissue samples contain multiple cell populations. A bulk measurement therefore combines signals from those populations. Conceptually,

$$
\text{bulk signal}
=
\sum_{k=1}^{K}
(\text{cell fraction}_k)(\text{cell-specific signal}_k).
$$

This is a conceptual expression rather than a full statistical model, but it captures a crucial point: a change in bulk expression may reflect altered expression within cells, altered cell proportions, or both.

![Bulk tissue mixture](/academic/bioinf-ug-101/m01/bulk-tissue-mixture.svg)$b2_11$,110,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s12-tumour-samples-with-different-cell-mixtures','worked_example',$h2_12$Tumour samples with different cell mixtures$h2_12$,$b2_12$Sample A contains 70% tumour cells, 20% immune cells and 10% stromal cells. Sample B contains 40% tumour cells, 50% immune cells and 10% stromal cells.

Suppose gene X is expressed predominantly by immune cells. Gene X can appear more abundant in sample B even if the tumour cells themselves have identical biology in both samples.

Therefore “gene X is up-regulated in tumour B” may be misleading. The analyst must ask whether the signal reflects cell composition, cell-intrinsic regulation or both.$b2_12$,120,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s13-bioinformatics-consequences-of-cellular-organisa','application',$h2_13$Bioinformatics consequences of cellular organisation$h2_13$,$b2_13$Cellular organisation appears directly in datasets. Examples include mitochondrial reads, ribosomal RNA, cell-type-specific expression, organelle-targeting sequences and contamination from neighbouring tissue.

A biologically informed analyst recognises that such patterns may be expected consequences of sample composition rather than software errors.$b2_13$,130,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s14-locate-the-process','practice',$h2_14$Locate the process$h2_14$,$b2_14$For each process, identify the principal cellular compartment in a typical eukaryotic cell and explain why location matters:

1. genomic DNA replication;
2. transcription of nuclear genes;
3. cytosolic translation;
4. synthesis of a secreted protein;
5. oxidative phosphorylation;
6. degradation of selected cellular material.

Then identify which processes are organised differently in a bacterium.$b2_14$,140,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s15-mastery-standard','mastery_check',$h2_15$Mastery standard$h2_15$,$b2_15$Mastery requires more than naming organelles. Students should explain how cellular architecture constrains molecular processes and how sample composition affects observed data.

Given a tissue-level measurement, they should immediately ask whether heterogeneity, organelle content or cell state could contribute to the pattern.$b2_15$,150,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'bioinf-m01-l02-s16-lesson-synthesis','summary',$h2_16$Lesson synthesis$h2_16$,$b2_16$Cells provide the spatial and physiological context of molecular biology. Prokaryotic and eukaryotic organisation differ, eukaryotic compartmentalisation adds regulatory layers, and tissues are mixtures of cells rather than homogeneous samples. Molecular datasets inherit all of this biological structure.$b2_16$,160,'draft');

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'diagnostic_question',$tih2_1$Cell-location diagnostic$tih2_1$,$tib2_1$Ask where transcription, cytosolic translation and oxidative phosphorylation occur in a typical eukaryotic cell and how bacteria differ.$tib2_1$,'tutor_and_ai','undergraduate',4,'draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'misconception',$tih2_2$Tissue is not one cell type$tih2_2$,$tib2_2$Target the assumption that a bulk tissue measurement represents a homogeneous cell population.$tib2_2$,'tutor_and_ai','undergraduate',4,'draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'teaching_strategy',$tih2_3$Structure-function-location triad$tih2_3$,$tib2_3$For each organelle teach structure, principal function and consequence for molecular data rather than memorising names.$tib2_3$,'tutor_and_ai','undergraduate',4,'draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'explanation_variant',$tih2_4$Reaction-environment analogy$tih2_4$,$tib2_4$Describe organelles as specialised reaction environments rather than departments with one rigid function.$tib2_4$,'tutor_and_ai','undergraduate',4,'draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'socratic_sequence',$tih2_5$Bulk expression reasoning$tih2_5$,$tib2_5$If a bulk gene changes, ask which cells express it, whether cell fractions changed and whether cell-intrinsic expression changed.$tib2_5$,'tutor_and_ai','undergraduate',4,'draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'example_ladder',$tih2_6$From cell to tissue$tih2_6$,$tib2_6$Move from one cell type to a two-cell mixture and then to tumour, immune and stromal mixtures.$tib2_6$,'tutor_and_ai','undergraduate',4,'draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'intervention_strategy',$tih2_7$Compartment correction$tih2_7$,$tib2_7$When a process is misplaced, ask what molecular machinery it requires and where that machinery is located.$tib2_7$,'tutor_and_ai','undergraduate',4,'draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=2),'mastery_criterion',$tih2_8$Cellular-context mastery$tih2_8$,$tib2_8$Learner explains how compartment, cell type, state and heterogeneity alter molecular measurements.$tib2_8$,'tutor_and_ai','undergraduate',4,'draft',80);

-- Lesson 3
update public.academic_lessons l
set title=$title3$Chemical Bonds, Molecular Interactions & Biological Energetics$title3$, summary=$summary3$This lesson supplies the chemical foundation linking sequence to structure and function. Students study covalent and non-covalent interactions, polarity, electrostatics, hydrogen bonding, hydrophobicity, Gibbs free energy, kinetics, pH and pKa.$summary3$, rigor_level=4, lifecycle_status='draft'
from public.academic_course_modules m
where m.id=l.module_id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s01-from-sequence-symbols-to-chemistry','orientation',$h3_1$From sequence symbols to chemistry$h3_1$,$b3_1$A nucleotide or amino-acid sequence matters because every symbol corresponds to a chemical entity with physical properties. Molecular structure and function emerge from covalent architecture plus networks of non-covalent interactions.

Bioinformatics often predicts function from sequence; this lesson explains the chemistry that makes such predictions biologically meaningful.$b3_1$,10,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s02-atoms-electrons-and-valence','prerequisite_check',$h3_2$Atoms, electrons and valence$h3_2$,$b3_2$Atoms contain positively charged nuclei surrounded by electrons. Chemical bonding depends especially on valence electrons, the electrons most directly involved in interactions between atoms.

The required foundation is to understand why atoms share electrons, carry charge, differ in electronegativity and create polar or non-polar regions within biomolecules.$b3_2$,20,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s03-covalent-bonds-create-durable-molecular-framewor','theory',$h3_3$Covalent bonds create durable molecular frameworks$h3_3$,$b3_3$A covalent bond forms when atoms share electron density. Covalent bonds build the stable backbones of biomolecules. Examples include phosphodiester bonds in nucleic acids, peptide bonds in proteins, carbon–carbon bonds in organic molecules and disulfide bonds between cysteine residues.

Covalent connectivity determines which atoms belong to one molecule; non-covalent interactions then influence how that molecule folds, associates and behaves.$b3_3$,30,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s04-electronegativity-partial-charge-and-polarity','theory',$h3_4$Electronegativity, partial charge and polarity$h3_4$,$b3_4$Atoms differ in their tendency to attract shared electrons. Unequal sharing makes a bond polar and creates partial charges. Water is the key biological example: oxygen attracts electron density more strongly than hydrogen, creating a partially negative oxygen region and partially positive hydrogen regions.

Polarity influences solubility, hydrogen bonding, membrane behaviour and protein folding.$b3_4$,40,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s05-electrostatic-interactions-and-charge','theory',$h3_5$Electrostatic interactions and charge$h3_5$,$b3_5$Opposite charges attract and like charges repel. Charged biological groups include the phosphate backbone of nucleic acids and ionisable amino-acid side chains.

Electrostatic interactions depend on distance and environment. Water and dissolved ions can shield charges, so interaction strength in a cell can differ substantially from a vacuum model.$b3_5$,50,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s06-hydrogen-bonds-donors-acceptors-and-geometry','theory',$h3_6$Hydrogen bonds: donors, acceptors and geometry$h3_6$,$b3_6$A hydrogen bond typically involves a hydrogen covalently attached to an electronegative donor atom interacting with an acceptor atom that has available electron density:

$$
D-H\cdots A.
$$

Hydrogen bonds are directional. Their contribution depends on geometry and local environment. They contribute to complementary base pairing, RNA structure, protein secondary structure and molecular recognition.

![Hydrogen bond geometry](/academic/bioinf-ug-101/m01/hydrogen-bond-geometry.svg)$b3_6$,60,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s07-van-der-waals-interactions-and-close-packing','theory',$h3_7$van der Waals interactions and close packing$h3_7$,$b3_7$Atoms without permanent charge can interact through transient fluctuations in electron distribution. These short-range van der Waals interactions become important when molecular surfaces pack closely.

A large interface can accumulate many individually weak contacts, so subtle changes in molecular shape or side-chain volume may alter binding or folding.$b3_7$,70,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s08-the-hydrophobic-effect','theory',$h3_8$The hydrophobic effect$h3_8$,$b3_8$Non-polar groups do not form favourable interactions with water in the same way polar groups do. In aqueous environments, non-polar surfaces tend to cluster, reducing exposed area.

The hydrophobic effect is central to lipid-bilayer formation and protein folding. It should not be described as a conventional “hydrophobic bond.”

![Hydrophobic effect](/academic/bioinf-ug-101/m01/hydrophobic-effect.svg)$b3_8$,80,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s09-interaction-hierarchy-without-oversimplification','intuition',$h3_9$Interaction hierarchy without oversimplification$h3_9$,$b3_9$Covalent bonds create connectivity. Electrostatic interactions, hydrogen bonds, van der Waals contacts and hydrophobic effects influence folding and association. There is no single universal ranking that predicts biological behaviour in every environment.

Solvent, temperature, ionic strength, geometry and the number of simultaneous contacts all contribute to the net effect.

![Molecular interaction hierarchy](/academic/bioinf-ug-101/m01/molecular-interaction-hierarchy.svg)$b3_9$,90,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s10-gibbs-free-energy','theory',$h3_10$Gibbs free energy$h3_10$,$b3_10$A useful thermodynamic quantity is

$$
\Delta G=\Delta H-T\Delta S.
$$

Here $\Delta H$ captures enthalpic contributions, $\Delta S$ captures entropy change and $T$ is absolute temperature. A process with $\Delta G<0$ is thermodynamically favourable under the stated conditions. A process with $\Delta G>0$ requires energetic coupling or input.

Thermodynamic favourability does not specify how quickly a process occurs.

![Free-energy landscape](/academic/bioinf-ug-101/m01/free-energy-landscape.svg)$b3_10$,100,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s11-entropy-without-the-disorder-shortcut','theory',$h3_11$Entropy without the “disorder” shortcut$h3_11$,$b3_11$Entropy is related to the number of microscopic arrangements compatible with a macroscopic state. Calling it merely “disorder” is often too vague for molecular reasoning.

Solvent contributes strongly to biological entropy. Hydrophobic association can become favourable partly because water molecules gain accessible configurations when non-polar surfaces cluster.$b3_11$,110,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s12-kinetics-activation-energy-and-enzymes','theory',$h3_12$Kinetics, activation energy and enzymes$h3_12$,$b3_12$A reaction can be thermodynamically favourable yet extremely slow because molecules must cross an activation-energy barrier. Enzymes accelerate reactions by providing lower-barrier pathways.

Enzymes do not change the equilibrium free-energy difference between reactants and products. “Favourable” therefore does not mean “instantaneous.”$b3_12$,120,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s13-ph-and-logarithmic-reasoning','theory',$h3_13$pH and logarithmic reasoning$h3_13$,$b3_13$pH is defined as

$$
pH=-\log_{10}[H^+].
$$

Because the scale is logarithmic, a one-unit change corresponds to a tenfold change in hydrogen-ion concentration. Ionisation state affects charge, hydrogen bonding and molecular recognition.

![pH and protonation](/academic/bioinf-ug-101/m01/ph-protonation.svg)$b3_13$,130,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s14-pka-and-henderson-hasselbalch','derivation',$h3_14$pKa and Henderson–Hasselbalch$h3_14$,$b3_14$For a weak acid $HA\rightleftharpoons H^+ + A^-$,

$$
pH=pK_a+\log_{10}\left(\frac{[A^-]}{[HA]}\right).
$$

When $pH=pK_a$, protonated and deprotonated forms are present at equal concentrations. When pH rises above pKa, the deprotonated form becomes more favoured. This explains why amino-acid side chains can change charge across environments.$b3_14$,140,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s15-temperature-salt-and-molecular-environment','application',$h3_15$Temperature, salt and molecular environment$h3_15$,$b3_15$Biomolecular behaviour depends on conditions. Temperature alters thermal motion and thermodynamic contributions. Salt changes electrostatic screening. pH changes protonation. Solvent composition influences hydrophobic and polar interactions.

Experimental metadata about buffer, temperature and ionic strength can therefore be biologically important.$b3_15$,150,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s16-why-gc-rich-dna-can-be-more-stable','worked_example',$h3_16$Why GC-rich DNA can be more stable$h3_16$,$b3_16$GC-rich DNA is often more thermally stable than AT-rich DNA, but the explanation should not be reduced to “GC has three hydrogen bonds and AT has two.” Base stacking, sequence context, ionic conditions and solvent effects also contribute.

Hydrogen bonding helps specify complementary pairing, while stacking makes major energetic contributions to duplex stability.$b3_16$,160,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s17-glu-to-val-substitution','worked_example',$h3_17$Glu to Val substitution$h3_17$,$b3_17$Consider glutamate to valine. Glutamate is usually negatively charged near physiological pH; valine is non-polar and hydrophobic. Possible effects include loss of an electrostatic interaction, creation of unfavourable hydrophobic exposure, altered packing or disruption of a binding interface.

The effect depends on location: the same substitution can be tolerated on one surface and damaging in an active site or buried core.$b3_17$,170,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s18-interaction-reasoning','practice',$h3_18$Interaction reasoning$h3_18$,$b3_18$For each scenario, identify the dominant chemical ideas and explain the mechanism:

1. a positively charged protein region binds DNA;
2. a non-polar side chain moves from a protein core to solvent;
3. a histidine-containing active site is exposed to strongly acidic conditions;
4. a DNA duplex is heated;
5. a mutation removes a hydrogen-bond donor from a ligand-binding pocket.$b3_18$,180,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s19-mastery-standard','mastery_check',$h3_19$Mastery standard$h3_19$,$b3_19$Students should connect a sequence-level change to a chemical change and then to a plausible structural or functional consequence. They must distinguish covalent connectivity, non-covalent interaction, thermodynamic favourability and kinetic rate, and interpret basic pH/pKa relationships.$b3_19$,190,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'bioinf-m01-l03-s20-lesson-synthesis','summary',$h3_20$Lesson synthesis$h3_20$,$b3_20$Biomolecular behaviour emerges from chemistry. Covalent bonds create stable frameworks; non-covalent interactions organise structure and recognition; thermodynamics determines favourability; kinetics determines rate; and the environment modulates all of them. This chemistry gives biological sequences physical meaning.$b3_20$,200,'draft');

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'diagnostic_question',$tih3_1$Chemistry diagnostic$tih3_1$,$tib3_1$Ask why replacing a negatively charged amino acid with a hydrophobic residue could affect protein function.$tib3_1$,'tutor_and_ai','undergraduate',4,'draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'misconception',$tih3_2$Weak does not mean unimportant$tih3_2$,$tib3_2$Target the idea that non-covalent interactions are negligible because each is weaker than a covalent bond.$tib3_2$,'tutor_and_ai','undergraduate',4,'draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'teaching_strategy',$tih3_3$Sequence-to-chemistry chain$tih3_3$,$tib3_3$Require changed chemical property, changed interaction, structural or binding consequence, then functional hypothesis.$tib3_3$,'tutor_and_ai','undergraduate',4,'draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'explanation_variant',$tih3_4$Interaction network view$tih3_4$,$tib3_4$Reframe stability as the net result of many context-dependent interactions rather than one strongest bond.$tib3_4$,'tutor_and_ai','undergraduate',4,'draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'socratic_sequence',$tih3_5$Thermodynamics versus kinetics$tih3_5$,$tib3_5$Ask whether a process is favourable, whether that determines rate, what the activation barrier is and what an enzyme changes.$tib3_5$,'tutor_and_ai','undergraduate',4,'draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'example_ladder',$tih3_6$Environmental dependence$tih3_6$,$tib3_6$Compare the same charged interaction in low salt, high salt and altered pH.$tib3_6$,'tutor_and_ai','undergraduate',4,'draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'intervention_strategy',$tih3_7$Repair pH confusion$tih3_7$,$tib3_7$If pH is treated linearly, calculate hydrogen-ion concentration for values one pH unit apart.$tib3_7$,'tutor_and_ai','undergraduate',4,'draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=3),'mastery_criterion',$tih3_8$Chemical reasoning mastery$tih3_8$,$tib3_8$Learner connects charge, polarity, hydrogen bonding, hydrophobicity, free energy and pH to biomolecular behaviour.$tib3_8$,'tutor_and_ai','undergraduate',4,'draft',80);

-- Lesson 4
update public.academic_lessons l
set title=$title4$Nucleotides, Amino Acids, Lipids & Carbohydrates$title4$, summary=$summary4$This lesson connects the molecular alphabets of bioinformatics to the physical biomolecules they represent. Students study nucleotides, nucleic-acid directionality, amino-acid chemistry, peptide bonds, lipids, carbohydrates and simple sequence composition.$summary4$, rigor_level=4, lifecycle_status='draft'
from public.academic_course_modules m
where m.id=l.module_id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s01-from-molecular-alphabet-to-biological-structure','orientation',$h4_1$From molecular alphabet to biological structure$h4_1$,$b4_1$Bioinformatics frequently represents biology as strings. DNA and RNA are written using nucleotide symbols; proteins are written using amino-acid symbols. Those symbols are useful only because they correspond to molecules with distinct structures and chemical properties.

![Major biomolecule classes](/academic/bioinf-ug-101/m01/biomolecule-comparison.svg)$b4_1$,10,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s02-nucleosides-and-nucleotides','theory',$h4_2$Nucleosides and nucleotides$h4_2$,$b4_2$A nucleoside contains a nitrogenous base linked to a sugar. A nucleotide contains the base and sugar plus one or more phosphate groups:

$$
\text{nucleoside}=\text{base}+\text{sugar},
$$

$$
\text{nucleotide}=\text{base}+\text{sugar}+\text{phosphate}.
$$

DNA contains deoxyribose while RNA contains ribose. The difference is chemically small but contributes to important differences in stability and reactivity.

![Nucleotide anatomy](/academic/bioinf-ug-101/m01/nucleotide-anatomy.svg)$b4_2$,20,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s03-purines-pyrimidines-and-sequence-alphabets','theory',$h4_3$Purines, pyrimidines and sequence alphabets$h4_3$,$b4_3$Adenine and guanine are purines. Cytosine, thymine and uracil are pyrimidines. DNA principally uses A, C, G and T; RNA principally uses A, C, G and U.

The computational alphabet is simple, but the bases are not chemically interchangeable. Complementary pairing and stacking arise from shape and interaction patterns rather than arbitrary symbol matching.$b4_3$,30,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s04-phosphodiester-bonds-and-directionality','theory',$h4_4$Phosphodiester bonds and directionality$h4_4$,$b4_4$Nucleotides are joined through phosphodiester bonds to form a sugar-phosphate backbone. Nucleic-acid strands have a defined direction described using the sugar carbon numbering:

$$
5'\rightarrow3'.
$$

Directionality is fundamental to replication, transcription, sequencing and sequence analysis. Reversing a sequence without considering strand orientation can change its biological interpretation.

![DNA directionality](/academic/bioinf-ug-101/m01/dna-directionality.svg)$b4_4$,40,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s05-general-amino-acid-structure','theory',$h4_5$General amino-acid structure$h4_5$,$b4_5$Protein-building amino acids share a common backbone containing an amino group, carboxyl group, hydrogen and side chain attached to the alpha carbon. The side chain, or $R$ group, provides much of the chemical diversity.

At physiological pH the backbone is commonly ionised, and several side chains can also carry charge.$b4_5$,50,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s06-side-chain-chemistry-and-useful-classes','theory',$h4_6$Side-chain chemistry and useful classes$h4_6$,$b4_6$Amino acids are often grouped as non-polar, polar uncharged, acidic, basic, aromatic or structurally distinctive. These groups are useful but should not be treated as rigid laws.

The important question is what chemical capability a side chain provides: charge, hydrogen bonding, hydrophobic packing, aromatic interaction, conformational restriction or covalent cross-linking.

![Amino-acid chemical classes](/academic/bioinf-ug-101/m01/amino-acid-classes.svg)$b4_6$,60,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s07-peptide-bonds-and-protein-directionality','theory',$h4_7$Peptide bonds and protein directionality$h4_7$,$b4_7$Amino acids are linked by peptide bonds to form polypeptide chains. Protein sequences are conventionally written from the amino or N terminus to the carboxyl or C terminus:

$$
N\text{-terminus}\rightarrow C\text{-terminus}.
$$

As with nucleic acids, direction is part of the representation rather than a formatting choice.$b4_7$,70,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s08-why-one-amino-acid-substitution-can-matter','application',$h4_8$Why one amino-acid substitution can matter$h4_8$,$b4_8$Two proteins can differ at one residue yet behave very differently if the substitution changes charge, hydrophobicity, steric size, flexibility or interaction geometry.

A sequence comparison should therefore move beyond “same versus different.” The biological question is whether the substitution changes a chemical role required at that position.$b4_8$,80,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s09-lipids-and-amphipathic-organisation','theory',$h4_9$Lipids and amphipathic organisation$h4_9$,$b4_9$Major lipid classes include fatty-acid-containing molecules, phospholipids and sterols. Many membrane lipids are amphipathic: they contain both hydrophilic and hydrophobic regions.

In water, amphipathic molecules can self-organise into bilayers with hydrophobic regions buried away from water and polar regions exposed to it. This is the structural basis of cellular membranes.

![Phospholipid bilayer](/academic/bioinf-ug-101/m01/phospholipid-bilayer.svg)$b4_9$,90,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s10-carbohydrates-and-glycosidic-bonds','theory',$h4_10$Carbohydrates and glycosidic bonds$h4_10$,$b4_10$Carbohydrates include monosaccharides, oligosaccharides and polysaccharides. They participate in energy storage, structural support, cell recognition and molecular modification.

Sugars can be connected through glycosidic bonds, and different linkage patterns generate molecules with different structures and biological functions.$b4_10$,100,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s11-quantifying-sequence-composition','derivation',$h4_11$Quantifying sequence composition$h4_11$,$b4_11$For a sequence of length $L$, the proportion of symbol $i$ is

$$
p_i=\frac{n_i}{L}.
$$

For DNA,

$$
GC\%=100\times\frac{n_G+n_C}{L}.
$$

Composition is a simple computational summary of a molecular sequence. Its interpretation depends on organism, genomic region, assay and biological question.$b4_11$,110,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s12-gc-content','worked_example',$h4_12$GC content$h4_12$,$b4_12$Consider `ATGCGCGTAA`. Its length is $L=10$. There are three G bases and three C bases, so

$$
GC\%=100\times\frac{3+3}{10}=60\%.
$$

The calculation is straightforward. The interpretation is not: 60% GC does not by itself identify an organism, gene or function.$b4_12$,120,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s13-lysine-to-glutamate-substitution','worked_example',$h4_13$Lysine to glutamate substitution$h4_13$,$b4_13$Lysine is usually positively charged near physiological pH whereas glutamate is usually negatively charged. A Lys$\rightarrow$Glu substitution therefore reverses local charge.

Possible effects include altered protein-DNA binding, changed salt bridges, modified protein-protein interactions or local destabilisation. Whether any effect occurs depends on position and structure.$b4_13$,130,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s14-from-symbols-to-chemistry','practice',$h4_14$From symbols to chemistry$h4_14$,$b4_14$1. Explain the difference between nucleoside and nucleotide.
2. State why $5'\rightarrow3'$ direction matters.
3. Compare a hydrophobic and a charged amino-acid side chain.
4. Explain why phospholipids form bilayers in water.
5. Calculate GC% for `GGATCCATGC`.
6. Give one reason a conservative-looking amino-acid change could still affect function.$b4_14$,140,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s15-mastery-standard','mastery_check',$h4_15$Mastery standard$h4_15$,$b4_15$Students should look at a nucleotide or amino-acid sequence and explain what the symbols represent physically. They should understand directionality, molecular connectivity and how sequence composition or substitutions can be linked to chemistry.$b4_15$,150,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'bioinf-m01-l04-s16-lesson-synthesis','summary',$h4_16$Lesson synthesis$h4_16$,$b4_16$Nucleotides and amino acids create the primary sequence alphabets of genomics and protein bioinformatics. Their chemistry gives those alphabets meaning. Lipids and carbohydrates provide essential structural and functional context even though they are less often represented as simple strings.$b4_16$,160,'draft');

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'diagnostic_question',$tih4_1$Biomolecule diagnostic$tih4_1$,$tib4_1$Ask the difference between nucleoside and nucleotide and why 5-prime to 3-prime and N-to-C directionality matter.$tib4_1$,'tutor_and_ai','undergraduate',4,'draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'misconception',$tih4_2$Sequence symbols are not chemically equivalent$tih4_2$,$tib4_2$Target the belief that all one-character substitutions are biologically comparable.$tib4_2$,'tutor_and_ai','undergraduate',4,'draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'teaching_strategy',$tih4_3$Alphabet-to-molecule mapping$tih4_3$,$tib4_3$Whenever a sequence is shown, connect each symbol to the physical molecular group and chemistry it represents.$tib4_3$,'tutor_and_ai','undergraduate',4,'draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'explanation_variant',$tih4_4$Building-block map$tih4_4$,$tib4_4$Compare nucleotides, amino acids, lipids and carbohydrates by connectivity, role and typical computational representation.$tib4_4$,'tutor_and_ai','undergraduate',4,'draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'socratic_sequence',$tih4_5$Substitution reasoning$tih4_5$,$tib4_5$Ask what property changed, where the residue is located, what interaction may be affected and what experiment would test it.$tib4_5$,'tutor_and_ai','undergraduate',4,'draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'example_ladder',$tih4_6$Composition ladder$tih4_6$,$tib4_6$Begin with base counting, then proportions and GC percentage, then discuss what composition can and cannot establish.$tib4_6$,'tutor_and_ai','undergraduate',4,'draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'intervention_strategy',$tih4_7$Directionality reset$tih4_7$,$tib4_7$If orientation is confused, label terminal groups and rewrite the sequence with explicit direction.$tib4_7$,'tutor_and_ai','undergraduate',4,'draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4),'mastery_criterion',$tih4_8$Biomolecular alphabet mastery$tih4_8$,$tib4_8$Learner explains physical meaning, directionality, connectivity and basic composition summaries.$tib4_8$,'tutor_and_ai','undergraduate',4,'draft',80);

-- Lesson 5
update public.academic_lessons l
set title=$title5$Information Flow in Molecular Biology$title5$, summary=$summary5$This lesson integrates replication, transcription, RNA processing, translation, non-coding RNA and reverse transcription. Students learn to connect biological information flow with the molecular layer measured by common experimental technologies.$summary5$, rigor_level=4, lifecycle_status='draft'
from public.academic_course_modules m
where m.id=l.module_id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s01-the-central-dogma-as-a-framework-not-a-slogan','orientation',$h5_1$The central dogma as a framework, not a slogan$h5_1$,$b5_1$The familiar diagram

$$
DNA\rightarrow RNA\rightarrow Protein
$$

is a useful starting point but not a complete description of cellular information processing. A rigorous understanding requires separating replication, transcription and translation, recognising RNA processing and non-coding RNA, and identifying which layer each assay measures.

![DNA to RNA to protein](/academic/bioinf-ug-101/m01/dna-rna-protein-flow.svg)$b5_1$,10,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s02-replication-dna-to-dna','theory',$h5_2$Replication: DNA to DNA$h5_2$,$b5_2$Replication copies DNA so genetic information can be transmitted during cell division. Detailed enzymology belongs in M03. Here the key distinction is conceptual: replication preserves genomic information, whereas transcription expresses selected regions as RNA.$b5_2$,20,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s03-transcription-dna-to-rna','theory',$h5_3$Transcription: DNA to RNA$h5_3$,$b5_3$During transcription, RNA polymerase uses one DNA strand as template to synthesise RNA. Only selected genomic regions are transcribed, and transcription is regulated.

The presence of a genomic sequence therefore does not imply that it is transcribed in every cell type or condition.$b5_3$,30,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s04-template-strand-coding-strand-and-orientation','theory',$h5_4$Template strand, coding strand and orientation$h5_4$,$b5_4$For a protein-coding region, RNA is complementary to the DNA template strand and resembles the coding strand except that uracil replaces thymine. RNA is synthesised $5'\rightarrow3'$ while the template is read in the opposite orientation.

Strand errors can produce completely incorrect transcript or protein predictions.

![Coding and template strands](/academic/bioinf-ug-101/m01/coding-template-strands.svg)$b5_4$,40,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s05-eukaryotic-rna-processing','theory',$h5_5$Eukaryotic RNA processing$h5_5$,$b5_5$Primary eukaryotic transcripts can undergo 5' capping, cleavage and polyadenylation at the 3' end, and removal of introns by splicing.

Genomic DNA sequence and mature messenger RNA sequence are therefore not identical representations of the same information.$b5_5$,50,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s06-alternative-splicing-and-isoforms','theory',$h5_6$Alternative splicing and isoforms$h5_6$,$b5_6$A single gene can produce multiple RNA isoforms by using different combinations of exons or splice sites. Different isoforms can encode different proteins or alter regulatory features.

Therefore,

$$
\text{one gene}\not\Rightarrow\text{one transcript}\not\Rightarrow\text{one protein}.
$$

![Alternative splicing](/academic/bioinf-ug-101/m01/alternative-splicing.svg)$b5_6$,60,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s07-codons-and-the-genetic-code','theory',$h5_7$Codons and the genetic code$h5_7$,$b5_7$Protein-coding RNA is interpreted in groups of three nucleotides called codons. Codons specify amino acids or translation termination signals. The genetic code is redundant: multiple codons can specify the same amino acid.

Redundancy does not mean every synonymous change is biologically irrelevant because RNA structure, codon usage and regulation can also matter.$b5_7$,70,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s08-reading-frames-and-open-reading-frames','theory',$h5_8$Reading frames and open reading frames$h5_8$,$b5_8$A nucleotide sequence can be partitioned into codons in different reading frames. Candidate coding frames can occur on both DNA strands.

A long open reading frame may suggest protein-coding potential but does not by itself prove coding status. Start context, conservation, transcript evidence and annotation can contribute.$b5_8$,80,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s09-translation-rna-to-protein','theory',$h5_9$Translation: RNA to protein$h5_9$,$b5_9$During translation, ribosomes read messenger RNA while transfer RNAs deliver amino acids according to codon-anticodon pairing. The polypeptide then folds, localises and may undergo modification.

Translation converts a nucleotide-coded message into a chemically different polymer whose behaviour depends on amino-acid chemistry.$b5_9$,90,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s10-not-all-rna-is-translated','theory',$h5_10$Not all RNA is translated$h5_10$,$b5_10$Cells contain many functional RNAs that are not translated, including ribosomal RNA, transfer RNA, microRNA and many long non-coding RNAs. RNA therefore has structural, catalytic and regulatory functions in addition to serving as messenger.$b5_10$,100,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s11-extensions-to-the-simplified-information-flow-mo','theory',$h5_11$Extensions to the simplified information-flow model$h5_11$,$b5_11$Reverse transcriptases can copy RNA into DNA, creating the route

$$
RNA\rightarrow DNA.
$$

RNA viruses and other systems demonstrate why the central dogma should be understood as a framework for transfer of sequence information rather than a simplistic one-way slogan.

![Expanded information flow](/academic/bioinf-ug-101/m01/expanded-information-flow.svg)$b5_11$,110,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s12-different-assays-observe-different-molecular-lay','application',$h5_12$Different assays observe different molecular layers$h5_12$,$b5_12$DNA sequencing primarily measures genomic sequence and variation. RNA sequencing measures RNA-derived sequence and abundance information. Ribosome profiling provides information related to translation. Proteomics measures peptides and proteins.

Agreement across layers can strengthen interpretation, but disagreement is biologically possible and often informative.

![Molecular measurement layers](/academic/bioinf-ug-101/m01/molecular-measurement-layers.svg)$b5_12$,120,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s13-dna-variant-unchanged-rna-reduced-protein-activi','worked_example',$h5_13$DNA variant, unchanged RNA, reduced protein activity$h5_13$,$b5_13$Suppose a coding variant is observed. RNA abundance is unchanged but protein activity is reduced. Plausible mechanisms include altered active-site chemistry, folding instability, impaired localisation, altered interaction with another molecule or changed post-translational processing.

Unchanged RNA rules out some transcription-level explanations but does not rule out important protein-level effects.$b5_13$,130,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s14-rna-abundance-does-not-equal-protein-abundance','worked_example',$h5_14$RNA abundance does not equal protein abundance$h5_14$,$b5_14$Two samples can have similar messenger-RNA abundance but different protein abundance because translation efficiency, protein degradation, localisation or post-translational regulation differs.

A gene-expression result should therefore not automatically be described as a protein-expression result.$b5_14$,140,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s15-common-information-flow-errors','misconception',$h5_15$Common information-flow errors$h5_15$,$b5_15$Reject these shortcuts:

- every gene produces exactly one transcript;
- every RNA molecule is translated;
- transcript abundance directly equals protein abundance;
- a DNA variant must alter RNA abundance to affect phenotype;
- a long open reading frame proves coding status;
- the central dogma forbids RNA-to-DNA sequence transfer.$b5_15$,150,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s16-trace-information-and-evidence','practice',$h5_16$Trace information and evidence$h5_16$,$b5_16$For each scenario, identify the molecular layer and strongest justified conclusion:

1. a DNA variant is present but RNA abundance is unchanged;
2. one gene has two transcript isoforms;
3. protein abundance falls while RNA abundance remains stable;
4. reverse transcriptase copies an RNA genome into DNA;
5. an abundant RNA contains no long open reading frame.

Then propose the next experiment that would most directly test your mechanism.$b5_16$,160,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s17-mastery-standard','mastery_check',$h5_17$Mastery standard$h5_17$,$b5_17$Students should draw an expanded information-flow map including replication, transcription, RNA processing, translation, non-coding RNA and reverse transcription. Given a result, they should identify the molecular layer measured and avoid claiming changes at unmeasured layers.$b5_17$,170,'draft'),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'bioinf-m01-l05-s18-m01-synthesis','summary',$h5_18$M01 synthesis$h5_18$,$b5_18$M01 has moved from biological systems to cells, chemistry, biomolecular building blocks and information flow. Together these ideas provide the physical meaning behind the data types used throughout bioinformatics. The module’s central discipline is to connect sequence and data representations back to real molecules, experimental provenance and plausible mechanisms.$b5_18$,180,'draft');

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'diagnostic_question',$tih5_1$Central-dogma diagnostic$tih5_1$,$tib5_1$Ask whether every gene produces one RNA and one protein and use the answer to reveal oversimplification.$tib5_1$,'tutor_and_ai','undergraduate',4,'draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'misconception',$tih5_2$Measured layer discipline$tih5_2$,$tib5_2$Target the tendency to describe RNA abundance as protein expression or infer protein activity directly from DNA sequence.$tib5_2$,'tutor_and_ai','undergraduate',4,'draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'teaching_strategy',$tih5_3$Layer-by-layer tracing$tih5_3$,$tib5_3$For each case draw DNA, RNA and protein layers and mark exactly which layer was measured versus inferred.$tib5_3$,'tutor_and_ai','undergraduate',4,'draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'explanation_variant',$tih5_4$Information-flow network$tih5_4$,$tib5_4$Replace the one-line central dogma with replication, RNA processing, non-coding RNA and reverse transcription.$tib5_4$,'tutor_and_ai','undergraduate',4,'draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'socratic_sequence',$tih5_5$Variant mechanism sequence$tih5_5$,$tib5_5$Ask whether a variant alters transcript abundance, sequence, translation, protein stability, localisation or activity and which observation distinguishes them.$tib5_5$,'tutor_and_ai','undergraduate',4,'draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'example_ladder',$tih5_6$Gene-to-isoform ladder$tih5_6$,$tib5_6$Move from one gene/one transcript to alternative splicing, multiple protein isoforms and non-coding transcripts.$tib5_6$,'tutor_and_ai','undergraduate',4,'draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'intervention_strategy',$tih5_7$Correct strand errors$tih5_7$,$tib5_7$When orientation is wrong, require both DNA strands with 5-prime and 3-prime labels before deriving RNA.$tib5_7$,'tutor_and_ai','undergraduate',4,'draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5),'mastery_criterion',$tih5_8$Information-flow mastery$tih5_8$,$tib5_8$Learner traces replication, transcription, processing and translation and avoids claiming changes at unmeasured layers.$tib5_8$,'tutor_and_ai','undergraduate',4,'draft',80);

do $verify$
declare v_sections int; v_ti int; v_visuals int; begin
  select count(*) into v_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01';
  select count(*) into v_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01';
  select count(*) into v_visuals from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and s.body like '%/academic/bioinf-ug-101/m01/%.svg%';
  if v_sections <> 85 then raise exception 'Expected 85 sections, found %', v_sections; end if;
  if v_ti <> 40 then raise exception 'Expected 40 TI rows, found %', v_ti; end if;
  if v_visuals <> 23 then raise exception 'Expected 23 visual-containing sections, found %', v_visuals; end if;
  if exists (select 1 from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and num_nonnulls(ti.course_id,ti.module_id,ti.lesson_id,ti.concept_id)<>1) then
    raise exception 'TI scope invariant failed'; end if;
end;
$verify$;

commit;
