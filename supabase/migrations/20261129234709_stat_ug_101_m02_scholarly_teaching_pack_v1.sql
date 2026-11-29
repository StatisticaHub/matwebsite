-- ============================================================
-- MAT STAT-UG-101 · M02 SCHOLARLY TEACHING PACK v1
-- Probability Laws, Conditioning & Independence
--
-- Progressive increase from M01:
--   6 lessons
--   54 scholarly lesson sections
--   42 teaching-intelligence records
--   formal derivations/proofs in every lesson
--   intervention strategies added for Tutor/AI pedagogy
--
-- All records remain DRAFT.
-- No AI Tutor, Student Learning or Public Learn delivery enabled.
-- ============================================================

begin;

-- Increase lesson depth/time progressively within M02.
with lesson_updates (slug, estimated_minutes, rigor_level, tutor_focus, student_focus) as (
  values
    (
      'axioms-probability', 85, 3,
      'Move learners from intuitive probability to axiomatic reasoning; distinguish axioms from derived theorems.',
      'State probability axioms and derive standard consequences using set decompositions.'
    ),
    (
      'addition-rules-inclusion-exclusion', 90, 4,
      'Teach overlap correction structurally and diagnose double-counting errors.',
      'Derive and apply addition rules and inclusion-exclusion with correct overlap accounting.'
    ),
    (
      'conditional-probability', 95, 4,
      'Teach conditioning as a change of reference population before formula manipulation.',
      'Interpret and calculate conditional probabilities, multiplication rules and chain rules.'
    ),
    (
      'law-total-probability', 95, 4,
      'Develop partition-based decomposition and weighted-average reasoning.',
      'Use partitions and conditional probabilities to reconstruct marginal probabilities.'
    ),
    (
      'bayes-theorem', 105, 5,
      'Teach Bayesian reversal using natural frequencies, algebra and odds; diagnose base-rate neglect.',
      'Update probabilities coherently from prior information and observed evidence.'
    ),
    (
      'independence', 105, 5,
      'Develop formal independence reasoning and distinguish pairwise, mutual and disjoint structures.',
      'Test independence formally and recognise independence as a modelling assumption.'
    )
)
update public.academic_lessons l
set
  estimated_minutes = u.estimated_minutes,
  rigor_level = u.rigor_level,
  tutor_focus = u.tutor_focus,
  student_focus = u.student_focus,
  ai_teaching_note =
    'Draft MAT Tutor Academy material. Use for AI teaching only after academic review and explicit ai_tutor delivery approval.',
  updated_at = now()
from lesson_updates u
where l.slug = u.slug
  and exists (
    select 1
    from public.academic_course_modules m
    join public.academic_courses c
      on c.id = m.course_id
    where m.id = l.module_id
      and c.code = 'STAT-UG-101'
      and m.module_key = 'M02'
  );


-- ===== axioms-probability =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'From intuitive chance to a probability measure',
  $m02_axioms_probability_orientation$
M01 established outcomes, events, set algebra and finite counting. M02 now makes probability itself a mathematical object.

The aim of this lesson is to move from informal statements such as "likely", "unlikely" and "one chance in six" to a function

$$
P:\mathcal F\to[0,1]
$$

defined on an event collection $\mathcal F$ over a sample space $\Omega$.

By the end of the lesson, the learner should be able to:

- state the Kolmogorov axioms;
- explain why probability is assigned to events rather than directly to verbal descriptions;
- derive basic consequences such as $P(\varnothing)=0$;
- prove complement and monotonicity rules;
- distinguish finite additivity from countable additivity;
- recognise why the event collection must be closed under natural set operations.

This is the first lesson in the course where probability becomes a formal mathematical theory rather than a counting technique.
$m02_axioms_probability_orientation$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic: event algebra',
  $m02_axioms_probability_prerequisite$
Before using the axioms, the learner should be fluent with

$$
A\cup B,\qquad
A\cap B,\qquad
A^c,\qquad
A\setminus B.
$$

They should also recognise disjointness:

$$
A\cap B=\varnothing.
$$

### Diagnostic

Let $A,B\subseteq\Omega$.

1. Express "exactly one of $A,B$" in set notation.
2. Express "neither $A$ nor $B$".
3. Show that

$$
A=(A\cap B)\cup(A\cap B^c),
$$

with the two pieces disjoint.

The final decomposition will be used repeatedly in probability proofs.
$m02_axioms_probability_prerequisite$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'formal-setup',
  'theory',
  'Probability spaces and the event collection',
  $m02_axioms_probability_formal_setup$
A probability model is written

$$
(\Omega,\mathcal F,P),
$$

where:

- $\Omega$ is the sample space;
- $\mathcal F$ is a collection of events;
- $P$ assigns probabilities to events in $\mathcal F$.

At introductory level, when $\Omega$ is finite, one can often take

$$
\mathcal F=2^\Omega,
$$

the power set of $\Omega$.

For infinite spaces, especially continuous ones, using every subset can create technical problems. The event collection is therefore required to have enough closure structure to support complements and countable unions.

A **sigma-algebra** $\mathcal F$ satisfies:

1. $\Omega\in\mathcal F$;
2. if $A\in\mathcal F$, then $A^c\in\mathcal F$;
3. if $A_1,A_2,\ldots\in\mathcal F$, then

$$
\bigcup_{i=1}^\infty A_i\in\mathcal F.
$$

For this course, the main purpose of $\mathcal F$ is conceptual: probabilities must be assigned coherently to an event system stable under the operations used in probability reasoning.
$m02_axioms_probability_formal_setup$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'axioms',
  'theory',
  'Kolmogorov''s axioms',
  $m02_axioms_probability_axioms$
A probability measure $P$ satisfies three axioms.

### Axiom 1: non-negativity

For every event $A\in\mathcal F$,

$$
P(A)\ge0.
$$

### Axiom 2: normalisation

$$
P(\Omega)=1.
$$

### Axiom 3: countable additivity

If

$$
A_1,A_2,\ldots
$$

are pairwise disjoint, then

$$
P\left(
\bigcup_{i=1}^\infty A_i
\right)
=
\sum_{i=1}^\infty P(A_i).
$$

These axioms are intentionally minimal. Familiar probability rules are consequences of them rather than additional assumptions.

The important intellectual shift is:

> We do not define probability by one particular mechanism such as counting equally likely outcomes. We require any valid probability model to satisfy a small set of coherence axioms.
$m02_axioms_probability_axioms$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'proof-empty',
  'proof',
  'Deriving the probability of the empty event',
  $m02_axioms_probability_proof_empty$
We prove

$$
P(\varnothing)=0.
$$

Observe that

$$
\Omega
=
\Omega\cup\varnothing,
$$

and the two events on the right are disjoint.

By finite additivity, inherited from countable additivity,

$$
P(\Omega)
=
P(\Omega)+P(\varnothing).
$$

Because

$$
P(\Omega)=1,
$$

we obtain

$$
1=1+P(\varnothing),
$$

so

$$
P(\varnothing)=0.
$$

This illustrates the structure of axiomatic probability:

- the axioms are primitive;
- rules such as $P(\varnothing)=0$ are theorems.

A tutor should resist presenting every familiar identity as if it were a separate axiom.
$m02_axioms_probability_proof_empty$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'proof-complement',
  'proof',
  'Complement and monotonicity theorems',
  $m02_axioms_probability_proof_complement$
Because

$$
A\cup A^c=\Omega
$$

and the union is disjoint,

$$
P(A)+P(A^c)=1.
$$

Hence

$$
P(A^c)=1-P(A).
$$

Now suppose

$$
A\subseteq B.
$$

Then

$$
B=A\cup(B\setminus A),
$$

with disjoint pieces.

Therefore

$$
P(B)
=
P(A)+P(B\setminus A)
\ge
P(A).
$$

Thus probability is **monotone**:

$$
A\subseteq B
\quad\Longrightarrow\quad
P(A)\le P(B).
$$

As a consequence,

$$
0\le P(A)\le1.
$$

These proofs are foundational because they show how set containment and disjoint decomposition translate into probability inequalities.
$m02_axioms_probability_proof_complement$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'finite-space',
  'worked_example',
  'Worked example: constructing a finite probability measure',
  $m02_axioms_probability_finite_space$
Let

$$
\Omega=\{1,2,3,4\}.
$$

Suppose singleton probabilities are

$$
P(\{1\})=0.1,\quad
P(\{2\})=0.2,\quad
P(\{3\})=0.3,\quad
P(\{4\})=0.4.
$$

These are non-negative and sum to 1.

Therefore, for any event $A\subseteq\Omega$,

$$
P(A)
=
\sum_{\omega\in A}P(\{\omega\}).
$$

For example,

$$
A=\{2,4\}
$$

has probability

$$
P(A)=0.2+0.4=0.6.
$$

This example is deliberately non-equiprobable.

The probability axioms allow unequal weights naturally. Equiprobability is only one special finite model.
$m02_axioms_probability_finite_space$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'misconceptions',
  'misconception',
  'Common axiomatic-probability misconceptions',
  $m02_axioms_probability_misconceptions$
### Misconception 1: probability is always favourable over total

That formula applies only to finite equiprobable spaces.

### Misconception 2: $P(A)=0$ means $A=\varnothing$

False in continuous probability. A non-empty singleton can have probability zero.

### Misconception 3: every subset must automatically be an event

For finite spaces this is usually harmless. For general infinite spaces, measurable event collections matter.

### Misconception 4: additivity works for overlapping events

The direct sum

$$
P(A\cup B)=P(A)+P(B)
$$

requires disjointness.

### Misconception 5: countable additivity is merely a computational convenience

It is a structural requirement that links probability coherently across infinite event decompositions.
$m02_axioms_probability_misconceptions$,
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

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Mastery and extension',
  $m02_axioms_probability_mastery$
A learner is ready to continue when they can:

- state all three probability axioms;
- derive $P(\varnothing)=0$;
- derive the complement rule;
- prove monotonicity;
- explain why finite equiprobable counting is only a special case;
- distinguish an axiom from a derived theorem.

### Extension

Suppose

$$
A_1\subseteq A_2\subseteq A_3\subseteq\cdots
$$

and

$$
A=\bigcup_{n=1}^\infty A_n.
$$

A deeper consequence of countable additivity is **continuity from below**:

$$
P(A_n)\longrightarrow P(A).
$$

This result is not needed for routine M02 calculations, but it signals how countable additivity controls limiting events and prepares the learner for more advanced probability theory.
$m02_axioms_probability_mastery$,
  90,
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

-- ===== addition-rules-inclusion-exclusion =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'From disjoint additivity to overlapping events',
  $m02_addition_rules_inclusion_exclusion_orientation$
The probability axioms give additivity for disjoint events. Real events often overlap.

This lesson develops the correction principle needed when they do.

By the end, the learner should be able to:

- derive the two-event addition rule;
- use inclusion–exclusion for three events;
- interpret the overlap correction structurally;
- solve "at least one" problems by direct inclusion–exclusion or complements;
- distinguish mutually exclusive events from merely different events;
- recognise when pairwise overlap information is insufficient.

The central theme is **double-counting correction**.
$m02_addition_rules_inclusion_exclusion_orientation$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'decomposition',
  'derivation',
  'Disjoint decomposition behind the addition rule',
  $m02_addition_rules_inclusion_exclusion_decomposition$
Write

$$
A\cup B
=
A\cup(B\setminus A).
$$

The two pieces are disjoint, so

$$
P(A\cup B)
=
P(A)+P(B\setminus A).
$$

Now decompose $B$:

$$
B
=
(B\setminus A)\cup(A\cap B),
$$

again as a disjoint union.

Therefore

$$
P(B)
=
P(B\setminus A)
+
P(A\cap B),
$$

so

$$
P(B\setminus A)
=
P(B)-P(A\cap B).
$$

Substituting gives

$$
P(A\cup B)
=
P(A)+P(B)-P(A\cap B).
$$

The subtraction is not arbitrary. It removes the overlap counted once in $P(A)$ and again in $P(B)$.
$m02_addition_rules_inclusion_exclusion_decomposition$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'two-event',
  'theory',
  'The two-event addition rule',
  $m02_addition_rules_inclusion_exclusion_two_event$
For any events $A$ and $B$,

$$
P(A\cup B)
=
P(A)+P(B)-P(A\cap B).
$$

Special case: if $A$ and $B$ are disjoint,

$$
A\cap B=\varnothing,
$$

so

$$
P(A\cup B)
=
P(A)+P(B).
$$

This provides an important diagnostic:

> If a learner adds $P(A)+P(B)$, ask whether they have proved that the events are disjoint.

For overlapping events, failing to subtract the intersection produces a probability that is too large.
$m02_addition_rules_inclusion_exclusion_two_event$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'three-event',
  'derivation',
  'Three-event inclusion–exclusion',
  $m02_addition_rules_inclusion_exclusion_three_event$
For three events,

$$
P(A\cup B\cup C)
=
P(A)+P(B)+P(C)
$$

$$
\quad
-P(A\cap B)
-P(A\cap C)
-P(B\cap C)
$$

$$
\quad
+P(A\cap B\cap C).
$$

Why is the triple intersection added back?

An outcome in

$$
A\cap B\cap C
$$

is initially counted three times in

$$
P(A)+P(B)+P(C).
$$

It is then subtracted three times through the pairwise intersections, leaving net count zero.

Therefore it must be added once to achieve net count one.

This coefficient bookkeeping is the heart of inclusion–exclusion.
$m02_addition_rules_inclusion_exclusion_three_event$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'general-principle',
  'theory',
  'General inclusion–exclusion principle',
  $m02_addition_rules_inclusion_exclusion_general_principle$
For finite events $A_1,\ldots,A_n$,

$$
P\left(\bigcup_{i=1}^n A_i\right)
$$

equals:

- the sum of all one-event probabilities;
- minus all two-way intersection probabilities;
- plus all three-way intersection probabilities;
- continuing with alternating signs;
- ending with the $n$-way intersection.

Symbolically,

$$
P\left(\bigcup_{i=1}^n A_i\right)
=
\sum_iP(A_i)
-
\sum_{i<j}P(A_i\cap A_j)
+
\sum_{i<j<k}P(A_i\cap A_j\cap A_k)
-\cdots.
$$

At undergraduate level, the two- and three-event forms should be completely fluent. The general form should be understood structurally rather than memorised without meaning.
$m02_addition_rules_inclusion_exclusion_general_principle$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'worked-medical',
  'worked_example',
  'Worked example: overlapping clinical risk factors',
  $m02_addition_rules_inclusion_exclusion_worked_medical$
In a cohort, suppose:

$$
P(A)=0.30
$$

for hypertension,

$$
P(B)=0.25
$$

for diabetes, and

$$
P(A\cap B)=0.10.
$$

Then

$$
P(A\cup B)
=
0.30+0.25-0.10
=
0.45.
$$

Thus 45% have at least one of the two conditions.

A naive sum would give

$$
0.30+0.25=0.55,
$$

which counts people with both conditions twice.

This is exactly why inclusion–exclusion is useful in epidemiological prevalence calculations involving overlapping risk groups.
$m02_addition_rules_inclusion_exclusion_worked_medical$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'at-least-one',
  'application',
  'At least one: complement versus inclusion–exclusion',
  $m02_addition_rules_inclusion_exclusion_at_least_one$
Suppose events $A_1,\ldots,A_n$ represent failures of $n$ components.

The event "at least one failure" is

$$
\bigcup_{i=1}^n A_i.
$$

Two strategies are possible.

### Inclusion–exclusion

Use intersection probabilities explicitly.

### Complement

Use

$$
P(\text{at least one})
=
1-P(\text{none}).
$$

The complement is often much easier when the probability of no failures has a simple product form.

A strong solution chooses the representation that minimises unnecessary algebra.
$m02_addition_rules_inclusion_exclusion_at_least_one$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'misconceptions',
  'misconception',
  'Failure modes in addition rules',
  $m02_addition_rules_inclusion_exclusion_misconceptions$
### Error 1: adding probabilities without checking overlap

Different events are not necessarily disjoint.

### Error 2: subtracting the overlap twice

For two events, subtract

$$
P(A\cap B)
$$

exactly once.

### Error 3: forgetting the triple-intersection correction

In the three-event formula, pairwise subtraction removes the triple intersection too many times.

### Error 4: confusing "at least one" with "exactly one"

The union includes simultaneous occurrences.

### Error 5: assuming pairwise probabilities determine every three-event problem

Some questions also require

$$
P(A\cap B\cap C).
$$
$m02_addition_rules_inclusion_exclusion_misconceptions$,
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

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Mastery and challenge',
  $m02_addition_rules_inclusion_exclusion_mastery$
### Core problem

Suppose

$$
P(A)=0.5,\quad
P(B)=0.4,\quad
P(A\cap B)=0.2.
$$

Then

$$
P(A\cup B)=0.7.
$$

### Three-event challenge

Given

$$
P(A)=0.4,\quad P(B)=0.5,\quad P(C)=0.3,
$$

$$
P(A\cap B)=0.2,\quad
P(A\cap C)=0.1,\quad
P(B\cap C)=0.15,
$$

and

$$
P(A\cap B\cap C)=0.05,
$$

compute

$$
P(A\cup B\cup C).
$$

The result is

$$
0.4+0.5+0.3-0.2-0.1-0.15+0.05=0.8.
$$

Mastery means the learner can derive the rule from disjoint decompositions and explain every sign in the three-event formula.
$m02_addition_rules_inclusion_exclusion_mastery$,
  90,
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

-- ===== conditional-probability =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Conditioning as a change of information',
  $m02_conditional_probability_orientation$
Conditional probability is one of the most important conceptual transitions in probability.

The expression

$$
P(A\mid B)
$$

does not mean a new kind of probability. It means that the probability model has been restricted to the world in which $B$ is known to have occurred.

By the end, the learner should be able to:

- define conditional probability;
- explain the denominator as renormalisation;
- derive the multiplication rule;
- use chain rules for several events;
- distinguish conditioning from intersection;
- solve sequential sampling problems;
- interpret conditional risk in applied settings.

This lesson marks the beginning of probability reasoning under partial information.
$m02_conditional_probability_orientation$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'definition',
  'theory',
  'Definition of conditional probability',
  $m02_conditional_probability_definition$
For events $A$ and $B$ with

$$
P(B)>0,
$$

the conditional probability of $A$ given $B$ is

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}.
$$

The numerator measures probability mass where both events occur.

The denominator rescales the restricted universe $B$ to total probability 1.

Indeed,

$$
P(B\mid B)
=
\frac{P(B)}{P(B)}
=
1.
$$

Thus conditioning replaces the original reference space $\Omega$ by the restricted reference event $B$.
$m02_conditional_probability_definition$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'intuition',
  'intuition',
  'Conditioning as renormalisation',
  $m02_conditional_probability_intuition$
Imagine a finite probability table.

Before learning $B$, all outcomes in $\Omega$ are relevant.

After learning that $B$ occurred:

- outcomes outside $B$ are impossible relative to the new information;
- probability mass inside $B$ must be renormalised to sum to 1.

For a finite equiprobable space,

$$
P(A\mid B)
=
\frac{|A\cap B|}{|B|}.
$$

But this counting representation is only a special case of the general definition

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}.
$$

This distinction matters when the original outcomes have unequal probabilities.
$m02_conditional_probability_intuition$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'multiplication',
  'derivation',
  'Multiplication rule',
  $m02_conditional_probability_multiplication$
Starting from

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)},
$$

multiply both sides by $P(B)$:

$$
P(A\cap B)
=
P(A\mid B)P(B).
$$

Similarly,

$$
P(A\cap B)
=
P(B\mid A)P(A).
$$

Hence

$$
P(A\mid B)P(B)
=
P(B\mid A)P(A).
$$

This identity becomes the algebraic bridge to Bayes' theorem.

The multiplication rule is often more useful computationally than the conditional-probability definition itself.
$m02_conditional_probability_multiplication$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'chain-rule',
  'derivation',
  'Chain rule for multiple events',
  $m02_conditional_probability_chain_rule$
For events $A_1,\ldots,A_n$ with relevant conditioning probabilities positive,

$$
P(A_1\cap\cdots\cap A_n)
$$

can be expanded as

$$
P(A_1)
P(A_2\mid A_1)
P(A_3\mid A_1\cap A_2)
\cdots
$$

$$
\cdot
P(A_n\mid A_1\cap\cdots\cap A_{n-1}).
$$

For three events,

$$
P(A\cap B\cap C)
=
P(A)
P(B\mid A)
P(C\mid A\cap B).
$$

This chain rule is fundamental for sequential experiments, likelihood factorisations and probabilistic graphical models.
$m02_conditional_probability_chain_rule$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'cards-example',
  'worked_example',
  'Worked example: sequential cards without replacement',
  $m02_conditional_probability_cards_example$
Two cards are drawn without replacement from a standard deck.

Find the probability both are aces.

Let

$$
A_1=\{\text{first card is ace}\},
$$

and

$$
A_2=\{\text{second card is ace}\}.
$$

Then

$$
P(A_1)=\frac4{52}.
$$

Given the first card is an ace, 3 aces remain among 51 cards:

$$
P(A_2\mid A_1)=\frac3{51}.
$$

Therefore

$$
P(A_1\cap A_2)
=
\frac4{52}\cdot\frac3{51}.
$$

The conditional probability changes because sampling without replacement changes the composition of the deck.
$m02_conditional_probability_cards_example$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'clinical-example',
  'application',
  'Applied example: conditional risk',
  $m02_conditional_probability_clinical_example$
Suppose

$$
A=\{\text{disease within one year}\},
$$

and

$$
B=\{\text{biomarker positive at baseline}\}.
$$

Then

$$
P(A\mid B)
$$

is the one-year disease risk among biomarker-positive individuals.

This is different from

$$
P(B\mid A),
$$

the probability of biomarker positivity among those who develop disease.

These quantities answer different scientific questions.

Confusing them is one of the most common errors in diagnostic-test reasoning and is exactly why Bayes' theorem later becomes essential.
$m02_conditional_probability_clinical_example$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'misconceptions',
  'misconception',
  'Conditional-probability failure modes',
  $m02_conditional_probability_misconceptions$
### Error 1: reversing the condition

In general,

$$
P(A\mid B)\ne P(B\mid A).
$$

### Error 2: confusing intersection with conditioning

$$
P(A\cap B)
$$

is an unconditional joint probability.

$$
P(A\mid B)
$$

is a renormalised probability within $B$.

### Error 3: forgetting the denominator condition

The elementary definition requires

$$
P(B)>0.
$$

### Error 4: treating dependent sequential draws as independent

Without replacement, later probabilities change after earlier outcomes.

### Error 5: using population prevalence in place of conditional risk

Always identify the reference population implied by the conditioning event.
$m02_conditional_probability_misconceptions$,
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

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Mastery and extension',
  $m02_conditional_probability_mastery$
A learner should be able to:

- compute $P(A\mid B)$ from a joint table;
- derive the multiplication rule;
- apply the chain rule to three or more events;
- explain why conditioning changes the reference population;
- distinguish $P(A\mid B)$ from $P(B\mid A)$.

### Challenge

Show that if

$$
P(A)>0,\qquad P(B)>0,
$$

then

$$
P(A\mid B)=P(B\mid A)
$$

if and only if

$$
P(A)=P(B)
$$

provided $P(A\cap B)>0$.

Use

$$
\frac{P(A\cap B)}{P(B)}
=
\frac{P(A\cap B)}{P(A)}.
$$

This problem tests algebraic fluency and interpretation simultaneously.
$m02_conditional_probability_mastery$,
  90,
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

-- ===== law-total-probability =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Partitions and decomposition of uncertainty',
  $m02_law_total_probability_orientation$
Conditional probabilities become especially powerful when the sample space can be split into mutually exclusive cases.

The **law of total probability** combines case-specific probabilities into an overall probability.

By the end, the learner should be able to:

- define a partition of $\Omega$;
- derive the law of total probability;
- use weighted conditional probabilities;
- solve tree-based sequential problems;
- distinguish conditioning strata from outcome events;
- understand why the theorem is a probability-weighted averaging principle.

This lesson provides the denominator machinery needed for Bayes' theorem.
$m02_law_total_probability_orientation$,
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
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'partition',
  'theory',
  'Partitions of the sample space',
  $m02_law_total_probability_partition$
Events

$$
B_1,\ldots,B_k
$$

form a partition of $\Omega$ if:

1. they are pairwise disjoint:

$$
B_i\cap B_j=\varnothing
\quad(i\ne j);
$$

2. together they cover the sample space:

$$
\bigcup_{i=1}^k B_i=\Omega.
$$

Usually we also require

$$
P(B_i)>0
$$

for conditional-probability calculations.

Examples include:

- disease present / disease absent;
- treatment arm 1 / arm 2 / arm 3;
- age categories;
- source population strata;
- mutually exclusive latent states.
$m02_law_total_probability_partition$,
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
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'derivation',
  'proof',
  'Derivation of the law of total probability',
  $m02_law_total_probability_derivation$
Let $B_1,\ldots,B_k$ partition $\Omega$.

Then

$$
A
=
A\cap\Omega
=
A\cap\left(\bigcup_{i=1}^kB_i\right).
$$

By distributivity,

$$
A
=
\bigcup_{i=1}^k(A\cap B_i).
$$

Because the $B_i$ are disjoint, the events

$$
A\cap B_i
$$

are also disjoint.

Therefore,

$$
P(A)
=
\sum_{i=1}^kP(A\cap B_i).
$$

Using the multiplication rule,

$$
P(A\cap B_i)
=
P(A\mid B_i)P(B_i).
$$

Hence

$$
P(A)
=
\sum_{i=1}^k
P(A\mid B_i)P(B_i).
$$

This is the law of total probability.
$m02_law_total_probability_derivation$,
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
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'weighted-average',
  'intuition',
  'Total probability as a weighted average',
  $m02_law_total_probability_weighted_average$
The formula

$$
P(A)
=
\sum_i P(A\mid B_i)P(B_i)
$$

is a weighted average of the stratum-specific probabilities

$$
P(A\mid B_i),
$$

with weights

$$
P(B_i).
$$

Because the weights satisfy

$$
P(B_i)\ge0
$$

and

$$
\sum_iP(B_i)=1,
$$

the overall probability must lie between the smallest and largest stratum-specific probabilities.

This provides a useful reasonableness check.

If all subgroup risks lie between 0.1 and 0.4, the total risk cannot be 0.7.
$m02_law_total_probability_weighted_average$,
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
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'tree',
  'worked_example',
  'Worked example: manufacturing sources',
  $m02_law_total_probability_tree$
A component comes from one of three factories.

Suppose

$$
P(F_1)=0.5,\quad
P(F_2)=0.3,\quad
P(F_3)=0.2.
$$

Defect probabilities are

$$
P(D\mid F_1)=0.01,
$$

$$
P(D\mid F_2)=0.03,
$$

$$
P(D\mid F_3)=0.05.
$$

Then

$$
P(D)
=
0.01(0.5)+0.03(0.3)+0.05(0.2).
$$

Thus

$$
P(D)
=
0.005+0.009+0.010
=
0.024.
$$

The overall defect probability is 2.4%.

A probability tree is simply a visual implementation of the multiplication rule along branches and addition across disjoint terminal paths.
$m02_law_total_probability_tree$,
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
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'medical',
  'application',
  'Applied example: population-standardised risk',
  $m02_law_total_probability_medical$
Suppose a disease risk differs across age groups.

Let

$$
B_1,B_2,B_3
$$

represent three age strata.

Then the overall disease risk is

$$
P(D)
=
\sum_{i=1}^3
P(D\mid B_i)P(B_i).
$$

This structure appears throughout applied statistics:

- standardised risks;
- mixture distributions;
- latent-class models;
- missing-data decompositions;
- mixture likelihoods.

The total-probability theorem is therefore more than a textbook identity: it is a generic decomposition principle.
$m02_law_total_probability_medical$,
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
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'continuous-preview',
  'extension',
  'Continuous version: law of total expectation/probability preview',
  $m02_law_total_probability_continuous_preview$
Later, sums over discrete partitions become integrals.

A schematic continuous analogue is

$$
f_Y(y)
=
\int
f_{Y\mid X}(y\mid x)
f_X(x)\,dx.
$$

Likewise, expectations can be decomposed as

$$
E[Y]
=
E\{E[Y\mid X]\}.
$$

These later results are advanced versions of the same principle:

> condition on a useful intermediate variable, solve locally, then average over the conditioning distribution.

This preview connects elementary probability to later statistical modelling.
$m02_law_total_probability_continuous_preview$,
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
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'misconceptions',
  'misconception',
  'Common total-probability errors',
  $m02_law_total_probability_misconceptions$
### Error 1: conditioning events do not form a partition

The cases must be mutually exclusive and collectively exhaustive.

### Error 2: forgetting the weights

The overall probability is not the simple arithmetic mean unless the strata have equal probabilities.

### Error 3: mixing $P(A\mid B_i)$ with $P(B_i\mid A)$

The direction of conditioning matters.

### Error 4: summing non-disjoint terminal paths

Addition across tree paths is justified only when the represented events are disjoint.

### Error 5: using conditional percentages from incompatible populations

All pieces must belong to one coherent probability model.
$m02_law_total_probability_misconceptions$,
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

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Mastery and challenge',
  $m02_law_total_probability_mastery$
### Core

A population is 60% group 1 and 40% group 2.

Suppose

$$
P(A\mid G_1)=0.2,
\qquad
P(A\mid G_2)=0.5.
$$

Then

$$
P(A)
=
0.2(0.6)+0.5(0.4)
=
0.32.
$$

### Challenge

Suppose

$$
P(A)=0.4,
$$

with a two-part partition $B,B^c$ and

$$
P(A\mid B)=0.7,
\qquad
P(B)=0.3.
$$

Find

$$
P(A\mid B^c).
$$

Use

$$
0.4
=
0.7(0.3)+P(A\mid B^c)(0.7),
$$

giving

$$
P(A\mid B^c)=\frac{0.19}{0.7}.
$$

Mastery requires both derivation and interpretation as a weighted average.
$m02_law_total_probability_mastery$,
  90,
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

-- ===== bayes-theorem =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Bayesian reversal of conditioning',
  $m02_bayes_theorem_orientation$
Bayes' theorem answers a recurring question:

> How should probability change after observing evidence?

It reverses the direction of conditioning.

By the end, the learner should be able to:

- derive Bayes' theorem from the multiplication rule;
- use prior, likelihood and evidence terminology correctly;
- solve diagnostic-test and classification problems;
- explain the base-rate effect;
- express Bayes' theorem in odds form;
- distinguish probability updating from causal explanation.

This lesson is conceptually deeper than simply substituting into a formula.
$m02_bayes_theorem_orientation$,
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
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'derivation',
  'proof',
  'Deriving Bayes'' theorem',
  $m02_bayes_theorem_derivation$
From the multiplication rule,

$$
P(A\cap B)
=
P(B\mid A)P(A).
$$

Also,

$$
P(A\cap B)
=
P(A\mid B)P(B).
$$

Equating the two expressions gives

$$
P(A\mid B)P(B)
=
P(B\mid A)P(A).
$$

Therefore, when $P(B)>0$,

$$
P(A\mid B)
=
\frac{
P(B\mid A)P(A)
}{
P(B)
}.
$$

This is Bayes' theorem.

The denominator is often expanded using the law of total probability.
$m02_bayes_theorem_derivation$,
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
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'partition-bayes',
  'theory',
  'Bayes'' theorem over a partition',
  $m02_bayes_theorem_partition_bayes$
Suppose

$$
B_1,\ldots,B_k
$$

partition $\Omega$, and event $A$ is observed.

Then

$$
P(B_j\mid A)
=
\frac{
P(A\mid B_j)P(B_j)
}{
\sum_{i=1}^kP(A\mid B_i)P(B_i)
}.
$$

Interpretation:

- $P(B_j)$ is the **prior probability**;
- $P(A\mid B_j)$ is the **likelihood of the evidence under hypothesis $B_j$**;
- the denominator is the **marginal probability of the evidence**;
- $P(B_j\mid A)$ is the **posterior probability**.

The denominator ensures the posterior probabilities across the partition sum to 1.
$m02_bayes_theorem_partition_bayes$,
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
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'diagnostic-test',
  'worked_example',
  'Worked example: diagnostic testing and base rates',
  $m02_bayes_theorem_diagnostic_test$
Suppose disease prevalence is

$$
P(D)=0.01.
$$

A test has sensitivity

$$
P(+\mid D)=0.95,
$$

and specificity

$$
P(-\mid D^c)=0.90.
$$

Hence

$$
P(+\mid D^c)=0.10.
$$

The positive-test probability is

$$
P(+)
=
0.95(0.01)+0.10(0.99).
$$

Thus

$$
P(+)=0.1085.
$$

Bayes' theorem gives

$$
P(D\mid +)
=
\frac{0.95(0.01)}{0.1085}
\approx0.0876.
$$

So despite 95% sensitivity, the probability of disease after a positive result is only about 8.8%.

The reason is the low base rate combined with false positives in the much larger non-diseased group.
$m02_bayes_theorem_diagnostic_test$,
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
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'odds-form',
  'derivation',
  'Bayes in odds form',
  $m02_bayes_theorem_odds_form$
Define prior odds for $A$ against $A^c$:

$$
\frac{P(A)}{P(A^c)}.
$$

After observing evidence $B$, posterior odds are

$$
\frac{P(A\mid B)}{P(A^c\mid B)}.
$$

Applying Bayes' theorem to numerator and denominator,

$$
\frac{P(A\mid B)}{P(A^c\mid B)}
=
\frac{P(B\mid A)}{P(B\mid A^c)}
\cdot
\frac{P(A)}{P(A^c)}.
$$

Therefore

$$
\text{posterior odds}
=
\text{likelihood ratio}
\times
\text{prior odds}.
$$

This form is central in diagnostic testing, evidence synthesis and Bayesian statistics.
$m02_bayes_theorem_odds_form$,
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
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'natural-frequency',
  'intuition',
  'Natural frequencies as a teaching representation',
  $m02_bayes_theorem_natural_frequency$
The diagnostic-test example can be made intuitive using 10,000 people.

At 1% prevalence:

- 100 have disease;
- 9,900 do not.

With 95% sensitivity:

- 95 diseased people test positive.

With 10% false-positive rate:

- 990 non-diseased people test positive.

So total positives are

$$
95+990=1085.
$$

Among these,

$$
\frac{95}{1085}\approx0.0876
$$

have disease.

Natural frequencies often reveal Bayes' theorem more transparently than percentages because they expose the competing counts directly.
$m02_bayes_theorem_natural_frequency$,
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
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'classification',
  'application',
  'Bayes theorem in classification',
  $m02_bayes_theorem_classification$
Suppose $C_1,\ldots,C_k$ are mutually exclusive classes and $X=x$ is observed data.

Bayesian classification uses

$$
P(C_j\mid X=x)
\propto
P(X=x\mid C_j)P(C_j).
$$

The posterior combines:

- how common the class was before seeing $x$;
- how compatible $x$ is with that class.

This structure appears in:

- naive Bayes classifiers;
- medical diagnosis;
- spam filtering;
- forensic evidence;
- latent-class inference.

Bayes' theorem therefore connects elementary probability to modern statistical learning.
$m02_bayes_theorem_classification$,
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
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'misconceptions',
  'misconception',
  'Bayes theorem failure modes',
  $m02_bayes_theorem_misconceptions$
### Error 1: inverse fallacy

Confusing

$$
P(A\mid B)
$$

with

$$
P(B\mid A).
$$

### Error 2: ignoring the prior/base rate

High sensitivity does not imply high positive predictive value.

### Error 3: denominator omission

Posterior probabilities must be normalised by the total probability of the evidence.

### Error 4: causal interpretation

Bayes' theorem updates beliefs/probabilities. It does not by itself establish causal relationships.

### Error 5: likelihood as a probability distribution over hypotheses

As a function of a hypothesis or parameter, likelihood need not sum or integrate to 1 over that hypothesis space.
$m02_bayes_theorem_misconceptions$,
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

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'Mastery and challenge',
  $m02_bayes_theorem_mastery$
The learner should be able to:

- derive Bayes' theorem;
- expand its denominator with total probability;
- solve diagnostic-test problems;
- use natural frequencies;
- convert to odds form;
- explain the base-rate effect.

### Challenge

Two diseases $D_1,D_2$ and no disease $N$ have prior probabilities

$$
0.01,\quad0.04,\quad0.95.
$$

A test result $T$ satisfies

$$
P(T\mid D_1)=0.9,
$$

$$
P(T\mid D_2)=0.6,
$$

$$
P(T\mid N)=0.1.
$$

Compute

$$
P(D_1\mid T).
$$

The denominator is

$$
0.9(0.01)+0.6(0.04)+0.1(0.95).
$$

A strong solution explains the competing hypotheses and normalisation, not merely the arithmetic.
$m02_bayes_theorem_mastery$,
  90,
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

-- ===== independence =====

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'orientation',
  'orientation',
  'Independence as probabilistic non-interaction',
  $m02_independence_orientation$
Independence is one of the most used and most misused ideas in probability.

By the end of this lesson, the learner should be able to:

- define independence of two events;
- relate independence to conditional probability;
- distinguish independence from disjointness;
- distinguish pairwise independence from mutual independence;
- test independence in finite tables;
- use independence in repeated-trial models;
- understand independence as a modelling assumption rather than a visual impression.

This lesson closes M02 by integrating axioms, conditioning and multiplication rules.
$m02_independence_orientation$,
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
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'definition',
  'theory',
  'Definition of independence',
  $m02_independence_definition$
Events $A$ and $B$ are independent if

$$
P(A\cap B)
=
P(A)P(B).
$$

If

$$
P(B)>0,
$$

then this is equivalent to

$$
P(A\mid B)=P(A).
$$

Similarly, if

$$
P(A)>0,
$$

independence is equivalent to

$$
P(B\mid A)=P(B).
$$

Thus independence means that learning one event occurred does not change the probability assigned to the other.
$m02_independence_definition$,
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
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'proof-equivalence',
  'proof',
  'Equivalence with conditional probability',
  $m02_independence_proof_equivalence$
Assume

$$
P(B)>0.
$$

If $A$ and $B$ are independent,

$$
P(A\cap B)=P(A)P(B).
$$

Therefore

$$
P(A\mid B)
=
\frac{P(A\cap B)}{P(B)}
=
\frac{P(A)P(B)}{P(B)}
=
P(A).
$$

Conversely, if

$$
P(A\mid B)=P(A),
$$

then multiplying by $P(B)$ gives

$$
P(A\cap B)=P(A)P(B).
$$

Hence the two formulations are equivalent when the conditioning probability is positive.
$m02_independence_proof_equivalence$,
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
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'disjointness',
  'theory',
  'Independence versus disjointness',
  $m02_independence_disjointness$
If $A$ and $B$ are disjoint,

$$
P(A\cap B)=0.
$$

If they are also independent, then

$$
P(A)P(B)=0.
$$

Therefore at least one of the two events must have probability zero.

Thus two non-impossible disjoint events are **not independent**.

Intuition:

- disjointness means occurrence of $A$ rules out $B$;
- independence means occurrence of $A$ does not change the probability of $B$.

These are almost opposite relationships when both events have positive probability.
$m02_independence_disjointness$,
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
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'pairwise-mutual',
  'theory',
  'Pairwise versus mutual independence',
  $m02_independence_pairwise_mutual$
For three events $A,B,C$, **pairwise independence** requires

$$
P(A\cap B)=P(A)P(B),
$$

$$
P(A\cap C)=P(A)P(C),
$$

$$
P(B\cap C)=P(B)P(C).
$$

**Mutual independence** additionally requires

$$
P(A\cap B\cap C)
=
P(A)P(B)P(C).
$$

Pairwise independence does not imply mutual independence.

This distinction becomes increasingly important in multivariate probability and stochastic processes.
$m02_independence_pairwise_mutual$,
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
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'counterexample',
  'worked_example',
  'Pairwise independent but not mutually independent',
  $m02_independence_counterexample$
Roll two fair binary variables $X,Y\in\{0,1\}$ independently and define

$$
Z=X\oplus Y,
$$

where $\oplus$ denotes addition modulo 2.

Define events

$$
A=\{X=0\},
\qquad
B=\{Y=0\},
\qquad
C=\{Z=0\}.
$$

Each has probability

$$
\frac12.
$$

Every pair is independent.

For example,

$$
P(A\cap B)=\frac14
=
P(A)P(B).
$$

But

$$
A\cap B
$$

forces

$$
Z=0,
$$

so the three events contain a structural relation.

Indeed,

$$
P(A\cap B\cap C)=\frac14,
$$

whereas mutual independence would require

$$
\left(\frac12\right)^3
=
\frac18.
$$

Therefore the events are pairwise independent but not mutually independent.
$m02_independence_counterexample$,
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
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'repeated-trials',
  'application',
  'Independent trials and product structures',
  $m02_independence_repeated_trials$
If repeated trials are modelled as independent, joint probabilities factorise.

For Bernoulli trials with success probability $p$,

$$
P(SFS)
=
p(1-p)p
=
p^2(1-p).
$$

More generally, for independent events $A_1,\ldots,A_n$,

$$
P\left(\bigcap_{i=1}^nA_i\right)
=
\prod_{i=1}^nP(A_i),
$$

provided the required mutual-independence structure holds.

This product factorisation underlies:

- binomial models;
- independent sampling assumptions;
- likelihood factorisation;
- many stochastic-process models.

But independence must be justified by design or modelling assumptions.
$m02_independence_repeated_trials$,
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
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'misconceptions',
  'misconception',
  'Independence failure modes',
  $m02_independence_misconceptions$
### Error 1: "unrelated" means independent

Informal unrelatedness is not a mathematical proof.

### Error 2: disjoint means independent

For positive-probability events, disjointness implies dependence.

### Error 3: pairwise implies mutual

False for three or more events.

### Error 4: uncorrelated means independent

This will be revisited later. Zero covariance generally does not imply independence.

### Error 5: repeated measurements from the same subject are independent

Within-subject data are often dependent.

### Error 6: independence can be read from marginal probabilities alone

Joint or conditional information is needed.
$m02_independence_misconceptions$,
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

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_lesson_sections (
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
select
  lesson_row.id,
  'mastery',
  'mastery_check',
  'M02 synthesis and mastery challenge',
  $m02_independence_mastery$
A learner has mastered M02 when they can move fluently among:

$$
P(A\cap B),
\qquad
P(A\mid B),
\qquad
P(A\cup B),
\qquad
P(A)P(B),
$$

while knowing exactly which identities require which assumptions.

### Challenge

Suppose

$$
P(A)=0.6,\quad
P(B)=0.5,\quad
P(A\cup B)=0.8.
$$

Then

$$
P(A\cap B)
=
0.6+0.5-0.8
=
0.3.
$$

Since

$$
P(A)P(B)
=
0.6(0.5)
=
0.3,
$$

the events are independent.

Now compare this with disjointness: if they were disjoint, the intersection probability would be zero.

### M02 synthesis

The module now forms one coherent chain:

$$
\text{axioms}
\to
\text{addition rules}
\to
\text{conditioning}
\to
\text{total probability}
\to
\text{Bayes}
\to
\text{independence}.
$$

This chain is the conceptual foundation for random variables, distributions and statistical inference.
$m02_independence_mastery$,
  90,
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

-- Replace only this authored M02 teaching-intelligence pack on replay.
delete from public.academic_teaching_intelligence ti
using public.academic_lessons l,
      public.academic_course_modules m,
      public.academic_courses c
where ti.lesson_id = l.id
  and l.module_id = m.id
  and m.course_id = c.id
  and c.code = 'STAT-UG-101'
  and m.module_key = 'M02'
  and ti.title like 'M02 ·%';

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M02 · L6 · Teaching progression',
  $m02_axioms_probability_ti_1$
Begin with a non-equiprobable finite model so the learner sees why axioms are more general than counting. State the three axioms, then derive consequences one at a time. Require the learner to label each statement as **axiom** or **theorem**.
$m02_axioms_probability_ti_1$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M02 · L6 · Explanation variants',
  $m02_axioms_probability_ti_2$
**Intuitive:** probability is a coherent allocation of mass over events. **Formal:** $(\Omega,\mathcal F,P)$ with non-negativity, normalisation and countable additivity. **Finite:** singleton masses sum to 1. **Advanced preview:** countable additivity controls limiting event sequences.
$m02_axioms_probability_ti_2$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'misconception',
  'M02 · L6 · Misconception diagnostic',
  $m02_axioms_probability_ti_3$
Ask whether $P(A)=0$ implies $A=\varnothing$. If the learner says yes, contrast finite positive-mass spaces with a continuous model where singleton events can have probability zero.
$m02_axioms_probability_ti_3$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M02 · L6 · Diagnostic questions',
  $m02_axioms_probability_ti_4$
State the axioms. Derive $P(\varnothing)$. Prove $P(A^c)=1-P(A)$. Explain monotonicity. Explain why $P(A\cup B)=P(A)+P(B)$ needs disjointness.
$m02_axioms_probability_ti_4$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'intervention_strategy',
  'M02 · L6 · Intervention strategy',
  $m02_axioms_probability_ti_5$
If the learner treats derived rules as independent formulas, return to disjoint decomposition. Have them physically split $B$ into $A$ and $B\setminus A$ pieces before writing probability equations.
$m02_axioms_probability_ti_5$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M02 · L6 · Socratic sequence',
  $m02_axioms_probability_ti_6$
If $\Omega=A\cup A^c$, are the pieces disjoint? What does additivity say? What is $P(\Omega)$? What must $P(A^c)$ equal? Then repeat the same decomposition style for $A\subseteq B$.
$m02_axioms_probability_ti_6$,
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
    and m.module_key = 'M02'
    and l.slug = 'axioms-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M02 · L6 · Mastery criterion',
  $m02_axioms_probability_ti_7$
The learner can derive at least three standard probability laws directly from the axioms and explain the role of countable additivity beyond finite counting.
$m02_axioms_probability_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  70
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M02 · L7 · Teaching progression',
  $m02_addition_rules_inclusion_exclusion_ti_1$
Use a concrete overlap first, then derive the correction algebraically. For three events, track how many times a point in exactly one, exactly two and exactly three events is counted.
$m02_addition_rules_inclusion_exclusion_ti_1$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M02 · L7 · Explanation variants',
  $m02_addition_rules_inclusion_exclusion_ti_2$
**Visual:** Venn overlap. **Counting:** avoid double counting. **Algebraic:** disjoint decomposition. **Measure view:** inclusion–exclusion corrects repeated mass. **Applied:** overlapping risk groups.
$m02_addition_rules_inclusion_exclusion_ti_2$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'misconception',
  'M02 · L7 · Misconception diagnostic',
  $m02_addition_rules_inclusion_exclusion_ti_3$
Ask why $P(A)+P(B)$ can exceed 1. If the learner only says "because probabilities cannot exceed 1", push them to identify the double-counted intersection.
$m02_addition_rules_inclusion_exclusion_ti_3$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M02 · L7 · Diagnostic questions',
  $m02_addition_rules_inclusion_exclusion_ti_4$
Derive the two-event rule. State the three-event rule. Explain the sign of the triple intersection. Distinguish at least one from exactly one. Identify when a complement is preferable.
$m02_addition_rules_inclusion_exclusion_ti_4$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'intervention_strategy',
  'M02 · L7 · Intervention strategy',
  $m02_addition_rules_inclusion_exclusion_ti_5$
For sign errors, give a hypothetical outcome lying in all three events and ask the learner to track its coefficient through + singles, - pairs, + triple.
$m02_addition_rules_inclusion_exclusion_ti_5$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M02 · L7 · Socratic sequence',
  $m02_addition_rules_inclusion_exclusion_ti_6$
How many times is an outcome in $A\cap B$ counted by $P(A)+P(B)$? What correction is needed? For three events, what happens to a point lying in all three after subtracting all pairwise intersections?
$m02_addition_rules_inclusion_exclusion_ti_6$,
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
    and m.module_key = 'M02'
    and l.slug = 'addition-rules-inclusion-exclusion'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M02 · L7 · Mastery criterion',
  $m02_addition_rules_inclusion_exclusion_ti_7$
The learner can derive inclusion–exclusion structurally, not just recall it, and can choose between direct inclusion–exclusion and complement methods.
$m02_addition_rules_inclusion_exclusion_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  70
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M02 · L8 · Teaching progression',
  $m02_conditional_probability_ti_1$
Teach conditioning as a **change in reference population** before introducing the fraction. Use a contingency table, then derive the formula as renormalisation within the conditioning event.
$m02_conditional_probability_ti_1$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M02 · L8 · Explanation variants',
  $m02_conditional_probability_ti_2$
**Frequency:** restrict to the $B$ group. **Geometric:** shrink the universe from $\Omega$ to $B$. **Algebraic:** divide joint mass by $P(B)$. **Sequential:** update probabilities after earlier outcomes.
$m02_conditional_probability_ti_2$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'misconception',
  'M02 · L8 · Misconception diagnostic',
  $m02_conditional_probability_ti_3$
Ask for the difference between $P(A\mid B)$ and $P(B\mid A)$. Use a disease/test example if the learner treats them as interchangeable.
$m02_conditional_probability_ti_3$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M02 · L8 · Diagnostic questions',
  $m02_conditional_probability_ti_4$
Compute from a 2x2 table. Derive multiplication rule. Apply the chain rule. Explain why without-replacement draws are dependent. Identify the conditioning population in a verbal problem.
$m02_conditional_probability_ti_4$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'intervention_strategy',
  'M02 · L8 · Intervention strategy',
  $m02_conditional_probability_ti_5$
If the denominator is wrong, forbid formula use temporarily. Ask: "Among which group are we now calculating a proportion?" The answer should identify the conditioning event.
$m02_conditional_probability_ti_5$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M02 · L8 · Socratic sequence',
  $m02_conditional_probability_ti_6$
We now know $B$ occurred. Which outcomes remain possible? What total probability should those remaining outcomes have? How much original mass lies in both $A$ and $B$? What renormalisation is required?
$m02_conditional_probability_ti_6$,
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
    and m.module_key = 'M02'
    and l.slug = 'conditional-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M02 · L8 · Mastery criterion',
  $m02_conditional_probability_ti_7$
The learner interprets conditioning correctly, applies chain rules, and never reverses the condition without justification.
$m02_conditional_probability_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  70
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M02 · L9 · Teaching progression',
  $m02_law_total_probability_ti_1$
Start with a two-branch tree and explicitly show that terminal branches are disjoint. Then generalise to a partition and derive the weighted-average formula.
$m02_law_total_probability_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M02 · L9 · Explanation variants',
  $m02_law_total_probability_ti_2$
**Tree:** multiply along branches, add across disjoint leaves. **Mixture:** overall risk is a weighted combination of subgroup risks. **Algebraic:** partition $A$ into $A\cap B_i$ pieces.
$m02_law_total_probability_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'misconception',
  'M02 · L9 · Misconception diagnostic',
  $m02_law_total_probability_ti_3$
Give subgroup risks 0.2 and 0.5 with weights 0.9 and 0.1. If the learner averages to 0.35, they are ignoring population weights.
$m02_law_total_probability_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M02 · L9 · Diagnostic questions',
  $m02_law_total_probability_ti_4$
Define a partition. Derive total probability. Explain why weights sum to 1. Check whether an overall probability lies inside the subgroup range. Solve backwards for an unknown stratum probability.
$m02_law_total_probability_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'intervention_strategy',
  'M02 · L9 · Intervention strategy',
  $m02_law_total_probability_ti_5$
For incompatible case splits, ask the learner to verify two conditions before calculation: pairwise disjointness and collective exhaustiveness.
$m02_law_total_probability_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M02 · L9 · Socratic sequence',
  $m02_law_total_probability_ti_6$
Can event $A$ be split according to which $B_i$ occurred? Are those pieces disjoint? What is each piece's probability by the multiplication rule? What happens when we add them?
$m02_law_total_probability_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'law-total-probability'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M02 · L9 · Mastery criterion',
  $m02_law_total_probability_ti_7$
The learner can derive, apply and invert the law of total probability and interpret it as weighted averaging.
$m02_law_total_probability_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M02 · L10 · Teaching progression',
  $m02_bayes_theorem_ti_1$
Use natural frequencies before symbolic Bayes for diagnostic-test examples. Then map each count back to prior, likelihood, evidence and posterior.
$m02_bayes_theorem_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M02 · L10 · Explanation variants',
  $m02_bayes_theorem_ti_2$
**Frequency:** count cases in 10,000. **Formula:** posterior = likelihood × prior / evidence. **Odds:** posterior odds = likelihood ratio × prior odds. **Classification:** compare posterior class probabilities.
$m02_bayes_theorem_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'misconception',
  'M02 · L10 · Misconception diagnostic',
  $m02_bayes_theorem_ti_3$
Ask: a test is 95% sensitive; does a positive result imply a 95% chance of disease? If yes, diagnose inverse-probability/base-rate confusion.
$m02_bayes_theorem_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M02 · L10 · Diagnostic questions',
  $m02_bayes_theorem_ti_4$
Derive Bayes. Expand denominator using total probability. Solve a low-prevalence screening example. Convert prior probability to prior odds. Explain why Bayes is not causal inference.
$m02_bayes_theorem_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'intervention_strategy',
  'M02 · L10 · Intervention strategy',
  $m02_bayes_theorem_ti_5$
When symbolic notation overwhelms the learner, convert to a hypothetical cohort of 1,000 or 10,000, calculate counts, then reconstruct the formula from those counts.
$m02_bayes_theorem_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M02 · L10 · Socratic sequence',
  $m02_bayes_theorem_ti_6$
Of all positive tests, which are true positives and false positives? How many of each do we expect? What fraction of all positives are truly diseased? Which term in Bayes represents each count?
$m02_bayes_theorem_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'bayes-theorem'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M02 · L10 · Mastery criterion',
  $m02_bayes_theorem_ti_7$
The learner handles base rates, multiclass partitions and odds-form Bayes and can explain the result in plain language.
$m02_bayes_theorem_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'teaching_strategy',
  'M02 · L11 · Teaching progression',
  $m02_independence_ti_1$
Introduce independence through conditional invariance $P(A\mid B)=P(A)$, then derive the product definition. Contrast immediately with disjointness using a positive-probability example.
$m02_independence_ti_1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'explanation_variant',
  'M02 · L11 · Explanation variants',
  $m02_independence_ti_2$
**Information:** learning $B$ does not change $A$. **Product:** joint probability factorises. **Table:** observed joint equals product of marginals. **Repeated trials:** independent branch probabilities multiply.
$m02_independence_ti_2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'misconception',
  'M02 · L11 · Misconception diagnostic',
  $m02_independence_ti_3$
Ask whether mutually exclusive positive-probability events are independent. If yes, compute $P(A\mid B)$ for disjoint events and compare it with $P(A)$.
$m02_independence_ti_3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'diagnostic_question',
  'M02 · L11 · Diagnostic questions',
  $m02_independence_ti_4$
Test independence from probabilities. Distinguish disjoint and independent. Give pairwise-not-mutual counterexample. Explain why repeated measures may violate independence. State what mutual independence requires.
$m02_independence_ti_4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'intervention_strategy',
  'M02 · L11 · Intervention strategy',
  $m02_independence_ti_5$
If the learner uses everyday meanings of "independent", force a numerical check: calculate $P(A\cap B)$ and $P(A)P(B)$ or compare $P(A\mid B)$ with $P(A)$.
$m02_independence_ti_5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'socratic_sequence',
  'M02 · L11 · Socratic sequence',
  $m02_independence_ti_6$
If knowing $B$ occurred changes the probability of $A$, what should we conclude? If it does not change it, what equation follows? How does that equation become the product rule?
$m02_independence_ti_6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from lesson_row;

with lesson_row as (
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id = l.module_id
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02'
    and l.slug = 'independence'
)
insert into public.academic_teaching_intelligence (
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
select
  lesson_row.id,
  'mastery_criterion',
  'M02 · L11 · Mastery criterion',
  $m02_independence_ti_7$
The learner can verify independence formally, distinguish pairwise from mutual independence, and identify independence as a substantive modelling assumption.
$m02_independence_ti_7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from lesson_row;

-- ============================================================
-- VERIFICATION GATE
-- ============================================================

do $verify$
declare
  v_module uuid;
  v_lessons integer;
  v_sections integer;
  v_ti integer;
  v_bad_sections integer;
  v_bad_ti integer;
  v_delivery integer;
  v_min_rigor integer;
  v_max_rigor integer;
begin
  select m.id
  into v_module
  from public.academic_course_modules m
  join public.academic_courses c on c.id = m.course_id
  where c.code = 'STAT-UG-101'
    and m.module_key = 'M02';

  if v_module is null then
    raise exception 'STAT-UG-101 M02 not found.';
  end if;

  select count(*), min(rigor_level), max(rigor_level)
  into v_lessons, v_min_rigor, v_max_rigor
  from public.academic_lessons
  where module_id = v_module
    and lesson_number between 6 and 11;

  if v_lessons <> 6 then
    raise exception 'M02 expected 6 lessons, found %.', v_lessons;
  end if;

  if v_min_rigor <> 3 or v_max_rigor <> 5 then
    raise exception
      'M02 rigor progression expected range 3–5, found %–%.',
      v_min_rigor, v_max_rigor;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id = s.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 6 and 11;

  if v_sections <> 54 then
    raise exception
      'M02 expected 54 scholarly sections, found %.',
      v_sections;
  end if;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id = ti.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 6 and 11
    and ti.title like 'M02 ·%';

  if v_ti <> 42 then
    raise exception
      'M02 expected 42 teaching-intelligence records, found %.',
      v_ti;
  end if;

  select count(*)
  into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id = s.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 6 and 11
    and s.lifecycle_status <> 'draft';

  if v_bad_sections <> 0 then
    raise exception 'M02 contains non-draft scholarly sections.';
  end if;

  select count(*)
  into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id = ti.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 6 and 11
    and ti.title like 'M02 ·%'
    and ti.lifecycle_status <> 'draft';

  if v_bad_ti <> 0 then
    raise exception 'M02 contains non-draft teaching intelligence.';
  end if;

  select count(*)
  into v_delivery
  from public.academic_delivery_bindings b
  join public.academic_lessons l on l.id = b.lesson_id
  where l.module_id = v_module
    and l.lesson_number between 6 and 11
    and b.enabled = true;

  if v_delivery <> 0 then
    raise exception 'M02 delivery is unexpectedly enabled.';
  end if;
end;
$verify$;

commit;
