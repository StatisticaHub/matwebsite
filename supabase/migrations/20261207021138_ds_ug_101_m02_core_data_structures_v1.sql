-- ============================================================
-- DS-UG-101
-- M02 · Core Data Structures in Python & R
-- Scholarly Teaching Pack v1
--
-- 6 lessons
-- 108 scholarly sections
-- 60 teaching-intelligence records
-- 12 live Python/R coding exercises
-- 6 teaching visuals
--
-- Lifecycle remains draft.
-- ============================================================

begin;

do $preflight$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
  v_exercises integer;
begin

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02';

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02';

  select count(*)
  into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02';

  if v_lessons <> 6 then
    raise exception 'DS M02 expected 6 lesson shells, found %', v_lessons;
  end if;

  if v_sections <> 0 or v_ti <> 0 or v_exercises <> 0 then
    raise exception
      'DS M02 requires empty shell. sections=%, TI=%, exercises=%',
      v_sections,v_ti,v_exercises;
  end if;

end;
$preflight$;


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s01',
'Sequences as ordered structures',
'orientation',
$m02_l6_s1$
Sequences represent collections whose position matters. Python lists and tuples both preserve order and support indexing, but they differ fundamentally in mutability.

![Python Lists, Tuples & Sequence Semantics](/academic/ds-ug-101/m02/python-sequence-semantics.svg)
$m02_l6_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s02',
'Indexing starts from structure',
'prerequisite_check',
$m02_l6_s2$
An index identifies a position, not a value. Python uses zero-based indexing, so the first element is at position 0.
$m02_l6_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s03',
'List construction',
'theory',
$m02_l6_s3$
Lists are ordered mutable containers that can hold references to heterogeneous Python objects.
$m02_l6_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s04',
'Tuple construction',
'theory',
$m02_l6_s4$
Tuples are ordered immutable containers. Their immutability makes them useful for fixed records and values that should not be structurally modified.
$m02_l6_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s05',
'Positive and negative indexing',
'theory',
$m02_l6_s5$
Positive indices count from the beginning; negative indices count backward from the end.
$m02_l6_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s06',
'Slicing',
'theory',
$m02_l6_s6$
Slicing constructs subsequences using start, stop and optional step semantics. The stop boundary is excluded.
$m02_l6_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s07',
'Tracing a slice',
'worked_example',
$m02_l6_s7$
For `x = [10,20,30,40,50]`, the expression `x[1:4]` returns `[20,30,40]`.
$m02_l6_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s08',
'Mutation',
'theory',
$m02_l6_s8$
List elements can be replaced, appended, inserted and removed. Mutation changes the object itself.
$m02_l6_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s09',
'Assignment is not copying',
'misconception',
$m02_l6_s9$
If `b = a`, then both names may refer to the same list. Mutating one reveals the mutation through the other.
$m02_l6_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s10',
'Shallow copying',
'theory',
$m02_l6_s10$
A shallow copy creates a new outer container but nested mutable objects may still be shared.
$m02_l6_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s11',
'Sequences as observations',
'application',
$m02_l6_s11$
A sequence can represent ordered measurements, although specialised structures such as arrays or data frames become preferable for large analytical tasks.
$m02_l6_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s12',
'Unpacking',
'worked_example',
$m02_l6_s12$
Python can unpack a sequence into multiple names when the number of targets matches the sequence structure.
$m02_l6_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s13',
'Membership and length',
'theory',
$m02_l6_s13$
`in` tests membership and `len()` returns sequence length. These operations answer different structural questions.
$m02_l6_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s14',
'Choosing list versus tuple',
'application',
$m02_l6_s14$
Use a list when structural mutation is expected and a tuple when the grouping should remain fixed.
$m02_l6_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s15',
'Immutability is not deep immutability',
'misconception',
$m02_l6_s15$
A tuple cannot replace its elements, but it can contain a mutable object whose contents change.
$m02_l6_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s16',
'Nested sequences',
'application',
$m02_l6_s16$
Lists of lists can represent hierarchical or rectangular data, but irregular nesting is not equivalent to a numerical matrix.
$m02_l6_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s17',
'Indexing nested sequences',
'worked_example',
$m02_l6_s17$
For nested data, successive indexing operations navigate successive container levels.
$m02_l6_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'ds-ug-101-l06-s18',
'Lesson synthesis',
'application',
$m02_l6_s18$
List and tuple semantics require understanding order, position, mutation, aliasing and copying—not merely bracket syntax.
$m02_l6_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s01',
'Key-based and membership-based structures',
'orientation',
$m02_l7_s1$
Dictionaries map keys to values; sets represent unique membership. Their semantics differ from positional sequences.

![Python Dictionaries, Sets & Mapping Structures](/academic/ds-ug-101/m02/mapping-set-semantics.svg)
$m02_l7_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s02',
'Hashable keys',
'prerequisite_check',
$m02_l7_s2$
Dictionary keys and set elements must satisfy Python's hashing requirements. Mutable lists therefore cannot serve directly as keys.
$m02_l7_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s03',
'Dictionary construction',
'theory',
$m02_l7_s3$
A dictionary stores key-value associations. Keys are unique and retrieval is based on key rather than position.
$m02_l7_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s04',
'Lookup semantics',
'theory',
$m02_l7_s4$
`d[key]` requests the value associated with a key. Missing keys can raise `KeyError`; `get()` supports controlled fallback behaviour.
$m02_l7_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s05',
'Adding and updating mappings',
'theory',
$m02_l7_s5$
Assigning to an existing key updates its value; assigning a new key expands the mapping.
$m02_l7_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s06',
'Iteration over dictionaries',
'theory',
$m02_l7_s6$
Iteration can expose keys, values or key-value pairs depending on the interface used.
$m02_l7_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s07',
'Representing one record',
'worked_example',
$m02_l7_s7$
A dictionary can represent attributes such as `age`, `height` and `group` for one conceptual record.
$m02_l7_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s08',
'Sets and uniqueness',
'theory',
$m02_l7_s8$
Sets contain unique hashable elements and are useful for membership, deduplication and set algebra.
$m02_l7_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s09',
'Union, intersection and difference',
'theory',
$m02_l7_s9$
Set operations directly encode familiar mathematical relationships among collections.
$m02_l7_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s10',
'Comparing participant identifiers',
'worked_example',
$m02_l7_s10$
Intersection finds identifiers present in both collections; difference reveals identifiers present in one but absent from another.
$m02_l7_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s11',
'Sets do not preserve analytical order semantics',
'misconception',
$m02_l7_s11$
Even where iteration order appears stable, set meaning is membership rather than positional sequencing.
$m02_l7_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s12',
'Fast membership reasoning',
'application',
$m02_l7_s12$
Sets are often preferable when the central question is whether a value is present rather than where it occurs.
$m02_l7_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s13',
'Nested mappings',
'theory',
$m02_l7_s13$
Dictionaries can contain lists, dictionaries and other objects, enabling hierarchical representations.
$m02_l7_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s14',
'JSON-like structures',
'application',
$m02_l7_s14$
Many APIs and configuration formats map naturally onto nested dictionaries and lists.
$m02_l7_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s15',
'A dictionary is not a table',
'misconception',
$m02_l7_s15$
A single mapping or nested mapping may encode records, but tabular data require consistent observational structure.
$m02_l7_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s16',
'Frequency counting',
'worked_example',
$m02_l7_s16$
A dictionary can accumulate counts by using observed values as keys and frequencies as values.
$m02_l7_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s17',
'Choosing structures by access pattern',
'application',
$m02_l7_s17$
Ask whether access should be positional, by key, or by membership. That question often determines the appropriate structure.
$m02_l7_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'ds-ug-101-l07-s18',
'Lesson synthesis',
'application',
$m02_l7_s18$
Dictionaries answer key→value questions; sets answer membership and uniqueness questions. Structure choice follows semantics.
$m02_l7_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s01',
'Why arrays exist',
'orientation',
$m02_l8_s1$
Numerical analysis benefits from homogeneous multidimensional structures with efficient vectorised operations. NumPy arrays provide this abstraction.

![NumPy Arrays & Vectorised Computation](/academic/ds-ug-101/m02/numpy-shape-axis.svg)
$m02_l8_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s02',
'From Python sequence to array',
'prerequisite_check',
$m02_l8_s2$
A list is a general container; a NumPy array imposes stronger structural and type regularity for numerical computation.
$m02_l8_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s03',
'Array shape',
'theory',
$m02_l8_s3$
Shape describes dimensional structure. A `(2,3)` array has two rows and three columns.
$m02_l8_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s04',
'Dimensions and axes',
'theory',
$m02_l8_s4$
An axis identifies a direction along which an operation is applied. Understanding axes is essential for aggregation.
$m02_l8_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s05',
'Array dtype',
'theory',
$m02_l8_s5$
NumPy arrays usually use a single dtype. Mixed input may therefore trigger coercion.
$m02_l8_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s06',
'Vectorised operations',
'theory',
$m02_l8_s6$
Arithmetic on arrays is generally element-wise without writing explicit Python loops.
$m02_l8_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s07',
'Element-wise arithmetic',
'worked_example',
$m02_l8_s7$
If `x = np.array([1,2,3])`, then `x * 2` produces `[2,4,6]`.
$m02_l8_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s08',
'Broadcasting',
'theory',
$m02_l8_s8$
Broadcasting allows compatible shapes to interact without explicitly copying values across dimensions.
$m02_l8_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s09',
'Vectorisation is not ordinary list arithmetic',
'misconception',
$m02_l8_s9$
Python list multiplication repeats a list; NumPy array multiplication performs numerical element-wise multiplication.
$m02_l8_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s10',
'Boolean masks',
'theory',
$m02_l8_s10$
Comparisons return boolean arrays that can select elements satisfying conditions.
$m02_l8_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s11',
'Filtering with a mask',
'worked_example',
$m02_l8_s11$
`x[x > 5]` returns only array elements satisfying the comparison.
$m02_l8_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s12',
'Aggregation',
'theory',
$m02_l8_s12$
Functions such as `sum`, `mean`, `min` and `max` can operate globally or along specified axes.
$m02_l8_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s13',
'Column-wise summaries',
'application',
$m02_l8_s13$
For a 2D observation-by-variable array, choosing the appropriate axis produces summaries across observations for each variable.
$m02_l8_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s14',
'Views and copies',
'theory',
$m02_l8_s14$
Some NumPy slicing operations return views sharing underlying memory. Mutation can therefore propagate unexpectedly.
$m02_l8_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s15',
'Shape compatibility is not value compatibility',
'misconception',
$m02_l8_s15$
Arrays may contain appropriate numerical values but still fail because their shapes cannot be aligned under operation rules.
$m02_l8_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s16',
'Numerical efficiency',
'application',
$m02_l8_s16$
Vectorisation shifts iteration into optimised lower-level implementations and often improves both clarity and performance.
$m02_l8_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s17',
'Standardising values',
'worked_example',
$m02_l8_s17$
Subtracting an array mean and dividing by its standard deviation can be expressed directly with vectorised operations.
$m02_l8_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'ds-ug-101-l08-s18',
'Lesson synthesis',
'application',
$m02_l8_s18$
Array reasoning centres on shape, dtype, axis, broadcasting and vectorisation.
$m02_l8_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s01',
'Vectors are fundamental in R',
'orientation',
$m02_l9_s1$
R is designed around vectorised data operations. Even many apparently scalar values are vectors of length one.

![R Vectors & Atomic Types](/academic/ds-ug-101/m02/r-vector-coercion.svg)
$m02_l9_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s02',
'Atomic type review',
'prerequisite_check',
$m02_l9_s2$
Logical, integer, double, character, complex and raw are core atomic categories.
$m02_l9_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s03',
'Creating vectors',
'theory',
$m02_l9_s3$
The `c()` function combines values into an atomic vector.
$m02_l9_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s04',
'Homogeneity',
'theory',
$m02_l9_s4$
An atomic vector has one common atomic type. Mixed inputs are coerced according to R's rules.
$m02_l9_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s05',
'Vectorised arithmetic',
'theory',
$m02_l9_s5$
Arithmetic naturally operates element-wise across compatible vectors.
$m02_l9_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s06',
'Element-wise transformation',
'worked_example',
$m02_l9_s6$
If `x <- c(2,4,6)`, then `x / 2` yields `1,2,3`.
$m02_l9_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s07',
'Logical indexing',
'theory',
$m02_l9_s7$
A logical vector can select positions where the condition is `TRUE`.
$m02_l9_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s08',
'Integer and name indexing',
'theory',
$m02_l9_s8$
Vectors can also be indexed by integer positions or names.
$m02_l9_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s09',
'Recycling',
'theory',
$m02_l9_s9$
R may recycle shorter vectors when lengths differ, sometimes with a warning.
$m02_l9_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s10',
'Recycling can silently encode the wrong computation',
'misconception',
$m02_l9_s10$
A result can be syntactically valid while pairing values in a pattern the analyst did not intend.
$m02_l9_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s11',
'Named vectors',
'worked_example',
$m02_l9_s11$
Names attach labels to vector elements and allow retrieval by name.
$m02_l9_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s12',
'Missing values',
'theory',
$m02_l9_s12$
`NA` propagates through many operations unless missingness is explicitly handled.
$m02_l9_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s13',
'Vectorised summaries',
'application',
$m02_l9_s13$
Functions such as `mean`, `sum` and `sd` operate naturally on vectors, with missing-value handling controlled by arguments.
$m02_l9_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s14',
'Type inspection',
'theory',
$m02_l9_s14$
Functions such as `typeof`, `class` and `length` answer different questions about an object.
$m02_l9_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s15',
'Class and storage type are not identical concepts',
'misconception',
$m02_l9_s15$
An object's user-facing class can differ from its underlying storage mode.
$m02_l9_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s16',
'Vectors as columns',
'application',
$m02_l9_s16$
Data-frame columns are typically vectors, making vector semantics foundational for later tabular programming.
$m02_l9_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s17',
'Coercion discovery',
'worked_example',
$m02_l9_s17$
Combining numeric values with character text typically produces a character vector.
$m02_l9_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'ds-ug-101-l09-s18',
'Lesson synthesis',
'application',
$m02_l9_s18$
R vector reasoning requires fluency with homogeneity, coercion, vectorisation, indexing, recycling and missingness.
$m02_l9_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s01',
'Beyond atomic vectors',
'orientation',
$m02_l10_s1$
R provides richer structures when values are heterogeneous, multidimensional or categorical.

![R Lists, Matrices & Factors](/academic/ds-ug-101/m02/r-structures.svg)
$m02_l10_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s02',
'Structure follows purpose',
'prerequisite_check',
$m02_l10_s2$
Before choosing a structure, ask whether data are homogeneous, rectangular, hierarchical or categorical.
$m02_l10_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s03',
'R lists',
'theory',
$m02_l10_s3$
Lists can contain heterogeneous objects, including other lists, vectors, models and functions.
$m02_l10_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s04',
'List indexing semantics',
'theory',
$m02_l10_s4$
`[` generally returns a sub-list while `[[` extracts an element. `$` retrieves named components.
$m02_l10_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s05',
'Extracting a named component',
'worked_example',
$m02_l10_s5$
A named list can represent multiple related objects and expose them through `$name`.
$m02_l10_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s06',
'Matrices',
'theory',
$m02_l10_s6$
Matrices are two-dimensional atomic structures. Every element therefore shares a common atomic type.
$m02_l10_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s07',
'Matrix indexing',
'theory',
$m02_l10_s7$
Rows and columns are selected using two-dimensional indexing syntax.
$m02_l10_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s08',
'Column summary',
'worked_example',
$m02_l10_s8$
Applying a column-wise operation requires recognising which dimension represents variables.
$m02_l10_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s09',
'Arrays',
'theory',
$m02_l10_s9$
R arrays generalise matrices beyond two dimensions while retaining homogeneous atomic storage.
$m02_l10_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s10',
'Factors',
'theory',
$m02_l10_s10$
Factors represent categorical values through integer codes and defined levels.
$m02_l10_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s11',
'Factor codes are not category values',
'misconception',
$m02_l10_s11$
The internal integer representation should not be interpreted as the numerical magnitude of the categories.
$m02_l10_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s12',
'Ordered factors',
'theory',
$m02_l10_s12$
Ordered factors encode an explicit ranking among levels while remaining categorical.
$m02_l10_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s13',
'Categorical modelling',
'application',
$m02_l10_s13$
Factors influence how categorical predictors are represented in statistical models.
$m02_l10_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s14',
'Attributes and classes',
'theory',
$m02_l10_s14$
R objects can carry attributes such as names, dimensions, levels and class that alter interpretation and method dispatch.
$m02_l10_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s15',
'Matrix and data frame are not interchangeable',
'misconception',
$m02_l10_s15$
Matrices are homogeneous; data frames permit different column types.
$m02_l10_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s16',
'Nested analytical objects',
'application',
$m02_l10_s16$
Many fitted model objects in R are lists containing coefficients, residuals, call information and diagnostics.
$m02_l10_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s17',
'Inspecting structure',
'worked_example',
$m02_l10_s17$
`str()` provides a compact summary of an object's nested structure and is a central diagnostic tool.
$m02_l10_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'ds-ug-101-l10-s18',
'Lesson synthesis',
'application',
$m02_l10_s18$
Lists manage heterogeneous components, matrices manage homogeneous 2D data, and factors encode categorical semantics.
$m02_l10_s18$,
'draft',
180
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s01',
'Translation requires semantic mapping',
'orientation',
$m02_l11_s1$
Python and R structures should not be paired mechanically by syntax. Similar-looking containers can have different type and indexing semantics.

![Comparing Python & R Data Structures](/academic/ds-ug-101/m02/python-r-structure-map.svg)
$m02_l11_s1$,
'draft',
10
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s02',
'Ask what the structure means',
'prerequisite_check',
$m02_l11_s2$
Determine whether the object represents a sequence, mapping, homogeneous array, heterogeneous record or categorical variable.
$m02_l11_s2$,
'draft',
20
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s03',
'Python list versus R list',
'theory',
$m02_l11_s3$
Python lists and R lists are both heterogeneous containers, but idiomatic use and indexing semantics differ.
$m02_l11_s3$,
'draft',
30
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s04',
'Python list versus R atomic vector',
'theory',
$m02_l11_s4$
Python lists can mix types freely; R atomic vectors coerce to a common type.
$m02_l11_s4$,
'draft',
40
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s05',
'Dictionary versus named structures',
'theory',
$m02_l11_s5$
Python dictionaries provide explicit key-value mapping. In R, named vectors and named lists can sometimes fill analogous roles.
$m02_l11_s5$,
'draft',
50
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s06',
'NumPy arrays versus R vectors and matrices',
'theory',
$m02_l11_s6$
Both ecosystems provide homogeneous numerical structures supporting vectorisation, but shape and indexing conventions differ.
$m02_l11_s6$,
'draft',
60
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s07',
'Translating a numeric vector',
'worked_example',
$m02_l11_s7$
A Python NumPy array and an R numeric vector often support analogous element-wise transformations.
$m02_l11_s7$,
'draft',
70
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s08',
'Index origin',
'theory',
$m02_l11_s8$
Python generally uses zero-based indexing while R uses one-based indexing.
$m02_l11_s8$,
'draft',
80
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s09',
'Subtracting one from every R index is not full translation',
'misconception',
$m02_l11_s9$
Indexing behaviour also differs in slicing, dropping dimensions, negative indices and logical selection.
$m02_l11_s9$,
'draft',
90
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s10',
'Missingness',
'theory',
$m02_l11_s10$
R's `NA`, Python's `None`, NumPy's `nan` and pandas missing-value types have different semantics.
$m02_l11_s10$,
'draft',
100
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s11',
'Choosing equivalent representations',
'application',
$m02_l11_s11$
Translation should preserve meaning: order, uniqueness, key association, dimensionality and type constraints.
$m02_l11_s11$,
'draft',
110
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s12',
'Record representation',
'worked_example',
$m02_l11_s12$
A Python dictionary may translate naturally to an R named list when representing one heterogeneous record.
$m02_l11_s12$,
'draft',
120
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s13',
'Categorical representation',
'theory',
$m02_l11_s13$
R factors and Python/pandas categorical types both encode categories but expose different APIs and modelling conventions.
$m02_l11_s13$,
'draft',
130
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s14',
'Vectorisation across languages',
'application',
$m02_l11_s14$
Both languages support vectorised data work, though base Python alone does not behave like NumPy or R vectors.
$m02_l11_s14$,
'draft',
140
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s15',
'Language syntax is not the abstraction',
'misconception',
$m02_l11_s15$
Learning `[]`, `[[ ]]`, `$`, dictionaries or arrays matters less than understanding the access and mutation semantics they encode.
$m02_l11_s15$,
'draft',
150
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s16',
'Cross-language debugging',
'application',
$m02_l11_s16$
When translated code behaves differently, inspect type, shape, index convention, missingness and mutability first.
$m02_l11_s16$,
'draft',
160
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s17',
'Semantic translation checklist',
'worked_example',
$m02_l11_s17$
Before translating a structure, record its type constraints, order, dimensionality, key semantics, missing-value behaviour and mutation rules.
$m02_l11_s17$,
'draft',
170
);


insert into public.academic_lesson_sections
(lesson_id,section_key,title,section_type,body,lifecycle_status,sort_order)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'ds-ug-101-l11-s18',
'Module synthesis',
'application',
$m02_l11_s18$
Data structures are computational models. Correct structure choice makes later algorithms clearer, safer and easier to reproduce.
$m02_l11_s18$,
'draft',
180
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'teaching_strategy',
'M02 · L6 · Teaching progression',
$m02_l6_ti1$
Teach Python Lists, Tuples & Sequence Semantics by beginning with the question the structure is designed to answer, then introduce syntax.
$m02_l6_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'explanation_variant',
'M02 · L6 · Alternative explanation',
$m02_l6_ti2$
Provide a visual structural explanation, a tiny executable example and one contrasting counterexample for Python Lists, Tuples & Sequence Semantics.
$m02_l6_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'misconception',
'M02 · L6 · Misconception diagnostic',
$m02_l6_ti3$
Diagnose learners who identify structures by brackets or punctuation instead of semantics in Python Lists, Tuples & Sequence Semantics.
$m02_l6_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'diagnostic_question',
'M02 · L6 · Diagnostic question',
$m02_l6_ti4$
Ask the learner to predict type, shape, indexing result or mutation behaviour before execution.
$m02_l6_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'intervention_strategy',
'M02 · L6 · Intervention strategy',
$m02_l6_ti5$
If reasoning fails, reduce the object to two or three elements and trace access or mutation explicitly.
$m02_l6_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'socratic_sequence',
'M02 · L6 · Socratic sequence',
$m02_l6_ti6$
Ask: What does this container preserve? How is an element located? Can it mutate? What type restrictions apply?
$m02_l6_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'example_ladder',
'M02 · L6 · Example ladder',
$m02_l6_ti7$
Progress from construction → inspection → access → transformation → failure case for Python Lists, Tuples & Sequence Semantics.
$m02_l6_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'diagnostic_question',
'M02 · L6 · Execution diagnostic',
$m02_l6_ti8$
Require one equivalent or intentionally contrasting Python/R execution and ask the learner to explain the semantic difference.
$m02_l6_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'teaching_strategy',
'M02 · L6 · Live-console protocol',
$m02_l6_ti9$
Use the live console after prediction, then require the learner to modify the example and explain why the output changes.
$m02_l6_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
'mastery_criterion',
'M02 · L6 · Mastery criterion',
$m02_l6_ti10$
Mastery requires choosing the structure from semantics, predicting access and mutation, and identifying one cross-language difference in Python Lists, Tuples & Sequence Semantics.
$m02_l6_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'teaching_strategy',
'M02 · L7 · Teaching progression',
$m02_l7_ti1$
Teach Python Dictionaries, Sets & Mapping Structures by beginning with the question the structure is designed to answer, then introduce syntax.
$m02_l7_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'explanation_variant',
'M02 · L7 · Alternative explanation',
$m02_l7_ti2$
Provide a visual structural explanation, a tiny executable example and one contrasting counterexample for Python Dictionaries, Sets & Mapping Structures.
$m02_l7_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'misconception',
'M02 · L7 · Misconception diagnostic',
$m02_l7_ti3$
Diagnose learners who identify structures by brackets or punctuation instead of semantics in Python Dictionaries, Sets & Mapping Structures.
$m02_l7_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'diagnostic_question',
'M02 · L7 · Diagnostic question',
$m02_l7_ti4$
Ask the learner to predict type, shape, indexing result or mutation behaviour before execution.
$m02_l7_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'intervention_strategy',
'M02 · L7 · Intervention strategy',
$m02_l7_ti5$
If reasoning fails, reduce the object to two or three elements and trace access or mutation explicitly.
$m02_l7_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'socratic_sequence',
'M02 · L7 · Socratic sequence',
$m02_l7_ti6$
Ask: What does this container preserve? How is an element located? Can it mutate? What type restrictions apply?
$m02_l7_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'example_ladder',
'M02 · L7 · Example ladder',
$m02_l7_ti7$
Progress from construction → inspection → access → transformation → failure case for Python Dictionaries, Sets & Mapping Structures.
$m02_l7_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'diagnostic_question',
'M02 · L7 · Execution diagnostic',
$m02_l7_ti8$
Require one equivalent or intentionally contrasting Python/R execution and ask the learner to explain the semantic difference.
$m02_l7_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'teaching_strategy',
'M02 · L7 · Live-console protocol',
$m02_l7_ti9$
Use the live console after prediction, then require the learner to modify the example and explain why the output changes.
$m02_l7_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
'mastery_criterion',
'M02 · L7 · Mastery criterion',
$m02_l7_ti10$
Mastery requires choosing the structure from semantics, predicting access and mutation, and identifying one cross-language difference in Python Dictionaries, Sets & Mapping Structures.
$m02_l7_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'teaching_strategy',
'M02 · L8 · Teaching progression',
$m02_l8_ti1$
Teach NumPy Arrays & Vectorised Computation by beginning with the question the structure is designed to answer, then introduce syntax.
$m02_l8_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'explanation_variant',
'M02 · L8 · Alternative explanation',
$m02_l8_ti2$
Provide a visual structural explanation, a tiny executable example and one contrasting counterexample for NumPy Arrays & Vectorised Computation.
$m02_l8_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'misconception',
'M02 · L8 · Misconception diagnostic',
$m02_l8_ti3$
Diagnose learners who identify structures by brackets or punctuation instead of semantics in NumPy Arrays & Vectorised Computation.
$m02_l8_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'diagnostic_question',
'M02 · L8 · Diagnostic question',
$m02_l8_ti4$
Ask the learner to predict type, shape, indexing result or mutation behaviour before execution.
$m02_l8_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'intervention_strategy',
'M02 · L8 · Intervention strategy',
$m02_l8_ti5$
If reasoning fails, reduce the object to two or three elements and trace access or mutation explicitly.
$m02_l8_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'socratic_sequence',
'M02 · L8 · Socratic sequence',
$m02_l8_ti6$
Ask: What does this container preserve? How is an element located? Can it mutate? What type restrictions apply?
$m02_l8_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'example_ladder',
'M02 · L8 · Example ladder',
$m02_l8_ti7$
Progress from construction → inspection → access → transformation → failure case for NumPy Arrays & Vectorised Computation.
$m02_l8_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'diagnostic_question',
'M02 · L8 · Execution diagnostic',
$m02_l8_ti8$
Require one equivalent or intentionally contrasting Python/R execution and ask the learner to explain the semantic difference.
$m02_l8_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'teaching_strategy',
'M02 · L8 · Live-console protocol',
$m02_l8_ti9$
Use the live console after prediction, then require the learner to modify the example and explain why the output changes.
$m02_l8_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
'mastery_criterion',
'M02 · L8 · Mastery criterion',
$m02_l8_ti10$
Mastery requires choosing the structure from semantics, predicting access and mutation, and identifying one cross-language difference in NumPy Arrays & Vectorised Computation.
$m02_l8_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'teaching_strategy',
'M02 · L9 · Teaching progression',
$m02_l9_ti1$
Teach R Vectors & Atomic Types by beginning with the question the structure is designed to answer, then introduce syntax.
$m02_l9_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'explanation_variant',
'M02 · L9 · Alternative explanation',
$m02_l9_ti2$
Provide a visual structural explanation, a tiny executable example and one contrasting counterexample for R Vectors & Atomic Types.
$m02_l9_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'misconception',
'M02 · L9 · Misconception diagnostic',
$m02_l9_ti3$
Diagnose learners who identify structures by brackets or punctuation instead of semantics in R Vectors & Atomic Types.
$m02_l9_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'diagnostic_question',
'M02 · L9 · Diagnostic question',
$m02_l9_ti4$
Ask the learner to predict type, shape, indexing result or mutation behaviour before execution.
$m02_l9_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'intervention_strategy',
'M02 · L9 · Intervention strategy',
$m02_l9_ti5$
If reasoning fails, reduce the object to two or three elements and trace access or mutation explicitly.
$m02_l9_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'socratic_sequence',
'M02 · L9 · Socratic sequence',
$m02_l9_ti6$
Ask: What does this container preserve? How is an element located? Can it mutate? What type restrictions apply?
$m02_l9_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'example_ladder',
'M02 · L9 · Example ladder',
$m02_l9_ti7$
Progress from construction → inspection → access → transformation → failure case for R Vectors & Atomic Types.
$m02_l9_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'diagnostic_question',
'M02 · L9 · Execution diagnostic',
$m02_l9_ti8$
Require one equivalent or intentionally contrasting Python/R execution and ask the learner to explain the semantic difference.
$m02_l9_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'teaching_strategy',
'M02 · L9 · Live-console protocol',
$m02_l9_ti9$
Use the live console after prediction, then require the learner to modify the example and explain why the output changes.
$m02_l9_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
'mastery_criterion',
'M02 · L9 · Mastery criterion',
$m02_l9_ti10$
Mastery requires choosing the structure from semantics, predicting access and mutation, and identifying one cross-language difference in R Vectors & Atomic Types.
$m02_l9_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'teaching_strategy',
'M02 · L10 · Teaching progression',
$m02_l10_ti1$
Teach R Lists, Matrices & Factors by beginning with the question the structure is designed to answer, then introduce syntax.
$m02_l10_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'explanation_variant',
'M02 · L10 · Alternative explanation',
$m02_l10_ti2$
Provide a visual structural explanation, a tiny executable example and one contrasting counterexample for R Lists, Matrices & Factors.
$m02_l10_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'misconception',
'M02 · L10 · Misconception diagnostic',
$m02_l10_ti3$
Diagnose learners who identify structures by brackets or punctuation instead of semantics in R Lists, Matrices & Factors.
$m02_l10_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'diagnostic_question',
'M02 · L10 · Diagnostic question',
$m02_l10_ti4$
Ask the learner to predict type, shape, indexing result or mutation behaviour before execution.
$m02_l10_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'intervention_strategy',
'M02 · L10 · Intervention strategy',
$m02_l10_ti5$
If reasoning fails, reduce the object to two or three elements and trace access or mutation explicitly.
$m02_l10_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'socratic_sequence',
'M02 · L10 · Socratic sequence',
$m02_l10_ti6$
Ask: What does this container preserve? How is an element located? Can it mutate? What type restrictions apply?
$m02_l10_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'example_ladder',
'M02 · L10 · Example ladder',
$m02_l10_ti7$
Progress from construction → inspection → access → transformation → failure case for R Lists, Matrices & Factors.
$m02_l10_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'diagnostic_question',
'M02 · L10 · Execution diagnostic',
$m02_l10_ti8$
Require one equivalent or intentionally contrasting Python/R execution and ask the learner to explain the semantic difference.
$m02_l10_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'teaching_strategy',
'M02 · L10 · Live-console protocol',
$m02_l10_ti9$
Use the live console after prediction, then require the learner to modify the example and explain why the output changes.
$m02_l10_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
'mastery_criterion',
'M02 · L10 · Mastery criterion',
$m02_l10_ti10$
Mastery requires choosing the structure from semantics, predicting access and mutation, and identifying one cross-language difference in R Lists, Matrices & Factors.
$m02_l10_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'teaching_strategy',
'M02 · L11 · Teaching progression',
$m02_l11_ti1$
Teach Comparing Python & R Data Structures by beginning with the question the structure is designed to answer, then introduce syntax.
$m02_l11_ti1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'explanation_variant',
'M02 · L11 · Alternative explanation',
$m02_l11_ti2$
Provide a visual structural explanation, a tiny executable example and one contrasting counterexample for Comparing Python & R Data Structures.
$m02_l11_ti2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'misconception',
'M02 · L11 · Misconception diagnostic',
$m02_l11_ti3$
Diagnose learners who identify structures by brackets or punctuation instead of semantics in Comparing Python & R Data Structures.
$m02_l11_ti3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'diagnostic_question',
'M02 · L11 · Diagnostic question',
$m02_l11_ti4$
Ask the learner to predict type, shape, indexing result or mutation behaviour before execution.
$m02_l11_ti4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'intervention_strategy',
'M02 · L11 · Intervention strategy',
$m02_l11_ti5$
If reasoning fails, reduce the object to two or three elements and trace access or mutation explicitly.
$m02_l11_ti5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'socratic_sequence',
'M02 · L11 · Socratic sequence',
$m02_l11_ti6$
Ask: What does this container preserve? How is an element located? Can it mutate? What type restrictions apply?
$m02_l11_ti6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'example_ladder',
'M02 · L11 · Example ladder',
$m02_l11_ti7$
Progress from construction → inspection → access → transformation → failure case for Comparing Python & R Data Structures.
$m02_l11_ti7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'diagnostic_question',
'M02 · L11 · Execution diagnostic',
$m02_l11_ti8$
Require one equivalent or intentionally contrasting Python/R execution and ask the learner to explain the semantic difference.
$m02_l11_ti8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'teaching_strategy',
'M02 · L11 · Live-console protocol',
$m02_l11_ti9$
Use the live console after prediction, then require the learner to modify the example and explain why the output changes.
$m02_l11_ti9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);


insert into public.academic_teaching_intelligence
(
lesson_id,intelligence_type,title,body,intended_for,
learner_level,rigor_level,lifecycle_status,sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
'mastery_criterion',
'M02 · L11 · Mastery criterion',
$m02_l11_ti10$
Mastery requires choosing the structure from semantics, predicting access and mutation, and identifying one cross-language difference in Comparing Python & R Data Structures.
$m02_l11_ti10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
    and s.section_key='ds-ug-101-l06-s07'
),
'list-mutation-aliasing',
'Explore list mutation and aliasing',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_6_1_py$
a = [10, 20, 30]
b = a
b[0] = 999

print("a:", a)
print("b:", b)

$m02_ex_6_1_py$,
$m02_ex_6_1_r$
a <- list(10, 20, 30)
b <- a
b[[1]] <- 999

print(a)
print(b)

$m02_ex_6_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=6
    and s.section_key='ds-ug-101-l06-s12'
),
'sequence-slicing',
'Experiment with sequence slicing',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_6_2_py$
x = [10, 20, 30, 40, 50]

print(x[1:4])
print(x[::-1])

$m02_ex_6_2_py$,
$m02_ex_6_2_r$
x <- c(10, 20, 30, 40, 50)

print(x[2:4])
print(rev(x))

$m02_ex_6_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
    and s.section_key='ds-ug-101-l07-s07'
),
'dictionary-lookup',
'Build and query a mapping',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_7_1_py$
person = {
    "age": 28,
    "city": "Bristol",
    "score": 91.5
}

print(person["city"])
print(person.get("country", "missing"))

$m02_ex_7_1_py$,
$m02_ex_7_1_r$
person <- list(
  age = 28,
  city = "Bristol",
  score = 91.5
)

print(person$city)
print(person$country)

$m02_ex_7_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=7
    and s.section_key='ds-ug-101-l07-s12'
),
'set-operations',
'Use membership and set operations',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_7_2_py$
a = {"A", "B", "C"}
b = {"B", "C", "D"}

print(a & b)
print(a - b)

$m02_ex_7_2_py$,
$m02_ex_7_2_r$
a <- c("A", "B", "C")
b <- c("B", "C", "D")

print(intersect(a, b))
print(setdiff(a, b))

$m02_ex_7_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
    and s.section_key='ds-ug-101-l08-s07'
),
'numpy-vectorisation',
'Compare vectorised array operations',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_8_1_py$
import numpy as np

x = np.array([1, 2, 3, 4])
print(x * 10)
print(x[x > 2])

$m02_ex_8_1_py$,
$m02_ex_8_1_r$
x <- c(1, 2, 3, 4)

print(x * 10)
print(x[x > 2])

$m02_ex_8_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=8
    and s.section_key='ds-ug-101-l08-s12'
),
'numpy-axis',
'Reason about array axes',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_8_2_py$
import numpy as np

x = np.array([
    [1, 2, 3],
    [4, 5, 6]
])

print(x.shape)
print(x.mean(axis=0))
print(x.mean(axis=1))

$m02_ex_8_2_py$,
$m02_ex_8_2_r$
x <- matrix(
  c(1, 2, 3, 4, 5, 6),
  nrow = 2,
  byrow = TRUE
)

print(dim(x))
print(colMeans(x))
print(rowMeans(x))

$m02_ex_8_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
    and s.section_key='ds-ug-101-l09-s07'
),
'r-vector-coercion',
'Observe vector coercion',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_9_1_py$
values = [1, 2.5, "3"]

for value in values:
    print(value, type(value))

$m02_ex_9_1_py$,
$m02_ex_9_1_r$
values <- c(1, 2.5, "3")

print(values)
print(typeof(values))

$m02_ex_9_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=9
    and s.section_key='ds-ug-101-l09-s12'
),
'logical-indexing',
'Filter with logical conditions',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_9_2_py$
x = [2, 5, 8, 11]

print([value for value in x if value > 6])

$m02_ex_9_2_py$,
$m02_ex_9_2_r$
x <- c(2, 5, 8, 11)

print(x[x > 6])

$m02_ex_9_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
    and s.section_key='ds-ug-101-l10-s07'
),
'r-list-extraction',
'Compare list extraction semantics',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_10_1_py$
person = {
    "name": "Alex",
    "scores": [72, 81, 90]
}

print(person["name"])
print(person["scores"][1])

$m02_ex_10_1_py$,
$m02_ex_10_1_r$
person <- list(
  name = "Alex",
  scores = c(72, 81, 90)
)

print(person$name)
print(person$scores[2])

$m02_ex_10_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=10
    and s.section_key='ds-ug-101-l10-s12'
),
'matrix-factor',
'Inspect matrix and categorical structures',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_10_2_py$
import numpy as np

x = np.array([
    [1, 2],
    [3, 4]
])

print(x)
print(x.shape)

$m02_ex_10_2_py$,
$m02_ex_10_2_r$
x <- matrix(c(1,2,3,4), nrow=2)
group <- factor(c("control","treated","control"))

print(x)
print(dim(x))
print(group)
print(levels(group))

$m02_ex_10_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
    and s.section_key='ds-ug-101-l11-s07'
),
'cross-language-index',
'Compare index conventions',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_11_1_py$
x = [10, 20, 30, 40]

print(x[0])
print(x[1:3])

$m02_ex_11_1_py$,
$m02_ex_11_1_r$
x <- c(10, 20, 30, 40)

print(x[1])
print(x[2:3])

$m02_ex_11_1_r$,
null,
'{}'::jsonb,
15000,
'draft',
10
);


insert into public.academic_code_exercises
(
lesson_id,
section_id,
slug,
title,
instructions,
allow_python,
allow_r,
default_language,
python_starter_code,
r_starter_code,
expected_output,
package_manifest,
execution_timeout_ms,
lifecycle_status,
sort_order
)
values (
(
  select l.id
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
),
(
  select s.id
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02'
    and l.lesson_number=11
    and s.section_key='ds-ug-101-l11-s12'
),
'structure-inspection',
'Inspect structure before translating',
'Predict the result before execution. Run the example in both languages, then change one structural feature and explain the resulting behaviour.',
true,
true,
'python',
$m02_ex_11_2_py$
record = {
    "id": "A12",
    "values": [4.2, 5.1, 6.3],
    "active": True
}

print(type(record))
for key, value in record.items():
    print(key, type(value), value)

$m02_ex_11_2_py$,
$m02_ex_11_2_r$
record <- list(
  id = "A12",
  values = c(4.2, 5.1, 6.3),
  active = TRUE
)

print(typeof(record))
str(record)

$m02_ex_11_2_r$,
null,
'{}'::jsonb,
15000,
'draft',
20
);


do $verify$
declare
  v_sections integer;
  v_ti integer;
  v_exercises integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02';

  select count(*)
  into v_exercises
  from public.academic_code_exercises e
  join public.academic_lessons l on l.id=e.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and m.module_key='M02';

  if v_sections <> 108 then
    raise exception 'DS M02 expected 108 sections, found %',v_sections;
  end if;

  if v_ti <> 60 then
    raise exception 'DS M02 expected 60 TI records, found %',v_ti;
  end if;

  if v_exercises <> 12 then
    raise exception 'DS M02 expected 12 coding exercises, found %',v_exercises;
  end if;

  if exists (
    select 1
    from (
      select l.id,count(s.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_lesson_sections s on s.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M02'
      group by l.id
    ) q
    where q.n<>18
  ) then
    raise exception 'DS M02 section distribution must be 18 per lesson.';
  end if;

  if exists (
    select 1
    from (
      select l.id,count(ti.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M02'
      group by l.id
    ) q
    where q.n<>10
  ) then
    raise exception 'DS M02 TI distribution must be 10 per lesson.';
  end if;

  if exists (
    select 1
    from (
      select l.id,count(e.*) n
      from public.academic_lessons l
      join public.academic_course_modules m on m.id=l.module_id
      left join public.academic_code_exercises e on e.lesson_id=l.id
      where m.course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
        and m.module_key='M02'
      group by l.id
    ) q
    where q.n<>2
  ) then
    raise exception 'DS M02 coding exercise distribution must be 2 per lesson.';
  end if;

end;
$verify$;

commit;
