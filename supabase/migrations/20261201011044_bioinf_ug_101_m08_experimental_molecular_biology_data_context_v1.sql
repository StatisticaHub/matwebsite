-- BIOINF-UG-101 M08 · Experimental Molecular Biology & Biological Data Context
-- 5 lessons · 130 scholarly sections · 50 teaching-intelligence records · 30 SVG visuals · all draft

begin;

create temporary table _m08_expected(lesson_number int primary key,title text) on commit drop;
insert into _m08_expected values
(38,'PCR, qPCR & Molecular Amplification'),
(39,'Molecular Cloning, Blotting & Experimental Validation'),
(40,'Principles of DNA & RNA Sequencing'),
(41,'Biological Samples, Replicates, Controls & Experimental Variation'),
(42,'From Molecular Experiment to Bioinformatics Dataset');


create temporary table _m08_lessons on commit drop as
select l.id,l.lesson_number,l.title,l.lifecycle_status
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
join _m08_expected e on e.lesson_number=l.lesson_number and e.title=l.title
where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and c.code='BIOINF-UG-101'
  and m.module_key='M08';

do $preflight$
declare
  v_lessons int;
  v_bad int;
  v_sections int;
  v_ti int;
begin
  select count(*) into v_lessons from _m08_lessons;
  if v_lessons<>5 then
    raise exception 'M08 architecture mismatch: expected 5 exact lessons, found %',v_lessons;
  end if;

  select count(*) into v_bad from _m08_lessons where lifecycle_status<>'draft';
  if v_bad<>0 then
    raise exception 'M08 preflight failed: % lesson rows are not draft',v_bad;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections
  where lesson_id in (select id from _m08_lessons);

  select count(*) into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in (select id from _m08_lessons);

  if v_sections<>0 or v_ti<>0 then
    raise exception 'M08 target not empty: sections=%, teaching_intelligence=%',v_sections,v_ti;
  end if;
end;
$preflight$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','PCR amplifies defined molecular targets',
$m08_l38_s1$
Polymerase chain reaction (PCR) uses cycles of denaturation, primer annealing and polymerase extension to enrich a chosen DNA region. The key intellectual task is to connect primer design, template molecules and cycle behaviour to what the final signal can—and cannot—tell us.
$m08_l38_s1$,
10,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m08_l38_s2$
Learners should already understand DNA strand polarity, complementarity and polymerase directionality. Diagnostic: if two primers both bind the same strand orientation, can standard PCR amplify the intended intervening fragment? No. Primers must face toward one another on opposite template strands.
$m08_l38_s2$,
20,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cycle','theory','The PCR cycle',
$m08_l38_s3$
A standard cycle contains denaturation to separate strands, annealing to allow primer binding and extension to synthesize new DNA. Repetition creates geometric enrichment of molecules bounded by the primer-defined target.

![PCR cycle](/academic/bioinf-ug-101/m08/pcr-cycle.svg)
$m08_l38_s3$,
30,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'primer-logic','theory','Primer orientation and target definition',
$m08_l38_s4$
The forward and reverse primers define the boundaries of the amplified region. Their 3′ ends point toward the sequence to be copied because DNA polymerase extends only from an existing 3′ hydroxyl in the 5′→3′ direction.

![Primer orientation](/academic/bioinf-ug-101/m08/primer-orientation.svg)
$m08_l38_s4$,
40,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'amplicon','theory','The amplicon',
$m08_l38_s5$
The amplified fragment is called the amplicon. Its identity depends on the reference sequence, primer-binding positions, template structure and any variants affecting those primer sites.
$m08_l38_s5$,
50,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ideal-doubling','derivation','Ideal amplification',
$m08_l38_s6$
In an idealised model with perfect doubling, starting from $N_0$ molecules, after $c$ cycles

$$
N_c=N_0 2^c.
$$

Real reactions deviate because reagent depletion, incomplete extension and competition reduce efficiency.
$m08_l38_s6$,
60,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'efficiency','derivation','Amplification efficiency',
$m08_l38_s7$
A more general model is

$$
N_c=N_0(1+E)^c,
$$

where $E=1$ represents perfect doubling. Values below one reflect incomplete amplification. This equation explains why modest efficiency differences can produce large abundance differences after many cycles.

![PCR amplification model](/academic/bioinf-ug-101/m08/pcr-amplification.svg)
$m08_l38_s7$,
70,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'plateau','theory','Why PCR eventually plateaus',
$m08_l38_s8$
PCR does not grow exponentially forever. Primers and dNTPs become limiting, polymerase activity declines, product reannealing competes with primer annealing, and inhibitors accumulate. End-point product amount therefore need not be proportional to starting template.
$m08_l38_s8$,
80,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'specificity','theory','Specificity and off-target amplification',
$m08_l38_s9$
Primer binding is governed by complementarity, melting behaviour and competition with other genomic sites. A visible product can arise from the intended target, an off-target locus or primer-dimer artefact.
$m08_l38_s9$,
90,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'primer-dimer','theory','Primer dimers',
$m08_l38_s10$
Primers can anneal to one another and be extended, generating short non-target products. Primer-dimer formation is especially important in quantitative assays because fluorescent detection can count these products as signal.
$m08_l38_s10$,
100,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'template-quality','application','Template quality and inhibitors',
$m08_l38_s11$
DNA degradation, contaminants and extraction chemistry can reduce amplification. A negative PCR signal can therefore reflect poor template or inhibition rather than true target absence.
$m08_l38_s11$,
110,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'controls','application','PCR controls',
$m08_l38_s12$
A no-template control tests reagent contamination; a positive control checks that the assay can work; extraction controls can reveal failure introduced before amplification. Controls answer distinct failure questions and should not be treated as interchangeable.

![PCR control structure](/academic/bioinf-ug-101/m08/pcr-controls.svg)
$m08_l38_s12$,
120,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'rt-pcr','theory','Reverse-transcription PCR',
$m08_l38_s13$
RNA cannot be amplified directly by standard DNA polymerase PCR. Reverse transcriptase first converts RNA into complementary DNA (cDNA), which is then amplified. The resulting signal depends on RNA abundance, reverse-transcription efficiency and PCR efficiency.
$m08_l38_s13$,
130,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'qpcr','theory','Quantitative PCR',
$m08_l38_s14$
qPCR monitors fluorescence during amplification rather than only measuring end-point product. A fluorescence threshold is crossed earlier when more amplifiable target is present initially.
$m08_l38_s14$,
140,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ct','theory','Ct/Cq interpretation',
$m08_l38_s15$
The cycle threshold (Ct or Cq) is the cycle at which signal crosses a defined threshold. Lower Ct generally indicates more starting target, but direct biological interpretation requires comparable assay efficiency, thresholding and sample processing.

![qPCR threshold logic](/academic/bioinf-ug-101/m08/qpcr-threshold.svg)
$m08_l38_s15$,
150,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'delta-ct','derivation','Relative expression with ΔCt',
$m08_l38_s16$
For a target and reference assay,

$$
\Delta Ct=Ct_{target}-Ct_{reference}.
$$

Under equal near-perfect efficiencies, a one-cycle difference corresponds approximately to a two-fold abundance difference.
$m08_l38_s16$,
160,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'delta-delta','derivation','The ΔΔCt method',
$m08_l38_s17$
Comparing a sample against a calibrator,

$$
\Delta\Delta Ct=\Delta Ct_{sample}-\Delta Ct_{calibrator},
$$

and relative expression is often approximated by

$$
2^{-\Delta\Delta Ct}.
$$

The method assumes comparable efficiencies and a suitable reference target.

![Relative qPCR workflow](/academic/bioinf-ug-101/m08/delta-delta-ct.svg)
$m08_l38_s17$,
170,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'standard-curve','application','Standard curves',
$m08_l38_s18$
Known template concentrations can be used to relate Ct to log concentration, estimate amplification efficiency and evaluate dynamic range. A strong linear relationship supports—but does not by itself prove—assay validity.
$m08_l38_s18$,
180,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'melt-curve','application','Melt-curve analysis',
$m08_l38_s19$
For intercalating-dye qPCR, melt curves help assess whether a dominant specific product was generated. Multiple peaks can indicate non-specific products or primer dimers.
$m08_l38_s19$,
190,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'digital-pcr','extension','Digital PCR concept',
$m08_l38_s20$
Digital PCR partitions a sample into many small reactions and estimates molecule abundance from the fraction of positive partitions. This changes the measurement framework from threshold-cycle comparison to counting-based inference.
$m08_l38_s20$,
200,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: ideal PCR',
$m08_l38_s21$
Starting from 100 target molecules under perfect doubling for 10 cycles gives

$$
100\times2^{10}=102{,}400
$$

idealised target molecules. The calculation is useful for scale, not as a literal prediction of end-point yield.
$m08_l38_s21$,
210,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: ΔΔCt',
$m08_l38_s22$
If a sample has $\Delta Ct=3$ and the calibrator has $\Delta Ct=5$, then $\Delta\Delta Ct=-2$ and

$$
2^{-(-2)}=4.
$$

Under the method's assumptions, the sample has approximately four-fold higher relative target abundance.
$m08_l38_s22$,
220,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','PCR data as structured observations',
$m08_l38_s23$
A computational record should preserve sample ID, primer sequences, target identity, assay version, Ct values, control outcomes, replicate structure and processing decisions. A single Ct column without metadata is not an interpretable experiment.
$m08_l38_s23$,
230,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common PCR misconceptions',
$m08_l38_s24$
Frequent errors include assuming end-point band intensity equals starting abundance, treating negative amplification as proof of biological absence, assuming every qPCR assay doubles perfectly, and using a reference gene without checking its stability.
$m08_l38_s24$,
240,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m08_l38_s25$
1. Draw primer orientation around an amplicon.
2. Calculate ideal product under a stated cycle count.
3. Explain PCR plateau.
4. Interpret a lower Ct cautiously.
5. Distinguish no-template, positive and extraction controls.
$m08_l38_s25$,
250,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','PCR/qPCR mastery',
$m08_l38_s26$
Mastery requires mechanistic primer reasoning, quantitative amplification calculations, correct interpretation of Ct/ΔCt/ΔΔCt, and explicit discussion of controls, efficiency and technical uncertainty.
$m08_l38_s26$,
260,'draft'
from _m08_lessons
where lesson_number=38;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Experimental validation asks whether a molecular claim survives another measurement',
$m08_l39_s1$
Cloning, electrophoresis, hybridisation and blotting are valuable because they test different physical properties of molecules. The goal is not to memorise laboratory recipes but to understand what each assay measures and what alternative explanations remain.
$m08_l39_s1$,
10,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m08_l39_s2$
Diagnostic: if a DNA band appears at the expected size after PCR, has the nucleotide sequence been proven correct? No. Size supports one property; sequence identity requires additional evidence such as sequencing or diagnostic restriction patterns.
$m08_l39_s2$,
20,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cloning-concept','theory','Molecular cloning',
$m08_l39_s3$
Molecular cloning places a DNA fragment into a replicating vector or other construct so it can be propagated, expressed or experimentally manipulated.

![Molecular cloning logic](/academic/bioinf-ug-101/m08/cloning-workflow.svg)
$m08_l39_s3$,
30,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'vector','theory','Vector components',
$m08_l39_s4$
Common vector features include an origin of replication, selectable marker and engineered insertion region. Expression vectors additionally require regulatory elements suitable for the host system.
$m08_l39_s4$,
40,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ligation','theory','Joining DNA fragments',
$m08_l39_s5$
DNA fragments can be joined through ligation or assembly strategies based on compatible ends or sequence overlaps. The molecular principle is controlled construction of a defined DNA molecule.
$m08_l39_s5$,
50,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'selection-screening','theory','Selection versus screening',
$m08_l39_s6$
Selection allows only some cells to survive or grow; screening distinguishes among survivors. Antibiotic resistance is selection. Colony PCR or colour-based identification is screening.

![Selection vs screening](/academic/bioinf-ug-101/m08/selection-screening.svg)
$m08_l39_s6$,
60,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'clone-validation','application','Validating a clone',
$m08_l39_s7$
A candidate clone can be checked by insert-size assays, restriction digestion, PCR and sequencing. Independent methods reduce the chance that a plausible but incorrect construct is accepted.
$m08_l39_s7$,
70,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'gel','theory','Gel electrophoresis separates molecules by migration',
$m08_l39_s8$
DNA or RNA molecules migrate through a matrix under an electric field. For nucleic acids of similar shape, smaller fragments generally move more rapidly through the gel.

![Gel electrophoresis](/academic/bioinf-ug-101/m08/gel-electrophoresis.svg)
$m08_l39_s8$,
80,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ladder','application','Molecular size markers',
$m08_l39_s9$
A ladder contains fragments of known size and provides a reference for estimating sample fragment lengths. Band position gives approximate size, not nucleotide identity.
$m08_l39_s9$,
90,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'band-intensity','application','Band intensity is semi-quantitative',
$m08_l39_s10$
Brighter nucleic-acid bands often indicate more material, but staining chemistry, saturation, fragment length and imaging settings affect signal. Gel intensity should therefore not be treated as a universally linear concentration measurement.
$m08_l39_s10$,
100,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'southern','theory','Southern blot principle',
$m08_l39_s11$
Southern blotting transfers separated DNA to a membrane and uses a labelled complementary probe to detect a specific sequence. It adds target specificity to size-resolved DNA measurement.

![Blotting comparison](/academic/bioinf-ug-101/m08/blotting-comparison.svg)
$m08_l39_s11$,
110,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'northern','theory','Northern blot principle',
$m08_l39_s12$
Northern blotting detects specific RNA molecules after electrophoretic separation. It can reveal transcript size and abundance patterns but is lower-throughput than modern sequencing approaches.
$m08_l39_s12$,
120,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'western','theory','Western blot principle',
$m08_l39_s13$
Western blotting detects proteins using antibodies after separation, typically by size. Signal depends on antibody specificity, transfer efficiency, protein loading and detection chemistry.
$m08_l39_s13$,
130,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'antibody-specificity','application','Antibody specificity matters',
$m08_l39_s14$
An antibody can cross-react with unintended proteins or fail to recognise modified or denatured epitopes. A band at an expected size is supportive evidence, not automatic proof of target identity.
$m08_l39_s14$,
140,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'loading-control','application','Loading and normalisation controls',
$m08_l39_s15$
A loading control or total-protein strategy helps distinguish true biological differences from unequal sample loading or transfer. The reference itself must be sufficiently stable for the experimental context.

![Western blot controls](/academic/bioinf-ug-101/m08/western-controls.svg)
$m08_l39_s15$,
150,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'hybridisation','theory','Hybridisation depends on complementarity',
$m08_l39_s16$
Nucleic-acid probes bind complementary sequences. Temperature, salt concentration and mismatch burden influence stringency. More stringent conditions reduce tolerance for imperfect pairing.
$m08_l39_s16$,
160,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'specificity-sensitivity','theory','Sensitivity and specificity trade-offs',
$m08_l39_s17$
Increasing assay sensitivity can reveal weaker signals but may also increase false positives. Experimental design often balances detection limit against specificity rather than maximising one quantity alone.
$m08_l39_s17$,
170,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orthogonal-validation','theory','Orthogonal validation',
$m08_l39_s18$
Orthogonal validation uses a method based on a different physical or biochemical principle. Agreement across independent methods is stronger evidence than repeated measurement with the same systematic bias.

![Orthogonal validation](/academic/bioinf-ug-101/m08/orthogonal-validation.svg)
$m08_l39_s18$,
180,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'positive-negative-controls','application','Positive and negative controls in validation',
$m08_l39_s19$
Positive controls show that the detection system can identify a known target; negative controls establish background and non-specific signal. Blank controls, mock treatments and known-negative samples answer different questions.
$m08_l39_s19$,
190,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'replication','application','Replicate measurements',
$m08_l39_s20$
Technical replicates evaluate measurement repeatability. Biological replicates evaluate variation among biological units. Repeating the same extract three times is not equivalent to studying three independent organisms.
$m08_l39_s20$,
200,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: clone validation',
$m08_l39_s21$
A plasmid gives the expected restriction pattern but an unexpected protein product. Possible explanations include a sequence-level mutation, reading-frame error, host-expression problem or protein instability. Restriction size alone cannot resolve these possibilities.
$m08_l39_s21$,
210,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: western blot ambiguity',
$m08_l39_s22$
A western blot shows two bands. Possibilities include isoforms, processing products, degradation or antibody cross-reactivity. The correct interpretation is a set of hypotheses, not immediate certainty.
$m08_l39_s22$,
220,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','Validation data and provenance',
$m08_l39_s23$
Computational records should retain construct identifiers, probe or antibody identifiers, expected molecular sizes, raw image references, control lanes, replicate IDs and analysis choices. Provenance links the digital conclusion back to the experiment.
$m08_l39_s23$,
230,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common validation misconceptions',
$m08_l39_s24$
Errors include treating gel size as sequence proof, assuming one antibody band is automatically specific, calling repeated technical measurements biological replication, and believing agreement between two similarly biased assays is fully independent validation.
$m08_l39_s24$,
240,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m08_l39_s25$
1. Distinguish selection from screening.
2. Explain what a gel band establishes.
3. Compare Southern, Northern and Western blots.
4. Define orthogonal validation.
5. Give one reason a western blot can mislead.
$m08_l39_s25$,
250,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Experimental-validation mastery',
$m08_l39_s26$
Mastery requires matching each method to its physical measurement, designing appropriate controls, distinguishing replicate types and explaining why independent validation strengthens—but does not guarantee—a molecular claim.
$m08_l39_s26$,
260,'draft'
from _m08_lessons
where lesson_number=39;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Sequencing converts molecular molecules into digital observations',
$m08_l40_s1$
Sequencing technologies generate data about nucleotide order by measuring chemistry or physical properties of DNA or RNA-derived molecules. Bioinformatics begins only after those measurements have been converted into digital sequence records.

![Sequencing measurement chain](/academic/bioinf-ug-101/m08/sequencing-measurement-chain.svg)
$m08_l40_s1$,
10,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m08_l40_s2$
Diagnostic: does a sequencing read necessarily represent an entire original chromosome or transcript? No. Reads are observations from prepared molecules and may cover only fragments or subsets of the original material.
$m08_l40_s2$,
20,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sanger','theory','Sanger sequencing',
$m08_l40_s3$
Sanger sequencing uses chain-terminating nucleotide chemistry to generate fragments ending at different bases. Electrophoretic separation and fluorescent detection reconstruct the sequence order of a target molecule.

![Sanger sequencing](/academic/bioinf-ug-101/m08/sanger-principle.svg)
$m08_l40_s3$,
30,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'chromatogram','application','Sanger chromatograms',
$m08_l40_s4$
A chromatogram displays fluorescence signal across sequential base positions. Clean single-template sequencing produces well-separated peaks; mixed templates or poor reactions can produce overlapping or ambiguous signals.
$m08_l40_s4$,
40,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ngs-concept','theory','Massively parallel sequencing',
$m08_l40_s5$
Modern short-read sequencing measures millions to billions of library molecules in parallel. Throughput comes from performing many sequencing reactions simultaneously rather than reading one long molecule at a time.
$m08_l40_s5$,
50,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'library','theory','Sequencing libraries',
$m08_l40_s6$
A library is a prepared collection of molecules compatible with the sequencing instrument. Fragmentation, end repair, adapter addition, amplification and size selection can alter which original molecules are represented.

![Short-read library anatomy](/academic/bioinf-ug-101/m08/short-read-library.svg)
$m08_l40_s6$,
60,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'adapters','theory','Adapters',
$m08_l40_s7$
Adapters provide known sequences needed for amplification, surface attachment, priming or indexing. Adapter sequence is technical sequence and is not part of the biological insert.
$m08_l40_s7$,
70,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'index','theory','Sample indexing',
$m08_l40_s8$
Indexes or barcodes allow multiple libraries to be pooled and later assigned back to samples. Index errors, hopping or contamination can misassign a small fraction of reads.
$m08_l40_s8$,
80,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'paired-end','theory','Paired-end sequencing',
$m08_l40_s9$
Paired-end sequencing reads both ends of a library fragment. The pair provides more positional information than a single read and helps characterise insert size and structural context.

![Paired-end sequencing](/academic/bioinf-ug-101/m08/paired-end.svg)
$m08_l40_s9$,
90,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'read-length','theory','Read length',
$m08_l40_s10$
Read length is the number of called bases in a read. Longer reads provide more contiguous information, but accuracy, cost, throughput and molecule preparation also matter.
$m08_l40_s10$,
100,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'base-quality','theory','Base quality scores',
$m08_l40_s11$
A Phred-style quality score is defined by

$$
Q=-10\log_{10}(P_e),
$$

where $P_e$ is the estimated probability of an incorrect base call.

![Phred quality](/academic/bioinf-ug-101/m08/phred-quality.svg)
$m08_l40_s11$,
110,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'q30','worked_example','Worked example: Q30',
$m08_l40_s12$
For $Q=30$,

$$
P_e=10^{-30/10}=10^{-3}=0.001.
$$

This corresponds to an estimated base-call error probability of 0.1%, not a guarantee that every Q30 base is correct.
$m08_l40_s12$,
120,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'coverage','derivation','Coverage depth',
$m08_l40_s13$
A simple average sequencing depth approximation is

$$
C=\frac{NL}{G},
$$

where $N$ is read count, $L$ read length and $G$ target genome size. Real coverage is uneven because library and sequencing processes are not uniform.

![Sequencing coverage](/academic/bioinf-ug-101/m08/coverage.svg)
$m08_l40_s13$,
130,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'short-read-bias','application','Short-read limitations',
$m08_l40_s14$
Short reads can struggle with repeats, highly similar gene families and complex rearrangements because multiple genomic locations may be compatible with the same observed sequence.
$m08_l40_s14$,
140,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'long-read','theory','Long-read sequencing',
$m08_l40_s15$
Long-read technologies observe substantially longer molecules and can span repetitive regions, full transcripts or structural variants. Their measurement chemistry and error patterns differ from short-read systems.
$m08_l40_s15$,
150,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'rna-seq','theory','RNA sequencing begins with RNA molecules',
$m08_l40_s16$
RNA-seq converts RNA populations into a sequencing library, usually through reverse transcription to cDNA or through direct RNA-compatible technologies. The resulting reads reflect both biology and library-preparation choices.
$m08_l40_s16$,
160,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'polyA-ribo','application','RNA selection strategies',
$m08_l40_s17$
Poly(A) selection enriches many mature eukaryotic mRNAs; ribosomal depletion removes abundant rRNA while preserving a broader RNA population. The chosen strategy changes which biological molecules are observable.
$m08_l40_s17$,
170,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'strand-specific','application','Strand-specific RNA sequencing',
$m08_l40_s18$
Strand-specific library designs preserve information about which DNA strand produced an RNA molecule. This improves interpretation where overlapping transcripts occur on opposite strands.
$m08_l40_s18$,
180,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'pcr-duplicates','application','Library amplification and duplicates',
$m08_l40_s19$
PCR during library preparation can create multiple copies of the same original molecule. Duplicate reads may therefore reflect technical amplification rather than independently sampled biological molecules.
$m08_l40_s19$,
190,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'batch-instrument','application','Instrument and run effects',
$m08_l40_s20$
Flow-cell position, reagent lot, run date and instrument can affect quality. Technical metadata should be retained so downstream analysis can diagnose sequencing-related variation.
$m08_l40_s20$,
200,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'raw-fastq','application','FASTQ as a digital observation format',
$m08_l40_s21$
FASTQ stores a read identifier, nucleotide sequence and base-quality string. It represents instrument-derived observations, not an interpreted genome or transcriptome.
$m08_l40_s21$,
210,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: coverage',
$m08_l40_s22$
If $N=10^8$ reads of length 150 bp are generated for a $3\times10^9$ bp genome, then

$$
C=\frac{10^8\times150}{3\times10^9}=5.
$$

The average is 5×, while local depth can vary substantially.
$m08_l40_s22$,
220,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics-boundary','application','Where this course stops',
$m08_l40_s23$
This lesson explains measurement and data generation. Alignment, assembly, variant calling and differential-expression pipelines belong to later bioinformatics courses. The conceptual boundary prevents confusing raw measurements with downstream inference.
$m08_l40_s23$,
230,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common sequencing misconceptions',
$m08_l40_s24$
Errors include assuming every read is unique, treating quality scores as certainty, interpreting average depth as uniform coverage, assuming adapters are biological sequence, and believing RNA-seq directly reads protein abundance.
$m08_l40_s24$,
240,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m08_l40_s25$
1. Explain what a sequencing library is.
2. Convert Q20 or Q30 to error probability.
3. Calculate simple average depth.
4. Compare short- and long-read strengths.
5. Explain how RNA-selection strategy changes observable molecules.
$m08_l40_s25$,
250,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Sequencing-principles mastery',
$m08_l40_s26$
Mastery requires tracing biological molecules through library preparation to raw reads, interpreting quality and depth quantitatively, comparing sequencing strategies and maintaining the boundary between measurement and downstream computation.
$m08_l40_s26$,
260,'draft'
from _m08_lessons
where lesson_number=40;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Study design determines what a molecular dataset can support',
$m08_l41_s1$
A sophisticated computational model cannot rescue a poorly defined biological sample. Experimental inference begins with the unit sampled, how groups were assigned, what was controlled and which sources of variation were introduced.
$m08_l41_s1$,
10,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m08_l41_s2$
Diagnostic: three sequencing libraries prepared from the same RNA extraction are three measurements, but are they three independent biological replicates? No. They primarily assess technical variability.
$m08_l41_s2$,
20,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'experimental-unit','theory','The experimental unit',
$m08_l41_s3$
The experimental unit is the smallest unit independently assigned to a condition or treatment. Biological inference should be based on genuinely independent experimental units rather than repeated measurements of the same unit.

![Experimental unit](/academic/bioinf-ug-101/m08/experimental-unit.svg)
$m08_l41_s3$,
30,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'biological-replicate','theory','Biological replicates',
$m08_l41_s4$
Biological replicates are distinct biological units such as different individuals, cultures or independently generated samples. They estimate biological variability relevant to the target population.
$m08_l41_s4$,
40,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'technical-replicate','theory','Technical replicates',
$m08_l41_s5$
Technical replicates repeat measurement of the same biological material. They help estimate assay repeatability or technical noise but do not increase the number of independent biological units.

![Biological vs technical replicates](/academic/bioinf-ug-101/m08/replicate-types.svg)
$m08_l41_s5$,
50,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'pseudoreplication','misconception','Pseudoreplication',
$m08_l41_s6$
Pseudoreplication occurs when non-independent observations are analysed as though they were independent replicates. It can artificially inflate apparent sample size and produce overconfident conclusions.
$m08_l41_s6$,
60,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'positive-control','theory','Positive controls',
$m08_l41_s7$
A positive control contains a condition expected to produce a known signal. It checks whether the assay can detect what it is supposed to detect.

![Control architecture](/academic/bioinf-ug-101/m08/control-types.svg)
$m08_l41_s7$,
70,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'negative-control','theory','Negative controls',
$m08_l41_s8$
A negative control lacks the target effect or analyte and helps establish background, contamination or non-specific signal.
$m08_l41_s8$,
80,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'blank-control','theory','Blank and process controls',
$m08_l41_s9$
A blank may contain reagents without biological sample. Process controls can be introduced at extraction or library preparation to identify where contamination or loss occurs.
$m08_l41_s9$,
90,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'randomisation','theory','Randomisation',
$m08_l41_s10$
Random assignment or random processing order helps prevent systematic association between biological groups and uncontrolled technical factors.

![Randomisation and blocking](/academic/bioinf-ug-101/m08/randomisation-blocking.svg)
$m08_l41_s10$,
100,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'blocking','theory','Blocking',
$m08_l41_s11$
Blocking groups similar experimental units or processing conditions so comparisons are made within meaningful strata. It is useful when known nuisance factors cannot be eliminated.
$m08_l41_s11$,
110,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'blinding','theory','Blinding',
$m08_l41_s12$
Blinding reduces the chance that knowledge of sample identity influences handling, scoring or subjective interpretation. Not every molecular assay permits full blinding, but the principle remains important.
$m08_l41_s12$,
120,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'batch','theory','Batch effects',
$m08_l41_s13$
A batch effect is systematic variation associated with processing date, operator, reagent lot, instrument, plate or other technical grouping. Batch can mimic biology when treatment groups are confounded with processing groups.
$m08_l41_s13$,
130,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'confounding','theory','Confounding',
$m08_l41_s14$
A factor is confounded with the exposure or condition when their effects cannot be separated from the observed data. If all controls are processed on Monday and all treated samples on Tuesday, treatment and day are confounded.

![Batch confounding](/academic/bioinf-ug-101/m08/batch-confounding.svg)
$m08_l41_s14$,
140,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sample-size','theory','Sample size and biological variation',
$m08_l41_s15$
Larger biological sample size improves precision because it captures more independent biological variability. Increasing technical replicates is not an equivalent substitute.
$m08_l41_s15$,
150,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'metadata','application','Metadata is part of the experiment',
$m08_l41_s16$
Critical metadata can include organism, tissue, cell type, sex, age, treatment, collection time, extraction method, batch, operator, library kit and instrument. Without metadata, later computational interpretation can become impossible.

![Metadata as scientific structure](/academic/bioinf-ug-101/m08/metadata-table.svg)
$m08_l41_s16$,
160,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'missingness','application','Missing samples and failed assays',
$m08_l41_s17$
Failures should be recorded with reasons rather than silently removed. Missingness can be informative if some biological or technical states are more likely to fail.
$m08_l41_s17$,
170,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'contamination','application','Contamination',
$m08_l41_s18$
Contamination can arise between samples, from reagents, the environment or index misassignment. Negative controls and sequence-level diagnostics can help identify it.
$m08_l41_s18$,
180,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sample-swap','application','Sample swaps and identity errors',
$m08_l41_s19$
Mislabelled or swapped samples can survive every downstream computational step while producing internally consistent but biologically wrong conclusions. Identity checks and chain-of-custody records are therefore valuable.
$m08_l41_s19$,
190,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: technical versus biological replication',
$m08_l41_s20$
Four RNA-seq libraries are created from one patient's RNA extract. This is not $n=4$ biological replication. If the research question concerns patient-to-patient variation, the biological sample size remains one.
$m08_l41_s20$,
200,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: batch confounding',
$m08_l41_s21$
Ten controls are sequenced on instrument A and ten treated samples on instrument B. Any group difference could reflect treatment, instrument or both. No downstream statistical method can fully recover the missing cross-classification.
$m08_l41_s21$,
210,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'design-matrix-concept','application','Design structure before analysis',
$m08_l41_s22$
Before collecting data, write the intended rows (samples) and columns (biological and technical factors). If a treatment column is perfectly aligned with a batch column, the design is structurally confounded.
$m08_l41_s22$,
220,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','Bioinformatics begins with sample identity',
$m08_l41_s23$
Computational workflows should preserve sample identifiers, replicate structure, group labels, batches, controls and exclusions. File naming and metadata tables are not administrative details; they are the backbone of reproducible analysis.
$m08_l41_s23$,
230,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception-2','misconception','Common study-design misconceptions',
$m08_l41_s24$
Errors include calling repeated sequencing runs biological replicates, assuming more reads compensate for too few biological samples, removing failed samples without documenting why, and believing batch correction can repair any confounded design.
$m08_l41_s24$,
240,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m08_l41_s25$
1. Identify the experimental unit in three scenarios.
2. Distinguish biological and technical replicates.
3. Design positive and negative controls.
4. Detect batch confounding.
5. List metadata needed for a sequencing study.
$m08_l41_s25$,
250,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Experimental-design mastery',
$m08_l41_s26$
Mastery requires correct identification of experimental units and replicates, control selection, recognition of pseudoreplication and confounding, and design of metadata structures that make later bioinformatics interpretation possible.
$m08_l41_s26$,
260,'draft'
from _m08_lessons
where lesson_number=41;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Capstone: trace one biological question all the way to data',
$m08_l42_s1$
This case study integrates the course by following a biological question through specimen choice, molecular mechanism, experimental design, sample processing, sequencing, metadata and computational interpretation. The goal is to make every digital value traceable back to a physical biological process.

![Experiment-to-data chain](/academic/bioinf-ug-101/m08/experiment-to-data.svg)
$m08_l42_s1$,
10,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'question','theory','Define the biological question',
$m08_l42_s2$
Case study question: **How does a defined treatment alter expression and splicing of a stress-response gene in cultured human cells?** The question contains a biological system, intervention and molecular outcomes.
$m08_l42_s2$,
20,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mechanism','theory','State the mechanistic hypothesis',
$m08_l42_s3$
A plausible hypothesis is that treatment activates a transcription factor, changes promoter or enhancer activity and alters both total transcript abundance and relative isoform usage.
$m08_l42_s3$,
30,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'units','theory','Choose experimental units',
$m08_l42_s4$
Independent cell cultures established and treated separately are the biological units. Multiple sequencing lanes from one culture are technical observations, not independent biological replicates.
$m08_l42_s4$,
40,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'groups','theory','Define comparison groups',
$m08_l42_s5$
At minimum, include treated and matched control cultures. Additional time points or dose levels can answer dynamic questions but increase design complexity.

![Capstone study design](/academic/bioinf-ug-101/m08/case-study-design.svg)
$m08_l42_s5$,
50,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'randomisation','theory','Randomise handling',
$m08_l42_s6$
Culture positions, extraction order and library-preparation order should be randomised or balanced so treatment is not systematically aligned with technical variables.
$m08_l42_s6$,
60,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'controls','theory','Include process controls',
$m08_l42_s7$
Negative controls can monitor contamination; positive or spike-in controls can check assay performance; reference material can support cross-run comparisons.
$m08_l42_s7$,
70,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'collection','theory','Sample collection',
$m08_l42_s8$
Collection time matters because regulatory responses can be transient. Sample handling should minimise RNA degradation and should be consistent across groups.
$m08_l42_s8$,
80,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'rna-extraction','theory','RNA extraction',
$m08_l42_s9$
Extraction converts cells into a measurable RNA pool. RNA integrity, yield and contamination are technical properties that influence what molecules enter library preparation.

![RNA to FASTQ](/academic/bioinf-ug-101/m08/rna-to-fastq.svg)
$m08_l42_s9$,
90,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'qc','application','Pre-library quality control',
$m08_l42_s10$
RNA concentration and integrity metrics provide evidence about sample quality. Thresholds should be pre-specified where possible, and failed samples should remain documented.
$m08_l42_s10$,
100,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'library-choice','theory','Choose the RNA library strategy',
$m08_l42_s11$
Poly(A) selection focuses on many mature mRNAs; ribosomal depletion captures a broader RNA population. Strand-specific preparation improves interpretation of overlapping transcripts.
$m08_l42_s11$,
110,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'indexing','theory','Assign sample indexes',
$m08_l42_s12$
Unique sample indexes connect pooled sequencing reads back to biological sample IDs. The index map is critical metadata and must be checked for uniqueness and transcription errors.
$m08_l42_s12$,
120,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sequencing','theory','Generate reads',
$m08_l42_s13$
The instrument produces sequence observations and quality scores from prepared library molecules. Read length, paired-end status and sequencing depth are technical design choices linked to the biological question.
$m08_l42_s13$,
130,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'fastq','application','Raw FASTQ files',
$m08_l42_s14$
FASTQ files are the first common bioinformatics-ready sequence format. Each record contains a read identifier, base calls and quality scores. They are measurements, not yet gene-expression estimates.
$m08_l42_s14$,
140,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sample-sheet','application','The sample sheet',
$m08_l42_s15$
A sample sheet should connect file names to biological sample ID, treatment, biological replicate, batch, library kit, index and relevant covariates. This table is a core scientific artefact.

![Sample sheet structure](/academic/bioinf-ug-101/m08/sample-sheet.svg)
$m08_l42_s15$,
150,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'qc-metrics','application','Raw-data QC',
$m08_l42_s16$
Read quality, adapter content, duplication and library complexity can reveal technical problems. QC does not by itself identify the biological cause of every pattern.
$m08_l42_s16$,
160,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'alignment-boundary','application','Downstream computational representation',
$m08_l42_s17$
Later courses will align or pseudo-align reads, quantify genes or transcripts and test statistical hypotheses. The present course focuses on understanding what those digital quantities are ultimately derived from.
$m08_l42_s17$,
170,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'expression','application','Gene-level abundance',
$m08_l42_s18$
Gene-level counts summarise sequence evidence assigned to a gene. They are influenced by biological expression and by library size, transcript length, mappability and processing choices.
$m08_l42_s18$,
180,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'splicing','application','Isoform and splice-junction evidence',
$m08_l42_s19$
Reads spanning exon junctions provide evidence for splicing events. Isoform quantification is more ambiguous when transcripts share many exons or when reads are short relative to transcript structure.
$m08_l42_s19$,
190,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'validation','application','Orthogonal validation',
$m08_l42_s20$
A key expression change can be tested with RT-qPCR using independent primers. Agreement strengthens confidence because the validation assay uses a different measurement framework.

![Integrated evidence](/academic/bioinf-ug-101/m08/multi-evidence-validation.svg)
$m08_l42_s20$,
200,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'provenance','application','Provenance chain',
$m08_l42_s21$
A defensible record links biological question → culture → extraction → library → sequencing run → raw file → metadata → analysis output. Breaking this chain weakens reproducibility.

![Provenance chain](/academic/bioinf-ug-101/m08/provenance-chain.svg)
$m08_l42_s21$,
210,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-1','worked_example','Worked example: diagnosing a batch problem',
$m08_l42_s22$
Suppose all treated libraries were prepared on one day and all controls on another. A downstream difference cannot be cleanly attributed to treatment because treatment and preparation day are confounded.
$m08_l42_s22$,
220,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-2','worked_example','Worked example: interpreting disagreement',
$m08_l42_s23$
RNA-seq suggests a two-fold increase but RT-qPCR shows no change. Possible explanations include transcript-isoform differences, primer placement, normalisation, low sequencing depth, qPCR efficiency or sample mismatch. Disagreement is evidence to investigate, not a reason to discard one assay automatically.
$m08_l42_s23$,
230,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'ethical-reproducible','application','Ethical and reproducible data handling',
$m08_l42_s24$
Sample identifiers should protect participant privacy where relevant, raw data and metadata should be versioned or archived appropriately, and analysis exclusions should be transparent.
$m08_l42_s24$,
240,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'synthesis','summary','Whole-course synthesis',
$m08_l42_s25$
Molecular bioinformatics is a chain of transformations: biological molecules are generated and regulated, experiments sample those molecules, instruments convert them into digital observations, and computation converts observations into inferences. Every stage introduces assumptions and uncertainty.
$m08_l42_s25$,
250,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mastery','mastery_check','Capstone mastery',
$m08_l42_s26$
Mastery requires the learner to trace an unfamiliar molecular study from biological question to experimental unit, controls, molecular measurement, raw file, metadata and computational interpretation while identifying where bias, uncertainty or confounding can arise.
$m08_l42_s26$,
260,'draft'
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M08 · L38 · Measurement-chain teaching',
$m08_l38_ti1$
Teach each method as a chain: biological material → molecular manipulation → instrument or assay signal → recorded observation → scientific inference.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M08 · L38 · Multiple representations',
$m08_l38_ti2$
Explain the same concept using a molecular diagram, a quantitative relation, an experimental-control view and a computational data-record view.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M08 · L38 · High-risk misconception check',
$m08_l38_ti3$
Identify whether the learner is confusing biological replicate with technical replicate, raw measurement with inferred biology, or assay failure with biological absence.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M08 · L38 · Novel experimental diagnostic',
$m08_l38_ti4$
Give an unfamiliar experiment and ask what was measured directly, which controls are required, what file or value is produced and what conclusion remains unsupported.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M08 · L38 · Trace-back intervention',
$m08_l38_ti5$
When interpretation becomes vague, trace one result backwards from plotted value to raw file, instrument signal, prepared molecule and original biological sample.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M08 · L38 · Experimental reasoning sequence',
$m08_l38_ti6$
Ask: What is the experimental unit? What molecule enters the assay? What transformation occurs? What signal is recorded? What control tests failure? What inference is justified?

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M08 · L38 · Evidence ladder',
$m08_l38_ti7$
Progress from an ideal assay, to one technical artefact, to a confounded or ambiguous real-world design requiring multiple evidence layers.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M08 · L38 · Mastery criterion',
$m08_l38_ti8$
Require correct molecular mechanism, quantitative interpretation where relevant, control design, replicate classification, metadata/provenance reasoning and explicit limitations.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M08 · L38 · Tutor calibration',
$m08_l38_ti9$
Do not accept method names as understanding. Require the learner to state what physical property is measured and distinguish direct observation from downstream interpretation.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M08 · L38 · AI teaching guardrail',
$m08_l38_ti10$
The AI tutor should not convert assay output directly into biological certainty, should flag missing controls or confounding, and should preserve uncertainty when experimental metadata are incomplete.

Lesson-specific focus: primer orientation, amplification efficiency, PCR plateau, controls, RT-PCR, qPCR, Ct/Cq, ΔCt, ΔΔCt, standard curves, melt curves and digital PCR concepts.
$m08_l38_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100
from _m08_lessons
where lesson_number=38;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M08 · L39 · Measurement-chain teaching',
$m08_l39_ti1$
Teach each method as a chain: biological material → molecular manipulation → instrument or assay signal → recorded observation → scientific inference.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M08 · L39 · Multiple representations',
$m08_l39_ti2$
Explain the same concept using a molecular diagram, a quantitative relation, an experimental-control view and a computational data-record view.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M08 · L39 · High-risk misconception check',
$m08_l39_ti3$
Identify whether the learner is confusing biological replicate with technical replicate, raw measurement with inferred biology, or assay failure with biological absence.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M08 · L39 · Novel experimental diagnostic',
$m08_l39_ti4$
Give an unfamiliar experiment and ask what was measured directly, which controls are required, what file or value is produced and what conclusion remains unsupported.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M08 · L39 · Trace-back intervention',
$m08_l39_ti5$
When interpretation becomes vague, trace one result backwards from plotted value to raw file, instrument signal, prepared molecule and original biological sample.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M08 · L39 · Experimental reasoning sequence',
$m08_l39_ti6$
Ask: What is the experimental unit? What molecule enters the assay? What transformation occurs? What signal is recorded? What control tests failure? What inference is justified?

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M08 · L39 · Evidence ladder',
$m08_l39_ti7$
Progress from an ideal assay, to one technical artefact, to a confounded or ambiguous real-world design requiring multiple evidence layers.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M08 · L39 · Mastery criterion',
$m08_l39_ti8$
Require correct molecular mechanism, quantitative interpretation where relevant, control design, replicate classification, metadata/provenance reasoning and explicit limitations.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M08 · L39 · Tutor calibration',
$m08_l39_ti9$
Do not accept method names as understanding. Require the learner to state what physical property is measured and distinguish direct observation from downstream interpretation.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M08 · L39 · AI teaching guardrail',
$m08_l39_ti10$
The AI tutor should not convert assay output directly into biological certainty, should flag missing controls or confounding, and should preserve uncertainty when experimental metadata are incomplete.

Lesson-specific focus: cloning logic, vector components, selection versus screening, electrophoresis, Southern/Northern/Western blots, hybridisation, antibody specificity and orthogonal validation.
$m08_l39_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100
from _m08_lessons
where lesson_number=39;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M08 · L40 · Measurement-chain teaching',
$m08_l40_ti1$
Teach each method as a chain: biological material → molecular manipulation → instrument or assay signal → recorded observation → scientific inference.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M08 · L40 · Multiple representations',
$m08_l40_ti2$
Explain the same concept using a molecular diagram, a quantitative relation, an experimental-control view and a computational data-record view.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M08 · L40 · High-risk misconception check',
$m08_l40_ti3$
Identify whether the learner is confusing biological replicate with technical replicate, raw measurement with inferred biology, or assay failure with biological absence.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M08 · L40 · Novel experimental diagnostic',
$m08_l40_ti4$
Give an unfamiliar experiment and ask what was measured directly, which controls are required, what file or value is produced and what conclusion remains unsupported.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M08 · L40 · Trace-back intervention',
$m08_l40_ti5$
When interpretation becomes vague, trace one result backwards from plotted value to raw file, instrument signal, prepared molecule and original biological sample.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M08 · L40 · Experimental reasoning sequence',
$m08_l40_ti6$
Ask: What is the experimental unit? What molecule enters the assay? What transformation occurs? What signal is recorded? What control tests failure? What inference is justified?

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M08 · L40 · Evidence ladder',
$m08_l40_ti7$
Progress from an ideal assay, to one technical artefact, to a confounded or ambiguous real-world design requiring multiple evidence layers.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M08 · L40 · Mastery criterion',
$m08_l40_ti8$
Require correct molecular mechanism, quantitative interpretation where relevant, control design, replicate classification, metadata/provenance reasoning and explicit limitations.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M08 · L40 · Tutor calibration',
$m08_l40_ti9$
Do not accept method names as understanding. Require the learner to state what physical property is measured and distinguish direct observation from downstream interpretation.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M08 · L40 · AI teaching guardrail',
$m08_l40_ti10$
The AI tutor should not convert assay output directly into biological certainty, should flag missing controls or confounding, and should preserve uncertainty when experimental metadata are incomplete.

Lesson-specific focus: Sanger and massively parallel sequencing, libraries, adapters/indexes, paired-end reads, Phred quality, coverage, short/long reads, RNA-seq preparation and FASTQ meaning.
$m08_l40_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100
from _m08_lessons
where lesson_number=40;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M08 · L41 · Measurement-chain teaching',
$m08_l41_ti1$
Teach each method as a chain: biological material → molecular manipulation → instrument or assay signal → recorded observation → scientific inference.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M08 · L41 · Multiple representations',
$m08_l41_ti2$
Explain the same concept using a molecular diagram, a quantitative relation, an experimental-control view and a computational data-record view.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M08 · L41 · High-risk misconception check',
$m08_l41_ti3$
Identify whether the learner is confusing biological replicate with technical replicate, raw measurement with inferred biology, or assay failure with biological absence.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M08 · L41 · Novel experimental diagnostic',
$m08_l41_ti4$
Give an unfamiliar experiment and ask what was measured directly, which controls are required, what file or value is produced and what conclusion remains unsupported.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M08 · L41 · Trace-back intervention',
$m08_l41_ti5$
When interpretation becomes vague, trace one result backwards from plotted value to raw file, instrument signal, prepared molecule and original biological sample.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M08 · L41 · Experimental reasoning sequence',
$m08_l41_ti6$
Ask: What is the experimental unit? What molecule enters the assay? What transformation occurs? What signal is recorded? What control tests failure? What inference is justified?

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M08 · L41 · Evidence ladder',
$m08_l41_ti7$
Progress from an ideal assay, to one technical artefact, to a confounded or ambiguous real-world design requiring multiple evidence layers.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M08 · L41 · Mastery criterion',
$m08_l41_ti8$
Require correct molecular mechanism, quantitative interpretation where relevant, control design, replicate classification, metadata/provenance reasoning and explicit limitations.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M08 · L41 · Tutor calibration',
$m08_l41_ti9$
Do not accept method names as understanding. Require the learner to state what physical property is measured and distinguish direct observation from downstream interpretation.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M08 · L41 · AI teaching guardrail',
$m08_l41_ti10$
The AI tutor should not convert assay output directly into biological certainty, should flag missing controls or confounding, and should preserve uncertainty when experimental metadata are incomplete.

Lesson-specific focus: experimental units, biological versus technical replication, pseudoreplication, controls, randomisation, blocking, batch effects, confounding, missingness, contamination and metadata.
$m08_l41_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100
from _m08_lessons
where lesson_number=41;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M08 · L42 · Measurement-chain teaching',
$m08_l42_ti1$
Teach each method as a chain: biological material → molecular manipulation → instrument or assay signal → recorded observation → scientific inference.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M08 · L42 · Multiple representations',
$m08_l42_ti2$
Explain the same concept using a molecular diagram, a quantitative relation, an experimental-control view and a computational data-record view.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M08 · L42 · High-risk misconception check',
$m08_l42_ti3$
Identify whether the learner is confusing biological replicate with technical replicate, raw measurement with inferred biology, or assay failure with biological absence.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M08 · L42 · Novel experimental diagnostic',
$m08_l42_ti4$
Give an unfamiliar experiment and ask what was measured directly, which controls are required, what file or value is produced and what conclusion remains unsupported.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M08 · L42 · Trace-back intervention',
$m08_l42_ti5$
When interpretation becomes vague, trace one result backwards from plotted value to raw file, instrument signal, prepared molecule and original biological sample.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M08 · L42 · Experimental reasoning sequence',
$m08_l42_ti6$
Ask: What is the experimental unit? What molecule enters the assay? What transformation occurs? What signal is recorded? What control tests failure? What inference is justified?

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M08 · L42 · Evidence ladder',
$m08_l42_ti7$
Progress from an ideal assay, to one technical artefact, to a confounded or ambiguous real-world design requiring multiple evidence layers.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M08 · L42 · Mastery criterion',
$m08_l42_ti8$
Require correct molecular mechanism, quantitative interpretation where relevant, control design, replicate classification, metadata/provenance reasoning and explicit limitations.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M08 · L42 · Tutor calibration',
$m08_l42_ti9$
Do not accept method names as understanding. Require the learner to state what physical property is measured and distinguish direct observation from downstream interpretation.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m08_lessons
where lesson_number=42;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'ai_policy_note','M08 · L42 · AI teaching guardrail',
$m08_l42_ti10$
The AI tutor should not convert assay output directly into biological certainty, should flag missing controls or confounding, and should preserve uncertainty when experimental metadata are incomplete.

Lesson-specific focus: end-to-end experimental provenance from biological question and sample through RNA preparation, sequencing, FASTQ, sample sheet, QC, downstream representation and orthogonal validation.
$m08_l42_ti10$,
'tutor_and_ai','undergraduate',5,'draft',100
from _m08_lessons
where lesson_number=42;


do $verify$
declare
  r record;
  v_sections int;
  v_ti int;
  v_non_draft int;
begin
  for r in
    select l.lesson_number,
           count(distinct s.id) as sections,
           count(distinct ti.id) filter(where ti.title like 'M08 ·%') as ti
    from _m08_lessons l
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    group by l.lesson_number
    order by l.lesson_number
  loop
    if r.sections<>26 or r.ti<>10 then
      raise exception 'M08 verification failed at lesson %: sections=%, ti=%',
        r.lesson_number,r.sections,r.ti;
    end if;
  end loop;

  select count(*) into v_sections
  from public.academic_lesson_sections
  where lesson_id in (select id from _m08_lessons);

  select count(*) into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in (select id from _m08_lessons)
    and title like 'M08 ·%';

  if v_sections<>130 or v_ti<>50 then
    raise exception 'M08 total verification failed: sections=%, ti=%',v_sections,v_ti;
  end if;

  select count(*) into v_non_draft
  from (
    select lifecycle_status
    from public.academic_lesson_sections
    where lesson_id in (select id from _m08_lessons)
    union all
    select lifecycle_status
    from public.academic_teaching_intelligence
    where lesson_id in (select id from _m08_lessons)
      and title like 'M08 ·%'
  ) x
  where lifecycle_status<>'draft';

  if v_non_draft<>0 then
    raise exception 'M08 lifecycle verification failed: non-draft rows=%',v_non_draft;
  end if;
end;
$verify$;

commit;
