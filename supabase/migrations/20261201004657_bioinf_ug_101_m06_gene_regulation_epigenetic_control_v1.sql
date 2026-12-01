-- BIOINF-UG-101 M06 · Gene Regulation & Epigenetic Control
-- 5 lessons · 120 scholarly sections · 45 teaching-intelligence records · all draft

begin;

create temporary table _m06_expected(lesson_number int primary key,title text) on commit drop;
insert into _m06_expected values
(28,'Principles of Gene Regulation'),
(29,'Transcription Factors, Promoters & Enhancers'),
(30,'Gene Regulation in Prokaryotes'),
(31,'Eukaryotic Regulatory Architecture'),
(32,'Chromatin, DNA Methylation & Epigenetic Regulation');

create temporary table _m06_lessons on commit drop as
select l.id,l.lesson_number,l.title,l.lifecycle_status
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
join _m06_expected e on e.lesson_number=l.lesson_number and e.title=l.title
where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and c.code='BIOINF-UG-101' and m.module_key='M06';

do $preflight$
declare v_n int; v_bad int; v_sections int; v_ti int;
begin
  select count(*) into v_n from _m06_lessons;
  if v_n<>5 then raise exception 'M06 architecture mismatch: expected 5 exact lessons, found %',v_n; end if;
  select count(*) into v_bad from _m06_lessons where lifecycle_status<>'draft';
  if v_bad<>0 then raise exception 'M06 preflight failed: % lesson rows are not draft',v_bad; end if;
  select count(*) into v_sections from public.academic_lesson_sections where lesson_id in (select id from _m06_lessons);
  select count(*) into v_ti from public.academic_teaching_intelligence where lesson_id in (select id from _m06_lessons);
  if v_sections<>0 or v_ti<>0 then raise exception 'M06 target not empty: sections=%, teaching_intelligence=%',v_sections,v_ti; end if;
end;
$preflight$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Regulation is layered',
$m06_l28_s1$
Gene regulation controls when, where and how strongly genes produce functional outputs. Control occurs at chromatin, transcription, RNA processing, RNA stability, translation and protein-turnover layers; therefore a measured expression change should never be treated as evidence for one mechanism by default.

![Regulation is layered](/academic/bioinf-ug-101/m06/regulation-layers.svg)
$m06_l28_s1$,
10,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_l28_s2$
Learners should distinguish gene, promoter, transcript, protein and chromatin and should understand transcription and translation. A key diagnostic is why genetically identical cells can show different expression states.
$m06_l28_s2$,
20,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motivation','motivation','Why cells regulate genes',
$m06_l28_s3$
Constitutive production of every gene product would be energetically wasteful and biologically inflexible. Regulation allows cells to respond to nutrients, stress, signalling, development and tissue identity while maintaining core housekeeping functions.
$m06_l28_s3$,
30,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'constitutive','theory','Constitutive and conditional expression',
$m06_l28_s4$
Constitutive and inducible expression are useful endpoints on a continuum rather than absolute categories. Even housekeeping genes can vary by cell type, growth phase or experimental condition.

![Constitutive and conditional expression](/academic/bioinf-ug-101/m06/constitutive-inducible.svg)
$m06_l28_s4$,
40,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'activation-repression','theory','Activation and repression',
$m06_l28_s5$
Activators and repressors describe functional effects on transcription, not one universal molecular mechanism. Regulators can change polymerase recruitment, promoter escape, chromatin accessibility, elongation or the stability of regulatory complexes.
$m06_l28_s5$,
50,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'input-output','theory','Regulatory input–output logic',
$m06_l28_s6$
A regulatory system can be represented as inputs such as metabolites, hormones or transcription factors being transformed by molecular machinery into outputs such as transcription rate, RNA abundance or protein abundance. These outputs are related but not equivalent.

![Regulatory input–output logic](/academic/bioinf-ug-101/m06/regulatory-input-output.svg)
$m06_l28_s6$,
60,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'occupancy','derivation','Binding occupancy model',
$m06_l28_s7$
For a simple one-site equilibrium model, occupancy can be represented by $\theta=[R]/(K_d+[R])$. This captures saturation and provides a bridge between regulator concentration, binding affinity and regulatory response without claiming that real promoters are single-site equilibrium systems.
$m06_l28_s7$,
70,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'hill','derivation','Cooperative response model',
$m06_l28_s8$
A Hill-style response $f(x)=x^n/(K^n+x^n)$ provides a phenomenological description of graded versus steep regulatory responses. The Hill coefficient controls steepness but should not automatically be interpreted as a literal count of interacting molecules.
$m06_l28_s8$,
80,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'feedback','theory','Feedback regulation',
$m06_l28_s9$
Negative feedback can stabilise outputs and reduce sensitivity to perturbations, while positive feedback can amplify responses or support persistent states. Behaviour depends on gain, timing, degradation and network context.

![Feedback regulation](/academic/bioinf-ug-101/m06/activation-repression.svg)
$m06_l28_s9$,
90,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'feedforward','theory','Feed-forward motifs',
$m06_l28_s10$
Feed-forward architectures allow one regulator to influence a target directly and indirectly through another regulator. They can create delays, persistence detection or filtering, illustrating how network wiring changes temporal behaviour.
$m06_l28_s10$,
100,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'noise','theory','Stochastic gene expression',
$m06_l28_s11$
Transcription is probabilistic at single-cell scale and can occur in bursts. Genetically identical cells can therefore occupy different expression states, and bulk averages can hide biologically important heterogeneity.

![Stochastic gene expression](/academic/bioinf-ug-101/m06/regulatory-feedback.svg)
$m06_l28_s11$,
110,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'time','theory','Dynamic regulation',
$m06_l28_s12$
Regulatory events occur on different time scales. Factor binding can change rapidly, chromatin remodelling may be slower, RNA accumulates and decays, and protein turnover introduces additional delay; therefore one time point can be misleading.
$m06_l28_s12$,
120,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'context','application','Context-dependent regulation',
$m06_l28_s13$
The same regulator can have different target sets or effects in different cell types because accessible DNA, cofactors, competing factors and signalling states differ. Regulatory function is therefore conditional on cellular context.
$m06_l28_s13$,
130,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'measurement','application','What expression assays measure',
$m06_l28_s14$
RNA-seq measures RNA abundance, nascent-transcription assays more directly measure newly synthesised RNA, reporter assays test engineered constructs and proteomics measures protein-level outputs. Mechanistic claims must match the measured molecular layer.

![What expression assays measure](/academic/bioinf-ug-101/m06/expression-noise.svg)
$m06_l28_s14$,
140,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'dose-response','application','Dose–response interpretation',
$m06_l28_s15$
Regulatory dose–response curves can show thresholding, saturation, cooperativity or multiple phases. Similar curve shapes can arise from different mechanisms, so response shape alone does not identify the molecular cause.
$m06_l28_s15$,
150,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-occupancy','worked_example','Worked example: saturation',
$m06_l28_s16$
If $K_d=10$ nM, regulator concentration of 10 nM gives $\theta=0.5$, while 90 nM gives $\theta=0.9$. A nine-fold concentration increase therefore does not produce a nine-fold occupancy increase.
$m06_l28_s16$,
160,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-inference','worked_example','Worked example: expression is not mechanism',
$m06_l28_s17$
A treatment doubles mRNA abundance. Increased transcription, reduced RNA degradation or altered cell composition are all possible. Without additional evidence, claiming promoter activation is more specific than the data support.
$m06_l28_s17$,
170,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','Regulation in bioinformatics data',
$m06_l28_s18$
Regulatory analysis links genomic coordinates, motifs, accessibility peaks, factor occupancy, expression matrices and perturbation outcomes. Each observation must retain its condition, genomic context and evidence provenance.
$m06_l28_s18$,
180,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'limitations','extension','Limits of simplified models',
$m06_l28_s19$
Occupancy and Hill models are useful abstractions but omit non-equilibrium kinetics, multiple sites, chromatin state, molecular crowding and feedback. Models should clarify reasoning, not replace biological evidence.
$m06_l28_s19$,
190,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common regulation misconceptions',
$m06_l28_s20$
Common errors include treating genes as simply on/off, equating RNA abundance with transcription rate, assuming correlation implies regulation and assigning one fixed role or target set to a regulator across all contexts.
$m06_l28_s20$,
200,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m06_l28_s21$
Learners should distinguish constitutive and conditional expression, interpret a saturation curve, identify feedback type, separate RNA abundance from transcription rate and explain how identical genomes can support different cell states.
$m06_l28_s21$,
210,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'diagnostic','mastery_check','Diagnostic synthesis',
$m06_l28_s22$
Given a regulatory scenario, the learner should identify the input, molecular regulator, regulatory target, measured output and evidence level before proposing a mechanism.
$m06_l28_s22$,
220,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m06_l28_s23$
Gene regulation is multilayered, dynamic, stochastic and context-dependent. Strong reasoning separates regulatory input, molecular mechanism, measured output and strength of evidence.
$m06_l28_s23$,
230,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension-task','extension','Extension: distinguish transcription from RNA stability',
$m06_l28_s24$
Design an experiment that distinguishes increased transcription from reduced RNA degradation after treatment. Specify measurements, timing, controls and the expected patterns under each explanation.
$m06_l28_s24$,
240,'draft'
from _m06_lessons where lesson_number=28;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Regulatory DNA and regulatory proteins',
$m06_l29_s1$
Promoters, enhancers and silencers are DNA elements; transcription factors and cofactors are molecules that bind or act through them. Keeping element and protein distinct is foundational for regulatory annotation.

![Regulatory DNA and regulatory proteins](/academic/bioinf-ug-101/m06/tf-dna-binding.svg)
$m06_l29_s1$,
10,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_l29_s2$
A motif match does not prove in-vivo binding. Learners should explain how sequence affinity, factor abundance, chromatin accessibility, cofactors and competition determine occupancy.
$m06_l29_s2$,
20,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motivation','motivation','Why sequence alone is insufficient',
$m06_l29_s3$
Genomes contain many motif-like sequences that are never used as functional regulatory sites. Cellular context determines which sequence possibilities become occupied and functional.
$m06_l29_s3$,
30,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'tf-definition','theory','Sequence-specific transcription factors',
$m06_l29_s4$
Transcription factors recognise DNA features through DNA-binding domains and influence transcription using activation, repression or interaction domains. Binding is probabilistic and sequence preferences are usually graded.

![Sequence-specific transcription factors](/academic/bioinf-ug-101/m06/promoter-enhancer.svg)
$m06_l29_s4$,
40,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motif','theory','Motifs and position-weight models',
$m06_l29_s5$
Motifs summarise sequence preferences across binding sites. Position-weight models score candidate sequences but generate hypotheses rather than direct evidence of occupancy or function.
$m06_l29_s5$,
50,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'affinity','derivation','Affinity and occupancy',
$m06_l29_s6$
For a simple site, lower $K_d$ indicates stronger affinity and occupancy follows a saturating relationship. Sequence variants can shift affinity and response without completely abolishing binding.
$m06_l29_s6$,
60,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cooperativity','theory','Cooperative binding',
$m06_l29_s7$
Binding of one factor can alter the probability of another factor binding through direct protein interaction, DNA shape, nucleosome displacement or shared cofactors. Cooperation can create non-additive responses.

![Cooperative binding](/academic/bioinf-ug-101/m06/cooperative-binding.svg)
$m06_l29_s7$,
70,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'promoter','theory','Promoter architecture',
$m06_l29_s8$
Promoters organise transcription initiation around transcription start regions and combinations of core and regulatory sequence features. No single canonical motif defines every promoter.
$m06_l29_s8$,
80,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'enhancer','theory','Enhancers',
$m06_l29_s9$
Enhancers are regulatory DNA regions that can increase target-gene transcription from variable distances. Their activity is often cell-type-specific and depends on transcription factors, cofactors and chromatin state.
$m06_l29_s9$,
90,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'silencer','theory','Silencers and repressive elements',
$m06_l29_s10$
Silencers reduce transcription through bound repressors or recruited inhibitory complexes. A region can have different regulatory effects in different cellular contexts.

![Silencers and repressive elements](/academic/bioinf-ug-101/m06/enhancer-silencer.svg)
$m06_l29_s10$,
100,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'combinatorial','theory','Combinatorial control',
$m06_l29_s11$
Eukaryotic regulatory output often reflects combinations of factors, concentrations, binding arrangements and cofactors rather than one factor acting independently.
$m06_l29_s11$,
110,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cofactors','theory','Cofactors and coregulators',
$m06_l29_s12$
DNA-binding factors often specify where regulation occurs while coactivators, corepressors, mediator-like complexes or chromatin remodelers provide much of the molecular activity.
$m06_l29_s12$,
120,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motif-vs-binding','application','Motif occurrence versus occupancy',
$m06_l29_s13$
Motif scanning predicts possible sites, while occupancy assays provide evidence that a factor is associated with a genomic region. Neither step alone proves functional regulation.

![Motif occurrence versus occupancy](/academic/bioinf-ug-101/m06/motif-to-binding-evidence.svg)
$m06_l29_s13$,
130,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'chip','application','ChIP-type evidence',
$m06_l29_s14$
ChIP-seq and related assays identify regions enriched for DNA associated with a protein or histone modification. Interpretation depends on antibody specificity, controls, peak resolution and biological context.
$m06_l29_s14$,
140,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'accessibility','application','Accessibility and footprint evidence',
$m06_l29_s15$
ATAC- or DNase-based assays identify accessible regions, and local protection patterns can suggest occupancy. Footprints are indirect and affected by enzyme bias and factor residence time.
$m06_l29_s15$,
150,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'variant','application','Regulatory variants',
$m06_l29_s16$
A nucleotide variant can alter motif affinity, accessibility or factor recruitment, but a predicted motif-score change is not equivalent to a demonstrated expression effect.
$m06_l29_s16$,
160,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-motif','worked_example','Worked example: motif without factor',
$m06_l29_s17$
A high-scoring TF-X motif is present, but TF-X is not expressed in the studied cell type. The sequence remains a candidate site, yet occupancy is biologically unlikely in that context.
$m06_l29_s17$,
170,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'worked-coop','worked_example','Worked example: non-additive enhancer effects',
$m06_l29_s18$
Mutation of either of two enhancer sites modestly reduces expression, whereas mutating both nearly abolishes it. The pattern supports combinatorial regulation but does not by itself reveal the physical mechanism.
$m06_l29_s18$,
180,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'causal-perturbation','application','Perturbation separates binding from function',
$m06_l29_s19$
CRISPR deletion, CRISPR interference, motif editing or factor depletion can test whether a candidate site is functionally required. Perturbation moves evidence toward causality but still requires specificity controls.

![Perturbation separates binding from function](/academic/bioinf-ug-101/m06/tf-network.svg)
$m06_l29_s19$,
190,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','Regulatory annotation workflow',
$m06_l29_s20$
A robust workflow integrates motif scans, accessibility, occupancy, enhancer annotation, expression and perturbation while preserving which claims are predicted, observed or functionally tested.
$m06_l29_s20$,
200,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common TF and enhancer misconceptions',
$m06_l29_s21$
Frequent errors include equating motif with binding, binding with regulation, enhancer with nearby gene, and transcription factor with enhancer. A factor can also act differently across contexts.
$m06_l29_s21$,
210,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m06_l29_s22$
Learners should distinguish regulatory elements from proteins, explain motif false positives, describe cooperative regulation, interpret binding evidence and outline evidence supporting a regulatory-variant claim.
$m06_l29_s22$,
220,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m06_l29_s23$
Transcription factors read regulatory DNA in context. Motifs nominate sites, occupancy assays test binding and perturbation tests function; strong interpretation keeps those evidence layers separate.
$m06_l29_s23$,
230,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: rank regulatory evidence',
$m06_l29_s24$
Rank motif match, accessibility, ChIP peak, reporter response, endogenous element deletion and TF perturbation for the claim that TF X activates gene Y, explaining what each evidence type can and cannot establish.
$m06_l29_s24$,
240,'draft'
from _m06_lessons where lesson_number=29;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Environmental state to transcriptional response',
$m06_l30_s1$
Bacterial regulation often uses compact promoters, operators, operons and rapidly acting regulators to couple environmental conditions to gene expression.

![Environmental state to transcriptional response](/academic/bioinf-ug-101/m06/operon-architecture.svg)
$m06_l30_s1$,
10,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_l30_s2$
An operon can co-transcribe several genes, but their final protein abundances need not be identical because translation efficiency and protein stability can differ.
$m06_l30_s2$,
20,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motivation','motivation','Why operons are powerful teaching models',
$m06_l30_s3$
Operons make regulatory logic visible because signal, regulator, DNA element and transcriptional output can often be followed in one compact locus.
$m06_l30_s3$,
30,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'operon','theory','Operon organisation',
$m06_l30_s4$
An operon typically contains a promoter controlling multiple coding regions in a polycistronic RNA. This enables coordinated transcription of genes participating in the same pathway.
$m06_l30_s4$,
40,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'operator','theory','Operators and repressors',
$m06_l30_s5$
Operators are regulatory DNA sites at which repressor occupancy can reduce transcription by blocking polymerase binding, promoter escape or transcriptional progression.

![Operators and repressors](/academic/bioinf-ug-101/m06/lac-logic.svg)
$m06_l30_s5$,
50,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'inducible','theory','Inducible systems',
$m06_l30_s6$
Inducible systems increase expression in response to signals that alter regulator state. The biological logic is often to express pathway genes only when the relevant substrate or condition is present.

![Inducible systems](/academic/bioinf-ug-101/m06/trp-logic.svg)
$m06_l30_s6$,
60,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'repressible','theory','Repressible systems',
$m06_l30_s7$
Biosynthetic pathways can reduce expression when the pathway end product is abundant, implementing economical negative feedback.
$m06_l30_s7$,
70,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'positive-negative','theory','Positive and negative control',
$m06_l30_s8$
Positive control increases transcription through an activator; negative control reduces transcription through a repressor. One promoter can integrate both forms simultaneously.
$m06_l30_s8$,
80,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'lac','worked_example','Worked example: carbon-source integration',
$m06_l30_s9$
The lactose-utilisation system integrates relief of repression with carbon-status-dependent activation. One environmental signal can therefore be necessary but not sufficient for maximal transcription.
$m06_l30_s9$,
90,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'trp','worked_example','Worked example: end-product feedback',
$m06_l30_s10$
In tryptophan biosynthesis, abundant end product can activate repression of biosynthetic genes, linking pathway output back to transcriptional control.
$m06_l30_s10$,
100,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'attenuation','theory','Attenuation',
$m06_l30_s11$
Because bacterial transcription and translation are coupled, ribosome behaviour on a leader region can alter nascent-RNA structure and determine whether transcription continues.

![Attenuation](/academic/bioinf-ug-101/m06/attenuation.svg)
$m06_l30_s11$,
110,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'riboswitch','theory','Riboswitches',
$m06_l30_s12$
Riboswitches are RNA elements whose structure changes after metabolite binding, allowing small molecules to regulate transcription or translation without a separate protein transcription factor.
$m06_l30_s12$,
120,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'two-component','theory','Two-component systems',
$m06_l30_s13$
Sensor kinases and response regulators convert environmental information into phosphorylation-dependent changes in transcriptional programmes.

![Two-component systems](/academic/bioinf-ug-101/m06/two-component-system.svg)
$m06_l30_s13$,
130,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'sigma','theory','Alternative sigma factors',
$m06_l30_s14$
Different sigma factors redirect RNA polymerase toward different promoter classes, enabling broad stress, developmental or environmental transcriptional programmes.
$m06_l30_s14$,
140,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'global-state','application','Global physiology modifies local logic',
$m06_l30_s15$
Growth rate, nutrient state, DNA supercoiling and competition among sigma factors can alter local promoter behaviour. The same promoter sequence can therefore respond differently across physiological states.

![Global physiology modifies local logic](/academic/bioinf-ug-101/m06/prokaryotic-regulatory-decision.svg)
$m06_l30_s15$,
150,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'quantitative','derivation','Simple repression as probability',
$m06_l30_s16$
A conceptual model $r=r_{max}P_{free}$ links transcription rate to the fraction of time a promoter is not blocked by repressor. It is intentionally simple but clarifies how occupancy can influence output.
$m06_l30_s16$,
160,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mutation','worked_example','Worked example: weakened operator binding',
$m06_l30_s17$
A mutation that lowers repressor affinity increases the probability that the promoter escapes repression, but final expression still depends on promoter strength and other regulatory inputs.
$m06_l30_s17$,
170,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'comparison','application','Compare mechanisms by signal and sensor',
$m06_l30_s18$
Operons, attenuation, riboswitches and two-component systems should be compared by signal, sensing mechanism, regulatory molecule, target step and output rather than memorised as unrelated examples.
$m06_l30_s18$,
180,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bioinformatics','application','Prokaryotic regulatory annotation',
$m06_l30_s19$
Promoter predictions, operon structure, motif conservation and transcriptomic responses can be combined computationally, but predicted regulatory relationships remain distinct from experimentally demonstrated ones.
$m06_l30_s19$,
190,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'limitations','extension','Limits of named-operon analogies',
$m06_l30_s20$
Classic operons are valuable models but do not represent the full diversity of bacterial regulation. Global regulators, small RNAs, DNA topology and condition-dependent promoter usage can produce more complex behaviour.
$m06_l30_s20$,
200,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common prokaryotic-regulation misconceptions',
$m06_l30_s21$
Frequent errors include treating inducer as synonymous with activator, forgetting positive control, assuming all operon genes yield equal protein output and memorising named systems without reconstructing their logic.
$m06_l30_s21$,
210,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m06_l30_s22$
Learners should distinguish operator, promoter and operon; compare inducible and repressible control; explain attenuation; describe two-component signalling and predict the effect of an operator mutation.
$m06_l30_s22$,
220,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m06_l30_s23$
Prokaryotic regulation integrates environmental and metabolic information through DNA-binding proteins, RNA structures, sigma factors and signalling systems. Mechanism is best understood by tracing signal to sensor to regulatory step to output.
$m06_l30_s23$,
230,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: regulatory truth table',
$m06_l30_s24$
Build a four-state truth table for one repressor and one activator, then explain why real expression can be graded rather than binary even when the logical architecture is simple.
$m06_l30_s24$,
240,'draft'
from _m06_lessons where lesson_number=30;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Regulation across genomic distance',
$m06_l31_s1$
Eukaryotic genes are controlled by promoters, distal enhancers, silencers, chromatin state and large regulatory complexes embedded in three-dimensional genome architecture.

![Regulation across genomic distance](/academic/bioinf-ug-101/m06/enhancer-promoter-loop.svg)
$m06_l31_s1$,
10,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_l31_s2$
The nearest gene to an enhancer is not necessarily its functional target. Linear distance, three-dimensional contact, promoter compatibility and cell state all matter.
$m06_l31_s2$,
20,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motivation','motivation','Why 3D architecture matters',
$m06_l31_s3$
Long genomes require regulatory elements to communicate across substantial distances while avoiding inappropriate cross-talk with neighbouring genes. Genome folding helps organise those possibilities.
$m06_l31_s3$,
30,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'long-range','theory','Long-range enhancer action',
$m06_l31_s4$
Enhancers can influence promoters tens or hundreds of kilobases away. Distance alone cannot identify targets, and regulatory communication is both physical and functional.
$m06_l31_s4$,
40,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'mediator','theory','Mediator and coactivator complexes',
$m06_l31_s5$
Sequence-specific factors often influence RNA polymerase II through large coactivator assemblies that integrate signals from promoters and enhancers.
$m06_l31_s5$,
50,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'looping','theory','Enhancer–promoter contacts',
$m06_l31_s6$
Chromatin looping can bring distal elements close in space, but detected contact is not automatically evidence of activation because contacts can be structural, transient or non-functional.

![Enhancer–promoter contacts](/academic/bioinf-ug-101/m06/chromatin-loop-domain.svg)
$m06_l31_s6$,
60,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'domains','theory','Chromatin interaction domains',
$m06_l31_s7$
Genomic regions show preferential internal contacts that can constrain enhancer–promoter communication. Domain boundaries are probabilistic and can vary by cell type and assay resolution.
$m06_l31_s7$,
70,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'boundaries','theory','Insulators and boundaries',
$m06_l31_s8$
Boundary-associated proteins and chromatin features can reduce inappropriate enhancer action across neighbouring domains. Boundary disruption can therefore rewire regulatory contacts.

![Insulators and boundaries](/academic/bioinf-ug-101/m06/cell-type-regulation.svg)
$m06_l31_s8$,
80,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cell-type','theory','Cell-type-specific regulatory programmes',
$m06_l31_s9$
Different cell types use different enhancer sets and transcription-factor combinations, allowing the same genome to produce distinct transcriptomes and biological identities.
$m06_l31_s9$,
90,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'pioneer','theory','Pioneer-factor logic',
$m06_l31_s10$
Some factors can engage relatively inaccessible chromatin and help create accessible regulatory states. Pioneer activity is an evidence-supported behaviour, not something inferred from motif presence alone.
$m06_l31_s10$,
100,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'alternative-promoters','theory','Alternative promoter usage',
$m06_l31_s11$
One gene can use different promoters across tissues or conditions, producing distinct 5-prime transcript structures and sometimes different coding or regulatory consequences.

![Alternative promoter usage](/academic/bioinf-ug-101/m06/coactivator-complex.svg)
$m06_l31_s11$,
110,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'3d-assays','application','Chromosome-conformation assays',
$m06_l31_s12$
3D genome assays estimate contact frequencies between regions. A contact map is an ensemble measurement, not a literal static folding diagram of one chromosome.
$m06_l31_s12$,
120,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'accessibility','application','Accessibility as evidence',
$m06_l31_s13$
ATAC- and DNase-based assays identify regions permissive to enzymatic access. Accessibility supports a regulatory hypothesis but does not by itself establish enhancer activity or target-gene identity.
$m06_l31_s13$,
130,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'occupancy','application','Occupancy and histone-state evidence',
$m06_l31_s14$
ChIP-type assays can map factors or histone modifications, but antibody specificity, peak calling and context affect interpretation; histone marks should not be treated as simple causal labels.
$m06_l31_s14$,
140,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'evidence-stack','application','Integrated regulatory evidence',
$m06_l31_s15$
Strong enhancer-target claims combine accessibility, factor occupancy, 3D contact, coordinated expression and perturbation. Each data layer answers a different question.

![Integrated regulatory evidence](/academic/bioinf-ug-101/m06/insulator-boundary.svg)
$m06_l31_s15$,
150,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'nearest-gene','worked_example','Worked example: nearest-gene failure',
$m06_l31_s16$
An enhancer 20 kb from gene A and 100 kb from gene B is deleted; B decreases while A does not. The example shows why nearest-gene assignment can fail.
$m06_l31_s16$,
160,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'boundary-disruption','worked_example','Worked example: regulatory rewiring',
$m06_l31_s17$
A structural variant removes a boundary so an enhancer gains access to a neighbouring developmental gene. The pathogenic mechanism is altered topology rather than an enhancer-sequence mutation.
$m06_l31_s17$,
170,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'single-cell','application','Single-cell regulatory heterogeneity',
$m06_l31_s18$
Single-cell RNA and chromatin assays reveal transient states that bulk assays average together, especially during differentiation or heterogeneous disease.
$m06_l31_s18$,
180,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'perturbation','application','Perturbing regulatory elements',
$m06_l31_s19$
CRISPR deletion, interference or activation can test candidate enhancers, but local chromatin disruption and off-target effects must be considered when interpreting causality.

![Perturbing regulatory elements](/academic/bioinf-ug-101/m06/regulatory-evidence-stack.svg)
$m06_l31_s19$,
190,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cis-trans','application','Cis- and trans-regulatory evidence',
$m06_l31_s20$
Allele-specific expression can help separate local cis effects from shared trans environments when two alleles occupy the same nucleus, although mapping bias and copy-number differences can confound interpretation.
$m06_l31_s20$,
200,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common eukaryotic-regulation misconceptions',
$m06_l31_s21$
Frequent errors include assigning enhancers to the nearest gene, equating contact with activation, treating domains as absolute walls and interpreting accessibility or histone marks as causal proof.
$m06_l31_s21$,
210,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m06_l31_s22$
Learners should explain enhancer-target uncertainty, distinguish contact from regulation, describe boundary function, explain cell-type specificity and propose evidence supporting one enhancer–promoter pair.
$m06_l31_s22$,
220,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m06_l31_s23$
Eukaryotic regulation is spatially distributed and context-dependent. Sequence, accessibility, occupancy, 3D contact and perturbation must be integrated to infer regulatory architecture.
$m06_l31_s23$,
230,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: enhancer-target evidence matrix',
$m06_l31_s24$
Create a matrix containing distance, co-accessibility, occupancy, 3D contact, expression association and perturbation for one candidate enhancer and define weak, moderate and strong target evidence.
$m06_l31_s24$,
240,'draft'
from _m06_lessons where lesson_number=31;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'orientation','orientation','Epigenetic regulation is multilayered',
$m06_l32_s1$
Chromatin accessibility, histone modifications and DNA methylation can influence regulatory state without changing the underlying DNA sequence. The term epigenetic should be used precisely rather than as a synonym for any expression difference.

![Epigenetic regulation is multilayered](/academic/bioinf-ug-101/m06/nucleosome-accessibility.svg)
$m06_l32_s1$,
10,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'prerequisite','prerequisite_check','Prerequisite diagnostic',
$m06_l32_s2$
A methylation–expression association does not prove that methylation caused the expression difference. Causal direction, cell composition and genomic context must be considered.
$m06_l32_s2$,
20,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'motivation','motivation','Why chromatin state matters',
$m06_l32_s3$
The same genomic sequence can be packaged into molecular states with different accessibility and regulatory potential, helping stable cell identities emerge from shared DNA.
$m06_l32_s3$,
30,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'nucleosome','theory','Nucleosome occupancy and accessibility',
$m06_l32_s4$
DNA wrapped around nucleosomes is less accessible to many DNA-binding proteins. Nucleosomes can move, be removed or be remodelled, so accessibility is dynamic.
$m06_l32_s4$,
40,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'remodellers','theory','ATP-dependent chromatin remodelling',
$m06_l32_s5$
Chromatin-remodelling complexes use ATP to reposition or restructure nucleosomes, altering regulatory access. Different complexes have distinct activities and genomic roles.

![ATP-dependent chromatin remodelling](/academic/bioinf-ug-101/m06/histone-modifications.svg)
$m06_l32_s5$,
50,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'histone','theory','Histone modifications',
$m06_l32_s6$
Histone tails can be acetylated, methylated or otherwise modified. These marks can alter molecular interactions or recruit specialised binding proteins, with effects depending on residue and genomic context.
$m06_l32_s6$,
60,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'writers-readers-erasers','theory','Writers, readers and erasers',
$m06_l32_s7$
Enzymes can install or remove modifications and specialised proteins can recognise them. This framework is useful but does not imply one-mark/one-function rules.
$m06_l32_s7$,
70,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'acetylation','theory','Histone acetylation',
$m06_l32_s8$
Histone acetylation often correlates with accessible active chromatin and can alter lysine charge or recruit bromodomain-containing proteins, but correlation with activity does not prove initiating causality.
$m06_l32_s8$,
80,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'histone-methylation','theory','Histone methylation is context dependent',
$m06_l32_s9$
Histone methylation can mark active or repressed states depending on residue and methylation degree. Therefore generic statements that histone methylation silences genes are incorrect.

![Histone methylation is context dependent](/academic/bioinf-ug-101/m06/dna-methylation.svg)
$m06_l32_s9$,
90,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'dna-methylation','theory','DNA methylation',
$m06_l32_s10$
In vertebrates, methylation frequently occurs at CpG cytosines. Promoter, enhancer and gene-body methylation can have different biological relationships with transcription.
$m06_l32_s10$,
100,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cpg','theory','CpG islands and genomic context',
$m06_l32_s11$
CpG islands are GC-rich regions with elevated CpG density and often occur near promoters, but CpG density, measured methylation and regulatory function remain separate properties.
$m06_l32_s11$,
110,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'maintenance','theory','Maintenance and de-novo methylation',
$m06_l32_s12$
Maintenance mechanisms can copy methylation patterns after replication while other enzymes establish new methylation states, providing one route for persistence across cell division.
$m06_l32_s12$,
120,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'demethylation','theory','Active and passive demethylation',
$m06_l32_s13$
Methylation can decrease through replication without maintenance or through enzymatic pathways, demonstrating that epigenetic states are dynamic and reversible.
$m06_l32_s13$,
130,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'bisulfite','application','Bisulfite measurement logic',
$m06_l32_s14$
Bisulfite treatment differentially converts unmethylated and methylated cytosines, allowing methylation to be inferred after sequencing. Conversion efficiency, coverage and sequence context affect interpretation.

![Bisulfite measurement logic](/academic/bioinf-ug-101/m06/bisulfite-logic.svg)
$m06_l32_s14$,
140,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'beta','derivation','Methylation fractions',
$m06_l32_s15$
A simple methylation fraction is $\hat{\beta}=M/(M+U)$ for methylated-supporting reads $M$ and unmethylated-supporting reads $U$. The estimate ignores uncertainty unless coverage is also considered.
$m06_l32_s15$,
150,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'coverage','worked_example','Worked example: same beta, different evidence',
$m06_l32_s16$
One methylated and one unmethylated read gives beta 0.5, as do 100 methylated and 100 unmethylated reads. The point estimate is identical but the evidence strength is not.
$m06_l32_s16$,
160,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'cell-composition','application','Cell-composition confounding',
$m06_l32_s17$
Bulk tissues mix cell types with distinct methylation and expression states. Apparent epigenetic differences can therefore arise from changing cellular proportions rather than within-cell molecular change.
$m06_l32_s17$,
170,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'causality','application','Association versus causal direction',
$m06_l32_s18$
Chromatin changes can cause transcriptional changes, transcription can reshape chromatin, and both can respond to a third process. Perturbation, time ordering or stronger causal design is required for directional claims.
$m06_l32_s18$,
180,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'epigenetic-memory','theory','Epigenetic memory and persistence',
$m06_l32_s19$
Some states persist through cell division because chromatin-associated information is re-established after replication. Persistence can involve DNA methylation, histone systems and transcription-factor networks.

![Epigenetic memory and persistence](/academic/bioinf-ug-101/m06/epigenetic-state.svg)
$m06_l32_s19$,
190,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'multiomics','application','Integrating epigenomic data',
$m06_l32_s20$
Methylation, accessibility, histone marks, occupancy and RNA expression provide complementary layers. Concordance can strengthen a regulatory model but does not automatically establish causality.
$m06_l32_s20$,
200,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'misconception','misconception','Common epigenetics misconceptions',
$m06_l32_s21$
Frequent errors include saying methylation always silences genes, treating epigenetic marks as permanent, ignoring cell composition, interpreting histone marks as causal labels and using epigenetic as a synonym for non-genetic.

![Common epigenetics misconceptions](/academic/bioinf-ug-101/m06/causality-epigenetics.svg)
$m06_l32_s21$,
210,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'practice','practice','Practice set',
$m06_l32_s22$
Learners should distinguish DNA from histone methylation, calculate a methylation fraction, explain cell-composition confounding and give alternative causal directions for methylation–expression association.
$m06_l32_s22$,
220,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'summary','summary','Lesson synthesis',
$m06_l32_s23$
Epigenetic regulation is dynamic and context-dependent. Accessibility, histone modifications and DNA methylation influence and reflect regulatory state, and their meaning depends on locus, cell type, measurement and causal direction.
$m06_l32_s23$,
230,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select id,'extension','extension','Extension: test causal direction',
$m06_l32_s24$
For a CpG associated with nearby-gene expression, propose experiments or analyses that distinguish methylation-as-cause, methylation-as-consequence and confounding by cell state.
$m06_l32_s24$,
240,'draft'
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M06 · L28 · Teaching progression',
$m06_l28_ti1$
Teach from biological input to regulatory object to molecular action to measured output, then connect the mechanism explicitly to the evidence available.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M06 · L28 · Explanation variants',
$m06_l28_ti2$
Switch between molecular, network, quantitative-response and data-layer explanations so the learner can translate between mechanism and analysis.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M06 · L28 · Misconception diagnostic',
$m06_l28_ti3$
Probe the highest-risk category errors before adding detail and require the learner to explain why an incorrect interpretation is unsupported.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M06 · L28 · Diagnostic question',
$m06_l28_ti4$
Give a novel scenario and ask the learner to identify the regulatory element or molecule, context, measured output and evidence strength before proposing a mechanism.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M06 · L28 · Intervention strategy',
$m06_l28_ti5$
When reasoning becomes vague, force four fields: regulatory object, genomic or cellular context, molecular action and observed data.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M06 · L28 · Socratic sequence',
$m06_l28_ti6$
Ask what is physically present, what can bind or change, what measurement would detect that change and what causal conclusion is justified.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M06 · L28 · Example ladder',
$m06_l28_ti7$
Progress from a canonical mechanism to a context-dependent exception and then to a conflicting multi-omic evidence case.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M06 · L28 · Tutor calibration',
$m06_l28_ti8$
Require mechanistic directionality, condition specificity and evidence-aware language; do not reward vocabulary alone or association-to-causation leaps.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M06 · L28 · Mastery criterion',
$m06_l28_ti9$
Mastery requires accurate terminology, mechanistic explanation, interpretation of a novel regulatory dataset and separation of prediction, association, observation and causal evidence.

Lesson-specific focus: multi-level regulation, occupancy and Hill-style responses, feedback, time dependence, expression noise and measurement-layer distinctions.
$m06_l28_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m06_lessons where lesson_number=28;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M06 · L29 · Teaching progression',
$m06_l29_ti1$
Teach from biological input to regulatory object to molecular action to measured output, then connect the mechanism explicitly to the evidence available.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M06 · L29 · Explanation variants',
$m06_l29_ti2$
Switch between molecular, network, quantitative-response and data-layer explanations so the learner can translate between mechanism and analysis.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M06 · L29 · Misconception diagnostic',
$m06_l29_ti3$
Probe the highest-risk category errors before adding detail and require the learner to explain why an incorrect interpretation is unsupported.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M06 · L29 · Diagnostic question',
$m06_l29_ti4$
Give a novel scenario and ask the learner to identify the regulatory element or molecule, context, measured output and evidence strength before proposing a mechanism.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M06 · L29 · Intervention strategy',
$m06_l29_ti5$
When reasoning becomes vague, force four fields: regulatory object, genomic or cellular context, molecular action and observed data.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M06 · L29 · Socratic sequence',
$m06_l29_ti6$
Ask what is physically present, what can bind or change, what measurement would detect that change and what causal conclusion is justified.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M06 · L29 · Example ladder',
$m06_l29_ti7$
Progress from a canonical mechanism to a context-dependent exception and then to a conflicting multi-omic evidence case.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M06 · L29 · Tutor calibration',
$m06_l29_ti8$
Require mechanistic directionality, condition specificity and evidence-aware language; do not reward vocabulary alone or association-to-causation leaps.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M06 · L29 · Mastery criterion',
$m06_l29_ti9$
Mastery requires accurate terminology, mechanistic explanation, interpretation of a novel regulatory dataset and separation of prediction, association, observation and causal evidence.

Lesson-specific focus: TF–DNA affinity, motifs versus occupancy, promoters, enhancers, silencers, cooperativity, regulatory variants and evidence provenance.
$m06_l29_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m06_lessons where lesson_number=29;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M06 · L30 · Teaching progression',
$m06_l30_ti1$
Teach from biological input to regulatory object to molecular action to measured output, then connect the mechanism explicitly to the evidence available.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M06 · L30 · Explanation variants',
$m06_l30_ti2$
Switch between molecular, network, quantitative-response and data-layer explanations so the learner can translate between mechanism and analysis.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M06 · L30 · Misconception diagnostic',
$m06_l30_ti3$
Probe the highest-risk category errors before adding detail and require the learner to explain why an incorrect interpretation is unsupported.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M06 · L30 · Diagnostic question',
$m06_l30_ti4$
Give a novel scenario and ask the learner to identify the regulatory element or molecule, context, measured output and evidence strength before proposing a mechanism.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M06 · L30 · Intervention strategy',
$m06_l30_ti5$
When reasoning becomes vague, force four fields: regulatory object, genomic or cellular context, molecular action and observed data.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M06 · L30 · Socratic sequence',
$m06_l30_ti6$
Ask what is physically present, what can bind or change, what measurement would detect that change and what causal conclusion is justified.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M06 · L30 · Example ladder',
$m06_l30_ti7$
Progress from a canonical mechanism to a context-dependent exception and then to a conflicting multi-omic evidence case.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M06 · L30 · Tutor calibration',
$m06_l30_ti8$
Require mechanistic directionality, condition specificity and evidence-aware language; do not reward vocabulary alone or association-to-causation leaps.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M06 · L30 · Mastery criterion',
$m06_l30_ti9$
Mastery requires accurate terminology, mechanistic explanation, interpretation of a novel regulatory dataset and separation of prediction, association, observation and causal evidence.

Lesson-specific focus: operons, positive and negative control, induction, repression, attenuation, riboswitches, sigma factors, two-component systems and physiological integration.
$m06_l30_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m06_lessons where lesson_number=30;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M06 · L31 · Teaching progression',
$m06_l31_ti1$
Teach from biological input to regulatory object to molecular action to measured output, then connect the mechanism explicitly to the evidence available.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M06 · L31 · Explanation variants',
$m06_l31_ti2$
Switch between molecular, network, quantitative-response and data-layer explanations so the learner can translate between mechanism and analysis.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M06 · L31 · Misconception diagnostic',
$m06_l31_ti3$
Probe the highest-risk category errors before adding detail and require the learner to explain why an incorrect interpretation is unsupported.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M06 · L31 · Diagnostic question',
$m06_l31_ti4$
Give a novel scenario and ask the learner to identify the regulatory element or molecule, context, measured output and evidence strength before proposing a mechanism.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M06 · L31 · Intervention strategy',
$m06_l31_ti5$
When reasoning becomes vague, force four fields: regulatory object, genomic or cellular context, molecular action and observed data.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M06 · L31 · Socratic sequence',
$m06_l31_ti6$
Ask what is physically present, what can bind or change, what measurement would detect that change and what causal conclusion is justified.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M06 · L31 · Example ladder',
$m06_l31_ti7$
Progress from a canonical mechanism to a context-dependent exception and then to a conflicting multi-omic evidence case.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M06 · L31 · Tutor calibration',
$m06_l31_ti8$
Require mechanistic directionality, condition specificity and evidence-aware language; do not reward vocabulary alone or association-to-causation leaps.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M06 · L31 · Mastery criterion',
$m06_l31_ti9$
Mastery requires accurate terminology, mechanistic explanation, interpretation of a novel regulatory dataset and separation of prediction, association, observation and causal evidence.

Lesson-specific focus: long-range enhancer action, coactivators, chromatin domains, boundaries, 3D contact, cell-type specificity, accessibility, single-cell states and perturbation evidence.
$m06_l31_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m06_lessons where lesson_number=31;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'teaching_strategy','M06 · L32 · Teaching progression',
$m06_l32_ti1$
Teach from biological input to regulatory object to molecular action to measured output, then connect the mechanism explicitly to the evidence available.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'explanation_variant','M06 · L32 · Explanation variants',
$m06_l32_ti2$
Switch between molecular, network, quantitative-response and data-layer explanations so the learner can translate between mechanism and analysis.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'misconception','M06 · L32 · Misconception diagnostic',
$m06_l32_ti3$
Probe the highest-risk category errors before adding detail and require the learner to explain why an incorrect interpretation is unsupported.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'diagnostic_question','M06 · L32 · Diagnostic question',
$m06_l32_ti4$
Give a novel scenario and ask the learner to identify the regulatory element or molecule, context, measured output and evidence strength before proposing a mechanism.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'intervention_strategy','M06 · L32 · Intervention strategy',
$m06_l32_ti5$
When reasoning becomes vague, force four fields: regulatory object, genomic or cellular context, molecular action and observed data.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'socratic_sequence','M06 · L32 · Socratic sequence',
$m06_l32_ti6$
Ask what is physically present, what can bind or change, what measurement would detect that change and what causal conclusion is justified.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'example_ladder','M06 · L32 · Example ladder',
$m06_l32_ti7$
Progress from a canonical mechanism to a context-dependent exception and then to a conflicting multi-omic evidence case.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'tutor_calibration','M06 · L32 · Tutor calibration',
$m06_l32_ti8$
Require mechanistic directionality, condition specificity and evidence-aware language; do not reward vocabulary alone or association-to-causation leaps.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80
from _m06_lessons where lesson_number=32;

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select id,'mastery_criterion','M06 · L32 · Mastery criterion',
$m06_l32_ti9$
Mastery requires accurate terminology, mechanistic explanation, interpretation of a novel regulatory dataset and separation of prediction, association, observation and causal evidence.

Lesson-specific focus: nucleosome accessibility, remodelling, histone modifications, DNA methylation, bisulfite logic, methylation fractions, cell-composition confounding and causal direction.
$m06_l32_ti9$,
'tutor_and_ai','undergraduate',5,'draft',90
from _m06_lessons where lesson_number=32;

do $verify$
declare r record; v_sections int; v_ti int; v_non_draft int;
begin
  for r in
    select l.lesson_number, count(distinct s.id) as sections,
           count(distinct ti.id) filter(where ti.title like 'M06 ·%') as ti
    from _m06_lessons l
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    group by l.lesson_number order by l.lesson_number
  loop
    if r.sections<>24 or r.ti<>9 then
      raise exception 'M06 verification failed at lesson %: sections=%, ti=%',r.lesson_number,r.sections,r.ti;
    end if;
  end loop;
  select count(*) into v_sections from public.academic_lesson_sections where lesson_id in (select id from _m06_lessons);
  select count(*) into v_ti from public.academic_teaching_intelligence where lesson_id in (select id from _m06_lessons) and title like 'M06 ·%';
  if v_sections<>120 or v_ti<>45 then raise exception 'M06 total verification failed: sections=%, ti=%',v_sections,v_ti; end if;
  select count(*) into v_non_draft from (
    select lifecycle_status from public.academic_lesson_sections where lesson_id in (select id from _m06_lessons)
    union all
    select lifecycle_status from public.academic_teaching_intelligence where lesson_id in (select id from _m06_lessons) and title like 'M06 ·%'
  ) x where lifecycle_status<>'draft';
  if v_non_draft<>0 then raise exception 'M06 lifecycle verification failed: non-draft rows=%',v_non_draft; end if;
end;
$verify$;

commit;
