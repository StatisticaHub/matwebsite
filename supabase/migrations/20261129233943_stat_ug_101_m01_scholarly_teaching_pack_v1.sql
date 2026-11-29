-- ============================================================
-- MAT STAT-UG-101 · M01 SCHOLARLY TEACHING PACK v1
-- Foundations, Sets & Counting
--
-- 5 fully rendered lessons
-- 40 scholarly lesson sections
-- 30 teaching-intelligence records
--
-- All content remains DRAFT.
-- No delivery target is enabled.
-- ============================================================

begin;

-- ===== sample-spaces-events =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Learning goals and modelling discipline',
  $m01_sample_spaces_events_orientation$
Probability starts before calculation. A probabilistic analysis first decides what the uncertain experiment is, what an elementary outcome means, and which outcomes answer the question of interest.

By the end of this lesson, the learner should be able to distinguish:

- a **random experiment**;
- an **outcome** $\omega$;
- a **sample space** $\Omega$;
- an **event** $A\subseteq\Omega$.

They should also be able to construct a sample space, critique whether it retains enough information, and explain why equal likelihood is an additional modelling assumption rather than part of the definition of a sample space.

The basic modelling chain is

$$
\text{real process}
\longrightarrow
\text{experiment}
\longrightarrow
\Omega
\longrightarrow
\text{events}
\longrightarrow
P.
$$

A strong probability solution therefore begins with the model, not with a formula.
$m01_sample_spaces_events_orientation$,
  10,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'prerequisites',
  'prerequisite_check',
  'Prerequisite check: sets and notation',
  $m01_sample_spaces_events_prerequisites$
Probability uses the language of sets.

If $x$ is an element of a set $A$,

$$
x\in A.
$$

If every element of $A$ is also an element of $B$,

$$
A\subseteq B.
$$

The empty set is

$$
\varnothing.
$$

A key distinction is

$$
3\in\{1,2,3\}
$$

but

$$
\{3\}\subseteq\{1,2,3\}.
$$

In probability, this becomes the distinction between an **outcome**

$$
\omega\in\Omega
$$

and an **event**

$$
A\subseteq\Omega.
$$

### Diagnostic

For $\Omega=\{1,2,3,4,5,6\}$, classify each object:

- $4$;
- $\{4\}$;
- $\{2,4,6\}$;
- $\varnothing$;
- $\Omega$.

The first is an outcome; the remaining four are events.
$m01_sample_spaces_events_prerequisites$,
  20,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'formal-definitions',
  'theory',
  'Experiment, outcome, sample space and event',
  $m01_sample_spaces_events_formal_definitions$
A **random experiment** is a repeatable or conceptually repeatable procedure whose result is treated as uncertain.

An **outcome** is one elementary result of the experiment, usually denoted $\omega$.

The **sample space** is the collection of all elementary outcomes retained by the model:

$$
\Omega
=
\{\omega:\omega\text{ is an admissible elementary outcome}\}.
$$

An **event** is a subset of the sample space:

$$
A\subseteq\Omega.
$$

The event occurs when the realised outcome belongs to that subset:

$$
\omega\in A.
$$

For one die roll,

$$
\Omega=\{1,2,3,4,5,6\}.
$$

The event "even result" is

$$
A=\{2,4,6\}.
$$

The certain event is $\Omega$ and the impossible event is $\varnothing$.

Later the probability axioms imply

$$
P(\Omega)=1
\qquad\text{and}\qquad
P(\varnothing)=0.
$$
$m01_sample_spaces_events_formal_definitions$,
  30,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'space-types',
  'theory',
  'Finite, countable and continuous sample spaces',
  $m01_sample_spaces_events_space_types$
Sample spaces can have very different structures.

### Finite

Two coin tosses:

$$
\Omega=\{HH,HT,TH,TT\}.
$$

### Countably infinite

Toss until the first head. If the outcome is the toss number,

$$
\Omega=\{1,2,3,\ldots\}.
$$

### Uncountable

If $T$ is a non-negative lifetime,

$$
\Omega=[0,\infty).
$$

This distinction matters because

$$
P(A)=\frac{|A|}{|\Omega|}
$$

is valid only for special finite equiprobable models.

For a continuous model, it can be true that

$$
P(T=t)=0
$$

for every individual value $t$, while

$$
P(T\in[0,\infty))=1.
$$

This is not contradictory: probability mass need not be concentrated on individual points.
$m01_sample_spaces_events_space_types$,
  40,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'worked-example',
  'worked_example',
  'Worked example: two dice and model resolution',
  $m01_sample_spaces_events_worked_example$
Two standard dice are rolled.

A detailed sample space is

$$
\Omega
=
\{(i,j):i,j\in\{1,\ldots,6\}\}.
$$

Define

$$
A=\{(i,j):i+j=8\},
$$

so

$$
A=
\{(2,6),(3,5),(4,4),(5,3),(6,2)\}.
$$

A coarser sample space could be

$$
\Omega'=\{2,3,\ldots,12\},
$$

where only the sum is retained.

That coarser model can answer questions such as "is the sum 8?" but cannot answer "is the first die larger than the second?"

The lesson is structural:

> A sample space is a modelling representation, and its resolution must preserve the information required by the questions being asked.
$m01_sample_spaces_events_worked_example$,
  50,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'application',
  'application',
  'Applied example: clinical follow-up',
  $m01_sample_spaces_events_application$
Suppose a patient is followed for 30 days after treatment.

Possible representations include:

$$
\Omega_1=\{\text{admitted},\text{not admitted}\},
$$

or a time-to-first-admission representation such as

$$
\Omega_2=\{1,2,\ldots,30,\text{no admission by day 30}\}.
$$

The first model answers a binary endpoint question. The second preserves timing information.

A richer sample space could store a daily sequence of states.

This illustrates a general statistical-design principle:

> What is recorded determines what can later be estimated.

Probability modelling and data collection are therefore closely linked.
$m01_sample_spaces_events_application$,
  60,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'misconceptions',
  'misconception',
  'Common failure modes',
  $m01_sample_spaces_events_misconceptions$
### Outcome versus event

An outcome $\omega$ is an element. An event $A$ is a subset.

### Sample space versus physical reality

The sample space is a mathematical abstraction chosen for a purpose.

### Possible versus equally likely

Listing possible outcomes does **not** imply that they have equal probability.

### Counting versus probability

"Favourable over total" is not a universal probability definition.

### Coarse versus incorrect

A coarse sample space can be perfectly valid if it retains all information required by the question.
$m01_sample_spaces_events_misconceptions$,
  70,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Practice and mastery',
  $m01_sample_spaces_events_mastery$
### Practice

1. Construct a sample space for three pass/fail components.
2. Write the event "exactly one fails."
3. Construct a sample space for the waiting time until first success.
4. Explain why $\{2,\ldots,12\}$ is inadequate for some two-dice questions.
5. Give two different sample spaces for the same real-world experiment.

### Mastery criteria

The learner can:

- define experiment, outcome, sample space and event precisely;
- distinguish $\in$ from $\subseteq$;
- identify finite, countable and uncountable spaces;
- justify whether a representation retains enough information;
- explain why equal likelihood is not automatic.

### Exit question

Two dice are rolled. Is the sum-only sample space sufficient to answer:

- whether the sum is 9? **Yes**.
- whether the dice match? **No**.
- whether the sum exceeds 8? **Yes**.
- whether the first die is 6? **No**.
$m01_sample_spaces_events_mastery$,
  80,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== set-operations-probability =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Learning goals',
  $m01_set_operations_probability_orientation$
Events are sets, so probability inherits the logic of set operations.

The learner should become fluent with:

$$
A\cup B,\qquad
A\cap B,\qquad
A^c,\qquad
A\setminus B,\qquad
A\triangle B.
$$

They should be able to translate phrases such as "at least one", "both", "neither", "exactly one" and "but not" into set notation, prove De Morgan's laws, and distinguish disjointness from independence.
$m01_set_operations_probability_orientation$,
  10,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'core-operations',
  'theory',
  'Union, intersection, complement and difference',
  $m01_set_operations_probability_core_operations$
For events $A,B\subseteq\Omega$:

### Union

$$
A\cup B
=
\{\omega:\omega\in A\text{ or }\omega\in B\}.
$$

It means **at least one** occurs.

### Intersection

$$
A\cap B
=
\{\omega:\omega\in A\text{ and }\omega\in B\}.
$$

It means both occur.

### Complement

$$
A^c=\Omega\setminus A.
$$

It means $A$ does not occur.

### Difference

$$
A\setminus B=A\cap B^c.
$$

It means $A$ occurs but $B$ does not.
$m01_set_operations_probability_core_operations$,
  20,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'symmetric-disjoint',
  'theory',
  'Symmetric difference and disjoint events',
  $m01_set_operations_probability_symmetric_disjoint$
The symmetric difference is

$$
A\triangle B
=
(A\setminus B)\cup(B\setminus A).
$$

It means **exactly one** of the two events occurs.

An equivalent form is

$$
A\triangle B
=
(A\cup B)\setminus(A\cap B).
$$

Events are **disjoint** if

$$
A\cap B=\varnothing.
$$

Disjointness is a logical statement: the events cannot occur simultaneously.

It is not the same as independence. That distinction becomes crucial later.
$m01_set_operations_probability_symmetric_disjoint$,
  30,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'event-algebra',
  'theory',
  'Algebra of events',
  $m01_set_operations_probability_event_algebra$
For events $A,B,C$:

### Commutative

$$
A\cup B=B\cup A,
\qquad
A\cap B=B\cap A.
$$

### Associative

$$
(A\cup B)\cup C=A\cup(B\cup C),
$$

$$
(A\cap B)\cap C=A\cap(B\cap C).
$$

### Distributive

$$
A\cap(B\cup C)
=
(A\cap B)\cup(A\cap C),
$$

$$
A\cup(B\cap C)
=
(A\cup B)\cap(A\cup C).
$$

These identities are not decorative algebra. They let us reformulate probability events into forms that are easier to calculate.
$m01_set_operations_probability_event_algebra$,
  40,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'demorgan-proof',
  'proof',
  'De Morgan''s laws',
  $m01_set_operations_probability_demorgan_proof$
De Morgan's laws are

$$
(A\cup B)^c=A^c\cap B^c,
$$

and

$$
(A\cap B)^c=A^c\cup B^c.
$$

To prove the first, take an arbitrary $\omega\in\Omega$.

$$
\omega\in(A\cup B)^c
$$

means

$$
\omega\notin A\cup B.
$$

This means

$$
\omega\notin A
\quad\text{and}\quad
\omega\notin B,
$$

which is equivalent to

$$
\omega\in A^c\cap B^c.
$$

Thus the two sets have exactly the same elements.

For finite collections,

$$
\left(\bigcup_{i=1}^n A_i\right)^c
=
\bigcap_{i=1}^n A_i^c.
$$
$m01_set_operations_probability_demorgan_proof$,
  50,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'translation',
  'worked_example',
  'Translating language into events',
  $m01_set_operations_probability_translation$
Let

$$
A=\{\text{passes Statistics}\},
\qquad
B=\{\text{passes Mathematics}\}.
$$

Then:

- at least one:

$$
A\cup B;
$$

- both:

$$
A\cap B;
$$

- neither:

$$
A^c\cap B^c=(A\cup B)^c;
$$

- exactly one:

$$
A\triangle B;
$$

- Statistics but not Mathematics:

$$
A\cap B^c;
$$

- not both:

$$
(A\cap B)^c=A^c\cup B^c.
$$

"Neither" and "not both" are different statements.
$m01_set_operations_probability_translation$,
  60,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'misconceptions',
  'misconception',
  'Common event-logic errors',
  $m01_set_operations_probability_misconceptions$
### Exclusive versus inclusive "or"

In mathematics,

$$
A\cup B
$$

normally includes outcomes in which both occur.

### "Neither" versus "not both"

Neither:

$$
A^c\cap B^c.
$$

Not both:

$$
A^c\cup B^c.
$$

### Disjoint versus independent

Disjoint events satisfy

$$
A\cap B=\varnothing.
$$

Independence later concerns multiplication of probabilities.

### Diagram dependence

A Venn diagram can support intuition, but a proof should use membership logic or set identities.
$m01_set_operations_probability_misconceptions$,
  70,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Practice and mastery',
  $m01_set_operations_probability_mastery$
Translate:

1. $A$ occurs but $B$ does not.
2. At least one of $A,B,C$ occurs.
3. None occurs.
4. Exactly one of $A,B$ occurs.
5. $A$ and $B$ occur but $C$ does not.

Answers:

$$
A\cap B^c,
$$

$$
A\cup B\cup C,
$$

$$
A^c\cap B^c\cap C^c,
$$

$$
A\triangle B,
$$

$$
A\cap B\cap C^c.
$$

### Exit proof

Show

$$
A\setminus(B\cup C)
=
(A\setminus B)\cap(A\setminus C).
$$

Start with

$$
A\setminus(B\cup C)
=
A\cap(B\cup C)^c
=
A\cap B^c\cap C^c.
$$

The right-hand side simplifies to the same expression.
$m01_set_operations_probability_mastery$,
  80,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== counting-principles =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Learning goals: structure before formula',
  $m01_counting_principles_orientation$
In finite probability, the difficult part is often not arithmetic but identifying the correct counting structure.

Before using any formula, ask:

1. What is one complete outcome?
2. Does order matter?
3. Is replacement allowed?
4. Are objects distinguishable?
5. Are the cases disjoint?

The learner should be able to derive and apply product-rule counts, permutations, combinations, multinomial coefficients and stars-and-bars counts.
$m01_counting_principles_orientation$,
  10,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'sum-product',
  'theory',
  'Sum and product rules',
  $m01_counting_principles_sum_product$
### Sum rule

If a task can occur through disjoint alternatives containing

$$
n_1,\ldots,n_k
$$

possibilities, the total is

$$
n_1+\cdots+n_k.
$$

### Product rule

If an outcome is built through successive stages with

$$
n_1,\ldots,n_k
$$

choices, the total is

$$
n_1n_2\cdots n_k.
$$

Example: two letters followed by three digits, with repetition allowed:

$$
26^2\cdot10^3.
$$

Most finite counting formulas are refinements of these two rules.
$m01_counting_principles_sum_product$,
  20,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'permutations',
  'theory',
  'Factorials and ordered selections',
  $m01_counting_principles_permutations$
For positive integer $n$,

$$
n!=n(n-1)\cdots2\cdot1,
$$

with

$$
0!=1.
$$

The number of arrangements of $n$ distinct objects is

$$
n!.
$$

The number of ordered selections of $r$ distinct objects from $n$ without replacement is

$$
P(n,r)
=
n(n-1)\cdots(n-r+1)
=
\frac{n!}{(n-r)!}.
$$

The derivation is the product rule: there are $n$ choices for the first position, $n-1$ for the second, and so on.
$m01_counting_principles_permutations$,
  30,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'combinations',
  'theory',
  'Combinations and binomial coefficients',
  $m01_counting_principles_combinations$
If order does not matter, each selected set of $r$ objects appears in

$$
r!
$$

different orders.

Therefore

$$
\binom nr
=
\frac{n!}{r!(n-r)!}.
$$

The symmetry identity

$$
\binom nr=\binom n{n-r}
$$

means that choosing the included $r$ objects is equivalent to choosing the excluded $n-r$ objects.
$m01_counting_principles_combinations$,
  40,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'four-cases',
  'theory',
  'Order and replacement: four core structures',
  $m01_counting_principles_four_cases$
For $r$ selections from $n$ categories:

| Replacement | Order | Count |
|---|---|---:|
| with replacement | matters | $n^r$ |
| without replacement | matters | $\dfrac{n!}{(n-r)!}$ |
| without replacement | does not matter | $\binom nr$ |
| with replacement | does not matter | $\binom{n+r-1}{r}$ |

The final row is combinations with repetition.

It also counts non-negative integer solutions of

$$
x_1+\cdots+x_n=r.
$$
$m01_counting_principles_four_cases$,
  50,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'multinomial',
  'theory',
  'Multinomial coefficients',
  $m01_counting_principles_multinomial$
If $n$ objects are divided into labelled groups of sizes

$$
n_1,\ldots,n_k,
\qquad
n_1+\cdots+n_k=n,
$$

the count is

$$
\binom{n}{n_1,\ldots,n_k}
=
\frac{n!}{n_1!\cdots n_k!}.
$$

For repeated letters, the same formula removes duplicate arrangements.

Example: **STATISTICS** has multiplicities $3,3,2,1,1$, so the number of distinct arrangements is

$$
\frac{10!}{3!3!2!}.
$$
$m01_counting_principles_multinomial$,
  60,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'pascal-proof',
  'proof',
  'Combinatorial proof of Pascal''s identity',
  $m01_counting_principles_pascal_proof$
Pascal's identity is

$$
\binom nr
=
\binom{n-1}{r}
+
\binom{n-1}{r-1}.
$$

Choose an $r$-person committee from $n$ people and single out Alex.

Every committee is in exactly one of two cases.

- Alex is excluded: $\binom{n-1}{r}$.
- Alex is included: choose the other $r-1$ members in $\binom{n-1}{r-1}$ ways.

Adding the disjoint cases proves the identity.

This is a **story proof**: the same set of objects is counted in two different ways.
$m01_counting_principles_pascal_proof$,
  70,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Worked examples, failure modes and mastery',
  $m01_counting_principles_mastery$
### Examples

Choose 4 students from 12:

$$
\binom{12}{4}.
$$

Fill three distinct offices from 12:

$$
12\cdot11\cdot10.
$$

Allocate 8 identical units among 4 labelled clinics:

$$
\binom{11}{8}.
$$

### Common errors

- using $\binom nr$ when order matters;
- using $n^r$ without replacement;
- adding overlapping cases;
- treating identical objects as distinct;
- applying stars and bars to distinguishable objects.

### Exit problem

From 10 women and 8 men choose a committee of 5 with at least 3 women:

$$
\binom{10}{3}\binom82
+
\binom{10}{4}\binom81
+
\binom{10}{5}.
$$

The important feature is that the cases are exhaustive and mutually exclusive.
$m01_counting_principles_mastery$,
  80,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== combinatorial-probability =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Learning goals',
  $m01_combinatorial_probability_orientation$
This lesson connects counting to probability in finite **equiprobable** spaces.

The learner should be able to:

- state the finite equiprobable probability formula with its assumptions;
- recognise when elementary outcomes are not equally likely;
- design an efficient equiprobable sample space;
- solve card, urn and allocation probabilities;
- use complements strategically;
- derive the hypergeometric structure;
- explain why "favourable over total" is not a universal definition.
$m01_combinatorial_probability_orientation$,
  10,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'classical-model',
  'theory',
  'Finite equiprobable probability',
  $m01_combinatorial_probability_classical_model$
Let $\Omega$ be finite and suppose every elementary outcome is equally likely.

If

$$
|\Omega|=N,
$$

each singleton has probability $1/N$, so for $A\subseteq\Omega$,

$$
P(A)
=
\frac{|A|}{|\Omega|}.
$$

This formula requires both:

1. a finite sample space;
2. equiprobable elementary outcomes.

For a biased die, counting faces is insufficient because the six singleton probabilities need not be equal.
$m01_combinatorial_probability_classical_model$,
  20,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'model-design',
  'worked_example',
  'Why dice totals are not equiprobable',
  $m01_combinatorial_probability_model_design$
For two fair dice, the totals

$$
2,3,\ldots,12
$$

are not equally likely.

The correct symmetric elementary outcomes are ordered pairs

$$
(i,j),\qquad i,j\in\{1,\ldots,6\}.
$$

There are $36$ equally likely pairs.

For total 7 there are six favourable pairs, so

$$
P(\text{sum}=7)=\frac6{36}=\frac16.
$$

For total 12 there is only one favourable pair, so

$$
P(\text{sum}=12)=\frac1{36}.
$$

Equal possibility labels do not imply equal probabilities.
$m01_combinatorial_probability_model_design$,
  30,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'cards',
  'worked_example',
  'Card hands and consistent counting',
  $m01_combinatorial_probability_cards$
A 5-card hand is selected uniformly from a 52-card deck.

Use unordered hands:

$$
|\Omega|=\binom{52}{5}.
$$

For exactly two aces:

$$
|A|
=
\binom42\binom{48}{3}.
$$

Therefore

$$
P(A)
=
\frac{
\binom42\binom{48}{3}
}{
\binom{52}{5}
}.
$$

The numerator and denominator use the same representation: unordered 5-card hands.

Mixing an ordered denominator with an unordered numerator is a classic source of error.
$m01_combinatorial_probability_cards$,
  40,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'hypergeometric',
  'derivation',
  'Sampling without replacement and the hypergeometric form',
  $m01_combinatorial_probability_hypergeometric$
Suppose a population contains:

- $K$ success items;
- $N-K$ non-success items.

Choose $n$ items uniformly without replacement.

To obtain exactly $x$ successes:

- choose $x$ from the $K$ successes;
- choose $n-x$ from the $N-K$ others.

The favourable count is

$$
\binom Kx
\binom{N-K}{n-x}.
$$

The total number of samples is

$$
\binom Nn.
$$

Thus

$$
P(X=x)
=
\frac{
\binom Kx
\binom{N-K}{n-x}
}{
\binom Nn
}.
$$

This is the combinatorial foundation of the hypergeometric distribution.
$m01_combinatorial_probability_hypergeometric$,
  50,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'complements',
  'theory',
  'Complementary counting',
  $m01_combinatorial_probability_complements$
For events described by "at least one", the complement is often simpler.

In the simplified birthday model with independent uniform birthdays,

$$
A=\{\text{at least one shared birthday}\}.
$$

Then

$$
A^c=\{\text{all birthdays distinct}\}.
$$

For $n\le365$,

$$
P(A^c)
=
\frac{
365\cdot364\cdots(365-n+1)
}{
365^n
}.
$$

Therefore

$$
P(A)
=
1-P(A^c).
$$

This strategy avoids overlapping direct cases.
$m01_combinatorial_probability_complements$,
  60,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'vandermonde',
  'proof',
  'Vandermonde''s identity as a story proof',
  $m01_combinatorial_probability_vandermonde$
Choose an $r$-person committee from two groups of sizes $m$ and $n$.

Direct counting gives

$$
\binom{m+n}{r}.
$$

Alternatively, if exactly $k$ members come from the first group, there are

$$
\binom mk
\binom n{r-k}
$$

committees.

Summing over feasible $k$ gives

$$
\binom{m+n}{r}
=
\sum_k
\binom mk
\binom n{r-k}.
$$

This is Vandermonde's identity.

Probability and combinatorics repeatedly use this principle: count the same finite set in two structurally different ways.
$m01_combinatorial_probability_vandermonde$,
  70,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Failure modes and mastery',
  $m01_combinatorial_probability_mastery$
### Failure modes

- treating non-equiprobable labels as equally likely;
- changing representation between numerator and denominator;
- ignoring replacement;
- double-counting overlapping "at least" cases;
- assuming fairness without justification.

### Practice

1. Find $P(\text{sum}\ge10)$ for two fair dice.
2. Find the probability a 5-card hand contains at least one ace.
3. From 9 women and 7 men, choose 4 uniformly. Find the probability of exactly 2 women.
4. An urn has 6 white and 4 black balls. Draw 3 without replacement. Find the probability all are white.

### Mastery criterion

The learner can justify equiprobability before calculating and can explain why a chosen sample-space representation is appropriate.
$m01_combinatorial_probability_mastery$,
  80,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- ===== foundations-problem-class =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Purpose of the problem class',
  $m01_foundations_problem_class_orientation$
This lesson is a cumulative M01 diagnostic.

The learner must now integrate:

$$
\text{sample-space design}
+
\text{event algebra}
+
\text{counting}
+
\text{equiprobability}.
$$

The tutor should classify each incorrect solution by the earliest failing layer:

1. model;
2. event logic;
3. counting structure;
4. case partition;
5. arithmetic.

Intervene at the earliest incorrect layer rather than fixing only the final calculation.
$m01_foundations_problem_class_orientation$,
  10,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'diagnostic',
  'prerequisite_check',
  'Rapid diagnostic',
  $m01_foundations_problem_class_diagnostic$
Answer briefly.

1. Is an event an outcome or a set of outcomes?
2. Why are two-dice totals not equiprobable?
3. Translate "neither $A$ nor $B$."
4. Translate "exactly one of $A,B$."
5. When is $\binom nr$ appropriate?
6. How many binary strings of length 8 exist?
7. How many contain exactly three 1s?
8. What assumption is required for $P(A)=|A|/|\Omega|$?
9. Why is complement counting useful for "at least one"?
10. State one difference between disjointness and independence.

The diagnostic is not only for scoring. It identifies the learner's failure mode.
$m01_foundations_problem_class_diagnostic$,
  20,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'core-problems',
  'practice',
  'Core problem set',
  $m01_foundations_problem_class_core_problems$
### 1. Sample-space resolution

Two fair coins are tossed but only the number of heads is recorded.

- Give the recorded sample space.
- Are those outcomes equiprobable?
- Give a finer equiprobable sample space.

### 2. Event algebra

For events $A,B,C$, express:

- exactly two occur;
- at least two occur;
- $A$ occurs but neither $B$ nor $C$;
- not all three occur.

### 3. Password counting

A password has 3 distinct letters followed by 2 distinct digits. Count the possibilities.

### 4. Committee

A department has 8 statisticians, 5 epidemiologists and 4 programmers. Choose a 5-person panel containing at least 2 statisticians, at least 1 epidemiologist and at least 1 programmer.

### 5. Cards

A 5-card hand is chosen uniformly. Find:

- exactly 2 kings;
- at least 1 king;
- exactly 2 kings and exactly 1 ace.

### 6. Urn

An urn contains 8 red, 6 blue and 4 green balls. Draw 5 without replacement. Find the probability of exactly 2 red, 2 blue and 1 green.

### 7. Allocation

Allocate 10 identical datasets among 4 labelled analysts. Count:

- all allocations;
- allocations in which each analyst receives at least one.

### 8. Dice

For two fair dice, find the probability that:

- the sum is prime;
- the first die exceeds the second;
- the maximum is 5;
- at least one die is 6.

### 9. Birthday complement

Derive the probability that at least two of $n$ people share a birthday under the simplified 365-day model.

### 10. Story proof

Prove

$$
\sum_k
\binom mk
\binom n{r-k}
=
\binom{m+n}{r}
$$

using a committee argument.
$m01_foundations_problem_class_core_problems$,
  30,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'solutions-a',
  'worked_example',
  'Solutions: Problems 1–5',
  $m01_foundations_problem_class_solutions_a$
### Problem 1

Recorded space:

$$
\{0,1,2\}.
$$

It is not equiprobable:

$$
P(0)=\frac14,\qquad
P(1)=\frac12,\qquad
P(2)=\frac14.
$$

Finer space:

$$
\{HH,HT,TH,TT\}.
$$

### Problem 2

Exactly two:

$$
(A\cap B\cap C^c)
\cup
(A\cap C\cap B^c)
\cup
(B\cap C\cap A^c).
$$

At least two:

$$
(A\cap B)\cup(A\cap C)\cup(B\cap C).
$$

$A$ but neither $B$ nor $C$:

$$
A\cap B^c\cap C^c.
$$

Not all:

$$
(A\cap B\cap C)^c.
$$

### Problem 3

$$
26\cdot25\cdot24\cdot10\cdot9.
$$

### Problem 4

Feasible profession counts are

$$
(2,1,2),\quad
(2,2,1),\quad
(3,1,1).
$$

Hence

$$
\binom82\binom51\binom42
+
\binom82\binom52\binom41
+
\binom83\binom51\binom41.
$$

### Problem 5

Total hands:

$$
\binom{52}{5}.
$$

Exactly 2 kings:

$$
\frac{\binom42\binom{48}{3}}{\binom{52}{5}}.
$$

At least 1 king:

$$
1-\frac{\binom{48}{5}}{\binom{52}{5}}.
$$

Exactly 2 kings and 1 ace:

$$
\frac{\binom42\binom41\binom{44}{2}}{\binom{52}{5}}.
$$
$m01_foundations_problem_class_solutions_a$,
  40,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'solutions-b',
  'worked_example',
  'Solutions: Problems 6–10',
  $m01_foundations_problem_class_solutions_b$
### Problem 6

$$
P
=
\frac{
\binom82\binom62\binom41
}{
\binom{18}{5}
}.
$$

### Problem 7

All non-negative allocations:

$$
\binom{13}{3}.
$$

If all receive at least one, set $y_i=x_i-1$:

$$
y_1+\cdots+y_4=6,
$$

giving

$$
\binom93.
$$

### Problem 8

There are 36 ordered die pairs.

Prime sums $2,3,5,7,11$ have counts

$$
1+2+4+6+2=15,
$$

so

$$
P(\text{prime sum})=\frac5{12}.
$$

By symmetry,

$$
P(D_1>D_2)=\frac{15}{36}=\frac5{12}.
$$

For maximum 5:

$$
25-16=9
$$

favourable pairs, hence

$$
\frac14.
$$

At least one 6:

$$
1-\frac{25}{36}
=
\frac{11}{36}.
$$

### Problem 9

For $n\le365$,

$$
P(\text{all distinct})
=
\frac{
365\cdot364\cdots(365-n+1)
}{
365^n
}.
$$

Thus

$$
P(\text{at least one match})
=
1-P(\text{all distinct}).
$$

### Problem 10

Both sides count $r$-person committees selected from two groups of sizes $m$ and $n$: directly on the right, or by conditioning the count on exactly $k$ selected from the first group on the left.
$m01_foundations_problem_class_solutions_b$,
  50,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'challenge',
  'extension',
  'Challenge layer',
  $m01_foundations_problem_class_challenge$
### Derangements

Five letters are randomly placed into five addressed envelopes.

Using inclusion–exclusion,

$$
!5
=
5!
-\binom51 4!
+\binom52 3!
-\binom53 2!
+\binom54 1!
-\binom55 0!.
$$

The probability of no correct match is

$$
\frac{!5}{5!}.
$$

### Model critique

A researcher says:

> "There are four severity categories, so each category has probability $1/4$."

Explain why the conclusion does not follow.

### Sampling challenge

A class contains 20 students, of whom 8 are postgraduate. Five are chosen uniformly without replacement.

Express the probability that at least two selected students are postgraduate as a sum of disjoint hypergeometric terms.
$m01_foundations_problem_class_challenge$,
  60,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'tutor-rubric',
  'mastery_check',
  'Tutor calibration rubric',
  $m01_foundations_problem_class_tutor_rubric$
A tutor should not pass M01 merely by obtaining numerical answers.

They should be able to:

- choose and defend a sample space;
- explain outcome versus event;
- prove De Morgan's laws;
- derive combinations from ordered selections;
- identify order/replacement/distinguishability;
- justify equiprobability;
- use complementary counting strategically;
- diagnose a flawed student solution.

### Internal readiness threshold

For MAT tutor readiness:

- at least 80% of core problems solved without notes;
- no persistent event/outcome confusion;
- reliable event algebra;
- correct counting classification;
- explicit model justification;
- ability to explain at least one problem using two different methods.
$m01_foundations_problem_class_tutor_rubric$,
  70,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_lesson_sections (
  lesson_id, section_key, section_type, title, body,
  sort_order, lifecycle_status
)
select
  lesson_row.id,
  'module-summary',
  'summary',
  'M01 synthesis',
  $m01_foundations_problem_class_module_summary$
M01 established the language and finite combinatorial machinery of probability:

$$
\text{experiment}
\to
\Omega
\to
\text{events}
\to
\text{set algebra}
\to
\text{counting}
\to
P.
$$

The learner should now understand that:

- outcomes are elements;
- events are subsets;
- set operations encode logical statements;
- counting depends on order, replacement and distinguishability;
- combinatorial probability requires justified equiprobability;
- representation choice can simplify or invalidate a probability argument.

M02 can now introduce probability axioms, addition rules, conditioning, Bayes' theorem and independence on a rigorous foundation.
$m01_foundations_problem_class_module_summary$,
  80,
  'draft'
from lesson_row
on conflict (lesson_id, section_key) do update
set
  section_type = excluded.section_type,
  title = excluded.title,
  body = excluded.body,
  sort_order = excluded.sort_order,
  lifecycle_status = 'draft',
  updated_at = now();

-- Replace only this authored M01 teaching-intelligence pack on replay.
delete from public.academic_teaching_intelligence ti
using public.academic_lessons l,
      public.academic_course_modules m,
      public.academic_courses c
where ti.lesson_id = l.id
  and l.module_id = m.id
  and m.course_id = c.id
  and c.code = 'STAT-UG-101'
  and m.module_key = 'M01'
  and ti.title like 'M01 ·%';

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M01 · L1 · Teaching progression',
  $m01_sample_spaces_events_ti_1$
Use **concrete → representational → formal** progression. Start with a familiar experiment, ask the learner to list possible outcomes, separate an outcome from a yes/no question about outcomes, then introduce $\Omega$ and $A\subseteq\Omega$. End with two different sample spaces for the same experiment so the learner understands modelling resolution.
$m01_sample_spaces_events_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M01 · L1 · Explanation variants',
  $m01_sample_spaces_events_ti_2$
**Intuitive:** sample space = menu of elementary possibilities; event = question answered yes/no after the outcome is known.

**Mathematical:** $\omega\in\Omega$ and $A\subseteq\Omega$.

**Computational:** outcomes can be enumerated objects; an event is a Boolean filter.

**Applied:** the representation chosen for a clinical endpoint determines which questions are answerable.
$m01_sample_spaces_events_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'misconception',
  'M01 · L1 · Misconception diagnostic',
  $m01_sample_spaces_events_ti_3$
Ask: for $\Omega=\{1,\ldots,6\}$, is $\{6\}$ an outcome or an event? Desired answer: $6$ is an outcome; $\{6\}$ is a singleton event. If this fails, return to element-versus-subset notation.
$m01_sample_spaces_events_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M01 · L1 · Diagnostic questions',
  $m01_sample_spaces_events_ti_4$
Can two sample spaces represent the same experiment? Is every sample space equiprobable? Why can a sum-only dice space lose information? Give an impossible event and certain event. Construct a space for waiting time until first success.
$m01_sample_spaces_events_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M01 · L1 · Socratic sequence',
  $m01_sample_spaces_events_ti_5$
For two coin tosses ask: What can happen? Does order matter? What is one elementary outcome? What is $\Omega$? Which subset means exactly one head? Could we instead use $\{0,1,2\}$? What information would that lose?
$m01_sample_spaces_events_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'sample-spaces-events'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M01 · L1 · Mastery criterion',
  $m01_sample_spaces_events_ti_6$
Mastery requires constructing and critiquing sample spaces, not repeating definitions. The learner should handle one novel finite and one continuous example and explicitly separate possibility from equal likelihood.
$m01_sample_spaces_events_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M01 · L2 · Teaching progression',
  $m01_set_operations_probability_ti_1$
Start with ordinary language: both, at least one, neither, exactly one, but not. Make the learner represent the meaning before introducing symbols. Move from concrete subsets to algebraic identities and only then to proofs.
$m01_set_operations_probability_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M01 · L2 · Explanation variants',
  $m01_set_operations_probability_ti_2$
Logic view: union = OR, intersection = AND, complement = NOT. Set view: operations combine subsets of $\Omega$. Programming view: event membership is a Boolean predicate. Exam view: translate first, simplify second, calculate last.
$m01_set_operations_probability_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'misconception',
  'M01 · L2 · Misconception diagnostic',
  $m01_set_operations_probability_ti_3$
Compare $(A\cap B)^c$ with $A^c\cap B^c$. If the learner calls both "neither", use a truth table or explicit four-region example before returning to De Morgan's laws.
$m01_set_operations_probability_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M01 · L2 · Diagnostic questions',
  $m01_set_operations_probability_ti_4$
Translate exactly one. Translate at least one fails. Define disjointness. Is disjointness independence? Prove one De Morgan law using element membership.
$m01_set_operations_probability_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M01 · L2 · Socratic sequence',
  $m01_set_operations_probability_ti_5$
Ask: what outcomes are in $A\cup B$? Which outcomes are excluded from its complement? What must therefore be true about membership in $A$ and $B$? Guide the learner to $(A\cup B)^c=A^c\cap B^c$ without stating it first.
$m01_set_operations_probability_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'set-operations-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M01 · L2 · Mastery criterion',
  $m01_set_operations_probability_ti_6$
The learner translates three-event statements, simplifies expressions and proves De Morgan's laws without relying exclusively on a diagram.
$m01_set_operations_probability_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M01 · L3 · Teaching progression',
  $m01_counting_principles_ti_1$
Require structural classification before formulas: outcome, order, replacement, distinguishability, disjoint cases. Derive formulas from the product and sum rules rather than presenting a memorisation table first.
$m01_counting_principles_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M01 · L3 · Explanation variants',
  $m01_counting_principles_ti_2$
Permutation = fill labelled positions. Combination = choose an unordered subset. Stars and bars = allocate identical units among labelled categories. Multinomial = arrange objects with repeated category counts.
$m01_counting_principles_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'misconception',
  'M01 · L3 · Misconception diagnostic',
  $m01_counting_principles_ti_3$
Compare "choose 3 students from 10" with "choose president, secretary and treasurer from 10." If the learner uses the same count, order has not been internalised.
$m01_counting_principles_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M01 · L3 · Diagnostic questions',
  $m01_counting_principles_ti_4$
Why divide $P(n,r)$ by $r!$ to obtain $\binom nr$? When does $n^r$ apply? When does stars-and-bars apply? What changes under no replacement? Explain a multinomial coefficient in words.
$m01_counting_principles_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M01 · L3 · Socratic sequence',
  $m01_counting_principles_ti_5$
For committee selection, temporarily label the selected positions. Count ordered selections. Ask how many orderings correspond to the same committee. Divide by that multiplicity and derive $\binom nr$.
$m01_counting_principles_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'counting-principles'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M01 · L3 · Mastery criterion',
  $m01_counting_principles_ti_6$
The learner correctly classifies unfamiliar counting problems and can derive permutation and combination formulas. They can also detect overlapping cases before using the sum rule.
$m01_counting_principles_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M01 · L4 · Teaching progression',
  $m01_combinatorial_probability_ti_1$
Never teach "favourable over total" as a universal definition. First establish symmetry/equiprobability, then count. Use dice totals immediately as a counterexample to naive equal-likelihood reasoning.
$m01_combinatorial_probability_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M01 · L4 · Explanation variants',
  $m01_combinatorial_probability_ti_2$
Symmetry view: equal probabilities follow from a justified randomisation. Counting view: probability becomes a ratio only after symmetry is established. Model-design view: choose elementary outcomes that make the symmetry visible.
$m01_combinatorial_probability_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'misconception',
  'M01 · L4 · Misconception diagnostic',
  $m01_combinatorial_probability_ti_3$
Ask whether $P(\text{sum}=12)$ for two dice equals $1/11$. If yes, enumerate ordered pairs and compare the number of ways to obtain 7 and 12.
$m01_combinatorial_probability_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M01 · L4 · Diagnostic questions',
  $m01_combinatorial_probability_ti_4$
What assumptions justify $P(A)=|A|/|\Omega|$? Why are uniformly dealt 5-card hands equiprobable? When should a complement be used? Derive the hypergeometric numerator. Give a story proof of Vandermonde.
$m01_combinatorial_probability_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M01 · L4 · Socratic sequence',
  $m01_combinatorial_probability_ti_5$
For the birthday problem ask: Is direct counting easy? What is the complement? How many choices for the first birthday? The second if distinct? Continue. How is the complement converted back to the desired probability?
$m01_combinatorial_probability_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'combinatorial-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M01 · L4 · Mastery criterion',
  $m01_combinatorial_probability_ti_6$
The learner justifies equiprobability, keeps numerator and denominator in the same representation, solves card/urn problems and rejects invalid naive counting.
$m01_combinatorial_probability_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M01 · L5 · Problem-class facilitation',
  $m01_foundations_problem_class_ti_1$
Run this as a diagnostic workshop. Give the rapid diagnostic first, classify error types, then choose problems that target the failure. Require a verbal model justification before algebra. Finish with an oral defence or alternative-solution task.
$m01_foundations_problem_class_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M01 · L5 · Multiple-solution expectation',
  $m01_foundations_problem_class_ti_2$
Strong tutors should compare direct versus complement counting, ordered versus unordered spaces, factorial algebra versus story proofs, and enumeration versus symmetry. Multiple correct methods should be evaluated for clarity and efficiency.
$m01_foundations_problem_class_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'misconception',
  'M01 · L5 · Error taxonomy',
  $m01_foundations_problem_class_ti_3$
Classify errors as model, event logic, counting structure, case partition, or arithmetic. Intervene at the earliest incorrect layer. Do not repair arithmetic when the probability model itself is wrong.
$m01_foundations_problem_class_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M01 · L5 · Oral-viva prompts',
  $m01_foundations_problem_class_ti_4$
Why are dice totals not equiprobable? When can two sample spaces both be valid? Prove De Morgan without a diagram. Derive $\binom nr$. Why does hypergeometric sampling use combinations? Give a case where complement counting is superior.
$m01_foundations_problem_class_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M01 · L5 · Tutor diagnostic protocol',
  $m01_foundations_problem_class_ti_5$
For any flawed solution ask: What is one elementary outcome? What is the sample space? Why are outcomes equally likely? What event is being counted? Does order matter? Are cases disjoint? Can the result be checked using another representation?
$m01_foundations_problem_class_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01'
    and l.slug = 'foundations-problem-class'
)
insert into public.academic_teaching_intelligence (
  lesson_id, intelligence_type, title, body,
  intended_for, learner_level, rigor_level,
  lifecycle_status, sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M01 · L5 · Module mastery criterion',
  $m01_foundations_problem_class_ti_6$
For MAT tutor readiness: solve at least 80% of core problems without notes, show no persistent event/outcome confusion, use reliable set algebra and counting classification, justify equiprobability, and diagnose a flawed learner solution.
$m01_foundations_problem_class_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
from lesson_row;

do $verify$
declare
  v_module uuid;
  v_lessons integer;
  v_sections integer;
  v_ti integer;
  v_bad integer;
  v_delivery integer;
begin
  select m.id
  into v_module
  from public.academic_course_modules m
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M01';

  if v_module is null then
    raise exception 'STAT-UG-101 M01 not found.';
  end if;

  select count(*)
  into v_lessons
  from public.academic_lessons
  where module_id = v_module
    and lesson_number between 1 and 5;

  if v_lessons <> 5 then
    raise exception 'M01 expected 5 lessons, found %.', v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id = s.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 1 and 5;

  if v_sections <> 40 then
    raise exception 'M01 expected 40 sections, found %.', v_sections;
  end if;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id = ti.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 1 and 5
    and ti.title like 'M01 ·%';

  if v_ti <> 30 then
    raise exception 'M01 expected 30 teaching items, found %.', v_ti;
  end if;

  select count(*)
  into v_bad
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id = s.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 1 and 5
    and s.lifecycle_status <> 'draft';

  if v_bad <> 0 then
    raise exception 'M01 has non-draft scholarly sections.';
  end if;

  select count(*)
  into v_delivery
  from public.academic_delivery_bindings b
  join public.academic_lessons l on l.id = b.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 1 and 5
    and b.enabled = true;

  if v_delivery <> 0 then
    raise exception 'M01 delivery is unexpectedly enabled.';
  end if;
end;
$verify$;

commit;
