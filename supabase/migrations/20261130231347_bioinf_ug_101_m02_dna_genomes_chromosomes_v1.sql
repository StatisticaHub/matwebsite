-- ============================================================
-- BIOINF-UG-101 · M02 DNA, Genomes & Chromosomes
-- 5 lessons · 88 scholarly sections · 40 teaching-intelligence records
-- 24 custom SVG references · draft only
-- ============================================================

begin;

do $preflight$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
begin
  if not exists (select 1 from public.academic_courses where id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and code='BIOINF-UG-101' and lifecycle_status='draft') then
    raise exception 'BIOINF-UG-101 draft course not found.';
  end if;
  if not exists (select 1 from public.academic_course_modules where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and module_key='M02' and lifecycle_status='draft') then
    raise exception 'BIOINF-UG-101 M02 draft module not found.';
  end if;
  select count(*) into v_lessons from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and l.lesson_number between 6 and 10 and l.lifecycle_status='draft';
  if v_lessons <> 5 then raise exception 'M02 expected 5 draft lessons, found %.',v_lessons; end if;
  select count(*) into v_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and l.lesson_number between 6 and 10;
  select count(*) into v_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and l.lesson_number between 6 and 10;
  if v_sections <> 0 or v_ti <> 0 then
    raise exception 'M02 is not empty. Existing sections=%, TI=%; refusing to overwrite.',v_sections,v_ti;
  end if;
end;
$preflight$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'orientation','orientation','DNA is a physical molecule before it is a sequence string',
$m02_l6_s1$A FASTA sequence such as `ACGTTGCA...` is a compact representation of a physical polymer. The physical DNA molecule has a sugar–phosphate backbone, bases with specific chemical groups, three-dimensional geometry, electrostatic charge, flexibility and interactions with water, ions and proteins.

This lesson develops the bridge

$$
\text{sequence symbols}
\rightarrow
\text{molecular structure}
\rightarrow
\text{physical behaviour}
\rightarrow
\text{biological interpretation}.
$$

![DNA double helix overview](/academic/bioinf-ug-101/m02/dna-double-helix.svg)

A bioinformatician does not need to perform structural chemistry at every step, but must understand what the sequence representation abstracts away. Strand orientation, complementarity, base pairing, groove geometry and conformational state all influence what a sequence can mean biologically.$m02_l6_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'prerequisites','prerequisite_check','Prerequisite check: nucleotides, polarity and directionality',
$m02_l6_s2$Before studying the double helix, verify three foundations from M01.

1. A nucleotide contains a base, pentose sugar and phosphate.
2. Nucleotides are joined by 3′–5′ phosphodiester bonds.
3. A nucleic-acid strand has chemically distinct 5′ and 3′ ends.

A learner should also distinguish **covalent structure** from **non-covalent association**. The phosphodiester backbone is covalently connected; the two DNA strands are held together mainly by hydrogen bonding between bases and stacking interactions between neighbouring bases.

If a student says “hydrogen bonds form the DNA backbone,” stop here and repair that misconception before proceeding.$m02_l6_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'polymer-chemistry','theory','The covalent DNA polymer',
$m02_l6_s3$DNA is a linear polymer of deoxyribonucleotides. Within a single strand, each nucleotide is covalently linked to the next by a phosphodiester bond. The repeated phosphate groups make the backbone negatively charged at physiological pH.

The bases project inward from the backbone. Because the backbone is chemically repetitive while base identity varies, a DNA sequence can be represented as an ordered string of base symbols without explicitly writing every sugar and phosphate.

That abstraction is powerful but incomplete. A sequence file usually does not encode ionic environment, chemical modifications, strand breaks, supercoiling, protein occupancy or alternative DNA conformations. Those features belong to the physical molecule or to additional experimental annotations.$m02_l6_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'antiparallel','theory','Antiparallel strands and the geometry of a duplex',
$m02_l6_s4$In ordinary double-stranded DNA, the two strands run in opposite chemical directions. If one strand is written

$$
5' \rightarrow 3',
$$

the paired strand runs

$$
3' \rightarrow 5'
$$

along the same physical direction.

![Antiparallel DNA strands](/academic/bioinf-ug-101/m02/antiparallel-strands.svg)

Antiparallel organisation allows the hydrogen-bonding groups of complementary bases to align with favourable geometry. It also explains why a sequence and its complementary strand are not written in the same orientation.

For computation, this leads directly to the **reverse-complement operation**: when a biologically corresponding sequence is required in the conventional 5′→3′ notation, complementing alone is insufficient; the order must also be reversed.$m02_l6_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'chargaff','theory','Chargaff''s observations and compositional clues',
$m02_l6_s5$Before the molecular structure of DNA was established, compositional measurements revealed an important pattern in double-stranded DNA: the abundance of adenine is approximately matched by thymine, and guanine by cytosine.

For a long double-stranded DNA molecule,

$$
n_A \approx n_T,\qquad n_G \approx n_C.
$$

These relationships are consequences of complementary pairing in a duplex. They are not universal constraints on every single-stranded sequence, every short fragment, or every RNA molecule.

The observation illustrates a recurring scientific pattern: **quantitative regularities can constrain structural hypotheses**. Sequence composition was not merely descriptive; it provided evidence about how bases might be organised.$m02_l6_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'pairing','theory','Watson–Crick base pairing',
$m02_l6_s6$Canonical DNA pairing is A–T and G–C. In the standard Watson–Crick geometry, A–T forms two hydrogen bonds and G–C forms three.

![Canonical base-pair geometry](/academic/bioinf-ug-101/m02/base-pair-geometry.svg)

Hydrogen-bond count is useful but should not be treated as the sole determinant of duplex stability. Base stacking, solvent effects, ionic environment and sequence context also matter.

The pairing rules create a deterministic relationship between the two strands of an ideal duplex. If one strand is known exactly, the canonical complementary sequence can be inferred. This is why reference genomes can often store one strand conventionally while software reconstructs the reverse complement when needed.$m02_l6_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'purine-pyrimidine','theory','Why one purine pairs with one pyrimidine',
$m02_l6_s7$Adenine and guanine are purines with two fused rings; cytosine and thymine are pyrimidines with one ring. Canonical base pairs combine one purine with one pyrimidine.

This pairing preserves a relatively uniform distance between the two sugar–phosphate backbones. Purine–purine pairing would be too wide for the ordinary Watson–Crick geometry, while pyrimidine–pyrimidine pairing would be too narrow.

Thus base identity affects both **chemical recognition** and **steric geometry**. The alphabet is not arbitrary: its members have shapes and functional groups that constrain which pairings fit within the helix.$m02_l6_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'helix-geometry','theory','B-DNA helix geometry',
$m02_l6_s8$Under common physiological conditions, DNA is often approximated as **B-DNA**, a right-handed helix.

Useful approximate structural quantities are:

- about 10.5 base pairs per helical turn;
- about 0.34 nm rise per base pair;
- about 3.6 nm helical pitch per turn;
- about 2 nm overall diameter.

These values describe an average idealised geometry, not a rigid universal structure. Real DNA bends, twists and fluctuates, and local sequence can influence shape.

The purpose of these numbers is to develop scale. A 1,000-bp DNA fragment has a contour length of roughly

$$
1000\times0.34\text{ nm}\approx340\text{ nm}
$$

if fully extended along the helical axis.$m02_l6_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'grooves','theory','Major and minor grooves',
$m02_l6_s9$The geometry of base attachment to the sugars creates two unequal surface channels around B-DNA: the **major groove** and **minor groove**.

![Major and minor grooves](/academic/bioinf-ug-101/m02/major-minor-grooves.svg)

The edges of base pairs expose patterns of hydrogen-bond donors, acceptors and other chemical features into these grooves. Many DNA-binding proteins recognise sequence-dependent chemical patterns without separating the two strands completely.

The major groove generally exposes more distinctive base-pair information than the minor groove. This helps explain how regulatory proteins can recognise particular DNA sequences while the bases remain paired.$m02_l6_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'stacking','theory','Base stacking and the interior of DNA',
$m02_l6_s10$Adjacent base pairs stack on one another within the helix. Aromatic bases interact through dispersion, electrostatic and solvent-mediated effects, while the relatively hydrophobic bases are shielded from bulk water by the charged backbone.

Base stacking contributes strongly to duplex stability. This is why the simplistic statement “G–C DNA is stable only because G–C has three hydrogen bonds” is incomplete.

Sequence context also matters: the energetic contribution of one base pair depends partly on neighbouring base pairs. In more advanced thermodynamic models, duplex stability is therefore often represented using **nearest-neighbour parameters** rather than base counts alone.$m02_l6_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'dna-forms','theory','B-DNA, A-DNA and Z-DNA',
$m02_l6_s11$DNA does not have only one possible conformation. Three named forms provide a useful introduction.

- **B-DNA:** the common right-handed form under typical aqueous conditions.
- **A-DNA:** a shorter, wider right-handed helix favoured under lower hydration and observed in DNA–RNA hybrid-like geometries.
- **Z-DNA:** a left-handed helix associated with particular sequence contexts and conditions.

![Major DNA helical forms](/academic/bioinf-ug-101/m02/dna-forms.svg)

These categories are structural models, not labels that can usually be assigned from raw sequence alone with certainty. Local environment, chemical modification, protein binding and mechanical state contribute to realised conformation.$m02_l6_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'topology','theory','DNA topology and supercoiling: a first view',
$m02_l6_s12$A closed or topologically constrained DNA molecule can be twisted beyond or below its relaxed state. The resulting stored torsional strain can appear as **supercoiling**.

For closed DNA, a useful topological relationship is

$$
Lk = Tw + Wr,
$$

where linking number $Lk$ is decomposed into twist $Tw$ and writhe $Wr$.

This equation will be revisited when replication and chromosome organisation are studied. At this stage, the key idea is that the same nucleotide sequence can exist in different physical topological states. Sequence identity therefore does not uniquely specify three-dimensional DNA organisation.$m02_l6_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'sequence-structure','application','What can sequence alone tell us about structure?',
$m02_l6_s13$Sequence strongly constrains some features and only weakly constrains others.

From sequence alone we can determine:

- canonical complement;
- reverse complement;
- GC composition;
- possible motifs and repeats;
- candidate palindromic or symmetry-related patterns.

Sequence alone does **not** directly tell us:

- actual supercoiling in a particular cell;
- which proteins occupy the region;
- local ionic conditions;
- chemical modifications unless separately measured;
- exact three-dimensional conformation at a given instant.

This boundary between deterministic sequence transformation and context-dependent structural inference is central to responsible bioinformatics.$m02_l6_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'worked-complement','worked_example','Worked example: complement and reverse complement',
$m02_l6_s14$Consider the strand

`5'-AGTCCGTA-3'`.

The antiparallel complementary strand is

`3'-TCAGGCAT-5'`.

If both sequences are to be written conventionally in the 5′→3′ direction, reverse the complementary strand:

`5'-TACGGACT-3'`.

Therefore the reverse complement of `AGTCCGTA` is `TACGGACT`.

A frequent computational error is to report `TCAGGCAT`, which is the complement in the original left-to-right order but not the complementary strand written 5′→3′.$m02_l6_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'worked-scale','worked_example','Worked example: converting base pairs to molecular length',
$m02_l6_s15$Approximate the axial contour length of a 2.5-kb B-DNA fragment.

Using roughly $0.34$ nm per base pair,

$$
2500\times0.34=850\text{ nm}.
$$

Thus the contour length is approximately

$$
0.85\ \mu\text{m}.
$$

This calculation describes the length along an idealised extended helical axis. It does not mean the DNA occupies a straight 0.85-µm line inside a cell. DNA bends, loops and is packaged with proteins, so its spatial dimensions can be much smaller than its contour length.$m02_l6_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'practice','practice','Practice: reason from sequence to molecule',
$m02_l6_s16$For each prompt, state what can be concluded directly and what requires additional evidence.

1. A 24-bp sequence has 75% GC content. Does this prove that it has a higher melting temperature than every 24-bp sequence with 50% GC?
2. A motif occurs on the reverse strand of a reference chromosome. Which sequence transformation is required to display it 5′→3′?
3. Two samples contain the same DNA sequence. Must they have the same DNA topology?
4. A protein binds one genomic region preferentially. Can raw sequence alone prove whether binding occurs through major-groove recognition?

Strong answers separate deterministic sequence facts from physical or experimental claims.$m02_l6_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'misconceptions','misconception','Common double-helix misconceptions',
$m02_l6_s17$Frequent errors include:

- saying hydrogen bonds form the covalent backbone;
- treating the two DNA strands as parallel;
- confusing complement with reverse complement;
- claiming three hydrogen bonds alone explain all G–C stability effects;
- treating B-DNA dimensions as exact constants for every molecule;
- assuming one sequence maps to one fixed three-dimensional structure;
- assuming a sequence string contains information about protein occupancy or supercoiling.

Correct these by repeatedly asking: **Which claim follows from nucleotide identity, which from molecular chemistry, and which from cellular context?**$m02_l6_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'mastery','mastery_check','Mastery standard',
$m02_l6_s18$A student has mastered this lesson when they can:

- explain the covalent and non-covalent organisation of a DNA duplex;
- derive a reverse complement without orientation errors;
- explain why purine–pyrimidine pairing maintains duplex width;
- describe B-DNA geometry and groove formation;
- distinguish base pairing from base stacking;
- explain why DNA can adopt alternative conformations;
- interpret $Lk=Tw+Wr$ conceptually;
- separate sequence-determined information from context-dependent structural properties.

Distinction-level mastery requires the learner to move fluently between a sequence representation and the physical molecule it represents.$m02_l6_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'summary','summary','Lesson synthesis',
$m02_l6_s19$DNA is a directional, charged polymer whose two strands associate through complementary base pairing and stacking to form a helical duplex. Antiparallel orientation explains why reverse complementation is fundamental in sequence analysis. Helical geometry creates major and minor grooves that expose chemically informative patterns to binding proteins.

B-DNA is a useful reference structure, but DNA is dynamic: local sequence, hydration, torsional stress, proteins and chemical modifications can alter conformation.

The computational lesson is equally important: a DNA sequence is a powerful symbolic representation, but it is not the complete physical state of the molecule.$m02_l6_s19$,
190,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'orientation','orientation','From complementarity to stability',
$m02_l7_s1$Complementarity explains which bases can pair canonically; stability asks whether a particular duplex remains associated under specified physical conditions.

These are different questions.

A perfectly complementary duplex may denature at high temperature, while a short mismatched duplex may remain partly associated at low temperature and favourable salt concentration.

This lesson builds the reasoning chain

$$
\text{sequence}
\rightarrow
\text{pairing pattern}
\rightarrow
\text{interactions}
\rightarrow
\text{thermodynamic stability}
\rightarrow
\text{experimental behaviour}.
$$

![Reverse complement workflow](/academic/bioinf-ug-101/m02/reverse-complement.svg)$m02_l7_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'complementarity','theory','Complementarity as a sequence transformation',
$m02_l7_s2$For DNA, canonical complementation applies the map

$$
A\leftrightarrow T,\qquad G\leftrightarrow C.
$$

If a sequence is represented 5′→3′, the biologically corresponding opposite strand is normally reported as its **reverse complement**.

This operation appears throughout bioinformatics: read mapping, primer design, motif search, genome browsing and interpretation of strand-specific features.

Complementarity is deterministic under the canonical model. Duplex stability is not: stability depends on length, base composition, base order, mismatches and environmental conditions.$m02_l7_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'palindromes','theory','Inverted symmetry and sequence palindromes',
$m02_l7_s3$A DNA sequence is often called **palindromic** when it equals its own reverse complement.

For example,

`GAATTC`

has reverse complement `GAATTC`.

This form of symmetry is biologically important because many DNA-binding proteins recognise symmetric or near-symmetric sites. Restriction endonucleases provide classic examples, although not every recognition sequence is perfectly palindromic.

Do not confuse a DNA palindrome with an ordinary text palindrome. The relevant symmetry operation is reverse complementation, not simply reading the same letters backward.$m02_l7_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'stacking','theory','Base stacking and nearest-neighbour context',
$m02_l7_s4$Duplex stability is strongly influenced by interactions between adjacent base pairs. For this reason, the energetic contribution of a base pair cannot be represented accurately by counting hydrogen bonds alone.

![Base stacking and nearest neighbours](/academic/bioinf-ug-101/m02/base-stacking.svg)

A more realistic model considers **nearest-neighbour steps** such as GC/CG or AT/TA. Different neighbouring combinations have different thermodynamic contributions.

This is why two oligonucleotides with identical length and GC percentage can have different melting behaviour. Composition is a useful summary, but base order also matters.$m02_l7_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'gc-stability','theory','GC content and stability: useful but incomplete',
$m02_l7_s5$G–C-rich duplexes often have higher melting temperatures than otherwise comparable A–T-rich duplexes. Several factors contribute, including hydrogen-bonding patterns and stacking interactions.

GC percentage is

$$
GC\%=100\times\frac{n_G+n_C}{L}.
$$

It is useful for broad comparison but not a complete thermodynamic model.

A statement such as “60% GC is more stable than 40% GC” is therefore a **context-dependent tendency**, not an absolute law. Length, sequence order, mismatch pattern, salt concentration and measurement conditions can reverse simple expectations.$m02_l7_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'melting','theory','DNA melting and the melting temperature',
$m02_l7_s6$Heating a DNA duplex can disrupt the non-covalent interactions that maintain strand association. The transition from predominantly duplex to predominantly separated strands is called **melting** or denaturation.

A common summary is the melting temperature $T_m$, often defined operationally as the temperature at which half of the duplex population is denatured under specified conditions.

![DNA melting curve](/academic/bioinf-ug-101/m02/dna-melting-curve.svg)

$T_m$ is not an intrinsic constant of a sequence independent of environment. It depends on strand concentration, ionic conditions, sequence composition, length and mismatch structure.$m02_l7_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'renaturation','theory','Denaturation is reversible under suitable conditions',
$m02_l7_s7$Separated complementary strands can reassociate when conditions become favourable. This process is called **renaturation** or annealing.

Annealing requires the strands to encounter one another and nucleate complementary base pairing, followed by propagation of the duplex.

This principle underlies many laboratory methods, including PCR primer annealing, probe hybridisation and nucleic-acid capture.

The kinetics of reassociation are distinct from the thermodynamic stability of the final duplex. A duplex can be thermodynamically favourable yet form slowly if complementary molecules rarely encounter one another or if competing structures interfere.$m02_l7_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'salt','theory','Ionic strength and electrostatic screening',
$m02_l7_s8$DNA backbones carry many negative phosphate charges. Bringing two strands together therefore involves electrostatic repulsion between the backbones.

Positive ions in solution partially screen these charges, reducing effective repulsion and often stabilising duplex formation.

![Salt, temperature and duplex stability](/academic/bioinf-ug-101/m02/salt-temperature-stability.svg)

Consequently, changing salt concentration can change melting temperature. This is one reason a primer or probe cannot be assigned one universal $T_m$ without specifying the conditions under which the estimate is intended to apply.$m02_l7_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'mismatch','theory','Mismatches and local duplex destabilisation',
$m02_l7_s9$A **mismatch** occurs when opposing bases do not form the intended canonical pair. Mismatches can reduce duplex stability, distort local geometry or alter recognition by proteins.

![Matched and mismatched duplexes](/academic/bioinf-ug-101/m02/mismatch-stability.svg)

The destabilising effect depends on mismatch identity, neighbouring bases and position. A mismatch near the end of a short duplex can behave differently from one in the centre.

This is important in primer design and variant detection: the effect of one base difference is not determined solely by the fact that “one mismatch” exists.$m02_l7_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'short-oligo-rule','derivation','A simple short-oligonucleotide melting heuristic',
$m02_l7_s10$For short DNA oligonucleotides, a common introductory heuristic is the Wallace rule:

$$
T_m\ (^\circ\mathrm C)
\approx
2(n_A+n_T)+4(n_G+n_C).
$$

For `ATGCGCTA`, there are four A/T bases and four G/C bases, giving

$$
T_m\approx2(4)+4(4)=24^\circ\mathrm C.
$$

This is a teaching approximation, not a general-purpose thermodynamic calculator. It ignores salt corrections, concentration and detailed nearest-neighbour effects. Its value is conceptual: GC-rich base pairs tend to contribute more strongly to short-duplex stability.$m02_l7_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'worked-reverse','worked_example','Worked example: strand-aware sequence interpretation',
$m02_l7_s11$A reference genome displays:

`5'-ACCTGATA-3'`.

A feature is annotated on the opposite strand over exactly this interval.

Complement:

`3'-TGGACTAT-5'`.

Reverse to conventional 5′→3′ orientation:

`5'-TATCAGGT-3'`.

Therefore the strand-aware sequence of the feature is `TATCAGGT`.

The operation can be written

$$
RC(s)=\operatorname{reverse}(\operatorname{complement}(s)).
$$

This distinction becomes essential in gene annotation, primer design and motif analysis.$m02_l7_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'worked-melting','worked_example','Worked example: compare two candidate oligos',
$m02_l7_s12$Consider two 12-base oligonucleotides.

- A: `ATATATATATAT`
- B: `GCGCGCGCGCGC`

Using the Wallace rule:

For A,

$$
T_m\approx2(12)=24^\circ\mathrm C.
$$

For B,

$$
T_m\approx4(12)=48^\circ\mathrm C.
$$

The calculation predicts higher melting for the GC-rich oligo. A rigorous comparison would still require concentration, salt and nearest-neighbour thermodynamics. The worked example therefore separates a **heuristic ranking** from a **fully specified physical prediction**.$m02_l7_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'application','application','Hybridisation in molecular assays',
$m02_l7_s13$Many assays depend on selective nucleic-acid hybridisation: PCR primers, sequencing adapters, capture probes, microarrays and in situ probes.

Successful design requires balancing specificity and stability. A probe that binds too weakly may fail to detect its target; one that binds too promiscuously may hybridise to unintended sequences.

Bioinformatics therefore uses sequence similarity together with thermodynamic reasoning. An apparently good exact match is not automatically a good experimental reagent, and an experimentally useful probe must be evaluated in the context of competing sequences and assay conditions.$m02_l7_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'practice','practice','Practice: stability reasoning without overclaiming',
$m02_l7_s14$For each statement, classify it as **directly true**, **generally plausible but conditional**, or **unsupported without more information**.

1. A sequence and its reverse complement encode the same duplex region viewed from opposite strands.
2. A 70% GC oligo always has a higher $T_m$ than a 50% GC oligo.
3. Increasing salt can stabilise a DNA duplex.
4. One central mismatch may affect hybridisation specificity.
5. Two oligos with the same GC percentage must have identical $T_m$.
6. A perfectly complementary probe must bind efficiently in every assay.

Explain the physical reason for each classification.$m02_l7_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'misconceptions','misconception','Common complementarity and stability errors',
$m02_l7_s15$Frequent errors include:

- reversing a sequence without complementing it;
- complementing without reversing when reporting the opposite strand 5′→3′;
- equating GC percentage with a complete $T_m$ calculation;
- treating $T_m$ as a sequence-only constant;
- assuming every mismatch has the same energetic effect;
- confusing thermodynamic stability with kinetic speed of annealing;
- assuming perfect complementarity guarantees experimental specificity.

The corrective question is: **Which variables besides base identity determine whether this duplex forms and persists?**$m02_l7_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'mastery','mastery_check','Mastery standard',
$m02_l7_s16$A learner has mastered this lesson when they can:

- compute complements and reverse complements reliably;
- identify reverse-complement palindromes;
- explain why stacking and nearest-neighbour context matter;
- interpret GC content as a summary rather than a complete stability model;
- explain melting, annealing and $T_m$;
- describe effects of salt, pH, concentration and mismatches;
- use a simple melting heuristic while stating its limitations;
- connect hybridisation physics to primer and probe design.

Distinction-level answers distinguish sequence-derived facts from thermodynamic predictions and experimental outcomes.$m02_l7_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'summary','summary','Lesson synthesis',
$m02_l7_s17$Complementarity specifies which canonical base pairs can form; duplex stability determines whether those interactions are sufficiently favourable under particular conditions.

Base composition, nearest-neighbour order, length, mismatches, ionic strength, concentration, pH and temperature all contribute. $T_m$ is therefore a condition-dependent experimental or model-based quantity, not a universal property written directly into a sequence.

This lesson establishes why sequence analysis and molecular biophysics meet in practical bioinformatics tasks such as primer design, probe selection and strand-aware annotation.$m02_l7_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'orientation','orientation','A genome is organised information, not a bag of genes',
$m02_l8_s1$A prokaryotic genome is often compact, but “compact” does not mean unstructured.

A bacterial or archaeal chromosome contains genes, regulatory regions, replication origins, terminators, non-coding RNAs, repetitive elements and regions shaped by horizontal gene transfer. Additional replicons such as plasmids may carry accessory functions.

![Prokaryotic genome map](/academic/bioinf-ug-101/m02/prokaryotic-genome-map.svg)

The bioinformatics goal is to understand how physical genome organisation becomes represented as contigs, coordinates, features and annotations.$m02_l8_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'chromosome-form','theory','Circular chromosomes and important exceptions',
$m02_l8_s2$Many bacteria possess one principal circular chromosome, which is why circular genome maps are common in textbooks and genome browsers.

However, this is not a universal rule. Some bacteria have linear chromosomes, multiple chromosomes or multipartite genomes. Archaea also show diverse chromosome organisation.

Therefore “prokaryotic genome = one circular chromosome” is a useful introductory pattern but a poor universal definition.

In a circular reference sequence, coordinate 1 is a chosen convention. The molecule itself has no intrinsic “first nucleotide” in the same way a linear chromosome has a physical end.$m02_l8_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'nucleoid','theory','The nucleoid and physical compaction',
$m02_l8_s3$The chromosome occupies a structured cellular region called the **nucleoid** rather than a membrane-bound nucleus.

DNA is compacted through supercoiling, DNA-binding proteins and organisation into dynamic looped domains.

![Nucleoid loop domains](/academic/bioinf-ug-101/m02/nucleoid-loop-domains.svg)

The nucleoid is not simply a tangled chromosome. Its organisation affects accessibility, replication, transcription and chromosome segregation.

A linear reference sequence therefore hides an important level of biology: loci that are distant in coordinates can become spatially close, and local topology can influence molecular processes.$m02_l8_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'gene-density','theory','Coding density and compact genome architecture',
$m02_l8_s4$Many bacterial genomes devote a high fraction of their sequence to protein-coding genes. Intergenic regions are often shorter than in typical vertebrate genomes.

High coding density makes gene prediction comparatively tractable, but it does not eliminate complexity. Short genes, overlapping genes, alternative start sites, small RNAs and regulatory regions can still be difficult to annotate.

Coding density can be represented conceptually as

$$
\text{coding fraction}
=
\frac{\text{bases assigned to coding sequence}}
{\text{total genome bases}}.
$$

The denominator and annotation standard must be defined before comparing species.$m02_l8_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'operons','theory','Operons and polycistronic organisation',
$m02_l8_s5$In many bacteria, functionally related genes can be transcribed together as an **operon**. One promoter can therefore control a polycistronic RNA containing several coding regions.

![Operon and genome context](/academic/bioinf-ug-101/m02/operon-genome-context.svg)

Operon structure means genomic neighbourhood can carry biological information. Genes that repeatedly occur together across related genomes may participate in a shared pathway or molecular complex.

However, proximity alone does not prove co-transcription or shared function. Experimental transcription data and comparative evidence strengthen the inference.$m02_l8_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'origins','theory','Origins, replication direction and genome coordinates',
$m02_l8_s6$Chromosome replication begins at one or more replication origins, depending on organism and replicon. In many bacteria, bidirectional replication proceeds around a circular chromosome from a principal origin toward a termination region.

Replication creates large-scale asymmetries in genome organisation. Gene orientation, nucleotide composition and mutation patterns can differ between replicating strands.

The exact biological origin does not have to coincide with coordinate 1 in every deposited assembly, although many finished bacterial genomes are rotated to a conventional origin-associated start.

Coordinate conventions should therefore not be mistaken for physical laws.$m02_l8_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'plasmids','theory','Plasmids as accessory replicons',
$m02_l8_s7$A **plasmid** is an independently replicating DNA molecule, usually smaller than the main chromosome. Plasmids can carry genes affecting antibiotic resistance, virulence, metabolism, environmental adaptation or conjugative transfer.

![Plasmids and mobile genetic elements](/academic/bioinf-ug-101/m02/plasmid-mobile-elements.svg)

Plasmid content can vary greatly among strains of the same species. Consequently, a single reference genome may not represent the full gene repertoire encountered in a population.

For genome analysis, plasmid sequences can also complicate assembly because repeated elements may occur on both chromosomes and plasmids.$m02_l8_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'mobile-elements','theory','Insertion sequences, transposons and mobile DNA',
$m02_l8_s8$Prokaryotic genomes contain mobile genetic elements that can change genomic position or move between DNA molecules.

Examples include insertion sequences, transposons and integrative elements. These can disrupt genes, alter regulation or carry accessory genes.

Mobile elements often contain repeated sequences, which can create ambiguity during genome assembly. A repeated element longer than the available read span may prevent unique placement.

Thus a biological property—repetitive mobile DNA—directly produces a computational challenge in reconstructing genome structure.$m02_l8_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'horizontal-transfer','theory','Horizontal gene transfer and genomic mosaics',
$m02_l8_s9$Genes can move between lineages through transformation, transduction, conjugation and other mechanisms. As a result, prokaryotic genomes are not shaped solely by vertical inheritance.

Horizontally acquired regions may differ from the surrounding chromosome in nucleotide composition, gene content or mobile-element association.

Such signals can suggest transfer but rarely prove a unique historical event by themselves. Composition-based detection is especially sensitive to background genome composition and the time elapsed since acquisition.

Genome interpretation therefore combines sequence pattern, phylogeny, neighbourhood and functional context.$m02_l8_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'core-accessory','theory','Core and accessory genome concepts',
$m02_l8_s10$Within a microbial species or related group, some genes are widely shared while others occur only in subsets of strains.

The **core genome** refers to genes or sequence regions shared under a defined inclusion rule. The **accessory genome** contains variably present elements.

These terms depend on sampling and thresholds. As more diverse genomes are added, the estimated core can shrink and the accessory catalogue can grow.

Therefore core/accessory labels are properties of a defined comparison set, not immutable labels attached permanently to individual genes.$m02_l8_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'archaea','theory','Archaeal genome organisation: similarities and differences',
$m02_l8_s11$Archaea are prokaryotic in cellular organisation but are not simply “unusual bacteria.”

Many archaeal genomes are compact and often circular, yet their information-processing machinery shares important features with eukaryotes. Archaeal chromatin proteins, transcription systems and replication machinery can differ substantially from bacterial counterparts.

For bioinformatics, taxonomy matters because annotation models trained or reasoned from bacterial assumptions may not transfer perfectly to archaeal genomes.

A robust workflow begins by identifying the biological system rather than applying one generic “prokaryote” template.$m02_l8_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'annotation','application','From chromosome sequence to genome annotation',
$m02_l8_s12$A finished chromosome sequence is still not a biological explanation. Annotation adds feature models such as genes, coding sequences, RNAs, promoters and other elements.

Gene annotations may be derived from computational prediction, homology, curated evidence or experiments.

A coordinate interval therefore has at least two conceptually different layers:

1. the **observed/assembled nucleotide sequence**;
2. the **interpreted feature annotation** placed on that sequence.

Confusing these layers leads to overconfidence. A predicted gene is not equivalent to an experimentally verified gene product.$m02_l8_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'worked-density','worked_example','Worked example: coding density',
$m02_l8_s13$Suppose a bacterial chromosome is 4.8 Mb and annotated coding sequences occupy 4.1 Mb in total.

The annotated coding fraction is

$$
\frac{4.1}{4.8}\approx0.854.
$$

Thus about 85.4% of the reference sequence is assigned to coding sequence under that annotation.

This number does not imply that 85.4% of the chromosome is actively transcribed in every condition. Coding annotation describes potential sequence function; expression depends on biological state.$m02_l8_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'practice','practice','Practice: interpret a bacterial genome map',
$m02_l8_s14$Given a circular genome map containing coding sequences, GC composition, GC skew, rRNA loci and plasmid annotations:

1. distinguish raw sequence-derived tracks from predicted annotations;
2. identify which features could suggest a replication origin but would not prove it alone;
3. explain why a repeated insertion sequence may disrupt assembly;
4. state why coordinate 1 on the circular map is conventional;
5. distinguish chromosome-borne from plasmid-borne accessory genes.

The goal is to read the map as a layered scientific representation rather than a decorative picture.$m02_l8_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'misconceptions','misconception','Common prokaryotic-genome misconceptions',
$m02_l8_s15$Frequent errors include:

- assuming every bacterium has one circular chromosome;
- treating the nucleoid as unstructured DNA;
- assuming neighbouring genes must be in the same operon;
- treating plasmids as biologically unimportant;
- interpreting a predicted gene as experimentally validated;
- treating coordinate 1 as a natural physical start of a circular molecule;
- assuming one reference strain contains the full species gene repertoire.

Correct interpretation requires attention to replicon type, annotation evidence, strain diversity and physical genome organisation.$m02_l8_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'mastery','mastery_check','Mastery standard',
$m02_l8_s16$A learner has mastered this lesson when they can:

- describe chromosome and nucleoid organisation without overgeneralising;
- explain coding density and operon structure;
- distinguish chromosomes, plasmids and mobile elements;
- explain how horizontal transfer contributes to genome mosaics;
- distinguish core, accessory and pangenome concepts;
- separate assembled sequence from annotation;
- interpret genomic neighbourhood as evidence rather than proof;
- connect repeat biology to assembly difficulty.

Distinction-level reasoning explicitly states where a bacterial reference genome is an incomplete representation of strain and population diversity.$m02_l8_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'summary','summary','Lesson synthesis',
$m02_l8_s17$Prokaryotic genomes are often compact but biologically rich. Chromosomes are organised within nucleoids, genes may occur in operons, accessory replicons carry variable functions, and mobile elements reshape genome content. Horizontal transfer means genome history is often mosaic rather than strictly tree-like at every locus.

For bioinformatics, the crucial distinction is between physical replicons, assembled sequence, coordinate systems and interpreted annotations.

A microbial reference genome is a powerful model of one genomic instance, not the complete genomic diversity of a species.$m02_l8_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'orientation','orientation','Eukaryotic genomes are layered, repetitive and compartmentalised',
$m02_l9_s1$Eukaryotic genome organisation differs from the compact bacterial pattern in several important ways. Nuclear genomes are divided among linear chromosomes, genes are frequently interrupted by introns, repetitive DNA can occupy a large fraction of the genome, and regulatory elements may act over long distances.

![Eukaryotic genome landscape](/academic/bioinf-ug-101/m02/eukaryotic-genome-landscape.svg)

The central bioinformatics challenge is that a reference chromosome contains many classes of sequence whose biological roles, copy numbers and annotation confidence differ dramatically.$m02_l9_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'nuclear-organellar','theory','Nuclear and organellar genomes',
$m02_l9_s2$A eukaryotic cell can contain more than one genetic compartment.

The **nuclear genome** is distributed across nuclear chromosomes. Mitochondria possess their own genomes, and photosynthetic eukaryotes also contain plastid genomes.

Organelle genomes differ from the nuclear genome in inheritance, copy number, coding capacity and evolutionary origin.

When sequencing total cellular DNA, reads can therefore arise from multiple genomic compartments. Correct interpretation may require distinguishing nuclear sequence from mitochondrial or plastid sequence rather than treating all reads as one homogeneous genome.$m02_l9_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'linear-chromosomes','theory','Linear chromosomes and physical ends',
$m02_l9_s3$Eukaryotic nuclear chromosomes are typically linear. Unlike a circular bacterial chromosome, a linear chromosome has physical ends that require specialised protection and replication mechanisms.

Linear organisation also permits chromosome-specific coordinate systems. A reference assembly may represent each chromosome as a separate sequence record.

However, assembly coordinates are still conventions tied to a particular reference build. Position 10,000,000 on one reference version may not correspond exactly to position 10,000,000 on another build if sequence has been corrected or reorganised.$m02_l9_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'gene-architecture','theory','Genes, exons and introns',
$m02_l9_s4$Many eukaryotic protein-coding genes are interrupted by **introns**. The portions retained in a mature transcript are **exons**.

![Gene, exon and intron architecture](/academic/bioinf-ug-101/m02/gene-intron-exon.svg)

This creates multiple coordinate spaces:

- genomic coordinates;
- transcript coordinates;
- coding-sequence coordinates;
- protein residue coordinates.

A nucleotide can therefore have different positions depending on the representation being used. Reliable variant annotation depends on declaring the transcript model and coordinate system explicitly.$m02_l9_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'noncoding','theory','Non-coding DNA is heterogeneous',
$m02_l9_s5$“Non-coding DNA” means DNA that does not form part of conventional protein-coding sequence. It is not synonymous with “non-functional DNA.”

Non-coding regions can include promoters, enhancers, silencers, insulators, non-coding RNA genes, introns, untranslated regions, replication-associated elements, centromeric sequence, telomeric repeats and many repetitive elements.

Some non-coding sequence has well-established function; some may have context-dependent effects; some may have no currently demonstrated organism-level function.

Good annotation avoids collapsing these biologically different categories into one vague label.$m02_l9_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'repeats','theory','Major classes of repetitive DNA',
$m02_l9_s6$Repetitive DNA includes sequences occurring many times in the genome.

![Major repeat classes](/academic/bioinf-ug-101/m02/repeat-classes.svg)

Useful categories include:

- tandem repeats, where copies occur next to one another;
- interspersed repeats, where related copies occur at dispersed locations;
- transposable-element-derived sequence;
- segmental duplications;
- low-complexity sequence.

Repeats influence chromosome structure and evolution, but they also create computational ambiguity because short reads from one copy may align equally well to several genomic locations.$m02_l9_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'transposons','theory','Transposable elements',
$m02_l9_s7$Transposable elements are DNA sequences capable, or historically capable, of moving or copying themselves within genomes.

![Transposable element strategies](/academic/bioinf-ug-101/m02/transposable-elements.svg)

Broad mechanisms include DNA transposition and RNA-mediated retrotransposition. Many copies in modern genomes are inactive remnants rather than currently mobile elements.

Transposable elements can alter gene regulation, create insertions, promote recombination and contribute regulatory sequence. Their repetitive nature also complicates assembly and read mapping.

A repeat annotation is therefore both an evolutionary annotation and a practical computational aid.$m02_l9_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'segmental-duplications','theory','Segmental duplications and paralogous sequence',
$m02_l9_s8$Large duplicated regions can create closely related copies of genes or genomic segments.

After duplication, copies can diverge in sequence and function. Duplicated genes within a genome are often described as **paralogs** when they arose through duplication in an ancestral lineage.

High sequence similarity among duplicated regions can make variant calling difficult because sequencing reads may map to multiple loci.

Thus apparent “technical ambiguity” often reflects genuine biological duplication rather than poor software design.$m02_l9_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'genome-size','theory','Genome size does not equal organismal complexity',
$m02_l9_s9$Eukaryotic genome sizes vary enormously, and genome size is not a simple measure of organismal complexity.

![Genome size versus organisation](/academic/bioinf-ug-101/m02/genome-size-complexity.svg)

Large genomes can contain extensive repetitive DNA, expanded introns or duplicated sequence. Small genomes can encode highly complex organisms through dense regulatory networks and alternative transcript processing.

This is a useful warning against naive quantitative interpretation: more DNA does not automatically mean more genes, more proteins or greater biological complexity.$m02_l9_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'pseudogenes','theory','Pseudogenes and gene-like sequence',
$m02_l9_s10$A **pseudogene** is a gene-related sequence that has lost some or all capacity to produce the original functional gene product under the conventional model.

Pseudogenes can arise through duplication followed by disabling mutations or through reverse transcription of RNA followed by genomic insertion.

They can resemble functional genes closely enough to confuse read mapping, primer design and annotation. Some pseudogenes also participate in regulation, so the label should not be interpreted as “biologically irrelevant DNA.”

Gene-like sequence therefore requires careful functional evidence.$m02_l9_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'reference','theory','Reference genomes are coordinate frameworks, not perfect genomes',
$m02_l9_s11$A reference genome provides a common coordinate system and representative sequence for analysis.

It should not be interpreted as:

- the genome of every member of a species;
- a sequence without gaps or errors;
- a representation of every structural haplotype;
- a complete catalogue of all population diversity.

Modern reference resources increasingly use alternate contigs, haplotypes and graph/pangenome representations to capture sequence not represented well by one linear path.

The conceptual point is stable: the reference is an analytical framework, not biological truth in singular form.$m02_l9_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'annotation','application','Annotation layers on a eukaryotic chromosome',
$m02_l9_s12$A chromosome browser can display many annotation layers: genes, transcripts, coding exons, regulatory elements, repeats, conservation, variants and epigenomic measurements.

These tracks may come from different experiments, algorithms and evidence standards.

A useful discipline is to classify each track as primarily:

1. assembled/reference sequence;
2. curated or predicted annotation;
3. measured molecular signal;
4. comparative or statistical inference.

The visual alignment of tracks does not mean all have equal evidential status.$m02_l9_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'worked-repeat','worked_example','Worked example: why a read may map to multiple loci',
$m02_l9_s13$Suppose a 100-bp sequencing read originates from a repeat family with five genomic copies that are identical across the full 100 bases.

Sequence comparison alone cannot uniquely identify the originating copy. The read is **multi-mapping**.

Longer reads, paired-end context or nearby unique sequence may resolve the ambiguity.

The important insight is that the uncertainty is not necessarily caused by low sequencing quality. The genome itself contains repeated sequence that makes the inverse problem non-identifiable from that read alone.$m02_l9_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'practice','practice','Practice: classify eukaryotic genomic sequence',
$m02_l9_s14$For each feature, state whether it is best described as coding sequence, non-coding regulatory sequence, repeat-derived sequence, structural sequence or gene-related annotation.

1. a protein-coding exon;
2. an enhancer;
3. a LINE-derived repeat;
4. a centromeric satellite repeat;
5. an intron;
6. a processed pseudogene;
7. a mitochondrial gene;
8. a duplicated paralogous region.

Then explain why several categories can overlap. For example, a transposable-element-derived fragment can later acquire regulatory activity.$m02_l9_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'misconceptions','misconception','Common eukaryotic-genome misconceptions',
$m02_l9_s15$Frequent errors include:

- equating non-coding DNA with non-functional DNA;
- assuming larger genomes contain proportionally more genes;
- treating one reference genome as the complete species genome;
- confusing gene, transcript, CDS and protein coordinates;
- assuming every repeat is actively transposing;
- assuming pseudogenes are always irrelevant;
- treating multi-mapping as purely a software failure;
- assuming one gene corresponds to one transcript.

Correct interpretation requires explicit attention to representation, annotation evidence and genome architecture.$m02_l9_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'mastery','mastery_check','Mastery standard',
$m02_l9_s16$A learner has mastered this lesson when they can:

- distinguish nuclear and organellar genomes;
- explain exon–intron architecture and coordinate systems;
- classify major non-coding and repetitive sequence types;
- explain how transposable elements and duplications shape genomes;
- reject genome-size-as-complexity reasoning;
- distinguish genes, transcripts, CDSs and isoforms;
- explain what a reference genome represents and omits;
- connect repeats and paralogy to mapping ambiguity.

Distinction-level reasoning recognises that a linear chromosome sequence is only one layer in a much richer genomic representation.$m02_l9_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'summary','summary','Lesson synthesis',
$m02_l9_s17$Eukaryotic genomes combine linear chromosomes, interrupted gene structures, extensive non-coding sequence, repeats, duplications and multiple genomic compartments. These features create biological flexibility and evolutionary history while also creating computational challenges.

Reference assemblies, transcript models and repeat annotations are therefore distinct but interacting representations.

A mature bioinformatician asks not only “what sequence is here?” but also “which genomic compartment, coordinate system, transcript model, repeat context and annotation evidence define what this sequence means?”$m02_l9_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'orientation','orientation','A chromosome is DNA plus an organised molecular environment',
$m02_l10_s1$A chromosome is not naked DNA. In eukaryotic nuclei, DNA is associated with histones and many other proteins to form **chromatin**.

Chromatin packaging solves a physical problem—fitting long DNA molecules into the nucleus—but it also creates a regulatory system because DNA accessibility can change without altering the underlying nucleotide sequence.

![Nucleosome and chromatin](/academic/bioinf-ug-101/m02/nucleosome.svg)

This lesson connects molecular packaging to chromosome-scale structure and to the data types used to measure accessibility, protein occupancy and three-dimensional genome organisation.$m02_l10_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'histones','theory','Histones and the nucleosome core particle',
$m02_l10_s2$The basic repeating unit of eukaryotic chromatin is the **nucleosome**.

Approximately 147 base pairs of DNA wrap around a histone octamer containing two copies each of H2A, H2B, H3 and H4. Linker DNA connects neighbouring nucleosomes, and linker histone H1 can contribute to higher-order compaction.

DNA wraps around the histone core because multiple weak electrostatic and other interactions collectively stabilise the structure.

Nucleosomes package DNA but also influence which DNA surfaces are accessible to transcription factors, polymerases and repair proteins.$m02_l10_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'compaction','theory','From nucleosomes to chromosome-scale compaction',
$m02_l10_s3$Chromatin exists across multiple scales, from nucleosome spacing to loops and large domains.

![Chromatin compaction across scales](/academic/bioinf-ug-101/m02/chromatin-compaction.svg)

Older textbook diagrams sometimes imply a single rigid sequence of folding stages. Modern evidence supports a more dynamic and heterogeneous view of chromatin organisation.

The key principle is hierarchical but flexible compaction: DNA is locally packaged around histones and further organised through interactions that vary with cell type, cell cycle and genomic region.$m02_l10_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'euchromatin','theory','Euchromatin and heterochromatin',
$m02_l10_s4$**Euchromatin** is generally associated with relatively accessible, gene-rich or transcriptionally active chromatin, whereas **heterochromatin** is generally more compact and often transcriptionally repressed.

![Euchromatin and heterochromatin](/academic/bioinf-ug-101/m02/euchromatin-heterochromatin.svg)

These are broad organisational categories, not absolute molecular states. A region can change accessibility, and different forms of heterochromatin have different mechanisms.

It is therefore better to describe measured properties—accessibility, histone marks, transcription, compaction—than to treat “euchromatin” and “heterochromatin” as perfectly binary labels.$m02_l10_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'accessibility','theory','DNA accessibility as a measurable property',
$m02_l10_s5$Chromatin accessibility describes how available DNA is to molecular interactions.

Experimental methods can preferentially detect open or accessible chromatin, producing genome-wide signals. Such signals are not direct photographs of chromatin; they are assay-dependent measurements influenced by molecular accessibility and technical factors.

A peak in an accessibility assay supports the conclusion that the region was more accessible under the sampled conditions. It does not, by itself, prove that a particular transcription factor was bound or that a nearby gene was activated.$m02_l10_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'loops','theory','Chromatin loops and long-range regulatory contact',
$m02_l10_s6$Genomic regions separated by thousands or millions of base pairs along the linear sequence can become spatially close in the nucleus.

Looping can bring regulatory elements such as enhancers near promoters. Structural proteins and transcriptional machinery can contribute to these contacts.

This demonstrates why one-dimensional genomic distance and three-dimensional spatial distance are different quantities.

A linear genome browser is therefore an incomplete spatial representation. Three-dimensional contact assays add a different layer of measurement rather than replacing sequence coordinates.$m02_l10_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'domains','theory','Chromatin domains and contact organisation',
$m02_l10_s7$Chromosomes can be partitioned into regions with elevated internal contact frequency, often described using domain-based concepts.

These domains are statistical patterns inferred from contact measurements rather than hard physical walls visible in every cell.

Boundaries can vary among cell types, developmental stages and analytical methods.

The broader lesson is important for bioinformatics: genome organisation can be represented as matrices and graphs in addition to linear sequences. Different representations answer different biological questions.$m02_l10_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'territories','theory','Chromosome territories in the nucleus',
$m02_l10_s8$Interphase chromosomes occupy non-random spatial regions often called **chromosome territories**.

![Chromosome territories](/academic/bioinf-ug-101/m02/chromosome-territories.svg)

Territories are not sealed compartments. Chromatin can extend beyond simple territorial boundaries, and interchromosomal interactions occur.

Spatial nuclear organisation can correlate with gene activity, replication timing and chromosome identity. Yet these relationships are population- and context-dependent.

A chromosome's position in a reference assembly says nothing directly about its radial position inside a particular nucleus.$m02_l10_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'centromere','theory','Centromeres and chromosome segregation',
$m02_l10_s9$The **centromere** is the chromosome region that supports assembly of the kinetochore, which connects chromosomes to the spindle during cell division.

Centromeric identity can depend on specialised chromatin as well as repetitive DNA sequence. In many species, centromeres contain highly repetitive arrays that historically made them difficult to assemble.

![Centromeres and telomeres](/academic/bioinf-ug-101/m02/centromere-telomere.svg)

This is a striking example of how biologically important sequence can be technically difficult precisely because of its repetitive organisation.$m02_l10_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'telomeres','theory','Telomeres protect linear chromosome ends',
$m02_l10_s10$Linear chromosome ends create two problems: they can be mistaken for DNA breaks, and conventional replication machinery cannot copy every terminal nucleotide using ordinary mechanisms.

**Telomeres** consist of specialised repetitive DNA and associated proteins that protect chromosome ends.

Telomeric repeats can shorten over cell divisions in many somatic contexts, while telomerase and alternative mechanisms can extend or maintain telomeres in particular cell types.

Telomere length is therefore a dynamic molecular phenotype, not simply a fixed sequence annotation.$m02_l10_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'end-replication','derivation','Why chromosome ends require special replication logic',
$m02_l10_s11$DNA polymerases require a primer and extend DNA only by adding nucleotides to a 3′ hydroxyl. On the lagging strand, removal of the final terminal primer can leave sequence that cannot be replaced by ordinary synthesis.

This creates the **end-replication problem** for linear chromosomes.

Telomerase addresses this by using an RNA-containing reverse-transcriptase mechanism to extend telomeric DNA in cells where the enzyme is active.

The mechanism connects several ideas from M01: strand directionality, template-based synthesis and RNA→DNA information transfer.$m02_l10_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'cell-cycle','theory','Chromosome organisation changes through the cell cycle',
$m02_l10_s12$Chromosome structure is dynamic across the cell cycle.

During interphase, chromatin supports transcription, replication and repair while maintaining chromosome-scale organisation. During mitosis, chromosomes undergo dramatic condensation to support accurate segregation.

A single microscopy image or chromatin assay therefore represents a particular cellular state. Comparing datasets without considering cell-cycle composition can confound interpretation.

Biological state is metadata: it belongs alongside the molecular measurement in any rigorous computational analysis.$m02_l10_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'assays','application','How chromatin becomes genomic data',
$m02_l10_s13$Chromatin biology is studied using assays that measure different molecular properties.

Examples include assays for:

- chromatin accessibility;
- protein or histone-mark enrichment;
- DNA methylation;
- three-dimensional chromatin contacts;
- transcription.

Each assay generates a distinct data representation: peaks, coverage tracks, methylation proportions, contact matrices or expression measures.

A chromatin “state” is often inferred by combining several measurements. The inference is richer than any one track but also depends on modelling assumptions.$m02_l10_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'worked-inference','worked_example','Worked example: accessibility is not expression',
$m02_l10_s14$An enhancer region becomes more accessible after cell stimulation, but the nearest gene's RNA abundance does not change.

The accessibility result supports a change in local chromatin state. It does not guarantee transcriptional activation of the nearest gene.

Possible explanations include:

- the enhancer regulates a different gene;
- accessibility precedes a later transcriptional response;
- additional transcription factors are missing;
- the assay detects a permissive state without productive transcription.

Strong interpretation keeps the measured molecular layer separate from downstream functional inference.$m02_l10_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'practice','practice','Practice: interpret chromosome-scale measurements',
$m02_l10_s15$For each observation, state the most defensible conclusion.

1. An accessibility peak appears upstream of a gene.
2. A histone mark is enriched over a promoter.
3. Two loci show elevated contact frequency in a population Hi-C map.
4. A centromeric region is poorly assembled.
5. Telomere-associated reads decline across serial samples.
6. A chromosome appears highly condensed in mitotic cells.

For each, distinguish what was measured, what biological mechanism is plausible and what additional experiment would strengthen the claim.$m02_l10_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'misconceptions','misconception','Common chromosome and chromatin misconceptions',
$m02_l10_s16$Frequent errors include:

- treating chromosomes as naked DNA;
- saying nucleosomes permanently silence DNA;
- interpreting euchromatin and heterochromatin as perfectly binary states;
- equating accessibility with transcription;
- equating contact frequency with direct physical binding in every cell;
- treating centromere and kinetochore as synonyms;
- assuming telomeres are ordinary gene-like sequence;
- assuming reference-coordinate distance equals three-dimensional distance.

The corrective habit is to identify the molecular layer and the assay that supports each statement.$m02_l10_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'mastery','mastery_check','Mastery standard',
$m02_l10_s17$A learner has mastered this lesson when they can:

- describe nucleosome composition and function;
- explain dynamic chromatin compaction;
- compare euchromatin and heterochromatin without binary oversimplification;
- explain accessibility, loops, domains and chromosome territories;
- distinguish centromere from kinetochore;
- explain telomere function and the end-replication problem;
- describe how chromosome organisation changes through the cell cycle;
- map chromatin assays to the molecular properties they measure.

Distinction-level reasoning consistently separates sequence, chromatin state, three-dimensional organisation and assay-derived inference.$m02_l10_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'summary','summary','Lesson synthesis',
$m02_l10_s18$Chromosomes are organised DNA–protein systems. Nucleosomes package DNA, chromatin accessibility and compaction vary across genomic regions, and long-range interactions create three-dimensional organisation not visible in a linear sequence.

Centromeres support chromosome segregation, while telomeres protect and maintain linear chromosome ends. These specialised regions also reveal a computational theme: repetitive and structurally complex DNA can be among the hardest parts of a genome to assemble and analyse.

Chromosome biology therefore connects sequence, molecular structure, spatial organisation and measurement technology.$m02_l10_s18$,
180,'draft');

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'teaching_strategy','M02 · L6 · Teach molecule before string',
$m02_l6_ti1$Begin with a physical duplex and repeatedly translate between chemical structure, strand orientation and the FASTA-like representation. Do not start with software operations.$m02_l6_ti1$,
'tutor_and_ai','undergraduate',4,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'explanation_variant','M02 · L6 · Three views of the same DNA',
$m02_l6_ti2$Explain one locus as a chemical polymer, as two antiparallel sequence strings and as a coordinate interval. Require the learner to state what each representation omits.$m02_l6_ti2$,
'tutor_and_ai','undergraduate',4,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'misconception','M02 · L6 · Backbone versus base-pairing diagnostic',
$m02_l6_ti3$If the learner says hydrogen bonds form the DNA backbone, return to covalent phosphodiester connectivity before continuing to helical geometry.$m02_l6_ti3$,
'tutor_and_ai','undergraduate',4,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'diagnostic_question','M02 · L6 · Opening structural diagnostic',
$m02_l6_ti4$Ask the learner to write the opposite strand of `5'-AGTCCGTA-3'` in conventional 5′→3′ orientation and explain every transformation.$m02_l6_ti4$,
'tutor_and_ai','undergraduate',4,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'intervention_strategy','M02 · L6 · Repair strand-direction errors',
$m02_l6_ti5$Use arrows over both strands and force the learner to label 5′ and 3′ ends before applying complement rules. Only then introduce reverse-complement notation.$m02_l6_ti5$,
'tutor_and_ai','undergraduate',4,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'socratic_sequence','M02 · L6 · From symbols to grooves',
$m02_l6_ti6$Ask: What is covalently linked? What holds strands together? Why does one purine pair with one pyrimidine? How do unequal glycosidic-bond positions generate major and minor grooves?$m02_l6_ti6$,
'tutor_and_ai','undergraduate',4,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'example_ladder','M02 · L6 · Scale ladder',
$m02_l6_ti7$Progress from a 10-bp duplex to a 1-kb fragment, then to a chromosome. At each scale ask what sequence describes accurately and what requires structural or cellular information.$m02_l6_ti7$,
'tutor_and_ai','undergraduate',4,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=6
limit 1),
'mastery_criterion','M02 · L6 · L6 mastery criterion',
$m02_l6_ti8$Mastery requires error-free reverse complementation, correct B-DNA scale reasoning, explanation of grooves/stacking, and explicit separation of sequence-determined facts from context-dependent structure.$m02_l6_ti8$,
'tutor_and_ai','undergraduate',4,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'teaching_strategy','M02 · L7 · Separate pairing from stability',
$m02_l7_ti1$Teach canonical complementarity first, then ask which additional variables are needed to predict whether a duplex persists under experimental conditions.$m02_l7_ti1$,
'tutor_and_ai','undergraduate',4,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'explanation_variant','M02 · L7 · Stability through four lenses',
$m02_l7_ti2$Use hydrogen bonding, base stacking, electrostatic screening and association equilibrium as complementary explanations rather than one-factor accounts.$m02_l7_ti2$,
'tutor_and_ai','undergraduate',4,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'misconception','M02 · L7 · GC percentage is not a thermodynamic model',
$m02_l7_ti3$Diagnose any claim that GC percentage alone determines melting temperature. Ask for length, order, salt, concentration and mismatch information.$m02_l7_ti3$,
'tutor_and_ai','undergraduate',4,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'diagnostic_question','M02 · L7 · Reverse complement plus stability',
$m02_l7_ti4$Give two short oligos and ask for reverse complements, GC percentages and a qualitative stability ranking with explicit caveats.$m02_l7_ti4$,
'tutor_and_ai','undergraduate',4,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'intervention_strategy','M02 · L7 · When Tm reasoning becomes rote',
$m02_l7_ti5$Return to the physical equilibrium `S1 + S2 ⇌ D`; identify what temperature and salt change physically before using any heuristic formula.$m02_l7_ti5$,
'tutor_and_ai','undergraduate',4,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'socratic_sequence','M02 · L7 · What makes a probe specific?',
$m02_l7_ti6$Ask whether exact complementarity guarantees binding, what competing genomic sites matter, and how one central mismatch could affect an assay.$m02_l7_ti6$,
'tutor_and_ai','undergraduate',4,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'example_ladder','M02 · L7 · Hybridisation ladder',
$m02_l7_ti7$Move from a perfectly matched 8-mer, to a mismatched 20-mer, to a genomic probe with off-target sites. Increase biological and computational context at each step.$m02_l7_ti7$,
'tutor_and_ai','undergraduate',4,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=7
limit 1),
'mastery_criterion','M02 · L7 · L7 mastery criterion',
$m02_l7_ti8$Mastery requires correct strand transformations, conditional Tm reasoning, distinction of kinetics from thermodynamics, and transfer of those ideas to primer/probe design.$m02_l7_ti8$,
'tutor_and_ai','undergraduate',4,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'teaching_strategy','M02 · L8 · Start with a real genome map',
$m02_l8_ti1$Teach the module through layers on a circular/linear microbial genome map: replicon, genes, operons, origin-associated patterns, plasmids and mobile elements.$m02_l8_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'explanation_variant','M02 · L8 · Reference genome versus population genome',
$m02_l8_ti2$Contrast one strain's chromosome with a species-wide gene repertoire so learners do not mistake a reference strain for the whole species.$m02_l8_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'misconception','M02 · L8 · One circular chromosome is not a definition',
$m02_l8_ti3$Diagnose overgeneralisation about bacterial chromosomes, operons, plasmids and gene density. Use exceptions to refine rather than discard the introductory pattern.$m02_l8_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'diagnostic_question','M02 · L8 · Genome-map diagnostic',
$m02_l8_ti4$Ask the learner to identify which tracks on a bacterial genome map are direct sequence summaries and which are predicted or curated biological annotations.$m02_l8_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'intervention_strategy','M02 · L8 · Repair annotation overconfidence',
$m02_l8_ti5$When a predicted ORF is treated as a proven gene, require the learner to name the evidence source: sequence model, homology, transcript evidence or experiment.$m02_l8_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'socratic_sequence','M02 · L8 · From repeat to assembly problem',
$m02_l8_ti6$Ask why a transposon can appear in several loci, what a short read from the repeat can identify, and what additional information could resolve placement.$m02_l8_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'example_ladder','M02 · L8 · Genome-context ladder',
$m02_l8_ti7$Progress from one gene, to an operon, to a plasmid, to a strain collection. At each level ask what biological unit the coordinate system represents.$m02_l8_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=8
limit 1),
'mastery_criterion','M02 · L8 · L8 mastery criterion',
$m02_l8_ti8$Mastery requires nuanced chromosome/plasmid reasoning, operon and horizontal-transfer interpretation, sequence-versus-annotation separation, and explanation of repeat-driven assembly ambiguity.$m02_l8_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'teaching_strategy','M02 · L9 · Teach layers of eukaryotic sequence',
$m02_l9_ti1$Build from chromosome sequence to genes/transcripts, repeats, duplications and reference representations. Keep coordinate systems explicit throughout.$m02_l9_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'explanation_variant','M02 · L9 · One locus, multiple representations',
$m02_l9_ti2$Show the same gene as genomic DNA, spliced transcript, CDS and protein. Ask what bases disappear or change numbering between representations.$m02_l9_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'misconception','M02 · L9 · Non-coding does not mean non-functional',
$m02_l9_ti3$Diagnose blanket claims about non-coding DNA, genome size, pseudogenes and transposable elements. Replace binary labels with evidence-qualified categories.$m02_l9_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'diagnostic_question','M02 · L9 · Coordinate-space diagnostic',
$m02_l9_ti4$Give a variant in an intron-containing locus and ask what additional transcript/reference information is required before reporting transcript or protein consequences.$m02_l9_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'intervention_strategy','M02 · L9 · When repeats seem like noise',
$m02_l9_ti5$Use a multi-mapping read to show that computational ambiguity can be an honest consequence of duplicated biology rather than a software defect.$m02_l9_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'socratic_sequence','M02 · L9 · What is a reference genome?',
$m02_l9_ti6$Ask whose sequence it represents, what alternate haplotypes are omitted, what an assembly coordinate depends on, and why reference versions matter.$m02_l9_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'example_ladder','M02 · L9 · Representation ladder',
$m02_l9_ti7$Move from a single exon to a multi-isoform gene, a duplicated family and a pangenome/graph concept. Increase representational complexity gradually.$m02_l9_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=9
limit 1),
'mastery_criterion','M02 · L9 · L9 mastery criterion',
$m02_l9_ti8$Mastery requires correct gene/transcript/CDS distinctions, repeat and duplication reasoning, explicit reference-build awareness, and explanation of why linear reference sequence is incomplete.$m02_l9_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'teaching_strategy','M02 · L10 · Measure chromatin, do not anthropomorphise it',
$m02_l10_ti1$Teach chromatin through measurable properties—occupancy, accessibility, modification, contact frequency—before introducing broad state labels.$m02_l10_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'explanation_variant','M02 · L10 · Four chromosome scales',
$m02_l10_ti2$Explain chromosome organisation at nucleosome, local-domain, chromosome-territory and whole-cell-cycle scales, showing that no single cartoon captures all levels.$m02_l10_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'misconception','M02 · L10 · Accessibility is not expression',
$m02_l10_ti3$Diagnose any direct leap from an open-chromatin peak to gene activation. Ask what molecular layer was actually measured and what downstream evidence is missing.$m02_l10_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'diagnostic_question','M02 · L10 · Chromatin-layer diagnostic',
$m02_l10_ti4$Present accessibility, histone-mark and RNA tracks at one locus and ask the learner to state one defensible conclusion from each without merging them.$m02_l10_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'intervention_strategy','M02 · L10 · Repair 1D-versus-3D confusion',
$m02_l10_ti5$Use two loci far apart in base-pair coordinates but close in a contact map. Require separate definitions of genomic distance and spatial/contact relationship.$m02_l10_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'socratic_sequence','M02 · L10 · Why are centromeres hard to assemble?',
$m02_l10_ti6$Ask what centromeres do, what their sequence composition can look like, how repeats affect short-read placement and why biological importance does not imply computational simplicity.$m02_l10_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'example_ladder','M02 · L10 · Packaging ladder',
$m02_l10_ti7$Progress from 147 bp on a nucleosome to a chromatin loop, a chromosome territory and a mitotic chromosome. At each stage identify the measurement needed to observe the level.$m02_l10_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M02'
  and l.lesson_number=10
limit 1),
'mastery_criterion','M02 · L10 · L10 mastery criterion',
$m02_l10_ti8$Mastery requires nucleosome/chromatin reasoning, centromere-versus-kinetochore distinction, telomere/end-replication logic, and disciplined interpretation of accessibility and 3D-genome assays.$m02_l10_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

do $verify$
declare
  v_lessons integer; v_sections integer; v_ti integer;
  v_min_sections integer; v_max_sections integer;
  v_min_ti integer; v_max_ti integer;
  v_visuals integer; v_bad_sections integer; v_bad_ti integer; v_legacy_math integer;
begin
  select count(*) into v_lessons from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and l.lesson_number between 6 and 10;
  select count(*) into v_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and l.lesson_number between 6 and 10;
  select count(*) into v_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and l.lesson_number between 6 and 10;
  select min(n),max(n) into v_min_sections,v_max_sections from (select l.id,count(s.id) n from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id left join public.academic_lesson_sections s on s.lesson_id=l.id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and l.lesson_number between 6 and 10 group by l.id) q;
  select min(n),max(n) into v_min_ti,v_max_ti from (select l.id,count(ti.id) n from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and l.lesson_number between 6 and 10 group by l.id) q;
  select count(*) into v_visuals from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and s.body like '%/academic/bioinf-ug-101/m02/%.svg%';
  select count(*) into v_bad_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and s.lifecycle_status<>'draft';
  select count(*) into v_bad_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and ti.lifecycle_status<>'draft';
  select count(*) into v_legacy_math from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
    where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M02' and (position('\(' in s.body)>0 or position('\)' in s.body)>0 or position('\[' in s.body)>0 or position('\]' in s.body)>0);
  if v_lessons<>5 then raise exception 'M02 lesson verification failed: %',v_lessons; end if;
  if v_sections<>88 then raise exception 'M02 section verification failed: %',v_sections; end if;
  if v_ti<>40 then raise exception 'M02 TI verification failed: %',v_ti; end if;
  if v_min_sections<17 or v_max_sections>19 then raise exception 'M02 section spread invalid: min %, max %',v_min_sections,v_max_sections; end if;
  if v_min_ti<>8 or v_max_ti<>8 then raise exception 'M02 TI spread invalid: min %, max %',v_min_ti,v_max_ti; end if;
  if v_visuals<>24 then raise exception 'M02 expected 24 visual references, found %',v_visuals; end if;
  if v_bad_sections<>0 or v_bad_ti<>0 then raise exception 'M02 non-draft content detected: sections %, TI %',v_bad_sections,v_bad_ti; end if;
  if v_legacy_math<>0 then raise exception 'M02 legacy math delimiters detected: %',v_legacy_math; end if;
end;
$verify$;

commit;