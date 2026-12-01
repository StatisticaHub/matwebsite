-- ============================================================
-- BIOINF-UG-101 · Assessment 04
-- Molecular Sequence Interpretation Lab
--
-- 8 original scaffolded computational tasks
-- 40 marks total
-- 150 minutes total estimated time
-- 16 progressive hints
-- 8 canonical worked solutions
-- 8 assessment mappings
--
-- Draft only. No review/publish/delivery transitions.
-- The programming burden is intentionally light; biological
-- interpretation is the primary assessed objective.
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
    and a.title='Molecular Sequence Interpretation Lab'
    and a.assessment_type='coding_lab'
    and a.marks=40
    and a.estimated_minutes=150
    and a.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'BIOINF Assessment 04 container not found in expected draft state.';
  end if;

  select count(*) into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'BIOINF Assessment 04 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*) into v_existing_questions
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-lab-q%';

  if v_existing_questions<>0 then
    raise exception 'BIOINF Assessment 04 slug namespace is not empty. Existing questions=%',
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
'bioinf-ug-101-assessment-lab-q01',
'Reverse complement and GC content',
$prompt1$
You are given the DNA sequence

```text
ATGCCGTAACGTTAGC
```

Write a short reproducible script in Python, R, or another suitable language that:

1. validates that the sequence contains only A/C/G/T,
2. returns the reverse complement in 5'→3' orientation,
3. calculates GC percentage.

Report the output and briefly explain why a reverse complement is not the same operation as merely replacing each base by its complement.
$prompt1$,
'code',
3,
'apply',
15,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Sequence Interpretation Lab. Human academic review required before approval/publication.',
'Draft coding-lab item. Validate biological accuracy, expected output, code portability, mark allocation, accessibility and delivery conditions before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-lab-q02',
'From template DNA to peptide',
$prompt2$
The DNA **template strand** below is written 3'→5':

```text
3'-TAC CTT AAG ATT-5'
```

Write code that:

1. removes spaces and orientation labels,
2. generates the corresponding mRNA in 5'→3' orientation,
3. splits the mRNA into codons,
4. translates the codons using the standard genetic code until a stop codon is reached.

Report the mRNA and peptide.
$prompt2$,
'code',
3,
'apply',
15,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Sequence Interpretation Lab. Human academic review required before approval/publication.',
'Draft coding-lab item. Validate biological accuracy, expected output, code portability, mark allocation, accessibility and delivery conditions before approval.',
'unclassified',
'single_item',
'mixed',
3,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-lab-q03',
'Constructing splice isoforms',
$prompt3$
A simplified gene has the following exon sequences, all written 5'→3' on the coding strand:

```text
E1 = ATGGCT
E2 = GAAACC
E3 = TTCTAA
```

Two mature transcript isoforms are observed:

- Isoform A: E1-E2-E3
- Isoform B: E1-E3

Write code that constructs both mature coding sequences, converts T→U to obtain mRNA, groups each transcript into codons from the first base, and reports whether exon 2 skipping preserves the reading frame.

You do **not** need a complete codon table; the key task is frame interpretation.
$prompt3$,
'code',
4,
'analyse',
20,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Sequence Interpretation Lab. Human academic review required before approval/publication.',
'Draft coding-lab item. Validate biological accuracy, expected output, code portability, mark allocation, accessibility and delivery conditions before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-lab-q04',
'Scanning three forward reading frames',
$prompt4$
Use the DNA sequence

```text
AAATGAAACCCGGGTAGATGTTTTAA
```

Write code that examines the **three forward reading frames** and reports every open reading frame that:

- begins with `ATG`,
- ends at the first in-frame `TAA`, `TAG`, or `TGA`,
- contains at least one codon between start and stop.

For each ORF, report the frame (0, 1 or 2), start index using zero-based indexing, stop codon, and nucleotide sequence.

Then explain why this computational ORF result is not sufficient by itself to establish a biologically used CDS.
$prompt4$,
'code',
4,
'analyse',
20,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Sequence Interpretation Lab. Human academic review required before approval/publication.',
'Draft coding-lab item. Validate biological accuracy, expected output, code portability, mark allocation, accessibility and delivery conditions before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-lab-q05',
'Classifying coding indels by frame consequence',
$prompt5$
Write a small function that receives the length of a coding-sequence insertion or deletion and returns whether the variant is **frame-preserving** or **frameshifting**.

Apply it to variants of length 1, 3, 5, 6 and 9 nucleotides.

Then explain why a frame-preserving coding indel can still have a major functional effect.
$prompt5$,
'code',
4,
'analyse',
20,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Sequence Interpretation Lab. Human academic review required before approval/publication.',
'Draft coding-lab item. Validate biological accuracy, expected output, code portability, mark allocation, accessibility and delivery conditions before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-lab-q06',
'Scanning a protein motif without over-interpreting it',
$prompt6$
A simplified protein motif is defined as the literal amino-acid pattern:

```text
RGD
```

Given the protein sequence

```text
MARGDTTKRGDSVV
```

write code that reports all zero-based starting positions of `RGD`.

Then write two sentences explaining why finding this short motif is weaker evidence of protein function than demonstrating a conserved domain or experimentally validated binding site.
$prompt6$,
'code',
4,
'evaluate',
20,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Sequence Interpretation Lab. Human academic review required before approval/publication.',
'Draft coding-lab item. Validate biological accuracy, expected output, code portability, mark allocation, accessibility and delivery conditions before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-lab-q07',
'Converting Phred scores to error probabilities',
$prompt7$
A sequencing run reports Phred quality scores:

```text
[10, 20, 30, 40]
```

Using

$$
Q=-10\log_{10}(P_e),
$$

write code that converts each score to estimated base-call error probability and percent error.

Report the values and explain what a Q30 score means probabilistically.
$prompt7$,
'code',
4,
'apply',
20,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Sequence Interpretation Lab. Human academic review required before approval/publication.',
'Draft coding-lab item. Validate biological accuracy, expected output, code portability, mark allocation, accessibility and delivery conditions before approval.',
'unclassified',
'single_item',
'mixed',
4,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
),
(
'bioinf-ug-101-assessment-lab-q08',
'Detecting pseudoreplication from sample metadata',
$prompt8$
You receive the following simplified metadata:

```text
library_id,biological_sample,treatment
L1,S1,control
L2,S1,control
L3,S1,control
L4,S2,treated
L5,S3,treated
L6,S4,treated
```

Write code that counts:

1. the number of sequencing libraries per treatment,
2. the number of **unique biological samples** per treatment.

Then explain why treating all six libraries as six independent biological replicates would be incorrect.
$prompt8$,
'code',
5,
'evaluate',
20,
5,
'draft',
'MAT BIOINF-UG-101 Assessment Architecture v1 · original canonical item for Molecular Sequence Interpretation Lab. Human academic review required before approval/publication.',
'Draft coding-lab item. Validate biological accuracy, expected output, code portability, mark allocation, accessibility and delivery conditions before approval.',
'unclassified',
'single_item',
'mixed',
5,
1,
null,
'MAT BIOINF-UG-101 Assessment Standard v1'
);

with hints(question_slug,hint_text,hint_level,sort_order) as (
  values
('bioinf-ug-101-assessment-lab-q01','Separate base complementation from reversing strand orientation.',1,10),
('bioinf-ug-101-assessment-lab-q01','GC percentage is 100 × (G + C) / sequence length.',2,20),
('bioinf-ug-101-assessment-lab-q02','The RNA transcript is complementary to the template strand and is synthesised 5''→3''.',1,10),
('bioinf-ug-101-assessment-lab-q02','Use U rather than T in RNA; UAA, UAG and UGA are stop codons.',2,20),
('bioinf-ug-101-assessment-lab-q03','Compare the length of E2 with a multiple of three.',1,10),
('bioinf-ug-101-assessment-lab-q03','If the skipped exon length is divisible by three, downstream codon phase is preserved in this simplified example.',2,20),
('bioinf-ug-101-assessment-lab-q04','For each frame, iterate through codons rather than scanning arbitrary nucleotide triplets.',1,10),
('bioinf-ug-101-assessment-lab-q04','Once an ATG is found, search downstream in the same frame for the first stop codon.',2,20),
('bioinf-ug-101-assessment-lab-q05','Use the remainder after division by three.',1,10),
('bioinf-ug-101-assessment-lab-q05','Frame preservation says nothing about which amino acids were added or removed or where the change occurs.',2,20),
('bioinf-ug-101-assessment-lab-q06','Use exact substring matching and allow more than one occurrence.',1,10),
('bioinf-ug-101-assessment-lab-q06','Short motifs can occur by chance and may not be accessible in the folded protein.',2,20),
('bioinf-ug-101-assessment-lab-q07','Rearrange to $P_e=10^{-Q/10}$.',1,10),
('bioinf-ug-101-assessment-lab-q07','Percent error is 100 × probability.',2,20),
('bioinf-ug-101-assessment-lab-q08','Count rows for libraries, but count unique `biological_sample` values for biological replication.',1,10),
('bioinf-ug-101-assessment-lab-q08','Three libraries from S1 are repeated measurements/preparations from one biological sample.',2,20)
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
  $labq01a$
Reverse complement: GCTAACGTTACGGCAT. GC content: 50%.
$labq01a$,
  $labq01b$
One valid Python solution is:

```python
seq = "ATGCCGTAACGTTAGC".upper()

valid = set(seq) <= set("ACGT")
if not valid:
    raise ValueError("Sequence contains non-ACGT symbols")

table = str.maketrans("ACGT", "TGCA")
reverse_complement = seq.translate(table)[::-1]
gc_percent = 100 * (seq.count("G") + seq.count("C")) / len(seq)

print(reverse_complement)
print(gc_percent)
```

Output:

```text
GCTAACGTTACGGCAT
50.0
```

Complementation changes each base to its pairing partner, whereas a reverse complement additionally reverses the sequence so that the new strand is written in the conventional 5'→3' direction.
$labq01b$,
  $labq01c$
5 marks: validation (1), correct complement logic (1), correct reversal/orientation (1), GC calculation (1), biological explanation (1). Equivalent correct R or other-language code earns full credit.
$labq01c$,
  $labq01d$
Returning only the complement without reversing; dividing GC count by the wrong sequence length; ignoring invalid symbols.
$labq01d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-lab-q01';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $labq02a$
mRNA: 5'-AUG GAA UUC UAA-3'. Peptide: Met-Glu-Phe.
$labq02a$,
  $labq02b$
A compact Python implementation is:

```python
template = "TACCTTAAGATT"  # given 3' -> 5'
dna_to_rna = str.maketrans({"A":"U", "T":"A", "C":"G", "G":"C"})
mrna = template.translate(dna_to_rna)

codons = [mrna[i:i+3] for i in range(0, len(mrna), 3)]

code = {
    "AUG":"Met",
    "GAA":"Glu",
    "UUC":"Phe",
    "UAA":"STOP",
    "UAG":"STOP",
    "UGA":"STOP",
}

peptide = []
for codon in codons:
    aa = code[codon]
    if aa == "STOP":
        break
    peptide.append(aa)

print(mrna)
print(codons)
print("-".join(peptide))
```

Output:

```text
AUGGAAUUCUAA
['AUG', 'GAA', 'UUC', 'UAA']
Met-Glu-Phe
```

Because the input is explicitly the template strand written 3'→5', direct complementary transcription produces the 5'→3' RNA sequence shown.
$labq02b$,
  $labq02c$
5 marks: correct mRNA (2), correct codon splitting (1), correct peptide (1), correct strand/orientation reasoning (1).
$labq02c$,
  $labq02d$
Treating the template as the coding strand; using T in the RNA output; translating through the stop codon.
$labq02d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-lab-q02';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $labq03a$
Isoform A CDS: ATGGCTGAAACCTTCTAA. Isoform B CDS: ATGGCTTTCTAA. E2 has 6 nt, so skipping it preserves the reading frame.
$labq03a$,
  $labq03b$
For example:

```python
E1 = "ATGGCT"
E2 = "GAAACC"
E3 = "TTCTAA"

iso_A = E1 + E2 + E3
iso_B = E1 + E3

def to_mrna(dna):
    return dna.replace("T", "U")

def codons(seq):
    return [seq[i:i+3] for i in range(0, len(seq), 3)]

print(iso_A, to_mrna(iso_A), codons(to_mrna(iso_A)))
print(iso_B, to_mrna(iso_B), codons(to_mrna(iso_B)))
print(len(E2), len(E2) % 3)
```

The skipped exon E2 is 6 nucleotides long:

$$
6 \bmod 3 = 0.
$$

Therefore removal of E2 does not alter the downstream reading-frame phase in this simplified transcript. This does not by itself prove that both isoforms produce stable functional proteins.
$labq03b$,
  $labq03c$
5 marks: correct construction of both isoforms (2), correct RNA/codon handling (1), correct modulo-3 test (1), correct biological interpretation (1).
$labq03c$,
  $labq03d$
Deleting exon sequence from genomic DNA rather than constructing mature transcript isoforms; assuming frame preservation proves functional protein production.
$labq03d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-lab-q03';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $labq04a$
One qualifying forward ORF begins at index 2 in frame 2 and ends at the in-frame TAG: ATGAAACCCGGGTAG.
$labq04a$,
  $labq04b$
One valid Python approach is:

```python
seq = "AAATGAAACCCGGGTAGATGTTTTAA"
stops = {"TAA", "TAG", "TGA"}

orfs = []

for frame in range(3):
    codon_positions = list(range(frame, len(seq) - 2, 3))

    for idx_pos, start in enumerate(codon_positions):
        if seq[start:start+3] != "ATG":
            continue

        for stop_start in codon_positions[idx_pos + 1:]:
            codon = seq[stop_start:stop_start+3]
            if codon in stops:
                if stop_start > start + 3:
                    orfs.append({
                        "frame": frame,
                        "start": start,
                        "stop": codon,
                        "sequence": seq[start:stop_start+3],
                    })
                break

print(orfs)
```

For this sequence, the qualifying ORF is:

```text
frame = 2
start = 2
stop = TAG
sequence = ATGAAACCCGGGTAG
```

An ORF is a sequence-defined candidate. Biological CDS annotation additionally needs evidence such as transcription, conserved coding signal, translation/ribosome evidence, appropriate gene structure, or protein evidence.
$labq04b$,
  $labq04c$
5 marks: frame-aware iteration (1), start detection (1), first in-frame stop logic (1), correct reported ORF (1), ORF-versus-CDS interpretation (1).
$labq04c$,
  $labq04d$
Scanning stops outside the same reading frame; reporting every ATG-to-stop combination instead of the first in-frame stop; equating ORF with proven gene.
$labq04d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-lab-q04';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $labq05a$
1 nt: frameshifting; 3 nt: frame-preserving; 5 nt: frameshifting; 6 nt: frame-preserving; 9 nt: frame-preserving.
$labq05a$,
  $labq05b$
For example:

```python
def frame_effect(length_nt):
    if length_nt % 3 == 0:
        return "frame-preserving"
    return "frameshifting"

for n in [1, 3, 5, 6, 9]:
    print(n, frame_effect(n))
```

Output:

```text
1 frameshifting
3 frame-preserving
5 frameshifting
6 frame-preserving
9 frame-preserving
```

A frame-preserving indel can still remove or insert important amino acids, disrupt an active site, alter a domain boundary, change a localisation signal, or destabilise protein structure. 'In-frame' therefore describes codon phase, not biological harmlessness.
$labq05b$,
  $labq05c$
5 marks: correct function/logic (2), all five classifications correct (1), correct modulo-3 reasoning (1), functional-effect caveat (1).
$labq05c$,
  $labq05d$
Calling every insertion/deletion a frameshift; assuming in-frame variants are benign.
$labq05d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-lab-q05';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $labq06a$
The motif starts at positions 2 and 8. Short motif matches may occur by chance and require structural, evolutionary and experimental context before functional inference.
$labq06a$,
  $labq06b$
One solution is:

```python
protein = "MARGDTTKRGDSVV"
motif = "RGD"

positions = [
    i for i in range(len(protein) - len(motif) + 1)
    if protein[i:i+len(motif)] == motif
]

print(positions)
```

Output:

```text
[2, 8]
```

A short motif can occur by chance and may be buried or otherwise inaccessible in the folded protein. Stronger functional inference comes from broader conservation, domain architecture, structural context, interaction data or direct experimental validation.
$labq06b$,
  $labq06c$
5 marks: correct scanning code (2), positions 2 and 8 (1), chance/context limitation (1), stronger evidence concept (1).
$labq06c$,
  $labq06d$
Returning only the first match; treating a three-residue match as proof of function.
$labq06d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-lab-q06';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $labq07a$
Q10: 0.1 = 10%; Q20: 0.01 = 1%; Q30: 0.001 = 0.1%; Q40: 0.0001 = 0.01%.
$labq07a$,
  $labq07b$
For example:

```python
scores = [10, 20, 30, 40]

for Q in scores:
    p_error = 10 ** (-Q / 10)
    print(Q, p_error, 100 * p_error)
```

Output:

```text
10 0.1    10.0
20 0.01   1.0
30 0.001  0.1
40 0.0001 0.01
```

Q30 corresponds to an estimated error probability of

$$
10^{-3}=0.001,
$$

or 0.1% per base call under the quality model. It is a probabilistic estimate, not a guarantee that exactly one in every thousand Q30 bases must be wrong.
$labq07b$,
  $labq07c$
5 marks: correct formula/code (2), all four probabilities/percentages (2), probabilistic interpretation of Q30 (1).
$labq07c$,
  $labq07d$
Using $10^{-Q}$; interpreting Q30 as 30% error; treating quality values as deterministic outcomes.
$labq07d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-lab-q07';

insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select
  q.id,
  $labq08a$
Control: 3 libraries but 1 biological sample. Treated: 3 libraries and 3 biological samples. The six libraries are not six independent biological replicates because L1-L3 all derive from S1.
$labq08a$,
  $labq08b$
A pandas example is:

```python
import pandas as pd
from io import StringIO

text = '''library_id,biological_sample,treatment
L1,S1,control
L2,S1,control
L3,S1,control
L4,S2,treated
L5,S3,treated
L6,S4,treated
'''

df = pd.read_csv(StringIO(text))

library_counts = df.groupby("treatment").size()
bio_counts = df.groupby("treatment")["biological_sample"].nunique()

print(library_counts)
print(bio_counts)
```

The result is:

```text
control: 3 libraries, 1 unique biological sample
treated: 3 libraries, 3 unique biological samples
```

Libraries L1-L3 are technical or repeated library-level observations from the same biological sample S1. Counting them as three independent control organisms/cultures would inflate the apparent biological sample size and create pseudoreplication.
$labq08b$,
  $labq08c$
5 marks: library counts (1), unique biological-sample counts (1), reproducible grouping code (1), identification of L1-L3 dependence (1), pseudoreplication interpretation (1).
$labq08c$,
  $labq08d$
Using number of FASTQ/library rows as biological sample size; failing to count unique sample identifiers.
$labq08d$
from public.academic_questions q
where q.slug='bioinf-ug-101-assessment-lab-q08';

with mapping(question_slug,section_label,marks_override,sort_order) as (
  values
('bioinf-ug-101-assessment-lab-q01','Sequence orientation',5,10),
('bioinf-ug-101-assessment-lab-q02','Transcription & translation',5,20),
('bioinf-ug-101-assessment-lab-q03','RNA processing',5,30),
('bioinf-ug-101-assessment-lab-q04','Reading frames & ORFs',5,40),
('bioinf-ug-101-assessment-lab-q05','Variant interpretation',5,50),
('bioinf-ug-101-assessment-lab-q06','Motifs & evidence',5,60),
('bioinf-ug-101-assessment-lab-q07','Sequencing quality',5,70),
('bioinf-ug-101-assessment-lab-q08','Experimental sequence data',5,80)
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
  on a.title='Molecular Sequence Interpretation Lab'
 and a.assessment_type='coding_lab'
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
  v_non_code integer;
begin
  select a.id into v_assessment_id
  from public.academic_course_assessments a
  join public.academic_courses c on c.id=a.course_id
  where c.id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and c.code='BIOINF-UG-101'
    and a.title='Molecular Sequence Interpretation Lab'
    and a.assessment_type='coding_lab';

  select count(*), coalesce(sum(marks),0), coalesce(sum(estimated_minutes),0)
  into v_questions,v_marks,v_minutes
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-lab-q%';

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'bioinf-ug-101-assessment-lab-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'bioinf-ug-101-assessment-lab-q%';

  select count(*) into v_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_non_draft
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-lab-q%'
    and lifecycle_status<>'draft';

  select count(*) into v_non_code
  from public.academic_questions
  where slug like 'bioinf-ug-101-assessment-lab-q%'
    and question_type<>'code';

  if v_questions<>8
     or v_marks<>40
     or v_minutes<>150
     or v_hints<>16
     or v_solutions<>8
     or v_mappings<>8
     or v_non_draft<>0
     or v_non_code<>0
  then
    raise exception
      'BIOINF Assessment 04 verification failed: questions=%, marks=%, minutes=%, hints=%, solutions=%, mappings=%, non_draft=%, non_code=%',
      v_questions,v_marks,v_minutes,v_hints,v_solutions,v_mappings,v_non_draft,v_non_code;
  end if;

  select coalesce(sum(marks_override),0)
  into v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_marks<>40 then
    raise exception 'BIOINF Assessment 04 mapped marks must equal 40; got %',v_marks;
  end if;
end;
$verify$;

commit;
