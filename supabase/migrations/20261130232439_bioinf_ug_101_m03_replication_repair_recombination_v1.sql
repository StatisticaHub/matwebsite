-- BIOINF-UG-101 M03 · architecture-aligned scholarly teaching pack
-- Locked production architecture:
-- 11 Principles of DNA Replication
-- 12 Replication Enzymes & the Replication Fork
-- 13 Leading & Lagging Strand Synthesis
-- 14 DNA Damage & Repair Mechanisms
-- 15 Recombination, Genome Stability & Molecular Consequences
-- 90 sections · 40 TI · 24 visual-bearing sections · draft only

begin;

do $preflight$
declare v_lessons integer; v_sections integer; v_ti integer; v_title_mismatch integer;
begin
 if not exists(select 1 from public.academic_courses where id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and code='BIOINF-UG-101' and lifecycle_status='draft') then raise exception 'BIOINF-UG-101 draft course missing'; end if;
 if not exists(select 1 from public.academic_course_modules where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and module_key='M03' and lifecycle_status='draft') then raise exception 'M03 draft module missing'; end if;
 select count(*) into v_lessons from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03' and l.lesson_number between 11 and 15 and l.lifecycle_status='draft';
 if v_lessons<>5 then raise exception 'M03 expected 5 draft lessons, found %',v_lessons; end if;
 select count(*) into v_title_mismatch from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03' and not (
   (l.lesson_number=11 and l.title='Principles of DNA Replication') or
   (l.lesson_number=12 and l.title='Replication Enzymes & the Replication Fork') or
   (l.lesson_number=13 and l.title='Leading & Lagging Strand Synthesis') or
   (l.lesson_number=14 and l.title='DNA Damage & Repair Mechanisms') or
   (l.lesson_number=15 and l.title='Recombination, Genome Stability & Molecular Consequences')
 );
 if v_title_mismatch<>0 then raise exception 'M03 architecture title mismatch detected: %',v_title_mismatch; end if;
 select count(*) into v_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03';
 select count(*) into v_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03';
 if v_sections<>0 or v_ti<>0 then raise exception 'M03 not empty: sections %, TI %',v_sections,v_ti; end if;
end;
$preflight$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'orientation','orientation','Replication copies DNA, but not by simply duplicating a string',
$m03a_l11_s1$DNA replication is a molecular process in which an existing DNA duplex is used to produce new DNA molecules. A computational sequence can be copied instantly; a physical chromosome must be unwound, templated, polymerised, proofread, ligated and topologically managed.

The core logic is **semi-conservative replication**: each daughter duplex contains one parental strand and one newly synthesised strand.

![Semiconservative replication](/academic/bioinf-ug-101/m03/semiconservative-replication.svg)

The lesson therefore connects sequence complementarity to enzyme-driven molecular copying.$m03a_l11_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'semiconservative','theory','Semi-conservative replication',
$m03a_l11_s2$If a parental duplex contains strands A and B, replication produces two daughter duplexes: one contains A paired with a newly synthesised complement of A, and the other contains B paired with a newly synthesised complement of B.

This model differs from conservative and dispersive alternatives historically considered before experimental evidence resolved the question.

Semi-conservative replication preserves one original strand in each daughter molecule, making strand complementarity the molecular basis of heredity.$m03a_l11_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'requirements','theory','What DNA synthesis requires',
$m03a_l11_s3$DNA polymerases do not create DNA from nothing. Most replicative DNA polymerases require:

- a template strand;
- a primer providing a free 3′ hydroxyl;
- deoxyribonucleoside triphosphates;
- an appropriate metal-ion environment;
- accessory proteins that organise the replication machinery.

The template determines base identity through complementarity, while the primer provides the chemical starting point for extension.$m03a_l11_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'polymerase-direction','theory','Why DNA synthesis proceeds 5′→3′',
$m03a_l11_s4$DNA polymerases extend a growing strand by adding the incoming nucleotide to the strand's 3′ hydroxyl. Therefore new DNA is synthesised in the

$$
5' \rightarrow 3'
$$

direction.

![Polymerase directionality](/academic/bioinf-ug-101/m03/polymerase-directionality.svg)

The template is read in the opposite orientation. This directional asymmetry is the central reason leading- and lagging-strand synthesis differ at a replication fork.$m03a_l11_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'chemistry','theory','Nucleotide addition chemistry',
$m03a_l11_s5$During polymerisation, the 3′ hydroxyl of the growing DNA strand attacks the alpha phosphate of an incoming dNTP. A new phosphodiester bond forms and pyrophosphate is released.

The energetic state of the incoming triphosphate helps drive polymerisation.

The chemistry explains why the growing strand must already have a suitable 3′ end and why nucleotide triphosphates are chemically activated substrates rather than passive sequence symbols.$m03a_l11_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'template-selection','theory','Base selection and fidelity',
$m03a_l11_s6$Replicative DNA polymerases preferentially incorporate nucleotides that form geometrically compatible base pairs with the template.

Accuracy arises from several layers:

1. nucleotide selectivity during incorporation;
2. proofreading of newly added bases;
3. post-replicative mismatch repair.

Fidelity is therefore a system-level property rather than a single enzyme's perfection.$m03a_l11_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'proofreading','theory','Proofreading by exonuclease activity',
$m03a_l11_s7$Many replicative polymerases possess proofreading activity that can remove a newly incorporated incorrect nucleotide.

A mismatch can distort the polymerase active site, favour transfer of the nascent strand end to a proofreading exonuclease site, excision of the incorrect base and renewed synthesis.

![Polymerase proofreading](/academic/bioinf-ug-101/m03/polymerase-proofreading.svg)

Proofreading reduces replication error but does not eliminate mutation completely.$m03a_l11_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'origins','theory','Replication origins',
$m03a_l11_s8$A replication origin is a genomic region where DNA replication is initiated.

Origin identity can depend on sequence-specific features, chromatin state, initiator proteins and broader chromosome context. Bacterial origins are often more sequence-defined than many eukaryotic origins.

An origin is therefore a functional initiation region, not simply any sequence with high AT content or any computationally predicted motif.$m03a_l11_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'licensing','theory','Eukaryotic origin licensing',
$m03a_l11_s9$Eukaryotic cells must replicate each genomic region once per cell cycle.

Origin licensing establishes initiation competence before DNA synthesis, while later activation triggers a subset of licensed origins.

This separation helps prevent re-replication. Replication control is therefore partly a problem of **temporal permission** as well as molecular chemistry.$m03a_l11_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'bidirectional','theory','Bidirectional fork movement',
$m03a_l11_s10$Many origins produce two replication forks that move in opposite directions away from the initiation site.

Bidirectional replication shortens the time required to copy a chromosome.

A replicated region grows outward from the origin until forks encounter termination zones or forks arriving from neighbouring origins.$m03a_l11_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'fork-speed','theory','Fork speed and replication time',
$m03a_l11_s11$Replication time depends on fork speed, genome size and number of active origins.

A simplified relationship is

$$
\text{time}\approx \frac{\text{DNA copied per fork}}{\text{fork speed}}.
$$

For large eukaryotic genomes, many simultaneously active origins are necessary because one or two forks would take far too long to duplicate all chromosomes.$m03a_l11_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'timing','theory','Replication timing domains',
$m03a_l11_s12$Different genomic regions can replicate at different times during S phase.

Replication timing correlates with chromatin state, nuclear organisation and gene activity, although correlation does not imply a simple one-direction causal relationship.

Replication-timing profiles are therefore genome-wide quantitative measurements layered on top of reference coordinates.$m03a_l11_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'termination','theory','Replication termination',
$m03a_l11_s13$Replication must eventually end when converging forks meet or when specialised termination mechanisms act.

Termination requires completion of DNA synthesis, resolution of remaining topological links and proper chromosome separation.

For circular chromosomes, daughter molecules can become topologically interlinked and require decatenation before segregation.$m03a_l11_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'quantitative','worked_example','Worked example: why multiple origins matter',
$m03a_l11_s14$Imagine a linear chromosome containing 120 Mb of DNA and a hypothetical fork speed of 1 kb/s.

If one origin created two forks and each fork copied 60 Mb,

$$
\frac{60,000\text{ kb}}{1\text{ kb/s}}=60,000\text{ s}\approx16.7\text{ h}.
$$

Using many active origins in parallel reduces total replication time dramatically. The numbers are illustrative; real fork speeds and origin usage vary.$m03a_l11_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'worked','worked_example','Worked example: determine the new strand',
$m03a_l11_s15$Given the template

`3'-ACGTTAGC-5'`

the newly synthesised complementary strand is

`5'-TGCAATCG-3'`.

The new strand is written 5′→3′ because polymerase adds nucleotides only to the growing 3′ end.

If the template were written in the opposite orientation, the learner should re-establish the strand directions before deriving the product.$m03a_l11_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'application','application','What replication sequencing data can and cannot show',
$m03a_l11_s16$Genomic sequencing can reveal inherited sequence differences and mutations accumulated after replication, but a conventional genome sequence does not directly record the instantaneous position of replication forks or the identity of polymerase complexes.

Specialised experiments can measure replication timing, origin usage or nascent DNA.

Bioinformatics therefore interprets replication by combining sequence with assay-specific measurements rather than assuming replication state is embedded directly in the reference sequence.$m03a_l11_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'misconceptions','misconception','Common replication misconceptions',
$m03a_l11_s17$Frequent errors include:

- saying DNA polymerase can start synthesis without a primer;
- saying synthesis can proceed 3′→5′;
- treating helicase as the enzyme that synthesises DNA;
- assuming proofreading makes replication error-free;
- ignoring topological stress generated by unwinding;
- treating the replisome as one protein rather than a coordinated complex.

Correct each error by mapping the claim to the molecular role of the relevant component.$m03a_l11_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'mastery','mastery_check','Mastery standard',
$m03a_l11_s18$A learner has mastered this lesson when they can explain semi-conservative replication, primer dependence, 5′→3′ synthesis, nucleotide-addition chemistry, proofreading, helicase, SSB/RPA, primase, clamps, topoisomerases and replisome coordination.

Distinction-level mastery requires connecting each protein function to the physical problem it solves during chromosome duplication.$m03a_l11_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'orientation','orientation','Replication is spatially organised from origins to forks',
$m03a_l12_s1$Replication does not begin uniformly at every nucleotide. It begins at defined or regulated initiation sites and proceeds through moving replication forks.

![Origin to replication forks](/academic/bioinf-ug-101/m03/origin-forks.svg)

The central challenge is that DNA strands are antiparallel while polymerases synthesise only 5′→3′. Fork geometry therefore creates continuous synthesis on one template and discontinuous synthesis on the other.$m03a_l12_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'helicase','theory','Helicases separate the parental strands',
$m03a_l12_s2$Replication requires the parental duplex to be opened. Helicases use chemical energy to translocate along nucleic acid and separate paired strands.

Unwinding exposes template DNA but also creates topological strain ahead of the fork.

This illustrates a recurring systems principle: solving one molecular problem can create another. Strand separation enables synthesis but generates torsional stress that must be managed by topoisomerases.$m03a_l12_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'ssb','theory','Single-strand-binding proteins stabilise exposed templates',
$m03a_l12_s3$Separated DNA strands can re-anneal or form secondary structures. Single-strand-binding proteins bind exposed DNA and help maintain it in a replication-competent state.

Their function is not to encode sequence information but to stabilise a physical intermediate.

In bacteria, SSB proteins perform this role; in eukaryotes, RPA is a major single-stranded DNA-binding complex.$m03a_l12_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'primase','theory','Primase solves the primer problem',
$m03a_l12_s4$Replicative DNA polymerases generally require a pre-existing primer. Primase synthesises a short RNA primer de novo, providing the 3′ hydroxyl needed for DNA synthesis.

In eukaryotes, primase functions within the polymerase-alpha/primase complex, which creates an RNA–DNA primer that can be extended by other polymerases.

This primer requirement is fundamental to lagging-strand synthesis and to the end-replication problem discussed in M02.$m03a_l12_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'clamp','theory','Sliding clamps and processivity',
$m03a_l12_s5$A polymerase that dissociated after every nucleotide would replicate chromosomes inefficiently. Sliding clamps form ring-like structures around DNA and tether polymerases to the template.

![Sliding clamp and replisome](/academic/bioinf-ug-101/m03/sliding-clamp-replisome.svg)

Clamp-loader complexes place the clamp onto DNA using nucleotide-driven conformational changes.

This is a useful example of molecular architecture increasing **processivity**: the number of nucleotides added per binding event.$m03a_l12_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'topoisomerase','theory','Topoisomerases manage replication-generated topology',
$m03a_l12_s6$Helicase-driven unwinding changes DNA topology. Positive supercoiling and torsional stress can accumulate ahead of a replication fork.

Topoisomerases transiently break DNA strands, alter topological relationships and reseal the DNA.

Some topoisomerases cut one strand; others cut both. Their activity allows replication to continue without uncontrolled torsional stress.

The same physical DNA sequence can therefore pass through multiple topological states during replication.

![Topology at a replication fork](/academic/bioinf-ug-101/m03/topology-at-fork.svg)$m03a_l12_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'replisome','theory','The replisome as a coordinated molecular machine',
$m03a_l12_s7$Replication proteins do not act as isolated enzymes scattered independently along DNA. They are organised into dynamic assemblies often called replisomes.

The replisome coordinates helicase activity, priming, leading- and lagging-strand polymerisation, clamp loading and maturation of newly synthesised DNA.

This coordination is essential because replication events are physically and temporally coupled at the fork.$m03a_l12_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'prok-euk','theory','Bacterial and eukaryotic replication machinery',
$m03a_l12_s8$The core logic of replication is conserved, but the molecular components differ across domains.

Bacteria often replicate one principal chromosome from a limited number of origins, whereas eukaryotic chromosomes use many origins. Protein names and polymerase specialisations also differ.

A rigorous learner should distinguish conserved **mechanistic principles** from organism-specific **molecular implementations**.$m03a_l12_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'ligase','theory','DNA ligase seals nicks',
$m03a_l12_s9$DNA ligase catalyses formation of a phosphodiester bond across an appropriate nick in the DNA backbone.

Ligase does not fill missing stretches of DNA by itself; it seals an existing nick when the adjacent 3′ hydroxyl and 5′ phosphate are properly positioned.

This distinction prevents a common misconception that ligase is a generic “DNA repair glue” capable of reconstructing any missing sequence.$m03a_l12_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'fork-coordination','theory','Coordinating two asymmetric strands',
$m03a_l12_s10$The leading and lagging polymerases must remain coordinated with fork progression despite their different synthesis patterns.

Models of the replisome often depict the lagging-strand template forming loops so polymerase movement can remain physically coordinated with the leading-strand machinery.

![Replication fork coordination](/academic/bioinf-ug-101/m03/fork-coordination.svg)

The exact architecture is dynamic, but the key idea is simultaneous management of two chemically asymmetric templates.$m03a_l12_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'fork-stalling','theory','Fork stalling and replication stress',
$m03a_l12_s11$Replication forks can slow or stall at DNA lesions, unusual DNA structures, tightly bound proteins, depleted nucleotide pools or difficult-to-replicate sequences.

![Fork stalling and restart](/academic/bioinf-ug-101/m03/fork-stalling.svg)

Persistent fork problems can generate DNA breaks or genome rearrangements. Cells therefore use checkpoint, stabilisation and restart mechanisms to protect replication intermediates.$m03a_l12_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'replication-errors','theory','Replication error becomes mutation only if it escapes correction',
$m03a_l12_s12$A misincorporated nucleotide is initially a replication error.

Proofreading can remove it immediately. Mismatch repair can correct it after synthesis. If the error persists and is copied in a later round, it becomes fixed as a stable sequence mutation.

This sequence of events explains why polymerase error rate is not identical to observed mutation rate.$m03a_l12_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'lesion-fork','theory','Lesions challenge replication forks',
$m03a_l12_s13$A DNA lesion encountered by a replication fork can stall the polymerase, alter fork structure or promote use of specialised polymerases.

Cells may repair the lesion, bypass it, remodel the fork or use homologous recombination to restart replication.

The final sequence outcome depends on which pathway acts and how accurately it restores information.$m03a_l12_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'fork-collapse','theory','Fork collapse and break formation',
$m03a_l12_s14$A persistently stalled replication fork can lose structural integrity and generate one-ended or two-ended DNA-break intermediates.

![Fork collapse to recombination](/academic/bioinf-ug-101/m03/fork-collapse-recombination.svg)

These structures can recruit homologous recombination pathways for restart or repair.

Thus replication stress and recombination are mechanistically connected.$m03a_l12_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'case1','worked_example','Case study: proofreading defect',
$m03a_l12_s15$Suppose a cell line acquires a defect that reduces proofreading efficiency while mismatch repair remains functional.

Immediate polymerase errors increase, but many may still be corrected by mismatch repair. The final mutation rate may rise, but not necessarily in direct proportion to the raw polymerase error increase.

The case illustrates layered fidelity: one repair system can partially compensate for another failure.$m03a_l12_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'bioinformatics','application','From molecular event to variant call',
$m03a_l12_s16$A molecular event becomes a bioinformatics result through several transformations:

$$
\text{molecular change}
\rightarrow
\text{DNA molecules in sample}
\rightarrow
\text{sequencing reads}
\rightarrow
\text{alignment/assembly}
\rightarrow
\text{variant call}
\rightarrow
\text{biological interpretation}.
$$

![Molecular event to variant call](/academic/bioinf-ug-101/m03/event-to-variant-call.svg)

Each arrow can introduce uncertainty. A variant call is therefore an analytical inference about underlying molecules.$m03a_l12_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'misconceptions','misconception','Common synthesis errors',
$m03a_l12_s17$Frequent errors include:

- equating polymerase error rate with mutation rate;
- treating every DNA lesion as a mutation;
- assuming repair always restores sequence perfectly;
- interpreting mutational signatures as unique fingerprints;
- ignoring selection when interpreting observed variants;
- assuming structural variants have only one possible molecular origin.

Strong reasoning keeps mechanism, sequence outcome and statistical inference distinct.$m03a_l12_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'mastery','mastery_check','Module mastery standard',
$m03a_l12_s18$M03 mastery requires an integrated model of replication, fork dynamics, proofreading, damage, repair, recombination and mutation fixation.

The learner should be able to trace a biological event from molecular mechanism to a possible genomic signature while explicitly stating uncertainty and alternative explanations.

This is the level of reasoning required before later courses introduce sequence analysis, variant calling, statistical genetics and cancer genomics.$m03a_l12_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'orientation','orientation','Antiparallel DNA creates two synthesis modes',
$m03a_l13_s1$At one replication fork, both daughter strands are synthesised chemically in the 5′→3′ direction, but the two parental templates are antiparallel. This geometry creates two different synthesis patterns.

The strand whose template can be read 3′→5′ in the direction of fork movement can be extended continuously. The opposite template must be copied in repeated short segments.

The terms **leading** and **lagging** therefore describe synthesis relative to fork movement, not different chemical directions of DNA polymerisation.$m03a_l13_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'derive-from-polarity','theory','Derive strand identity from polarity, not from page position',
$m03a_l13_s2$A robust method is:

1. draw the fork direction;
2. label the 5′ and 3′ ends of both parental templates;
3. remember that every new strand grows 5′→3′;
4. identify which daughter can grow toward the fork continuously.

This procedure works regardless of whether the fork points left or right and regardless of which strand is drawn above the other.

Memorising “top is leading” or “bottom is lagging” is therefore scientifically unsafe.$m03a_l13_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'leading','theory','Leading-strand synthesis',
$m03a_l13_s3$On the template oriented 3′→5′ toward the fork, DNA polymerase can synthesise the new strand continuously in the same direction as fork movement.

This product is called the **leading strand**.

Continuous does not mean absolutely uninterrupted at the molecular level; it means that fork geometry permits extended synthesis from one primer without repeated re-priming for every short segment.$m03a_l13_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'lagging','theory','Lagging-strand synthesis',
$m03a_l13_s4$The opposite template is oriented 5′→3′ toward the fork. Because polymerase still synthesises only 5′→3′, this strand must be copied discontinuously.

![Leading and lagging strands](/academic/bioinf-ug-101/m03/leading-lagging.svg)

Short DNA segments are synthesised away from the fork and later joined. These segments are called **Okazaki fragments**.$m03a_l13_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'okazaki','theory','Okazaki fragments',
$m03a_l13_s5$Each Okazaki fragment begins with a new primer. DNA synthesis extends from that primer until the fragment reaches DNA synthesised from a previous primer.

Fragment length differs between organisms and cellular systems.

The biological importance is conceptual: discontinuous synthesis is a necessary consequence of antiparallel templates plus unidirectional polymerase chemistry.$m03a_l13_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'lagging-priming','theory','Repeated priming on the lagging strand',
$m03a_l13_s6$As helicase exposes new lagging-strand template, primase repeatedly creates new primers close to the advancing fork. Each primer supplies a 3′ hydroxyl from which a DNA polymerase can extend a new Okazaki fragment.

This repeated priming is necessary because the template becomes available in the direction opposite to continuous polymerase movement.

The lagging strand therefore contains many initiation events even though the chromosome is copied within one coordinated replisome.$m03a_l13_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'primer-removal','theory','Primer removal and fragment maturation',
$m03a_l13_s7$RNA-containing primers must be removed or processed, the resulting gaps filled with DNA, and remaining nicks sealed.

The exact enzymes differ between bacteria and eukaryotes, but the functional tasks are conserved:

1. primer removal;
2. DNA replacement synthesis;
3. nick ligation.

Lagging-strand replication is therefore not complete when polymerase first produces an Okazaki fragment.

![Okazaki fragment maturation](/academic/bioinf-ug-101/m03/okazaki-maturation.svg)$m03a_l13_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'bacterial-euk-maturation','theory','Bacterial and eukaryotic fragment maturation',
$m03a_l13_s8$The functional tasks of lagging-strand maturation are conserved: remove primer material, replace it with DNA and seal the remaining nick.

Bacteria and eukaryotes use different enzyme combinations to accomplish these tasks. The mechanistic lesson is more important than memorising one organism's protein list.

A mature explanation should therefore separate the conserved **problem** from the lineage-specific **solution**.$m03a_l13_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'trombone','theory','The trombone-loop model of lagging synthesis',
$m03a_l13_s9$A lagging-strand template can form a transient loop so that the lagging polymerase complex remains physically associated with the replisome while synthesising each fragment 5′→3′.

The loop grows during fragment synthesis and is reorganised when the polymerase completes one fragment and initiates another.

This model helps reconcile an apparent contradiction: the two polymerases can remain coordinated even though their immediate template directions differ.$m03a_l13_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'fragment-length','theory','Okazaki-fragment length is biologically regulated',
$m03a_l13_s10$Okazaki fragments are not arbitrary pieces generated by broken replication. Their characteristic lengths reflect priming frequency, chromatin context and replication machinery.

Fragment lengths differ substantially between bacterial and eukaryotic systems.

Thus a lagging strand is discontinuous by design, not because the replication fork is defective.$m03a_l13_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'ligase-role','theory','Ligase completes continuity but does not fill missing sequence',
$m03a_l13_s11$After primer removal and replacement synthesis, adjacent DNA segments can remain separated by a nick. DNA ligase catalyses phosphodiester-bond formation to restore backbone continuity.

Ligase cannot infer a long missing sequence and is not a substitute for polymerase.

This role distinction is useful whenever students describe ligase vaguely as “the enzyme that joins DNA.”$m03a_l13_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'fidelity-asymmetry','theory','Fidelity must be maintained on both synthesis modes',
$m03a_l13_s12$Leading and lagging strands use different synthesis patterns, but both require high replication fidelity.

Lagging synthesis contains many primer–fragment junctions and maturation steps, creating additional molecular transitions that must be coordinated accurately.

Genome maintenance therefore depends not only on polymerase base selection but also on correct primer processing, gap filling and ligation.$m03a_l13_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'strand-bias','application','Replication-strand asymmetry in genomic data',
$m03a_l13_s13$Replication can create strand-specific molecular environments. Damage exposure, polymerase usage or repair efficiency may differ between the two template orientations.

As a result, mutation patterns can show replication-strand asymmetry.

Such patterns are population-level or genome-wide inferences; the reference sequence itself does not explicitly label every historical leading or lagging synthesis event.$m03a_l13_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'quantitative-fragments','worked_example','Worked example: approximate fragment count',
$m03a_l13_s14$Suppose a simplified 100-kb lagging-strand region were synthesised using an average Okazaki-fragment length of 200 bp.

A rough fragment count would be

$$
\frac{100000}{200}=500.
$$

This is an order-of-magnitude calculation. Real fragment lengths vary, and the purpose is to appreciate how repeated priming can create hundreds of maturation events across a modest genomic interval.$m03a_l13_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'worked','worked_example','Worked example: identify strand mode at a fork',
$m03a_l13_s15$At a fork moving rightward, suppose the upper parental template runs

`3' → 5'`

from left to right. The new upper daughter can be synthesised continuously 5′→3′ toward the right and is therefore the leading strand.

The lower parental template runs 5′→3′ toward the right, so its daughter must be synthesised in fragments oriented 5′→3′ away from the fork.

The answer follows from geometry, not from memorising which strand is drawn on top.$m03a_l13_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'problem','practice','Strand-orientation problem class',
$m03a_l13_s16$For each fork diagram:

1. label parental 5′ and 3′ ends;
2. label the fork direction;
3. draw all new DNA 5′→3′;
4. identify leading and lagging products;
5. mark RNA-containing primers;
6. indicate where ligase action is eventually required.

Then rotate the diagram by 180° and repeat. If the answer changes only because the picture moved, the reasoning is not yet robust.$m03a_l13_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'misconceptions','misconception','Common fork-geometry misconceptions',
$m03a_l13_s17$Frequent errors include:

- saying the leading strand is always the upper strand in diagrams;
- calling the lagging strand 3′→5′ synthesis;
- forgetting that each Okazaki fragment is synthesised 5′→3′;
- saying ligase synthesises the missing DNA between fragments;
- assuming every licensed origin fires;
- treating fork stalling as automatically equivalent to mutation.

The repair is to redraw strand directions before naming replication products.$m03a_l13_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'mastery','mastery_check','Mastery standard',
$m03a_l13_s18$Mastery requires explaining origin initiation, licensing, bidirectional forks, leading/lagging asymmetry, Okazaki fragments, primer maturation, ligation, fork coordination, replication timing, termination and replication stress.

The learner should be able to derive strand behaviour from 5′/3′ orientation rather than from a memorised cartoon.$m03a_l13_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'orientation','orientation','Damage is not the same thing as mutation',
$m03a_l14_s1$DNA molecules undergo chemical damage continually. A **DNA lesion** is an abnormal molecular structure; a **mutation** is a heritable change in DNA sequence.

![Damage to mutation pathway](/academic/bioinf-ug-101/m03/damage-to-mutation.svg)

A lesion can be repaired accurately and leave no mutation. If it persists into replication or is processed inaccurately, it can contribute to mutation.$m03a_l14_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'sources','theory','Endogenous and exogenous damage',
$m03a_l14_s2$DNA damage arises from internal metabolism and external exposures.

Endogenous sources include spontaneous hydrolysis, reactive oxygen species and replication-associated problems. Exogenous sources include ultraviolet radiation, ionising radiation and chemical mutagens.

The same lesion class can sometimes arise from more than one source, so lesion identity does not always uniquely identify exposure history.$m03a_l14_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'depurination','theory','Spontaneous base loss and abasic sites',
$m03a_l14_s3$Purine bases can be lost through spontaneous hydrolysis of the glycosidic bond, leaving an **abasic** or AP site.

An AP site lacks the information needed for normal base pairing.

Repair systems can restore the correct sequence by using the undamaged complementary strand as a template.$m03a_l14_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'deamination','theory','Deamination changes base chemistry',
$m03a_l14_s4$Cytosine can undergo deamination to form uracil. If unrepaired, the altered base can pair differently during replication and contribute to sequence substitution.

5-methylcytosine can deaminate to thymine, producing a mismatch involving two normal DNA bases, which can make recognition more challenging.

Chemical modification therefore changes mutational vulnerability.$m03a_l14_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'oxidative','theory','Oxidative DNA damage',
$m03a_l14_s5$Reactive oxygen species can modify DNA bases and the sugar–phosphate backbone.

A commonly discussed oxidative lesion is 8-oxo-guanine, which can mispair during replication and contribute to characteristic substitution patterns.

The presence of an oxidative lesion is a molecular event; a mutational signature emerges only after lesions, repair, replication and selection interact across many sites.$m03a_l14_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'uv','theory','Ultraviolet-induced photoproducts',
$m03a_l14_s6$Ultraviolet radiation can induce covalent links between adjacent pyrimidines, distorting the DNA helix.

![UV lesion and repair](/academic/bioinf-ug-101/m03/uv-lesion.svg)

Bulky helix-distorting lesions are important substrates for nucleotide excision repair in many organisms.

A UV-associated mutation pattern in a genome is an inference from accumulated sequence changes, not direct observation of the original photoproducts.$m03a_l14_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'strand-breaks','theory','Single- and double-strand breaks',
$m03a_l14_s7$DNA backbones can break on one strand or both.

Single-strand breaks can often be repaired using the intact opposite strand and nearby DNA as structural context. Double-strand breaks are more dangerous because both strands are discontinuous.

Repair pathway choice for double-strand breaks is therefore a major determinant of genome stability.$m03a_l14_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'ber','theory','Base excision repair',
$m03a_l14_s8$**Base excision repair (BER)** typically handles small, non-bulky base lesions.

A DNA glycosylase recognises a damaged or inappropriate base and removes it, creating an AP site. Additional enzymes process the site, DNA synthesis restores the missing nucleotide(s), and ligase seals the backbone.

![Base excision repair](/academic/bioinf-ug-101/m03/base-excision-repair.svg)

BER illustrates lesion-specific recognition followed by general DNA restoration steps.$m03a_l14_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'ner','theory','Nucleotide excision repair',
$m03a_l14_s9$**Nucleotide excision repair (NER)** removes short stretches of DNA surrounding bulky, helix-distorting lesions.

The damaged strand is incised on both sides of the lesion, an oligonucleotide containing the damage is removed, DNA polymerase fills the gap using the intact strand, and ligase seals the remaining nick.

NER repairs a damaged region rather than simply removing one modified base.$m03a_l14_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'mmr','theory','Mismatch repair',
$m03a_l14_s10$Mismatch repair corrects replication errors that escape polymerase proofreading.

![Mismatch repair](/academic/bioinf-ug-101/m03/mismatch-repair.svg)

The system must identify the mismatch and preferentially correct the newly synthesised strand rather than altering the original template.

Mismatch repair therefore depends on both lesion recognition and strand discrimination.$m03a_l14_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'direct','theory','Direct reversal and specialised repair',
$m03a_l14_s11$Not every lesion requires excision. Some damage can be reversed directly by enzymes that chemically restore the original base or remove a damaging adduct.

Different organisms possess different repertoires of direct-reversal systems.

Repair biology is therefore best understood as a collection of strategies matched to lesion chemistry rather than one universal pathway.$m03a_l14_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'tolerance','theory','Damage tolerance versus repair',
$m03a_l14_s12$Cells can sometimes tolerate lesions temporarily rather than remove them immediately.

Specialised polymerases can synthesise across damaged templates through **translesion synthesis**. This can prevent fork collapse but may have lower fidelity than normal replication.

Damage tolerance keeps replication moving; it is not necessarily equivalent to lesion repair.$m03a_l14_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'worked','worked_example','Worked example: damage versus mutation',
$m03a_l14_s13$A cytosine in one DNA molecule is chemically deaminated. Before the next S phase, repair restores the correct cytosine.

Result: a lesion occurred, but no mutation was fixed into the replicated sequence.

If the lesion persisted and replication produced a stable base substitution in descendant molecules, then a mutation would have arisen.

This distinction is essential when interpreting sequencing data: sequencing usually reveals stable sequence outcomes, not every transient lesion that preceded them.

![Mutation spectrum to signature](/academic/bioinf-ug-101/m03/mutational-signatures.svg)$m03a_l14_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'pathway-choice','application','Choosing a repair pathway by lesion type',
$m03a_l14_s14$A useful reasoning framework is:

- small altered base → consider BER-like logic;
- bulky helix distortion → consider NER-like logic;
- replication mismatch → consider MMR;
- double-strand break → consider HR/NHEJ-family mechanisms;
- lesion blocking replication → consider repair plus tolerance/restart pathways.

These are conceptual mappings, not absolute one-lesion-one-pathway rules. Pathways overlap and organismal details matter.

![DNA repair pathway map](/academic/bioinf-ug-101/m03/repair-pathway-map.svg)$m03a_l14_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'misconceptions','misconception','Common damage-and-repair misconceptions',
$m03a_l14_s15$Frequent errors include:

- using damage and mutation as synonyms;
- assuming every lesion causes mutation;
- assuming every mutation reveals a unique exposure;
- treating BER, NER and MMR as interchangeable;
- calling translesion synthesis a high-fidelity repair pathway;
- assuming sequencing directly measures historical lesions.

Correct reasoning tracks lesion chemistry, repair, replication and final sequence outcome separately.$m03a_l14_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'mastery','mastery_check','Mastery standard',
$m03a_l14_s16$Mastery requires distinguishing lesion from mutation, explaining major endogenous/exogenous damage classes, and comparing BER, NER, MMR, direct reversal and tolerance mechanisms.

A distinction-level learner can connect lesion chemistry to repair logic while avoiding overclaiming from final sequence patterns.$m03a_l14_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'double-strand-break-repair','orientation','Double-strand breaks require pathway decisions',
$m03a_l14_s17$A double-strand break interrupts both strands of the DNA duplex. Because continuity is lost on both strands, repair is more complex than fixing a single damaged base.

Two broad strategies dominate introductory reasoning:

- **homologous recombination (HR)**, which uses a homologous DNA template;
- **end joining**, which reconnects broken DNA ends with less dependence on extensive homology.

![Double-strand break pathway choice](/academic/bioinf-ug-101/m03/dsb-pathway-choice.svg)$m03a_l14_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'nhej','theory','Non-homologous end joining',
$m03a_l14_s18$**Non-homologous end joining (NHEJ)** repairs double-strand breaks by capturing and reconnecting DNA ends without requiring a long homologous template.

![Homologous recombination versus end joining](/academic/bioinf-ug-101/m03/hr-vs-nhej.svg)

If ends are chemically compatible, repair can sometimes preserve sequence well. If ends require processing, small insertions or deletions can arise.$m03a_l14_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'hr-purpose','theory','Homologous recombination as template-guided repair',
$m03a_l15_s1$Homologous recombination can repair a DNA break by using an intact homologous sequence as a template.

In mitotic cells, the sister chromatid is often an ideal donor because it is highly similar and nearby after replication.

HR can therefore restore lost sequence information with high fidelity, although recombination outcomes are not always genetically neutral.$m03a_l15_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'resection','theory','End resection creates single-stranded DNA',
$m03a_l15_s2$A key early step in many HR pathways is processing of broken DNA ends to generate 3′ single-stranded overhangs.

These single-stranded regions are coated by DNA-binding proteins and recombination factors.

Resection commits the break away from simple direct ligation and toward homology-dependent processing.$m03a_l15_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'strand-invasion','theory','Strand invasion',
$m03a_l15_s3$A recombinase-coated 3′ single-stranded end searches for homologous duplex DNA and invades a matching region.

![Strand invasion](/academic/bioinf-ug-101/m03/strand-invasion.svg)

The invading strand pairs with the complementary strand of the donor duplex, creating a displacement loop.

Homology recognition is therefore both a sequence-comparison problem and a physical molecular event.$m03a_l15_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'dna-synthesis','theory','Repair synthesis from the invaded strand',
$m03a_l15_s4$Once the invading 3′ end is paired with homologous template DNA, DNA polymerase can extend it.

The donor provides sequence information missing from the broken molecule.

This use of an intact homologous template explains why HR is generally more accurate than simply reconnecting incompatible or processed ends.$m03a_l15_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'junctions','theory','Holliday-junction logic',
$m03a_l15_s5$Recombination intermediates can contain crossed-strand structures classically represented as Holliday junctions.

![Holliday junction](/academic/bioinf-ug-101/m03/holliday-junction.svg)

Branch migration can move the junction along homologous DNA, while resolution or dissolution pathways determine final products.

The exact intermediates vary among recombination pathways, but junction models provide a powerful framework for understanding exchange between homologous molecules.$m03a_l15_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'crossover','theory','Crossover and non-crossover outcomes',
$m03a_l15_s6$Homologous recombination can produce crossover or non-crossover products depending on how intermediates are processed.

A **crossover** exchanges chromosome arms flanking the recombination region. A **non-crossover** repairs or copies information without reciprocal exchange of the surrounding chromosome arms.

In meiosis, controlled crossovers have important roles in genetic diversity and chromosome segregation.$m03a_l15_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'gene-conversion','theory','Gene conversion',
$m03a_l15_s7$Recombination can produce **gene conversion**, a non-reciprocal transfer of sequence information.

If mismatched sequences form within heteroduplex DNA, repair can cause one allele's sequence to replace the other's locally.

Gene conversion shows why recombination is not always equivalent to symmetric exchange.$m03a_l15_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'alt-ej','theory','Alternative end-joining pathways',
$m03a_l15_s8$Cells can also use alternative end-joining mechanisms that rely on limited microhomology or different protein machinery.

These pathways can be more mutagenic and may generate characteristic deletions or rearrangements.

The broad lesson is that “end joining” is not one single molecular mechanism.$m03a_l15_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'pathway-choice','theory','What influences HR versus end joining',
$m03a_l15_s9$Pathway choice depends on cell-cycle stage, availability of a homologous template, end structure, chromatin context, resection control and repair protein activity.

HR is favoured when a sister chromatid is available, particularly after DNA replication. End joining can operate more broadly across the cell cycle.

Pathway choice is therefore biological context, not a property encoded solely by the break's coordinate.$m03a_l15_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'meiotic','theory','Meiotic recombination',
$m03a_l15_s10$Meiosis deliberately generates programmed DNA breaks that initiate homologous recombination between homologous chromosomes.

Crossovers create new combinations of parental alleles and contribute to accurate chromosome segregation.

Meiotic recombination therefore uses DNA-break chemistry as a normal developmental mechanism rather than merely responding to accidental damage.$m03a_l15_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'mapping','application','Recombination and genetic mapping',
$m03a_l15_s11$Recombination frequency between loci historically provided a way to infer relative genetic distance.

Loci that are farther apart on a chromosome generally have more opportunity for crossover between them, although the relationship is not perfectly linear over long distances.

Genetic distance therefore reflects recombination behaviour rather than physical base-pair distance directly.$m03a_l15_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'loss-heterozygosity','application','Recombination and loss of heterozygosity',
$m03a_l15_s12$Repair using homologous sequences can sometimes alter allele relationships across a region.

Mitotic recombination, gene conversion or chromosome-level events can contribute to **loss of heterozygosity**, in which a previously heterozygous region becomes effectively homozygous.

This is particularly important in cancer genomics when tumour-suppressor loci are involved.$m03a_l15_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'worked','worked_example','Worked example: infer likely repair consequences',
$m03a_l15_s13$A double-strand break is repaired using a sister chromatid with nearly identical sequence.

This is compatible with high-fidelity HR-like repair.

A second break is rejoined after several nucleotides are removed from both ends. The repaired chromosome contains a small deletion. This is compatible with mutagenic end-processing during end joining.

The sequence outcome can suggest mechanism, but final sequence alone may not prove one unique repair pathway.$m03a_l15_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'recombination-data','application','What recombination leaves in genomic data',
$m03a_l15_s14$Population and pedigree data can reveal recombination breakpoints statistically. Long haplotypes can be broken and reshuffled across generations.

Structural rearrangements can also bear signatures of repair mechanisms, such as local microhomology.

Bioinformatics infers these historical events from present-day sequence patterns; it usually does not observe the original molecular repair event directly.$m03a_l15_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'rearrangements','theory','Genome maintenance failure can produce structural variation',
$m03a_l15_s15$Broken DNA ends can be rejoined incorrectly, producing deletions, duplications, inversions, translocations or complex rearrangements.

Replication-template switching and recombination errors can also contribute to structural variation.

Large-scale genome architecture can therefore retain evidence of genome-maintenance history beyond single-base substitutions.$m03a_l15_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'repair-defect','theory','Repair defects reshape mutation spectra',
$m03a_l15_s16$If a DNA repair pathway is defective, lesions normally corrected by that pathway may persist and generate characteristic mutation patterns.

![Repair defect to mutation spectrum](/academic/bioinf-ug-101/m03/repair-defect-spectrum.svg)

This principle underlies the interpretation of some mutational signatures and hereditary genome-instability syndromes.

However, one observed spectrum may still reflect multiple interacting processes.$m03a_l15_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'misconceptions','misconception','Common recombination misconceptions',
$m03a_l15_s17$Frequent errors include:

- assuming HR always creates a crossover;
- treating NHEJ as necessarily catastrophic;
- equating genetic distance with physical distance;
- assuming every recombination event occurs during meiosis;
- treating gene conversion as reciprocal exchange;
- assuming a sequence scar uniquely identifies one repair pathway.

Correct reasoning separates molecular mechanism, possible products and inferential evidence.$m03a_l15_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'mastery','mastery_check','Mastery standard',
$m03a_l15_s18$Mastery requires explaining resection, strand invasion, repair synthesis, junction processing, crossover/non-crossover outcomes, gene conversion, NHEJ and pathway choice.

A distinction-level learner can connect molecular repair to genetic and genomic patterns while stating what can and cannot be inferred from sequence outcomes alone.

![Genome maintenance network](/academic/bioinf-ug-101/m03/genome-maintenance-network.svg)$m03a_l15_s18$,
180,'draft');

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'teaching_strategy','M03 · L11 · Principles before protein names',
$m03a_l11_ti1$Begin with semi-conservative copying, polarity, primer dependence, origins and fidelity before naming detailed fork proteins.$m03a_l11_ti1$,
'tutor_and_ai','undergraduate',4,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'explanation_variant','M03 · L11 · Three replication views',
$m03a_l11_ti2$Represent replication as complementary sequence copying, nucleotide-addition chemistry and chromosome-scale origin-to-termination progression.$m03a_l11_ti2$,
'tutor_and_ai','undergraduate',4,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'misconception','M03 · L11 · Directionality diagnostic',
$m03a_l11_ti3$Diagnose any claim that new DNA can be synthesised 3′→5′ or that the template and daughter run in the same direction.$m03a_l11_ti3$,
'tutor_and_ai','undergraduate',4,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'diagnostic_question','M03 · L11 · Opening question',
$m03a_l11_ti4$Ask why copying one chromosome requires origins and moving forks rather than simply duplicating a sequence string.$m03a_l11_ti4$,
'tutor_and_ai','undergraduate',4,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'intervention_strategy','M03 · L11 · Repair principle confusion',
$m03a_l11_ti5$If origins, primers and proofreading blur together, ask which problem each solves: initiation location, chemical starting point or error correction.$m03a_l11_ti5$,
'tutor_and_ai','undergraduate',4,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'socratic_sequence','M03 · L11 · From origin to daughter duplex',
$m03a_l11_ti6$Ask where copying starts, which direction polymerase can extend, how accuracy is checked and when replication is complete.$m03a_l11_ti6$,
'tutor_and_ai','undergraduate',4,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'example_ladder','M03 · L11 · Scale ladder',
$m03a_l11_ti7$Move from one phosphodiester bond to one fork, one origin pair and a whole chromosome.$m03a_l11_ti7$,
'tutor_and_ai','undergraduate',4,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=11
limit 1),
'mastery_criterion','M03 · L11 · L11 mastery criterion',
$m03a_l11_ti8$Mastery requires deriving directionality and semiconservative logic, explaining origins/licensing and distinguishing raw polymerase error from final mutation.$m03a_l11_ti8$,
'tutor_and_ai','undergraduate',4,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'teaching_strategy','M03 · L12 · Teach enzymes as problem-solvers',
$m03a_l12_ti1$For every fork component ask what physical or chemical obstacle would arise without it.$m03a_l12_ti1$,
'tutor_and_ai','undergraduate',4,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'explanation_variant','M03 · L12 · Replisome versus parts list',
$m03a_l12_ti2$Explain fork machinery first as coordinated functions, then map named enzymes onto those functions.$m03a_l12_ti2$,
'tutor_and_ai','undergraduate',4,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'misconception','M03 · L12 · Ligase/polymerase/helicase diagnostic',
$m03a_l12_ti3$Diagnose role confusion by giving a nick, an unwound template and a missing DNA segment and asking which enzyme class acts on each.$m03a_l12_ti3$,
'tutor_and_ai','undergraduate',4,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'diagnostic_question','M03 · L12 · Fork-machinery diagnostic',
$m03a_l12_ti4$Ask the learner to narrate what helicase, SSB/RPA, primase, polymerase, clamp, topoisomerase and ligase are doing at one fork.$m03a_l12_ti4$,
'tutor_and_ai','undergraduate',4,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'intervention_strategy','M03 · L12 · When protein names dominate',
$m03a_l12_ti5$Hide names and require functional descriptions before allowing nomenclature.$m03a_l12_ti5$,
'tutor_and_ai','undergraduate',4,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'socratic_sequence','M03 · L12 · Mechanical chain',
$m03a_l12_ti6$Ask what unwinding creates, what stabilises ssDNA, what initiates synthesis, what provides processivity and what resolves topology.$m03a_l12_ti6$,
'tutor_and_ai','undergraduate',4,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'example_ladder','M03 · L12 · Stress ladder',
$m03a_l12_ti7$Move from a normal replisome to pausing, stalling, fork protection and collapse/restart.$m03a_l12_ti7$,
'tutor_and_ai','undergraduate',4,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=12
limit 1),
'mastery_criterion','M03 · L12 · L12 mastery criterion',
$m03a_l12_ti8$Mastery requires mapping each replication-fork component to the molecular problem it solves and explaining replisome coordination.$m03a_l12_ti8$,
'tutor_and_ai','undergraduate',4,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'teaching_strategy','M03 · L13 · Always derive from polarity',
$m03a_l13_ti1$Start every leading/lagging problem by labelling 5′ and 3′ ends and fork direction.$m03a_l13_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'explanation_variant','M03 · L13 · Continuous versus discontinuous synthesis',
$m03a_l13_ti2$Use geometry, not memorised top/bottom labels, to explain leading and lagging behaviour.$m03a_l13_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'misconception','M03 · L13 · Lagging does not mean 3′→5′',
$m03a_l13_ti3$Diagnose the common error explicitly: every Okazaki fragment still grows 5′→3′.$m03a_l13_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'diagnostic_question','M03 · L13 · Rotated-fork diagnostic',
$m03a_l13_ti4$Rotate a familiar fork diagram and require unchanged mechanistic reasoning.$m03a_l13_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'intervention_strategy','M03 · L13 · Repair orientation mistakes',
$m03a_l13_ti5$Have the learner draw arrows for both template reading and daughter synthesis before naming strands.$m03a_l13_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'socratic_sequence','M03 · L13 · Okazaki sequence',
$m03a_l13_ti6$Ask why repeated priming is needed, how fragments mature and where ligase acts.$m03a_l13_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'example_ladder','M03 · L13 · Fragment ladder',
$m03a_l13_ti7$Move from one primer to one Okazaki fragment, a looped lagging template and hundreds of fragments across a region.$m03a_l13_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=13
limit 1),
'mastery_criterion','M03 · L13 · L13 mastery criterion',
$m03a_l13_ti8$Mastery requires diagram-independent leading/lagging derivation, fragment maturation logic and correct ligase/primer roles.$m03a_l13_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'teaching_strategy','M03 · L14 · Classify before repairing',
$m03a_l14_ti1$Require every example to be labelled as altered base, bulky lesion, mismatch, strand break or fixed mutation before selecting a pathway.$m03a_l14_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'explanation_variant','M03 · L14 · Repair by molecular operation',
$m03a_l14_ti2$Compare base removal, oligonucleotide excision, post-replicative mismatch correction and break repair rather than memorising acronyms alone.$m03a_l14_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'misconception','M03 · L14 · Damage is not mutation',
$m03a_l14_ti3$Diagnose any claim that a lesion automatically changes inherited sequence.$m03a_l14_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'diagnostic_question','M03 · L14 · Pathway diagnostic',
$m03a_l14_ti4$Give four lesion geometries and ask which repair logic is most appropriate and why.$m03a_l14_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'intervention_strategy','M03 · L14 · When pathways become a dictionary',
$m03a_l14_ti5$Ask what is recognised, what is removed, what template restores information and what seals the final backbone.$m03a_l14_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'socratic_sequence','M03 · L14 · Evidence chain',
$m03a_l14_ti6$Ask lesion → repair opportunity → replication → fixed sequence outcome → observed sequencing pattern.$m03a_l14_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'example_ladder','M03 · L14 · Damage ladder',
$m03a_l14_ti7$Move from deamination to UV distortion, mismatch, single-strand break and double-strand break.$m03a_l14_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=14
limit 1),
'mastery_criterion','M03 · L14 · L14 mastery criterion',
$m03a_l14_ti8$Mastery requires damage/mutation separation and mechanistic comparison of BER, NER, MMR and double-strand-break repair.$m03a_l14_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'teaching_strategy','M03 · L15 · Teach recombination as information exchange',
$m03a_l15_ti1$Frame homologous recombination as template-guided sequence recovery and possible genetic exchange.$m03a_l15_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'explanation_variant','M03 · L15 · Molecular and genetic outcomes',
$m03a_l15_ti2$Link resection/strand invasion/junction processing to crossover, non-crossover, gene conversion and structural consequences.$m03a_l15_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'misconception','M03 · L15 · HR does not equal crossover',
$m03a_l15_ti3$Diagnose the assumption that every homologous-recombination event exchanges chromosome arms.$m03a_l15_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'diagnostic_question','M03 · L15 · Break-outcome diagnostic',
$m03a_l15_ti4$Given one DSB and a sister chromatid, ask for plausible HR and end-joining outcomes and what sequence scars could remain.$m03a_l15_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'intervention_strategy','M03 · L15 · Avoid unique-mechanism overclaims',
$m03a_l15_ti5$Require at least one alternative explanation when inferring repair mechanism from breakpoint sequence alone.$m03a_l15_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'socratic_sequence','M03 · L15 · From break to genome structure',
$m03a_l15_ti6$Ask how resection, homology search, repair synthesis and resolution can preserve or alter chromosome architecture.$m03a_l15_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'example_ladder','M03 · L15 · Consequence ladder',
$m03a_l15_ti7$Move from faithful sister-chromatid repair to crossover, gene conversion, LOH and structural rearrangement.$m03a_l15_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(select l.id from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M03'
  and l.lesson_number=15
limit 1),
'mastery_criterion','M03 · L15 · L15 mastery criterion',
$m03a_l15_ti8$Mastery requires explaining HR intermediates, crossover/non-crossover outcomes, end joining, gene conversion and genome-stability consequences.$m03a_l15_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

do $verify$
declare v_sections integer; v_ti integer; v_visual_sections integer; v_bad_s integer; v_bad_ti integer; v_legacy integer; v_min_s integer; v_max_s integer; v_min_ti integer; v_max_ti integer;
begin
 select count(*) into v_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03';
 select count(*) into v_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03';
 select min(n),max(n) into v_min_s,v_max_s from(select l.id,count(s.id)n from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id left join public.academic_lesson_sections s on s.lesson_id=l.id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03' and l.lesson_number between 11 and 15 group by l.id)q;
 select min(n),max(n) into v_min_ti,v_max_ti from(select l.id,count(ti.id)n from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03' and l.lesson_number between 11 and 15 group by l.id)q;
 select count(*) into v_visual_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03' and s.body like '%/academic/bioinf-ug-101/m03/%.svg%';
 select count(*) into v_bad_s from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03' and s.lifecycle_status<>'draft';
 select count(*) into v_bad_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03' and ti.lifecycle_status<>'draft';
 select count(*) into v_legacy from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id
 where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M03' and (position('\(' in s.body)>0 or position('\)' in s.body)>0 or position('\[' in s.body)>0 or position('\]' in s.body)>0);
 if v_sections<>90 then raise exception 'M03 sections expected 90, found %',v_sections; end if;
 if v_ti<>40 then raise exception 'M03 TI expected 40, found %',v_ti; end if;
 if v_min_s<>18 or v_max_s<>18 then raise exception 'M03 section spread %, %',v_min_s,v_max_s; end if;
 if v_min_ti<>8 or v_max_ti<>8 then raise exception 'M03 TI spread %, %',v_min_ti,v_max_ti; end if;
 if v_visual_sections<>24 then raise exception 'M03 visual-bearing sections expected 24, found %',v_visual_sections; end if;
 if v_bad_s<>0 or v_bad_ti<>0 then raise exception 'M03 non-draft rows detected'; end if;
 if v_legacy<>0 then raise exception 'M03 legacy math delimiters detected: %',v_legacy; end if;
end;
$verify$;

commit;