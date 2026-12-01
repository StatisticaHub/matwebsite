-- BIOINF-UG-101 M05 · Translation & Protein Biology
-- Simple scholarly + teaching-intelligence pack. All inserted content remains draft.

begin;

create temporary table _m05_expected(lesson_number int primary key,title text,rigor_level int,estimated_minutes int) on commit drop;
insert into _m05_expected values
(22,'The Genetic Code & Codons',5,155),
(23,'Translation Initiation, Elongation & Termination',5,160),
(24,'Reading Frames, ORFs & Coding Sequences',5,165),
(25,'Protein Primary, Secondary, Tertiary & Quaternary Structure',5,165),
(26,'Protein Domains, Motifs & Functional Organisation',5,165),
(27,'Protein Folding, Modification, Localisation & Degradation',5,170);


create temporary table _m05_lessons on commit drop as
select l.id,l.lesson_number,l.title,l.lifecycle_status
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
join _m05_expected e on e.lesson_number=l.lesson_number and e.title=l.title
where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and c.code='BIOINF-UG-101'
  and m.module_key='M05';

do $preflight$
declare
  v_n int;
  v_bad int;
  v_sections int;
  v_ti int;
begin
  select count(*) into v_n from _m05_lessons;
  if v_n <> 6 then
    raise exception 'M05 architecture mismatch: expected 6 exact lessons, found %',v_n;
  end if;

  select count(*) into v_bad
  from _m05_lessons l
  join _m05_expected e using(lesson_number)
  where l.title<>e.title or l.lifecycle_status<>'draft';
  if v_bad<>0 then
    raise exception 'M05 lesson title/lifecycle preflight failed for % rows',v_bad;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections
  where lesson_id in (select id from _m05_lessons);

  select count(*) into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in (select id from _m05_lessons);

  if v_sections<>0 or v_ti<>0 then
    raise exception 'M05 target not empty: sections=%, teaching_intelligence=%',v_sections,v_ti;
  end if;
end;
$preflight$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','From nucleotide triplets to amino-acid sequence',
$m05_l22_s1$
Translation is a decoding problem: a nucleotide sequence in messenger RNA is interpreted three bases at a time to specify amino acids. The crucial ideas are **direction**, **reading frame**, **codon identity** and **start/stop context**.

![Codons are read 5′ to 3′](/academic/bioinf-ug-101/m05/codon-reading-direction.svg)

A sequence such as `AUGGCUUACUGA` is not biologically interpreted as an arbitrary string. Once the start position is fixed, it is partitioned as `AUG | GCU | UAC | UGA`. Changing the starting position changes every downstream codon. This is why the same nucleotide sequence can imply different peptide sequences under different frames.
$m05_l22_s1$,
10,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m05_l22_s2$
Before this lesson, the learner should distinguish DNA from RNA, understand 5′→3′ polarity, know what a mature mRNA is, and recognise the difference between a gene, transcript and coding sequence.

A useful diagnostic is: **If the genomic DNA contains `ATG`, does that automatically mean translation starts there?** The correct answer is no. Biological initiation depends on transcript context, strand, frame, regulatory signals and annotation evidence.
$m05_l22_s2$,
20,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'triplet-code','theory','Why a triplet code?',
$m05_l22_s3$
With four RNA bases, a code of length one gives only $4$ symbols and length two gives $4^2=16$, insufficient for 20 standard amino acids. Triplets give

$$
4^3 = 64
$$

possible codons.

The triplet structure therefore provides enough distinct words to encode amino acids plus termination signals. This counting argument does not by itself prove how translation works, but it explains why a triplet alphabet is combinatorially sufficient.
$m05_l22_s3$,
30,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sense-stop','theory','Sense codons and stop codons',
$m05_l22_s4$
Of the 64 standard codons, 61 are sense codons and three—UAA, UAG and UGA—normally function as termination signals in the standard nuclear genetic code.

![Start and stop signals](/academic/bioinf-ug-101/m05/start-stop-signals.svg)

Stop codons do not encode ordinary amino acids through dedicated tRNAs. Instead, they are recognised by release factors during termination. Context-specific biological exceptions exist, so computational pipelines should treat the 'standard code' as an explicit assumption rather than an unspoken universal.
$m05_l22_s4$,
40,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'degeneracy','theory','Degeneracy without ambiguity',
$m05_l22_s5$
The genetic code is **degenerate** because several codons can encode the same amino acid, but it is not ambiguous in the usual sense: under a specified genetic code, a particular sense codon maps to one amino acid.

![Degeneracy of the genetic code](/academic/bioinf-ug-101/m05/genetic-code-degeneracy.svg)

For example, leucine is encoded by six codons in the standard code. Degeneracy helps explain why some nucleotide substitutions are synonymous, although synonymous changes can still affect RNA structure, splicing, translation kinetics or regulation.
$m05_l22_s5$,
50,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'codon-anticodon','theory','Codons, anticodons and adaptor logic',
$m05_l22_s6$
A codon is a triplet on mRNA. An anticodon is the complementary sequence on a tRNA that participates in codon recognition.

![Codon–anticodon pairing](/academic/bioinf-ug-101/m05/codon-anticodon.svg)

The strands align antiparallel. Writing both sequences in the same 5′→3′ direction without reversing one of them is a common source of errors. The tRNA is more than an anticodon: it is an adaptor that also carries an amino acid attached to its 3′ end.
$m05_l22_s6$,
60,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'wobble','theory','Wobble and decoding flexibility',
$m05_l22_s7$
Codon–anticodon recognition is not always a rigid one-to-one Watson–Crick relationship at all three positions. Flexibility at the third codon position can allow one tRNA species to recognise multiple synonymous codons.

This helps reconcile 61 sense codons with a smaller cellular repertoire of tRNA species. Wobble should be taught as a property of the decoding system, not as permission to ignore exact codon identity.
$m05_l22_s7$,
70,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'start-codon','theory','Start codons establish a frame',
$m05_l22_s8$
AUG commonly acts as an initiation codon and also encodes methionine internally. Its meaning therefore depends on context. Translation initiation establishes which nucleotide is position one of the first codon and thereby fixes the downstream reading frame.

The presence of AUG alone is insufficient evidence for a protein-coding start. Many AUGs occur in untranslated regions or in alternative frames.
$m05_l22_s8$,
80,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'code-logic','theory','A compact map of the standard code',
$m05_l22_s9$
The standard code can be viewed as a mapping

$$
g:\{A,C,G,U\}^3 \rightarrow \{20\ \text{amino acids},\ \text{stop}\}.
$$

![Genetic-code logic](/academic/bioinf-ug-101/m05/genetic-code-logic.svg)

This formal view is useful computationally: translation is a table lookup after the biological questions of strand, frame, start and genetic-code table have been resolved.
$m05_l22_s9$,
90,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'alternative-codes','extension','Alternative genetic codes',
$m05_l22_s10$
Mitochondria and some microbial or organellar systems use code tables that differ from the standard nuclear code. A codon can therefore have different biological interpretations in different systems.

Bioinformatics software often exposes a 'translation table' parameter. Treating that parameter as metadata about the biological system is safer than assuming one universal codon table.
$m05_l22_s10$,
100,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'synonymous','application','Synonymous and non-synonymous substitutions',
$m05_l22_s11$
A nucleotide change within a CDS can be classified by its effect on the encoded amino acid. A synonymous substitution preserves the amino-acid identity; a non-synonymous substitution changes it.

However, the classification is frame-dependent and transcript-dependent. The same genomic variant may fall in a CDS for one transcript, a UTR for another, or an intron for a third.
$m05_l22_s11$,
110,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: translate a short mRNA',
$m05_l22_s12$
Consider

`5′-AUG GAA UUU GGC UAA-3′`.

Using the standard code:

- AUG → Met
- GAA → Glu
- UUU → Phe
- GGC → Gly
- UAA → stop

The peptide is therefore **Met–Glu–Phe–Gly**. The stop signal is not appended as an amino acid.
$m05_l22_s12$,
120,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: frame dependence',
$m05_l22_s13$
For `5′-AUGGCUACCAAA-3′`, frame 1 gives `AUG | GCU | ACC | AAA`. Starting one nucleotide later gives `UGG | CUA | CCA | ...`.

The two translations are different because codons are defined by partitioning, not merely by which triplets occur somewhere in the string. This is the conceptual foundation for ORF analysis in Lesson 24.
$m05_l22_s13$,
130,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'computation','computation','Translation as a reproducible computation',
$m05_l22_s14$
In R or Python, translation is implemented by splitting a nucleotide sequence into codons and applying a codon table. A robust workflow should record: sequence orientation, RNA/DNA alphabet conversion, reading frame, translation table and handling of partial terminal codons.

The computation is simple only after the biological assumptions are explicit. Silent defaults can produce confident but biologically wrong peptide sequences.
$m05_l22_s14$,
140,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'data-context','application','How coding information appears in annotation',
$m05_l22_s15$
Genome annotations often represent CDS segments separately from exon or transcript boundaries. In eukaryotes, a CDS may span multiple exons after splicing.

Therefore, translating a genomic interval directly can be wrong if introns are included. Correct translation normally follows the annotated transcript/CDS structure rather than raw contiguous genomic sequence.
$m05_l22_s15$,
150,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'exceptions','extension','Biological exceptions and recoding',
$m05_l22_s16$
Translation can include context-dependent recoding phenomena such as selenocysteine incorporation or programmed frameshifting. These are exceptions, not reasons to abandon the standard model.

The teaching principle is to distinguish **default code rules** from **documented biological exceptions** and to ask what evidence justifies invoking an exception.
$m05_l22_s16$,
160,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common genetic-code misconceptions',
$m05_l22_s17$
Frequent errors include: confusing codons with anticodons; reading anticodons in the wrong orientation; treating AUG as an unconditional start; appending 'stop' as an amino acid; assuming degeneracy means a codon has multiple amino-acid meanings; and assuming all organisms use exactly the same code table.
$m05_l22_s17$,
170,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m05_l22_s18$
1. Translate `AUGCCAUUUGA` after placing spaces into codons.
2. Explain why the same letters can produce a different peptide in another frame.
3. Distinguish degeneracy from ambiguity.
4. State what metadata you would need before translating a mitochondrial sequence.
5. Explain why an exon is not necessarily identical to a CDS.
$m05_l22_s18$,
180,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'diagnostic','mastery_check','Selection diagnostic',
$m05_l22_s19$
Given a nucleotide sequence and a proposed peptide, the learner should first ask: Which strand? Which transcript? Which frame? Which translation table? Where is the start? Is the sequence complete?

If those questions are skipped, a translation may be syntactically correct yet biologically meaningless.
$m05_l22_s19$,
190,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m05_l22_s20$
The genetic code maps mRNA triplets to amino acids or termination. The code is directional, frame-dependent, degenerate, largely conserved but not universal, and implemented through tRNA-based decoding. Translation requires biological context before codon-table lookup.
$m05_l22_s20$,
200,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension-task','extension','Extension: design a translation audit trail',
$m05_l22_s21$
Design a compact record that would let another analyst reproduce a translation: input accession, sequence version, strand, transcript identifier, CDS coordinates, translation table, start rule, frame and treatment of incomplete codons. The goal is reproducibility of biological assumptions, not just reproducibility of code.
$m05_l22_s21$,
210,'draft'
from _m05_lessons
where lesson_number=22;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Translation as a molecular cycle',
$m05_l23_s1$
Translation converts the codon sequence of an mRNA into a polypeptide through coordinated ribosome, tRNA and protein-factor activity.

![Translation elongation cycle](/academic/bioinf-ug-101/m05/elongation-cycle.svg)

The process is best understood as three stages—initiation, elongation and termination—supported by a prior fidelity step in which aminoacyl-tRNA synthetases attach the correct amino acids to tRNAs.
$m05_l23_s1$,
10,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m05_l23_s2$
The learner should know codons, anticodons, start/stop signals and mRNA polarity. Diagnostic question: **Does the ribosome itself determine which amino acid belongs on every tRNA?** No. Aminoacyl-tRNA synthetases establish the amino-acid identity of charged tRNAs before ribosomal decoding.
$m05_l23_s2$,
20,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ribosome','theory','Ribosome architecture and function',
$m05_l23_s3$
Ribosomes are ribonucleoprotein complexes with small and large subunits. The small subunit contributes strongly to decoding, while the large subunit contains the peptidyl-transferase centre.

Ribosomal RNA is therefore not merely structural scaffolding; core catalytic functions of the ribosome are RNA-based.
$m05_l23_s3$,
30,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sites','theory','A, P and E sites',
$m05_l23_s4$
The ribosome coordinates tRNAs through three functional sites.

![Ribosomal A, P and E sites](/academic/bioinf-ug-101/m05/ribosome-sites.svg)

The A site receives an incoming aminoacyl-tRNA, the P site holds the tRNA carrying the growing peptide, and the E site accommodates deacylated tRNA before exit. The simple A→P→E picture is a useful scaffold for the elongation cycle.
$m05_l23_s4$,
40,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'charging','theory','Aminoacyl-tRNA synthetases and charging',
$m05_l23_s5$
Before translation, each tRNA must be charged with an amino acid. Aminoacyl-tRNA synthetases catalyse this ATP-dependent process.

![tRNA charging](/academic/bioinf-ug-101/m05/aminoacyl-trna-synthetase.svg)

This step links the nucleotide-recognition system to amino-acid identity. Editing mechanisms in many synthetases improve fidelity by rejecting incorrect amino acids or mischarged intermediates.
$m05_l23_s5$,
50,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'initiation','theory','Initiation establishes the decoding register',
$m05_l23_s6$
Translation initiation assembles the ribosome at an appropriate start site with an initiator tRNA.

![Translation initiation](/academic/bioinf-ug-101/m05/translation-initiation.svg)

Bacterial and eukaryotic initiation differ in important details, including how the start region is recognised. The common conceptual role is to establish the correct reading frame before processive elongation begins.
$m05_l23_s6$,
60,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'initiation-context','theory','Prokaryotic and eukaryotic initiation context',
$m05_l23_s7$
In bacteria, ribosome recruitment often involves base pairing between the small-subunit rRNA and a Shine–Dalgarno-like region. In many eukaryotic mRNAs, the small subunit is recruited near the 5′ cap and scans to a suitable AUG context.

These mechanisms should not be collapsed into one universal model.
$m05_l23_s7$,
70,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'decoding','theory','Codon recognition and fidelity',
$m05_l23_s8$
During elongation, an aminoacyl-tRNA is selected according to codon–anticodon compatibility. Initial selection and proofreading steps reduce incorporation errors.

Translation fidelity is therefore distributed across tRNA charging, ribosomal decoding and kinetic checkpoints. No single molecule is solely responsible for correctness.
$m05_l23_s8$,
80,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'peptide-bond','theory','Peptide-bond formation',
$m05_l23_s9$
The growing peptide is transferred from the P-site tRNA to the amino acid on the A-site tRNA. The ribosomal peptidyl-transferase centre catalyses peptide-bond formation.

The chain grows from the amino terminus toward the carboxyl terminus while the ribosome moves along mRNA in the 5′→3′ direction.
$m05_l23_s9$,
90,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'translocation','theory','Translocation',
$m05_l23_s10$
After peptide-bond formation, the ribosome advances by one codon. tRNAs shift through functional states associated with A, P and E sites, and the next codon is positioned for decoding.

Energy-consuming translation factors make the cycle directional and kinetically controlled rather than a passive sliding process.
$m05_l23_s10$,
100,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'termination','theory','Termination and release factors',
$m05_l23_s11$
When a stop codon enters the decoding centre, protein release factors promote hydrolysis of the bond linking the completed polypeptide to the final tRNA.

![Translation termination](/academic/bioinf-ug-101/m05/translation-termination.svg)

Termination is mechanistically distinct from sense-codon decoding because there is no ordinary stop-codon aminoacyl-tRNA.
$m05_l23_s11$,
110,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'recycling','theory','Ribosome recycling',
$m05_l23_s12$
After peptide release, ribosomal subunits, mRNA and deacylated tRNA must be separated or reset for another round of translation. Recycling factors differ across domains of life, but the principle is conserved: productive translation requires restoration of reusable components.
$m05_l23_s12$,
120,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'energy','application','Energetic cost of translation',
$m05_l23_s13$
Translation consumes substantial cellular energy. ATP is used in aminoacyl-tRNA charging, while GTP hydrolysis drives several initiation, elongation and termination steps.

A simple 'one peptide bond costs one energy molecule' statement is therefore incomplete; energetic accounting depends on which stage and molecular event is being counted.
$m05_l23_s13$,
130,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: follow one elongation cycle',
$m05_l23_s14$
Suppose the P site contains a peptidyl-tRNA and the A-site codon specifies alanine. A correctly charged alanine tRNA is selected, peptide-bond formation transfers the chain to that A-site tRNA, and translocation moves the new peptidyl-tRNA toward the P-site state.

The amino-acid identity came from tRNA charging; codon recognition selected which charged tRNA entered.
$m05_l23_s14$,
140,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: where can an error originate?',
$m05_l23_s15$
If a tRNA carries the wrong amino acid but has the correct anticodon for the mRNA codon, the ribosome may accept the anticodon pairing even though the attached amino acid is wrong. This illustrates why synthetase fidelity is conceptually separate from ribosomal codon recognition.
$m05_l23_s15$,
150,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'data-context','application','Translation evidence in biological data',
$m05_l23_s16$
Protein synthesis can be studied through proteomics, ribosome profiling and reporter experiments, but each measures a different layer. RNA abundance alone does not prove efficient translation, and a predicted ORF alone does not prove that a stable protein product exists.

Computational interpretation should state which layer of evidence supports a translation claim.
$m05_l23_s16$,
160,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common translation misconceptions',
$m05_l23_s17$
Frequent errors include: saying the ribosome 'makes' amino acids; assuming codon recognition alone guarantees amino-acid correctness; mixing bacterial and eukaryotic initiation mechanisms; reversing mRNA movement direction; treating stop codons as tRNA-decoded amino acids; and ignoring energetic proofreading.
$m05_l23_s17$,
170,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m05_l23_s18$
1. Assign the conceptual role of A, P and E sites.
2. Explain why aminoacyl-tRNA synthetases are central to fidelity.
3. Contrast bacterial and eukaryotic start-site recognition.
4. Trace one elongation cycle.
5. Explain why stop-codon recognition differs from sense-codon decoding.
$m05_l23_s18$,
180,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Mechanistic mastery',
$m05_l23_s19$
Mastery requires the learner to connect tRNA charging, initiation, decoding, peptide-bond formation, translocation, termination and recycling into one coherent directional process and to identify where fidelity is established at each layer.
$m05_l23_s19$,
190,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m05_l23_s20$
Translation is a staged, energy-dependent molecular process. Synthetases charge tRNAs, initiation fixes the frame, ribosomes repeatedly decode and catalyse peptide-bond formation, release factors terminate synthesis, and recycling restores components for reuse.
$m05_l23_s20$,
200,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: compare molecular evidence layers',
$m05_l23_s21$
Construct a table comparing what mRNA-seq, ribosome profiling and mass spectrometry can and cannot establish about protein production. Focus on the inferential gap between transcript presence, ribosome occupancy and direct peptide evidence.
$m05_l23_s21$,
210,'draft'
from _m05_lessons
where lesson_number=23;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Reading frames connect sequence to coding potential',
$m05_l24_s1$
A DNA or RNA sequence has no unique peptide interpretation until strand and frame are specified.

![Six possible reading frames](/academic/bioinf-ug-101/m05/six-reading-frames.svg)

For double-stranded DNA, three frames exist on one strand and three on the reverse complement. Candidate ORFs arise from this sequence geometry, but biological CDS annotation requires additional evidence.
$m05_l24_s1$,
10,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m05_l24_s2$
The learner should translate codons, understand strand polarity and distinguish transcript from genomic DNA. Diagnostic: **Is the longest ORF in a genomic region necessarily the gene's true CDS?** No. ORF length is evidence about coding potential, not proof of expression or biological function.
$m05_l24_s2$,
20,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'frame-definition','theory','Definition of a reading frame',
$m05_l24_s3$
A reading frame is the partition of a nucleotide sequence into consecutive non-overlapping triplets starting from a specified offset. For one 5′→3′ sequence, offsets 0, 1 and 2 create the three forward frames.

Shifting the offset by one nucleotide changes essentially every downstream codon.
$m05_l24_s3$,
30,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'reverse-complement','theory','Reverse-complement frames',
$m05_l24_s4$
Genes can occur on either DNA strand. To translate a feature encoded on the opposite strand, the relevant sequence must be reverse-complemented and then read 5′→3′.

![Strand-aware translation](/academic/bioinf-ug-101/m05/strand-aware-translation.svg)

Simply complementing without reversing produces the wrong orientation.
$m05_l24_s4$,
40,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orf','theory','Open reading frames',
$m05_l24_s5$
An open reading frame is a stretch in a specified frame that lacks an in-frame stop over some interval and is often considered between candidate start and stop boundaries.

The exact operational definition varies across software. Therefore, 'ORF' should be treated as a sequence-derived candidate property whose computational definition must be stated.
$m05_l24_s5$,
50,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orf-cds','theory','ORF is not the same as CDS',
$m05_l24_s6$
A coding sequence (CDS) is a biologically annotated region intended to encode a protein product. An ORF is a sequence pattern.

![ORF versus CDS](/academic/bioinf-ug-101/m05/orf-vs-cds.svg)

A long ORF can occur by chance, and a genuine CDS can have complexity not captured by simplistic start-to-stop scanning. Annotation integrates evidence beyond raw sequence.
$m05_l24_s6$,
60,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cds-utr','theory','CDS, UTR and transcript boundaries',
$m05_l24_s7$
A mature mRNA can contain a 5′ UTR, CDS and 3′ UTR. Exons can contribute UTR sequence as well as coding sequence.

![Transcript and CDS coordinates](/academic/bioinf-ug-101/m05/gene-model-cds.svg)

This is why 'exon', 'CDS' and 'translated region' are not interchangeable terms.
$m05_l24_s7$,
70,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'frameshift','theory','Frameshifts',
$m05_l24_s8$
Insertions or deletions whose length is not a multiple of three can shift the reading frame.

![Frameshift consequence](/academic/bioinf-ug-101/m05/frameshift-consequence.svg)

A frameshift can alter many downstream codons and introduce a premature stop. Whether that produces a stable protein, truncated product or transcript degradation depends on biological context.
$m05_l24_s8$,
80,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'in-frame','theory','In-frame insertions and deletions',
$m05_l24_s9$
An insertion or deletion of $3k$ nucleotides can preserve the downstream frame while adding or removing $k$ amino acids. The molecular consequences can still be severe if important residues, domains or structural constraints are affected.

'No frameshift' therefore does not mean 'no functional effect'.
$m05_l24_s9$,
90,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'start-selection','theory','Choosing a biological start',
$m05_l24_s10$
A computational ORF finder can report many candidate starts. Biological start-site choice can depend on transcript structure, initiation context, conservation and experimental evidence.

The first AUG in a raw sequence is not universally the correct start codon.
$m05_l24_s10$,
100,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'partial-cds','theory','Partial coding sequences',
$m05_l24_s11$
Sequence assemblies and annotations can contain incomplete CDSs lacking a confirmed start or stop. Translation software may represent these using partial-feature flags or truncated peptides.

Pipelines should preserve incompleteness metadata rather than silently converting an incomplete feature into an apparently complete protein.
$m05_l24_s11$,
110,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: three frames',
$m05_l24_s12$
For `AUGGAAUCC...`, frame 1 begins `AUG | GAA | UCC`; frame 2 begins `UGG | AAU | ...`; frame 3 begins `GGA | AUC | ...`.

The codon vocabulary is the same, but the partition changes. A valid start/stop pattern must therefore be evaluated within one specific frame.
$m05_l24_s12$,
120,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: reverse-strand feature',
$m05_l24_s13$
Suppose a genomic annotation says a CDS lies on the minus strand. Extracting the genomic interval as printed and translating it directly is wrong. The interval must be reverse-complemented to obtain the coding strand in 5′→3′ orientation before codon partitioning.
$m05_l24_s13$,
130,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'computation','computation','Computational ORF scanning',
$m05_l24_s14$
A basic ORF scan enumerates frames and looks for start/stop patterns, but production annotation requires more than this. Useful outputs include strand, frame, coordinates, start/stop status and translation table.

Coordinates should be defined carefully because zero-based/one-based and closed/half-open conventions can shift reported boundaries.
$m05_l24_s14$,
140,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'annotation','application','Evidence supporting a CDS',
$m05_l24_s15$
Evidence can include transcript structure, comparative conservation, protein homology, ribosome occupancy, mass-spectrometry peptides and curated experimental knowledge. No single evidence type is universally decisive.

A responsible annotation separates the observed data from the inferred coding model.
$m05_l24_s15$,
150,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'quality-control','application','Sequence quality and translation',
$m05_l24_s16$
Ambiguous bases, assembly gaps, sequencing errors or incorrect transcript models can generate false stops or artificial frameshifts. Before interpreting an unusual peptide, inspect the underlying sequence and annotation quality.

Unexpected translation can be a biological discovery or a data-quality signal.
$m05_l24_s16$,
160,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common ORF/CDS misconceptions',
$m05_l24_s17$
Frequent errors include equating ORF with gene, assuming the longest ORF is correct, translating genomic sequence without splicing, forgetting the reverse complement, confusing exon and CDS coordinates, and treating incomplete annotations as complete proteins.
$m05_l24_s17$,
170,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m05_l24_s18$
1. List all six conceptual reading frames for double-stranded DNA.
2. Explain ORF versus CDS.
3. Describe how a one-base deletion changes downstream translation.
4. State why a minus-strand CDS requires reverse complementation.
5. Name three evidence types that can support coding annotation.
$m05_l24_s18$,
180,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Coding-sequence mastery',
$m05_l24_s19$
Mastery means the learner can move from strand and transcript context to frame, ORF and CDS interpretation; can diagnose frameshifts; and can explain why computational coding potential and biological coding annotation are related but not equivalent.
$m05_l24_s19$,
190,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m05_l24_s20$
Reading frames are sequence coordinate systems for codon partitioning. ORFs are candidate sequence features; CDSs are biologically annotated coding regions. Correct interpretation requires strand awareness, transcript structure, coordinate discipline and evidence.
$m05_l24_s20$,
200,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: design an ORF report',
$m05_l24_s21$
Design an ORF-report schema containing sequence identifier, strand, frame, start coordinate, stop coordinate, completeness, translation table, peptide length and supporting evidence. Mark which fields are direct sequence observations and which are biological interpretations.
$m05_l24_s21$,
210,'draft'
from _m05_lessons
where lesson_number=24;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Protein structure is hierarchical',
$m05_l25_s1$
Protein structure is commonly described at primary, secondary, tertiary and quaternary levels.

![Protein structure hierarchy](/academic/bioinf-ug-101/m05/protein-structure-hierarchy.svg)

The hierarchy is useful, but real proteins are dynamic ensembles rather than rigid textbook sculptures. Structure should therefore be linked to energetic stability, environment and molecular function.
$m05_l25_s1$,
10,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m05_l25_s2$
The learner should recognise amino acids and peptide synthesis. Diagnostic: **Does an amino-acid sequence uniquely specify one permanently fixed conformation under all conditions?** No. Sequence strongly constrains folding, but environment, binding partners, modifications and dynamics influence observed conformational states.
$m05_l25_s2$,
20,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'primary','theory','Primary structure',
$m05_l25_s3$
Primary structure is the linear amino-acid sequence of a polypeptide, conventionally written from the amino terminus to the carboxyl terminus. Sequence changes can alter local chemistry, folding propensity, interaction surfaces or modification sites.

Primary structure is the principal representation used in protein sequence files.
$m05_l25_s3$,
30,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'peptide','theory','Peptide-bond geometry and backbone direction',
$m05_l25_s4$
Amino acids are linked by peptide bonds to form a directional backbone.

![Peptide-bond backbone](/academic/bioinf-ug-101/m05/peptide-bond.svg)

Partial double-bond character restricts rotation around the peptide bond. Much conformational flexibility instead arises from rotations around neighbouring backbone bonds, commonly described by torsion angles.
$m05_l25_s4$,
40,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'secondary','theory','Secondary structure',
$m05_l25_s5$
Secondary structure describes recurrent local backbone conformations such as alpha helices, beta sheets and turns.

![Secondary structure](/academic/bioinf-ug-101/m05/secondary-structure.svg)

Backbone hydrogen bonding is central, while amino-acid side chains influence which local conformations are favourable. Secondary structure is not simply a list of individual residue properties.
$m05_l25_s5$,
50,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'tertiary','theory','Tertiary structure',
$m05_l25_s6$
Tertiary structure describes the three-dimensional organisation of one polypeptide chain, including the packing of secondary-structure elements and side chains.

The hydrophobic effect, hydrogen bonding, ionic interactions, van der Waals contacts and covalent disulfide bonds can all contribute to stability.
$m05_l25_s6$,
60,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'forces','theory','Forces stabilising folded proteins',
$m05_l25_s7$
No single interaction type 'causes' protein folding.

![Forces stabilising tertiary structure](/academic/bioinf-ug-101/m05/tertiary-forces.svg)

Hydrophobic burial, electrostatics, hydrogen bonding, dispersion forces, solvent effects and conformational entropy contribute to the free-energy landscape. Their relative importance varies by protein and environment.
$m05_l25_s7$,
70,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'quaternary','theory','Quaternary structure',
$m05_l25_s8$
Quaternary structure concerns assemblies containing multiple polypeptide chains.

![Quaternary structure](/academic/bioinf-ug-101/m05/quaternary-complex.svg)

Subunits may be identical or different. Association can create cooperative behaviour, composite active sites or regulatory interfaces that are absent from isolated chains.
$m05_l25_s8$,
80,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'folding-thermo','theory','A thermodynamic view of folding',
$m05_l25_s9$
A simplified equilibrium perspective compares free energies of conformational ensembles:

$$
\Delta G = \Delta H - T\Delta S.
$$

Folding is favourable when the relevant free-energy difference is negative under the specified conditions. This equation is not a complete molecular mechanism; it is a thermodynamic accounting framework.
$m05_l25_s9$,
90,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'structure-function','application','Structure–function relationships',
$m05_l25_s10$
Molecular function often depends on shape, dynamics and chemical environment. Catalytic residues must be positioned appropriately, binding surfaces must complement partners, and conformational changes can regulate activity.

Sequence can suggest function, but structure and experimental context often refine the interpretation.
$m05_l25_s10$,
100,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'disorder','theory','Intrinsic disorder and flexible regions',
$m05_l25_s11$
Not every functional protein region adopts one stable folded structure. Intrinsically disordered regions can remain conformationally flexible and participate in signalling, regulation and multivalent interactions.

Therefore, 'functional protein' should not be equated with 'fully rigid globular fold'.
$m05_l25_s11$,
110,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'denaturation','theory','Denaturation and reversibility',
$m05_l25_s12$
Heat, pH, solvents or chemicals can disrupt non-covalent interactions and alter protein conformation. Some proteins refold after conditions are restored; others aggregate or become irreversibly damaged.

Denaturation usually changes higher-order structure without necessarily cleaving the primary sequence.
$m05_l25_s12$,
120,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: mutation and structural reasoning',
$m05_l25_s13$
Consider replacing a buried hydrophobic leucine with a charged aspartate. A plausible hypothesis is destabilisation of a hydrophobic core, but the effect cannot be guaranteed from residue class alone. The local environment, compensating interactions and conformational rearrangements matter.
$m05_l25_s13$,
130,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: oligomeric function',
$m05_l25_s14$
If an enzyme's active site is formed partly by residues from two different subunits, analysing only one isolated chain misses the full functional architecture. This is a quaternary-structure effect, not merely a tertiary-structure detail.
$m05_l25_s14$,
140,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'data-context','application','Protein structures as data',
$m05_l25_s15$
Experimental structures and structure models contain coordinates, chain identifiers, residue numbering, missing regions, ligands and quality metadata. A coordinate file is an observation/model representation, not the protein molecule itself.

Later structural bioinformatics will analyse these representations computationally; here the priority is biological interpretation.
$m05_l25_s15$,
150,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sequence-structure','application','From sequence to structure: what can be inferred?',
$m05_l25_s16$
Sequence composition can suggest transmembrane segments, disordered regions, coiled coils or domain boundaries, but such predictions have uncertainty. Computational predictions should be distinguished from experimentally measured structural evidence.
$m05_l25_s16$,
160,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common protein-structure misconceptions',
$m05_l25_s17$
Frequent errors include saying hydrogen bonds alone determine folding, treating tertiary structure as static, confusing secondary with tertiary structure, assuming every protein has quaternary structure, equating denaturation with peptide-bond cleavage, and interpreting predicted structure as experimental fact.
$m05_l25_s17$,
170,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m05_l25_s18$
1. Distinguish the four structural levels.
2. Explain peptide-bond directionality.
3. Give several forces that can stabilise tertiary structure.
4. Explain why a protein can be functional while partly disordered.
5. Distinguish experimental structure from predicted structure.
$m05_l25_s18$,
180,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Structural mastery',
$m05_l25_s19$
Mastery means the learner can relate sequence, backbone chemistry, local secondary structure, three-dimensional folding and multimeric assembly without treating the hierarchy as rigid or deterministic, and can connect structural claims to evidence.
$m05_l25_s19$,
190,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m05_l25_s20$
Protein structure emerges from sequence interacting with physical chemistry and environment. Primary sequence constrains secondary, tertiary and sometimes quaternary organisation, but dynamics, disorder, association and conditions are integral to biological structure.
$m05_l25_s20$,
200,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: evidence-aware structural annotation',
$m05_l25_s21$
Given a protein record with a predicted alpha-helical region, an experimentally solved domain and an inferred oligomeric state, classify each statement by evidence type and confidence. The goal is to keep observation, prediction and biological inference separate.
$m05_l25_s21$,
210,'draft'
from _m05_lessons
where lesson_number=25;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Proteins are modular functional systems',
$m05_l26_s1$
Many proteins combine domains, short motifs, active sites, interaction surfaces and flexible linkers.

![Modular protein architecture](/academic/bioinf-ug-101/m05/modular-protein.svg)

These features operate at different scales. Confusing them leads directly to annotation errors, especially when a short motif is treated as equivalent to a whole functional domain.
$m05_l26_s1$,
10,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m05_l26_s2$
The learner should understand primary through quaternary structure. Diagnostic: **If a five-residue motif occurs in a protein, does that prove the protein has the function associated with that motif?** No. Short patterns can occur by chance and require structural, evolutionary or experimental context.
$m05_l26_s2$,
20,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'domain','theory','Protein domains',
$m05_l26_s3$
A domain is a compact structural and/or evolutionary unit that can often fold or function semi-independently within a larger protein. Domains can recur in different proteins and be combined into new architectures.

Domain boundaries are biological models and may differ among resources or methods.
$m05_l26_s3$,
30,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motif','theory','Sequence motifs',
$m05_l26_s4$
A motif is a short recurring sequence pattern associated with a structural or functional feature.

![Sequence motif](/academic/bioinf-ug-101/m05/sequence-motif.svg)

Motifs are usually less extensive than domains and may only be meaningful in the correct cellular, structural or evolutionary context.
$m05_l26_s4$,
40,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'site','theory','Functional sites and residues',
$m05_l26_s5$
Active sites, binding sites and modification sites can involve specific residues rather than long contiguous sequence blocks.

![Functional site](/academic/bioinf-ug-101/m05/active-site.svg)

Residues that are distant in primary sequence can converge spatially after folding, which is why function cannot always be understood from local sequence windows alone.
$m05_l26_s5$,
50,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'distinction','theory','Domain versus motif versus site',
$m05_l26_s6$
A domain is typically a larger structural/evolutionary unit, a motif is a recurring pattern, and a site is a location directly involved in a molecular event.

![Domain, motif and functional site](/academic/bioinf-ug-101/m05/domain-motif-site.svg)

The categories can interact but should not be used as synonyms.
$m05_l26_s6$,
60,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'architecture','theory','Domain architecture',
$m05_l26_s7$
The ordered combination of domains within one protein can be called its domain architecture. Two proteins sharing one domain can differ greatly in overall function because their other domains, order, linkers or cellular contexts differ.

Architecture therefore contains information beyond simple domain presence.
$m05_l26_s7$,
70,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'duplication','theory','Domain duplication and evolutionary reuse',
$m05_l26_s8$
Domains can be duplicated, lost or recombined during evolution. Repeated domains can create multivalent binding or repeated catalytic/structural modules.

This evolutionary modularity helps explain why domain-level annotation is powerful but also why whole-protein function cannot always be transferred from one shared domain.
$m05_l26_s8$,
80,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'linkers','theory','Linkers and flexible regions',
$m05_l26_s9$
Linker regions connect domains and can control relative mobility, spacing, accessibility or regulation. A linker is not necessarily unimportant 'junk' sequence.

Flexible regions may also contain short regulatory motifs or post-translational modification sites.
$m05_l26_s9$,
90,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'active-sites','application','Catalytic and binding sites',
$m05_l26_s10$
Catalytic function often depends on a small constellation of residues positioned by the surrounding fold. Mutating one residue may abolish activity even when the overall domain remains structurally intact.

Conversely, a conserved residue can support but not by itself prove a specific biochemical mechanism.
$m05_l26_s10$,
100,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'evidence','application','Evidence integration for protein annotation',
$m05_l26_s11$
Reliable functional annotation integrates multiple evidence types.

![Protein annotation evidence](/academic/bioinf-ug-101/m05/annotation-evidence-protein.svg)

Sequence similarity, domain composition, conserved residues, structure, phylogenetic context and direct experiments contribute differently. Annotation quality improves when evidence provenance is explicit.
$m05_l26_s11$,
110,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'false-positive','theory','Why short motifs produce false positives',
$m05_l26_s12$
If a motif is short and compositionally common, it can occur by chance in unrelated proteins. The expected number of random matches increases with sequence length, database size and motif degeneracy.

This is why motif scanning requires statistical and biological context rather than literal pattern matching alone.
$m05_l26_s12$,
120,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: shared domain, different proteins',
$m05_l26_s13$
Protein A and Protein B both contain a kinase domain, but Protein A also has a membrane-targeting module while Protein B has a DNA-binding domain. Shared catalytic machinery does not imply identical biological roles because domain architecture and localisation differ.
$m05_l26_s13$,
130,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: motif without function',
$m05_l26_s14$
A short `RxxK`-like pattern appears in a protein. Before assigning a regulatory function, ask whether the motif is conserved, exposed in the relevant structure, located in the correct domain/cellular compartment and supported by experiments. Sequence occurrence alone is weak evidence.
$m05_l26_s14$,
140,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'annotation-databases','application','How databases represent protein features',
$m05_l26_s15$
Protein resources may annotate domains, repeats, motifs, active sites, binding sites and PTMs using separate feature types. Analysts should preserve those distinctions rather than collapsing all features into a single 'functional region' category.
$m05_l26_s15$,
150,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'uncertainty','application','Annotation uncertainty',
$m05_l26_s16$
Automated annotations can propagate errors when predicted function is transferred too aggressively. Qualifiers such as 'putative', evidence codes or confidence scores are meaningful metadata.

A good bioinformatics workflow preserves uncertainty instead of converting every predicted feature into a definitive claim.
$m05_l26_s16$,
160,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common domain and motif misconceptions',
$m05_l26_s17$
Frequent errors include equating motif with domain, inferring whole-protein function from one domain, ignoring linkers, assuming conserved equals catalytic, treating every motif hit as functional and failing to record whether an annotation is experimental or predicted.
$m05_l26_s17$,
170,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m05_l26_s18$
1. Distinguish domain, motif and site.
2. Explain why shared domains do not guarantee identical function.
3. Give two reasons short motifs can generate false positives.
4. Describe evidence that would strengthen a motif-based claim.
5. Explain why domain order can matter.
$m05_l26_s18$,
180,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Functional-organisation mastery',
$m05_l26_s19$
Mastery requires the learner to interpret proteins as modular architectures, distinguish feature scales, integrate multiple evidence types and communicate uncertainty when assigning function from sequence-derived features.
$m05_l26_s19$,
190,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m05_l26_s20$
Protein function is organised across domains, motifs, sites, linkers and higher-order architecture. Sequence patterns are useful only when interpreted with structural, evolutionary, experimental and cellular context.
$m05_l26_s20$,
200,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: build an evidence matrix',
$m05_l26_s21$
For a hypothetical protein, create rows for domain hit, motif hit, conserved catalytic residue, predicted localisation, structure model and biochemical assay. Score how directly each supports a functional claim and identify which combinations would justify stronger annotation.
$m05_l26_s21$,
210,'draft'
from _m05_lessons
where lesson_number=26;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','A protein has a cellular lifecycle',
$m05_l27_s1$
Protein biology does not end when the ribosome releases a polypeptide.

![Protein lifecycle](/academic/bioinf-ug-101/m05/protein-lifecycle.svg)

Proteins can fold, interact with chaperones, undergo processing and modification, move between compartments, assemble into complexes and eventually be degraded. Function therefore depends on cellular history as well as amino-acid sequence.
$m05_l27_s1$,
10,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m05_l27_s2$
The learner should understand protein structure, domains and translation. Diagnostic: **If two cells contain the same protein sequence, must that protein have the same modification state, localisation and activity in both cells?** No. Cellular context can change all three.
$m05_l27_s2$,
20,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'folding-landscape','theory','Folding pathways and energy landscapes',
$m05_l27_s3$
Folding can be visualised as movement through a rugged free-energy landscape containing many conformational states. Productive folding pathways favour native or functional ensembles, while competing states can lead to kinetic traps or aggregation.

The 'funnel' metaphor is useful but should not be mistaken for a literal physical funnel.
$m05_l27_s3$,
30,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'chaperones','theory','Molecular chaperones',
$m05_l27_s4$
Chaperones assist folding by reducing inappropriate interactions, stabilising intermediates or providing protected environments.

![Chaperone-assisted folding](/academic/bioinf-ug-101/m05/chaperone-folding.svg)

They do not generally supply a separate structural blueprint; sequence and physical chemistry still constrain the fold.
$m05_l27_s4$,
40,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misfolding','theory','Misfolding and aggregation',
$m05_l27_s5$
Proteins can populate non-native conformations and form aggregates. Misfolding can arise from mutation, environmental stress, high concentration, translation errors or failure of quality-control systems.

Aggregation is therefore a systems-level phenomenon, not simply a synonym for 'bad sequence'.
$m05_l27_s5$,
50,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ptm','theory','Post-translational modification',
$m05_l27_s6$
Proteins can be chemically modified after translation.

![Post-translational modifications](/academic/bioinf-ug-101/m05/post-translational-modifications.svg)

Examples include phosphorylation, glycosylation, acetylation, methylation, lipidation and ubiquitination. PTMs can change activity, interactions, localisation, conformation or stability.
$m05_l27_s6$,
60,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'processing','theory','Proteolytic processing and maturation',
$m05_l27_s7$
Some proteins are synthesised as precursors that require cleavage to become mature. Signal peptides, propeptides and polyprotein processing are examples.

A protein sequence record may therefore represent a precursor whose mature functional product is shorter or segmented.
$m05_l27_s7$,
70,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'localisation','theory','Protein targeting and localisation',
$m05_l27_s8$
Proteins function in specific cellular environments.

![Protein localisation](/academic/bioinf-ug-101/m05/trafficking-localisation.svg)

Targeting signals and transport machinery can direct proteins to the nucleus, mitochondria, secretory pathway, membranes or other compartments. Localisation is a biological property with sequence determinants but also cellular machinery and regulation.
$m05_l27_s8$,
80,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'membrane','theory','Membrane insertion',
$m05_l27_s9$
Integral membrane proteins contain hydrophobic segments or other targeting information that interact with insertion machinery. Orientation and topology are biological features, not just consequences of counting hydrophobic residues.

Computational topology predictions should be interpreted as models with uncertainty.
$m05_l27_s9$,
90,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'degradation','theory','Regulated degradation',
$m05_l27_s10$
Protein turnover is selective and regulated.

![Regulated protein degradation](/academic/bioinf-ug-101/m05/ubiquitin-proteasome.svg)

In eukaryotes, ubiquitin-mediated proteasomal degradation is a major pathway, while lysosomal/autophagic systems handle other substrates and cellular structures. Different organisms also use distinct proteolytic systems.
$m05_l27_s10$,
100,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'half-life','application','Protein half-life and abundance',
$m05_l27_s11$
Protein abundance reflects synthesis and degradation. Even with constant synthesis, faster turnover lowers steady-state abundance.

A simplified first-order model is

$$
\frac{dP}{dt}=k_s-k_dP,
$$

with steady state $P^*=k_s/k_d$. This model is useful conceptually but real regulation can be nonlinear and compartment-specific.
$m05_l27_s11$,
110,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'quality-control','theory','Protein quality-control networks',
$m05_l27_s12$
Cells monitor folding, assembly and localisation through chaperones, proteases and compartment-specific surveillance systems. Failed maturation can lead to retention or degradation.

Quality control connects molecular biophysics to cellular homeostasis.
$m05_l27_s12$,
120,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: phosphorylation changes function',
$m05_l27_s13$
A kinase adds phosphate to a regulatory serine. The amino-acid sequence is unchanged, but charge and interaction potential change. If a database reports only the canonical sequence, the phosphorylation state must be represented as separate feature/evidence metadata.
$m05_l27_s13$,
130,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: precursor versus mature protein',
$m05_l27_s14$
A secreted protein contains an N-terminal signal peptide that is cleaved during trafficking. A mass-spectrometry peptide from the mature protein may therefore not cover the signal peptide. This is not automatically evidence that the genomic sequence lacks that region.
$m05_l27_s14$,
140,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'data-context','application','How PTMs and localisation appear in data',
$m05_l27_s15$
Proteomics can detect some PTMs directly, microscopy can support localisation, and sequence analysis can predict targeting features. These evidence layers differ in directness and resolution.

An annotation such as 'nuclear' or 'phosphorylated' should ideally retain the experiment, condition and residue/isoform context.
$m05_l27_s15$,
150,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'systems-view','application','Sequence is necessary but not sufficient',
$m05_l27_s16$
The same canonical sequence can participate in multiple proteoforms generated by PTMs, processing or alternative isoforms. Protein biology therefore extends beyond one FASTA sequence.

This distinction is foundational for interpreting proteomics and functional databases later in the curriculum.
$m05_l27_s16$,
160,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common protein-lifecycle misconceptions',
$m05_l27_s17$
Frequent errors include assuming folding is always spontaneous and unique, saying chaperones determine sequence, treating every predicted PTM as observed, assuming localisation is fixed, ignoring precursor processing and interpreting degradation as merely accidental damage.
$m05_l27_s17$,
170,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m05_l27_s18$
1. Explain how chaperones assist folding.
2. Give four PTMs and one possible consequence of each.
3. Distinguish precursor sequence from mature protein.
4. Explain how localisation affects function.
5. Use the synthesis/degradation model to predict what happens if $k_d$ increases.
$m05_l27_s18$,
180,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Protein-lifecycle mastery',
$m05_l27_s19$
Mastery means the learner can trace a polypeptide from synthesis through folding, modification, trafficking, functional state and degradation, while distinguishing sequence-derived predictions from experimentally observed protein states.
$m05_l27_s19$,
190,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m05_l27_s20$
Protein function is dynamic. Folding, chaperones, processing, PTMs, localisation, complex assembly and degradation transform the translated chain into context-dependent molecular states. Bioinformatics annotations should preserve those distinctions and their evidence.
$m05_l27_s20$,
200,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: define a proteoform record',
$m05_l27_s21$
Design a minimal data model for one proteoform: canonical accession, isoform, sequence changes, PTMs with residue coordinates, processing events, localisation, evidence source and biological condition. Identify which fields cannot be represented by a plain FASTA sequence.
$m05_l27_s21$,
210,'draft'
from _m05_lessons
where lesson_number=27;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M05 · L22 · Teaching progression',
$m05_l22_ti1$
Teach the lesson as a causal/mechanistic sequence rather than a vocabulary list; repeatedly connect molecular events to the representation an analyst would see in sequence or annotation data.

Lesson-specific focus: codon direction, frame, degeneracy, anticodon orientation and translation-table assumptions.
$m05_l22_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m05_lessons
where lesson_number=22;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M05 · L22 · Explanation variants',
$m05_l22_ti2$
Switch between molecule-level, sequence-level, diagrammatic and data-annotation explanations so learners can translate between biological mechanism and computational representation.

Lesson-specific focus: codon direction, frame, degeneracy, anticodon orientation and translation-table assumptions.
$m05_l22_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m05_lessons
where lesson_number=22;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M05 · L22 · Misconception diagnostic',
$m05_l22_ti3$
Actively test the most dangerous category errors in this lesson before adding detail; require the learner to explain why the incorrect alternative fails.

Lesson-specific focus: codon direction, frame, degeneracy, anticodon orientation and translation-table assumptions.
$m05_l22_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m05_lessons
where lesson_number=22;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M05 · L22 · Diagnostic question',
$m05_l22_ti4$
Ask the learner to solve a short novel example without prompts, then inspect whether errors arise from orientation, terminology, mechanism, evidence or coordinate interpretation.

Lesson-specific focus: codon direction, frame, degeneracy, anticodon orientation and translation-table assumptions.
$m05_l22_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m05_lessons
where lesson_number=22;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M05 · L22 · Intervention strategy',
$m05_l22_ti5$
When the learner is stuck, reduce the problem to one explicit biological object, one direction/coordinate system and one evidence claim before rebuilding the full explanation.

Lesson-specific focus: codon direction, frame, degeneracy, anticodon orientation and translation-table assumptions.
$m05_l22_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m05_lessons
where lesson_number=22;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M05 · L22 · Socratic sequence',
$m05_l22_ti6$
Use chained questions that move from what is physically present, to what molecular event occurs, to what data would be observed, to what inference is justified.

Lesson-specific focus: codon direction, frame, degeneracy, anticodon orientation and translation-table assumptions.
$m05_l22_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m05_lessons
where lesson_number=22;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M05 · L22 · Example ladder',
$m05_l22_ti7$
Progress from a clean canonical example to an edge case and then to an evidence-conflicted annotation case. Require the learner to state which assumptions changed.

Lesson-specific focus: codon direction, frame, degeneracy, anticodon orientation and translation-table assumptions.
$m05_l22_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m05_lessons
where lesson_number=22;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M05 · L22 · Mastery criterion',
$m05_l22_ti8$
Mastery requires accurate terminology, mechanistic explanation, correct interpretation of a novel example, and explicit separation of observation, prediction and biological inference.

Lesson-specific focus: codon direction, frame, degeneracy, anticodon orientation and translation-table assumptions.
$m05_l22_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m05_lessons
where lesson_number=22;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M05 · L23 · Teaching progression',
$m05_l23_ti1$
Teach the lesson as a causal/mechanistic sequence rather than a vocabulary list; repeatedly connect molecular events to the representation an analyst would see in sequence or annotation data.

Lesson-specific focus: tRNA charging, initiation, A/P/E-site logic, elongation, termination, energy use and fidelity.
$m05_l23_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m05_lessons
where lesson_number=23;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M05 · L23 · Explanation variants',
$m05_l23_ti2$
Switch between molecule-level, sequence-level, diagrammatic and data-annotation explanations so learners can translate between biological mechanism and computational representation.

Lesson-specific focus: tRNA charging, initiation, A/P/E-site logic, elongation, termination, energy use and fidelity.
$m05_l23_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m05_lessons
where lesson_number=23;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M05 · L23 · Misconception diagnostic',
$m05_l23_ti3$
Actively test the most dangerous category errors in this lesson before adding detail; require the learner to explain why the incorrect alternative fails.

Lesson-specific focus: tRNA charging, initiation, A/P/E-site logic, elongation, termination, energy use and fidelity.
$m05_l23_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m05_lessons
where lesson_number=23;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M05 · L23 · Diagnostic question',
$m05_l23_ti4$
Ask the learner to solve a short novel example without prompts, then inspect whether errors arise from orientation, terminology, mechanism, evidence or coordinate interpretation.

Lesson-specific focus: tRNA charging, initiation, A/P/E-site logic, elongation, termination, energy use and fidelity.
$m05_l23_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m05_lessons
where lesson_number=23;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M05 · L23 · Intervention strategy',
$m05_l23_ti5$
When the learner is stuck, reduce the problem to one explicit biological object, one direction/coordinate system and one evidence claim before rebuilding the full explanation.

Lesson-specific focus: tRNA charging, initiation, A/P/E-site logic, elongation, termination, energy use and fidelity.
$m05_l23_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m05_lessons
where lesson_number=23;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M05 · L23 · Socratic sequence',
$m05_l23_ti6$
Use chained questions that move from what is physically present, to what molecular event occurs, to what data would be observed, to what inference is justified.

Lesson-specific focus: tRNA charging, initiation, A/P/E-site logic, elongation, termination, energy use and fidelity.
$m05_l23_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m05_lessons
where lesson_number=23;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M05 · L23 · Example ladder',
$m05_l23_ti7$
Progress from a clean canonical example to an edge case and then to an evidence-conflicted annotation case. Require the learner to state which assumptions changed.

Lesson-specific focus: tRNA charging, initiation, A/P/E-site logic, elongation, termination, energy use and fidelity.
$m05_l23_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m05_lessons
where lesson_number=23;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M05 · L23 · Mastery criterion',
$m05_l23_ti8$
Mastery requires accurate terminology, mechanistic explanation, correct interpretation of a novel example, and explicit separation of observation, prediction and biological inference.

Lesson-specific focus: tRNA charging, initiation, A/P/E-site logic, elongation, termination, energy use and fidelity.
$m05_l23_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m05_lessons
where lesson_number=23;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M05 · L24 · Teaching progression',
$m05_l24_ti1$
Teach the lesson as a causal/mechanistic sequence rather than a vocabulary list; repeatedly connect molecular events to the representation an analyst would see in sequence or annotation data.

Lesson-specific focus: strand, reverse complement, reading frame, ORF/CDS distinction, frameshifts and coding-annotation evidence.
$m05_l24_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m05_lessons
where lesson_number=24;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M05 · L24 · Explanation variants',
$m05_l24_ti2$
Switch between molecule-level, sequence-level, diagrammatic and data-annotation explanations so learners can translate between biological mechanism and computational representation.

Lesson-specific focus: strand, reverse complement, reading frame, ORF/CDS distinction, frameshifts and coding-annotation evidence.
$m05_l24_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m05_lessons
where lesson_number=24;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M05 · L24 · Misconception diagnostic',
$m05_l24_ti3$
Actively test the most dangerous category errors in this lesson before adding detail; require the learner to explain why the incorrect alternative fails.

Lesson-specific focus: strand, reverse complement, reading frame, ORF/CDS distinction, frameshifts and coding-annotation evidence.
$m05_l24_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m05_lessons
where lesson_number=24;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M05 · L24 · Diagnostic question',
$m05_l24_ti4$
Ask the learner to solve a short novel example without prompts, then inspect whether errors arise from orientation, terminology, mechanism, evidence or coordinate interpretation.

Lesson-specific focus: strand, reverse complement, reading frame, ORF/CDS distinction, frameshifts and coding-annotation evidence.
$m05_l24_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m05_lessons
where lesson_number=24;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M05 · L24 · Intervention strategy',
$m05_l24_ti5$
When the learner is stuck, reduce the problem to one explicit biological object, one direction/coordinate system and one evidence claim before rebuilding the full explanation.

Lesson-specific focus: strand, reverse complement, reading frame, ORF/CDS distinction, frameshifts and coding-annotation evidence.
$m05_l24_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m05_lessons
where lesson_number=24;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M05 · L24 · Socratic sequence',
$m05_l24_ti6$
Use chained questions that move from what is physically present, to what molecular event occurs, to what data would be observed, to what inference is justified.

Lesson-specific focus: strand, reverse complement, reading frame, ORF/CDS distinction, frameshifts and coding-annotation evidence.
$m05_l24_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m05_lessons
where lesson_number=24;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M05 · L24 · Example ladder',
$m05_l24_ti7$
Progress from a clean canonical example to an edge case and then to an evidence-conflicted annotation case. Require the learner to state which assumptions changed.

Lesson-specific focus: strand, reverse complement, reading frame, ORF/CDS distinction, frameshifts and coding-annotation evidence.
$m05_l24_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m05_lessons
where lesson_number=24;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M05 · L24 · Mastery criterion',
$m05_l24_ti8$
Mastery requires accurate terminology, mechanistic explanation, correct interpretation of a novel example, and explicit separation of observation, prediction and biological inference.

Lesson-specific focus: strand, reverse complement, reading frame, ORF/CDS distinction, frameshifts and coding-annotation evidence.
$m05_l24_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m05_lessons
where lesson_number=24;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M05 · L25 · Teaching progression',
$m05_l25_ti1$
Teach the lesson as a causal/mechanistic sequence rather than a vocabulary list; repeatedly connect molecular events to the representation an analyst would see in sequence or annotation data.

Lesson-specific focus: sequence/backbone chemistry, secondary/tertiary/quaternary structure, forces, dynamics, disorder and evidence.
$m05_l25_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m05_lessons
where lesson_number=25;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M05 · L25 · Explanation variants',
$m05_l25_ti2$
Switch between molecule-level, sequence-level, diagrammatic and data-annotation explanations so learners can translate between biological mechanism and computational representation.

Lesson-specific focus: sequence/backbone chemistry, secondary/tertiary/quaternary structure, forces, dynamics, disorder and evidence.
$m05_l25_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m05_lessons
where lesson_number=25;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M05 · L25 · Misconception diagnostic',
$m05_l25_ti3$
Actively test the most dangerous category errors in this lesson before adding detail; require the learner to explain why the incorrect alternative fails.

Lesson-specific focus: sequence/backbone chemistry, secondary/tertiary/quaternary structure, forces, dynamics, disorder and evidence.
$m05_l25_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m05_lessons
where lesson_number=25;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M05 · L25 · Diagnostic question',
$m05_l25_ti4$
Ask the learner to solve a short novel example without prompts, then inspect whether errors arise from orientation, terminology, mechanism, evidence or coordinate interpretation.

Lesson-specific focus: sequence/backbone chemistry, secondary/tertiary/quaternary structure, forces, dynamics, disorder and evidence.
$m05_l25_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m05_lessons
where lesson_number=25;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M05 · L25 · Intervention strategy',
$m05_l25_ti5$
When the learner is stuck, reduce the problem to one explicit biological object, one direction/coordinate system and one evidence claim before rebuilding the full explanation.

Lesson-specific focus: sequence/backbone chemistry, secondary/tertiary/quaternary structure, forces, dynamics, disorder and evidence.
$m05_l25_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m05_lessons
where lesson_number=25;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M05 · L25 · Socratic sequence',
$m05_l25_ti6$
Use chained questions that move from what is physically present, to what molecular event occurs, to what data would be observed, to what inference is justified.

Lesson-specific focus: sequence/backbone chemistry, secondary/tertiary/quaternary structure, forces, dynamics, disorder and evidence.
$m05_l25_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m05_lessons
where lesson_number=25;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M05 · L25 · Example ladder',
$m05_l25_ti7$
Progress from a clean canonical example to an edge case and then to an evidence-conflicted annotation case. Require the learner to state which assumptions changed.

Lesson-specific focus: sequence/backbone chemistry, secondary/tertiary/quaternary structure, forces, dynamics, disorder and evidence.
$m05_l25_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m05_lessons
where lesson_number=25;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M05 · L25 · Mastery criterion',
$m05_l25_ti8$
Mastery requires accurate terminology, mechanistic explanation, correct interpretation of a novel example, and explicit separation of observation, prediction and biological inference.

Lesson-specific focus: sequence/backbone chemistry, secondary/tertiary/quaternary structure, forces, dynamics, disorder and evidence.
$m05_l25_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m05_lessons
where lesson_number=25;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M05 · L26 · Teaching progression',
$m05_l26_ti1$
Teach the lesson as a causal/mechanistic sequence rather than a vocabulary list; repeatedly connect molecular events to the representation an analyst would see in sequence or annotation data.

Lesson-specific focus: domain/motif/site distinctions, modular architecture, false-positive motifs and evidence-weighted functional annotation.
$m05_l26_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m05_lessons
where lesson_number=26;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M05 · L26 · Explanation variants',
$m05_l26_ti2$
Switch between molecule-level, sequence-level, diagrammatic and data-annotation explanations so learners can translate between biological mechanism and computational representation.

Lesson-specific focus: domain/motif/site distinctions, modular architecture, false-positive motifs and evidence-weighted functional annotation.
$m05_l26_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m05_lessons
where lesson_number=26;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M05 · L26 · Misconception diagnostic',
$m05_l26_ti3$
Actively test the most dangerous category errors in this lesson before adding detail; require the learner to explain why the incorrect alternative fails.

Lesson-specific focus: domain/motif/site distinctions, modular architecture, false-positive motifs and evidence-weighted functional annotation.
$m05_l26_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m05_lessons
where lesson_number=26;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M05 · L26 · Diagnostic question',
$m05_l26_ti4$
Ask the learner to solve a short novel example without prompts, then inspect whether errors arise from orientation, terminology, mechanism, evidence or coordinate interpretation.

Lesson-specific focus: domain/motif/site distinctions, modular architecture, false-positive motifs and evidence-weighted functional annotation.
$m05_l26_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m05_lessons
where lesson_number=26;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M05 · L26 · Intervention strategy',
$m05_l26_ti5$
When the learner is stuck, reduce the problem to one explicit biological object, one direction/coordinate system and one evidence claim before rebuilding the full explanation.

Lesson-specific focus: domain/motif/site distinctions, modular architecture, false-positive motifs and evidence-weighted functional annotation.
$m05_l26_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m05_lessons
where lesson_number=26;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M05 · L26 · Socratic sequence',
$m05_l26_ti6$
Use chained questions that move from what is physically present, to what molecular event occurs, to what data would be observed, to what inference is justified.

Lesson-specific focus: domain/motif/site distinctions, modular architecture, false-positive motifs and evidence-weighted functional annotation.
$m05_l26_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m05_lessons
where lesson_number=26;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M05 · L26 · Example ladder',
$m05_l26_ti7$
Progress from a clean canonical example to an edge case and then to an evidence-conflicted annotation case. Require the learner to state which assumptions changed.

Lesson-specific focus: domain/motif/site distinctions, modular architecture, false-positive motifs and evidence-weighted functional annotation.
$m05_l26_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m05_lessons
where lesson_number=26;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M05 · L26 · Mastery criterion',
$m05_l26_ti8$
Mastery requires accurate terminology, mechanistic explanation, correct interpretation of a novel example, and explicit separation of observation, prediction and biological inference.

Lesson-specific focus: domain/motif/site distinctions, modular architecture, false-positive motifs and evidence-weighted functional annotation.
$m05_l26_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m05_lessons
where lesson_number=26;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M05 · L27 · Teaching progression',
$m05_l27_ti1$
Teach the lesson as a causal/mechanistic sequence rather than a vocabulary list; repeatedly connect molecular events to the representation an analyst would see in sequence or annotation data.

Lesson-specific focus: folding, chaperones, PTMs, processing, localisation, turnover, proteoforms and evidence provenance.
$m05_l27_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m05_lessons
where lesson_number=27;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M05 · L27 · Explanation variants',
$m05_l27_ti2$
Switch between molecule-level, sequence-level, diagrammatic and data-annotation explanations so learners can translate between biological mechanism and computational representation.

Lesson-specific focus: folding, chaperones, PTMs, processing, localisation, turnover, proteoforms and evidence provenance.
$m05_l27_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m05_lessons
where lesson_number=27;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M05 · L27 · Misconception diagnostic',
$m05_l27_ti3$
Actively test the most dangerous category errors in this lesson before adding detail; require the learner to explain why the incorrect alternative fails.

Lesson-specific focus: folding, chaperones, PTMs, processing, localisation, turnover, proteoforms and evidence provenance.
$m05_l27_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m05_lessons
where lesson_number=27;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M05 · L27 · Diagnostic question',
$m05_l27_ti4$
Ask the learner to solve a short novel example without prompts, then inspect whether errors arise from orientation, terminology, mechanism, evidence or coordinate interpretation.

Lesson-specific focus: folding, chaperones, PTMs, processing, localisation, turnover, proteoforms and evidence provenance.
$m05_l27_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m05_lessons
where lesson_number=27;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M05 · L27 · Intervention strategy',
$m05_l27_ti5$
When the learner is stuck, reduce the problem to one explicit biological object, one direction/coordinate system and one evidence claim before rebuilding the full explanation.

Lesson-specific focus: folding, chaperones, PTMs, processing, localisation, turnover, proteoforms and evidence provenance.
$m05_l27_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m05_lessons
where lesson_number=27;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M05 · L27 · Socratic sequence',
$m05_l27_ti6$
Use chained questions that move from what is physically present, to what molecular event occurs, to what data would be observed, to what inference is justified.

Lesson-specific focus: folding, chaperones, PTMs, processing, localisation, turnover, proteoforms and evidence provenance.
$m05_l27_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m05_lessons
where lesson_number=27;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M05 · L27 · Example ladder',
$m05_l27_ti7$
Progress from a clean canonical example to an edge case and then to an evidence-conflicted annotation case. Require the learner to state which assumptions changed.

Lesson-specific focus: folding, chaperones, PTMs, processing, localisation, turnover, proteoforms and evidence provenance.
$m05_l27_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m05_lessons
where lesson_number=27;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M05 · L27 · Mastery criterion',
$m05_l27_ti8$
Mastery requires accurate terminology, mechanistic explanation, correct interpretation of a novel example, and explicit separation of observation, prediction and biological inference.

Lesson-specific focus: folding, chaperones, PTMs, processing, localisation, turnover, proteoforms and evidence provenance.
$m05_l27_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m05_lessons
where lesson_number=27;


do $verify$
declare
  r record;
  v_non_draft int;
  v_total_sections int;
  v_total_ti int;
begin
  for r in
    select l.lesson_number,
           count(distinct s.id) as sections,
           count(distinct ti.id) filter(where ti.title like 'M05 ·%') as ti
    from _m05_lessons l
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    group by l.lesson_number
    order by l.lesson_number
  loop
    if r.sections<>21 or r.ti<>8 then
      raise exception 'M05 verification failed at lesson %: sections=%, ti=%',
        r.lesson_number,r.sections,r.ti;
    end if;
  end loop;

  select count(*) into v_total_sections
  from public.academic_lesson_sections
  where lesson_id in (select id from _m05_lessons);

  select count(*) into v_total_ti
  from public.academic_teaching_intelligence
  where lesson_id in (select id from _m05_lessons)
    and title like 'M05 ·%';

  if v_total_sections<>126 or v_total_ti<>48 then
    raise exception 'M05 total verification failed: sections=%, ti=%',
      v_total_sections,v_total_ti;
  end if;

  select count(*) into v_non_draft
  from (
    select lifecycle_status
    from public.academic_lesson_sections
    where lesson_id in (select id from _m05_lessons)
    union all
    select lifecycle_status
    from public.academic_teaching_intelligence
    where lesson_id in (select id from _m05_lessons)
      and title like 'M05 ·%'
  ) x
  where lifecycle_status<>'draft';

  if v_non_draft<>0 then
    raise exception 'M05 lifecycle verification failed: non-draft rows=%',v_non_draft;
  end if;
end;
$verify$;

commit;
