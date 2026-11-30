-- ============================================================
-- BIOINF-UG-101
-- M01 · Molecular Foundations of Life
-- Scholarly Teaching Pack v1
--
-- 5 lessons
-- 80 scholarly sections
-- 50 teaching-intelligence records
-- 8 responsive teaching visuals stored in public assets
--
-- Lifecycle remains draft.
-- No delivery target is enabled.
-- No approval or publication occurs here.
-- ============================================================

begin;

do $preflight$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
begin

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and m.module_key='M01';

  if v_lessons <> 5 then
    raise exception
      'BIOINF M01 expected 5 lesson shells, found %',
      v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and m.module_key='M01';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and m.module_key='M01';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'BIOINF M01 requires empty content shell. sections=%, TI=%',
      v_sections,
      v_ti;
  end if;

end;
$preflight$;

insert into public.academic_lesson_sections
(
  lesson_id, section_key, title, section_type, body, lifecycle_status, sort_order
)
values
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s01', 'Orientation & Why This Matters', 'theory', '## Learning orientation

Molecular biology asks how biological information is physically stored, copied, expressed, regulated and altered. Bioinformatics adds computational representations and methods, but those methods only make sense when the underlying biological object is understood.

This lesson is deliberately taught as a **bioinformatics foundation**, not as
descriptive biology in isolation. The goal is to understand the biological
object well enough that a later computational representation can be interpreted
correctly.

### Why this matters

Computational analysis operates on abstractions such as nucleotide strings, amino-acid strings, genomic coordinates, feature annotations, expression matrices and metadata. Interpretation requires mapping each abstraction back to the molecule, experiment and biological question.

By the end of this lesson, a learner should be able to explain the major
biological relationships in their own words, identify what an experimental
measurement actually represents, and distinguish the underlying biological
system from the data structure used to encode it.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s02', 'Core Biological Framework', 'theory', '## Core framework

Molecular biology asks how biological information is physically stored, copied, expressed, regulated and altered. Bioinformatics adds computational representations and methods, but those methods only make sense when the underlying biological object is understood.

A useful scientific model must simplify reality without erasing distinctions
that become important later. Molecular biology therefore uses conceptual levels:
molecules, molecular complexes, cellular compartments, cells, tissues and
organisms. Bioinformatics often moves between these levels by reducing a
biological system to measurable features.

Biological information is embodied in physical molecules, molecular interactions and cellular states. A sequence file is therefore a representation of a biological object rather than the object itself.

The important habit is to ask three questions whenever a new dataset appears:

1. **What biological entity exists in the specimen?**
2. **What did the experiment actually measure?**
3. **How has that measurement been represented computationally?**

Many interpretation errors occur because one of these levels is silently
substituted for another.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s03', 'Essential Terminology', 'theory', '## Essential terminology

        Precision of language matters because many bioinformatics errors begin as
        biological vocabulary errors.

        - **molecular biology** — a term that must be interpreted in the biological context of this lesson.
- **bioinformatics** — a term that must be interpreted in the biological context of this lesson.
- **computational biology** — a term that must be interpreted in the biological context of this lesson.
- **biological information** — a term that must be interpreted in the biological context of this lesson.
- **sequence** — a term that must be interpreted in the biological context of this lesson.
- **annotation** — a term that must be interpreted in the biological context of this lesson.
- **measurement** — a term that must be interpreted in the biological context of this lesson.
- **representation** — a term that must be interpreted in the biological context of this lesson.

        These terms should not be memorised as disconnected definitions. For each term,
        the learner should be able to answer:

        - What physical object or process does it describe?
        - At what biological level does it operate?
        - What evidence could be used to observe it?
        - How might it appear in a computational dataset?

        **Vocabulary set:** **molecular biology**, **bioinformatics**, **computational biology**, **biological information**, **sequence**, **annotation**, **measurement**, **representation**', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s04', 'Mechanistic Foundations I', 'theory', '## Mechanistic foundations: first layer

Biological information is embodied in physical molecules, molecular interactions and cellular states. A sequence file is therefore a representation of a biological object rather than the object itself.

Mechanistic reasoning asks **how one state leads to another**. Instead of saying
that a molecule "causes" an outcome without explanation, identify the relevant
structure, interaction, directionality, localisation or transformation.

A strong mechanistic explanation normally has the form:

**initial state → molecular interaction or process → changed state → biological consequence**

This causal chain becomes especially important in computational biology, where
statistical association may be observed before the underlying mechanism is known.
Bioinformatics can reveal patterns, but biological mechanism determines whether
a proposed interpretation is plausible.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s05', 'Mechanistic Foundations II', 'theory', '## Mechanistic foundations: context and constraints

Biological processes do not occur in isolation. Molecular concentration,
cellular compartment, neighbouring molecules, temperature, chemical environment,
regulatory state and time can all influence what happens.

Biological information is embodied in physical molecules, molecular interactions and cellular states. A sequence file is therefore a representation of a biological object rather than the object itself.

The same molecular component may therefore behave differently in different
contexts. This is one reason a sequence alone is often insufficient to predict
biological behaviour completely.

### Mechanistic discipline

When reasoning about a biological process:

- state the molecular actors;
- specify their location;
- identify the relevant interaction;
- preserve directionality where it matters;
- distinguish necessary conditions from sufficient conditions;
- avoid implying certainty where the evidence supports only a tendency.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s06', 'Structure–Function Reasoning', 'theory', '## Structure and function

Molecular biology repeatedly uses one central principle:

> Biological function is constrained by physical structure, but structure acts
> within a larger cellular and regulatory context.

Molecular biology asks how biological information is physically stored, copied, expressed, regulated and altered. Bioinformatics adds computational representations and methods, but those methods only make sense when the underlying biological object is understood.

A structural feature may determine which molecules can interact, which reactions
are chemically possible, where a molecule can localise, or how stable a molecular
complex becomes.

This is why bioinformatics frequently compares sequences and annotations:
sequence can preserve clues about structure and function. However, similarity of
sequence should not be treated as proof of identical biological function.
Experimental context and evolutionary history remain important.', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s07', 'Quantitative & Comparative Reasoning', 'theory', '## Quantitative and comparative reasoning

Even before formal statistical modelling, molecular biology involves quantitative
reasoning.

Useful questions include:

- Is a feature present or absent?
- How many copies are present?
- What proportion of a sequence has a particular composition?
- Which direction does a molecular process proceed?
- How large is a molecular or cellular compartment relative to another?
- How does one condition compare with another?

Computational analysis operates on abstractions such as nucleotide strings, amino-acid strings, genomic coordinates, feature annotations, expression matrices and metadata. Interpretation requires mapping each abstraction back to the molecule, experiment and biological question.

The objective at this stage is not to introduce advanced statistical machinery.
It is to make learners comfortable converting biological statements into
explicit, testable comparisons that can later become computational variables.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s08', 'From Biology to Computational Representation', 'theory', '## From biology to computational representation

Computational analysis operates on abstractions such as nucleotide strings, amino-acid strings, genomic coordinates, feature annotations, expression matrices and metadata. Interpretation requires mapping each abstraction back to the molecule, experiment and biological question.

Computational representations are deliberately selective. A nucleotide sequence
can preserve base identity and order while omitting chromatin state, molecular
modifications, cellular localisation and many experimental details.

Therefore:

**representation ≠ complete biological state**

A good bioinformatician continually asks what information was retained and what
information was discarded during measurement and encoding.

Common representations encountered later in the programme include:

- sequence strings;
- genomic coordinates;
- transcript identifiers;
- protein identifiers;
- feature annotations;
- count matrices;
- variant records;
- experimental metadata.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s09', 'Experimental Evidence & Measurement', 'theory', '## Experimental evidence and measurement

Biological knowledge comes from observations made through experimental systems.
Every measurement has a target, a protocol, a detection process and limitations.

Computational analysis operates on abstractions such as nucleotide strings, amino-acid strings, genomic coordinates, feature annotations, expression matrices and metadata. Interpretation requires mapping each abstraction back to the molecule, experiment and biological question.

The distinction between **biological state** and **measured signal** is essential.
A measured value may depend on sampling, extraction, amplification, instrument
behaviour, data processing and normalisation in addition to the underlying biology.

A rigorous interpretation therefore asks:

1. What was sampled?
2. What molecule or property was measured?
3. What transformation occurred before the value was recorded?
4. What sources of variation could influence the measurement?
5. Which biological conclusion is justified by that evidence?', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s10', 'Visual Synthesis', 'orientation', '## Visual synthesis

        The diagrams below organise the major biological relationships in this lesson.
        They should be used actively: trace the direction of information or material,
        identify the biological level represented by each element, and explain what
        changes when moving from one component to another.

        ![Biological information hierarchy from organism to molecular data](/academic/bioinf-ug-101/m01/biological-information-hierarchy.svg)

![Expanded molecular information-flow map](/academic/bioinf-ug-101/m01/expanded-information-flow.svg)

        ### Reading the visual critically

        A diagram is a model. It emphasises selected relationships and necessarily omits
        others. The learner should therefore be able to state both **what the diagram
        communicates** and **what biological complexity it leaves out**.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s11', 'Worked Biological Reasoning I', 'worked_example', '## Worked biological reasoning I

**Scenario**

A genomic FASTA record contains a nucleotide representation. It does not by itself tell us which bases are transcribed, which transcript isoform is used, or whether a protein is produced.

### Reasoning sequence

1. Identify the biological entity being discussed.
2. Identify the physical or molecular process involved.
3. Distinguish what is directly observed from what is inferred.
4. Ask what additional evidence would strengthen the interpretation.
5. Translate the biological object into the kind of computational representation
   that might be encountered later.

The value of this exercise is not the final sentence alone. The important skill
is making each inferential step explicit.', 'draft', 110),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s12', 'Worked Biological Reasoning II', 'worked_example', '## Worked biological reasoning II

**Scenario**

A measured increase in RNA abundance is evidence about a transcript population under a specific experimental design; it is not automatically evidence of an equivalent change in protein abundance.

### Interpretation

This scenario illustrates why biological conclusions cannot be obtained simply
by reading a label from a dataset. The observed data must be connected to an
underlying molecular mechanism and experimental context.

A defensible explanation should distinguish:

- the molecular object;
- the process affecting it;
- the measurement;
- the computational representation;
- the biological conclusion.

This distinction will become increasingly important in genomics and
transcriptomics, where thousands or millions of measurements may be processed
simultaneously.', 'draft', 120),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s13', 'Misconception Clinic', 'misconception', '## Misconception clinic

        The following shortcuts should be actively corrected:

        - **Incorrect shortcut:** Treating a database record as if it were the biological molecule itself.
- **Incorrect shortcut:** Assuming DNA, RNA and protein always form a simple one-directional chain.
- **Incorrect shortcut:** Confusing computational similarity with biological equivalence.

        A misconception is important not merely because a definition is technically
        inaccurate. It matters because the error propagates into later reasoning.

        When correcting a misconception, replace the incorrect statement with a more
        precise causal or structural explanation rather than simply labelling it wrong.', 'draft', 130),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s14', 'Bioinformatics Bridge', 'theory', '## Bioinformatics bridge

Computational analysis operates on abstractions such as nucleotide strings, amino-acid strings, genomic coordinates, feature annotations, expression matrices and metadata. Interpretation requires mapping each abstraction back to the molecule, experiment and biological question.

This lesson therefore supplies biological assumptions that later computational
methods will depend on.

When a computational method treats a molecule as a sequence, feature or numerical
value, the learner should still remember:

- where the biological object exists;
- how it was generated;
- how it was measured;
- which biological properties are represented;
- which properties are absent from the computational abstraction.

This habit is what separates **biologically informed computation** from purely
mechanical data processing.', 'draft', 140),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s15', 'Mastery Practice', 'orientation', '## Mastery practice

        Answer each question without looking back at the lesson first.

        1. What biological object is represented by a nucleotide sequence?
2. Why must metadata accompany many molecular datasets?
3. How can the same DNA sequence participate in different cellular states?

        ### Higher-order task

        Choose one molecular concept from this lesson and explain it at three levels:

        1. to a first-year biology student;
        2. to a programmer who has never studied molecular biology;
        3. to a bioinformatics student who must analyse data representing that concept.

        A strong answer should become more technically precise at each level without
        changing the underlying biology.', 'draft', 150),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'bioinf-ug-101-l01-s16', 'Synthesis & Forward Link', 'orientation', '## Synthesis

Molecular biology asks how biological information is physically stored, copied, expressed, regulated and altered. Bioinformatics adds computational representations and methods, but those methods only make sense when the underlying biological object is understood.

The main conceptual chain is:

**biological entity → molecular mechanism → experimental observation → computational representation → biological interpretation**

The lesson should be considered mastered only when the learner can move in both
directions along this chain.

### Forward link

The next lesson builds on these foundations rather than replacing them.
Molecular bioinformatics is cumulative: later sequence, genomic and transcriptomic
methods assume that the learner can continually reconnect symbols and measurements
to physical biological systems.', 'draft', 160),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s01', 'Orientation & Why This Matters', 'theory', '## Learning orientation

Cells provide the physical context in which genomes are replicated, genes are expressed and proteins act. Molecular observations cannot be interpreted correctly without understanding cellular organisation.

This lesson is deliberately taught as a **bioinformatics foundation**, not as
descriptive biology in isolation. The goal is to understand the biological
object well enough that a later computational representation can be interpreted
correctly.

### Why this matters

Cell type, subcellular localisation and sample composition are important metadata because a sequence or abundance measurement may have very different meanings in different cellular contexts.

By the end of this lesson, a learner should be able to explain the major
biological relationships in their own words, identify what an experimental
measurement actually represents, and distinguish the underlying biological
system from the data structure used to encode it.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s02', 'Core Biological Framework', 'theory', '## Core framework

Cells provide the physical context in which genomes are replicated, genes are expressed and proteins act. Molecular observations cannot be interpreted correctly without understanding cellular organisation.

A useful scientific model must simplify reality without erasing distinctions
that become important later. Molecular biology therefore uses conceptual levels:
molecules, molecular complexes, cellular compartments, cells, tissues and
organisms. Bioinformatics often moves between these levels by reducing a
biological system to measurable features.

Compartmentalisation separates biochemical processes, concentrates molecules, creates specialised environments and permits regulation through transport between compartments.

The important habit is to ask three questions whenever a new dataset appears:

1. **What biological entity exists in the specimen?**
2. **What did the experiment actually measure?**
3. **How has that measurement been represented computationally?**

Many interpretation errors occur because one of these levels is silently
substituted for another.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s03', 'Essential Terminology', 'theory', '## Essential terminology

        Precision of language matters because many bioinformatics errors begin as
        biological vocabulary errors.

        - **prokaryote** — a term that must be interpreted in the biological context of this lesson.
- **eukaryote** — a term that must be interpreted in the biological context of this lesson.
- **cytoplasm** — a term that must be interpreted in the biological context of this lesson.
- **nucleus** — a term that must be interpreted in the biological context of this lesson.
- **mitochondrion** — a term that must be interpreted in the biological context of this lesson.
- **ribosome** — a term that must be interpreted in the biological context of this lesson.
- **membrane** — a term that must be interpreted in the biological context of this lesson.
- **organelle** — a term that must be interpreted in the biological context of this lesson.

        These terms should not be memorised as disconnected definitions. For each term,
        the learner should be able to answer:

        - What physical object or process does it describe?
        - At what biological level does it operate?
        - What evidence could be used to observe it?
        - How might it appear in a computational dataset?

        **Vocabulary set:** **prokaryote**, **eukaryote**, **cytoplasm**, **nucleus**, **mitochondrion**, **ribosome**, **membrane**, **organelle**', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s04', 'Mechanistic Foundations I', 'theory', '## Mechanistic foundations: first layer

Compartmentalisation separates biochemical processes, concentrates molecules, creates specialised environments and permits regulation through transport between compartments.

Mechanistic reasoning asks **how one state leads to another**. Instead of saying
that a molecule "causes" an outcome without explanation, identify the relevant
structure, interaction, directionality, localisation or transformation.

A strong mechanistic explanation normally has the form:

**initial state → molecular interaction or process → changed state → biological consequence**

This causal chain becomes especially important in computational biology, where
statistical association may be observed before the underlying mechanism is known.
Bioinformatics can reveal patterns, but biological mechanism determines whether
a proposed interpretation is plausible.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s05', 'Mechanistic Foundations II', 'theory', '## Mechanistic foundations: context and constraints

Biological processes do not occur in isolation. Molecular concentration,
cellular compartment, neighbouring molecules, temperature, chemical environment,
regulatory state and time can all influence what happens.

Compartmentalisation separates biochemical processes, concentrates molecules, creates specialised environments and permits regulation through transport between compartments.

The same molecular component may therefore behave differently in different
contexts. This is one reason a sequence alone is often insufficient to predict
biological behaviour completely.

### Mechanistic discipline

When reasoning about a biological process:

- state the molecular actors;
- specify their location;
- identify the relevant interaction;
- preserve directionality where it matters;
- distinguish necessary conditions from sufficient conditions;
- avoid implying certainty where the evidence supports only a tendency.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s06', 'Structure–Function Reasoning', 'theory', '## Structure and function

Molecular biology repeatedly uses one central principle:

> Biological function is constrained by physical structure, but structure acts
> within a larger cellular and regulatory context.

Cells provide the physical context in which genomes are replicated, genes are expressed and proteins act. Molecular observations cannot be interpreted correctly without understanding cellular organisation.

A structural feature may determine which molecules can interact, which reactions
are chemically possible, where a molecule can localise, or how stable a molecular
complex becomes.

This is why bioinformatics frequently compares sequences and annotations:
sequence can preserve clues about structure and function. However, similarity of
sequence should not be treated as proof of identical biological function.
Experimental context and evolutionary history remain important.', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s07', 'Quantitative & Comparative Reasoning', 'theory', '## Quantitative and comparative reasoning

Even before formal statistical modelling, molecular biology involves quantitative
reasoning.

Useful questions include:

- Is a feature present or absent?
- How many copies are present?
- What proportion of a sequence has a particular composition?
- Which direction does a molecular process proceed?
- How large is a molecular or cellular compartment relative to another?
- How does one condition compare with another?

Cell type, subcellular localisation and sample composition are important metadata because a sequence or abundance measurement may have very different meanings in different cellular contexts.

The objective at this stage is not to introduce advanced statistical machinery.
It is to make learners comfortable converting biological statements into
explicit, testable comparisons that can later become computational variables.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s08', 'From Biology to Computational Representation', 'theory', '## From biology to computational representation

Cell type, subcellular localisation and sample composition are important metadata because a sequence or abundance measurement may have very different meanings in different cellular contexts.

Computational representations are deliberately selective. A nucleotide sequence
can preserve base identity and order while omitting chromatin state, molecular
modifications, cellular localisation and many experimental details.

Therefore:

**representation ≠ complete biological state**

A good bioinformatician continually asks what information was retained and what
information was discarded during measurement and encoding.

Common representations encountered later in the programme include:

- sequence strings;
- genomic coordinates;
- transcript identifiers;
- protein identifiers;
- feature annotations;
- count matrices;
- variant records;
- experimental metadata.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s09', 'Experimental Evidence & Measurement', 'theory', '## Experimental evidence and measurement

Biological knowledge comes from observations made through experimental systems.
Every measurement has a target, a protocol, a detection process and limitations.

Cell type, subcellular localisation and sample composition are important metadata because a sequence or abundance measurement may have very different meanings in different cellular contexts.

The distinction between **biological state** and **measured signal** is essential.
A measured value may depend on sampling, extraction, amplification, instrument
behaviour, data processing and normalisation in addition to the underlying biology.

A rigorous interpretation therefore asks:

1. What was sampled?
2. What molecule or property was measured?
3. What transformation occurred before the value was recorded?
4. What sources of variation could influence the measurement?
5. Which biological conclusion is justified by that evidence?', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s10', 'Visual Synthesis', 'orientation', '## Visual synthesis

        The diagrams below organise the major biological relationships in this lesson.
        They should be used actively: trace the direction of information or material,
        identify the biological level represented by each element, and explain what
        changes when moving from one component to another.

        ![Comparison of prokaryotic and eukaryotic cellular organisation](/academic/bioinf-ug-101/m01/prokaryotic-vs-eukaryotic-cell.svg)

![Organelle and molecular-function map](/academic/bioinf-ug-101/m01/organelle-function-map.svg)

        ### Reading the visual critically

        A diagram is a model. It emphasises selected relationships and necessarily omits
        others. The learner should therefore be able to state both **what the diagram
        communicates** and **what biological complexity it leaves out**.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s11', 'Worked Biological Reasoning I', 'worked_example', '## Worked biological reasoning I

**Scenario**

A nuclear-encoded messenger RNA is transcribed in the nucleus but translated in the cytoplasm, so transport is part of the biological information pathway.

### Reasoning sequence

1. Identify the biological entity being discussed.
2. Identify the physical or molecular process involved.
3. Distinguish what is directly observed from what is inferred.
4. Ask what additional evidence would strengthen the interpretation.
5. Translate the biological object into the kind of computational representation
   that might be encountered later.

The value of this exercise is not the final sentence alone. The important skill
is making each inferential step explicit.', 'draft', 110),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s12', 'Worked Biological Reasoning II', 'worked_example', '## Worked biological reasoning II

**Scenario**

Mitochondria contain their own genomes. A DNA sequencing experiment can therefore contain reads from both nuclear and mitochondrial DNA.

### Interpretation

This scenario illustrates why biological conclusions cannot be obtained simply
by reading a label from a dataset. The observed data must be connected to an
underlying molecular mechanism and experimental context.

A defensible explanation should distinguish:

- the molecular object;
- the process affecting it;
- the measurement;
- the computational representation;
- the biological conclusion.

This distinction will become increasingly important in genomics and
transcriptomics, where thousands or millions of measurements may be processed
simultaneously.', 'draft', 120),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s13', 'Misconception Clinic', 'misconception', '## Misconception clinic

        The following shortcuts should be actively corrected:

        - **Incorrect shortcut:** Assuming every cell contains the same organelles.
- **Incorrect shortcut:** Treating prokaryotic cells as merely simplified eukaryotic cells.
- **Incorrect shortcut:** Ignoring subcellular localisation when interpreting molecular function.

        A misconception is important not merely because a definition is technically
        inaccurate. It matters because the error propagates into later reasoning.

        When correcting a misconception, replace the incorrect statement with a more
        precise causal or structural explanation rather than simply labelling it wrong.', 'draft', 130),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s14', 'Bioinformatics Bridge', 'theory', '## Bioinformatics bridge

Cell type, subcellular localisation and sample composition are important metadata because a sequence or abundance measurement may have very different meanings in different cellular contexts.

This lesson therefore supplies biological assumptions that later computational
methods will depend on.

When a computational method treats a molecule as a sequence, feature or numerical
value, the learner should still remember:

- where the biological object exists;
- how it was generated;
- how it was measured;
- which biological properties are represented;
- which properties are absent from the computational abstraction.

This habit is what separates **biologically informed computation** from purely
mechanical data processing.', 'draft', 140),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s15', 'Mastery Practice', 'orientation', '## Mastery practice

        Answer each question without looking back at the lesson first.

        1. Why does cellular compartmentalisation matter for gene expression?
2. How do prokaryotic and eukaryotic genome locations differ?
3. Why might mitochondrial sequences appear in a genomic dataset?

        ### Higher-order task

        Choose one molecular concept from this lesson and explain it at three levels:

        1. to a first-year biology student;
        2. to a programmer who has never studied molecular biology;
        3. to a bioinformatics student who must analyse data representing that concept.

        A strong answer should become more technically precise at each level without
        changing the underlying biology.', 'draft', 150),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'bioinf-ug-101-l02-s16', 'Synthesis & Forward Link', 'orientation', '## Synthesis

Cells provide the physical context in which genomes are replicated, genes are expressed and proteins act. Molecular observations cannot be interpreted correctly without understanding cellular organisation.

The main conceptual chain is:

**biological entity → molecular mechanism → experimental observation → computational representation → biological interpretation**

The lesson should be considered mastered only when the learner can move in both
directions along this chain.

### Forward link

The next lesson builds on these foundations rather than replacing them.
Molecular bioinformatics is cumulative: later sequence, genomic and transcriptomic
methods assume that the learner can continually reconnect symbols and measurements
to physical biological systems.', 'draft', 160),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s01', 'Orientation & Why This Matters', 'theory', '## Learning orientation

Biological structures emerge from chemical interactions. Covalent bonds provide durable molecular frameworks, whereas many reversible biological associations depend on numerous individually weaker non-covalent interactions.

This lesson is deliberately taught as a **bioinformatics foundation**, not as
descriptive biology in isolation. The goal is to understand the biological
object well enough that a later computational representation can be interpreted
correctly.

### Why this matters

Sequence-based analysis often infers biological properties indirectly from molecular chemistry. For example, nucleotide composition influences duplex stability, while amino-acid composition influences folding and interaction potential.

By the end of this lesson, a learner should be able to explain the major
biological relationships in their own words, identify what an experimental
measurement actually represents, and distinguish the underlying biological
system from the data structure used to encode it.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s02', 'Core Biological Framework', 'theory', '## Core framework

Biological structures emerge from chemical interactions. Covalent bonds provide durable molecular frameworks, whereas many reversible biological associations depend on numerous individually weaker non-covalent interactions.

A useful scientific model must simplify reality without erasing distinctions
that become important later. Molecular biology therefore uses conceptual levels:
molecules, molecular complexes, cellular compartments, cells, tissues and
organisms. Bioinformatics often moves between these levels by reducing a
biological system to measurable features.

Hydrogen bonding, electrostatic attraction, van der Waals interactions and hydrophobic effects collectively influence nucleic-acid structure, protein folding, molecular recognition and membrane organisation.

The important habit is to ask three questions whenever a new dataset appears:

1. **What biological entity exists in the specimen?**
2. **What did the experiment actually measure?**
3. **How has that measurement been represented computationally?**

Many interpretation errors occur because one of these levels is silently
substituted for another.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s03', 'Essential Terminology', 'theory', '## Essential terminology

        Precision of language matters because many bioinformatics errors begin as
        biological vocabulary errors.

        - **covalent bond** — a term that must be interpreted in the biological context of this lesson.
- **hydrogen bond** — a term that must be interpreted in the biological context of this lesson.
- **electrostatic interaction** — a term that must be interpreted in the biological context of this lesson.
- **hydrophobic effect** — a term that must be interpreted in the biological context of this lesson.
- **polarity** — a term that must be interpreted in the biological context of this lesson.
- **pH** — a term that must be interpreted in the biological context of this lesson.
- **free energy** — a term that must be interpreted in the biological context of this lesson.
- **molecular stability** — a term that must be interpreted in the biological context of this lesson.

        These terms should not be memorised as disconnected definitions. For each term,
        the learner should be able to answer:

        - What physical object or process does it describe?
        - At what biological level does it operate?
        - What evidence could be used to observe it?
        - How might it appear in a computational dataset?

        **Vocabulary set:** **covalent bond**, **hydrogen bond**, **electrostatic interaction**, **hydrophobic effect**, **polarity**, **pH**, **free energy**, **molecular stability**', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s04', 'Mechanistic Foundations I', 'theory', '## Mechanistic foundations: first layer

Hydrogen bonding, electrostatic attraction, van der Waals interactions and hydrophobic effects collectively influence nucleic-acid structure, protein folding, molecular recognition and membrane organisation.

Mechanistic reasoning asks **how one state leads to another**. Instead of saying
that a molecule "causes" an outcome without explanation, identify the relevant
structure, interaction, directionality, localisation or transformation.

A strong mechanistic explanation normally has the form:

**initial state → molecular interaction or process → changed state → biological consequence**

This causal chain becomes especially important in computational biology, where
statistical association may be observed before the underlying mechanism is known.
Bioinformatics can reveal patterns, but biological mechanism determines whether
a proposed interpretation is plausible.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s05', 'Mechanistic Foundations II', 'theory', '## Mechanistic foundations: context and constraints

Biological processes do not occur in isolation. Molecular concentration,
cellular compartment, neighbouring molecules, temperature, chemical environment,
regulatory state and time can all influence what happens.

Hydrogen bonding, electrostatic attraction, van der Waals interactions and hydrophobic effects collectively influence nucleic-acid structure, protein folding, molecular recognition and membrane organisation.

The same molecular component may therefore behave differently in different
contexts. This is one reason a sequence alone is often insufficient to predict
biological behaviour completely.

### Mechanistic discipline

When reasoning about a biological process:

- state the molecular actors;
- specify their location;
- identify the relevant interaction;
- preserve directionality where it matters;
- distinguish necessary conditions from sufficient conditions;
- avoid implying certainty where the evidence supports only a tendency.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s06', 'Structure–Function Reasoning', 'theory', '## Structure and function

Molecular biology repeatedly uses one central principle:

> Biological function is constrained by physical structure, but structure acts
> within a larger cellular and regulatory context.

Biological structures emerge from chemical interactions. Covalent bonds provide durable molecular frameworks, whereas many reversible biological associations depend on numerous individually weaker non-covalent interactions.

A structural feature may determine which molecules can interact, which reactions
are chemically possible, where a molecule can localise, or how stable a molecular
complex becomes.

This is why bioinformatics frequently compares sequences and annotations:
sequence can preserve clues about structure and function. However, similarity of
sequence should not be treated as proof of identical biological function.
Experimental context and evolutionary history remain important.', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s07', 'Quantitative & Comparative Reasoning', 'theory', '## Quantitative and comparative reasoning

Even before formal statistical modelling, molecular biology involves quantitative
reasoning.

Useful questions include:

- Is a feature present or absent?
- How many copies are present?
- What proportion of a sequence has a particular composition?
- Which direction does a molecular process proceed?
- How large is a molecular or cellular compartment relative to another?
- How does one condition compare with another?

Sequence-based analysis often infers biological properties indirectly from molecular chemistry. For example, nucleotide composition influences duplex stability, while amino-acid composition influences folding and interaction potential.

The objective at this stage is not to introduce advanced statistical machinery.
It is to make learners comfortable converting biological statements into
explicit, testable comparisons that can later become computational variables.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s08', 'From Biology to Computational Representation', 'theory', '## From biology to computational representation

Sequence-based analysis often infers biological properties indirectly from molecular chemistry. For example, nucleotide composition influences duplex stability, while amino-acid composition influences folding and interaction potential.

Computational representations are deliberately selective. A nucleotide sequence
can preserve base identity and order while omitting chromatin state, molecular
modifications, cellular localisation and many experimental details.

Therefore:

**representation ≠ complete biological state**

A good bioinformatician continually asks what information was retained and what
information was discarded during measurement and encoding.

Common representations encountered later in the programme include:

- sequence strings;
- genomic coordinates;
- transcript identifiers;
- protein identifiers;
- feature annotations;
- count matrices;
- variant records;
- experimental metadata.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s09', 'Experimental Evidence & Measurement', 'theory', '## Experimental evidence and measurement

Biological knowledge comes from observations made through experimental systems.
Every measurement has a target, a protocol, a detection process and limitations.

Sequence-based analysis often infers biological properties indirectly from molecular chemistry. For example, nucleotide composition influences duplex stability, while amino-acid composition influences folding and interaction potential.

The distinction between **biological state** and **measured signal** is essential.
A measured value may depend on sampling, extraction, amplification, instrument
behaviour, data processing and normalisation in addition to the underlying biology.

A rigorous interpretation therefore asks:

1. What was sampled?
2. What molecule or property was measured?
3. What transformation occurred before the value was recorded?
4. What sources of variation could influence the measurement?
5. Which biological conclusion is justified by that evidence?', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s10', 'Visual Synthesis', 'orientation', '## Visual synthesis

The diagrams below organise the major biological relationships in this lesson.
They should be used actively: trace the direction of information or material,
identify the biological level represented by each element, and explain what
changes when moving from one component to another.

![Hierarchy of major molecular interactions](/academic/bioinf-ug-101/m01/molecular-interaction-hierarchy.svg)

### Reading the visual critically

A diagram is a model. It emphasises selected relationships and necessarily omits
others. The learner should therefore be able to state both **what the diagram
communicates** and **what biological complexity it leaves out**.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s11', 'Worked Biological Reasoning I', 'worked_example', '## Worked biological reasoning I

**Scenario**

DNA base pairing is specific, but duplex stability also depends on base stacking, ionic conditions, sequence composition and temperature.

### Reasoning sequence

1. Identify the biological entity being discussed.
2. Identify the physical or molecular process involved.
3. Distinguish what is directly observed from what is inferred.
4. Ask what additional evidence would strengthen the interpretation.
5. Translate the biological object into the kind of computational representation
   that might be encountered later.

The value of this exercise is not the final sentence alone. The important skill
is making each inferential step explicit.', 'draft', 110),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s12', 'Worked Biological Reasoning II', 'worked_example', '## Worked biological reasoning II

**Scenario**

A single amino-acid substitution can alter local charge or hydrophobicity, thereby changing folding or molecular interaction without deleting the protein.

### Interpretation

This scenario illustrates why biological conclusions cannot be obtained simply
by reading a label from a dataset. The observed data must be connected to an
underlying molecular mechanism and experimental context.

A defensible explanation should distinguish:

- the molecular object;
- the process affecting it;
- the measurement;
- the computational representation;
- the biological conclusion.

This distinction will become increasingly important in genomics and
transcriptomics, where thousands or millions of measurements may be processed
simultaneously.', 'draft', 120),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s13', 'Misconception Clinic', 'misconception', '## Misconception clinic

        The following shortcuts should be actively corrected:

        - **Incorrect shortcut:** Describing hydrogen bonds as stronger than covalent bonds.
- **Incorrect shortcut:** Treating the hydrophobic effect as a conventional bond.
- **Incorrect shortcut:** Assuming molecular stability is determined by one interaction in isolation.

        A misconception is important not merely because a definition is technically
        inaccurate. It matters because the error propagates into later reasoning.

        When correcting a misconception, replace the incorrect statement with a more
        precise causal or structural explanation rather than simply labelling it wrong.', 'draft', 130),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s14', 'Bioinformatics Bridge', 'theory', '## Bioinformatics bridge

Sequence-based analysis often infers biological properties indirectly from molecular chemistry. For example, nucleotide composition influences duplex stability, while amino-acid composition influences folding and interaction potential.

This lesson therefore supplies biological assumptions that later computational
methods will depend on.

When a computational method treats a molecule as a sequence, feature or numerical
value, the learner should still remember:

- where the biological object exists;
- how it was generated;
- how it was measured;
- which biological properties are represented;
- which properties are absent from the computational abstraction.

This habit is what separates **biologically informed computation** from purely
mechanical data processing.', 'draft', 140),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s15', 'Mastery Practice', 'orientation', '## Mastery practice

        Answer each question without looking back at the lesson first.

        1. Why are many weak interactions useful in reversible biological recognition?
2. How can pH alter molecular charge?
3. Why does sequence composition influence molecular behaviour?

        ### Higher-order task

        Choose one molecular concept from this lesson and explain it at three levels:

        1. to a first-year biology student;
        2. to a programmer who has never studied molecular biology;
        3. to a bioinformatics student who must analyse data representing that concept.

        A strong answer should become more technically precise at each level without
        changing the underlying biology.', 'draft', 150),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'bioinf-ug-101-l03-s16', 'Synthesis & Forward Link', 'orientation', '## Synthesis

Biological structures emerge from chemical interactions. Covalent bonds provide durable molecular frameworks, whereas many reversible biological associations depend on numerous individually weaker non-covalent interactions.

The main conceptual chain is:

**biological entity → molecular mechanism → experimental observation → computational representation → biological interpretation**

The lesson should be considered mastered only when the learner can move in both
directions along this chain.

### Forward link

The next lesson builds on these foundations rather than replacing them.
Molecular bioinformatics is cumulative: later sequence, genomic and transcriptomic
methods assume that the learner can continually reconnect symbols and measurements
to physical biological systems.', 'draft', 160),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s01', 'Orientation & Why This Matters', 'theory', '## Learning orientation

Biological macromolecules are assembled from chemically distinct building blocks. Bioinformatics focuses heavily on nucleotides and amino acids because their linear order can be represented directly as sequences.

This lesson is deliberately taught as a **bioinformatics foundation**, not as
descriptive biology in isolation. The goal is to understand the biological
object well enough that a later computational representation can be interpreted
correctly.

### Why this matters

DNA, RNA and protein sequences become symbolic alphabets in computational systems, but the symbols retain chemical meaning. A, C, G and T are not arbitrary characters; each represents a molecular structure with specific pairing and interaction properties.

By the end of this lesson, a learner should be able to explain the major
biological relationships in their own words, identify what an experimental
measurement actually represents, and distinguish the underlying biological
system from the data structure used to encode it.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s02', 'Core Biological Framework', 'theory', '## Core framework

Biological macromolecules are assembled from chemically distinct building blocks. Bioinformatics focuses heavily on nucleotides and amino acids because their linear order can be represented directly as sequences.

A useful scientific model must simplify reality without erasing distinctions
that become important later. Molecular biology therefore uses conceptual levels:
molecules, molecular complexes, cellular compartments, cells, tissues and
organisms. Bioinformatics often moves between these levels by reducing a
biological system to measurable features.

Nucleotides combine a nitrogenous base, pentose sugar and phosphate group. Amino acids share a common backbone but differ in side chains whose chemical properties influence protein structure and function.

The important habit is to ask three questions whenever a new dataset appears:

1. **What biological entity exists in the specimen?**
2. **What did the experiment actually measure?**
3. **How has that measurement been represented computationally?**

Many interpretation errors occur because one of these levels is silently
substituted for another.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s03', 'Essential Terminology', 'theory', '## Essential terminology

        Precision of language matters because many bioinformatics errors begin as
        biological vocabulary errors.

        - **nucleotide** — a term that must be interpreted in the biological context of this lesson.
- **nucleoside** — a term that must be interpreted in the biological context of this lesson.
- **purine** — a term that must be interpreted in the biological context of this lesson.
- **pyrimidine** — a term that must be interpreted in the biological context of this lesson.
- **amino acid** — a term that must be interpreted in the biological context of this lesson.
- **side chain** — a term that must be interpreted in the biological context of this lesson.
- **phospholipid** — a term that must be interpreted in the biological context of this lesson.
- **carbohydrate** — a term that must be interpreted in the biological context of this lesson.

        These terms should not be memorised as disconnected definitions. For each term,
        the learner should be able to answer:

        - What physical object or process does it describe?
        - At what biological level does it operate?
        - What evidence could be used to observe it?
        - How might it appear in a computational dataset?

        **Vocabulary set:** **nucleotide**, **nucleoside**, **purine**, **pyrimidine**, **amino acid**, **side chain**, **phospholipid**, **carbohydrate**', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s04', 'Mechanistic Foundations I', 'theory', '## Mechanistic foundations: first layer

Nucleotides combine a nitrogenous base, pentose sugar and phosphate group. Amino acids share a common backbone but differ in side chains whose chemical properties influence protein structure and function.

Mechanistic reasoning asks **how one state leads to another**. Instead of saying
that a molecule "causes" an outcome without explanation, identify the relevant
structure, interaction, directionality, localisation or transformation.

A strong mechanistic explanation normally has the form:

**initial state → molecular interaction or process → changed state → biological consequence**

This causal chain becomes especially important in computational biology, where
statistical association may be observed before the underlying mechanism is known.
Bioinformatics can reveal patterns, but biological mechanism determines whether
a proposed interpretation is plausible.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s05', 'Mechanistic Foundations II', 'theory', '## Mechanistic foundations: context and constraints

Biological processes do not occur in isolation. Molecular concentration,
cellular compartment, neighbouring molecules, temperature, chemical environment,
regulatory state and time can all influence what happens.

Nucleotides combine a nitrogenous base, pentose sugar and phosphate group. Amino acids share a common backbone but differ in side chains whose chemical properties influence protein structure and function.

The same molecular component may therefore behave differently in different
contexts. This is one reason a sequence alone is often insufficient to predict
biological behaviour completely.

### Mechanistic discipline

When reasoning about a biological process:

- state the molecular actors;
- specify their location;
- identify the relevant interaction;
- preserve directionality where it matters;
- distinguish necessary conditions from sufficient conditions;
- avoid implying certainty where the evidence supports only a tendency.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s06', 'Structure–Function Reasoning', 'theory', '## Structure and function

Molecular biology repeatedly uses one central principle:

> Biological function is constrained by physical structure, but structure acts
> within a larger cellular and regulatory context.

Biological macromolecules are assembled from chemically distinct building blocks. Bioinformatics focuses heavily on nucleotides and amino acids because their linear order can be represented directly as sequences.

A structural feature may determine which molecules can interact, which reactions
are chemically possible, where a molecule can localise, or how stable a molecular
complex becomes.

This is why bioinformatics frequently compares sequences and annotations:
sequence can preserve clues about structure and function. However, similarity of
sequence should not be treated as proof of identical biological function.
Experimental context and evolutionary history remain important.', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s07', 'Quantitative & Comparative Reasoning', 'theory', '## Quantitative and comparative reasoning

Even before formal statistical modelling, molecular biology involves quantitative
reasoning.

Useful questions include:

- Is a feature present or absent?
- How many copies are present?
- What proportion of a sequence has a particular composition?
- Which direction does a molecular process proceed?
- How large is a molecular or cellular compartment relative to another?
- How does one condition compare with another?

DNA, RNA and protein sequences become symbolic alphabets in computational systems, but the symbols retain chemical meaning. A, C, G and T are not arbitrary characters; each represents a molecular structure with specific pairing and interaction properties.

The objective at this stage is not to introduce advanced statistical machinery.
It is to make learners comfortable converting biological statements into
explicit, testable comparisons that can later become computational variables.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s08', 'From Biology to Computational Representation', 'theory', '## From biology to computational representation

DNA, RNA and protein sequences become symbolic alphabets in computational systems, but the symbols retain chemical meaning. A, C, G and T are not arbitrary characters; each represents a molecular structure with specific pairing and interaction properties.

Computational representations are deliberately selective. A nucleotide sequence
can preserve base identity and order while omitting chromatin state, molecular
modifications, cellular localisation and many experimental details.

Therefore:

**representation ≠ complete biological state**

A good bioinformatician continually asks what information was retained and what
information was discarded during measurement and encoding.

Common representations encountered later in the programme include:

- sequence strings;
- genomic coordinates;
- transcript identifiers;
- protein identifiers;
- feature annotations;
- count matrices;
- variant records;
- experimental metadata.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s09', 'Experimental Evidence & Measurement', 'theory', '## Experimental evidence and measurement

Biological knowledge comes from observations made through experimental systems.
Every measurement has a target, a protocol, a detection process and limitations.

DNA, RNA and protein sequences become symbolic alphabets in computational systems, but the symbols retain chemical meaning. A, C, G and T are not arbitrary characters; each represents a molecular structure with specific pairing and interaction properties.

The distinction between **biological state** and **measured signal** is essential.
A measured value may depend on sampling, extraction, amplification, instrument
behaviour, data processing and normalisation in addition to the underlying biology.

A rigorous interpretation therefore asks:

1. What was sampled?
2. What molecule or property was measured?
3. What transformation occurred before the value was recorded?
4. What sources of variation could influence the measurement?
5. Which biological conclusion is justified by that evidence?', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s10', 'Visual Synthesis', 'orientation', '## Visual synthesis

        The diagrams below organise the major biological relationships in this lesson.
        They should be used actively: trace the direction of information or material,
        identify the biological level represented by each element, and explain what
        changes when moving from one component to another.

        ![General anatomy of a nucleotide](/academic/bioinf-ug-101/m01/nucleotide-anatomy.svg)

![General amino-acid structure and side-chain classes](/academic/bioinf-ug-101/m01/amino-acid-classes.svg)

        ### Reading the visual critically

        A diagram is a model. It emphasises selected relationships and necessarily omits
        others. The learner should therefore be able to state both **what the diagram
        communicates** and **what biological complexity it leaves out**.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s11', 'Worked Biological Reasoning I', 'worked_example', '## Worked biological reasoning I

**Scenario**

Replacing a charged amino acid with a hydrophobic residue can alter a protein''s local environment and interaction pattern.

### Reasoning sequence

1. Identify the biological entity being discussed.
2. Identify the physical or molecular process involved.
3. Distinguish what is directly observed from what is inferred.
4. Ask what additional evidence would strengthen the interpretation.
5. Translate the biological object into the kind of computational representation
   that might be encountered later.

The value of this exercise is not the final sentence alone. The important skill
is making each inferential step explicit.', 'draft', 110),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s12', 'Worked Biological Reasoning II', 'worked_example', '## Worked biological reasoning II

**Scenario**

A nucleotide string can be computationally manipulated as characters, but complementarity follows chemical pairing rules rather than typography.

### Interpretation

This scenario illustrates why biological conclusions cannot be obtained simply
by reading a label from a dataset. The observed data must be connected to an
underlying molecular mechanism and experimental context.

A defensible explanation should distinguish:

- the molecular object;
- the process affecting it;
- the measurement;
- the computational representation;
- the biological conclusion.

This distinction will become increasingly important in genomics and
transcriptomics, where thousands or millions of measurements may be processed
simultaneously.', 'draft', 120),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s13', 'Misconception Clinic', 'misconception', '## Misconception clinic

        The following shortcuts should be actively corrected:

        - **Incorrect shortcut:** Using nucleotide and nucleoside as synonyms.
- **Incorrect shortcut:** Assuming all amino acids have equivalent chemical behaviour.
- **Incorrect shortcut:** Forgetting that RNA contains uracil rather than thymine in canonical RNA.

        A misconception is important not merely because a definition is technically
        inaccurate. It matters because the error propagates into later reasoning.

        When correcting a misconception, replace the incorrect statement with a more
        precise causal or structural explanation rather than simply labelling it wrong.', 'draft', 130),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s14', 'Bioinformatics Bridge', 'theory', '## Bioinformatics bridge

DNA, RNA and protein sequences become symbolic alphabets in computational systems, but the symbols retain chemical meaning. A, C, G and T are not arbitrary characters; each represents a molecular structure with specific pairing and interaction properties.

This lesson therefore supplies biological assumptions that later computational
methods will depend on.

When a computational method treats a molecule as a sequence, feature or numerical
value, the learner should still remember:

- where the biological object exists;
- how it was generated;
- how it was measured;
- which biological properties are represented;
- which properties are absent from the computational abstraction.

This habit is what separates **biologically informed computation** from purely
mechanical data processing.', 'draft', 140),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s15', 'Mastery Practice', 'orientation', '## Mastery practice

        Answer each question without looking back at the lesson first.

        1. What distinguishes a nucleotide from a nucleoside?
2. Why do amino-acid side chains matter for proteins?
3. Why are sequence alphabets chemically meaningful?

        ### Higher-order task

        Choose one molecular concept from this lesson and explain it at three levels:

        1. to a first-year biology student;
        2. to a programmer who has never studied molecular biology;
        3. to a bioinformatics student who must analyse data representing that concept.

        A strong answer should become more technically precise at each level without
        changing the underlying biology.', 'draft', 150),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'bioinf-ug-101-l04-s16', 'Synthesis & Forward Link', 'orientation', '## Synthesis

Biological macromolecules are assembled from chemically distinct building blocks. Bioinformatics focuses heavily on nucleotides and amino acids because their linear order can be represented directly as sequences.

The main conceptual chain is:

**biological entity → molecular mechanism → experimental observation → computational representation → biological interpretation**

The lesson should be considered mastered only when the learner can move in both
directions along this chain.

### Forward link

The next lesson builds on these foundations rather than replacing them.
Molecular bioinformatics is cumulative: later sequence, genomic and transcriptomic
methods assume that the learner can continually reconnect symbols and measurements
to physical biological systems.', 'draft', 160),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s01', 'Orientation & Why This Matters', 'theory', '## Learning orientation

The classical DNA-to-RNA-to-protein framework is a useful starting point for organising molecular biology, but real biological information flow includes replication, RNA processing, reverse transcription, regulatory feedback and many molecules that never become proteins.

This lesson is deliberately taught as a **bioinformatics foundation**, not as
descriptive biology in isolation. The goal is to understand the biological
object well enough that a later computational representation can be interpreted
correctly.

### Why this matters

Bioinformatics datasets capture different stages of this information system. Whole-genome sequencing, RNA sequencing and proteomics therefore answer different questions and cannot be interpreted as interchangeable measurements.

By the end of this lesson, a learner should be able to explain the major
biological relationships in their own words, identify what an experimental
measurement actually represents, and distinguish the underlying biological
system from the data structure used to encode it.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s02', 'Core Biological Framework', 'theory', '## Core framework

The classical DNA-to-RNA-to-protein framework is a useful starting point for organising molecular biology, but real biological information flow includes replication, RNA processing, reverse transcription, regulatory feedback and many molecules that never become proteins.

A useful scientific model must simplify reality without erasing distinctions
that become important later. Molecular biology therefore uses conceptual levels:
molecules, molecular complexes, cellular compartments, cells, tissues and
organisms. Bioinformatics often moves between these levels by reducing a
biological system to measurable features.

DNA can be copied by replication, transcribed into RNA, and coding RNA can be translated into protein. RNA may also be processed, degraded or act directly as a functional molecule. Some biological systems copy RNA into DNA.

The important habit is to ask three questions whenever a new dataset appears:

1. **What biological entity exists in the specimen?**
2. **What did the experiment actually measure?**
3. **How has that measurement been represented computationally?**

Many interpretation errors occur because one of these levels is silently
substituted for another.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s03', 'Essential Terminology', 'theory', '## Essential terminology

        Precision of language matters because many bioinformatics errors begin as
        biological vocabulary errors.

        - **replication** — a term that must be interpreted in the biological context of this lesson.
- **transcription** — a term that must be interpreted in the biological context of this lesson.
- **translation** — a term that must be interpreted in the biological context of this lesson.
- **reverse transcription** — a term that must be interpreted in the biological context of this lesson.
- **RNA processing** — a term that must be interpreted in the biological context of this lesson.
- **gene expression** — a term that must be interpreted in the biological context of this lesson.
- **regulation** — a term that must be interpreted in the biological context of this lesson.
- **central dogma** — a term that must be interpreted in the biological context of this lesson.

        These terms should not be memorised as disconnected definitions. For each term,
        the learner should be able to answer:

        - What physical object or process does it describe?
        - At what biological level does it operate?
        - What evidence could be used to observe it?
        - How might it appear in a computational dataset?

        **Vocabulary set:** **replication**, **transcription**, **translation**, **reverse transcription**, **RNA processing**, **gene expression**, **regulation**, **central dogma**', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s04', 'Mechanistic Foundations I', 'theory', '## Mechanistic foundations: first layer

DNA can be copied by replication, transcribed into RNA, and coding RNA can be translated into protein. RNA may also be processed, degraded or act directly as a functional molecule. Some biological systems copy RNA into DNA.

Mechanistic reasoning asks **how one state leads to another**. Instead of saying
that a molecule "causes" an outcome without explanation, identify the relevant
structure, interaction, directionality, localisation or transformation.

A strong mechanistic explanation normally has the form:

**initial state → molecular interaction or process → changed state → biological consequence**

This causal chain becomes especially important in computational biology, where
statistical association may be observed before the underlying mechanism is known.
Bioinformatics can reveal patterns, but biological mechanism determines whether
a proposed interpretation is plausible.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s05', 'Mechanistic Foundations II', 'theory', '## Mechanistic foundations: context and constraints

Biological processes do not occur in isolation. Molecular concentration,
cellular compartment, neighbouring molecules, temperature, chemical environment,
regulatory state and time can all influence what happens.

DNA can be copied by replication, transcribed into RNA, and coding RNA can be translated into protein. RNA may also be processed, degraded or act directly as a functional molecule. Some biological systems copy RNA into DNA.

The same molecular component may therefore behave differently in different
contexts. This is one reason a sequence alone is often insufficient to predict
biological behaviour completely.

### Mechanistic discipline

When reasoning about a biological process:

- state the molecular actors;
- specify their location;
- identify the relevant interaction;
- preserve directionality where it matters;
- distinguish necessary conditions from sufficient conditions;
- avoid implying certainty where the evidence supports only a tendency.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s06', 'Structure–Function Reasoning', 'theory', '## Structure and function

Molecular biology repeatedly uses one central principle:

> Biological function is constrained by physical structure, but structure acts
> within a larger cellular and regulatory context.

The classical DNA-to-RNA-to-protein framework is a useful starting point for organising molecular biology, but real biological information flow includes replication, RNA processing, reverse transcription, regulatory feedback and many molecules that never become proteins.

A structural feature may determine which molecules can interact, which reactions
are chemically possible, where a molecule can localise, or how stable a molecular
complex becomes.

This is why bioinformatics frequently compares sequences and annotations:
sequence can preserve clues about structure and function. However, similarity of
sequence should not be treated as proof of identical biological function.
Experimental context and evolutionary history remain important.', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s07', 'Quantitative & Comparative Reasoning', 'theory', '## Quantitative and comparative reasoning

Even before formal statistical modelling, molecular biology involves quantitative
reasoning.

Useful questions include:

- Is a feature present or absent?
- How many copies are present?
- What proportion of a sequence has a particular composition?
- Which direction does a molecular process proceed?
- How large is a molecular or cellular compartment relative to another?
- How does one condition compare with another?

Bioinformatics datasets capture different stages of this information system. Whole-genome sequencing, RNA sequencing and proteomics therefore answer different questions and cannot be interpreted as interchangeable measurements.

The objective at this stage is not to introduce advanced statistical machinery.
It is to make learners comfortable converting biological statements into
explicit, testable comparisons that can later become computational variables.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s08', 'From Biology to Computational Representation', 'theory', '## From biology to computational representation

Bioinformatics datasets capture different stages of this information system. Whole-genome sequencing, RNA sequencing and proteomics therefore answer different questions and cannot be interpreted as interchangeable measurements.

Computational representations are deliberately selective. A nucleotide sequence
can preserve base identity and order while omitting chromatin state, molecular
modifications, cellular localisation and many experimental details.

Therefore:

**representation ≠ complete biological state**

A good bioinformatician continually asks what information was retained and what
information was discarded during measurement and encoding.

Common representations encountered later in the programme include:

- sequence strings;
- genomic coordinates;
- transcript identifiers;
- protein identifiers;
- feature annotations;
- count matrices;
- variant records;
- experimental metadata.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s09', 'Experimental Evidence & Measurement', 'theory', '## Experimental evidence and measurement

Biological knowledge comes from observations made through experimental systems.
Every measurement has a target, a protocol, a detection process and limitations.

Bioinformatics datasets capture different stages of this information system. Whole-genome sequencing, RNA sequencing and proteomics therefore answer different questions and cannot be interpreted as interchangeable measurements.

The distinction between **biological state** and **measured signal** is essential.
A measured value may depend on sampling, extraction, amplification, instrument
behaviour, data processing and normalisation in addition to the underlying biology.

A rigorous interpretation therefore asks:

1. What was sampled?
2. What molecule or property was measured?
3. What transformation occurred before the value was recorded?
4. What sources of variation could influence the measurement?
5. Which biological conclusion is justified by that evidence?', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s10', 'Visual Synthesis', 'orientation', '## Visual synthesis

The diagrams below organise the major biological relationships in this lesson.
They should be used actively: trace the direction of information or material,
identify the biological level represented by each element, and explain what
changes when moving from one component to another.

![Core DNA to RNA to protein information flow](/academic/bioinf-ug-101/m01/dna-rna-protein-flow.svg)

### Reading the visual critically

A diagram is a model. It emphasises selected relationships and necessarily omits
others. The learner should therefore be able to state both **what the diagram
communicates** and **what biological complexity it leaves out**.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s11', 'Worked Biological Reasoning I', 'worked_example', '## Worked biological reasoning I

**Scenario**

A gene may produce several RNA isoforms through alternative processing, so one genomic locus can correspond to multiple transcript structures.

### Reasoning sequence

1. Identify the biological entity being discussed.
2. Identify the physical or molecular process involved.
3. Distinguish what is directly observed from what is inferred.
4. Ask what additional evidence would strengthen the interpretation.
5. Translate the biological object into the kind of computational representation
   that might be encountered later.

The value of this exercise is not the final sentence alone. The important skill
is making each inferential step explicit.', 'draft', 110),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s12', 'Worked Biological Reasoning II', 'worked_example', '## Worked biological reasoning II

**Scenario**

A protein can change in abundance or activity without any change to the underlying DNA sequence because regulation operates at multiple levels.

### Interpretation

This scenario illustrates why biological conclusions cannot be obtained simply
by reading a label from a dataset. The observed data must be connected to an
underlying molecular mechanism and experimental context.

A defensible explanation should distinguish:

- the molecular object;
- the process affecting it;
- the measurement;
- the computational representation;
- the biological conclusion.

This distinction will become increasingly important in genomics and
transcriptomics, where thousands or millions of measurements may be processed
simultaneously.', 'draft', 120),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s13', 'Misconception Clinic', 'misconception', '## Misconception clinic

        The following shortcuts should be actively corrected:

        - **Incorrect shortcut:** Interpreting the central dogma as DNA always producing RNA and protein.
- **Incorrect shortcut:** Assuming RNA abundance determines protein abundance exactly.
- **Incorrect shortcut:** Forgetting that many RNAs have direct biological functions.

        A misconception is important not merely because a definition is technically
        inaccurate. It matters because the error propagates into later reasoning.

        When correcting a misconception, replace the incorrect statement with a more
        precise causal or structural explanation rather than simply labelling it wrong.', 'draft', 130),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s14', 'Bioinformatics Bridge', 'theory', '## Bioinformatics bridge

Bioinformatics datasets capture different stages of this information system. Whole-genome sequencing, RNA sequencing and proteomics therefore answer different questions and cannot be interpreted as interchangeable measurements.

This lesson therefore supplies biological assumptions that later computational
methods will depend on.

When a computational method treats a molecule as a sequence, feature or numerical
value, the learner should still remember:

- where the biological object exists;
- how it was generated;
- how it was measured;
- which biological properties are represented;
- which properties are absent from the computational abstraction.

This habit is what separates **biologically informed computation** from purely
mechanical data processing.', 'draft', 140),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s15', 'Mastery Practice', 'orientation', '## Mastery practice

        Answer each question without looking back at the lesson first.

        1. Which molecular processes copy information and which transform its representation?
2. Why is RNA not merely an intermediate between DNA and protein?
3. Why do genomic and transcriptomic experiments answer different questions?

        ### Higher-order task

        Choose one molecular concept from this lesson and explain it at three levels:

        1. to a first-year biology student;
        2. to a programmer who has never studied molecular biology;
        3. to a bioinformatics student who must analyse data representing that concept.

        A strong answer should become more technically precise at each level without
        changing the underlying biology.', 'draft', 150),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'bioinf-ug-101-l05-s16', 'Synthesis & Forward Link', 'orientation', '## Synthesis

The classical DNA-to-RNA-to-protein framework is a useful starting point for organising molecular biology, but real biological information flow includes replication, RNA processing, reverse transcription, regulatory feedback and many molecules that never become proteins.

The main conceptual chain is:

**biological entity → molecular mechanism → experimental observation → computational representation → biological interpretation**

The lesson should be considered mastered only when the learner can move in both
directions along this chain.

### Forward link

The next lesson builds on these foundations rather than replacing them.
Molecular bioinformatics is cumulative: later sequence, genomic and transcriptomic
methods assume that the learner can continually reconnect symbols and measurements
to physical biological systems.', 'draft', 160);

insert into public.academic_teaching_intelligence
(
  lesson_id, title, intelligence_type, body, lifecycle_status, sort_order
)
values
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Opening diagnostic', 'diagnostic_question', 'Before teaching Molecular Biology for Bioinformatics: Scope & Biological Information, ask the learner to explain what they already think the key biological entities are and how they would appear in data. Use the response to identify vocabulary learned by rote without mechanistic understanding.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Misconception target', 'misconception', 'Explicitly surface and correct these likely misconceptions: Treating a database record as if it were the biological molecule itself. | Assuming DNA, RNA and protein always form a simple one-directional chain. | Confusing computational similarity with biological equivalence.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Mechanistic teaching cue', 'teaching_strategy', 'Require explanations to follow the chain structure → interaction/process → consequence. Avoid accepting labels alone as evidence of understanding. Biological information is embodied in physical molecules, molecular interactions and cellular states. A sequence file is therefore a representation of a biological object rather than the object itself.', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Analogy discipline', 'teaching_strategy', 'Analogies may be used to introduce the concept, but immediately identify where the analogy breaks. Biological molecules are physical systems with chemical constraints, not symbolic objects behaving intentionally.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Visual teaching strategy', 'teaching_strategy', 'Use the custom M01 visual actively. Ask the learner to trace direction, identify compartments or molecular levels, and explain what the diagram omits rather than presenting it as decoration.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Worked-example strategy', 'teaching_strategy', 'Do not reveal the interpretation immediately. Ask first: What is directly observed? What is inferred? What molecular mechanism could connect them? What evidence would distinguish competing explanations?', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Bioinformatics bridge', 'teaching_strategy', 'Computational analysis operates on abstractions such as nucleotide strings, amino-acid strings, genomic coordinates, feature annotations, expression matrices and metadata. Interpretation requires mapping each abstraction back to the molecule, experiment and biological question. Repeatedly connect the biological entity to the representation that will later appear in sequence, genomic or transcriptomic workflows.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Mastery criterion', 'teaching_strategy', 'Mastery requires transfer, not recognition. The learner should explain the concept in an unfamiliar scenario, distinguish biological state from measurement, and justify the computational representation being used.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Advanced extension', 'teaching_strategy', 'For advanced learners, ask where the simplified model fails and which additional molecular layers would be required for a more complete model. Encourage explicit statements about uncertainty and omitted context.', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=1), 'Pacing & retrieval', 'teaching_strategy', 'Use short retrieval checks throughout the lesson rather than one final recap. Pause after every major mechanistic transition and ask the learner to reconstruct the chain without notes.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Opening diagnostic', 'diagnostic_question', 'Before teaching Cells, Organelles & Cellular Organisation, ask the learner to explain what they already think the key biological entities are and how they would appear in data. Use the response to identify vocabulary learned by rote without mechanistic understanding.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Misconception target', 'misconception', 'Explicitly surface and correct these likely misconceptions: Assuming every cell contains the same organelles. | Treating prokaryotic cells as merely simplified eukaryotic cells. | Ignoring subcellular localisation when interpreting molecular function.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Mechanistic teaching cue', 'teaching_strategy', 'Require explanations to follow the chain structure → interaction/process → consequence. Avoid accepting labels alone as evidence of understanding. Compartmentalisation separates biochemical processes, concentrates molecules, creates specialised environments and permits regulation through transport between compartments.', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Analogy discipline', 'teaching_strategy', 'Analogies may be used to introduce the concept, but immediately identify where the analogy breaks. Biological molecules are physical systems with chemical constraints, not symbolic objects behaving intentionally.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Visual teaching strategy', 'teaching_strategy', 'Use the custom M01 visual actively. Ask the learner to trace direction, identify compartments or molecular levels, and explain what the diagram omits rather than presenting it as decoration.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Worked-example strategy', 'teaching_strategy', 'Do not reveal the interpretation immediately. Ask first: What is directly observed? What is inferred? What molecular mechanism could connect them? What evidence would distinguish competing explanations?', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Bioinformatics bridge', 'teaching_strategy', 'Cell type, subcellular localisation and sample composition are important metadata because a sequence or abundance measurement may have very different meanings in different cellular contexts. Repeatedly connect the biological entity to the representation that will later appear in sequence, genomic or transcriptomic workflows.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Mastery criterion', 'teaching_strategy', 'Mastery requires transfer, not recognition. The learner should explain the concept in an unfamiliar scenario, distinguish biological state from measurement, and justify the computational representation being used.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Advanced extension', 'teaching_strategy', 'For advanced learners, ask where the simplified model fails and which additional molecular layers would be required for a more complete model. Encourage explicit statements about uncertainty and omitted context.', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=2), 'Pacing & retrieval', 'teaching_strategy', 'Use short retrieval checks throughout the lesson rather than one final recap. Pause after every major mechanistic transition and ask the learner to reconstruct the chain without notes.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Opening diagnostic', 'diagnostic_question', 'Before teaching Chemical Bonds, Molecular Interactions & Biological Energetics, ask the learner to explain what they already think the key biological entities are and how they would appear in data. Use the response to identify vocabulary learned by rote without mechanistic understanding.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Misconception target', 'misconception', 'Explicitly surface and correct these likely misconceptions: Describing hydrogen bonds as stronger than covalent bonds. | Treating the hydrophobic effect as a conventional bond. | Assuming molecular stability is determined by one interaction in isolation.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Mechanistic teaching cue', 'teaching_strategy', 'Require explanations to follow the chain structure → interaction/process → consequence. Avoid accepting labels alone as evidence of understanding. Hydrogen bonding, electrostatic attraction, van der Waals interactions and hydrophobic effects collectively influence nucleic-acid structure, protein folding, molecular recognition and membrane organisation.', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Analogy discipline', 'teaching_strategy', 'Analogies may be used to introduce the concept, but immediately identify where the analogy breaks. Biological molecules are physical systems with chemical constraints, not symbolic objects behaving intentionally.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Visual teaching strategy', 'teaching_strategy', 'Use the custom M01 visual actively. Ask the learner to trace direction, identify compartments or molecular levels, and explain what the diagram omits rather than presenting it as decoration.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Worked-example strategy', 'teaching_strategy', 'Do not reveal the interpretation immediately. Ask first: What is directly observed? What is inferred? What molecular mechanism could connect them? What evidence would distinguish competing explanations?', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Bioinformatics bridge', 'teaching_strategy', 'Sequence-based analysis often infers biological properties indirectly from molecular chemistry. For example, nucleotide composition influences duplex stability, while amino-acid composition influences folding and interaction potential. Repeatedly connect the biological entity to the representation that will later appear in sequence, genomic or transcriptomic workflows.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Mastery criterion', 'teaching_strategy', 'Mastery requires transfer, not recognition. The learner should explain the concept in an unfamiliar scenario, distinguish biological state from measurement, and justify the computational representation being used.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Advanced extension', 'teaching_strategy', 'For advanced learners, ask where the simplified model fails and which additional molecular layers would be required for a more complete model. Encourage explicit statements about uncertainty and omitted context.', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=3), 'Pacing & retrieval', 'teaching_strategy', 'Use short retrieval checks throughout the lesson rather than one final recap. Pause after every major mechanistic transition and ask the learner to reconstruct the chain without notes.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Opening diagnostic', 'diagnostic_question', 'Before teaching Nucleotides, Amino Acids, Lipids & Carbohydrates, ask the learner to explain what they already think the key biological entities are and how they would appear in data. Use the response to identify vocabulary learned by rote without mechanistic understanding.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Misconception target', 'misconception', 'Explicitly surface and correct these likely misconceptions: Using nucleotide and nucleoside as synonyms. | Assuming all amino acids have equivalent chemical behaviour. | Forgetting that RNA contains uracil rather than thymine in canonical RNA.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Mechanistic teaching cue', 'teaching_strategy', 'Require explanations to follow the chain structure → interaction/process → consequence. Avoid accepting labels alone as evidence of understanding. Nucleotides combine a nitrogenous base, pentose sugar and phosphate group. Amino acids share a common backbone but differ in side chains whose chemical properties influence protein structure and function.', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Analogy discipline', 'teaching_strategy', 'Analogies may be used to introduce the concept, but immediately identify where the analogy breaks. Biological molecules are physical systems with chemical constraints, not symbolic objects behaving intentionally.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Visual teaching strategy', 'teaching_strategy', 'Use the custom M01 visual actively. Ask the learner to trace direction, identify compartments or molecular levels, and explain what the diagram omits rather than presenting it as decoration.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Worked-example strategy', 'teaching_strategy', 'Do not reveal the interpretation immediately. Ask first: What is directly observed? What is inferred? What molecular mechanism could connect them? What evidence would distinguish competing explanations?', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Bioinformatics bridge', 'teaching_strategy', 'DNA, RNA and protein sequences become symbolic alphabets in computational systems, but the symbols retain chemical meaning. A, C, G and T are not arbitrary characters; each represents a molecular structure with specific pairing and interaction properties. Repeatedly connect the biological entity to the representation that will later appear in sequence, genomic or transcriptomic workflows.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Mastery criterion', 'teaching_strategy', 'Mastery requires transfer, not recognition. The learner should explain the concept in an unfamiliar scenario, distinguish biological state from measurement, and justify the computational representation being used.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Advanced extension', 'teaching_strategy', 'For advanced learners, ask where the simplified model fails and which additional molecular layers would be required for a more complete model. Encourage explicit statements about uncertainty and omitted context.', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=4), 'Pacing & retrieval', 'teaching_strategy', 'Use short retrieval checks throughout the lesson rather than one final recap. Pause after every major mechanistic transition and ask the learner to reconstruct the chain without notes.', 'draft', 100),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Opening diagnostic', 'diagnostic_question', 'Before teaching Information Flow in Molecular Biology, ask the learner to explain what they already think the key biological entities are and how they would appear in data. Use the response to identify vocabulary learned by rote without mechanistic understanding.', 'draft', 10),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Misconception target', 'misconception', 'Explicitly surface and correct these likely misconceptions: Interpreting the central dogma as DNA always producing RNA and protein. | Assuming RNA abundance determines protein abundance exactly. | Forgetting that many RNAs have direct biological functions.', 'draft', 20),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Mechanistic teaching cue', 'teaching_strategy', 'Require explanations to follow the chain structure → interaction/process → consequence. Avoid accepting labels alone as evidence of understanding. DNA can be copied by replication, transcribed into RNA, and coding RNA can be translated into protein. RNA may also be processed, degraded or act directly as a functional molecule. Some biological systems copy RNA into DNA.', 'draft', 30),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Analogy discipline', 'teaching_strategy', 'Analogies may be used to introduce the concept, but immediately identify where the analogy breaks. Biological molecules are physical systems with chemical constraints, not symbolic objects behaving intentionally.', 'draft', 40),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Visual teaching strategy', 'teaching_strategy', 'Use the custom M01 visual actively. Ask the learner to trace direction, identify compartments or molecular levels, and explain what the diagram omits rather than presenting it as decoration.', 'draft', 50),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Worked-example strategy', 'teaching_strategy', 'Do not reveal the interpretation immediately. Ask first: What is directly observed? What is inferred? What molecular mechanism could connect them? What evidence would distinguish competing explanations?', 'draft', 60),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Bioinformatics bridge', 'teaching_strategy', 'Bioinformatics datasets capture different stages of this information system. Whole-genome sequencing, RNA sequencing and proteomics therefore answer different questions and cannot be interpreted as interchangeable measurements. Repeatedly connect the biological entity to the representation that will later appear in sequence, genomic or transcriptomic workflows.', 'draft', 70),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Mastery criterion', 'teaching_strategy', 'Mastery requires transfer, not recognition. The learner should explain the concept in an unfamiliar scenario, distinguish biological state from measurement, and justify the computational representation being used.', 'draft', 80),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Advanced extension', 'teaching_strategy', 'For advanced learners, ask where the simplified model fails and which additional molecular layers would be required for a more complete model. Encourage explicit statements about uncertainty and omitted context.', 'draft', 90),
  ((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid and l.lesson_number=5), 'Pacing & retrieval', 'teaching_strategy', 'Use short retrieval checks throughout the lesson rather than one final recap. Pause after every major mechanistic transition and ask the learner to reconstruct the chain without notes.', 'draft', 100);

do $verify$
declare
  v_sections integer;
  v_ti integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and m.module_key='M01';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
    and m.module_key='M01';

  if v_sections <> 80 then
    raise exception
      'BIOINF M01 expected 80 sections, found %',
      v_sections;
  end if;

  if v_ti <> 50 then
    raise exception
      'BIOINF M01 expected 50 TI records, found %',
      v_ti;
  end if;

  if exists (
    select 1
    from (
      select
        l.id,
        count(s.*) as n
      from public.academic_lessons l
      join public.academic_course_modules m
        on m.id=l.module_id
      left join public.academic_lesson_sections s
        on s.lesson_id=l.id
      where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
        and m.module_key='M01'
      group by l.id
    ) q
    where q.n <> 16
  ) then
    raise exception
      'BIOINF M01 section distribution is not 16 per lesson.';
  end if;

  if exists (
    select 1
    from (
      select
        l.id,
        count(ti.*) as n
      from public.academic_lessons l
      join public.academic_course_modules m
        on m.id=l.module_id
      left join public.academic_teaching_intelligence ti
        on ti.lesson_id=l.id
      where m.course_id='8e120dae-f342-4c74-818f-98ab104bfe69'::uuid
        and m.module_key='M01'
      group by l.id
    ) q
    where q.n <> 10
  ) then
    raise exception
      'BIOINF M01 TI distribution is not 10 per lesson.';
  end if;

end;
$verify$;

commit;
