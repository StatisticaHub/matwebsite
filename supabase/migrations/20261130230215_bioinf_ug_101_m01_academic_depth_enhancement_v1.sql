begin;

-- BIOINF-UG-101 M01 academic depth enhancement v1
-- Expands existing L4/L5 sections in place; no architecture, count, visual or lifecycle changes.

do $preflight$
declare
  v_course integer;
  v_l4 integer;
  v_l5 integer;
begin
  select count(*) into v_course from public.academic_courses where id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and code='BIOINF-UG-101' and lifecycle_status='draft';
  if v_course <> 1 then raise exception 'BIOINF-UG-101 draft course not found'; end if;

  select count(*) into v_l4
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4;
  select count(*) into v_l5
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5;
  if v_l4 <> 16 or v_l5 <> 18 then
    raise exception 'Unexpected M01 section counts before enhancement: L4=%, L5=%',v_l4,v_l5;
  end if;
end;
$preflight$;

-- L4 / sort 20
update public.academic_lesson_sections s
set body=$bioinfdepth1$A **nucleoside** consists of a nitrogenous base covalently linked to a pentose sugar. A **nucleotide** is the corresponding nucleoside with one or more phosphate groups attached. This distinction is chemically important because the phosphate groups contribute charge, participate in polymer formation and make nucleotides suitable as both structural units and activated metabolic intermediates.

For DNA, the sugar is **2-deoxyribose**; for RNA, it is **ribose**, which contains a hydroxyl group at the 2′ carbon. That single chemical difference affects molecular stability, folding and susceptibility to hydrolysis.

The major bases are divided into two structural families:

- **purines:** adenine (A) and guanine (G);
- **pyrimidines:** cytosine (C), thymine (T) and uracil (U).

DNA principally uses A, C, G and T; RNA principally uses A, C, G and U.

The computational symbols used in sequence files are therefore abbreviations for chemically distinct molecules. A letter such as `G` is not merely a character: it represents a guanine-containing nucleotide whose hydrogen-bonding pattern, stacking behaviour and tautomeric possibilities contribute to molecular recognition.

![Nucleotide anatomy](/academic/bioinf-ug-101/m01/nucleotide-anatomy.svg)$bioinfdepth1$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=20
  and s.lifecycle_status='draft';

-- L4 / sort 40
update public.academic_lesson_sections s
set body=$bioinfdepth2$Nucleotides are joined through **phosphodiester bonds** that connect the 3′ hydroxyl of one sugar to the 5′ phosphate of the next. Repetition of this linkage creates the sugar–phosphate backbone of DNA and RNA.

Because the two ends of the polymer are chemically different, nucleic-acid strands have directionality. By convention, sequences are written

$$
5' \rightarrow 3'.
$$

Directionality is not cosmetic. DNA polymerases extend a growing strand at its 3′ hydroxyl, RNA polymerases synthesise RNA in the 5′→3′ direction, and many bioinformatics operations depend on knowing which strand and orientation a sequence represents.

For a double-stranded DNA molecule, the two strands are **antiparallel**. If one strand is written 5′→3′ from left to right, its partner runs 3′→5′ in that same physical direction.

A sequence should therefore never be reversed casually. Depending on the task, the biologically corresponding representation may require the **reverse complement**, not merely the reverse string.

![DNA directionality](/academic/bioinf-ug-101/m01/dna-directionality.svg)$bioinfdepth2$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=40
  and s.lifecycle_status='draft';

-- L4 / sort 50
update public.academic_lesson_sections s
set body=$bioinfdepth3$The amino acids used to build proteins share a common structural plan. Each contains an alpha carbon bonded to an amino group, a carboxyl group, a hydrogen atom and a variable side chain, usually denoted $R$.

A simplified neutral representation is

$$
NH_2-CH(R)-COOH.
$$

Near physiological pH, the backbone is usually ionised, so the amino group is commonly protonated and the carboxyl group deprotonated. Many side chains can also gain or lose protons depending on their $pK_a$ values and local environment.

The $R$ group is what gives each amino acid much of its chemical identity. Side chains differ in charge, polarity, hydrophobicity, aromaticity, size, conformational freedom and capacity to form hydrogen bonds or covalent links.

These differences make an amino-acid sequence chemically informative. Replacing one residue with another can preserve overall size yet change charge, remove a hydrogen-bond donor, create steric crowding or alter flexibility. Sequence variation therefore becomes biologically meaningful through side-chain chemistry.$bioinfdepth3$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=50
  and s.lifecycle_status='draft';

-- L4 / sort 70
update public.academic_lesson_sections s
set body=$bioinfdepth4$Amino acids are joined by **peptide bonds** formed between the carboxyl group of one amino acid and the amino group of the next. Repeated peptide-bond formation creates a polypeptide backbone.

Protein sequences are written from the **amino terminus (N-terminus)** toward the **carboxyl terminus (C-terminus)**:

$$
N \rightarrow C.
$$

The peptide bond has partial double-bond character because electrons are delocalised across the bond. This restricts rotation and contributes to the geometry of the protein backbone. Much of protein conformational freedom therefore comes from rotation around adjacent backbone bonds rather than unrestricted rotation of the peptide bond itself.

Directionality matters computationally because residue numbers, motifs, signal peptides and catalytic sites are interpreted relative to the N→C sequence. A motif near the N-terminus may have a completely different biological role from the same short pattern appearing near the C-terminus.

Primary sequence is thus both an ordered digital representation and the chemical starting point for higher-order protein structure.$bioinfdepth4$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=70
  and s.lifecycle_status='draft';

-- L4 / sort 80
update public.academic_lesson_sections s
set body=$bioinfdepth5$A one-character substitution in a protein sequence can alter several molecular properties simultaneously. Useful questions include:

1. Did the residue's **charge** change?
2. Did **polarity or hydrophobicity** change?
3. Did side-chain **size or shape** change?
4. Was a hydrogen-bond donor or acceptor lost?
5. Was conformational flexibility changed?
6. Is the position located in a buried core, membrane segment, active site or interaction interface?

For example, replacing a charged residue on a solvent-exposed surface may be tolerated, whereas the same chemical change in an enzyme active site may disrupt catalysis.

The correct reasoning chain is

$$
\text{sequence change}
\rightarrow
\text{chemical change}
\rightarrow
\text{interaction change}
\rightarrow
\text{structural or functional consequence}.
$$

This is a hypothesis-generating framework, not proof. Bioinformatics predictions about variant effects must ultimately be interpreted in structural, evolutionary and experimental context.$bioinfdepth5$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=80
  and s.lifecycle_status='draft';

-- L4 / sort 100
update public.academic_lesson_sections s
set body=$bioinfdepth6$Carbohydrates include monosaccharides, oligosaccharides and polysaccharides. They are often introduced only as energy-storage molecules, but their biological roles are much broader.

Monosaccharides can be linked through **glycosidic bonds**. Different linkage positions and stereochemistry produce polymers with very different physical and biological properties. Glycogen and starch are efficient energy stores, whereas cellulose has a structural role because its linkage geometry produces extended fibres.

Carbohydrates also occur covalently attached to proteins and lipids. **Glycosylation** can influence protein folding, trafficking, stability, immune recognition and cell–cell interactions.

Unlike DNA and proteins, carbohydrate structures are not naturally represented by one simple universal linear alphabet because branching and linkage geometry matter. This contrast is useful for bioinformatics: the ease with which a molecule is encoded as a string depends on its molecular architecture.$bioinfdepth6$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=100
  and s.lifecycle_status='draft';

-- L4 / sort 110
update public.academic_lesson_sections s
set body=$bioinfdepth7$A sequence can be summarised by the frequencies of its symbols. For a sequence of total length $L$, if symbol $i$ occurs $n_i$ times, its observed proportion is

$$
p_i=\frac{n_i}{L}.
$$

For DNA, a common summary is GC percentage:

$$
GC\%=100\times\frac{n_G+n_C}{L}.
$$

These quantities are **descriptive statistics of a sequence representation**. They do not, by themselves, identify biological function or mechanism.

Composition can nevertheless be informative. Different organisms, genome regions and sequence classes may have characteristic nucleotide composition; codon usage can differ among genes or species; and amino-acid composition can reflect structural or localisation constraints.

Interpretation must always consider sequence length and sampling context. A GC percentage estimated from a 20-base fragment is much less informative about a whole genome than the same calculation performed over millions of bases.$bioinfdepth7$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=110
  and s.lifecycle_status='draft';

-- L4 / sort 120
update public.academic_lesson_sections s
set body=$bioinfdepth8$Consider the DNA sequence

`ATGCGCGTAA`

Its length is $L=10$. It contains three G bases and three C bases, therefore

$$
GC\%
=
100\times\frac{3+3}{10}
=
60\%.
$$

The arithmetic is exact for this ten-base string, but the biological interpretation is limited.

A value of 60% does **not** establish that the sequence is a gene, identify its organism, demonstrate high expression or prove unusually high thermal stability. Those claims require additional context.

Now compare two sequences:

- Sequence A: 6 GC bases out of 10 → 60%;
- Sequence B: 600,000 GC bases out of 1,000,000 → 60%.

The numerical percentage is identical, but the amount of information supporting a broader compositional conclusion differs dramatically. This illustrates a recurring bioinformatics principle: a summary statistic must be interpreted together with the amount and provenance of data used to compute it.$bioinfdepth8$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=120
  and s.lifecycle_status='draft';

-- L4 / sort 150
update public.academic_lesson_sections s
set body=$bioinfdepth9$A student has mastered this lesson when they can move fluently between **symbolic sequence notation and molecular chemistry**.

They should be able to:

- distinguish nucleoside, nucleotide, base, sugar and phosphate;
- explain why 5′→3′ nucleic-acid directionality matters;
- explain N→C protein directionality;
- connect amino-acid substitutions to changes in charge, polarity, size or interaction potential;
- explain why phospholipids form bilayers in water;
- describe major biological roles of carbohydrates;
- calculate and interpret sequence composition without overclaiming biological meaning.

A distinction-level response does more than provide definitions. It explains how molecular structure constrains what can be inferred from sequence data.$bioinfdepth9$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=150
  and s.lifecycle_status='draft';

-- L4 / sort 160
update public.academic_lesson_sections s
set body=$bioinfdepth10$This lesson connected the major biomolecular classes to the computational representations used in bioinformatics.

Nucleotides form directional nucleic-acid polymers; amino acids form directional polypeptides whose sequence encodes chemical possibilities for folding and interaction. Lipids create membranes through amphipathic organisation, while carbohydrates contribute to energy storage, structure, recognition and molecular modification.

The central lesson is that a sequence alphabet is chemically meaningful. `A`, `G`, `Lys` or `Val` are not abstract labels detached from biology: each represents a molecule with physical properties that can influence structure, stability and function.

This bridge from symbol to molecule is essential before later courses introduce alignment, variant interpretation, genomics or protein bioinformatics.$bioinfdepth10$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=4
  and s.sort_order=160
  and s.lifecycle_status='draft';

-- L5 / sort 20
update public.academic_lesson_sections s
set body=$bioinfdepth11$**DNA replication** copies genomic DNA so sequence information can be transmitted when cells divide. The detailed machinery will be studied in M03, but several conceptual points belong here.

Replication uses existing DNA strands as templates and produces new complementary DNA strands. The process is therefore information-preserving at the sequence level, subject to occasional errors and repair.

Replication differs fundamentally from gene expression. A cell generally copies its genome because it is preparing to divide; it transcribes only selected genomic regions according to cell type, developmental state and environmental context.

This distinction prevents a common mistake: the presence of a DNA sequence in the genome does not imply that it is actively expressed. Replication answers the question “how is genomic information copied?” whereas transcription answers “which genomic information is being used to produce RNA under these conditions?”$bioinfdepth11$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=20
  and s.lifecycle_status='draft';

-- L5 / sort 30
update public.academic_lesson_sections s
set body=$bioinfdepth12$**Transcription** is the synthesis of RNA using DNA as a template. RNA polymerase binds appropriate genomic regions, locally exposes the DNA template and synthesises RNA in the 5′→3′ direction.

Only particular regions are transcribed, and transcription is regulated. Therefore two cells with nearly identical genomes can have very different RNA populations.

The immediate transcription product is not always the final functional RNA. In eukaryotes, primary transcripts can be processed extensively before reaching their mature form.

For bioinformatics, transcription creates an important representational distinction:

$$
\text{genomic sequence}
\neq
\text{transcribed RNA population}.
$$

A DNA-sequencing experiment asks what sequence is present in the genome; an RNA-sequencing experiment asks which RNA-derived molecules were represented in the sampled RNA population. These are related but biologically different measurements.$bioinfdepth12$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=30
  and s.lifecycle_status='draft';

-- L5 / sort 50
update public.academic_lesson_sections s
set body=$bioinfdepth13$Eukaryotic messenger-RNA precursors undergo multiple processing steps before becoming mature transcripts.

Major processes include:

- addition of a **5′ cap**, which contributes to RNA stability, export and translation initiation;
- **splicing**, in which introns are removed and exons joined;
- **3′ cleavage and polyadenylation**, which produces a poly(A) tail associated with stability, export and translation;
- quality-control processes that determine whether a transcript is retained, degraded or exported.

These transformations mean that genomic DNA and mature messenger RNA are not identical sequence objects. A genomic region can contain introns that are absent from the mature transcript.

This distinction directly affects bioinformatics. Genomic coordinates, transcript coordinates and coding-sequence coordinates refer to different representations of related biological information. Later transcriptomics and sequence-analysis workflows rely on keeping these coordinate systems conceptually separate.$bioinfdepth13$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=50
  and s.lifecycle_status='draft';

-- L5 / sort 70
update public.academic_lesson_sections s
set body=$bioinfdepth14$The genetic code maps nucleotide triplets in messenger RNA to amino acids. Each triplet is a **codon**.

Because four RNA bases can occupy three positions, there are

$$
4^3=64
$$

possible codons. Most specify amino acids; others function as translation termination signals.

The code is **degenerate**, meaning that several codons can specify the same amino acid. Degeneracy reduces the number of amino-acid changes produced by some nucleotide substitutions, but it does not imply that synonymous substitutions are always biologically neutral.

Codons exist within a reading frame. A triplet such as `AUG` has meaning as a codon only when the sequence is interpreted in the appropriate orientation and frame.

The genetic code therefore links two different molecular alphabets: nucleotide sequence and amino-acid sequence. Translation is the process that makes that mapping operational inside the cell.$bioinfdepth14$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=70
  and s.lifecycle_status='draft';

-- L5 / sort 80
update public.academic_lesson_sections s
set body=$bioinfdepth15$A nucleotide sequence can be partitioned into triplets in different **reading frames**. If a sequence is read from its first base, codons are grouped one way; beginning at the second or third base gives different triplet groupings.

For a chosen frame, a sequence of length $N$ contains approximately

$$
\left\lfloor\frac{N}{3}\right\rfloor
$$

complete triplets, ignoring any incomplete bases at the end.

For double-stranded DNA, candidate coding frames can occur on both strands. This is why strand orientation is inseparable from coding-sequence interpretation.

An **open reading frame (ORF)** is a stretch of sequence that could encode a peptide under a defined set of rules, typically because it lacks an in-frame stop codon over some region. An ORF is not automatically a validated **coding sequence (CDS)**.

Evidence for genuine protein coding can include transcript support, start-site context, conservation, protein detection, annotation and experimental validation. Computational possibility is therefore weaker than biological confirmation.$bioinfdepth15$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=80
  and s.lifecycle_status='draft';

-- L5 / sort 90
update public.academic_lesson_sections s
set body=$bioinfdepth16$**Translation** converts information encoded in messenger RNA into an amino-acid polymer.

A ribosome moves along the messenger RNA in the 5′→3′ direction and interprets codons. Transfer RNAs carry amino acids and recognise codons through complementary anticodon interactions. Aminoacyl-tRNA synthetases attach the appropriate amino acid to each tRNA, creating a crucial molecular link between nucleotide recognition and amino-acid identity.

Translation proceeds through initiation, elongation and termination. During elongation, peptide bonds are formed as the polypeptide extends from the N-terminus toward the C-terminus.

The newly synthesised polypeptide is not necessarily a fully functional protein. Folding, cleavage, chemical modification, localisation and interaction with other molecules can all be required afterward.

Thus,

$$
\text{translation}
\neq
\text{complete protein function}.
$$

This distinction helps explain why similar RNA abundance can coexist with different protein activity.$bioinfdepth16$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=90
  and s.lifecycle_status='draft';

-- L5 / sort 100
update public.academic_lesson_sections s
set body=$bioinfdepth17$RNA is not merely an intermediate messenger between DNA and protein. Many functional RNAs are not translated.

Examples include:

- **ribosomal RNA (rRNA)**, a structural and catalytic component of ribosomes;
- **transfer RNA (tRNA)**, which links codons to amino acids during translation;
- **microRNA (miRNA)**, which participates in post-transcriptional regulation;
- **long non-coding RNA (lncRNA)**, a broad class with diverse regulatory and structural roles;
- other small and specialised RNAs involved in RNA processing, genome defence and regulation.

The category “non-coding RNA” does not imply “non-functional RNA.” It means that the principal biological role of the RNA is not to serve as a template for conventional protein synthesis.

This matters for annotation: detecting an RNA transcript does not justify assuming that it encodes a protein. Coding potential is a biological property that must be supported by additional evidence.$bioinfdepth17$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=100
  and s.lifecycle_status='draft';

-- L5 / sort 130
update public.academic_lesson_sections s
set body=$bioinfdepth18$Suppose genomic sequencing identifies a coding variant in gene X. RNA sequencing shows no clear change in transcript abundance, but an activity assay shows reduced protein function.

These observations are compatible with several mechanisms:

1. the variant changes an amino acid required for catalysis;
2. the substitution destabilises protein folding;
3. protein degradation increases while RNA abundance remains stable;
4. localisation is disrupted;
5. a protein–protein or protein–ligand interaction is weakened;
6. a post-translational modification site is altered.

The key reasoning step is to avoid treating unchanged RNA as evidence that the variant is biologically irrelevant.

The observations constrain the hypothesis space: they provide less support for a mechanism that acts mainly by reducing transcript abundance, but they remain compatible with mechanisms operating during or after translation.

A strong analysis states which molecular layer was measured and which proposed mechanism remains inferential.$bioinfdepth18$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=130
  and s.lifecycle_status='draft';

-- L5 / sort 140
update public.academic_lesson_sections s
set body=$bioinfdepth19$Messenger-RNA abundance and protein abundance are related, but they are not interchangeable measurements.

Imagine two samples with similar messenger-RNA abundance for gene Y. Sample B nevertheless contains substantially less protein Y.

Possible explanations include reduced translation efficiency, faster protein degradation, altered protein processing, sequestration, localisation differences or technical differences in the protein assay.

The reverse pattern is also possible: RNA abundance can decrease while a stable protein persists.

Therefore the statement

> “gene Y expression is unchanged”

is ambiguous unless the measured layer is specified. A more precise description is

> “messenger-RNA abundance for gene Y is similar between the two samples.”

Bioinformatics becomes more reliable when molecular layers are named explicitly rather than collapsed into the general word “expression.”$bioinfdepth19$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=140
  and s.lifecycle_status='draft';

-- L5 / sort 150
update public.academic_lesson_sections s
set body=$bioinfdepth20$Common errors in reasoning about information flow include:

- **“One gene produces one protein.”** Alternative transcription, RNA processing and isoform production make this too simple.
- **“Every RNA molecule is translated.”** Many RNAs have structural, catalytic or regulatory roles.
- **“More RNA means proportionally more protein.”** Translation and protein turnover introduce additional regulation.
- **“A DNA variant must change RNA abundance to be functional.”** Many variants act through protein sequence, folding, localisation or regulation at other levels.
- **“A long ORF proves protein coding.”** Computational coding potential is not equivalent to experimental validation.
- **“The central dogma forbids RNA→DNA.”** Reverse transcription is a well-established route of sequence-information transfer.

The corrective habit is to ask: **what molecule was measured, what transformation connects it to the next layer, and which step is directly observed rather than inferred?**$bioinfdepth20$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=150
  and s.lifecycle_status='draft';

-- L5 / sort 170
update public.academic_lesson_sections s
set body=$bioinfdepth21$A student has mastered this lesson when they can construct and explain an expanded map of molecular information flow that includes:

- DNA replication;
- transcription;
- RNA processing;
- alternative splicing;
- translation;
- non-coding RNA;
- reverse transcription;
- distinct DNA, RNA and protein measurement layers.

They should be able to take a real experimental result and label each statement as direct observation, annotation or inference.

For example, if a DNA variant is observed, RNA abundance is unchanged and protein activity is reduced, the learner should be able to propose plausible protein-level mechanisms without claiming that any one mechanism has been proven.

Distinction-level mastery requires careful separation of **sequence information**, **molecular abundance**, **molecular activity** and **biological phenotype**.$bioinfdepth21$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=170
  and s.lifecycle_status='draft';

-- L5 / sort 180
update public.academic_lesson_sections s
set body=$bioinfdepth22$Molecular information flow is best understood as a network of transformations rather than a single slogan.

DNA can be replicated; selected DNA regions are transcribed; RNA can be processed into alternative mature forms; some RNAs are translated into proteins; many RNAs are functional without being translated; and reverse transcription provides an RNA→DNA route of sequence-information transfer.

Each molecular layer can be measured using different technologies, and measurements at one layer do not automatically determine the state of another.

The central discipline established in M01 is therefore preserved here:

$$
\text{biological molecule}
\rightarrow
\text{molecular process}
\rightarrow
\text{measurement}
\rightarrow
\text{representation}
\rightarrow
\text{interpretation}.
$$

That framework prepares the learner for later genomics, transcriptomics and sequence-analysis courses without confusing computational representations with the underlying biology.$bioinfdepth22$
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where s.lesson_id=l.id
  and m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M01'
  and l.lesson_number=5
  and s.sort_order=180
  and s.lifecycle_status='draft';

do $verify$
declare
  v_l4 integer;
  v_l5 integer;
  v_l4_chars bigint;
  v_l5_chars bigint;
  v_bad_math integer;
  v_non_draft integer;
  v_visual_refs integer;
begin
  select count(*), sum(length(trim(s.body))) into v_l4,v_l4_chars
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=4;

  select count(*), sum(length(trim(s.body))) into v_l5,v_l5_chars
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and l.lesson_number=5;

  select count(*) into v_bad_math
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01'
    and (position('\(' in s.body)>0 or position('\)' in s.body)>0 or position('\[' in s.body)>0 or position('\]' in s.body)>0);

  select count(*) into v_non_draft
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01' and s.lifecycle_status<>'draft';

  select count(*) into v_visual_refs
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M01'
    and s.body like '%/academic/bioinf-ug-101/m01/%.svg%';

  if v_l4<>16 or v_l5<>18 then raise exception 'Section counts changed unexpectedly: L4=%, L5=%',v_l4,v_l5; end if;
  if v_l4_chars < 7600 then raise exception 'L4 depth too low after enhancement: % chars',v_l4_chars; end if;
  if v_l5_chars < 8500 then raise exception 'L5 depth too low after enhancement: % chars',v_l5_chars; end if;
  if v_bad_math<>0 then raise exception 'Legacy math delimiters detected: %',v_bad_math; end if;
  if v_non_draft<>0 then raise exception 'Non-draft M01 sections detected: %',v_non_draft; end if;
  if v_visual_refs<>23 then raise exception 'Expected 23 M01 visual references, found %',v_visual_refs; end if;
end;
$verify$;

commit;