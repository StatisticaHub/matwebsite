-- ============================================================
-- BIOINF-UG-101 · Assessment 08
-- Tutor Mastery Oral Viva
--
-- 8 oral-viva stations
-- 40 marks total
-- 45 minutes total estimated time
-- 16 examiner/learner hints
-- 8 canonical response frameworks with marking guidance
--
-- Draft only. No review/publish/delivery transitions.
-- Scope: whole course, with emphasis on teaching mastery.
-- ============================================================

begin;


do $preflight$
declare
  v_assessment_id uuid;
  v_existing_mappings integer;
  v_existing_questions integer;
begin
  select a.id
  into v_assessment_id
  from public.academic_course_assessments a
  join public.academic_courses c on c.id=a.course_id
  where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and c.code='BIOINF-UG-101'
    and c.lifecycle_status='draft'
    and a.title='Tutor Mastery Oral Viva'
    and a.assessment_type='oral_viva'
    and a.marks=40
    and a.estimated_minutes=45
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'BIOINF Assessment 08 viva container not found in expected draft state.';
  end if;

  select count(*) into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'BIOINF Assessment 08 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*) into v_existing_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-viva-q%';

  if v_existing_questions<>0 then
    raise exception 'BIOINF Assessment 08 slug namespace is not empty. Existing questions=%',
      v_existing_questions;
  end if;
end;
$preflight$;

insert into public.academic_questions
(
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,review_notes,
  academic_level,assessment_mode,response_mode,rigor_level,version_number,
  research_notes,authoring_standard
)
values
(
'bioinf-ug-101-assessment-viva-q01',
'Teach DNA complementarity at two levels',
$prompt1$
You are teaching DNA complementarity.

First, explain the idea to a beginner in no more than 60 seconds without sacrificing biological accuracy. Then give a second, more advanced explanation that includes antiparallel strand orientation, hydrogen bonding, base stacking and why GC content alone does not completely determine duplex stability.

The examiner may interrupt and ask you to clarify any term you use.
$prompt1$,
'extended_response',
4,
'apply',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical station for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
'Draft tutor-mastery viva station. Validate biological accuracy, oral timing, examiner prompts, teaching-performance rubric and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
'Assess subject mastery together with explanation quality, misconception diagnosis, scaffolding and epistemic caution.',
'MAT BIOINF-UG-101 Tutor Mastery Viva Standard v1'
),
(
'bioinf-ug-101-assessment-viva-q02',
'Correct a leading-versus-lagging misconception',
$prompt2$
A student says:

> 'The leading strand is made 5'→3', but the lagging strand is made 3'→5' because it goes the other way.'

Respond as a tutor. Identify the exact misconception, correct it, and give one short diagnostic question you would ask next to check whether the student now understands the mechanism.
$prompt2$,
'interpretation',
4,
'analyse',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical station for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
'Draft tutor-mastery viva station. Validate biological accuracy, oral timing, examiner prompts, teaching-performance rubric and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
'Assess subject mastery together with explanation quality, misconception diagnosis, scaffolding and epistemic caution.',
'MAT BIOINF-UG-101 Tutor Mastery Viva Standard v1'
),
(
'bioinf-ug-101-assessment-viva-q03',
'Reason through transcription and translation aloud',
$prompt3$
The examiner gives you the DNA **template strand**:

$$
3'-TAC\;CTT\;AAG\;ATT-5'.
$$

Reason aloud through:

1. the mRNA sequence in 5'→3' orientation,
2. the codons,
3. the peptide,
4. one common student error you would anticipate and how you would prevent it.
$prompt3$,
'calculation',
4,
'apply',
5,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical station for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
'Draft tutor-mastery viva station. Validate biological accuracy, oral timing, examiner prompts, teaching-performance rubric and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
'Assess subject mastery together with explanation quality, misconception diagnosis, scaffolding and epistemic caution.',
'MAT BIOINF-UG-101 Tutor Mastery Viva Standard v1'
),
(
'bioinf-ug-101-assessment-viva-q04',
'Explain methylation without overclaiming causation',
$prompt4$
A student sees a dataset in which higher promoter DNA methylation is associated with lower gene expression and says:

> 'So methylation caused the gene to switch off.'

Explain how you would respond. Your answer should preserve the useful biological intuition while distinguishing association from causation and proposing one experiment that would strengthen causal inference.
$prompt4$,
'extended_response',
5,
'evaluate',
6,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical station for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
'Draft tutor-mastery viva station. Validate biological accuracy, oral timing, examiner prompts, teaching-performance rubric and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
'Assess subject mastery together with explanation quality, misconception diagnosis, scaffolding and epistemic caution.',
'MAT BIOINF-UG-101 Tutor Mastery Viva Standard v1'
),
(
'bioinf-ug-101-assessment-viva-q05',
'Teach biological versus technical replication',
$prompt5$
A student has one biological sample measured three times by qPCR and says:

> 'I have n=3 because I ran three replicates.'

Explain why this is incorrect, distinguish biological and technical replication, and describe how you would redesign the experiment if the aim is to compare treatment groups biologically.
$prompt5$,
'interpretation',
5,
'analyse',
6,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical station for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
'Draft tutor-mastery viva station. Validate biological accuracy, oral timing, examiner prompts, teaching-performance rubric and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
'Assess subject mastery together with explanation quality, misconception diagnosis, scaffolding and epistemic caution.',
'MAT BIOINF-UG-101 Tutor Mastery Viva Standard v1'
),
(
'bioinf-ug-101-assessment-viva-q06',
'Correct homology, orthology and conservation language',
$prompt6$
A learner says:

> 'These two genes are 82% homologous, so they are probably orthologs and therefore have the same function.'

Correct this statement carefully. Explain **homology**, **orthology**, **paralogy**, **percentage identity/similarity**, and why orthology or conservation does not guarantee identical function.
$prompt6$,
'extended_response',
5,
'analyse',
6,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical station for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
'Draft tutor-mastery viva station. Validate biological accuracy, oral timing, examiner prompts, teaching-performance rubric and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
'Assess subject mastery together with explanation quality, misconception diagnosis, scaffolding and epistemic caution.',
'MAT BIOINF-UG-101 Tutor Mastery Viva Standard v1'
),
(
'bioinf-ug-101-assessment-viva-q07',
'Scaffold ORF versus CDS for a struggling learner',
$prompt7$
A learner repeatedly says, 'If a sequence has an ATG and a stop codon, it is a gene.'

Show how you would teach the distinction between **reading frame**, **ORF**, **CDS**, **gene** and **stable functional protein** using a short scaffolded sequence of questions rather than a lecture. Include at least three questions you would ask the learner in order.
$prompt7$,
'extended_response',
5,
'apply',
6,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical station for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
'Draft tutor-mastery viva station. Validate biological accuracy, oral timing, examiner prompts, teaching-performance rubric and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
'Assess subject mastery together with explanation quality, misconception diagnosis, scaffolding and epistemic caution.',
'MAT BIOINF-UG-101 Tutor Mastery Viva Standard v1'
),
(
'bioinf-ug-101-assessment-viva-q08',
'Teach from molecule to bioinformatics-ready data',
$prompt8$
In six minutes, teach a concise whole-course synthesis answering:

**How does a biological question become a trustworthy bioinformatics-ready molecular dataset?**

Your explanation must connect at least five levels from the course, including molecular biology, gene regulation or variation, experimental design, sequencing/measurement, metadata/quality control and the distinction between raw observations and later computational interpretation.

End with one sentence stating the principle you would want every BIOINF-UG-101 learner to remember.
$prompt8$,
'extended_response',
5,
'evaluate',
6,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical station for Tutor Mastery Oral Viva. Human academic review required before approval/publication.',
'Draft tutor-mastery viva station. Validate biological accuracy, oral timing, examiner prompts, teaching-performance rubric and accessibility before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
'Assess subject mastery together with explanation quality, misconception diagnosis, scaffolding and epistemic caution.',
'MAT BIOINF-UG-101 Tutor Mastery Viva Standard v1'
);

with hints(question_slug,hint_text,hint_level,sort_order) as (
  values
('bioinf-ug-101-assessment-viva-q01','A strong tutor changes the depth, not the underlying truth.',1,10),
('bioinf-ug-101-assessment-viva-q01','Do not describe GC-rich DNA as stronger solely because it has ''more hydrogen bonds''.',2,20),
('bioinf-ug-101-assessment-viva-q02','Both new DNA strands are synthesised 5''→3''.',1,10),
('bioinf-ug-101-assessment-viva-q02','The difference is continuity and geometry relative to fork movement, not the chemical direction of polymerisation.',2,20),
('bioinf-ug-101-assessment-viva-q03','The RNA is complementary to the template strand.',1,10),
('bioinf-ug-101-assessment-viva-q03','Use U rather than T and stop at UAA.',2,20),
('bioinf-ug-101-assessment-viva-q04','Do not replace one oversimplification with another: methylation can be biologically important.',1,10),
('bioinf-ug-101-assessment-viva-q04','A perturbation or time-resolved design is stronger than a cross-sectional association.',2,20),
('bioinf-ug-101-assessment-viva-q05','Repeated measurements of the same biological unit assess measurement precision, not biological variability.',1,10),
('bioinf-ug-101-assessment-viva-q05','Independent biological units are needed to estimate between-unit biological variation.',2,20),
('bioinf-ug-101-assessment-viva-q06','Homology is a relationship of shared ancestry, not a percentage.',1,10),
('bioinf-ug-101-assessment-viva-q06','Orthology/paralogy classification depends on evolutionary history, not only sequence similarity.',2,20),
('bioinf-ug-101-assessment-viva-q07','Start with what can be inferred from sequence alone, then move toward evidence beyond sequence.',1,10),
('bioinf-ug-101-assessment-viva-q07','A Socratic sequence should make the learner articulate the distinction.',2,20),
('bioinf-ug-101-assessment-viva-q08','Think chain: molecule → biological mechanism → sample → assay → digital observation → metadata/QC → later analysis.',1,10),
('bioinf-ug-101-assessment-viva-q08','A strong synthesis explains why upstream biological understanding constrains downstream computation.',2,20)
)
insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order
from hints h
join public.academic_questions q on q.slug=h.question_slug;

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $vivaq01a$
A strong response gives an accessible first explanation, then a technically precise explanation including antiparallel strands, complementary pairing, hydrogen bonds, base stacking and contextual determinants of stability.
$vivaq01a$,
  $vivaq01b$
At beginner level, a good explanation might say that DNA has two strands whose bases pair in a predictable way: A pairs with T, and G pairs with C. Because of this rule, knowing one strand lets us infer the other.

At advanced level, the strands are antiparallel, so one runs 5'→3' while the partner runs 3'→5'. Watson–Crick base pairing provides complementary recognition through hydrogen bonding, while base stacking and the surrounding ionic and solvent environment contribute substantially to duplex stability. GC-rich regions can often be more thermally stable, but stability also depends on sequence context, salt, neighbouring bases and other physical conditions.

For tutoring mastery, the key is to preserve accuracy while changing language, depth and pace for the learner.
$vivaq01b$,
  $vivaq01c$
5 marks: accurate beginner explanation (1), accurate advanced orientation/pairing (1), hydrogen bonding plus base stacking (1), nuanced GC/stability statement (1), clear adaptation of explanation to learner level (1).
$vivaq01c$,
  $vivaq01d$
Giving two explanations at the same level; saying DNA strands are parallel; teaching that GC percentage alone determines stability.
$vivaq01d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-viva-q01';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $vivaq02a$
Both daughter strands are synthesised 5'→3'. The lagging strand is discontinuous because polymerase must repeatedly synthesize 5'→3' on an antiparallel template as the fork opens.
$vivaq02a$,
  $vivaq02b$
The misconception is the belief that lagging-strand DNA polymerisation proceeds 3'→5'. It does not. DNA polymerases extend both new strands only in the 5'→3' direction.

The lagging strand is discontinuous because the parental strands are antiparallel. As the replication fork opens, one template supports continuous 5'→3' synthesis toward the fork, whereas the opposite template must be copied in separate 5'→3' Okazaki fragments.

A useful diagnostic question is: 'If both DNA polymerases can only add nucleotides to a 3'-OH, what direction must both new strands grow?'
$vivaq02b$,
  $vivaq02c$
5 marks: identifies misconception precisely (1), states both strands synthesize 5'→3' (1), explains antiparallel/fork geometry (1), mentions discontinuous fragments/repriming (1), gives a diagnostic follow-up question that tests mechanism (1).
$vivaq02c$,
  $vivaq02d$
Merely saying the student is wrong without explaining why; reinforcing 3'→5' synthesis; asking a recall-only follow-up unrelated to mechanism.
$vivaq02d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-viva-q02';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $vivaq03a$
mRNA: $5'-AUG\;GAA\;UUC\;UAA-3'$. Peptide: Met-Glu-Phe.
$vivaq03a$,
  $vivaq03b$
Because the given DNA is the template strand written 3'→5', complementary transcription gives:

$$
5'-AUG\;GAA\;UUC\;UAA-3'.
$$

The codons are AUG, GAA, UUC and UAA, which give Met-Glu-Phe followed by stop.

A common error is to treat the template strand as though it were the coding strand and simply replace T with U. A tutor can prevent this by first asking, 'Which strand is given, and what direction is it written?' before any base conversion.
$vivaq03b$,
  $vivaq03c$
5 marks: correct mRNA (1), correct orientation/codon grouping (1), correct peptide (1), identifies a realistic misconception (1), gives a preventive teaching move rather than only a correction (1).
$vivaq03c$,
  $vivaq03d$
Replacing T with U directly on the template; translating UAA as an amino acid; omitting orientation.
$vivaq03d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-viva-q03';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $vivaq04a$
The pattern is consistent with a repressed regulatory state, but it does not establish that methylation initiated the repression. Direct perturbation of methylation or the regulatory sequence, with expression measured afterward, would strengthen causal inference.
$vivaq04a$,
  $vivaq04b$
A good response would acknowledge that promoter methylation can participate in gene regulation, so the student's intuition is not meaningless. However, the observed association does not reveal causal direction. Methylation might contribute to reduced accessibility or factor binding, but transcriptional shutdown could also precede methylation, or both could be driven by another chromatin process.

A stronger test would perturb methylation at the relevant locus—or alter the underlying regulatory sequence—and then measure accessibility, factor occupancy and transcription. Reciprocal perturbation or rescue would be even more persuasive.

The teaching goal is to retain mechanism while removing deterministic language.
$vivaq04b$,
  $vivaq04c$
5 marks: validates useful intuition without endorsing overclaim (1), explains association ≠ causation (1), gives at least one alternative causal ordering (1), proposes an appropriate perturbational test (1), communicates uncertainty clearly for a learner (1).
$vivaq04c$,
  $vivaq04d$
Saying methylation never regulates genes; claiming correlation proves direction; proposing only another observational measurement.
$vivaq04d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-viva-q04';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $vivaq05a$
Three technical measurements of one biological sample are still one biological replicate. A valid group comparison requires independent biological units in each treatment group, with technical repeats used only to assess measurement precision.
$vivaq05a$,
  $vivaq05b$
Technical replicates repeat the assay on the same biological material. They can reveal measurement variability or occasional assay failure, but they do not create new independent biological information.

Biological replicates are independent biological units—for example separate cultures, individuals or independently treated samples, depending on the study design. If the goal is to compare treatment groups biologically, the design should include multiple independent biological units per condition, ideally handled consistently and with treatment allocation and batch considerations documented. Technical repeats may still be used, but they should not be counted as independent sample size.

A good tutor should explicitly name the risk of pseudoreplication.
$vivaq05b$,
  $vivaq05c$
5 marks: defines technical replication (1), defines biological replication (1), explains why n is not 3 biologically (1), redesigns with independent biological units (1), names pseudoreplication or equivalent statistical consequence (1).
$vivaq05c$,
  $vivaq05d$
Treating repeated wells as independent samples; saying technical replication is useless; failing to connect design to biological inference.
$vivaq05d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-viva-q05';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $vivaq06a$
Homology means shared ancestry and is not expressed as a percentage. Sequence identity/similarity can be quantified. Orthologs arise through speciation and paralogs through duplication, and neither sequence similarity nor orthology alone guarantees identical function.
$vivaq06a$,
  $vivaq06b$
The phrase '82% homologous' is imprecise. If two sequences share common ancestry, they are homologous; what can be reported numerically is percentage identity or similarity.

Orthologs are homologous genes separated by speciation, whereas paralogs arise through gene duplication. Sequence similarity alone does not establish which relationship applies; evolutionary context is required. Orthologs often retain related functions, but divergence can occur, so orthology is useful evidence rather than proof of identical function. Conservation likewise suggests constraint but does not specify mechanism or guarantee functional equivalence.
$vivaq06b$,
  $vivaq06c$
5 marks: rejects percentage homology correctly (1), explains identity/similarity (1), orthology (1), paralogy (1), explains why evolutionary relationship/conservation does not guarantee same function (1).
$vivaq06c$,
  $vivaq06d$
Replacing '82% homologous' with '82% orthologous'; assuming high identity proves orthology; saying orthologs must have identical function.
$vivaq06d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-viva-q06';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $vivaq07a$
A strong scaffold moves from reading frame → ORF → evidence for a biologically used CDS → gene context → evidence for stable protein, using questions that separate sequence possibility from biological validation.
$vivaq07a$,
  $vivaq07b$
One possible Socratic sequence is:

1. 'If we see ATG followed later by an in-frame stop, what can we say from the sequence alone?'  
   Expected target: there may be an ORF in that reading frame.

2. 'What additional evidence would tell us that this ORF is actually transcribed as part of a gene?'  
   Target: transcript evidence, promoter/gene structure, splice evidence.

3. 'What evidence would tell us the ORF is used as a CDS?'  
   Target: coding annotation, conservation, translation/ribosome evidence, protein evidence.

4. 'Could a transcript with an ORF fail to produce a stable protein? Why?'  
   Target: translation efficiency, RNA surveillance, misfolding, degradation.

5. 'So how is a gene broader than one ORF?'  
   Target: genomic locus, regulatory context and potentially multiple transcripts.

The tutoring aim is to make the learner discover that sequence-defined coding potential and biological validation are different evidence levels.
$vivaq07b$,
  $vivaq07c$
5 marks: distinguishes reading frame/ORF (1), distinguishes CDS/gene (1), distinguishes CDS from stable functional protein (1), provides at least three logically ordered diagnostic/Socratic questions (1), shows adaptive scaffold rather than a monologue (1).
$vivaq07c$,
  $vivaq07d$
Giving only definitions without learner questioning; equating ORF with CDS; implying every transcript yields stable protein.
$vivaq07d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-viva-q07';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $vivaq08a$
A trustworthy bioinformatics-ready dataset preserves the chain from biological mechanism and experimental unit through sampling, assay, digital measurement, metadata and QC, while keeping raw observations distinct from downstream interpretation.
$vivaq08a$,
  $vivaq08b$
A strong synthesis begins with a biological question grounded in molecules, cells and gene regulation or variation. That question defines the biological units, treatment/control structure and what molecular layer should be measured. Samples are collected and nucleic acids or proteins are prepared through experimental procedures that can introduce variation and bias. Assays such as PCR, qPCR or sequencing convert molecules into measurable signals and then digital observations. Controls, biological replication, technical checks and quality metrics are required to judge whether those observations are trustworthy. Metadata must preserve sample identity, treatment, replicate, batch, processing and other relevant context. Only after that foundation exists should later computational or statistical analysis interpret the observations.

A suitable final principle is: **bioinformatics is only as meaningful as the biology, experimental design and provenance of the data it analyses.**
$vivaq08b$,
  $vivaq08c$
5 marks: connects molecular mechanism/question to measurement choice (1), experimental design/replication (1), assay/digital observation (1), metadata/QC and raw-versus-interpreted distinction (1), delivers a coherent memorable teaching synthesis (1).
$vivaq08c$,
  $vivaq08d$
Turning the answer into a software-pipeline description; omitting experimental units or metadata; treating computational analysis as independent of biological context.
$vivaq08d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-viva-q08';

with mapping(question_slug,section_label,marks_override,sort_order) as (
  values
('bioinf-ug-101-assessment-viva-q01','Viva Station 1 · Explain Clearly',5,10),
('bioinf-ug-101-assessment-viva-q02','Viva Station 2 · Diagnose Misconceptions',5,20),
('bioinf-ug-101-assessment-viva-q03','Viva Station 3 · Live Sequence Reasoning',5,30),
('bioinf-ug-101-assessment-viva-q04','Viva Station 4 · Teach Evidence and Causality',5,40),
('bioinf-ug-101-assessment-viva-q05','Viva Station 5 · Experimental Design',5,50),
('bioinf-ug-101-assessment-viva-q06','Viva Station 6 · Evolutionary Language',5,60),
('bioinf-ug-101-assessment-viva-q07','Viva Station 7 · Adapt Teaching',5,70),
('bioinf-ug-101-assessment-viva-q08','Viva Station 8 · Whole-Course Synthesis',5,80)
)
insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select
  a.id,
  q.id,
  m.section_label,
  true,
  m.marks_override,
  m.sort_order
from mapping m
join public.academic_questions q on q.slug=m.question_slug
join public.academic_course_assessments a
  on a.title='Tutor Mastery Oral Viva'
 and a.assessment_type='oral_viva'
join public.academic_courses c
  on c.id=a.course_id
 and c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
 and c.code='BIOINF-UG-101';


do $verify$
declare
  v_assessment_id uuid;
  v_questions integer;
  v_hints integer;
  v_solutions integer;
  v_mappings integer;
  v_marks numeric;
  v_minutes integer;
  v_non_draft integer;
  v_missing_solution integer;
begin
  select a.id into v_assessment_id
  from public.academic_course_assessments a
  join public.academic_courses c on c.id=a.course_id
  where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and c.code='BIOINF-UG-101'
    and a.title='Tutor Mastery Oral Viva'
    and a.assessment_type='oral_viva';

  select count(*), coalesce(sum(marks),0), coalesce(sum(estimated_minutes),0)
  into v_questions,v_marks,v_minutes
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-viva-q%';

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'bioinf-ug-101-assessment-viva-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'bioinf-ug-101-assessment-viva-q%';

  select count(*) into v_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_non_draft
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-viva-q%'
    and lifecycle_status<>'draft';

  select count(*) into v_missing_solution
  from public.academic_questions q
  where q.slug like 'bioinf-ug-101-assessment-viva-q%'
    and not exists (
      select 1 from public.academic_question_solutions s
      where s.question_id=q.id
    );

  if v_questions<>8
     or v_marks<>40
     or v_minutes<>45
     or v_hints<>16
     or v_solutions<>8
     or v_mappings<>8
     or v_non_draft<>0
     or v_missing_solution<>0
  then
    raise exception
      'BIOINF Assessment 08 verification failed: questions=%, marks=%, minutes=%, hints=%, solutions=%, mappings=%, non_draft=%, missing_solution=%',
      v_questions,v_marks,v_minutes,v_hints,v_solutions,v_mappings,v_non_draft,v_missing_solution;
  end if;

  select coalesce(sum(marks_override),0)
  into v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_marks<>40 then
    raise exception 'BIOINF Assessment 08 mapped marks must equal 40; got %',v_marks;
  end if;
end;
$verify$;

commit;
