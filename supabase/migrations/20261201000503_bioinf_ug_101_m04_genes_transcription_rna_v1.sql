-- BIOINF-UG-101 M04 scholarly teaching pack
-- BIOINF-UG-101 M04 · Genes, Transcription & RNA Biology
-- lessons=6 sections=122 TI=48 visuals=32
begin;

do $preflight$
declare v_lessons integer; v_sections integer; v_ti integer;
begin
 if not exists(select 1 from public.academic_courses where id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and code='BIOINF-UG-101' and lifecycle_status='draft') then raise exception 'course draft shell not found'; end if;
 if not exists(select 1 from public.academic_course_modules where course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and module_key='M04' and title='Genes, Transcription & RNA Biology' and lifecycle_status='draft') then raise exception 'module title/key/lifecycle mismatch'; end if;
 select count(*) into v_lessons from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and l.lifecycle_status='draft';
 if v_lessons<>6 then raise exception 'lesson count mismatch: expected 6, found %',v_lessons; end if;
 if not exists(select 1 from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and l.lesson_number=16 and l.title='What Is a Gene? Gene Structure & Genomic Context' and l.lifecycle_status='draft') then raise exception 'lesson 16 title/lifecycle mismatch'; end if;
 if not exists(select 1 from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and l.lesson_number=17 and l.title='Promoters, Regulatory Regions & Transcription Initiation' and l.lifecycle_status='draft') then raise exception 'lesson 17 title/lifecycle mismatch'; end if;
 if not exists(select 1 from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and l.lesson_number=18 and l.title='Transcription in Prokaryotes' and l.lifecycle_status='draft') then raise exception 'lesson 18 title/lifecycle mismatch'; end if;
 if not exists(select 1 from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and l.lesson_number=19 and l.title='Transcription in Eukaryotes' and l.lifecycle_status='draft') then raise exception 'lesson 19 title/lifecycle mismatch'; end if;
 if not exists(select 1 from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and l.lesson_number=20 and l.title='RNA Processing, Capping, Polyadenylation & Splicing' and l.lifecycle_status='draft') then raise exception 'lesson 20 title/lifecycle mismatch'; end if;
 if not exists(select 1 from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and l.lesson_number=21 and l.title='Alternative Splicing, Isoforms & Non-Coding RNA' and l.lifecycle_status='draft') then raise exception 'lesson 21 title/lifecycle mismatch'; end if;
 select count(*) into v_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04';
 select count(*) into v_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04';
 if v_sections<>0 or v_ti<>0 then raise exception 'module not empty: sections %, TI %',v_sections,v_ti; end if;
end;
$preflight$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'orientation','orientation','From a genome sequence to a gene model',
$mat_m04_l16_s1$A genome is a long DNA sequence, but a **gene** is not simply any interval that happens to contain bases. A useful modern gene model combines a genomic locus, one or more transcribed products, regulatory context and evidence that those products are biologically produced.

Bioinformatics therefore needs a more precise vocabulary than the slogan “a gene is a piece of DNA that makes a protein.” Many genes do not encode proteins, many protein-coding genes produce multiple transcripts, and regulatory regions may lie outside the transcribed interval.

The central task of this lesson is to move accurately among genomic coordinates, gene models, transcripts, exons, introns, UTRs and coding sequence without treating these as synonyms.

![From a genome sequence to a gene model](/academic/bioinf-ug-101/m04/gene-model-overview.svg)$mat_m04_l16_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'prerequisite','prerequisite_check','Prerequisite diagnostic: strand, locus and information flow',
$mat_m04_l16_s2$Before analysing gene structure, a learner should be able to distinguish the two DNA strands, read coordinates in a consistent orientation and explain the relationship DNA → RNA → protein without assuming that every RNA is translated.

A useful diagnostic is to show a short genomic interval with a plus-strand and minus-strand feature and ask: “Which way would transcription proceed, and which strand would match the RNA sequence apart from T/U?”

If the answer depends only on left-to-right page position, strand reasoning needs repair before proceeding.$mat_m04_l16_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'gene-definition','theory','A gene is a biological locus with transcribed products',
$mat_m04_l16_s3$In contemporary molecular biology, a gene is best treated as a genomic locus whose sequence contributes to one or more functional RNA products, with protein production being one possible downstream outcome.

This definition deliberately separates three ideas:

- the **gene locus** in the genome;
- the **transcript(s)** produced from that locus;
- the **protein(s)** that may be translated from some transcripts.

The distinction matters because one gene can generate multiple transcripts, some transcripts may be non-coding, and one protein can sometimes be produced from more than one transcript isoform.$mat_m04_l16_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'locus-vs-transcript','theory','Gene locus, transcript and product are different entities',
$mat_m04_l16_s4$A genomic locus is a coordinate-defined region on DNA. A transcript is an RNA molecule produced from a template within that locus. A protein is a translated product of a coding transcript.

These objects have different coordinate systems and different biological meanings. A genomic exon has DNA coordinates; the same exon contributes a segment to a transcript; only part of that transcript may belong to the coding sequence.

A robust annotation workflow therefore asks “which object are these coordinates describing?” before interpreting any feature.$mat_m04_l16_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'strand-orientation','theory','Genes are strand-aware features',
$mat_m04_l16_s5$Genes can be encoded on either DNA strand. For a plus-strand gene, transcript coordinates usually progress with increasing reference coordinates. For a minus-strand gene, biological transcription proceeds in the opposite genomic direction.

The reference genome still stores both genes in one coordinate system, so a minus-strand gene is not “backwards” biologically; rather, its transcriptional orientation is opposite to the reference coordinate direction.

This distinction becomes crucial when extracting promoter sequence, identifying splice junctions, constructing transcript sequences or interpreting variants near exon boundaries.

![Genes are strand-aware features](/academic/bioinf-ug-101/m04/strand-aware-gene.svg)$mat_m04_l16_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'gene-components','theory','Core components of a eukaryotic protein-coding gene',
$mat_m04_l16_s6$A simplified eukaryotic protein-coding gene may contain promoter-associated sequence, a transcription start site, 5′ untranslated region, coding exons, introns, a termination region and 3′ untranslated region.

These components belong to different functional categories:

- promoter and regulatory DNA influence transcription;
- exons and introns describe transcript structure;
- UTR and CDS describe regions within a mature transcript;
- start and stop codons delimit translation, not transcription.

Confusing these categories is one of the most common annotation errors.

![Core components of a eukaryotic protein-coding gene](/academic/bioinf-ug-101/m04/eukaryotic-gene-anatomy.svg)$mat_m04_l16_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'exons-introns','theory','Exons and introns are defined relative to RNA processing',
$mat_m04_l16_s7$In a spliced eukaryotic transcript, **exons** are the segments retained in the mature RNA and **introns** are intervening segments removed from the precursor RNA.

Exon does not mean “protein-coding.” A 5′ UTR can be exonic, a 3′ UTR can be exonic, and some exons can be entirely non-coding.

Likewise, an intron is not simply “junk DNA.” Introns can contain regulatory information, influence transcription and splicing, and contribute to transcript architecture even though they are removed from the mature RNA molecule.$mat_m04_l16_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'utr-cds','theory','UTRs and coding sequence occupy transcript space',
$mat_m04_l16_s8$The **coding sequence (CDS)** is the portion of a mature transcript translated into protein, usually beginning at a start codon and ending at a stop codon.

The **5′ UTR** lies upstream of the CDS within the transcript; the **3′ UTR** lies downstream. UTRs are transcribed and retained in mature mRNA but are not translated into the main protein product.

Therefore “exon,” “UTR” and “CDS” are overlapping descriptors rather than mutually exclusive feature classes.$mat_m04_l16_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'isoforms','theory','One gene can have multiple transcript models',
$mat_m04_l16_s9$A gene may produce several transcript isoforms through alternative promoter use, alternative splicing, alternative cleavage/polyadenylation or other processing choices.

The gene coordinate span can therefore be larger than any one transcript, and transcript-specific exon structures can differ substantially.

Bioinformatics pipelines must preserve transcript identity when consequences depend on isoform structure. A variant can be coding in one transcript, intronic in another and outside another transcript altogether.

![One gene can have multiple transcript models](/academic/bioinf-ug-101/m04/gene-to-isoforms.svg)$mat_m04_l16_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'overlap','theory','Genes can overlap, nest and share genomic space',
$mat_m04_l16_s10$Genome organisation is not always one non-overlapping gene after another. Genes may overlap on the same strand, overlap on opposite strands, or be nested within introns of other genes.

This means a genomic coordinate can participate in more than one annotated feature.

Consequently, assigning a variant or sequencing read to “the gene at this position” may be ambiguous unless strand, transcript and annotation context are specified.$mat_m04_l16_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'noncoding-genes','theory','Not all genes are protein-coding',
$mat_m04_l16_s11$Many genes produce functional RNAs rather than proteins. Examples include ribosomal RNAs, transfer RNAs, small nuclear RNAs and numerous long non-coding RNAs.

A gene model should therefore not require an open reading frame or CDS to count as a gene.

This is an important conceptual boundary for bioinformatics: gene annotation is broader than protein annotation.$mat_m04_l16_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'prok-euk','theory','Prokaryotic and eukaryotic gene architecture differ',
$mat_m04_l16_s12$Bacterial genes are often compact, with short intergenic regions and frequent organisation into operons. Eukaryotic genes often span much larger genomic intervals because introns and extended regulatory regions can separate functional elements.

These are tendencies, not absolute rules.

The comparison matters computationally because gene prediction, promoter interpretation, transcript reconstruction and read assignment operate under different biological expectations in different organisms.$mat_m04_l16_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'coordinates','application','Coordinate systems and off-by-one errors',
$mat_m04_l16_s13$Genome browsers, annotation formats and programming libraries do not always use the same coordinate conventions. Some use 1-based closed intervals; others use 0-based half-open intervals.

A biological statement such as “the exon begins at base 100” is therefore incomplete unless the coordinate convention is known.

For reliable analysis, coordinate convention should be treated as metadata, not as an implementation detail.

![Coordinate systems](/academic/bioinf-ug-101/m04/coordinate-systems.svg)$mat_m04_l16_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'annotation-evidence','theory','Gene annotation is an evidence-based model',
$mat_m04_l16_s14$A gene annotation can be supported by RNA sequencing, full-length transcript sequencing, cDNA/EST evidence, protein homology, conservation, promoter evidence and curated biological knowledge.

Annotation is therefore an inference about biological structure, not a direct copy of an instrument reading.

Different annotation releases can legitimately disagree because evidence, algorithms and curation change over time.

![Gene annotation is an evidence-based model](/academic/bioinf-ug-101/m04/annotation-evidence.svg)$mat_m04_l16_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'worked-plus','worked_example','Worked example: reconstructing a plus-strand transcript',
$mat_m04_l16_s15$Suppose a plus-strand gene has exons at genomic intervals 100–199, 300–399 and 500–649. Ignoring coordinate-system convention for the moment, the mature transcript is formed by concatenating the three exon sequences in ascending genomic order.

If the CDS begins 30 bases into exon 1 and ends 90 bases into exon 3, parts of exon 1 and exon 3 are UTR while the retained exons still belong to the same transcript.

The example shows why “exon = coding region” is wrong.$mat_m04_l16_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'worked-minus','worked_example','Worked example: reasoning about a minus-strand gene',
$mat_m04_l16_s16$Suppose a gene occupies reference coordinates 1000–1500 on the minus strand. Transcription proceeds biologically from the high-coordinate side toward the low-coordinate side.

To construct the RNA sequence from the reference genome, one must extract the relevant genomic segments and reverse-complement them into transcript orientation.

A promoter located “upstream” biologically may therefore lie at numerically higher reference coordinates.$mat_m04_l16_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'browser-application','application','Interpreting a genome-browser gene track',
$mat_m04_l16_s17$When reading a genome browser, do not interpret boxes and connecting lines only visually. Identify the strand, transcript identifier, exon boundaries, CDS blocks, UTR segments and whether multiple transcript models are displayed.

Then ask which evidence track supports the model: RNA-seq coverage, splice junctions, curated transcripts, conservation or other evidence.

A browser track is a representation of an annotation model, not the gene molecule itself.$mat_m04_l16_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'practice','practice','Gene-model problem class',
$mat_m04_l16_s18$For each of three annotated loci:

1. identify gene strand;
2. distinguish gene span from transcript span;
3. label exons and introns;
4. identify which exonic bases are UTR versus CDS;
5. determine whether multiple transcripts exist;
6. explain how one variant could receive different consequences across transcripts.

The goal is precise object identification rather than memorisation of labels.$mat_m04_l16_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'misconception','misconception','Common gene-structure misconceptions',
$mat_m04_l16_s19$Frequent errors include saying one gene always makes one protein, treating every exon as coding, treating introns as biologically meaningless, assuming upstream always means lower genomic coordinates, and using gene, transcript and CDS interchangeably.

Another common error is treating an annotation database entry as direct proof that every listed transcript is expressed in every cell type.

A strong learner separates genomic structure, molecular production and annotation evidence.$mat_m04_l16_s19$,
190,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'mastery','mastery_check','Mastery check: gene structure and annotation',
$mat_m04_l16_s20$Mastery requires being able to move unambiguously among gene locus, transcript, exon, intron, UTR and CDS; reason correctly on both strands; interpret multi-isoform gene models; and explain why genome annotation is evidence-based.

The learner should also be able to inspect an unfamiliar gene track and state exactly which biological object each coordinate refers to.$mat_m04_l16_s20$,
200,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'summary','summary','Lesson synthesis',
$mat_m04_l16_s21$A gene is a strand-aware genomic locus that can generate one or more RNA products. Gene span, transcript span, exon structure, UTRs and CDS are related but distinct concepts.

For bioinformatics, the essential discipline is to keep genomic coordinates, transcript coordinates and protein-coding interpretation separate until the biological question explicitly links them.$mat_m04_l16_s21$,
210,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'orientation','orientation','Transcription begins with regulated molecular recruitment',
$mat_m04_l17_s1$Transcription initiation is not simply RNA polymerase “finding a gene.” It is a regulated assembly process in which DNA sequence, DNA-binding proteins, chromatin context and polymerase-associated factors influence whether and where RNA synthesis begins.

Promoters provide local sequence context around transcription initiation, while other regulatory elements can act nearby or at substantial genomic distances.

The central goal is to understand regulatory DNA as a molecular recruitment and control system rather than as a collection of deterministic on/off switches.

![Transcription begins with regulated molecular recruitment](/academic/bioinf-ug-101/m04/transcription-initiation-overview.svg)$mat_m04_l17_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'prerequisite','prerequisite_check','Prerequisite diagnostic: gene orientation and transcript start',
$mat_m04_l17_s2$A learner should be able to identify gene strand, transcription direction and the difference between a transcription start site and a translation start codon.

Ask: “If a gene is on the minus strand, where would you search for promoter-associated sequence relative to the transcript start?”

Confusing the transcription start site with the ATG start codon must be corrected before promoter biology is introduced.$mat_m04_l17_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'promoter-definition','theory','Promoters are local DNA regions associated with transcription initiation',
$mat_m04_l17_s3$A promoter is a DNA region that contributes to the recruitment and positioning of transcription machinery near a transcription start site.

Promoters are not universally defined by one short motif. Their architecture differs among organisms, genes and promoter classes.

In bioinformatics, promoter coordinates are therefore often operational definitions tied to annotation rules or experimental assays rather than perfectly bounded biological objects.$mat_m04_l17_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'core-proximal','theory','Core and proximal promoter concepts',
$mat_m04_l17_s4$In eukaryotic systems, the **core promoter** refers to sequence close to the transcription start site that can contribute directly to assembly of the basal transcription machinery. Promoter-proximal elements lie nearby and recruit sequence-specific regulators.

Not every promoter contains the same canonical motifs, and not every motif has the same functional meaning in every context.

Sequence motif presence should therefore be treated as evidence of potential regulatory function, not as proof of transcriptional activity.$mat_m04_l17_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'motifs','theory','Promoter motifs are probabilistic signals',
$mat_m04_l17_s5$Motifs such as TATA-like sequences or initiator elements can occur in functional promoters, but similar short sequences also occur elsewhere by chance.

Motif discovery therefore depends on enrichment, positional pattern, evolutionary conservation, chromatin accessibility, binding evidence and functional experiments.

This is a general bioinformatics lesson: short sequence matches gain biological meaning from context and evidence.

![Promoter motifs are probabilistic signals](/academic/bioinf-ug-101/m04/promoter-motif-context.svg)$mat_m04_l17_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'tfs','theory','Sequence-specific transcription factors',
$mat_m04_l17_s6$Transcription factors recognise DNA directly or indirectly through sequence- and structure-dependent interactions. Binding can recruit co-activators, co-repressors, chromatin modifiers or components of the transcription machinery.

Binding affinity is not identical to regulatory effect. A factor may bind without producing a large change in expression, and the same factor can have different effects in different cellular contexts.

Regulatory logic therefore emerges from combinations of factors, cofactors and chromatin state.$mat_m04_l17_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'enhancers-silencers','theory','Distal regulatory elements influence promoter activity',
$mat_m04_l17_s7$Enhancers and silencers are regulatory DNA regions that can influence transcription from promoters, often over substantial genomic distances.

Their action depends on three-dimensional genome organisation, factor occupancy and cellular context.

A distal element should not be assigned to the nearest gene automatically; genomic proximity is useful evidence but not a complete regulatory map.

![Distal regulatory elements influence promoter activity](/academic/bioinf-ug-101/m04/enhancer-promoter-loop.svg)$mat_m04_l17_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'chromatin-context','theory','DNA accessibility conditions regulatory binding',
$mat_m04_l17_s8$In eukaryotic cells, regulatory sequence is embedded in chromatin. Nucleosome positioning and chromatin accessibility influence whether transcription factors and machinery can reach DNA.

Open chromatin is associated with accessible regulatory regions, but accessibility alone does not prove that a sequence is an active promoter or enhancer.

Assays measure related but distinct molecular properties, so regulatory annotation should combine multiple evidence layers where possible.$mat_m04_l17_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'initiation-complex','theory','From regulatory binding to initiation complex',
$mat_m04_l17_s9$Transcription initiation requires assembly of molecular complexes that position RNA polymerase at the correct start region and support local DNA opening.

The exact components differ between bacteria and eukaryotes, but the general logic is shared: regulatory information must be converted into polymerase recruitment and productive RNA synthesis.

This mechanistic framing prepares for the next two lessons, which treat prokaryotic and eukaryotic machinery separately.

![Initiation complex assembly](/academic/bioinf-ug-101/m04/initiation-complex-assembly.svg)$mat_m04_l17_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'tss','theory','Transcription start sites can be sharp or distributed',
$mat_m04_l17_s10$Some promoters initiate transcription at a dominant nucleotide, whereas others use a broader cluster of start sites.

This means a gene may not have one immutable transcription start coordinate.

CAGE and related assays can map transcription initiation at high resolution, revealing promoter usage that may differ among tissues, developmental states or conditions.$mat_m04_l17_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'bidirectional','theory','Promoter regions can produce complex transcription patterns',
$mat_m04_l17_s11$Eukaryotic promoter regions can show divergent or bidirectional transcription, including unstable or low-abundance RNAs.

The presence of transcription near a promoter does not automatically imply a stable protein-coding product.

This illustrates why transcript detection, transcript stability and functional gene annotation are distinct questions.$mat_m04_l17_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'regulatory-variants','application','Regulatory variants can alter transcription without changing protein sequence',
$mat_m04_l17_s12$A nucleotide change in a promoter or enhancer can alter transcription-factor binding, chromatin state or promoter usage while leaving coding sequence unchanged.

Functional consequences can therefore arise outside exons.

Variant interpretation should consider whether a regulatory element is active in a relevant cell type and whether the variant is supported by molecular evidence such as allele-specific binding or expression.$mat_m04_l17_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'assays','theory','Experimental evidence for regulatory regions',
$mat_m04_l17_s13$Regulatory biology can be studied using assays for chromatin accessibility, transcription-factor binding, histone modifications, nascent transcription, reporter activity and perturbation.

Each assay observes a different layer. For example, ChIP-type assays measure protein-associated chromatin enrichment, while accessibility assays measure regions more permissive to factor access.

No single assay is a universal definition of an enhancer or promoter.

![Experimental evidence for regulatory regions](/academic/bioinf-ug-101/m04/regulatory-assay-layers.svg)$mat_m04_l17_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'worked-promoter','worked_example','Worked example: promoter motif versus promoter evidence',
$mat_m04_l17_s14$Imagine a 10-bp motif match 2 kb upstream of a gene. Sequence similarity alone is weak evidence because short motifs can occur by chance.

Now add: strong open-chromatin signal, transcription initiation signal, binding of a relevant transcription factor and loss of gene expression after targeted deletion.

The combined evidence supports regulatory function much more strongly than the motif match alone.$mat_m04_l17_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'worked-strand','worked_example','Worked example: upstream on the minus strand',
$mat_m04_l17_s15$For a minus-strand gene whose transcription start site is near reference coordinate 5000, promoter-associated sequence upstream in biological orientation may lie at coordinates greater than 5000.

This seems counterintuitive only if “upstream” is confused with “smaller coordinate.”

Regulatory direction should always be interpreted relative to transcriptional orientation.$mat_m04_l17_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'bioinformatics','application','Promoter prediction and regulatory annotation in bioinformatics',
$mat_m04_l17_s16$Computational promoter prediction can combine sequence composition, motif patterns, transcription start evidence, conservation, chromatin accessibility and epigenomic annotations.

Predictions should be labelled according to evidence strength.

A model that outputs “promoter probability 0.82” has not directly observed a promoter; it has integrated features associated with known promoters.$mat_m04_l17_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'practice','practice','Regulatory reasoning problem class',
$mat_m04_l17_s17$Given a candidate regulatory interval, classify each evidence item as sequence evidence, binding evidence, accessibility evidence, transcription evidence or perturbation evidence.

Then decide whether the data support “possible regulatory region,” “active promoter,” “enhancer candidate” or a stronger causal statement.

Require the learner to state what additional experiment would most improve confidence.$mat_m04_l17_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'misconception','misconception','Common promoter and regulatory misconceptions',
$mat_m04_l17_s18$Common errors include treating every promoter as a TATA box, assuming the nearest enhancer regulates the nearest gene, equating transcription-factor binding with functional activation, and treating accessible chromatin as definitive proof of enhancer activity.

Another error is confusing the transcription start site with the translation start codon.

Regulatory interpretation is strongest when sequence, molecular occupancy and functional perturbation agree.$mat_m04_l17_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'mastery','mastery_check','Mastery check: regulatory DNA and initiation',
$mat_m04_l17_s19$Mastery requires explaining promoter architecture without relying on a single universal motif, distinguishing local and distal regulatory elements, reasoning about strand-aware upstream sequence, and connecting regulatory evidence to polymerase recruitment.

The learner should also be able to explain why motif matches and binding assays alone do not establish causal regulation.$mat_m04_l17_s19$,
190,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'summary','summary','Lesson synthesis',
$mat_m04_l17_s20$Transcription initiation is the molecular conversion of regulatory information into productive RNA synthesis. Promoters, transcription factors, chromatin and distal regulatory elements contribute different layers of control.

For bioinformatics, the key principle is that regulatory annotations are evidence-weighted models rather than deterministic labels encoded directly in sequence.$mat_m04_l17_s20$,
200,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'orientation','orientation','Bacterial transcription is compact, dynamic and coupled to cellular state',
$mat_m04_l18_s1$Bacterial transcription occurs in a genome that is typically compact and lacks a nucleus. RNA polymerase can therefore respond rapidly to regulatory signals, and transcription can be physically coupled to translation.

A single primary transcript may contain multiple coding regions when genes are organised in an operon.

This lesson focuses on the molecular machinery of bacterial transcription and on how operon organisation changes the relationship between gene, transcript and protein.

![Bacterial transcription is compact, dynamic and coupled to cellular state](/academic/bioinf-ug-101/m04/bacterial-transcription-overview.svg)$mat_m04_l18_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'prerequisite','prerequisite_check','Prerequisite diagnostic: promoter, template strand and RNA synthesis',
$mat_m04_l18_s2$The learner should be able to identify the template strand and explain that RNA is synthesised 5′→3′ using a DNA template read 3′→5′.

Ask the learner to distinguish a bacterial promoter from the coding region it controls.

If the promoter is described as part of the protein-coding sequence by default, return to gene architecture before proceeding.$mat_m04_l18_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'rnap','theory','Bacterial RNA polymerase core enzyme',
$mat_m04_l18_s3$The bacterial RNA polymerase core enzyme carries out RNA chain synthesis but requires promoter-recognition factors for efficient initiation at specific sites.

The catalytic problem is similar to DNA polymerisation in directionality: nucleotides are added to the 3′ end of a growing RNA chain.

Unlike DNA replication, transcription copies selected regions rather than duplicating the entire chromosome.$mat_m04_l18_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'sigma','theory','Sigma factors confer promoter-recognition specificity',
$mat_m04_l18_s4$Sigma factors associate with RNA polymerase and help recognise promoter features. Different sigma factors can redirect transcription toward different gene sets in response to environmental or developmental conditions.

This provides a system-level regulatory strategy: changing promoter-recognition machinery can reorganise transcription across many loci.

A sigma factor is therefore not simply a generic subunit permanently fixed to every transcription complex.

![Sigma factors confer promoter-recognition specificity](/academic/bioinf-ug-101/m04/sigma-promoter-recognition.svg)$mat_m04_l18_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'promoter-elements','theory','Bacterial promoter elements and spacing',
$mat_m04_l18_s5$Many bacterial promoters contain recognisable sequence features upstream of the transcription start site, often described by positions relative to initiation.

Their function depends not only on motif identity but also on spacing, orientation and interaction with sigma-containing RNA polymerase.

Consensus sequences summarise frequently observed bases; they are not exact sequences required at every promoter.$mat_m04_l18_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'open-complex','theory','Closed complex to open complex',
$mat_m04_l18_s6$Promoter-bound RNA polymerase initially contacts double-stranded DNA. Local unwinding then creates an open complex in which the template strand becomes accessible for RNA synthesis.

This transition is mechanistically distinct from genome-wide DNA unwinding during replication.

The same DNA molecule can therefore support highly local transcription bubbles while the chromosome as a whole remains double-stranded.$mat_m04_l18_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'initiation','theory','Initial RNA synthesis and promoter escape',
$mat_m04_l18_s7$During early transcription, RNA polymerase can produce short abortive transcripts before successfully escaping the promoter.

Productive promoter escape marks a transition from initiation to elongation.

This is useful conceptually because promoter occupancy does not guarantee a full-length transcript; initiation contains multiple kinetic checkpoints.$mat_m04_l18_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'elongation','theory','Elongation produces a moving transcription bubble',
$mat_m04_l18_s8$During elongation, RNA polymerase maintains a local transcription bubble, reads the DNA template and extends RNA 5′→3′.

DNA behind the enzyme re-anneals as the nascent RNA exits the complex.

Elongation speed and pausing can be influenced by sequence, RNA structure and regulatory proteins.

![Elongation produces a moving transcription bubble](/academic/bioinf-ug-101/m04/transcription-bubble.svg)$mat_m04_l18_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'termination','theory','Bacterial transcription termination',
$mat_m04_l18_s9$Bacterial transcription can terminate through different mechanisms, including intrinsic sequence-dependent termination and factor-assisted processes.

Termination defines the end of an RNA synthesis event, not necessarily the end of one protein-coding gene in an operon.

One transcript can therefore contain several coding regions before termination occurs.$mat_m04_l18_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'operons','theory','Operons organise multiple genes into shared transcriptional units',
$mat_m04_l18_s10$An operon is a set of genes transcribed together from shared regulatory control into a polycistronic RNA.

The genes can encode proteins participating in a common pathway, although operon organisation is not limited to one biological theme.

This architecture means that a single promoter can influence expression of multiple coding regions.

![Operons organise multiple genes into shared transcriptional units](/academic/bioinf-ug-101/m04/operon-architecture.svg)$mat_m04_l18_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'polycistronic','theory','Polycistronic RNA changes the gene–transcript relationship',
$mat_m04_l18_s11$In a polycistronic bacterial transcript, one RNA molecule contains multiple coding regions.

Thus “one transcript = one protein” is especially inappropriate in bacteria.

Bioinformatics annotation often represents individual coding sequences as separate genes while also representing operon or transcription-unit structure at another level.$mat_m04_l18_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'coupling','theory','Transcription and translation can be physically coupled',
$mat_m04_l18_s12$Because bacteria lack a nuclear membrane separating transcription from cytoplasmic translation, ribosomes can begin translating an RNA while RNA polymerase is still synthesising it.

This coupling enables rapid regulatory responses and creates physical interactions among transcription, translation and RNA structure.

It also distinguishes bacterial gene-expression architecture from the spatially separated eukaryotic pathway.

![Transcription and translation can be physically coupled](/academic/bioinf-ug-101/m04/coupled-transcription-translation.svg)$mat_m04_l18_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'regulation','application','Promoter choice, repressors and activators',
$mat_m04_l18_s13$Bacterial transcription is frequently regulated by proteins that influence RNA polymerase access or activity at promoters.

A repressor can reduce transcription by obstructing productive initiation; an activator can increase recruitment or initiation efficiency.

Named operons are useful examples, but the transferable skill is to identify the molecular step affected by the regulator.$mat_m04_l18_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'nascent-rna','application','What bacterial RNA-seq observes',
$mat_m04_l18_s14$RNA-seq measures fragments derived from RNA populations, not polymerase molecules directly. Read coverage across an operon can reflect transcription, RNA processing, degradation and technical biases.

A contiguous coverage pattern is compatible with shared transcription but does not alone prove every regulatory mechanism.

Interpretation should distinguish transcript abundance from initiation rate.$mat_m04_l18_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'worked-direction','worked_example','Worked example: derive the RNA from a DNA template',
$mat_m04_l18_s15$If a template strand is read 3′-TACGGA-5′, the RNA produced is 5′-AUGCCU-3′.

The opposite DNA strand has the same base order as the RNA apart from T/U substitution and is therefore often called the coding or non-template strand.

This simple relationship is foundational for interpreting strand-specific sequence data.$mat_m04_l18_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'worked-operon','worked_example','Worked example: one promoter, three coding regions',
$mat_m04_l18_s16$Suppose genes A, B and C are transcribed from one promoter into one polycistronic RNA. A mutation that destroys the promoter can reduce transcription of all three genes even though their coding sequences remain intact.

By contrast, a nonsense mutation within gene B may disrupt B protein without necessarily preventing transcription of A and C.

Regulatory and coding mutations therefore have different molecular scopes.$mat_m04_l18_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'practice','practice','Bacterial transcription problem class',
$mat_m04_l18_s17$For a bacterial locus containing a promoter, three genes and a terminator:

1. identify the template strand;
2. predict the direction of RNA synthesis;
3. define the transcription unit;
4. distinguish promoter mutation from coding mutation;
5. explain which observations RNA-seq can provide;
6. state what additional evidence would support an operon model.$mat_m04_l18_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'misconception','misconception','Common bacterial-transcription misconceptions',
$mat_m04_l18_s18$Frequent errors include treating sigma as the enzyme that polymerises RNA, assuming every bacterial gene has its own separate transcript, describing consensus promoter sequences as invariant, and forgetting that transcription can be coupled to translation.

Another error is equating RNA abundance directly with transcription initiation rate.

A mechanistic explanation distinguishes initiation, elongation, termination and RNA stability.$mat_m04_l18_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'mastery','mastery_check','Mastery check: prokaryotic transcription',
$mat_m04_l18_s19$Mastery requires explaining the roles of core RNA polymerase and sigma factors, deriving RNA orientation from template DNA, describing promoter escape and elongation, explaining operons and polycistronic RNA, and connecting transcription to coupled translation.

The learner should be able to reason from a bacterial locus diagram to expected RNA products without memorising a named operon.$mat_m04_l18_s19$,
190,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'summary','summary','Lesson synthesis',
$mat_m04_l18_s20$Bacterial transcription combines promoter recognition, local DNA opening, RNA synthesis, termination and compact regulatory architecture. Operons and coupled transcription–translation create gene-expression relationships that differ fundamentally from the simplified one-gene/one-transcript model.

For bioinformatics, locus structure must be interpreted at both gene and transcription-unit levels.$mat_m04_l18_s20$,
200,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'orientation','orientation','Eukaryotic transcription operates within chromatin and nuclear organisation',
$mat_m04_l19_s1$Eukaryotic transcription uses specialised RNA polymerases, large initiation complexes, chromatin-regulated access and spatial separation from translation.

The process is therefore not simply bacterial transcription with more proteins.

A central theme is coordination: promoter recognition, pre-initiation complex assembly, polymerase activation, elongation, RNA processing and chromatin state are mechanistically connected.

![Eukaryotic transcription operates within chromatin and nuclear organisation](/academic/bioinf-ug-101/m04/eukaryotic-transcription-overview.svg)$mat_m04_l19_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'prerequisite','prerequisite_check','Prerequisite diagnostic: promoter and bacterial comparison',
$mat_m04_l19_s2$The learner should understand transcription directionality and the distinction between promoter DNA and RNA-coding sequence.

Ask for two differences between bacterial and eukaryotic transcription that are mechanistic rather than purely descriptive.

Answers should move beyond “eukaryotes are more complex” toward chromatin, polymerase specialisation, nuclear compartmentalisation and processing.$mat_m04_l19_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'polymerases','theory','Multiple nuclear RNA polymerases',
$mat_m04_l19_s3$Eukaryotic cells use several nuclear RNA polymerases with different major substrate classes.

RNA polymerase II produces messenger RNA precursors and many regulatory RNAs; other polymerases synthesise major classes of ribosomal, transfer and other RNAs.

This division of labour is important because “transcription” is not one uniform biochemical pathway across all RNA classes.

![Multiple nuclear RNA polymerases](/academic/bioinf-ug-101/m04/rna-polymerase-classes.svg)$mat_m04_l19_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'pol-ii','theory','RNA polymerase II and the transcription cycle',
$mat_m04_l19_s4$RNA polymerase II participates in initiation, promoter escape, elongation and termination while interacting with regulatory and RNA-processing factors.

Its C-terminal domain undergoes regulated modification during the transcription cycle and helps coordinate recruitment of processing machinery.

This creates a mechanistic bridge between RNA synthesis and RNA maturation.$mat_m04_l19_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'gtfs','theory','General transcription factors build the pre-initiation complex',
$mat_m04_l19_s5$At many RNA polymerase II promoters, general transcription factors assemble with polymerase into a pre-initiation complex.

These factors help recognise promoter features, position polymerase and support local DNA opening.

Sequence-specific transcription factors and co-regulators modulate this basal machinery rather than replacing it.

![General transcription factors build the pre-initiation complex](/academic/bioinf-ug-101/m04/preinitiation-complex.svg)$mat_m04_l19_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'tfiid','theory','Promoter recognition is distributed across proteins and DNA features',
$mat_m04_l19_s6$Promoter recognition can involve TATA-binding protein-containing complexes and other components that recognise different promoter architectures.

Not all promoters use a classical TATA box.

This diversity explains why eukaryotic promoter prediction cannot rely on a single motif and why transcription start sites show substantial structural heterogeneity.$mat_m04_l19_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'mediator','theory','Mediator and co-regulatory communication',
$mat_m04_l19_s7$Large co-regulatory complexes can transmit information from sequence-specific regulators to RNA polymerase II machinery.

Such complexes help integrate multiple regulatory inputs rather than acting as simple binary switches.

The result is combinatorial control: transcriptional output reflects the state of many interacting components.$mat_m04_l19_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'chromatin','theory','Chromatin is part of the transcription mechanism',
$mat_m04_l19_s8$Nucleosomes can limit access to promoter and regulatory DNA, while chromatin-remodelling and histone-modifying activities can alter accessibility and factor recruitment.

Chromatin changes are not merely decorative marks around transcription; they can participate in controlling the physical access and molecular interactions needed for transcription.

However, correlation between a chromatin mark and expression does not establish causality by itself.$mat_m04_l19_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'initiation','theory','DNA opening and transcription initiation',
$mat_m04_l19_s9$Once a competent initiation complex forms, local DNA opening exposes the template strand and RNA polymerase begins RNA synthesis.

As in bacteria, early transcription can involve short unstable products and promoter-proximal transitions before productive elongation.

The detailed mechanisms differ, but the conceptual separation between binding, initiation and productive elongation remains useful.$mat_m04_l19_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'pause','theory','Promoter-proximal pausing',
$mat_m04_l19_s10$For many metazoan genes, RNA polymerase II can pause shortly after initiation before entering productive elongation.

Regulated pause release provides an additional control point after polymerase recruitment.

Thus promoter occupancy or initiation signal alone may not predict full-length transcriptional output.

![Promoter-proximal pausing](/academic/bioinf-ug-101/m04/promoter-proximal-pausing.svg)$mat_m04_l19_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'elongation','theory','Elongation through chromatin',
$mat_m04_l19_s11$During elongation, RNA polymerase II must transcribe DNA packaged into chromatin while preserving genome organisation.

Elongation factors, chromatin-associated proteins and nucleosome dynamics contribute to this process.

The transcription machinery therefore modifies and responds to its chromatin environment as it progresses along a gene.$mat_m04_l19_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'co-transcriptional','theory','RNA processing begins during transcription',
$mat_m04_l19_s12$Capping, splicing and 3′-end processing can be coupled to ongoing RNA polymerase II transcription.

This coupling means that a nascent transcript is not simply synthesised completely and then processed as an entirely separate phase.

Transcription kinetics can influence processing outcomes, and processing factors can interact with the transcription machinery.$mat_m04_l19_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'termination','theory','3′-end formation and transcription termination are linked',
$mat_m04_l19_s13$For many RNA polymerase II transcripts, cleavage and polyadenylation signals contribute to 3′-end formation, while polymerase termination occurs downstream through linked molecular processes.

The end of the mature RNA is therefore not necessarily identical to the exact point where polymerase stops moving.

This distinction matters when interpreting nascent-transcription data versus mature RNA-seq.$mat_m04_l19_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'nascent-vs-mature','application','Nascent transcription and mature RNA are different measurement layers',
$mat_m04_l19_s14$Assays that measure newly synthesised RNA can capture polymerase activity and unstable transcripts, whereas conventional RNA-seq often reflects processed, accumulated RNA.

Differences between these assays can reveal regulation at RNA processing or stability steps.

A change in mature RNA abundance therefore should not automatically be described as a change in transcription rate.

![Nascent transcription and mature RNA are different measurement layers](/academic/bioinf-ug-101/m04/nascent-vs-mature-rna.svg)$mat_m04_l19_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'worked-pol','worked_example','Worked example: why Pol II signal can exceed mature RNA',
$mat_m04_l19_s15$Suppose a gene shows strong nascent transcription but little mature RNA. Several mechanisms could explain the discrepancy: inefficient processing, rapid RNA degradation, premature termination or production of unstable transcripts.

The observation does not justify selecting one mechanism without additional evidence.

This is a model of disciplined molecular inference: generate plausible mechanisms, then identify measurements that distinguish them.$mat_m04_l19_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'worked-promoter','worked_example','Worked example: promoter motif without expression',
$mat_m04_l19_s16$A promoter contains a recognisable motif and binds a general transcription factor, yet the gene is not detectably expressed in a cell type.

Possible explanations include inaccessible chromatin elsewhere in the initiation process, absent sequence-specific activators, active repression or failure to progress into productive elongation.

Promoter sequence is therefore necessary context, not a complete expression program.$mat_m04_l19_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'practice','practice','Eukaryotic transcription problem class',
$mat_m04_l19_s17$Given evidence for promoter accessibility, Pol II occupancy, promoter-proximal pausing, gene-body nascent RNA and mature RNA abundance:

1. order the observations along the transcription cycle;
2. identify the most likely regulatory checkpoint;
3. state at least one alternative explanation;
4. propose a measurement that would discriminate among mechanisms.$mat_m04_l19_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'misconception','misconception','Common eukaryotic-transcription misconceptions',
$mat_m04_l19_s18$Common errors include treating RNA polymerase II as the only eukaryotic polymerase, assuming TATA boxes are universal, describing transcription factors as the enzymes that synthesise RNA, and interpreting polymerase occupancy as proof of productive transcript output.

Another error is separating transcription and RNA processing too rigidly.

A strong model treats the transcription cycle as coordinated and multi-step.$mat_m04_l19_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'mastery','mastery_check','Mastery check: eukaryotic transcription',
$mat_m04_l19_s19$Mastery requires distinguishing major RNA polymerase classes, explaining pre-initiation complex assembly, integrating transcription factors and chromatin, describing pausing and elongation, and explaining co-transcriptional RNA processing.

The learner should also be able to interpret discordance among promoter, nascent-RNA and mature-RNA measurements.$mat_m04_l19_s19$,
190,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'summary','summary','Lesson synthesis',
$mat_m04_l19_s20$Eukaryotic transcription is a regulated cycle operating within chromatin and closely coupled to RNA processing. Multiple polymerases, general factors, regulatory factors, co-regulators and chromatin state contribute distinct functions.

Bioinformatic interpretation improves when promoter activity, polymerase activity, nascent transcription and mature RNA abundance are treated as related but non-identical evidence layers.$mat_m04_l19_s20$,
200,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'orientation','orientation','A primary transcript is not yet a mature mRNA',
$mat_m04_l20_s1$RNA polymerase II initially produces a precursor RNA that can undergo 5′ capping, splicing and 3′-end cleavage/polyadenylation before becoming a mature messenger RNA.

These processing events alter RNA structure without changing the underlying genomic DNA.

For bioinformatics, the distinction explains why genomic sequence, pre-mRNA sequence and mature transcript sequence can differ dramatically in length and organisation.

![A primary transcript is not yet a mature mRNA](/academic/bioinf-ug-101/m04/pre-mrna-to-mature-mrna.svg)$mat_m04_l20_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'prerequisite','prerequisite_check','Prerequisite diagnostic: exon, intron, UTR and CDS',
$mat_m04_l20_s2$The learner should be able to distinguish exon from CDS and intron from intergenic DNA.

Ask: “After splicing, can a mature mRNA contain untranslated exonic sequence?” The correct answer is yes.

If the learner still equates exon with protein-coding sequence, transcript processing will be misinterpreted.$mat_m04_l20_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'capping','theory','5′ capping occurs early in Pol II transcription',
$mat_m04_l20_s3$Many eukaryotic RNA polymerase II transcripts acquire a specialised 5′ cap structure soon after transcription begins.

The cap contributes to RNA stability, processing, nuclear export and translation-related recognition.

Capping illustrates co-transcriptional processing: the RNA can be chemically modified while polymerase is still synthesising downstream sequence.

![5′ capping occurs early in Pol II transcription](/academic/bioinf-ug-101/m04/five-prime-cap.svg)$mat_m04_l20_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'polyadenylation','theory','3′-end cleavage and polyadenylation',
$mat_m04_l20_s4$Many eukaryotic mRNAs are cleaved at a defined processing region and receive a poly(A) tail.

The poly(A) tail contributes to RNA stability, export and translation-related regulation, while the cleavage position defines the mature 3′ end.

The poly(A) tail is generally not templated as a long genomic run of adenines; it is added enzymatically after cleavage.

![3′-end cleavage and polyadenylation](/academic/bioinf-ug-101/m04/polyadenylation.svg)$mat_m04_l20_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'splice-sites','theory','Splice sites define intron boundaries',
$mat_m04_l20_s5$Spliceosomal introns contain sequence features that help identify the 5′ splice site, branch-point region and 3′ splice site.

These features are recognised in context rather than by one perfectly invariant sequence.

Computational splice-site prediction therefore combines sequence patterns with broader transcript and genomic evidence.$mat_m04_l20_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'spliceosome','theory','The spliceosome is a dynamic RNA–protein machine',
$mat_m04_l20_s6$The spliceosome is assembled from small nuclear ribonucleoprotein complexes and many associated proteins.

It recognises intron boundaries, brings reactive sites together and catalyses the reactions that remove an intron and join flanking exons.

Splicing is therefore an active molecular process rather than simple deletion of intronic text from a sequence file.

![The spliceosome is a dynamic RNA–protein machine](/academic/bioinf-ug-101/m04/spliceosome-cycle.svg)$mat_m04_l20_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'lariat','theory','Splicing chemistry produces a lariat intermediate',
$mat_m04_l20_s7$During spliceosomal splicing, the intron forms a branched lariat intermediate through sequential transesterification reactions.

The first reaction connects the intron 5′ end to a branch-point adenosine; the second joins the upstream and downstream exons.

The overall process rearranges phosphodiester bonds rather than consuming ATP directly for the catalytic bond-exchange steps, although ATP-dependent proteins support spliceosome dynamics.$mat_m04_l20_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'exon-junction','theory','Splicing creates exon–exon junctions absent from genomic DNA',
$mat_m04_l20_s8$After an intron is removed, bases that were far apart in the genome become adjacent in the mature RNA.

RNA-seq reads spanning these exon–exon junctions provide direct evidence for specific splicing events.

A junction-spanning read therefore carries structural information that a read wholly inside one exon cannot provide.

![Splicing creates exon–exon junctions absent from genomic DNA](/academic/bioinf-ug-101/m04/splice-junction-read.svg)$mat_m04_l20_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'intron-retention','theory','Incomplete or regulated intron retention',
$mat_m04_l20_s9$Not every intron is removed with equal efficiency. Some transcripts retain introns as regulated isoforms or as incompletely processed molecules.

Observed intronic RNA-seq signal can also arise from nascent RNA, technical contamination or overlapping transcription.

Thus intronic reads should not be labelled “intron retention” without an analysis that distinguishes these possibilities.$mat_m04_l20_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'processing-order','theory','Processing steps are coordinated, not strictly serial',
$mat_m04_l20_s10$Capping occurs early, splicing can occur while transcription continues, and 3′-end processing is linked to termination.

A textbook pipeline drawn as transcription → capping → splicing → polyadenylation is useful for listing events but can misrepresent their temporal overlap.

Mechanistic understanding should preserve the idea of coordination.

![Co-transcriptional processing](/academic/bioinf-ug-101/m04/co-transcriptional-processing.svg)$mat_m04_l20_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'quality-control','theory','RNA surveillance protects transcript quality',
$mat_m04_l20_s11$Cells possess RNA quality-control pathways that recognise improperly processed or potentially harmful transcripts.

Some aberrant RNAs are degraded before they accumulate strongly in mature-RNA datasets.

This means absence of a stable RNA product does not prove that the corresponding transcription or splicing event never occurred.$mat_m04_l20_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'annotation','application','Transcript annotation from processing evidence',
$mat_m04_l20_s12$Transcript models can be supported by splice-junction reads, full-length RNA sequencing, transcription start evidence and 3′-end evidence.

Short-read RNA-seq can reveal many splice junctions but may struggle to determine which distant exons belong to the same complete molecule.

Full-length approaches can improve isoform reconstruction, although they introduce their own error and sampling characteristics.$mat_m04_l20_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'worked-splice','worked_example','Worked example: genomic sequence to mature transcript',
$mat_m04_l20_s13$Suppose a gene contains exon 1, a 900-base intron and exon 2. The primary RNA contains exon 1 + intron + exon 2, whereas the mature spliced RNA joins exon 1 directly to exon 2.

A read crossing that new exon1–exon2 boundary cannot align contiguously to the reference genome without a splice-aware alignment model.

This is why RNA-seq alignment differs from ordinary exact string matching.$mat_m04_l20_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'worked-polyA','worked_example','Worked example: genomic DNA versus poly(A) tail',
$mat_m04_l20_s14$A mature RNA contains a long 3′ poly(A) tail, but the reference genome does not contain a matching long run of adenines at that position.

This is expected because the tail is added post-transcriptionally.

Interpreting the tail as an insertion mutation would confuse RNA processing with genomic variation.$mat_m04_l20_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'bioinformatics','application','Splice-aware alignment and transcript quantification',
$mat_m04_l20_s15$RNA-seq analysis tools model exon–exon junctions so reads derived from mature transcripts can align across large genomic introns.

Quantification methods then estimate abundance at gene or transcript level.

Transcript-level estimates are harder when isoforms share most exons, because many reads are compatible with multiple transcript models.$mat_m04_l20_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'processing-variants','application','Variants can disrupt RNA processing',
$mat_m04_l20_s16$Variants near splice sites, branch regions, exonic regulatory elements or polyadenylation signals can change transcript processing.

A synonymous coding variant can therefore have a functional effect if it alters splicing or RNA regulation.

Variant consequence should be derived from molecular mechanism, not only from whether an amino-acid sequence changes.$mat_m04_l20_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'practice','practice','RNA-processing problem class',
$mat_m04_l20_s17$Given a precursor transcript and a mature transcript:

1. identify removed introns;
2. identify exon–exon junctions;
3. distinguish UTR from CDS;
4. determine whether a poly(A) tail is genomically templated;
5. predict which RNA-seq reads are most informative about splicing;
6. list alternative explanations for intronic signal.$mat_m04_l20_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'misconception','misconception','Common RNA-processing misconceptions',
$mat_m04_l20_s18$Common errors include treating mature mRNA as a direct genomic copy, assuming poly(A) tails are encoded as long genomic A-runs, equating intronic reads with retained introns, and describing splicing as simple deletion without molecular intermediates.

Another error is assuming processing happens only after transcription is complete.

A mature transcript is the result of coordinated RNA synthesis and processing.$mat_m04_l20_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'mastery','mastery_check','Mastery check: RNA maturation',
$mat_m04_l20_s19$Mastery requires tracing a primary Pol II transcript through capping, spliceosomal intron removal, exon joining, 3′-end formation and polyadenylation; interpreting splice-junction evidence; and explaining how processing affects RNA-seq alignment and transcript annotation.

The learner should be able to distinguish genomic, precursor-RNA and mature-RNA sequence representations.$mat_m04_l20_s19$,
190,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'summary','summary','Lesson synthesis',
$mat_m04_l20_s20$RNA processing transforms a primary transcript into mature RNA through coordinated chemical and structural events. Capping, splicing and 3′-end processing create transcript features that are not read directly from contiguous genomic DNA.

Bioinformatics must therefore model RNA-specific structure rather than treating RNA sequencing as ordinary resequencing of the genome.$mat_m04_l20_s20$,
200,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'orientation','orientation','One gene can generate a family of RNA products',
$mat_m04_l21_s1$Alternative RNA processing breaks the simple one-gene/one-transcript model. A single locus can produce multiple mature RNAs that differ in exon composition, transcript start, transcript end or coding potential.

At the same time, many biologically important RNAs are not translated at all.

This lesson integrates isoform diversity with major classes of non-coding RNA and asks how sequencing evidence supports claims about transcript structure and function.

![One gene can generate a family of RNA products](/academic/bioinf-ug-101/m04/gene-to-transcript-diversity.svg)$mat_m04_l21_s1$,
10,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'prerequisite','prerequisite_check','Prerequisite diagnostic: mature transcript structure',
$mat_m04_l21_s2$The learner should understand exon–exon junctions, UTRs, CDS and RNA processing.

Ask: “If two transcript isoforms share every coding exon but use different 3′ UTRs, are they still distinct transcripts?” Yes.

Transcript identity is structural and regulatory; it is not defined only by protein sequence.$mat_m04_l21_s2$,
20,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'alt-splicing','theory','Alternative splicing changes exon connectivity',
$mat_m04_l21_s3$Alternative splicing allows different combinations of splice sites or exons to be used in mature transcripts from one locus.

Common patterns include exon skipping, alternative 5′ or 3′ splice sites, mutually exclusive exons and intron retention.

These pattern names are descriptive summaries; real transcript structures can combine multiple alternative events.

![Alternative splicing changes exon connectivity](/academic/bioinf-ug-101/m04/alternative-splicing-patterns.svg)$mat_m04_l21_s3$,
30,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'promoter-choice','theory','Alternative transcription initiation creates transcript diversity',
$mat_m04_l21_s4$Different promoters or transcription start sites can generate transcripts with different first exons or 5′ UTRs.

Thus isoform diversity is not produced by splicing alone.

Promoter usage can be tissue-specific or condition-specific and can change RNA regulation or protein-coding potential.$mat_m04_l21_s4$,
40,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'apa','theory','Alternative polyadenylation changes transcript 3′ ends',
$mat_m04_l21_s5$Alternative cleavage and polyadenylation can generate transcripts with different 3′ ends.

When coding sequence is unchanged, different 3′ UTR lengths can still alter RNA stability, localisation or regulation.

Alternative 3′ ends therefore represent meaningful transcript diversity even when protein sequence is identical.

![Alternative polyadenylation changes transcript 3′ ends](/academic/bioinf-ug-101/m04/alternative-polyadenylation.svg)$mat_m04_l21_s5$,
50,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'coding-effects','theory','Isoforms can change protein coding potential',
$mat_m04_l21_s6$Alternative transcript structures can shift coding-frame continuity, include or exclude coding exons, change start-codon context or introduce premature stop codons.

Some isoforms produce distinct protein products, while others may be non-coding or unstable.

One should therefore not infer protein diversity from transcript count alone.$mat_m04_l21_s6$,
60,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'nmd','theory','Some isoforms are targets of RNA surveillance',
$mat_m04_l21_s7$Transcript structures containing premature termination features can be recognised by nonsense-mediated decay or other surveillance pathways.

Such isoforms may be biologically regulated but remain low in steady-state RNA abundance.

This is one reason why transcript detection frequency and biological importance are not identical quantities.$mat_m04_l21_s7$,
70,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'quantification','theory','Isoform quantification is statistically difficult',
$mat_m04_l21_s8$Many transcript isoforms share long stretches of sequence. Short sequencing reads from shared exons cannot uniquely identify which isoform generated them.

Quantification algorithms therefore distribute ambiguous evidence using statistical models and transcript annotations.

Transcript-level abundance estimates often carry more uncertainty than gene-level estimates.

![Isoform quantification is statistically difficult](/academic/bioinf-ug-101/m04/isoform-read-ambiguity.svg)$mat_m04_l21_s8$,
80,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'long-read','application','Long reads improve isoform connectivity evidence',
$mat_m04_l21_s9$Long-read RNA sequencing can span multiple exon junctions or entire transcripts, providing direct information about which distant exons occur on the same molecule.

However, long-read evidence still depends on sequencing depth, error profiles, RNA preparation and transcript completeness.

Long reads reduce some ambiguity; they do not remove all annotation uncertainty.$mat_m04_l21_s9$,
90,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'ncrna-overview','theory','Non-coding RNA is a broad functional category',
$mat_m04_l21_s10$Non-coding RNA includes diverse molecules that are not primarily used as templates for protein synthesis.

Major categories include structural RNAs, catalytic RNAs, small regulatory RNAs and long non-coding RNAs.

The category is heterogeneous: two non-coding RNAs can differ more in mechanism and function than a coding and non-coding transcript from the same locus.

![Non-coding RNA is a broad functional category](/academic/bioinf-ug-101/m04/noncoding-rna-classes.svg)$mat_m04_l21_s10$,
100,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'rrna-trna','theory','rRNA and tRNA are central components of translation',
$mat_m04_l21_s11$Ribosomal RNAs form structural and catalytic components of ribosomes, while transfer RNAs connect codons to amino acids through adaptor function.

These RNAs are non-coding but are central to protein synthesis.

“Non-coding” therefore does not mean unimportant or weakly functional.$mat_m04_l21_s11$,
110,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'snrna-mirna','theory','Small RNAs participate in processing and regulation',
$mat_m04_l21_s12$Small nuclear RNAs contribute to spliceosomal function, while microRNAs and related small RNAs can regulate target RNAs through sequence-dependent interactions.

Different small-RNA classes are produced through different biogenesis pathways.

A short RNA sequence should therefore not be assigned a functional class based only on length.$mat_m04_l21_s12$,
120,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'lncrna','theory','Long non-coding RNAs are diverse and evidence-sensitive',
$mat_m04_l21_s13$Long non-coding RNAs are commonly defined operationally by transcript length and lack of established protein-coding function.

Some have well-supported molecular roles, while many remain incompletely characterised.

Annotation as a lncRNA is not equivalent to proof of a specific cellular function; functional claims require evidence beyond transcription.$mat_m04_l21_s13$,
130,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'coding-potential','application','Coding potential is an inference, not a visual property',
$mat_m04_l21_s14$Computational coding-potential models can use open-reading-frame features, sequence composition, conservation and protein-homology evidence.

A transcript predicted to be non-coding may later be shown to produce a small peptide, while a long ORF can arise by chance.

Coding potential should therefore be expressed as evidence-weighted inference.$mat_m04_l21_s14$,
140,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'worked-isoform','worked_example','Worked example: exon skipping changes protein sequence',
$mat_m04_l21_s15$A gene has exons 1–4. Transcript A contains 1–2–3–4; transcript B contains 1–3–4.

If exon 2 contributes coding sequence and its removal preserves the reading frame, transcript B can encode a shorter protein lacking the amino acids contributed by exon 2.

If the removal disrupts frame continuity, the consequences can be much more extensive.$mat_m04_l21_s15$,
150,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'worked-rnaseq','worked_example','Worked example: junction evidence for isoforms',
$mat_m04_l21_s16$Reads spanning exon1–exon2 support one splice connection, while reads spanning exon1–exon3 support an exon-skipping connection.

Reads lying entirely inside exon 1 support expression of the gene but cannot distinguish these two isoforms.

This illustrates the difference between informative and ambiguous evidence in transcript quantification.$mat_m04_l21_s16$,
160,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'case-study','application','Case study: apparent isoform switching',
$mat_m04_l21_s17$Suppose two conditions show similar total gene expression but different proportions of junction reads supporting two isoforms.

A reasonable interpretation is differential transcript usage, but technical coverage, annotation completeness and mapping ambiguity must be assessed.

The strongest claim is not “the gene changed expression” but “the relative usage of transcript structures appears to have changed.”$mat_m04_l21_s17$,
170,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'practice','practice','Isoform and non-coding RNA problem class',
$mat_m04_l21_s18$Given transcript structures and RNA-seq evidence:

1. identify alternative splicing events;
2. distinguish alternative promoter use from exon skipping;
3. identify alternative 3′ ends;
4. classify which reads distinguish isoforms;
5. state whether protein diversity necessarily follows;
6. evaluate the evidence needed to call a transcript non-coding and functional.$mat_m04_l21_s18$,
180,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'misconception','misconception','Common isoform and non-coding RNA misconceptions',
$mat_m04_l21_s19$Common errors include assuming one gene has one transcript, calling every alternative transcript a different gene, assuming every transcript isoform makes a stable protein, equating non-coding with non-functional, and treating transcript-quantification estimates as directly observed molecule counts.

Another error is inferring a regulatory function for a lncRNA solely because it is expressed.

Transcript structure and transcript function require different evidence.$mat_m04_l21_s19$,
190,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'mastery','mastery_check','Mastery check: transcript diversity and ncRNA',
$mat_m04_l21_s20$Mastery requires explaining how alternative splicing, promoter use and polyadenylation generate isoforms; interpreting junction evidence and ambiguity; distinguishing transcript diversity from protein diversity; and describing major non-coding RNA classes without treating the category as uniform.

The learner should also be able to state the limits of evidence for coding potential and RNA function.$mat_m04_l21_s20$,
200,'draft');

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'summary','summary','M04 synthesis: gene to RNA diversity',
$mat_m04_l21_s21$A genomic locus can produce multiple RNA products through regulated transcription initiation, splicing and 3′-end processing. Some transcripts encode proteins; many RNAs function without being translated.

M04 therefore replaces the oversimplified chain “one gene → one mRNA → one protein” with a more accurate model: **gene locus → regulated transcription → processed transcript repertoire → context-dependent molecular products**.$mat_m04_l21_s21$,
210,'draft');

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'teaching_strategy','M04 · L16 · Keep biological objects separate',
$mat_m04_l16_ti1$Teach gene, transcript, exon, UTR, CDS and protein as separate objects linked by explicit transformations.$mat_m04_l16_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'explanation_variant','M04 · L16 · Coordinate-first explanation',
$mat_m04_l16_ti2$When confusion appears, redraw the same locus in genomic, transcript and protein coordinate spaces.$mat_m04_l16_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'misconception','M04 · L16 · Gene equals protein misconception',
$mat_m04_l16_ti3$Challenge any statement that a gene is simply a protein-coding interval; use ncRNA genes and multi-isoform genes as counterexamples.$mat_m04_l16_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'diagnostic_question','M04 · L16 · Strand diagnostic',
$mat_m04_l16_ti4$Give one plus-strand and one minus-strand gene and ask where upstream/promoter sequence lies in reference coordinates.$mat_m04_l16_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'intervention_strategy','M04 · L16 · Repair annotation confusion',
$mat_m04_l16_ti5$Ask what was directly measured, what was inferred and which annotation release/model supplied each feature.$mat_m04_l16_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'socratic_sequence','M04 · L16 · Socratic gene model',
$mat_m04_l16_ti6$Ask: What is the locus? What is transcribed? What is retained? What is translated? Which evidence supports each step?$mat_m04_l16_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'example_ladder','M04 · L16 · Gene-model ladder',
$mat_m04_l16_ti7$Move from a single-exon coding gene to multi-exon, multi-isoform, overlapping and non-coding loci.$mat_m04_l16_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=16
  and l.title='What Is a Gene? Gene Structure & Genomic Context'
limit 1
),
'mastery_criterion','M04 · L16 · L16 mastery criterion',
$mat_m04_l16_ti8$Learner can interpret unfamiliar gene models on either strand and distinguish locus, transcript, exon, UTR and CDS without ambiguity.$mat_m04_l16_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'teaching_strategy','M04 · L17 · Teach regulatory evidence as layers',
$mat_m04_l17_ti1$Organise promoter/regulatory teaching around sequence, occupancy, accessibility, transcription and perturbation evidence.$mat_m04_l17_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'explanation_variant','M04 · L17 · Recruitment model',
$mat_m04_l17_ti2$Explain regulatory DNA as changing molecular recruitment probabilities rather than as deterministic binary switches.$mat_m04_l17_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'misconception','M04 · L17 · Motif equals function misconception',
$mat_m04_l17_ti3$Use random motif occurrences to show why a sequence match alone is weak functional evidence.$mat_m04_l17_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'diagnostic_question','M04 · L17 · Promoter diagnostic',
$mat_m04_l17_ti4$Ask whether a candidate promoter claim is supported by motif, TSS, accessibility, binding or perturbation evidence.$mat_m04_l17_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'intervention_strategy','M04 · L17 · Repair nearest-gene thinking',
$mat_m04_l17_ti5$Present a distal enhancer and require at least two possible target genes plus evidence that could resolve the target.$mat_m04_l17_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'socratic_sequence','M04 · L17 · Socratic initiation chain',
$mat_m04_l17_ti6$Ask how sequence becomes binding, binding becomes complex assembly, and assembly becomes productive RNA synthesis.$mat_m04_l17_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'example_ladder','M04 · L17 · Regulatory ladder',
$mat_m04_l17_ti7$Move from core promoter to proximal factor binding, distal enhancer, chromatin state and three-dimensional contact.$mat_m04_l17_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=17
  and l.title='Promoters, Regulatory Regions & Transcription Initiation'
limit 1
),
'mastery_criterion','M04 · L17 · L17 mastery criterion',
$mat_m04_l17_ti8$Learner can explain promoter/regulatory architecture and evaluate evidence strength without overclaiming causal regulation.$mat_m04_l17_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'teaching_strategy','M04 · L18 · Teach bacterial transcription as a cycle',
$mat_m04_l18_ti1$Separate promoter recognition, open-complex formation, initiation, elongation and termination before adding operons.$mat_m04_l18_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'explanation_variant','M04 · L18 · Problem-solver enzyme view',
$mat_m04_l18_ti2$Explain sigma and core polymerase by the molecular problems they solve rather than by memorised subunit lists.$mat_m04_l18_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'misconception','M04 · L18 · One gene one transcript misconception',
$mat_m04_l18_ti3$Use a three-gene operon to show why bacterial transcription units can be polycistronic.$mat_m04_l18_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'diagnostic_question','M04 · L18 · Template diagnostic',
$mat_m04_l18_ti4$Give a DNA duplex and require strand, direction and RNA sequence before discussing regulation.$mat_m04_l18_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'intervention_strategy','M04 · L18 · Repair consensus-sequence thinking',
$mat_m04_l18_ti5$Show promoters with different deviations from consensus and ask why a consensus is not an invariant sequence.$mat_m04_l18_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'socratic_sequence','M04 · L18 · Socratic operon chain',
$mat_m04_l18_ti6$Ask which DNA element controls transcription, what RNA is produced, and how several coding regions can share one transcript.$mat_m04_l18_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'example_ladder','M04 · L18 · Bacterial ladder',
$mat_m04_l18_ti7$Move from one promoter to one transcription bubble, one operon and genome-wide sigma-factor reprogramming.$mat_m04_l18_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=18
  and l.title='Transcription in Prokaryotes'
limit 1
),
'mastery_criterion','M04 · L18 · L18 mastery criterion',
$mat_m04_l18_ti8$Learner can derive bacterial RNA products from locus structure and explain polymerase/sigma, operons, termination and coupling.$mat_m04_l18_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'teaching_strategy','M04 · L19 · Teach eukaryotic transcription as coordinated stages',
$mat_m04_l19_ti1$Link chromatin access, PIC assembly, initiation, pausing, elongation and RNA processing instead of teaching isolated protein names.$mat_m04_l19_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'explanation_variant','M04 · L19 · Evidence-layer explanation',
$mat_m04_l19_ti2$Contrast promoter accessibility, Pol II occupancy, nascent RNA and mature RNA as different readouts.$mat_m04_l19_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'misconception','M04 · L19 · Pol II occupancy misconception',
$mat_m04_l19_ti3$Use paused polymerase examples to show that occupancy does not guarantee productive full-length RNA.$mat_m04_l19_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'diagnostic_question','M04 · L19 · Checkpoint diagnostic',
$mat_m04_l19_ti4$Provide four assays and ask where in the transcription cycle regulation most likely occurs.$mat_m04_l19_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'intervention_strategy','M04 · L19 · Repair bacterial-template transfer',
$mat_m04_l19_ti5$Ask which bacterial assumptions fail in chromatin, nuclear compartmentalisation and polymerase specialisation.$mat_m04_l19_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'socratic_sequence','M04 · L19 · Socratic Pol II cycle',
$mat_m04_l19_ti6$Ask what must happen before initiation, after initiation but before productive elongation, and during elongation.$mat_m04_l19_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'example_ladder','M04 · L19 · Eukaryotic ladder',
$mat_m04_l19_ti7$Move from promoter and GTFs to mediator/co-regulators, chromatin, pausing and co-transcriptional processing.$mat_m04_l19_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=19
  and l.title='Transcription in Eukaryotes'
limit 1
),
'mastery_criterion','M04 · L19 · L19 mastery criterion',
$mat_m04_l19_ti8$Learner can explain major Pol II stages and interpret discordance among promoter, nascent-transcription and mature-RNA evidence.$mat_m04_l19_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'teaching_strategy','M04 · L20 · Teach processing on three sequence layers',
$mat_m04_l20_ti1$Always display genomic DNA, pre-mRNA and mature RNA side by side.$mat_m04_l20_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'explanation_variant','M04 · L20 · Transformation explanation',
$mat_m04_l20_ti2$Frame capping, splicing and polyadenylation as molecular transformations that create RNA features not represented as one contiguous genomic string.$mat_m04_l20_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'misconception','M04 · L20 · Exon equals coding misconception',
$mat_m04_l20_ti3$Use UTR-containing exons to break the exon/CDS equivalence.$mat_m04_l20_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'diagnostic_question','M04 · L20 · Junction diagnostic',
$mat_m04_l20_ti4$Ask which read patterns prove exon connectivity and which merely show exon expression.$mat_m04_l20_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'intervention_strategy','M04 · L20 · Repair intron-retention overcalls',
$mat_m04_l20_ti5$Require alternative explanations for intronic reads: nascent RNA, contamination, overlap or true retention.$mat_m04_l20_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'socratic_sequence','M04 · L20 · Socratic maturation chain',
$mat_m04_l20_ti6$Ask what is added, what is removed, what is joined and what evidence reveals each event.$mat_m04_l20_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'example_ladder','M04 · L20 · Processing ladder',
$mat_m04_l20_ti7$Move from cap chemistry to one splice junction, multi-intron transcript and transcriptome-wide splice-aware alignment.$mat_m04_l20_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=20
  and l.title='RNA Processing, Capping, Polyadenylation & Splicing'
limit 1
),
'mastery_criterion','M04 · L20 · L20 mastery criterion',
$mat_m04_l20_ti8$Learner can trace pre-mRNA to mature RNA and explain how processing shapes RNA-seq alignment and annotation.$mat_m04_l20_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'teaching_strategy','M04 · L21 · Teach isoforms as complete molecules',
$mat_m04_l21_ti1$Avoid reducing isoforms to isolated splice-event labels; reconstruct full transcript models whenever possible.$mat_m04_l21_ti1$,
'tutor_and_ai','undergraduate',5,'draft',10);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'explanation_variant','M04 · L21 · Evidence ambiguity explanation',
$mat_m04_l21_ti2$Use shared and unique junction reads to show why transcript quantification is an inference problem.$mat_m04_l21_ti2$,
'tutor_and_ai','undergraduate',5,'draft',20);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'misconception','M04 · L21 · Transcript equals protein misconception',
$mat_m04_l21_ti3$Present coding-equivalent and non-coding isoforms to separate RNA diversity from protein diversity.$mat_m04_l21_ti3$,
'tutor_and_ai','undergraduate',5,'draft',30);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'diagnostic_question','M04 · L21 · Isoform diagnostic',
$mat_m04_l21_ti4$Ask which exact read or long-read evidence distinguishes two proposed transcript models.$mat_m04_l21_ti4$,
'tutor_and_ai','undergraduate',5,'draft',40);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'intervention_strategy','M04 · L21 · Repair non-coding equals function claims',
$mat_m04_l21_ti5$Require separate evidence for non-coding classification and for a specific biological function.$mat_m04_l21_ti5$,
'tutor_and_ai','undergraduate',5,'draft',50);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'socratic_sequence','M04 · L21 · Socratic diversity chain',
$mat_m04_l21_ti6$Ask whether diversity came from promoter choice, splice choice, 3′-end choice, coding change or RNA surveillance.$mat_m04_l21_ti6$,
'tutor_and_ai','undergraduate',5,'draft',60);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'example_ladder','M04 · L21 · Isoform ladder',
$mat_m04_l21_ti7$Move from one exon-skipping event to promoter/APA combinations, long-read reconstruction and ncRNA classes.$mat_m04_l21_ti7$,
'tutor_and_ai','undergraduate',5,'draft',70);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
(
select l.id
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
  and m.module_key='M04'
  and l.lesson_number=21
  and l.title='Alternative Splicing, Isoforms & Non-Coding RNA'
limit 1
),
'mastery_criterion','M04 · L21 · L21 mastery criterion',
$mat_m04_l21_ti8$Learner can interpret transcript diversity, quantify evidence limits and distinguish coding potential, transcript abundance and RNA function.$mat_m04_l21_ti8$,
'tutor_and_ai','undergraduate',5,'draft',80);

do $verify$
declare v_sections integer; v_ti integer; v_non_draft_s integer; v_non_draft_ti integer;
begin
 select count(*) into v_sections from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04';
 select count(*) into v_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04';
 select count(*) into v_non_draft_s from public.academic_lesson_sections s join public.academic_lessons l on l.id=s.lesson_id join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and s.lifecycle_status<>'draft';
 select count(*) into v_non_draft_ti from public.academic_teaching_intelligence ti join public.academic_lessons l on l.id=ti.lesson_id join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and m.module_key='M04' and ti.lifecycle_status<>'draft';
 if v_sections<>122 then raise exception 'section total mismatch: %',v_sections; end if;
 if v_ti<>48 then raise exception 'TI total mismatch: %',v_ti; end if;
 if v_non_draft_s<>0 or v_non_draft_ti<>0 then raise exception 'non-draft rows detected'; end if;
end;
$verify$;

commit;