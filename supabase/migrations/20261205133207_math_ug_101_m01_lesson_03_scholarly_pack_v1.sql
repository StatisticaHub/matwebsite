-- ============================================================
-- MATH-UG-101
-- M01 · Functions, Real Numbers & Mathematical Reasoning
-- Lesson 3 · Composition, Inverse Functions & Transformations
--
-- 16 scholarly sections
-- 10 teaching-intelligence records
-- 3 teaching visuals
--
-- Lifecycle remains draft.
-- ============================================================

begin;

do $identity$
declare
  v_count integer;
  v_sections integer;
  v_ti integer;
begin
  select count(*)
  into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number=3
    and l.slug='math-ug-101-l03'
    and l.title='Composition, Inverse Functions & Transformations';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M01 L03 identity gate failed: found %',v_count;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number=3;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number=3;

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'MATH M01 L03 requires empty scholarly shell. sections=%, TI=%',
      v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=195,
    rigor_level=3,
    tutor_focus='Develop composition, inverse functions and graph transformations as structural operations. Emphasise domain compatibility, injectivity and the distinction between inverse and reciprocal.',
    student_focus='Construct compositions, determine their domains, test invertibility, calculate inverse functions and interpret graph transformations accurately.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M01'
  and l.lesson_number=3;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'orientation','orientation','Building functions from functions',
$mathbody$
Functions can be combined in several distinct ways.

If $f$ and $g$ are functions, we may form sums, products, quotients and, most importantly for calculus, **compositions**.

Composition represents successive dependence:

$$
x
\longmapsto
g(x)
\longmapsto
f(g(x)).
$$

![Composition as successive mappings](/academic/math-ug-101/m01/composition-machine.svg)

This idea later becomes central to the chain rule, implicit relationships, coordinate changes and mathematical modelling.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already be able to:

- determine function domains;
- evaluate functions at numerical or algebraic inputs;
- manipulate elementary function families;
- distinguish range from codomain;
- interpret a graph.

Diagnostic prompts:

1. If $f(x)=x^2+1$, compute $f(3)$ and $f(t+1)$.
2. What is the domain of $\sqrt{x-2}$?
3. Is $x^2$ one-to-one on $\mathbb R$?
4. What is the difference between $1/f(x)$ and $f^{-1}(x)$?

The fourth question is especially important.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'composition-definition','theory','Definition of composition',
$mathbody$
Given functions $g:A\to B$ and $f:B\to C$, the composition

$$
f\circ g
$$

is defined by

$$
(f\circ g)(x)=f(g(x)).
$$

The order matters.

The notation $f\circ g$ means:

1. apply $g$ first;
2. apply $f$ second.

In general,

$$
f\circ g\ne g\circ f.
$$

Composition is therefore usually **not commutative**.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'composition-domain','derivation','Domain of a composition',
$mathbody$
The domain of $f\circ g$ is not simply the domain of $g$.

We require both:

$$
x\in\operatorname{Dom}(g)
$$

and

$$
g(x)\in\operatorname{Dom}(f).
$$

Thus

$$
\operatorname{Dom}(f\circ g)
=
\{x\in\operatorname{Dom}(g):g(x)\in\operatorname{Dom}(f)\}.
$$

For example, let

$$
g(x)=x-1,
\qquad
f(u)=\sqrt{u}.
$$

Then

$$
(f\circ g)(x)=\sqrt{x-1},
$$

which requires

$$
x\ge1.
$$

Domain compatibility is part of the composition itself.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'worked-composition','worked_example','Worked example: composition in both orders',
$mathbody$
Let

$$
f(x)=x^2,
\qquad
g(x)=x+3.
$$

Then

$$
(f\circ g)(x)
=
f(x+3)
=
(x+3)^2.
$$

But

$$
(g\circ f)(x)
=
g(x^2)
=
x^2+3.
$$

Therefore

$$
f\circ g\ne g\circ f.
$$

The two expressions differ because the operations occur in different orders.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'identity-function','theory','Identity functions',
$mathbody$
The identity function on a set $A$ is

$$
\operatorname{id}_A(x)=x.
$$

It acts as a neutral element under composition:

$$
f\circ\operatorname{id}_A=f
$$

when the domains are compatible, and

$$
\operatorname{id}_B\circ f=f
$$

for $f:A\to B$.

Inverse functions are defined through composition with identity functions.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'injective','theory','Injective functions',
$mathbody$
A function $f:A\to B$ is **injective** if

$$
f(x_1)=f(x_2)
\Longrightarrow
x_1=x_2.
$$

Equivalently,

$$
x_1\ne x_2
\Longrightarrow
f(x_1)\ne f(x_2).
$$

Graphically, an injective real-valued function passes the horizontal-line test.

Injectivity means outputs determine inputs uniquely.

This is exactly the property needed for an inverse function to exist on the full range.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'inverse-definition','theory','Definition of an inverse function',
$mathbody$
Suppose

$$
f:A\to B
$$

is bijective.

Its inverse

$$
f^{-1}:B\to A
$$

satisfies

$$
f^{-1}(f(x))=x
$$

for every $x\in A$, and

$$
f(f^{-1}(y))=y
$$

for every $y\in B$.

Equivalently,

$$
f^{-1}\circ f=\operatorname{id}_A
$$

and

$$
f\circ f^{-1}=\operatorname{id}_B.
$$

The inverse reverses the original mapping.
$mathbody$,80,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'inverse-not-reciprocal','misconception','Inverse function is not reciprocal',
$mathbody$
The notation

$$
f^{-1}
$$

does **not** mean

$$
\frac1f.
$$

For example, if

$$
f(x)=2x+3,
$$

then solving

$$
y=2x+3
$$

for $x$ gives

$$
x=\frac{y-3}{2},
$$

so

$$
f^{-1}(x)=\frac{x-3}{2}.
$$

By contrast,

$$
\frac1{f(x)}=\frac1{2x+3}.
$$

These are entirely different functions.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'finding-inverse','derivation','Finding an inverse algebraically',
$mathbody$
To find an inverse:

1. write
   $$
   y=f(x);
   $$
2. solve the equation for $x$ in terms of $y$;
3. exchange the variable labels.

For

$$
f(x)=\frac{3x-2}{5},
$$

write

$$
y=\frac{3x-2}{5}.
$$

Then

$$
5y=3x-2,
$$

so

$$
x=\frac{5y+2}{3}.
$$

Therefore

$$
f^{-1}(x)=\frac{5x+2}{3}.
$$

Always verify by composition.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'restrict-domain','application','Restricting a domain to obtain an inverse',
$mathbody$
The function

$$
f(x)=x^2
$$

is not injective on $\mathbb R$ because

$$
f(a)=f(-a).
$$

However, if we restrict the domain to

$$
[0,\infty),
$$

then $f$ becomes injective and has inverse

$$
f^{-1}(x)=\sqrt{x}.
$$

If instead we restrict the domain to

$$
(-\infty,0],
$$

the inverse becomes

$$
f^{-1}(x)=-\sqrt{x}.
$$

The inverse therefore depends on the chosen domain.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'inverse-graph','theory','Graphical relationship between a function and its inverse',
$mathbody$
If

$$
(a,b)
$$

lies on the graph of $f$, then

$$
(b,a)
$$

lies on the graph of $f^{-1}$.

Thus the graphs are reflections of one another across

$$
y=x.
$$

![A function and its inverse](/academic/math-ug-101/m01/inverse-reflection.svg)

This is a coordinate consequence of swapping input and output.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'transformations','theory','Transformations of graphs',
$mathbody$
Starting from $y=f(x)$:

$$
y=f(x)+k
$$

shifts vertically by $k$.

$$
y=f(x-h)
$$

shifts horizontally by $h$.

$$
y=af(x)
$$

scales vertical distances by $|a|$ and reflects across the $x$-axis if $a<0$.

$$
y=f(bx)
$$

changes horizontal scale by factor $1/|b|$ and reflects across the $y$-axis if $b<0$.

![Core graph transformations](/academic/math-ug-101/m01/graph-transformations.svg)
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'transformation-order','worked_example','Worked example: transformation order',
$mathbody$
Start from

$$
f(x)=x^2.
$$

Consider

$$
g(x)=2(x-3)^2+1.
$$

This can be read as:

1. shift the parabola right by $3$;
2. stretch vertically by factor $2$;
3. shift upward by $1$.

Its vertex moves from

$$
(0,0)
$$

to

$$
(3,1).
$$

The horizontal displacement comes from the expression inside the input, while the vertical changes act on the output.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'misconceptions','misconception','Misconception clinic',
$mathbody$
Correct these errors:

**Incorrect:** $(f\circ g)(x)=g(f(x))$.

The notation $f\circ g$ means $f(g(x))$.

**Incorrect:** $f^{-1}(x)=1/f(x)$.

Inverse and reciprocal are different concepts.

**Incorrect:** every function has an inverse function.

An inverse function on the full range requires injectivity.

**Incorrect:** $f(x-h)$ shifts left by $h$.

For $h>0$, it shifts right.

**Incorrect:** if a formula simplifies, composition domains can be ignored.

Domain restrictions remain part of the function.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
This lesson introduced three structural ideas.

First, composition represents successive dependence:

$$
(f\circ g)(x)=f(g(x)).
$$

Second, inverse functions reverse mappings:

$$
f^{-1}\circ f=\operatorname{id}.
$$

Third, graph transformations produce new functions systematically from old ones.

These ideas lead directly into mathematical logic and proof. The next lesson formalises statements, quantifiers, implications, equivalence and proof strategies so that later limit arguments can be written rigorously.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Opening diagnostic','diagnostic_question','Ask the learner to compute f(g(x)) and g(f(x)) for two simple functions, then explain why the results differ. Follow by asking what f^{-1} means.','draft',10),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Composition order','misconception','Explicitly target reversal of composition order. Require the learner to narrate the pipeline in words before writing symbolic notation.','draft',20),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Domain compatibility','teaching_strategy','For every composition, require two checks: input lies in the domain of the inner function, and the inner output lies in the domain of the outer function.','draft',30),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Inverse versus reciprocal','misconception','Never allow f^{-1} to be introduced without contrasting it explicitly with 1/f. Use composition identities to define inverse structurally.','draft',40),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Inverse verification','teaching_strategy','After deriving an inverse algebraically, require both compositions to be checked wherever domains permit. This prevents symbol manipulation without structural understanding.','draft',50),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Visual strategy','teaching_strategy','Use the composition-machine visual to reinforce order, the inverse-reflection visual to connect coordinate swapping with y=x symmetry, and the transformation visual to separate input changes from output changes.','draft',60),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Transformation language','teaching_strategy','Require the learner to state each transformation verbally before sketching. Ask whether the change acts on the input or the output and how that predicts direction.','draft',70),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Mastery criterion','teaching_strategy','Mastery requires correct composition order and domains, clear inverse-function conditions, successful inverse verification and accurate interpretation of standard graph transformations.','draft',80),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Advanced extension','teaching_strategy','For advanced learners, frame inverse existence in terms of bijections and identity maps, and discuss inverse composition: (f∘g)^{-1}=g^{-1}∘f^{-1} when the required inverses exist.','draft',90),
((select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=3),'Retrieval sequence','teaching_strategy','End with mixed prompts requiring composition, domain determination, inverse identification, domain restriction and graph transformation from memory without labelled categories.','draft',100);

do $verify$
declare
  v_sections integer;
  v_ti integer;
begin
  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number=3;

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M01'
    and l.lesson_number=3;

  if v_sections<>16 then
    raise exception 'MATH M01 L03 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M01 L03 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
