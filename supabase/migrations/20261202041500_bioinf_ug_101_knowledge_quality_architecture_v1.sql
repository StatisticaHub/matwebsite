begin;

-- ============================================================
-- BIOINF-UG-101
-- Molecular Biology for Bioinformatics
--
-- Canonical Bioinformatics Knowledge Engine foundation
-- + 89-question concept/objective architecture.
--
-- IMPORTANT:
--   * does not auto-approve new knowledge content
--   * subject/domains/topics/concepts remain governed in REVIEW
--   * does not alter existing 178 progressive hints
--   * does not weaken question-quality rules
-- ============================================================


-- ============================================================
-- 0. PRECONDITION GUARD
-- ============================================================

do $guard$
declare
  v_subject_id uuid;
  v_course_status text;
  v_questions integer;
  v_concepts integer;
  v_objectives integer;
  v_hints integer;
begin

  select id
  into v_subject_id
  from public.academic_subjects
  where slug = 'bioinformatics';

  if v_subject_id is null then
    raise exception
      'Bioinformatics subject not found.';
  end if;

  if v_subject_id <>
    '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid
  then
    raise exception
      'Bioinformatics subject ID mismatch.';
  end if;


  select lifecycle_status
  into v_course_status
  from public.academic_courses
  where id =
    '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  if v_course_status <> 'review' then
    raise exception
      'BIOINF-UG-101 expected review status, found %.',
      v_course_status;
  end if;


  select count(distinct aq.question_id)
  into v_questions
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  where a.course_id =
    '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid;

  if v_questions <> 89 then
    raise exception
      'Expected 89 BIOINF questions, found %.',
      v_questions;
  end if;


  select count(*)
  into v_concepts
  from public.academic_question_concepts qc
  where qc.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );

  select count(*)
  into v_objectives
  from public.academic_question_objectives qo
  where qo.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );

  select count(*)
  into v_hints
  from public.academic_question_hints h
  where h.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );

  if v_concepts <> 0 then
    raise exception
      'Expected 0 existing BIOINF concept mappings, found %.',
      v_concepts;
  end if;

  if v_objectives <> 0 then
    raise exception
      'Expected 0 existing BIOINF objective mappings, found %.',
      v_objectives;
  end if;

  if v_hints <> 178 then
    raise exception
      'Expected 178 existing BIOINF hints, found %.',
      v_hints;
  end if;

end;
$guard$;


-- ============================================================
-- 1. BIOINFORMATICS SUBJECT -> REVIEW
-- ============================================================

update public.academic_subjects
set
  lifecycle_status = 'review',
  updated_at = now()
where id =
    '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid
  and lifecycle_status = 'draft';


-- ============================================================
-- 2. CANONICAL BIOINFORMATICS DOMAINS
-- ============================================================

insert into public.academic_domains (
  subject_id,
  slug,
  name,
  description,
  lifecycle_status,
  sort_order
)
values
(
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid,
  'molecular-foundations',
  'Molecular Foundations',
  'Chemical, cellular and molecular foundations required for biological sequence interpretation.',
  'review',
  10
),
(
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid,
  'dna-genomes-chromosomes',
  'DNA, Genomes & Chromosomes',
  'DNA structure, genome organisation, chromosomes and chromatin.',
  'review',
  20
),
(
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid,
  'replication-repair-recombination',
  'DNA Replication, Repair & Recombination',
  'Genome copying, replication fidelity, DNA lesions, repair and homologous recombination.',
  'review',
  30
),
(
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid,
  'genes-rna-transcription',
  'Genes, Transcription & RNA',
  'Gene architecture, transcription, RNA processing, splicing and transcript isoforms.',
  'review',
  40
),
(
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid,
  'translation-protein-biology',
  'Translation & Protein Biology',
  'Genetic code, reading frames, translation, protein structure, domains, localisation and turnover.',
  'review',
  50
),
(
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid,
  'gene-regulation-epigenetics',
  'Gene Regulation & Epigenetics',
  'Promoters, enhancers, transcription-factor logic, operons, chromatin regulation and DNA methylation.',
  'review',
  60
),
(
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid,
  'variation-evolution',
  'Genetic Variation & Molecular Evolution',
  'Alleles, variants, molecular consequences, homology, conservation, selection and drift.',
  'review',
  70
),
(
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid,
  'experimental-sequence-data',
  'Experimental Biology & Sequence Data',
  'Experimental design, PCR, replication, sequencing quality and translation of molecules into bioinformatics-ready data.',
  'review',
  80
)
on conflict (subject_id, slug) do nothing;


-- ============================================================
-- 3. CANONICAL TOPICS
-- ============================================================

with topic_seed(
  domain_slug,
  slug,
  name,
  description,
  sort_order
) as (
  values

  ('molecular-foundations',
   'cellular-molecular-context',
   'Cellular & Molecular Context',
   'Cellular compartments and the localisation of major molecular processes.',
   10),

  ('molecular-foundations',
   'molecular-interactions',
   'Molecular Interactions',
   'Non-covalent interactions, protonation and molecular stability in biological systems.',
   20),

  ('dna-genomes-chromosomes',
   'dna-structure-complementarity',
   'DNA Structure & Complementarity',
   'Base pairing, antiparallel strands, complements, reverse complements and GC composition.',
   10),

  ('dna-genomes-chromosomes',
   'genome-architecture',
   'Genome Architecture',
   'Organisation of bacterial and eukaryotic genomes, chromosomes and genomic elements.',
   20),

  ('dna-genomes-chromosomes',
   'chromatin-chromosomes',
   'Chromatin & Chromosomes',
   'Chromatin accessibility, centromeres, telomeres and chromosome organisation.',
   30),

  ('replication-repair-recombination',
   'dna-replication',
   'DNA Replication',
   'Replication machinery, strand synthesis and leading-lagging strand asymmetry.',
   10),

  ('replication-repair-recombination',
   'dna-damage-repair',
   'DNA Damage & Repair',
   'DNA lesions, repair pathways, replication fidelity and mutation fixation.',
   20),

  ('replication-repair-recombination',
   'homologous-recombination',
   'Homologous Recombination',
   'Homology-directed DNA repair, recombination and exchange of genetic information.',
   30),

  ('genes-rna-transcription',
   'gene-architecture',
   'Gene Architecture',
   'Genes, exons, introns, coding sequence and transcript structure.',
   10),

  ('genes-rna-transcription',
   'transcription-rna-processing',
   'Transcription & RNA Processing',
   'Transcription systems and maturation of primary RNA transcripts.',
   20),

  ('genes-rna-transcription',
   'alternative-splicing',
   'Alternative Splicing & Isoforms',
   'Alternative exon usage, transcript isoforms and interpretation of isoform evidence.',
   30),

  ('translation-protein-biology',
   'genetic-code-translation',
   'Genetic Code & Translation',
   'Codons, coding sequences and translation from nucleic acid sequence to peptide.',
   10),

  ('translation-protein-biology',
   'reading-frames-orfs',
   'Reading Frames, ORFs & CDS',
   'Open reading frames, coding sequences and frame consequences of sequence variation.',
   20),

  ('translation-protein-biology',
   'protein-structure-function',
   'Protein Structure & Function',
   'Amino-acid substitutions, domains, motifs, active sites and structural consequences.',
   30),

  ('translation-protein-biology',
   'protein-lifecycle',
   'Protein Localisation & Turnover',
   'Protein targeting, cellular localisation, stability and turnover.',
   40),

  ('gene-regulation-epigenetics',
   'transcriptional-regulation',
   'Transcriptional Regulation',
   'Promoters, enhancers, transcription factors and regulatory DNA.',
   10),

  ('gene-regulation-epigenetics',
   'operon-regulation',
   'Prokaryotic Gene Regulation',
   'Operon architecture and inducible regulatory logic.',
   20),

  ('gene-regulation-epigenetics',
   'epigenetic-regulation',
   'Epigenetic Regulation',
   'Chromatin accessibility and DNA methylation as regulatory evidence.',
   30),

  ('variation-evolution',
   'genetic-variation',
   'Genetic Variation',
   'Variant classes, alleles, genotypes and molecular consequences.',
   10),

  ('variation-evolution',
   'molecular-phenotype',
   'Molecular Phenotype',
   'Mechanistic paths linking DNA variation to RNA, protein and cellular molecular phenotypes.',
   20),

  ('variation-evolution',
   'homology-conservation',
   'Homology & Conservation',
   'Homology, orthology, paralogy, sequence similarity and evolutionary conservation.',
   30),

  ('variation-evolution',
   'population-evolution',
   'Selection, Drift & Allele Frequency',
   'Natural selection, genetic drift and changes in allele frequencies.',
   40),

  ('experimental-sequence-data',
   'experimental-design',
   'Experimental Design & Replication',
   'Biological and technical replication, controls and pseudoreplication.',
   10),

  ('experimental-sequence-data',
   'pcr-validation',
   'PCR & Molecular Validation',
   'PCR design, controls and experimental strategies for molecular validation.',
   20),

  ('experimental-sequence-data',
   'sequencing-quality',
   'Sequencing Quality',
   'Phred quality scores, sequencing error probabilities and sequence-data confidence.',
   30),

  ('experimental-sequence-data',
   'bioinformatics-ready-data',
   'Bioinformatics-Ready Biological Data',
   'Translation of biological samples, measurements and metadata into analysable computational datasets.',
   40)
)
insert into public.academic_topics (
  domain_id,
  slug,
  name,
  description,
  lifecycle_status,
  sort_order
)
select
  d.id,
  ts.slug,
  ts.name,
  ts.description,
  'review',
  ts.sort_order
from topic_seed ts
join public.academic_domains d
  on d.slug = ts.domain_slug
join public.academic_subjects s
  on s.id = d.subject_id
where s.id =
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid
on conflict (domain_id, slug) do nothing;


-- ============================================================
-- 4. CANONICAL CONCEPTS
-- ============================================================

with concept_seed(
  topic_slug,
  slug,
  name,
  summary,
  difficulty,
  minutes,
  sort_order
) as (
  values

  ('cellular-molecular-context',
   'cellular-compartments',
   'Cellular Compartments',
   'Cellular compartments and localisation of molecular processes.',
   2, 35, 10),

  ('molecular-interactions',
   'hydrogen-bonding',
   'Hydrogen Bonding',
   'Hydrogen bonding and its contribution to biomolecular recognition and stability.',
   2, 30, 10),

  ('molecular-interactions',
   'ph-pka-protonation',
   'pH, pKa & Protonation',
   'Relationship among pH, pKa and protonation state of biological molecules.',
   3, 40, 20),

  ('dna-structure-complementarity',
   'dna-complementarity',
   'DNA Complementarity',
   'Watson-Crick base pairing, strand orientation and complementary DNA sequences.',
   2, 35, 10),

  ('dna-structure-complementarity',
   'reverse-complement',
   'Reverse Complement',
   'Construction and interpretation of reverse-complement DNA sequences.',
   2, 30, 20),

  ('dna-structure-complementarity',
   'gc-content',
   'GC Content',
   'Fraction of guanine and cytosine bases and its biological interpretation.',
   2, 30, 30),

  ('genome-architecture',
   'prokaryotic-eukaryotic-genomes',
   'Prokaryotic & Eukaryotic Genome Architecture',
   'Structural differences between bacterial and eukaryotic genomes.',
   3, 45, 10),

  ('chromatin-chromosomes',
   'chromatin-accessibility',
   'Chromatin Accessibility',
   'Accessibility of genomic DNA and its relationship to genome function.',
   3, 45, 10),

  ('chromatin-chromosomes',
   'centromeres-telomeres',
   'Centromeres & Telomeres',
   'Specialised chromosome structures involved in segregation and chromosome-end protection.',
   3, 40, 20),

  ('dna-replication',
   'dna-replication-machinery',
   'DNA Replication Machinery',
   'Core enzymes and molecular machinery required for DNA replication.',
   3, 50, 10),

  ('dna-replication',
   'leading-lagging-strands',
   'Leading & Lagging Strands',
   'Continuous and discontinuous DNA synthesis imposed by polymerase directionality and antiparallel templates.',
   3, 45, 20),

  ('dna-damage-repair',
   'dna-damage-vs-mutation',
   'DNA Damage vs Mutation',
   'Distinction between transient DNA lesions and heritable sequence changes.',
   3, 40, 10),

  ('dna-damage-repair',
   'dna-repair-pathways',
   'DNA Repair Pathways',
   'Repair strategies matched to different forms of DNA damage.',
   4, 55, 20),

  ('dna-damage-repair',
   'replication-fidelity',
   'Replication Fidelity',
   'Error rates, proofreading and repair mechanisms that maintain genome integrity.',
   4, 50, 30),

  ('homologous-recombination',
   'homologous-recombination',
   'Homologous Recombination',
   'Homology-directed repair and recombination using related DNA templates.',
   4, 55, 10),

  ('gene-architecture',
   'gene-transcript-exon-cds',
   'Gene, Transcript, Exon & CDS',
   'Relationships among genes, transcripts, exons and protein-coding sequence.',
   3, 45, 10),

  ('transcription-rna-processing',
   'transcription-systems',
   'Transcription Systems',
   'Core principles and differences in prokaryotic and eukaryotic transcription.',
   3, 50, 10),

  ('transcription-rna-processing',
   'rna-maturation',
   'RNA Maturation',
   'Processing steps that convert primary transcripts into mature RNA molecules.',
   3, 45, 20),

  ('alternative-splicing',
   'alternative-splicing',
   'Alternative Splicing',
   'Production of distinct transcript isoforms through alternative exon selection.',
   3, 50, 10),

  ('alternative-splicing',
   'transcript-isoforms',
   'Transcript Isoforms',
   'Interpretation of distinct RNA isoforms and evidence supporting their existence.',
   3, 45, 20),

  ('genetic-code-translation',
   'genetic-code',
   'Genetic Code',
   'Mapping of nucleotide codons to amino acids during translation.',
   2, 40, 10),

  ('genetic-code-translation',
   'sequence-translation',
   'Sequence Translation',
   'Translation of coding nucleotide sequence into peptide sequence.',
   3, 45, 20),

  ('reading-frames-orfs',
   'reading-frame',
   'Reading Frame',
   'Partition of a nucleotide sequence into successive codons and consequences of frame disruption.',
   3, 40, 10),

  ('reading-frames-orfs',
   'orf-vs-cds',
   'ORF vs Coding Sequence',
   'Distinction between computational open reading frames and biologically validated coding sequences.',
   3, 45, 20),

  ('reading-frames-orfs',
   'frameshift-variation',
   'Frameshift Variation',
   'Coding insertions and deletions that alter the downstream reading frame.',
   3, 45, 30),

  ('protein-structure-function',
   'amino-acid-substitution',
   'Amino-Acid Substitution',
   'Potential molecular consequences of replacing one amino acid with another.',
   3, 45, 10),

  ('protein-structure-function',
   'protein-domains-motifs',
   'Protein Domains & Motifs',
   'Distinction among domains, sequence motifs and functional sites in proteins.',
   3, 50, 20),

  ('protein-structure-function',
   'motif-evidence',
   'Motif Evidence',
   'Use and limitations of sequence motif matches as evidence for biological function.',
   3, 45, 30),

  ('protein-lifecycle',
   'protein-localisation-turnover',
   'Protein Localisation & Turnover',
   'Cellular localisation, stability, degradation and lifecycle of proteins.',
   3, 45, 10),

  ('transcriptional-regulation',
   'promoters-enhancers',
   'Promoters & Enhancers',
   'Cis-regulatory DNA controlling transcription initiation and transcriptional output.',
   3, 50, 10),

  ('transcriptional-regulation',
   'transcription-factor-binding',
   'Transcription-Factor Binding',
   'Sequence recognition and occupancy by transcription factors.',
   3, 45, 20),

  ('operon-regulation',
   'operon-regulation',
   'Operon Regulation',
   'Coordinated regulation of bacterial genes through operon architecture.',
   3, 45, 10),

  ('epigenetic-regulation',
   'dna-methylation',
   'DNA Methylation',
   'DNA methylation as an epigenetic mark associated with regulatory state.',
   3, 45, 10),

  ('epigenetic-regulation',
   'epigenetic-causality',
   'Epigenetic Evidence & Causality',
   'Distinguishing epigenetic association from evidence of causal regulatory function.',
   4, 50, 20),

  ('genetic-variation',
   'variant-classes',
   'Genetic Variant Classes',
   'Sequence variant classes including substitutions, insertions, deletions and their annotations.',
   3, 45, 10),

  ('genetic-variation',
   'alleles-genotypes',
   'Alleles & Genotypes',
   'Distinction between allelic states and diploid or multi-copy genotype configurations.',
   2, 40, 20),

  ('genetic-variation',
   'variant-pathogenicity',
   'Variant Class vs Pathogenicity',
   'Distinguishing molecular variant type from evidence about disease relevance.',
   4, 45, 30),

  ('molecular-phenotype',
   'variant-to-molecular-phenotype',
   'Variant to Molecular Phenotype',
   'Mechanistic chains connecting sequence variation to regulatory, RNA and protein phenotypes.',
   4, 60, 10),

  ('homology-conservation',
   'sequence-similarity-homology',
   'Sequence Similarity vs Homology',
   'Distinguishing measured sequence similarity from the evolutionary relationship of homology.',
   3, 45, 10),

  ('homology-conservation',
   'orthology-paralogy',
   'Orthology & Paralogy',
   'Homologous relationships arising through speciation or gene duplication.',
   4, 45, 20),

  ('homology-conservation',
   'evolutionary-conservation',
   'Evolutionary Conservation',
   'Retention of sequence or function across evolutionary lineages.',
   3, 45, 30),

  ('population-evolution',
   'selection-genetic-drift',
   'Selection & Genetic Drift',
   'Deterministic and stochastic processes that change allele frequencies.',
   4, 50, 10),

  ('experimental-design',
   'biological-technical-replication',
   'Biological vs Technical Replication',
   'Replication at biological-unit and measurement-process levels.',
   3, 45, 10),

  ('experimental-design',
   'pseudoreplication',
   'Pseudoreplication',
   'Inflated apparent sample size caused by treating dependent technical or subsample measurements as independent biological units.',
   4, 50, 20),

  ('pcr-validation',
   'pcr-controls',
   'PCR & Experimental Controls',
   'Use of PCR and appropriate controls for molecular validation and interpretation.',
   3, 45, 10),

  ('pcr-validation',
   'causal-molecular-validation',
   'Causal Molecular Validation',
   'Experimental strategies for distinguishing mechanistic causal effects from observational molecular associations.',
   4, 60, 20),

  ('sequencing-quality',
   'phred-quality-score',
   'Phred Quality Score',
   'Logarithmic sequencing-quality score relating base-call quality to estimated error probability.',
   3, 40, 10),

  ('bioinformatics-ready-data',
   'molecule-to-sequence-data',
   'Molecule to Sequence Data',
   'Experimental steps and metadata considerations linking biological material to digital sequence observations.',
   3, 50, 10),

  ('bioinformatics-ready-data',
   'bioinformatics-ready-dataset',
   'Bioinformatics-Ready Dataset',
   'Organisation of biological measurements, identifiers, metadata, replication and quality information for computational analysis.',
   3, 55, 20)
)
insert into public.academic_concepts (
  topic_id,
  slug,
  name,
  summary,
  difficulty,
  estimated_learning_minutes,
  lifecycle_status,
  sort_order
)
select
  t.id,
  cs.slug,
  cs.name,
  cs.summary,
  cs.difficulty,
  cs.minutes,
  'review',
  cs.sort_order
from concept_seed cs
join public.academic_topics t
  on t.slug = cs.topic_slug
join public.academic_domains d
  on d.id = t.domain_id
where d.subject_id =
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid
on conflict (topic_id, slug) do nothing;


-- ============================================================
-- 5. LEARNING OBJECTIVES
--
-- One strong canonical objective is sufficient for question
-- alignment; more may be added during later concept authoring.
-- ============================================================

with objective_seed(
  concept_slug,
  objective,
  objective_type
) as (
  values

  ('cellular-compartments',
   'Relate major molecular processes to the cellular compartments in which they occur.',
   'apply'),

  ('hydrogen-bonding',
   'Explain how hydrogen bonding contributes to DNA base pairing and biomolecular stability.',
   'analyse'),

  ('ph-pka-protonation',
   'Determine how pH relative to pKa influences molecular protonation state.',
   'apply'),

  ('dna-complementarity',
   'Construct and interpret antiparallel complementary DNA strands using base-pairing rules.',
   'apply'),

  ('reverse-complement',
   'Generate a reverse complement while preserving correct strand orientation.',
   'apply'),

  ('gc-content',
   'Calculate GC content and interpret its relevance to nucleic-acid sequence properties.',
   'apply'),

  ('prokaryotic-eukaryotic-genomes',
   'Compare major organisational features of prokaryotic and eukaryotic genomes.',
   'analyse'),

  ('chromatin-accessibility',
   'Interpret chromatin accessibility as evidence about potential genomic regulatory activity.',
   'analyse'),

  ('centromeres-telomeres',
   'Explain the distinct structural and functional roles of centromeres and telomeres.',
   'understand'),

  ('dna-replication-machinery',
   'Analyse how failure of a replication component affects DNA synthesis.',
   'analyse'),

  ('leading-lagging-strands',
   'Explain why antiparallel DNA templates produce continuous leading-strand and discontinuous lagging-strand synthesis.',
   'analyse'),

  ('dna-damage-vs-mutation',
   'Distinguish a DNA lesion from a fixed heritable mutation.',
   'analyse'),

  ('dna-repair-pathways',
   'Match major classes of DNA damage to appropriate repair logic.',
   'apply'),

  ('replication-fidelity',
   'Analyse how polymerase accuracy, proofreading and repair determine genome-level replication fidelity.',
   'analyse'),

  ('homologous-recombination',
   'Explain how homologous recombination contributes to DNA repair and genetic variation.',
   'analyse'),

  ('gene-transcript-exon-cds',
   'Distinguish genes, transcripts, exons and coding sequences in molecular annotations.',
   'analyse'),

  ('transcription-systems',
   'Compare core features of prokaryotic and eukaryotic transcription systems.',
   'analyse'),

  ('rna-maturation',
   'Trace a primary transcript through the processing steps required to produce mature RNA.',
   'apply'),

  ('alternative-splicing',
   'Explain how alternative splicing generates distinct RNA products from a single gene.',
   'analyse'),

  ('transcript-isoforms',
   'Evaluate evidence supporting alternative transcript isoforms.',
   'evaluate'),

  ('genetic-code',
   'Apply the genetic code to infer amino-acid sequence from coding information.',
   'apply'),

  ('sequence-translation',
   'Translate an appropriately oriented coding sequence into peptide sequence.',
   'apply'),

  ('reading-frame',
   'Determine reading-frame consequences of coding sequence changes.',
   'apply'),

  ('orf-vs-cds',
   'Distinguish an open reading frame from an experimentally or annotationally supported coding sequence.',
   'analyse'),

  ('frameshift-variation',
   'Classify coding insertions and deletions according to whether they preserve or disrupt the reading frame.',
   'apply'),

  ('amino-acid-substitution',
   'Analyse plausible structural and functional consequences of an amino-acid substitution without overclaiming pathogenicity.',
   'analyse'),

  ('protein-domains-motifs',
   'Distinguish protein domains, motifs and active sites and explain their different evidential meanings.',
   'analyse'),

  ('motif-evidence',
   'Evaluate sequence motif matches without treating motif presence alone as proof of biological function.',
   'evaluate'),

  ('protein-localisation-turnover',
   'Analyse how localisation and turnover influence observed protein abundance and function.',
   'analyse'),

  ('promoters-enhancers',
   'Explain how promoters and enhancers contribute to transcriptional regulation.',
   'analyse'),

  ('transcription-factor-binding',
   'Evaluate transcription-factor occupancy as evidence of regulatory activity.',
   'evaluate'),

  ('operon-regulation',
   'Analyse inducible gene-expression behaviour using operon regulatory logic.',
   'analyse'),

  ('dna-methylation',
   'Interpret DNA methylation as an epigenetic measurement associated with regulatory state.',
   'analyse'),

  ('epigenetic-causality',
   'Distinguish associations involving chromatin or methylation from evidence of causal regulatory effects.',
   'evaluate'),

  ('variant-classes',
   'Classify sequence variants and predict their immediate molecular consequences.',
   'apply'),

  ('alleles-genotypes',
   'Distinguish alleles from genotypes and use each term correctly in molecular interpretation.',
   'apply'),

  ('variant-pathogenicity',
   'Distinguish molecular variant class from evidence supporting pathogenicity.',
   'evaluate'),

  ('variant-to-molecular-phenotype',
   'Construct and evaluate mechanistic chains linking genetic variation to molecular phenotype.',
   'evaluate'),

  ('sequence-similarity-homology',
   'Distinguish sequence similarity from the evolutionary assertion of homology.',
   'analyse'),

  ('orthology-paralogy',
   'Distinguish orthologous and paralogous relationships using evolutionary history.',
   'analyse'),

  ('evolutionary-conservation',
   'Evaluate conservation evidence as support for biological importance without treating it as definitive functional proof.',
   'evaluate'),

  ('selection-genetic-drift',
   'Compare natural selection and genetic drift as mechanisms of allele-frequency change.',
   'analyse'),

  ('biological-technical-replication',
   'Distinguish biological replication from technical replication in experimental design.',
   'analyse'),

  ('pseudoreplication',
   'Identify pseudoreplication by determining the true independent biological unit.',
   'analyse'),

  ('pcr-controls',
   'Evaluate PCR results using appropriate positive, negative and experimental controls.',
   'evaluate'),

  ('causal-molecular-validation',
   'Design molecular experiments capable of testing whether a candidate variant or regulatory feature has a causal effect.',
   'create'),

  ('phred-quality-score',
   'Convert between Phred scores and estimated base-call error probabilities and interpret sequencing confidence.',
   'apply'),

  ('molecule-to-sequence-data',
   'Explain the experimental and computational path from biological material to sequence data.',
   'analyse'),

  ('bioinformatics-ready-dataset',
   'Evaluate whether biological measurements and metadata form a valid bioinformatics-ready dataset.',
   'evaluate')
)
insert into public.academic_learning_objectives (
  concept_id,
  objective,
  objective_type,
  sort_order
)
select
  c.id,
  os.objective,
  os.objective_type,
  10
from objective_seed os
join public.academic_concepts c
  on c.slug = os.concept_slug
join public.academic_topics t
  on t.id = c.topic_id
join public.academic_domains d
  on d.id = t.domain_id
where d.subject_id =
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- 6. EXACT 89-QUESTION PRIMARY CONCEPT MAP
-- ============================================================

create temporary table bioinf_question_map (
  question_slug text primary key,
  concept_slug text not null
) on commit drop;


insert into bioinf_question_map (
  question_slug,
  concept_slug
)
values

-- Diagnostic · 15
('bioinf-ug-101-assessment-diag-q01','cellular-compartments'),
('bioinf-ug-101-assessment-diag-q02','hydrogen-bonding'),
('bioinf-ug-101-assessment-diag-q03','dna-complementarity'),
('bioinf-ug-101-assessment-diag-q04','chromatin-accessibility'),
('bioinf-ug-101-assessment-diag-q05','leading-lagging-strands'),
('bioinf-ug-101-assessment-diag-q06','dna-damage-vs-mutation'),
('bioinf-ug-101-assessment-diag-q07','gene-transcript-exon-cds'),
('bioinf-ug-101-assessment-diag-q08','alternative-splicing'),
('bioinf-ug-101-assessment-diag-q09','frameshift-variation'),
('bioinf-ug-101-assessment-diag-q10','motif-evidence'),
('bioinf-ug-101-assessment-diag-q11','variant-pathogenicity'),
('bioinf-ug-101-assessment-diag-q12','alleles-genotypes'),
('bioinf-ug-101-assessment-diag-q13','sequence-similarity-homology'),
('bioinf-ug-101-assessment-diag-q14','biological-technical-replication'),
('bioinf-ug-101-assessment-diag-q15','phred-quality-score'),

-- Problem Set 1 · 12
('bioinf-ug-101-assessment-ps1-q01','reverse-complement'),
('bioinf-ug-101-assessment-ps1-q02','gc-content'),
('bioinf-ug-101-assessment-ps1-q03','prokaryotic-eukaryotic-genomes'),
('bioinf-ug-101-assessment-ps1-q04','chromatin-accessibility'),
('bioinf-ug-101-assessment-ps1-q05','centromeres-telomeres'),
('bioinf-ug-101-assessment-ps1-q06','dna-replication-machinery'),
('bioinf-ug-101-assessment-ps1-q07','leading-lagging-strands'),
('bioinf-ug-101-assessment-ps1-q08','replication-fidelity'),
('bioinf-ug-101-assessment-ps1-q09','dna-repair-pathways'),
('bioinf-ug-101-assessment-ps1-q10','dna-damage-vs-mutation'),
('bioinf-ug-101-assessment-ps1-q11','homologous-recombination'),
('bioinf-ug-101-assessment-ps1-q12','replication-fidelity'),

-- Problem Set 2 · 14
('bioinf-ug-101-assessment-ps2-q01','gene-transcript-exon-cds'),
('bioinf-ug-101-assessment-ps2-q02','motif-evidence'),
('bioinf-ug-101-assessment-ps2-q03','transcription-systems'),
('bioinf-ug-101-assessment-ps2-q04','rna-maturation'),
('bioinf-ug-101-assessment-ps2-q05','transcript-isoforms'),
('bioinf-ug-101-assessment-ps2-q06','sequence-translation'),
('bioinf-ug-101-assessment-ps2-q07','orf-vs-cds'),
('bioinf-ug-101-assessment-ps2-q08','amino-acid-substitution'),
('bioinf-ug-101-assessment-ps2-q09','protein-domains-motifs'),
('bioinf-ug-101-assessment-ps2-q10','protein-localisation-turnover'),
('bioinf-ug-101-assessment-ps2-q11','operon-regulation'),
('bioinf-ug-101-assessment-ps2-q12','promoters-enhancers'),
('bioinf-ug-101-assessment-ps2-q13','epigenetic-causality'),
('bioinf-ug-101-assessment-ps2-q14','variant-to-molecular-phenotype'),

-- Lab · 8
('bioinf-ug-101-assessment-lab-q01','reverse-complement'),
('bioinf-ug-101-assessment-lab-q02','sequence-translation'),
('bioinf-ug-101-assessment-lab-q03','alternative-splicing'),
('bioinf-ug-101-assessment-lab-q04','reading-frame'),
('bioinf-ug-101-assessment-lab-q05','frameshift-variation'),
('bioinf-ug-101-assessment-lab-q06','motif-evidence'),
('bioinf-ug-101-assessment-lab-q07','phred-quality-score'),
('bioinf-ug-101-assessment-lab-q08','pseudoreplication'),

-- Midterm · 12
('bioinf-ug-101-assessment-midterm-q01','cellular-compartments'),
('bioinf-ug-101-assessment-midterm-q02','ph-pka-protonation'),
('bioinf-ug-101-assessment-midterm-q03','dna-complementarity'),
('bioinf-ug-101-assessment-midterm-q04','leading-lagging-strands'),
('bioinf-ug-101-assessment-midterm-q05','gene-transcript-exon-cds'),
('bioinf-ug-101-assessment-midterm-q06','sequence-translation'),
('bioinf-ug-101-assessment-midterm-q07','prokaryotic-eukaryotic-genomes'),
('bioinf-ug-101-assessment-midterm-q08','replication-fidelity'),
('bioinf-ug-101-assessment-midterm-q09','rna-maturation'),
('bioinf-ug-101-assessment-midterm-q10','orf-vs-cds'),
('bioinf-ug-101-assessment-midterm-q11','protein-domains-motifs'),
('bioinf-ug-101-assessment-midterm-q12','variant-to-molecular-phenotype'),

-- Case Study · 8
('bioinf-ug-101-assessment-case-q01','variant-classes'),
('bioinf-ug-101-assessment-case-q02','epigenetic-causality'),
('bioinf-ug-101-assessment-case-q03','amino-acid-substitution'),
('bioinf-ug-101-assessment-case-q04','alleles-genotypes'),
('bioinf-ug-101-assessment-case-q05','orthology-paralogy'),
('bioinf-ug-101-assessment-case-q06','selection-genetic-drift'),
('bioinf-ug-101-assessment-case-q07','causal-molecular-validation'),
('bioinf-ug-101-assessment-case-q08','variant-to-molecular-phenotype'),

-- Final · 12
('bioinf-ug-101-assessment-final-q01','hydrogen-bonding'),
('bioinf-ug-101-assessment-final-q02','dna-complementarity'),
('bioinf-ug-101-assessment-final-q03','dna-repair-pathways'),
('bioinf-ug-101-assessment-final-q04','alternative-splicing'),
('bioinf-ug-101-assessment-final-q05','reading-frame'),
('bioinf-ug-101-assessment-final-q06','epigenetic-causality'),
('bioinf-ug-101-assessment-final-q07','variant-classes'),
('bioinf-ug-101-assessment-final-q08','evolutionary-conservation'),
('bioinf-ug-101-assessment-final-q09','pcr-controls'),
('bioinf-ug-101-assessment-final-q10','molecule-to-sequence-data'),
('bioinf-ug-101-assessment-final-q11','variant-to-molecular-phenotype'),
('bioinf-ug-101-assessment-final-q12','bioinformatics-ready-dataset'),

-- Viva · 8
('bioinf-ug-101-assessment-viva-q01','dna-complementarity'),
('bioinf-ug-101-assessment-viva-q02','leading-lagging-strands'),
('bioinf-ug-101-assessment-viva-q03','sequence-translation'),
('bioinf-ug-101-assessment-viva-q04','epigenetic-causality'),
('bioinf-ug-101-assessment-viva-q05','biological-technical-replication'),
('bioinf-ug-101-assessment-viva-q06','sequence-similarity-homology'),
('bioinf-ug-101-assessment-viva-q07','orf-vs-cds'),
('bioinf-ug-101-assessment-viva-q08','bioinformatics-ready-dataset');


-- ============================================================
-- 7. MAP VALIDATION
-- ============================================================

do $map_guard$
declare
  v_map_count integer;
  v_missing_questions integer;
  v_wrong_course integer;
  v_missing_concepts integer;
begin

  select count(*)
  into v_map_count
  from bioinf_question_map;

  if v_map_count <> 89 then
    raise exception
      'Expected 89 mappings, found %.',
      v_map_count;
  end if;


  select count(*)
  into v_missing_questions
  from bioinf_question_map m
  left join public.academic_questions q
    on q.slug = m.question_slug
  where q.id is null;

  if v_missing_questions <> 0 then
    raise exception
      'Question map references % missing questions.',
      v_missing_questions;
  end if;


  select count(*)
  into v_wrong_course
  from bioinf_question_map m
  join public.academic_questions q
    on q.slug = m.question_slug
  where not exists (
    select 1
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
      and aq.question_id = q.id
  );

  if v_wrong_course <> 0 then
    raise exception
      'Question map contains % questions outside BIOINF-UG-101.',
      v_wrong_course;
  end if;


  select count(*)
  into v_missing_concepts
  from bioinf_question_map m
  where not exists (
    select 1
    from public.academic_concepts c
    join public.academic_topics t
      on t.id = c.topic_id
    join public.academic_domains d
      on d.id = t.domain_id
    where d.subject_id =
      '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid
      and c.slug = m.concept_slug
  );

  if v_missing_concepts <> 0 then
    raise exception
      'Question map references % missing Bioinformatics concepts.',
      v_missing_concepts;
  end if;

end;
$map_guard$;


-- ============================================================
-- 8. QUESTION -> PRIMARY CONCEPT
-- ============================================================

insert into public.academic_question_concepts (
  question_id,
  concept_id,
  is_primary,
  sort_order
)
select
  q.id,
  c.id,
  true,
  10
from bioinf_question_map m
join public.academic_questions q
  on q.slug = m.question_slug
join public.academic_concepts c
  on c.slug = m.concept_slug
join public.academic_topics t
  on t.id = c.topic_id
join public.academic_domains d
  on d.id = t.domain_id
where d.subject_id =
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid
on conflict (question_id, concept_id) do nothing;


-- ============================================================
-- 9. QUESTION -> LEARNING OBJECTIVE
-- ============================================================

insert into public.academic_question_objectives (
  question_id,
  learning_objective_id
)
select
  q.id,
  objective.id
from bioinf_question_map m
join public.academic_questions q
  on q.slug = m.question_slug
join public.academic_concepts c
  on c.slug = m.concept_slug
join public.academic_topics t
  on t.id = c.topic_id
join public.academic_domains d
  on d.id = t.domain_id
cross join lateral (
  select alo.id
  from public.academic_learning_objectives alo
  where alo.concept_id = c.id
  order by
    case
      when alo.objective_type = q.cognitive_level
      then 0
      else 1
    end,
    alo.sort_order,
    alo.objective
  limit 1
) objective
where d.subject_id =
  '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid
on conflict (
  question_id,
  learning_objective_id
) do nothing;


-- ============================================================
-- 10. STRUCTURAL VERIFICATION
-- ============================================================

do $structure_verify$
declare
  v_domains integer;
  v_topics integer;
  v_concepts integer;
  v_objectives integer;
  v_question_concepts integer;
  v_primary integer;
  v_question_objectives integer;
  v_hints integer;
begin

  select count(*)
  into v_domains
  from public.academic_domains
  where subject_id =
    '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid;

  if v_domains <> 8 then
    raise exception
      'Expected 8 Bioinformatics domains, found %.',
      v_domains;
  end if;


  select count(*)
  into v_topics
  from public.academic_topics t
  join public.academic_domains d
    on d.id = t.domain_id
  where d.subject_id =
    '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid;

  if v_topics <> 26 then
    raise exception
      'Expected 26 Bioinformatics topics, found %.',
      v_topics;
  end if;


  select count(*)
  into v_concepts
  from public.academic_concepts c
  join public.academic_topics t
    on t.id = c.topic_id
  join public.academic_domains d
    on d.id = t.domain_id
  where d.subject_id =
    '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid;

  if v_concepts <> 49 then
    raise exception
      'Expected 49 Bioinformatics concepts, found %.',
      v_concepts;
  end if;


  select count(*)
  into v_objectives
  from public.academic_learning_objectives alo
  join public.academic_concepts c
    on c.id = alo.concept_id
  join public.academic_topics t
    on t.id = c.topic_id
  join public.academic_domains d
    on d.id = t.domain_id
  where d.subject_id =
    '75551f03-149a-455c-bccb-20daeb5dc1a7'::uuid;

  if v_objectives <> 49 then
    raise exception
      'Expected 49 initial Bioinformatics learning objectives, found %.',
      v_objectives;
  end if;


  select count(*)
  into v_question_concepts
  from public.academic_question_concepts qc
  where qc.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );

  if v_question_concepts <> 89 then
    raise exception
      'Expected exactly 89 BIOINF concept mappings, found %.',
      v_question_concepts;
  end if;


  select count(*)
  into v_primary
  from public.academic_question_concepts qc
  where qc.is_primary = true
    and qc.question_id in (
      select aq.question_id
      from public.academic_course_assessments a
      join public.academic_course_assessment_questions aq
        on aq.assessment_id = a.id
      where a.course_id =
        '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    );

  if v_primary <> 89 then
    raise exception
      'Expected 89 primary concepts, found %.',
      v_primary;
  end if;


  select count(*)
  into v_question_objectives
  from public.academic_question_objectives qo
  where qo.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );

  if v_question_objectives <> 89 then
    raise exception
      'Expected exactly 89 BIOINF objective mappings, found %.',
      v_question_objectives;
  end if;


  select count(*)
  into v_hints
  from public.academic_question_hints h
  where h.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  );

  if v_hints <> 178 then
    raise exception
      'Expected existing 178 hints to remain unchanged; found %.',
      v_hints;
  end if;

end;
$structure_verify$;


-- ============================================================
-- 11. CANONICAL QUESTION QUALITY VERIFICATION
-- ============================================================

do $quality_verify$
declare
  v_question record;
  v_report jsonb;
  v_ready integer := 0;
  v_blocked integer := 0;
begin

  for v_question in
    select distinct
      q.id,
      q.slug
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    join public.academic_questions q
      on q.id = aq.question_id
    where a.course_id =
      '8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    order by q.slug
  loop

    v_report :=
      public.mat_academic_question_quality_report(
        v_question.id
      );

    if coalesce(
      (v_report ->> 'ready')::boolean,
      false
    ) then
      v_ready := v_ready + 1;

    else
      v_blocked := v_blocked + 1;

      raise exception
        'BIOINF quality gate blocked for %: %',
        v_question.slug,
        v_report -> 'errors';
    end if;

  end loop;


  if v_ready <> 89
     or v_blocked <> 0
  then
    raise exception
      'BIOINF quality verification failed: ready %, blocked %.',
      v_ready,
      v_blocked;
  end if;

end;
$quality_verify$;


commit;
