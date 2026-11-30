-- ============================================================
-- BIOINF-UG-101 · Molecular Biology for Bioinformatics
-- Architecture v1
--
-- 12 outcomes
-- 8 modules
-- 42 lessons
-- 8 assessment containers
--
-- All lifecycle states remain draft.
-- No delivery target is enabled.
-- No approval or publication occurs here.
-- ============================================================

begin;

-- ============================================================
-- FRESH BIOINF COURSE SHELL
-- Recreates BIOINF-UG-101 after the deliberate reset-to-zero.
-- Subject identity is inherited from BIOINF-UG-102 so we do
-- not guess or hard-code a subject UUID.
-- ============================================================

do $shell_preflight$
declare
  v_subject_id uuid;
begin

  if exists (
    select 1
    from public.academic_courses
    where id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
       or code='BIOINF-UG-101'
  ) then
    raise exception
      'Fresh BIOINF shell install aborted: BIOINF-UG-101 already exists.';
  end if;

  select subject_id
  into v_subject_id
  from public.academic_courses
  where code='BIOINF-UG-102'
  limit 1;

  if v_subject_id is null then
    raise exception
      'Fresh BIOINF shell install aborted: could not resolve bioinformatics subject from BIOINF-UG-102.';
  end if;

  insert into public.academic_courses
  (
    id,
    subject_id,
    slug,
    code,
    title,
    description,
    academic_level,
    minimum_lessons,
    target_min_lessons,
    target_max_lessons,
    prerequisites_note,
    audience_note,
    benchmark_note,
    authoring_standard,
    lifecycle_status,
    sort_order,
    version_number
  )
  values
  (
    '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,
    v_subject_id,
    'molecular-biology-bioinformatics',
    'BIOINF-UG-101',
    'Molecular Biology for Bioinformatics',
    'DNA, RNA, proteins, gene expression, regulation and biological context for computational analysis.',
    'undergraduate',
    30,
    36,
    46,
    'General scientific literacy is recommended. No prior formal molecular-biology or bioinformatics course is required.',
    'Designed for undergraduate learners preparing for bioinformatics, computational biology, genomics, biotechnology, biomedical science and related quantitative life-science study.',
    'Independently developed to meet a rigorous university-level standard in molecular biology for bioinformatics.',
    'MAT Molecular Biology for Bioinformatics Course Standard v1',
    'draft',
    10,
    1
  );

end;
$shell_preflight$;


do $preflight$
declare
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
begin
  if not exists (
    select 1
    from public.academic_courses
    where id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and code='BIOINF-UG-101'
      and lifecycle_status='draft'
  ) then
    raise exception 'BIOINF-UG-101 draft shell not found.';
  end if;

  select count(*)
  into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  if v_outcomes <> 0
     or v_modules <> 0
     or v_lessons <> 0
     or v_assessments <> 0
  then
    raise exception
      'BIOINF architecture install requires empty shell. outcomes=%, modules=%, lessons=%, assessments=%',
      v_outcomes,v_modules,v_lessons,v_assessments;
  end if;
end;
$preflight$;

update public.academic_courses
set
  description =
    'DNA, RNA, proteins, gene expression, regulation and biological context for computational analysis.',
  minimum_lessons = 30,
  target_min_lessons = 36,
  target_max_lessons = 46,
  prerequisites_note =
    'General scientific literacy is recommended. No prior formal molecular-biology or bioinformatics course is required.',
  audience_note =
    'Designed for undergraduate learners preparing for bioinformatics, computational biology, genomics, biotechnology, biomedical science and related quantitative life-science study.',
  benchmark_note =
    'Independently developed to meet a rigorous university-level standard in molecular biology for bioinformatics, with emphasis on breadth, mechanistic depth, biological precision, experimental reasoning and preparation for later computational study.',
  authoring_standard =
    'MAT Molecular Biology for Bioinformatics Course Standard v1'
where id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and code='BIOINF-UG-101';



insert into public.academic_course_learning_outcomes
(
  course_id,
  outcome,
  outcome_type,
  sort_order
)
select
  '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,
  v.outcome,
  (
    select o.outcome_type
    from public.academic_course_learning_outcomes o
    join public.academic_courses c
      on c.id=o.course_id
    where c.code='MEDSTAT-UG-101'
    order by o.sort_order
    limit 1
  ),
  v.sort_order
from (
  values
  ('Explain the molecular organisation of cells and the structures, properties and biological roles of major biomolecules relevant to bioinformatics.',10),
('Describe DNA structure, strand polarity, complementarity, base pairing, genome organisation and the molecular architecture of prokaryotic and eukaryotic genomes.',20),
('Explain chromosome organisation, chromatin packaging, centromeres, telomeres and the relationship between genome packaging and biological function.',30),
('Explain the molecular mechanisms of DNA replication, replication fidelity, DNA damage, repair pathways, recombination and genome stability.',40),
('Distinguish genes, promoters, regulatory regions, exons, introns, untranslated regions, coding sequences and other genomic features used in biological annotation.',50),
('Explain transcription, RNA processing, splicing, alternative isoforms and the biological roles of coding and non-coding RNA.',60),
('Interpret the genetic code and explain translation, reading frames, coding sequences, protein synthesis and the relationship between nucleotide and amino-acid sequences.',70),
('Describe major levels of protein structure, domains, motifs, folding, localisation, modification and degradation while relating molecular structure to biological function.',80),
('Explain major mechanisms of prokaryotic and eukaryotic gene regulation, including transcription factors, regulatory elements, chromatin state and DNA methylation.',90),
('Classify molecular mutations and genetic variants and explain their potential consequences for genes, transcripts, proteins, inheritance and phenotype.',100),
('Explain molecular evolution, sequence conservation, selection, genetic drift, homology, orthology and paralogy as foundations for comparative bioinformatics.',110),
('Relate molecular-biology experiments, sequencing technologies, biological replication, controls and measurement processes to datasets subsequently analysed computationally.',120)
) as v(outcome,sort_order);


insert into public.academic_course_modules
(
  course_id,
  module_key,
  title,
  description,
  learning_purpose,
  prerequisites_note,
  lifecycle_status,
  sort_order
)
values
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,'M01','Molecular Foundations of Life','Establish the cellular, chemical and informational foundations required for rigorous molecular reasoning in bioinformatics.','Build a mechanistic understanding of cells, biomolecules and biological information before working with genomic or molecular data.','No prior molecular biology is assumed beyond general scientific literacy.','draft',10),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,'M02','DNA, Genomes & Chromosomes','Develop detailed understanding of DNA structure, strand complementarity, genome organisation, chromosome architecture and chromatin.','Connect the physical organisation of DNA with the sequence and genomic structures represented in computational datasets.','M01: Molecular Foundations of Life.','draft',20),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,'M03','DNA Replication, Repair & Recombination','Study genome copying, replication fidelity, DNA damage, repair pathways, recombination and mechanisms governing genome stability.','Explain how molecular processes generate, prevent and repair sequence changes that later appear as genomic variation.','M01-M02.','draft',30),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,'M04','Genes, Transcription & RNA Biology','Develop precise understanding of gene structure, transcription, RNA processing, transcript diversity and non-coding RNA biology.','Prepare learners to interpret genes, transcripts, exons, introns, coding regions and isoforms accurately in later genomic and transcriptomic analysis.','M01-M03.','draft',40),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,'M05','Translation & Protein Biology','Connect coding sequences to the genetic code, translation and protein organisation from amino-acid sequence through functional structure.','Establish the molecular basis required for later protein sequence and structural bioinformatics.','M04: Genes, Transcription & RNA Biology.','draft',50),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,'M06','Gene Regulation & Epigenetic Control','Examine transcriptional regulation, regulatory elements, transcription factors, chromatin accessibility and epigenetic mechanisms.','Explain how identical genomes can generate different molecular states and context-dependent patterns of gene expression.','M04-M05.','draft',60),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,'M07','Mutation, Genetic Variation & Molecular Evolution','Connect molecular mutation and inherited variation to phenotype, molecular evolution, sequence conservation and evolutionary relationships.','Prepare learners to reason correctly about sequence differences, functional constraint, homology, orthology and paralogy.','M02-M06.','draft',70),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,'M08','Experimental Molecular Biology & Biological Data Context','Explain how molecular experiments, sequencing technologies, controls and biological sampling generate observations used in bioinformatics.','Bridge molecular biology and computational analysis by tracing data from biological question through experimental measurement to digital dataset.','M01-M07.','draft',80);


insert into public.academic_lessons
(
  module_id,
  slug,
  lesson_number,
  title,
  summary,
  lesson_role,
  rigor_level,
  estimated_minutes,
  prerequisites_note,
  tutor_focus,
  student_focus,
  ai_teaching_note,
  lifecycle_status,
  sort_order
)
select
  m.id,
  l.slug,
  l.lesson_number,
  l.title,
  l.summary,
  l.lesson_role,
  l.rigor_level,
  l.estimated_minutes,
  l.prerequisites_note,
  l.tutor_focus,
  l.student_focus,
  l.ai_teaching_note,
  l.lifecycle_status,
  l.sort_order
from (
  values
('M01','bioinf-ug-101-l01',1,'Molecular Biology for Bioinformatics: Scope & Biological Information','Define molecular biology, bioinformatics and computational biology and trace how biological information becomes analysable data.','core',3,120,'No prior formal molecular biology required.','Establish precise vocabulary and distinguish biological mechanism, experimental observation and computational representation.','Explain how molecular information is represented in DNA, RNA, proteins and biological datasets.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',10),
('M01','bioinf-ug-101-l02',2,'Cells, Organelles & Cellular Organisation','Compare prokaryotic and eukaryotic cellular organisation and connect major organelles with molecular processes.','core',3,125,'Lesson 1.','Relate subcellular localisation to molecular function without overloading students with descriptive cell biology.','Identify cellular compartments and explain why location matters for molecular data interpretation.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',20),
('M01','bioinf-ug-101-l03',3,'Chemical Bonds, Molecular Interactions & Biological Energetics','Develop covalent and non-covalent interactions, polarity, hydrogen bonding, ionic interactions, hydrophobic effects, pH and molecular energetics.','core',4,135,'Lessons 1-2 and basic chemistry.','Link chemical interactions directly to nucleic-acid and protein stability.','Reason from molecular interactions to biological structure and stability.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',30),
('M01','bioinf-ug-101-l04',4,'Nucleotides, Amino Acids, Lipids & Carbohydrates','Study the structures and biological roles of major biomolecular building blocks with special emphasis on nucleotides and amino acids.','core',4,135,'Lesson 3.','Emphasise molecular features that later become sequence alphabets and computational variables.','Recognise major biomolecule classes and relate chemical structure to biological role.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',40),
('M01','bioinf-ug-101-l05',5,'Information Flow in Molecular Biology','Integrate DNA, RNA and protein biology through a modern treatment of biological information flow, regulation and major exceptions to simplified central-dogma models.','core',4,140,'Lessons 1-4.','Prevent oversimplification of the central dogma and distinguish information flow from regulation.','Trace biological information across DNA, RNA and protein while recognising important exceptions.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',50),
('M02','bioinf-ug-101-l06',6,'DNA Structure & the Double Helix','Examine nucleotide chemistry, phosphodiester bonds, antiparallel strands, helical organisation, grooves and structural properties of DNA.','core',4,135,'M01.','Make strand polarity and molecular structure visually explicit.','Explain how nucleotide structure produces the physical organisation of DNA.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',60),
('M02','bioinf-ug-101-l07',7,'Base Pairing, Complementarity & DNA Stability','Analyse Watson-Crick pairing, complementarity, GC content, hydrogen bonding, base stacking, denaturation and factors influencing duplex stability.','core',4,140,'Lesson 6.','Connect sequence composition with molecular stability while avoiding simplistic GC-only explanations.','Derive complementary strands and reason about sequence composition and DNA stability.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',70),
('M02','bioinf-ug-101-l08',8,'Genome Organisation in Prokaryotes','Study bacterial and archaeal genome organisation, coding density, operons, plasmids, mobile elements and genome architecture.','core',4,140,'Lessons 6-7.','Contrast compact microbial genomes with later eukaryotic complexity.','Interpret the principal organisational features of prokaryotic genomes.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',80),
('M02','bioinf-ug-101-l09',9,'Genome Organisation in Eukaryotes','Examine nuclear and organellar genomes, coding and non-coding DNA, repetitive elements, genome size and large-scale eukaryotic architecture.','core',5,145,'Lessons 6-8.','Distinguish biological complexity from genome size and coding percentage.','Describe major organisational features of eukaryotic genomes and their biological significance.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',90),
('M02','bioinf-ug-101-l10',10,'Chromosomes, Chromatin, Centromeres & Telomeres','Explain chromosome structure, nucleosomes, chromatin organisation, centromeres and telomeres and their roles in genome integrity.','core',5,145,'Lessons 6-9.','Connect genome packaging with accessibility, replication and chromosome stability.','Explain how DNA is packaged and how chromosome architecture affects genome function.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',100),
('M03','bioinf-ug-101-l11',11,'Principles of DNA Replication','Explain semiconservative replication, origins, replication directionality and the molecular logic required to copy genomic information accurately.','core',4,140,'M02.','Use strand polarity to derive rather than memorise replication mechanics.','Explain why DNA synthesis proceeds in a defined direction and how replication preserves sequence information.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',110),
('M03','bioinf-ug-101-l12',12,'Replication Enzymes & the Replication Fork','Study helicases, polymerases, primases, topoisomerases, ligases and accessory proteins within the replication-fork machinery.','core',4,145,'Lesson 11.','Teach each enzyme through the biochemical problem it solves.','Relate replication-fork components to their molecular functions.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',120),
('M03','bioinf-ug-101-l13',13,'Leading & Lagging Strand Synthesis','Derive the consequences of antiparallel DNA and polymerase directionality for continuous and discontinuous DNA synthesis.','core',5,150,'Lessons 11-12.','Use diagrams and strand orientation carefully to eliminate common leading/lagging misconceptions.','Explain Okazaki fragments and leading-versus-lagging synthesis mechanistically.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',130),
('M03','bioinf-ug-101-l14',14,'DNA Damage & Repair Mechanisms','Classify major forms of DNA damage and compare mismatch, base-excision, nucleotide-excision and double-strand-break repair.','core',5,150,'Lessons 11-13.','Separate DNA damage from mutation and show how repair failure can convert one into the other.','Identify major damage classes and explain appropriate repair mechanisms.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',140),
('M03','bioinf-ug-101-l15',15,'Recombination, Genome Stability & Molecular Consequences','Explain homologous recombination, crossover, rearrangement and molecular processes that preserve or alter genome structure.','core',5,150,'Lessons 11-14.','Connect recombination to both normal biology and genomic rearrangement.','Explain how recombination contributes to diversity, repair and genome structural change.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',150),
('M04','bioinf-ug-101-l16',16,'What Is a Gene? Gene Structure & Genomic Context','Build a precise modern model of a gene and distinguish promoters, exons, introns, untranslated regions, coding sequence and neighbouring genomic context.','core',5,150,'M02-M03.','Eliminate confusion between gene, transcript, exon, CDS and protein.','Identify and distinguish core gene features used in molecular annotation.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',160),
('M04','bioinf-ug-101-l17',17,'Promoters, Regulatory Regions & Transcription Initiation','Explain promoter architecture, transcription-factor binding, regulatory DNA and the molecular events that initiate transcription.','core',5,150,'Lesson 16.','Connect sequence elements to molecular recruitment without implying that promoters act as simple binary switches.','Explain how regulatory DNA contributes to transcription initiation.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',170),
('M04','bioinf-ug-101-l18',18,'Transcription in Prokaryotes','Study bacterial transcription, RNA polymerase, sigma factors, operons and coupled transcription-translation.','core',5,145,'Lessons 16-17.','Use operons to integrate genome organisation and regulation.','Explain prokaryotic transcription and its relationship with operon structure.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',180),
('M04','bioinf-ug-101-l19',19,'Transcription in Eukaryotes','Examine eukaryotic RNA polymerases, general transcription factors, promoter organisation and transcription initiation and elongation.','core',5,150,'Lessons 16-18.','Highlight differences from prokaryotic transcription without treating either system as a universal template.','Explain the core machinery and regulation of eukaryotic transcription.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',190),
('M04','bioinf-ug-101-l20',20,'RNA Processing, Capping, Polyadenylation & Splicing','Explain maturation of eukaryotic RNA including 5-prime capping, polyadenylation, spliceosomal processing and exon-intron organisation.','core',5,155,'Lesson 19.','Connect molecular processing directly to mature transcript structures encountered in transcriptomic data.','Trace a primary transcript into a mature RNA molecule.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',200),
('M04','bioinf-ug-101-l21',21,'Alternative Splicing, Isoforms & Non-Coding RNA','Analyse how alternative RNA processing generates transcript diversity and introduce major classes and functions of non-coding RNA.','core',5,155,'Lessons 16-20.','Prevent the assumption that one gene produces one transcript or one protein.','Explain isoform diversity and major categories of non-coding RNA.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',210),
('M05','bioinf-ug-101-l22',22,'The Genetic Code & Codons','Interpret codons, degeneracy, start and stop signals and the relationship between nucleotide triplets and amino-acid sequences.','core',5,150,'M04.','Use real sequence examples and distinguish codons from anticodons.','Translate codons accurately and explain degeneracy of the genetic code.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',220),
('M05','bioinf-ug-101-l23',23,'Translation Initiation, Elongation & Termination','Explain ribosomes, transfer RNA, aminoacyl-tRNA synthetases and the mechanistic stages of protein synthesis.','core',5,150,'Lesson 22.','Connect molecular machinery to directional reading of messenger RNA.','Explain the major stages and molecular components of translation.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',230),
('M05','bioinf-ug-101-l24',24,'Reading Frames, ORFs & Coding Sequences','Distinguish reading frames, open reading frames and coding sequences and reason about strand orientation and sequence-to-protein translation.','core',5,160,'Lessons 22-23.','Use strand-aware examples and prevent confusion between ORF and biologically validated CDS.','Determine reading frames and interpret coding sequences accurately.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',240),
('M05','bioinf-ug-101-l25',25,'Protein Primary, Secondary, Tertiary & Quaternary Structure','Develop the hierarchy of protein structural organisation and connect amino-acid sequence with folding and molecular architecture.','core',5,155,'Lessons 22-24.','Build conceptual structure without drifting into computational structural prediction.','Explain major levels of protein structure and how sequence constrains them.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',250),
('M05','bioinf-ug-101-l26',26,'Protein Domains, Motifs & Functional Organisation','Explain domains, motifs, active sites and modular protein organisation as foundations for later functional annotation.','core',5,155,'Lesson 25.','Distinguish structural domain, sequence motif and functional site.','Recognise modular protein organisation and relate it to molecular function.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',260),
('M05','bioinf-ug-101-l27',27,'Protein Folding, Modification, Localisation & Degradation','Study protein folding, chaperones, post-translational modification, trafficking, localisation and regulated protein turnover.','core',5,155,'Lessons 25-26.','Connect protein function with cellular lifecycle rather than sequence alone.','Explain how proteins mature, localise and are removed after translation.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',270),
('M06','bioinf-ug-101-l28',28,'Principles of Gene Regulation','Establish the molecular logic of regulated gene expression, constitutive versus conditional expression and multi-level biological control.','core',5,150,'M04-M05.','Teach regulation as layered and context-dependent rather than a single switch.','Explain why gene expression varies across environments and cell states.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',280),
('M06','bioinf-ug-101-l29',29,'Transcription Factors, Promoters & Enhancers','Analyse sequence-specific transcription factors, promoter-proximal elements, enhancers, silencers and combinatorial control.','core',5,155,'Lesson 28.','Distinguish regulatory element from regulatory protein and local from distal regulation.','Explain how regulatory proteins and DNA elements interact to influence transcription.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',290),
('M06','bioinf-ug-101-l30',30,'Gene Regulation in Prokaryotes','Study operon organisation, repressors, activators and inducible and repressible systems.','core',5,150,'Lessons 18 and 28-29.','Use mechanistic examples while avoiding memorisation of named operons as isolated facts.','Analyse prokaryotic regulatory logic using environmental-response examples.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',300),
('M06','bioinf-ug-101-l31',31,'Eukaryotic Regulatory Architecture','Examine long-range regulation, enhancer-promoter communication, regulatory complexes and cell-type-specific gene-expression programmes.','core',5,160,'Lessons 19 and 28-30.','Connect three-dimensional regulatory architecture with context-dependent expression.','Explain how eukaryotic regulatory systems coordinate complex expression programmes.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',310),
('M06','bioinf-ug-101-l32',32,'Chromatin, DNA Methylation & Epigenetic Regulation','Explain chromatin accessibility, histone modification, DNA methylation and epigenetic control while distinguishing regulation from DNA-sequence change.','core',5,160,'Lessons 10 and 28-31.','Correct deterministic interpretations of epigenetics and emphasise context, reversibility and evidence.','Explain major epigenetic mechanisms and their relationship with gene activity.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',320),
('M07','bioinf-ug-101-l33',33,'Mutations: Origins & Molecular Mechanisms','Define mutation and examine replication errors, spontaneous chemical change, environmental mutagens and mechanisms generating sequence variation.','core',5,150,'M02-M06.','Separate mutation process from observed variant and phenotype.','Explain major molecular sources of mutation.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',330),
('M07','bioinf-ug-101-l34',34,'Substitutions, Insertions, Deletions & Structural Changes','Classify small and large sequence changes and predict possible molecular consequences across coding and regulatory regions.','core',5,160,'Lesson 33.','Distinguish variant class from functional consequence.','Classify molecular variants and reason about their potential effects.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',340),
('M07','bioinf-ug-101-l35',35,'Alleles, Genotypes & Molecular Inheritance','Connect molecular variants with alleles, genotype, segregation, dominance and inheritance while distinguishing molecular and phenotypic descriptions.','core',5,155,'Lessons 33-34.','Prevent conflation of genotype, allele, variant and phenotype.','Interpret simple inheritance using precise molecular terminology.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',350),
('M07','bioinf-ug-101-l36',36,'Selection, Genetic Drift & Molecular Evolution','Explain how mutation, selection and drift alter molecular variation and introduce the evolutionary reasoning underlying comparative sequence analysis.','core',5,160,'Lessons 33-35.','Keep population-level evolutionary reasoning distinct from individual adaptation narratives.','Explain how evolutionary forces shape molecular variation over time.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',360),
('M07','bioinf-ug-101-l37',37,'Homology, Orthology, Paralogy & Sequence Conservation','Distinguish similarity from homology and explain orthology, paralogy, conservation and functional constraint.','core',5,165,'Lesson 36.','Explicitly correct phrases such as percentage homology and separate evidence of similarity from evolutionary inference.','Use homology, orthology, paralogy and conservation terminology correctly.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',370),
('M08','bioinf-ug-101-l38',38,'PCR, qPCR & Molecular Amplification','Explain polymerase chain reaction, primer logic, amplification cycles, quantitative PCR and major experimental limitations.','core',5,155,'M01-M07.','Connect amplification mechanics to sources of experimental bias and measurement uncertainty.','Explain PCR design and interpret amplification conceptually.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',380),
('M08','bioinf-ug-101-l39',39,'Molecular Cloning, Blotting & Experimental Validation','Survey cloning, electrophoresis, hybridisation and blotting approaches and explain how independent experiments validate molecular findings.','core',5,150,'Lesson 38.','Focus on experimental logic rather than procedural laboratory memorisation.','Explain how common laboratory methods test or validate molecular hypotheses.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',390),
('M08','bioinf-ug-101-l40',40,'Principles of DNA & RNA Sequencing','Explain what sequencing measures and compare the biological logic of classical, short-read and long-read sequencing without teaching downstream pipelines.','core',5,165,'Lessons 38-39.','Separate sequencing chemistry and measurement from later alignment, assembly and statistical analysis.','Explain how sequencing converts molecules into digital sequence observations.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',400),
('M08','bioinf-ug-101-l41',41,'Biological Samples, Replicates, Controls & Experimental Variation','Distinguish biological and technical replication, positive and negative controls, sources of variation and batch effects.','core',5,160,'Lessons 38-40.','Build experimental literacy needed to prevent computational analysis from ignoring study design.','Identify appropriate controls and sources of experimental variability.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',410),
('M08','bioinf-ug-101-l42',42,'From Molecular Experiment to Bioinformatics Dataset','Integrate the course through a complete case study tracing a biological question from specimen and molecular experiment to raw data, metadata and computational interpretation.','case_study',5,180,'Lessons 1-41.','Require learners to connect molecular mechanism, experimental design and computational representation in one coherent chain.','Trace a biological question from molecular system through experiment to bioinformatics-ready data.','Draft MAT molecular-biology teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',420)
) as l(
  module_key,
  slug,
  lesson_number,
  title,
  summary,
  lesson_role,
  rigor_level,
  estimated_minutes,
  prerequisites_note,
  tutor_focus,
  student_focus,
  ai_teaching_note,
  lifecycle_status,
  sort_order
)
join public.academic_course_modules m
  on m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
 and m.module_key=l.module_key;


insert into public.academic_course_assessments
(
  course_id,
  module_id,
  slug,
  title,
  assessment_type,
  description,
  marks,
  estimated_minutes,
  lifecycle_status,
  sort_order
)
values
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,null,'molecular-biology-foundations-diagnostic','Molecular Biology Foundations Diagnostic','diagnostic','Diagnostic assessment covering cells, biomolecules, DNA, RNA, proteins, genes and biological information.',null,35,'draft',10),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,null,'problem-set-1-dna-genomes-replication','Problem Set 1: DNA, Genomes & Replication','problem_set','Structured problems covering DNA structure, complementarity, genome organisation, chromosomes, replication, repair and recombination.',60,150,'draft',20),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,null,'problem-set-2-genes-rna-proteins-regulation','Problem Set 2: Genes, RNA, Proteins & Regulation','problem_set','Problems covering gene structure, transcription, RNA processing, translation, protein organisation and gene regulation.',70,180,'draft',30),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,null,'molecular-sequence-interpretation-lab','Molecular Sequence Interpretation Lab','coding_lab','Structured sequence interpretation using complementarity, strand orientation, coding sequences, codons, reading frames, mutations and molecular annotation.',40,150,'draft',40),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,null,'midterm-examination','Midterm Examination','midterm','Integrated examination covering Modules M01-M05.',100,120,'draft',50),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,null,'mutation-gene-regulation-case-study','Mutation & Gene Regulation Case Study','case_study','Applied molecular reasoning integrating mutation, regulatory mechanisms, epigenetics and genotype-to-molecular-phenotype interpretation.',70,180,'draft',60),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,null,'final-examination','Final Examination','final_exam','Comprehensive examination integrating molecular biology knowledge across the full course and its relevance to bioinformatics.',100,180,'draft',70),
('8e120dae-f342-4c74-818f-98ab104bfe69'::uuid,null,'tutor-mastery-oral-viva','Tutor Mastery Oral Viva','oral_viva','Oral defence of molecular-biology concepts, mechanisms, misconceptions, biological interpretation and teaching decisions.',40,45,'draft',80);


do $verify$
declare
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
begin
  select count(*) into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  select count(*) into v_modules
  from public.academic_course_modules
  where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  select count(*) into v_assessments
  from public.academic_course_assessments
  where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  if v_outcomes <> 12 then
    raise exception 'Expected 12 outcomes, found %',v_outcomes;
  end if;

  if v_modules <> 8 then
    raise exception 'Expected 8 modules, found %',v_modules;
  end if;

  if v_lessons <> 42 then
    raise exception 'Expected 42 lessons, found %',v_lessons;
  end if;

  if v_assessments <> 8 then
    raise exception 'Expected 8 assessments, found %',v_assessments;
  end if;

  if exists (
    select 1
    from public.academic_course_modules
    where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and lifecycle_status <> 'draft'
  ) then
    raise exception 'Non-draft module found.';
  end if;

  if exists (
    select 1
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and l.lifecycle_status <> 'draft'
  ) then
    raise exception 'Non-draft lesson found.';
  end if;

  if exists (
    select 1
    from public.academic_course_assessments
    where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and lifecycle_status <> 'draft'
  ) then
    raise exception 'Non-draft assessment found.';
  end if;

  if (
    select count(*)
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and m.module_key='M01'
  ) <> 5 then raise exception 'M01 lesson count invalid'; end if;

  if (
    select count(*)
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and m.module_key='M02'
  ) <> 5 then raise exception 'M02 lesson count invalid'; end if;

  if (
    select count(*)
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and m.module_key='M03'
  ) <> 5 then raise exception 'M03 lesson count invalid'; end if;

  if (
    select count(*)
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and m.module_key='M04'
  ) <> 6 then raise exception 'M04 lesson count invalid'; end if;

  if (
    select count(*)
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and m.module_key='M05'
  ) <> 6 then raise exception 'M05 lesson count invalid'; end if;

  if (
    select count(*)
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and m.module_key='M06'
  ) <> 5 then raise exception 'M06 lesson count invalid'; end if;

  if (
    select count(*)
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and m.module_key='M07'
  ) <> 5 then raise exception 'M07 lesson count invalid'; end if;

  if (
    select count(*)
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and m.module_key='M08'
  ) <> 5 then raise exception 'M08 lesson count invalid'; end if;

end;
$verify$;

commit;
