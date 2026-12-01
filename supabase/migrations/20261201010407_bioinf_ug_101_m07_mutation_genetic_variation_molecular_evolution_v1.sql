-- BIOINF-UG-101 M07 · Mutation, Genetic Variation & Molecular Evolution
-- 5 lessons · 125 scholarly sections · 50 teaching-intelligence records · 30 SVG visuals · all draft

begin;

create temporary table _m07_expected(lesson_number int primary key,title text) on commit drop;
insert into _m07_expected values
(33,'Mutations: Origins & Molecular Mechanisms'),
(34,'Substitutions, Insertions, Deletions & Structural Changes'),
(35,'Alleles, Genotypes & Molecular Inheritance'),
(36,'Selection, Genetic Drift & Molecular Evolution'),
(37,'Homology, Orthology, Paralogy & Sequence Conservation');

create temporary table _m07_lessons on commit drop as
select l.id,l.lesson_number,l.title,l.lifecycle_status
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
join _m07_expected e on e.lesson_number=l.lesson_number and e.title=l.title
where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and c.code='BIOINF-UG-101' and m.module_key='M07';

do $preflight$
declare v_lessons int; v_bad int; v_sections int; v_ti int;
begin
  select count(*) into v_lessons from _m07_lessons;
  if v_lessons<>5 then raise exception 'M07 architecture mismatch: expected 5 exact lessons, found %',v_lessons; end if;
  select count(*) into v_bad from _m07_lessons where lifecycle_status<>'draft';
  if v_bad<>0 then raise exception 'M07 preflight failed: % target lessons are not draft',v_bad; end if;
  select count(*) into v_sections from public.academic_lesson_sections where lesson_id in (select id from _m07_lessons);
  select count(*) into v_ti from public.academic_teaching_intelligence where lesson_id in (select id from _m07_lessons);
  if v_sections<>0 or v_ti<>0 then raise exception 'M07 target not empty: sections=%, teaching_intelligence=%',v_sections,v_ti; end if;
end;
$preflight$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Mutation begins as a molecular process',
$m07_l33_s1$
A **mutation** is a heritable change in nucleotide sequence. DNA damage is a chemical or structural lesion, while a **variant** is an observed sequence difference relative to a chosen reference.

![Damage → mutation → observed variant](/academic/bioinf-ug-101/m07/damage-mutation-variant.svg)

This distinction matters because bioinformatics usually observes a sequence state, not the biochemical event that created it.

A damaged base may be repaired, copied incorrectly, or lost with the cell; only some lesions become fixed mutations.
$m07_l33_s1$,
10,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_l33_s2$
The learner should already understand DNA replication, proofreading, repair and recombination.

Diagnostic: **Does every damaged base become a mutation?** No. Repair can restore the original sequence before replication.

Require the learner to explain the path from lesion to a fixed sequence change.
$m07_l33_s2$,
20,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'damage-mutation','theory','Damage, mutation and variant are different categories',
$m07_l33_s3$
Damage describes altered chemistry or DNA structure; mutation describes a sequence change fixed in a lineage; variant describes an observed difference among sequences.

A variant can be inherited from an ancestor and therefore need not represent a recent mutation in the sampled individual.

Do not infer the original damage mechanism from variant class alone.
$m07_l33_s3$,
30,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'replication-errors','theory','Replication errors',
$m07_l33_s4$
Polymerases occasionally insert an incorrect nucleotide or slip on repetitive sequence. Most errors are corrected before becoming permanent.

![Replication fidelity](/academic/bioinf-ug-101/m07/replication-error-proofreading.svg)

Replication fidelity reflects nucleotide selection, proofreading and post-replicative mismatch repair acting in series.

The residual error after these safeguards contributes to the mutation rate.
$m07_l33_s4$,
40,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'proofreading','theory','Polymerase proofreading',
$m07_l33_s5$
Many replicative DNA polymerases possess 3′→5′ exonuclease activity that removes a mismatched nucleotide from the growing strand.

Proofreading acts immediately during synthesis and lowers the probability that a misincorporation persists.

It does not eliminate every error, so downstream repair remains important.
$m07_l33_s5$,
50,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mismatch-repair','theory','Mismatch repair',
$m07_l33_s6$
Mismatch-repair systems detect mispaired bases and small insertion/deletion loops that escape proofreading.

Repair defects can increase both overall mutation burden and characteristic mutation classes.

Mutation spectra therefore provide information about the fidelity pathway that failed.
$m07_l33_s6$,
60,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'spontaneous-chemistry','theory','Spontaneous DNA chemistry',
$m07_l33_s7$
DNA is chemically reactive even without an environmental mutagen. Hydrolysis, deamination and oxidation continually create lesions.

![Spontaneous DNA chemistry](/academic/bioinf-ug-101/m07/spontaneous-dna-chemistry.svg)

Repair pathways must therefore operate as routine genome maintenance rather than only as a response to unusual exposures.

The absence of an external mutagen does not imply zero mutational pressure.
$m07_l33_s7$,
70,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'depurination','theory','Depurination and abasic sites',
$m07_l33_s8$
Hydrolysis can cleave the bond between a purine base and the sugar, creating an abasic site.

An abasic site lacks normal templating information and can block or misdirect replication.

If repaired before copying, no mutation need remain.
$m07_l33_s8$,
80,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'deamination','theory','Deamination',
$m07_l33_s9$
Cytosine deamination produces uracil, while 5-methylcytosine deamination produces thymine.

Because thymine is a normal DNA base, 5-methylcytosine deamination can be especially mutagenic at CpG sites.

Sequence context can therefore influence baseline mutability.
$m07_l33_s9$,
90,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'oxidation','theory','Oxidative damage',
$m07_l33_s10$
Reactive oxygen species can modify bases and the sugar-phosphate backbone.

Some oxidised bases have altered pairing preferences and can generate characteristic substitutions during replication.

Oxidative stress changes lesion burden, but observed variants still reflect repair and cell-survival processes.
$m07_l33_s10$,
100,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'uv','theory','Ultraviolet radiation',
$m07_l33_s11$
Ultraviolet radiation promotes covalent photoproducts between adjacent pyrimidines, distorting the DNA helix.

![Major mutagen classes](/academic/bioinf-ug-101/m07/mutagen-classes.svg)

Nucleotide-excision repair can remove these lesions; unrepaired lesions can stall or misdirect polymerases.

Exposure-to-mutation inference is strongest when sequence-context patterns and biological evidence agree.
$m07_l33_s11$,
110,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ionising','theory','Ionising radiation',
$m07_l33_s12$
Ionising radiation can generate base damage, single-strand breaks and double-strand breaks through direct and indirect chemical effects.

Double-strand-break repair can restore DNA or create rearrangements when ends are misjoined.

Mutation mechanism can therefore extend from base substitutions to structural variation.
$m07_l33_s12$,
120,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'chemical-mutagens','theory','Chemical mutagens',
$m07_l33_s13$
Alkylating agents, base analogues and intercalators alter base chemistry or DNA geometry.

Different chemical agents produce different lesion types and therefore different mutation biases.

A mutagen class is a mechanistic hypothesis, not a label recoverable from one isolated variant.
$m07_l33_s13$,
130,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mobile-elements','theory','Mobile genetic elements',
$m07_l33_s14$
Transposable elements can insert into genes or regulatory regions, alter splicing, change chromatin and mediate rearrangement.

Mutation is therefore not restricted to single-base chemistry.

Mobile-element insertions can require specialised detection because they are larger than typical short variants.
$m07_l33_s14$,
140,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'germline-somatic','theory','Germline and somatic mutation',
$m07_l33_s15$
Germline mutations can be transmitted to offspring. Somatic mutations arise in non-germline cell lineages and can create cellular mosaicism.

Timing matters: an early embryonic mutation can be present in many tissues, while a late event may remain confined to one lineage.

The same sequence change has different inheritance implications depending on origin.
$m07_l33_s15$,
150,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'rate','derivation','Mutation rate',
$m07_l33_s16$
A mutation rate must specify a denominator such as per base per generation, per genome per division or per unit time.

![Mutation rate across scales](/academic/bioinf-ug-101/m07/mutation-rate-scale.svg)

If a genome has $G$ bases and a simplified independent per-base mutation probability $\mu$, a scale approximation is $$E(M)\approx G\mu.$$

This is an expectation, not a fixed count for every genome.
$m07_l33_s16$,
160,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'heterogeneity','theory','Mutation rates vary across the genome',
$m07_l33_s17$
Local sequence context, methylation, replication timing, chromatin state and repair efficiency can alter mutability.

A single genome-wide average is useful for scale but hides important heterogeneity.

Do not model every base as having identical mutation probability when mechanism matters.
$m07_l33_s17$,
170,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'spectrum','theory','Mutation spectrum',
$m07_l33_s18$
Mutation **rate** asks how often mutation occurs; mutation **spectrum** asks which classes occur and in what relative proportions.

Two systems can have similar total rates but different substitution or indel distributions.

Spectrum can therefore reveal mechanism even when overall burden is similar.
$m07_l33_s18$,
180,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'signatures','application','Mutational signatures',
$m07_l33_s19$
Large collections of substitutions can be summarised by mutation type and neighbouring sequence context.

![Mutational signatures](/academic/bioinf-ug-101/m07/mutational-signature.svg)

Characteristic patterns can support hypotheses about UV exposure, defective repair or other processes.

Signatures are statistical evidence rather than direct observation of the original lesion.
$m07_l33_s19$,
190,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: lesion versus mutation',
$m07_l33_s20$
A cytosine is deaminated to uracil. If base-excision repair restores cytosine before replication, damage occurred but no mutation remains.

If replication copies altered information and the changed base pair becomes fixed, the event has generated a mutation.

This example separates chemistry from heritable sequence state.
$m07_l33_s20$,
200,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: expected count',
$m07_l33_s21$
Suppose $G=3\times10^9$ bases and $\mu=10^{-8}$ per base per generation. Then $$E(M)=3\times10^9\times10^{-8}=30.$$

The calculation communicates scale and depends on the stated denominator.

It does not imply every individual receives exactly 30 new mutations.
$m07_l33_s21$,
210,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','How mutation appears in sequence data',
$m07_l33_s22$
Variant callers and sequence comparison identify changed sequence states relative to a reference.

Mechanistic inference may require family data, exposure history, repair phenotype, sequence context or mutation-signature analysis.

Observed variant ≠ observed mutational mechanism.
$m07_l33_s22$,
220,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common mutation misconceptions',
$m07_l33_s23$
Frequent errors include saying all DNA damage is mutation, all mutations are harmful, or mutations occur because an organism needs them.

Another error is assuming one uniform mutation rate across every genomic position.

Evolutionary explanations should never make mutation teleological.
$m07_l33_s23$,
230,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m07_l33_s24$
Classify five scenarios as damage, mutation or observed variant; compare proofreading with mismatch repair; identify one spontaneous and one environmental mutational source.

Then distinguish mutation rate from mutation spectrum and explain why CpG context can alter mutability.

Answers should state the evidence layer explicitly.
$m07_l33_s24$,
240,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Mutation-mechanism mastery',
$m07_l33_s25$
Mastery requires a correct path from lesion or replication error through repair outcome to fixed mutation and observed variant.

The learner should quantify a simple mutation-rate problem and interpret a mutational spectrum without overclaiming mechanism.

Teleological mutation language is a mastery failure.
$m07_l33_s25$,
250,'draft' from _m07_lessons where lesson_number=33;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Classify the sequence change before its effect',
$m07_l34_s1$
Variant interpretation starts with what changed relative to a specified reference, then considers transcript-level consequence, cellular effect and phenotype.

![Variant class ≠ functional effect](/academic/bioinf-ug-101/m07/variant-effect-layers.svg)

Keeping these levels separate prevents a molecular label such as “missense” from being mistaken for a clinical conclusion.

Classification and consequence are related but not interchangeable.
$m07_l34_s1$,
10,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_l34_s2$
A nucleotide substitution in a coding exon is not automatically a missense change.

Strand, transcript, codon position and genetic code determine its coding consequence.

Ask the learner to identify missing context before assigning a consequence.
$m07_l34_s2$,
20,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'snv','theory','Single-nucleotide substitutions',
$m07_l34_s3$
A single-nucleotide variant replaces one base with another relative to the selected reference sequence.

![Single-nucleotide substitution](/academic/bioinf-ug-101/m07/substitution-classes.svg)

The same genomic substitution can have different consequences in different transcripts.

Reference choice defines both coordinate and reference/alternate allele wording.
$m07_l34_s3$,
30,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'transition','theory','Transitions and transversions',
$m07_l34_s4$
Transitions exchange purines with purines or pyrimidines with pyrimidines: A↔G and C↔T. Transversions exchange a purine with a pyrimidine.

Different mutational mechanisms produce different transition/transversion biases.

This classification is mechanistic/descriptive, not functional.
$m07_l34_s4$,
40,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'synonymous','theory','Synonymous substitutions',
$m07_l34_s5$
A synonymous coding substitution changes the codon without changing the encoded amino acid.

![Coding consequences](/academic/bioinf-ug-101/m07/coding-consequences.svg)

Possible effects can still involve splicing, RNA structure, codon usage or regulatory motifs.

“Synonymous” means same amino acid, not guaranteed biological neutrality.
$m07_l34_s5$,
50,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'missense','theory','Missense substitutions',
$m07_l34_s6$
A missense substitution changes the encoded amino acid.

Impact depends on residue chemistry, structural position, domain context and evolutionary conservation.

Missense describes molecular consequence, not pathogenicity.
$m07_l34_s6$,
60,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'nonsense','theory','Stop-gain variants',
$m07_l34_s7$
A stop-gain variant introduces a premature termination codon.

Possible outcomes include truncated protein or nonsense-mediated RNA decay depending on transcript architecture.

The position of the stop relative to exon junctions and alternative transcripts matters.
$m07_l34_s7$,
70,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'start-stop','theory','Start-loss and stop-loss variants',
$m07_l34_s8$
Start-loss variants disrupt a recognised initiation codon; stop-loss variants remove a termination signal and can extend translation.

Alternative start or stop sites can modify the final effect.

Do not infer complete loss of protein from label alone.
$m07_l34_s8$,
80,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'splice','theory','Splice-region variants',
$m07_l34_s9$
Variants at splice sites or splicing regulatory elements can alter exon recognition and isoform abundance.

RNA evidence is especially valuable for demonstrating actual splice consequences.

Genomic location near a splice junction is predictive evidence, not direct proof.
$m07_l34_s9$,
90,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'regulatory','theory','Regulatory variants',
$m07_l34_s10$
Variants in promoters, enhancers or silencers can alter transcription-factor binding, chromatin state or regulatory output.

Functional interpretation requires the relevant cell type and regulatory context.

Nearest-gene assignment alone is weak evidence.
$m07_l34_s10$,
100,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'indels','theory','Insertions and deletions',
$m07_l34_s11$
An insertion adds sequence and a deletion removes sequence relative to the reference.

Repetitive regions can permit multiple equivalent textual representations before normalisation.

Variant representation conventions are part of reproducible analysis.
$m07_l34_s11$,
110,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'frame','derivation','In-frame versus frameshift indels',
$m07_l34_s12$
For a coding indel of length $L$, the original reading frame is preserved when $$L\bmod 3=0.$$

![Indels and reading frame](/academic/bioinf-ug-101/m07/indel-frame.svg)

Lengths not divisible by three shift the downstream reading frame and often create premature stops.

Transcript choice determines whether the indel actually lies in a coding region.
$m07_l34_s12$,
120,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'repeat','theory','Repeat expansions and contractions',
$m07_l34_s13$
Short tandem repeats can expand or contract through replication and repair processes.

Repeat length can itself be the biologically meaningful variable.

Large expansions may not be adequately represented by simple short-variant records.
$m07_l34_s13$,
130,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sv','theory','Structural variants',
$m07_l34_s14$
Structural variants include deletions, duplications, inversions, translocations and complex rearrangements.

![Structural variant classes](/academic/bioinf-ug-101/m07/structural-variant-types.svg)

Their consequences arise through copy number, gene disruption, fusion formation or altered regulatory topology.

Structural class alone does not specify functional outcome.
$m07_l34_s14$,
140,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cnv','theory','Copy-number variation',
$m07_l34_s15$
Copy-number variants alter the number of copies of a genomic region.

Dosage changes can affect gene expression, while breakpoints can disrupt genes or regulatory elements.

Copy-number effect depends on what sequence is gained or lost.
$m07_l34_s15$,
150,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'inversion','theory','Inversions',
$m07_l34_s16$
An inversion reverses the orientation of a genomic segment.

Copy number can remain unchanged while gene structure, meiosis or regulatory contacts are altered.

“Balanced” refers to copy number, not guaranteed functional neutrality.
$m07_l34_s16$,
160,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'translocation','theory','Translocations and breakpoints',
$m07_l34_s17$
A translocation joins sequence from different genomic locations or chromosomes.

Breakpoints can disrupt genes, create fusion genes or reposition enhancers.

Breakpoint-level interpretation is often more informative than broad class alone.
$m07_l34_s17$,
170,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'coordinates','application','Coordinates require a reference assembly',
$m07_l34_s18$
A genomic coordinate has meaning only relative to a specified reference assembly and chromosome sequence.

Changing assembly can change coordinates and even the most convenient reference/alternate representation.

Reference provenance must accompany variant records.
$m07_l34_s18$,
180,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'normalisation','application','Variant normalisation',
$m07_l34_s19$
Equivalent indels in repetitive sequence can be written at different positions.

![Variant normalisation](/academic/bioinf-ug-101/m07/variant-normalisation.svg)

Trimming shared sequence and left-normalising provides a reproducible representation.

Normalisation changes representation, not biology.
$m07_l34_s19$,
190,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: four-base deletion',
$m07_l34_s20$
A four-nucleotide deletion in a coding sequence gives $4\bmod3=1$, so the downstream reading frame changes.

The resulting protein consequence still depends on transcript and whether a premature stop triggers RNA surveillance.

The variant class does not by itself establish phenotype.
$m07_l34_s20$,
200,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: copy-neutral rearrangement',
$m07_l34_s21$
A balanced inversion preserves total DNA amount but breaks a gene or separates an enhancer from its target promoter.

This demonstrates why copy-neutral does not mean functionally neutral.

Structural topology is itself biologically meaningful.
$m07_l34_s21$,
210,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'annotation','application','Transcript-dependent annotation',
$m07_l34_s22$
One genomic variant can be intronic in one transcript and exonic in another, or synonymous in one CDS and missense in another.

Variant annotation should report the transcript model used.

A single consequence label can hide biologically important isoform complexity.
$m07_l34_s22$,
220,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common variant-classification misconceptions',
$m07_l34_s23$
Common errors include equating missense with pathogenic, synonymous with harmless, every indel with frameshift, and every structural variant with copy-number change.

Another error is treating annotation as independent of transcript.

Correct interpretation moves through evidence layers.
$m07_l34_s23$,
230,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m07_l34_s24$
Classify transitions/transversions, synonymous/missense/stop-gain changes, in-frame/frameshift indels and several structural variants.

For each example, state the transcript or reference information required.

Then explain why molecular class does not prove phenotype.
$m07_l34_s24$,
240,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Variant-classification mastery',
$m07_l34_s25$
Mastery requires accurate sequence-level classification, transcript-aware annotation, correct frame reasoning and structural-variant terminology.

The learner should also normalise the language of evidence: sequence description first, molecular consequence second, phenotype only when supported.

Overclaiming clinical effect from class alone is a mastery failure.
$m07_l34_s25$,
250,'draft' from _m07_lessons where lesson_number=34;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Alleles and genotypes connect variation to inheritance',
$m07_l35_s1$
A **locus** is a genomic position or region, an **allele** is a sequence state at that locus, and a **genotype** records the allele combination in an individual or sample.

![Locus, allele and genotype](/academic/bioinf-ug-101/m07/allele-locus-genotype.svg)

These terms describe different biological objects and should not be used interchangeably.

Phenotype is a further layer that depends on genotype, biological context and environment.
$m07_l35_s1$,
10,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_l35_s2$
An allele is not a phenotype and a genotype is not a single variant.

Ask the learner to distinguish locus, allele copy, genotype and observed trait for one example.

Vocabulary precision is essential before family reasoning.
$m07_l35_s2$,
20,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'alleles','theory','Alleles are alternative sequence states',
$m07_l35_s3$
A population can contain many alleles at a locus even though one diploid individual usually carries at most two autosomal copies.

An allele can differ by one nucleotide, an indel, repeat length or a larger structural configuration.

Allele is a relational sequence concept, not a synonym for mutation.
$m07_l35_s3$,
30,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'genotype','theory','Genotype notation',
$m07_l35_s4$
For alleles $A$ and $a$, diploid genotypes can be written $AA$, $Aa$ and $aa$.

These symbols do not intrinsically encode normality, disease or dominance.

The biological meaning comes from the molecular allele definitions.
$m07_l35_s4$,
40,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'zygosity','theory','Homozygous, heterozygous and hemizygous states',
$m07_l35_s5$
Homozygous means the same allele is present on both homologues; heterozygous means different alleles are present. Hemizygous means only one relevant copy is present.

Copy-number changes and sex-chromosome biology can alter expected allele copy number.

Do not force every locus into a simple diploid two-copy model.
$m07_l35_s5$,
50,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'segregation','theory','Meiotic segregation',
$m07_l35_s6$
Homologous chromosomes segregate during meiosis, so a heterozygous parent contributes one allele copy to a gamete.

![Allele segregation](/academic/bioinf-ug-101/m07/segregation.svg)

Under a simple Mendelian model, an $Aa$ parent transmits $A$ or $a$ with probability approximately $1/2$.

Segregation probabilities assume no distortion or other complicating biology.
$m07_l35_s6$,
60,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cross','derivation','Simple genotype probabilities',
$m07_l35_s7$
For $Aa\times Aa$, multiplying independent gamete probabilities yields genotype probabilities $1/4$ $AA$, $1/2$ $Aa$ and $1/4$ $aa$.

These are inheritance probabilities, not population genotype frequencies.

Do not confuse a Punnett-style cross with Hardy–Weinberg expectations.
$m07_l35_s7$,
70,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'dominance','theory','Dominance describes heterozygote phenotype',
$m07_l35_s8$
Dominant and recessive describe the relationship between alleles with respect to a specified phenotype.

![Dominance is a phenotype relationship](/academic/bioinf-ug-101/m07/dominance-molecular-effect.svg)

They do not mean that one DNA sequence is molecularly “stronger”.

The same allele relationship can differ across phenotypes.
$m07_l35_s8$,
80,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mechanisms','theory','Molecular mechanisms of dominance',
$m07_l35_s9$
Dominance can arise through dosage sufficiency, pathway thresholds, gain of function, dominant-negative action or other mechanisms.

A molecular model explains why the heterozygote resembles one homozygote or shows an intermediate phenotype.

Phenotypic terminology should be connected back to molecular mechanism.
$m07_l35_s9$,
90,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'penetrance','theory','Penetrance',
$m07_l35_s10$
Penetrance is the probability that individuals with a genotype display a defined phenotype under specified conditions.

Incomplete penetrance means genotype does not map deterministically to phenotype.

Age, environment, genetic background and measurement definition can all matter.
$m07_l35_s10$,
100,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'expressivity','theory','Variable expressivity',
$m07_l35_s11$
Expressivity describes the degree or form of phenotype among individuals who express it.

Penetrance asks whether; expressivity asks how strongly or in what form.

These concepts should not be collapsed into one measure.
$m07_l35_s11$,
110,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'phase','theory','Phase and haplotypes',
$m07_l35_s12$
Phase specifies which alleles occur together on the same chromosome copy. A haplotype is a set of alleles co-occurring on one chromosome segment.

![Phase and haplotypes](/academic/bioinf-ug-101/m07/phase-haplotype.svg)

Phase becomes essential when multiple heterozygous variants occur in the same gene or region.

Unphased genotypes can leave important molecular ambiguity.
$m07_l35_s12$,
120,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cis-trans','application','Cis and trans configurations',
$m07_l35_s13$
Two variants in **cis** occur on the same chromosome copy; in **trans** they occur on opposite homologues.

For recessive loss-of-function mechanisms, trans configuration can affect both gene copies while cis may leave one intact.

Phase is therefore a biological property, not only a file-format detail.
$m07_l35_s13$,
130,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'compound','theory','Compound heterozygosity',
$m07_l35_s14$
Compound heterozygosity means two different alleles of the same gene are present on opposite homologues.

If both reduce function, the molecular state can resemble a homozygous loss-of-function condition.

Functional consequence still depends on each allele and phase confidence.
$m07_l35_s14$,
140,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'xlinked','theory','X-linked inheritance',
$m07_l35_s15$
For X-linked loci, transmission and genotype depend on sex-chromosome complement.

Many X-linked loci are hemizygous in XY individuals, changing how one allele contributes to phenotype.

X-inactivation and mosaic expression can complicate simple models.
$m07_l35_s15$,
150,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mitochondrial','theory','Mitochondrial inheritance',
$m07_l35_s16$
Human mitochondrial DNA is usually maternally inherited and present in many copies per cell.

Heteroplasmy means different mitochondrial alleles can coexist within a cell or tissue.

Phenotype can depend on allele fraction and tissue distribution rather than a diploid genotype.
$m07_l35_s16$,
160,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'de-novo','theory','De novo variants',
$m07_l35_s17$
A de novo variant is observed in an offspring but not detected in sampled parental genomes.

It may arise in a parental germ cell, early embryo or later mosaic lineage.

De novo is an inheritance description, not a molecular mutation type.
$m07_l35_s17$,
170,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'patterns','application','Inheritance pattern and mechanism are separate',
$m07_l35_s18$
Autosomal dominant, autosomal recessive, X-linked and mitochondrial patterns describe transmission structure.

![Selected inheritance patterns](/academic/bioinf-ug-101/m07/inheritance-modes.svg)

The underlying molecular mechanism still depends on the specific variant and gene function.

Do not infer molecular effect from pedigree pattern alone.
$m07_l35_s18$,
180,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'frequency','theory','Allele frequency',
$m07_l35_s19$
In $N$ diploid individuals there are up to $2N$ autosomal allele copies. If allele $A$ occurs $n_A$ times, the sample frequency is $$\hat p=\frac{n_A}{2N}.$$

Allele frequency is a population/sample property, not an individual genotype.

Missing genotypes and copy-number differences can alter denominators.
$m07_l35_s19$,
190,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'hwe','derivation','Hardy–Weinberg expectations',
$m07_l35_s20$
Under random mating and other simplifying assumptions, allele frequencies $p$ and $q=1-p$ imply genotype frequencies $$p^2,\;2pq,\;q^2.$$

![Alleles to genotype frequencies](/academic/bioinf-ug-101/m07/hardy-weinberg.svg)

These are population expectations useful for reasoning about genotype distributions.

They are not Mendelian transmission probabilities for one family.
$m07_l35_s20$,
200,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: recessive cross',
$m07_l35_s21$
For two heterozygous parents, the standard genotype probabilities are $1/4$, $1/2$, $1/4$ for $AA$, $Aa$, $aa$.

Whether $aa$ produces a phenotype depends on molecular mechanism and penetrance.

Genotype probability and phenotype probability are not automatically equal.
$m07_l35_s21$,
210,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: why phase matters',
$m07_l35_s22$
An individual carries two predicted loss-of-function variants in one gene. In trans, each chromosome may carry one affected copy; in cis, the other chromosome may remain intact.

Read-backed phasing, family data or long reads can provide evidence.

Do not assume trans configuration without support.
$m07_l35_s22$,
220,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','Inheritance evidence in sequence analysis',
$m07_l35_s23$
Family sequencing can evaluate segregation, phase and de novo status. Population data can contextualise allele frequency.

Read-backed phasing and long-read sequencing can improve haplotype resolution.

Technical uncertainty should remain visible in interpretation.
$m07_l35_s23$,
230,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common inheritance misconceptions',
$m07_l35_s24$
Errors include calling an allele intrinsically dominant, confusing a variant with a genotype, treating Hardy–Weinberg as a family cross and ignoring phase.

Another error is assuming de novo means germline-only.

Precise terminology prevents downstream interpretation errors.
$m07_l35_s24$,
240,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Molecular-inheritance mastery',
$m07_l35_s25$
Mastery requires correct use of locus, allele, genotype, zygosity, haplotype, phase, dominance, penetrance and inheritance terminology.

The learner should calculate simple segregation and allele-frequency quantities and explain how molecular configuration changes interpretation.

Genotype must not be collapsed into phenotype.
$m07_l35_s25$,
250,'draft' from _m07_lessons where lesson_number=35;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Evolution is population change across generations',
$m07_l36_s1$
Evolutionary processes act on populations of heritable variants, not on an individual organism’s need to adapt.

![Forces shaping molecular variation](/academic/bioinf-ug-101/m07/evolutionary-forces.svg)

Mutation introduces new variants; selection, drift, migration and recombination change their frequencies and combinations.

A common allele is not automatically an adaptive allele.
$m07_l36_s1$,
10,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_l36_s2$
If an allele becomes common, it need not have been beneficial.

Ask the learner to propose selection, drift, migration and demographic explanations for the same observed frequency increase.

Population-level alternatives must be considered before adaptation claims.
$m07_l36_s2$,
20,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'population','theory','Population-level reasoning',
$m07_l36_s3$
Individuals can develop or acclimatise, but population-genetic evolution refers to changes in inherited variation across generations.

The relevant state variable is often allele or haplotype frequency.

Avoid statements such as “the individual evolved to survive”.
$m07_l36_s3$,
30,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mutation-input','theory','Mutation supplies new sequence variants',
$m07_l36_s4$
Mutation is the ultimate source of new allelic states.

Selection and drift act on variants that exist; they do not generate a needed mutation on demand.

This separation is essential to avoid teleological evolutionary reasoning.
$m07_l36_s4$,
40,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'fitness','theory','Relative fitness',
$m07_l36_s5$
Fitness is a relative measure of reproductive contribution under a specified environment.

It is not equivalent to strength, health or intrinsic quality.

The same genotype can have different fitness in different environments.
$m07_l36_s5$,
50,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'selection','theory','Natural selection',
$m07_l36_s6$
If heritable variants differ systematically in reproductive success, allele frequencies can change predictably on average.

![Selection and relative fitness](/academic/bioinf-ug-101/m07/selection-coefficient.svg)

Selection is statistical: finite populations still show random variation around expected changes.

Direction and magnitude depend on environment and genetic context.
$m07_l36_s6$,
60,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'selection-model','derivation','A simple selection model',
$m07_l36_s7$
In a simple haploid model, let allele $A$ have relative fitness $1+s$ and frequency $p$, while allele $a$ has fitness 1. Then $$p^{\prime}=\frac{p(1+s)}{1+sp}.$$

The model shows how relative fitness translates into expected allele-frequency change.

Real diploid systems can include dominance, frequency dependence and multiple loci.
$m07_l36_s7$,
70,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'purifying','theory','Purifying selection',
$m07_l36_s8$
Purifying selection reduces the frequency of variants that impair function.

Strong purifying selection can produce long-term conservation of coding, regulatory or structural sequence.

Conservation is evidence of constraint, not proof of a particular function.
$m07_l36_s8$,
80,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'positive','theory','Positive selection',
$m07_l36_s9$
Positive selection can increase the frequency of variants that improve reproductive success in a particular environment.

Linked variants can also rise with a selected allele through hitchhiking.

A frequency increase alone does not demonstrate positive selection.
$m07_l36_s9$,
90,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'balancing','theory','Balancing selection',
$m07_l36_s10$
Balancing selection maintains multiple alleles for extended periods through mechanisms such as heterozygote advantage or frequency-dependent selection.

Long-term polymorphism can therefore be an adaptive outcome rather than incomplete fixation.

Evidence requires an explicit evolutionary model.
$m07_l36_s10$,
100,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'drift','theory','Genetic drift',
$m07_l36_s11$
Genetic drift is random allele-frequency change caused by finite sampling of gametes and individuals.

![Genetic drift](/academic/bioinf-ug-101/m07/genetic-drift.svg)

Drift occurs even when alleles have identical fitness.

Its stochastic nature means replicate populations can diverge by chance.
$m07_l36_s11$,
110,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ne','theory','Effective population size',
$m07_l36_s12$
Effective population size $N_e$ controls the strength of drift and can differ substantially from census size.

Unequal reproductive success, sex ratio, structure and demographic history all affect $N_e$.

Evolutionary rates should not be interpreted from head count alone.
$m07_l36_s12$,
120,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'fixation','derivation','Neutral fixation probability',
$m07_l36_s13$
For a new neutral allele present as one copy in a diploid population, a standard approximation is $$P_{fix}\approx\frac{1}{2N_e}.$$

Most new neutral mutations are therefore lost, even though neutral substitutions accumulate over long periods.

Fixation probability and time to fixation are different quantities.
$m07_l36_s13$,
130,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bottleneck','theory','Bottlenecks and founder effects',
$m07_l36_s14$
A sharp population reduction or colonisation by a small subset can alter allele frequencies through sampling.

![Bottleneck and founder effects](/academic/bioinf-ug-101/m07/bottleneck-founder.svg)

These demographic changes can reduce diversity and increase drift.

Large frequency changes after a bottleneck do not require adaptive benefit.
$m07_l36_s14$,
140,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'gene-flow','theory','Gene flow',
$m07_l36_s15$
Migration between populations introduces alleles and changes differentiation.

Gene flow can oppose local divergence or spread adaptive and neutral variants across populations.

Population history should be considered before local-adaptation claims.
$m07_l36_s15$,
150,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'recombination','theory','Recombination',
$m07_l36_s16$
Recombination reshuffles alleles among haplotypes and changes linkage among loci.

It can separate beneficial variants from deleterious backgrounds and alter the genomic footprint of selection.

Recombination is not the same process as point mutation.
$m07_l36_s16$,
160,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'neutral','theory','Neutral molecular evolution',
$m07_l36_s17$
The neutral theory emphasises that many molecular changes are neutral or nearly neutral with respect to fitness.

This provides an essential alternative to adaptation-only explanations of sequence divergence.

Neutral does not mean biologically unobservable; it means little or no fitness effect under the model.
$m07_l36_s17$,
170,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'clock','theory','Molecular clock concept',
$m07_l36_s18$
If substitutions accumulate at an approximately stable rate in a lineage, sequence divergence can inform elapsed evolutionary time after calibration.

![Molecular clock concept](/academic/bioinf-ug-101/m07/molecular-clock.svg)

Rate variation among genes and lineages limits a strict clock.

Calibration and model choice are integral to time inference.
$m07_l36_s18$,
180,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'dnds','application','Nonsynonymous and synonymous change',
$m07_l36_s19$
Comparing nonsynonymous $d_N$ with synonymous $d_S$ can inform coding-sequence constraint.

![dN/dS and coding constraint](/academic/bioinf-ug-101/m07/dn-ds.svg)

Values below one are often consistent with purifying selection; values above one can indicate positive selection under appropriate models.

Site, branch, saturation and recombination effects can complicate interpretation.
$m07_l36_s19$,
190,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'model-caveats','application','Evolutionary statistics are model-based',
$m07_l36_s20$
Statistics such as $d_N/d_S$ or divergence-time estimates depend on assumptions about substitution processes, alignment, recombination and lineage history.

A single summary value can hide strong heterogeneity among sites and branches.

Treat the statistic as evidence under a model, not a direct observation.
$m07_l36_s20$,
200,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: selection update',
$m07_l36_s21$
With $p=0.20$ and $s=0.10$, the simple haploid model gives $$p^{\prime}=\frac{0.2(1.1)}{1+0.1(0.2)}\approx0.216.$$

Selection raises the expected frequency in this model.

A real finite population would also experience drift.
$m07_l36_s21$,
210,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: drift without adaptation',
$m07_l36_s22$
Two isolated small populations begin at the same neutral allele frequency. One later fixes the allele and the other loses it.

Different outcomes arise from random sampling.

No difference in adaptive value is required.
$m07_l36_s22$,
220,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common molecular-evolution misconceptions',
$m07_l36_s23$
Errors include saying individuals evolve, mutations arise because they are needed, every common allele is adaptive, and drift affects only harmful alleles.

Another error is interpreting all conservation as protein coding.

Mechanistic and population levels must remain distinct.
$m07_l36_s23$,
230,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m07_l36_s24$
Distinguish selection from drift in several scenarios; explain bottleneck and gene-flow effects; interpret simple $d_N/d_S$ patterns cautiously.

Then identify which process creates new alleles and which reshuffles existing alleles.

Answers should distinguish deterministic expectation from stochastic outcome.
$m07_l36_s24$,
240,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Molecular-evolution mastery',
$m07_l36_s25$
Mastery requires population-level reasoning, correct distinction of mutation, selection, drift, gene flow and recombination, and interpretation of simple quantitative models.

The learner should explain conservation and $d_N/d_S$ as evidence rather than absolute proof.

Teleological adaptation narratives are not acceptable.
$m07_l36_s25$,
250,'draft' from _m07_lessons where lesson_number=36;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Similarity is measured; homology is inferred',
$m07_l37_s1$
Sequence similarity is an observable quantity; homology is an evolutionary relationship of shared ancestry.

![Similarity is measured; homology is inferred](/academic/bioinf-ug-101/m07/similarity-homology.svg)

Homology should therefore not be expressed as a percentage.

Use “70% sequence identity” for a measured value and “homologous” for the ancestry inference.
$m07_l37_s1$,
10,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m07_l37_s2$
Two proteins with substantial sequence identity are not automatically orthologs.

Orthology depends on whether their divergence traces to a speciation event rather than a duplication.

Ask the learner to state what evolutionary event must be known.
$m07_l37_s2$,
20,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'homology','theory','Homology',
$m07_l37_s3$
Two sequences are homologous if they descend from a common ancestral sequence.

Homology is therefore a relational evolutionary claim.

Evidence can be strong or weak, but the relationship itself is not 40%, 70% or 95% homologous.
$m07_l37_s3$,
30,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'identity','theory','Sequence identity and similarity',
$m07_l37_s4$
Identity is the proportion of aligned positions containing the same residue or base. Protein similarity can additionally count conservative substitutions under a scoring model.

Both depend on which region is compared and how alignment is defined.

Do not report identity without denominator and alignment context when precision matters.
$m07_l37_s4$,
40,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orthology','theory','Orthologs',
$m07_l37_s5$
Orthologous genes diverged through speciation.

Orthology often supports functional conservation because the genes descended from the same ancestral gene across species.

Function can still diverge, so orthology is not proof of identical function.
$m07_l37_s5$,
50,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'paralogy','theory','Paralogs',
$m07_l37_s6$
Paralogous genes arose through duplication within an ancestral lineage.

![Orthology and paralogy](/academic/bioinf-ug-101/m07/orthology-paralogy.svg)

Duplicated copies can retain, partition or acquire functions.

A close sequence match can therefore be a paralog rather than the desired ortholog.
$m07_l37_s6$,
60,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'tree-species','theory','Gene trees and species trees',
$m07_l37_s7$
A species tree describes species relationships; a gene tree describes the history of a gene family.

![Gene trees and species histories](/academic/bioinf-ug-101/m07/gene-tree-species-tree.svg)

Duplication, loss and horizontal transfer can make gene and species trees differ.

Gene-family interpretation requires reconciliation of these histories.
$m07_l37_s7$,
70,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'duplication-timing','theory','Timing of duplication matters',
$m07_l37_s8$
If duplication occurs before a speciation event, descendant species can inherit multiple paralogous lineages.

Genes across species can therefore be paralogs when they trace to the ancestral duplication rather than the later speciation.

Relationship labels depend on the branch event connecting the genes.
$m07_l37_s8$,
80,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'gene-loss','theory','Gene loss',
$m07_l37_s9$
A lineage can lose one member of a duplicated family.

The observed gene set may then look simpler than the true ancestral history.

Absence in current genomes does not imply the copy never existed.
$m07_l37_s9$,
90,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'one-one','theory','One-to-one orthology',
$m07_l37_s10$
One-to-one orthology occurs when an ancestral gene maps to one retained descendant gene in each lineage without lineage-specific duplication complicating the relationship.

This is the simplest orthology pattern and often useful for comparative analysis.

It should still be inferred from evolutionary context rather than only best sequence match.
$m07_l37_s10$,
100,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'many-many','theory','One-to-many and many-to-many orthology',
$m07_l37_s11$
Duplications after speciation can create multiple orthologous descendants.

![Orthology can be complex](/academic/bioinf-ug-101/m07/orthology-complexity.svg)

Choosing a single best hit can discard genuine gene-family complexity.

Orthology databases often report relationship multiplicity explicitly.
$m07_l37_s11$,
110,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'horizontal','extension','Horizontal transfer',
$m07_l37_s12$
Horizontal gene transfer creates homologous relationships that do not follow a simple vertical species tree.

Transferred genes can appear unexpectedly similar across distantly related taxa.

Evolutionary context must therefore consider more than speciation and duplication.
$m07_l37_s12$,
120,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'conservation','theory','Sequence conservation',
$m07_l37_s13$
A conserved site or region changes less than expected across homologous sequences.

![Sequence conservation](/academic/bioinf-ug-101/m07/sequence-conservation.svg)

Conservation can indicate functional, structural or regulatory constraint.

The biological role of the constraint still requires interpretation.
$m07_l37_s13$,
130,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'constraint','theory','Functional constraint',
$m07_l37_s14$
If many sequence changes reduce fitness, purifying selection removes them and the region evolves slowly.

This process can conserve coding sequence, RNA structure or regulatory elements.

Conservation is not synonymous with protein coding.
$m07_l37_s14$,
140,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'domain','theory','Different regions evolve at different rates',
$m07_l37_s15$
Catalytic or structural protein domains can be highly conserved while linkers, surface loops or disordered regions diverge rapidly.

![Different regions evolve at different rates](/academic/bioinf-ug-101/m07/domain-conservation.svg)

Comparative interpretation should therefore be regional rather than based only on whole-protein average identity.

Domain architecture can remain conserved despite substantial sequence divergence elsewhere.
$m07_l37_s15$,
150,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motif','theory','Conserved motifs',
$m07_l37_s16$
Short conserved motifs can mark catalytic residues, binding sites or other constrained features.

Short patterns can also arise by chance, especially in large sequence databases.

Motif evidence is strongest when embedded in a homologous domain and supported by context.
$m07_l37_s16$,
160,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'convergence','theory','Convergent similarity',
$m07_l37_s17$
Unrelated proteins can independently evolve similar structural or functional features.

Similarity therefore supports homology but is not logically equivalent to homology.

Broad sequence, structural and phylogenetic context help distinguish convergence from shared ancestry.
$m07_l37_s17$,
170,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'synteny','application','Synteny as supporting evidence',
$m07_l37_s18$
Conserved genomic neighbourhood can support orthology inference when multiple paralogs have similar sequence.

Neighbouring genes provide an additional evolutionary signal.

Rearrangements can disrupt synteny, so absence of conserved neighbourhood is not decisive.
$m07_l37_s18$,
180,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'function-transfer','application','Function transfer across homologs',
$m07_l37_s19$
Functional annotation from a homolog should consider orthology/paralogy, domain architecture and conservation of key residues.

A distant paralog may have a different function despite high local similarity.

Function transfer is an inference whose confidence should be stated.
$m07_l37_s19$,
190,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'pseudogene','theory','Pseudogenes and relaxed constraint',
$m07_l37_s20$
A duplicated or ancestral copy can lose function and accumulate sequence changes under relaxed selection.

High similarity to a functional gene does not guarantee a functional product.

Gene annotation should integrate evidence of intact coding potential and expression where relevant.
$m07_l37_s20$,
200,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: ortholog or paralog?',
$m07_l37_s21$
Gene A in species 1 and gene B in species 2 descend from the same ancestral gene split by speciation with no intervening duplication. They are orthologs.

If an ancestral duplication created X and Y before speciation, X and Y define paralogous lineages even across species.

The event connecting lineages determines the label.
$m07_l37_s21$,
210,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: percentage homology',
$m07_l37_s22$
Two proteins are 82% identical across 300 aligned residues.

The correct measured statement is “82% sequence identity across the aligned region.” If shared ancestry is supported, they can additionally be called homologous.

Do not say “82% homologous”.
$m07_l37_s22$,
220,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','Evolutionary relationships in bioinformatics',
$m07_l37_s23$
Comparative annotation and gene-family analysis depend on distinguishing candidate sequence matches from evolutionary relationships.

Sequence search can nominate homologs; gene trees, synteny and duplication/loss context refine orthology/paralogy inference.

A best hit is a computational result, not automatically an ortholog.
$m07_l37_s23$,
230,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common homology misconceptions',
$m07_l37_s24$
Frequent errors include percentage homology, equating best hit with ortholog, assuming orthologs always have identical function and ignoring duplication or loss.

Another error is treating every conserved region as protein coding.

Correct terminology reflects the evolutionary event being inferred.
$m07_l37_s24$,
240,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Homology and conservation mastery',
$m07_l37_s25$
Mastery requires correct use of identity, similarity, homology, orthology and paralogy; reconstruction of simple duplication/speciation histories; and interpretation of conservation as evidence of constraint.

The learner should transfer function cautiously and explain why gene trees can differ from species trees.

Percentage-homology language is a mastery failure.
$m07_l37_s25$,
250,'draft' from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M07 · L33 · Mechanism-first progression',
$m07_l33_ti1$
Teach the biological process first, then the sequence-level representation, then the evidence an analyst would observe. Keep process, observation and inference separate.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M07 · L33 · Four-view explanation',
$m07_l33_ti2$
Explain the same concept through molecular mechanism, sequence representation, inheritance/evolutionary interpretation and bioinformatics evidence.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M07 · L33 · High-risk misconception check',
$m07_l33_ti3$
Surface the highest-risk category errors early and require the learner to correct vocabulary before solving harder examples.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M07 · L33 · Novel diagnostic scenario',
$m07_l33_ti4$
Present an unseen sequence, family or evolutionary scenario and ask the learner to classify what is directly observed before inferring mechanism.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M07 · L33 · Evidence-layer intervention',
$m07_l33_ti5$
When the learner overclaims, ask: what is observed, what is inferred, and what alternative explanation remains?

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M07 · L33 · Socratic reasoning chain',
$m07_l33_ti6$
Move from sequence state to molecular consequence to inheritance/evolutionary process to strength of evidence through chained questions.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M07 · L33 · Example ladder',
$m07_l33_ti7$
Progress from a canonical event to context dependence and then to a multi-variant or multi-lineage case with competing interpretations.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M07 · L33 · Mastery criterion',
$m07_l33_ti8$
Require accurate terminology, a correct mechanistic chain, one quantitative calculation where appropriate and explicit separation of classification from causality.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M07 · L33 · Tutor calibration',
$m07_l33_ti9$
Do not reward labels without reasoning. Penalise teleological mutation/evolution language, percentage-homology language and phenotype claims from variant class alone.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M07 · L33 · AI teaching guardrail',
$m07_l33_ti10$
The AI tutor should preserve uncertainty, avoid clinical/pathogenicity claims from molecular class alone and distinguish educational examples from real diagnostic interpretation.

Lesson-specific focus: damage versus mutation versus variant; replication fidelity; spontaneous chemistry; mutagens; germline/somatic origin; rates, spectra and signatures.
$m07_l33_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100 from _m07_lessons where lesson_number=33;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M07 · L34 · Mechanism-first progression',
$m07_l34_ti1$
Teach the biological process first, then the sequence-level representation, then the evidence an analyst would observe. Keep process, observation and inference separate.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M07 · L34 · Four-view explanation',
$m07_l34_ti2$
Explain the same concept through molecular mechanism, sequence representation, inheritance/evolutionary interpretation and bioinformatics evidence.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M07 · L34 · High-risk misconception check',
$m07_l34_ti3$
Surface the highest-risk category errors early and require the learner to correct vocabulary before solving harder examples.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M07 · L34 · Novel diagnostic scenario',
$m07_l34_ti4$
Present an unseen sequence, family or evolutionary scenario and ask the learner to classify what is directly observed before inferring mechanism.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M07 · L34 · Evidence-layer intervention',
$m07_l34_ti5$
When the learner overclaims, ask: what is observed, what is inferred, and what alternative explanation remains?

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M07 · L34 · Socratic reasoning chain',
$m07_l34_ti6$
Move from sequence state to molecular consequence to inheritance/evolutionary process to strength of evidence through chained questions.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M07 · L34 · Example ladder',
$m07_l34_ti7$
Progress from a canonical event to context dependence and then to a multi-variant or multi-lineage case with competing interpretations.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M07 · L34 · Mastery criterion',
$m07_l34_ti8$
Require accurate terminology, a correct mechanistic chain, one quantitative calculation where appropriate and explicit separation of classification from causality.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M07 · L34 · Tutor calibration',
$m07_l34_ti9$
Do not reward labels without reasoning. Penalise teleological mutation/evolution language, percentage-homology language and phenotype claims from variant class alone.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M07 · L34 · AI teaching guardrail',
$m07_l34_ti10$
The AI tutor should preserve uncertainty, avoid clinical/pathogenicity claims from molecular class alone and distinguish educational examples from real diagnostic interpretation.

Lesson-specific focus: substitution classes; coding/splice consequences; indels and reading frames; structural variation; transcript dependence; reference coordinates and normalisation.
$m07_l34_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100 from _m07_lessons where lesson_number=34;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M07 · L35 · Mechanism-first progression',
$m07_l35_ti1$
Teach the biological process first, then the sequence-level representation, then the evidence an analyst would observe. Keep process, observation and inference separate.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M07 · L35 · Four-view explanation',
$m07_l35_ti2$
Explain the same concept through molecular mechanism, sequence representation, inheritance/evolutionary interpretation and bioinformatics evidence.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M07 · L35 · High-risk misconception check',
$m07_l35_ti3$
Surface the highest-risk category errors early and require the learner to correct vocabulary before solving harder examples.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M07 · L35 · Novel diagnostic scenario',
$m07_l35_ti4$
Present an unseen sequence, family or evolutionary scenario and ask the learner to classify what is directly observed before inferring mechanism.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M07 · L35 · Evidence-layer intervention',
$m07_l35_ti5$
When the learner overclaims, ask: what is observed, what is inferred, and what alternative explanation remains?

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M07 · L35 · Socratic reasoning chain',
$m07_l35_ti6$
Move from sequence state to molecular consequence to inheritance/evolutionary process to strength of evidence through chained questions.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M07 · L35 · Example ladder',
$m07_l35_ti7$
Progress from a canonical event to context dependence and then to a multi-variant or multi-lineage case with competing interpretations.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M07 · L35 · Mastery criterion',
$m07_l35_ti8$
Require accurate terminology, a correct mechanistic chain, one quantitative calculation where appropriate and explicit separation of classification from causality.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M07 · L35 · Tutor calibration',
$m07_l35_ti9$
Do not reward labels without reasoning. Penalise teleological mutation/evolution language, percentage-homology language and phenotype claims from variant class alone.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M07 · L35 · AI teaching guardrail',
$m07_l35_ti10$
The AI tutor should preserve uncertainty, avoid clinical/pathogenicity claims from molecular class alone and distinguish educational examples from real diagnostic interpretation.

Lesson-specific focus: allele, genotype and haplotype terminology; segregation; dominance; penetrance; phase; compound heterozygosity; de novo and organelle inheritance; allele/genotype frequencies.
$m07_l35_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100 from _m07_lessons where lesson_number=35;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M07 · L36 · Mechanism-first progression',
$m07_l36_ti1$
Teach the biological process first, then the sequence-level representation, then the evidence an analyst would observe. Keep process, observation and inference separate.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M07 · L36 · Four-view explanation',
$m07_l36_ti2$
Explain the same concept through molecular mechanism, sequence representation, inheritance/evolutionary interpretation and bioinformatics evidence.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M07 · L36 · High-risk misconception check',
$m07_l36_ti3$
Surface the highest-risk category errors early and require the learner to correct vocabulary before solving harder examples.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M07 · L36 · Novel diagnostic scenario',
$m07_l36_ti4$
Present an unseen sequence, family or evolutionary scenario and ask the learner to classify what is directly observed before inferring mechanism.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M07 · L36 · Evidence-layer intervention',
$m07_l36_ti5$
When the learner overclaims, ask: what is observed, what is inferred, and what alternative explanation remains?

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M07 · L36 · Socratic reasoning chain',
$m07_l36_ti6$
Move from sequence state to molecular consequence to inheritance/evolutionary process to strength of evidence through chained questions.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M07 · L36 · Example ladder',
$m07_l36_ti7$
Progress from a canonical event to context dependence and then to a multi-variant or multi-lineage case with competing interpretations.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M07 · L36 · Mastery criterion',
$m07_l36_ti8$
Require accurate terminology, a correct mechanistic chain, one quantitative calculation where appropriate and explicit separation of classification from causality.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M07 · L36 · Tutor calibration',
$m07_l36_ti9$
Do not reward labels without reasoning. Penalise teleological mutation/evolution language, percentage-homology language and phenotype claims from variant class alone.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M07 · L36 · AI teaching guardrail',
$m07_l36_ti10$
The AI tutor should preserve uncertainty, avoid clinical/pathogenicity claims from molecular class alone and distinguish educational examples from real diagnostic interpretation.

Lesson-specific focus: population-level evolution; mutation input; selection; drift and effective size; bottlenecks; recombination; neutral evolution; dN/dS and molecular clocks.
$m07_l36_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100 from _m07_lessons where lesson_number=36;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M07 · L37 · Mechanism-first progression',
$m07_l37_ti1$
Teach the biological process first, then the sequence-level representation, then the evidence an analyst would observe. Keep process, observation and inference separate.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M07 · L37 · Four-view explanation',
$m07_l37_ti2$
Explain the same concept through molecular mechanism, sequence representation, inheritance/evolutionary interpretation and bioinformatics evidence.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M07 · L37 · High-risk misconception check',
$m07_l37_ti3$
Surface the highest-risk category errors early and require the learner to correct vocabulary before solving harder examples.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M07 · L37 · Novel diagnostic scenario',
$m07_l37_ti4$
Present an unseen sequence, family or evolutionary scenario and ask the learner to classify what is directly observed before inferring mechanism.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M07 · L37 · Evidence-layer intervention',
$m07_l37_ti5$
When the learner overclaims, ask: what is observed, what is inferred, and what alternative explanation remains?

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M07 · L37 · Socratic reasoning chain',
$m07_l37_ti6$
Move from sequence state to molecular consequence to inheritance/evolutionary process to strength of evidence through chained questions.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M07 · L37 · Example ladder',
$m07_l37_ti7$
Progress from a canonical event to context dependence and then to a multi-variant or multi-lineage case with competing interpretations.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M07 · L37 · Mastery criterion',
$m07_l37_ti8$
Require accurate terminology, a correct mechanistic chain, one quantitative calculation where appropriate and explicit separation of classification from causality.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M07 · L37 · Tutor calibration',
$m07_l37_ti9$
Do not reward labels without reasoning. Penalise teleological mutation/evolution language, percentage-homology language and phenotype claims from variant class alone.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90 from _m07_lessons where lesson_number=37;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M07 · L37 · AI teaching guardrail',
$m07_l37_ti10$
The AI tutor should preserve uncertainty, avoid clinical/pathogenicity claims from molecular class alone and distinguish educational examples from real diagnostic interpretation.

Lesson-specific focus: similarity versus homology; orthology/paralogy; duplication/speciation/loss; complex orthology; conservation; synteny and cautious function transfer.
$m07_l37_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100 from _m07_lessons where lesson_number=37;

do $verify$
declare r record; v_sections int; v_ti int; v_non_draft int;
begin
  for r in
    select l.lesson_number,count(distinct s.id) sections,count(distinct ti.id) filter(where ti.title like 'M07 ·%') ti
    from _m07_lessons l
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    group by l.lesson_number order by l.lesson_number
  loop
    if r.sections<>25 or r.ti<>10 then raise exception 'M07 verification failed at lesson %: sections=%, ti=%',r.lesson_number,r.sections,r.ti; end if;
  end loop;
  select count(*) into v_sections from public.academic_lesson_sections where lesson_id in (select id from _m07_lessons);
  select count(*) into v_ti from public.academic_teaching_intelligence where lesson_id in (select id from _m07_lessons) and title like 'M07 ·%';
  if v_sections<>125 or v_ti<>50 then raise exception 'M07 total verification failed: sections=%, ti=%',v_sections,v_ti; end if;
  select count(*) into v_non_draft from (
    select lifecycle_status from public.academic_lesson_sections where lesson_id in (select id from _m07_lessons)
    union all
    select lifecycle_status from public.academic_teaching_intelligence where lesson_id in (select id from _m07_lessons) and title like 'M07 ·%'
  ) x where lifecycle_status<>'draft';
  if v_non_draft<>0 then raise exception 'M07 lifecycle verification failed: non-draft rows=%',v_non_draft; end if;
end;
$verify$;

commit;
