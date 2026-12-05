-- ============================================================
-- MATH-UG-101
-- M03 · Differentiation: Definition, Rules & Theorems
-- Lesson 14 · Chain Rule & Differentiation of Compositions
-- ============================================================

begin;

do $identity$
declare
  v_count integer;
  v_sections integer;
  v_ti integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=14
    and l.slug='math-ug-101-l14'
    and l.title='Chain Rule & Differentiation of Compositions';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M03 L14 identity gate failed: found %',v_count;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=14;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=14;

  if v_sections<>0 or v_ti<>0 then
    raise exception 'MATH M03 L14 requires empty shell. sections=%, TI=%',v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=230,
    rigor_level=4,
    tutor_focus='Develop the chain rule conceptually, algebraically and through nested-function problems. Emphasise dependency structure and multiplication of local rates rather than purely mnemonic outside-inside teaching.',
    student_focus='Recognise composite functions, differentiate single-layer and multi-layer compositions, use substitution notation accurately and explain why derivative factors multiply through nested dependencies.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'orientation','orientation','Composition creates a new derivative structure',
$mathbody$
Many functions are built by feeding the output of one function into another.

For example,

$$
y=(x^2+1)^5
$$

can be written as

$$
u=x^2+1,
\qquad
y=u^5.
$$

The variable $x$ changes $u$, and the change in $u$ changes $y$.

The chain rule describes how these local rates combine.

![Chain rule flow](/academic/math-ug-101/m03/chain-rule-flow.svg)

The rule is therefore fundamentally about dependency, not merely an algebraic mnemonic.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already be able to:

- identify function composition;
- differentiate powers;
- use product and quotient rules;
- interpret derivative notation;
- distinguish inner and outer functions.

Diagnostic prompts:

1. Write
   $$
   (x^2+3)^4
   $$
   as a composition.
2. If
   $$
   u=x^2+3,
   $$
   find $du/dx$.
3. If
   $$
   y=u^4,
   $$
   find $dy/du$.
4. Explain why differentiating only the outer power would miss part of the dependence on $x$.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'composition-structure','theory','Recognising composite functions',
$mathbody$
A composite function has the form

$$
(f\circ g)(x)=f(g(x)).
$$

The function $g$ acts first.

Its output becomes the input to $f$.

For

$$
y=(x^2+1)^5,
$$

the inner function is

$$
g(x)=x^2+1
$$

and the outer function is

$$
f(u)=u^5.
$$

![Nested composition](/academic/math-ug-101/m03/nested-composition.svg)

Correct chain-rule use begins with correctly identifying this architecture.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'chain-rule-statement','theory','The chain rule',
$mathbody$
Suppose $g$ is differentiable at $x$ and $f$ is differentiable at

$$
g(x).
$$

Then

$$
f\circ g
$$

is differentiable at $x$, and

$$
\boxed{
\frac{d}{dx}f(g(x))
=
f'(g(x))g'(x)
}.
$$

In Leibniz notation, if

$$
u=g(x)
$$

and

$$
y=f(u),
$$

then

$$
\boxed{
\frac{dy}{dx}
=
\frac{dy}{du}
\frac{du}{dx}
}.
$$

The notation reflects multiplication of local rates along the dependency chain.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'derivation-intuition','derivation','Why the chain rule multiplies rates',
$mathbody$
Suppose

$$
y=f(u)
$$

and

$$
u=g(x).
$$

For small changes,

$$
\Delta y
\approx
f'(u)\Delta u
$$

and

$$
\Delta u
\approx
g'(x)\Delta x.
$$

Substituting the second approximation into the first gives

$$
\Delta y
\approx
f'(u)g'(x)\Delta x.
$$

Therefore the local rate of change of $y$ with respect to $x$ is

$$
f'(g(x))g'(x).
$$

This is the local-linear meaning of the chain rule.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'power-composition','worked_example','Power of an inner function',
$mathbody$
Differentiate

$$
y=(x^2+1)^5.
$$

Set

$$
u=x^2+1.
$$

Then

$$
y=u^5.
$$

Differentiate the outer function:

$$
\frac{dy}{du}=5u^4.
$$

Differentiate the inner function:

$$
\frac{du}{dx}=2x.
$$

Therefore

$$
\frac{dy}{dx}
=
5u^4(2x).
$$

Substituting back,

$$
\boxed{
\frac{dy}{dx}
=
10x(x^2+1)^4
}.
$$
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'general-power-chain','theory','Generalised power rule',
$mathbody$
If

$$
y=[g(x)]^n,
$$

then the chain rule gives

$$
\boxed{
\frac{dy}{dx}
=
n[g(x)]^{n-1}g'(x)
}.
$$

This is sometimes called the generalised power rule.

The ordinary power rule is recovered by choosing

$$
g(x)=x.
$$

The additional factor

$$
g'(x)
$$

records the rate at which the inner function itself changes.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'trig-composition','worked_example','Trigonometric composition',
$mathbody$
Suppose

$$
y=\sin(x^3).
$$

The outer function is

$$
f(u)=\sin u
$$

and the inner function is

$$
u=x^3.
$$

Thus

$$
\frac{dy}{du}=\cos u
$$

and

$$
\frac{du}{dx}=3x^2.
$$

Therefore

$$
\boxed{
\frac{dy}{dx}
=
3x^2\cos(x^3)
}.
$$

The derivative of the outer function is evaluated at the unchanged inner expression.
$mathbody$,80,'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'exponential-composition','worked_example','Exponential composition',
$mathbody$
Differentiate

$$
y=e^{x^2+3x}.
$$

Let

$$
u=x^2+3x.
$$

Then

$$
y=e^u.
$$

The outer derivative is

$$
\frac{dy}{du}=e^u,
$$

and the inner derivative is

$$
\frac{du}{dx}=2x+3.
$$

Therefore

$$
\boxed{
\frac{dy}{dx}
=
(2x+3)e^{x^2+3x}
}.
$$

The exponential function reproduces itself under differentiation, while the chain rule contributes the derivative of the exponent.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'logarithmic-composition','worked_example','Logarithmic composition',
$mathbody$
Differentiate

$$
y=\ln(x^2+4).
$$

Let

$$
u=x^2+4.
$$

Then

$$
y=\ln u.
$$

Since

$$
\frac{dy}{du}=\frac1u
$$

and

$$
\frac{du}{dx}=2x,
$$

we obtain

$$
\frac{dy}{dx}
=
\frac{2x}{x^2+4}.
$$

Thus

$$
\boxed{
\frac{d}{dx}\ln(g(x))
=
\frac{g'(x)}{g(x)}
}
$$

whenever the logarithm is defined.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'multi-layer-chain','theory','Multi-layer compositions',
$mathbody$
Some functions contain more than one layer of composition.

For example,

$$
y=\sin\left((x^2+1)^3\right).
$$

There are three dependency levels:

$$
x
\longrightarrow
u=x^2+1
\longrightarrow
v=u^3
\longrightarrow
y=\sin v.
$$

The chain rule applies at each layer:

$$
\frac{dy}{dx}
=
\frac{dy}{dv}
\frac{dv}{du}
\frac{du}{dx}.
$$

![Multi-layer chain rule](/academic/math-ug-101/m03/chain-rule-multilevel.svg)

Each dependency contributes one derivative factor.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'multi-layer-example','worked_example','Worked multi-layer chain rule',
$mathbody$
Differentiate

$$
y=\sin\left((x^2+1)^3\right).
$$

Set

$$
u=x^2+1,
$$

$$
v=u^3,
$$

and

$$
y=\sin v.
$$

Then

$$
\frac{dy}{dv}=\cos v,
$$

$$
\frac{dv}{du}=3u^2,
$$

and

$$
\frac{du}{dx}=2x.
$$

Therefore

$$
\frac{dy}{dx}
=
\cos v\cdot3u^2\cdot2x.
$$

Substituting back,

$$
\boxed{
\frac{dy}{dx}
=
6x(x^2+1)^2
\cos\left((x^2+1)^3\right)
}.
$$
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'chain-product-combination','application','Chain rule combined with the product rule',
$mathbody$
Derivative problems often require more than one rule.

Consider

$$
y=x^2\sin(x^3).
$$

The outer algebraic structure is a product.

Therefore

$$
y'
=
2x\sin(x^3)
+
x^2\frac{d}{dx}\sin(x^3).
$$

Now differentiate the second factor using the chain rule:

$$
\frac{d}{dx}\sin(x^3)
=
3x^2\cos(x^3).
$$

Hence

$$
\boxed{
y'
=
2x\sin(x^3)
+
3x^4\cos(x^3)
}.
$$

Rule selection should proceed from the outermost algebraic structure inward.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'dependency-interpretation','application','Chain rule as sensitivity propagation',
$mathbody$
Suppose temperature $T$ depends on altitude $h$, while altitude depends on time $t$.

Then

$$
T=T(h(t)).
$$

The chain rule gives

$$
\frac{dT}{dt}
=
\frac{dT}{dh}
\frac{dh}{dt}.
$$

The units confirm the structure:

$$
\frac{\text{degrees}}{\text{metre}}
\cdot
\frac{\text{metres}}{\text{second}}
=
\frac{\text{degrees}}{\text{second}}.
$$

Thus the chain rule describes how sensitivity propagates through linked quantities.

This interpretation is fundamental in modelling, statistics, optimisation and scientific computation.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:**

$$
\frac{d}{dx}(x^2+1)^5
=
5(x^2+1)^4.
$$

This omits the inner derivative.

The correct result is

$$
10x(x^2+1)^4.
$$

**Incorrect:** the chain rule means simply “differentiate outside then inside”.

That mnemonic is incomplete unless the derivative factors are multiplied and the inner expression is preserved appropriately.

**Incorrect:** every nested-looking expression uses only the chain rule.

An expression such as

$$
x^2\sin(x^3)
$$

requires both product and chain rules.

**Incorrect:** the symbols in

$$
\frac{dy}{du}\frac{du}{dx}
$$

are literally fractions that are always cancellable.

Leibniz notation strongly reflects the dependency structure, but the chain rule is a theorem, not ordinary fraction cancellation.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
For a composition

$$
y=f(g(x)),
$$

the chain rule states

$$
\boxed{
\frac{dy}{dx}
=
f'(g(x))g'(x)
}.
$$

In dependency notation,

$$
\frac{dy}{dx}
=
\frac{dy}{du}
\frac{du}{dx}.
$$

For multiple nested layers, one derivative factor appears for each link in the dependency chain.

The chain rule can also combine with product and quotient rules.

The next lesson extends differentiation to inverse functions, implicitly defined curves and logarithmic differentiation, where dependencies may no longer be given explicitly as $y=f(x)$.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Opening diagnostic','diagnostic_question',
'Present three functions and ask the learner to identify the inner and outer functions before differentiating. Include one non-composite expression as a distractor.',
'draft',10
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Dependency-first strategy','teaching_strategy',
'Represent compositions as x to u to y before introducing formula manipulation. Require learners to state what depends on what.',
'draft',20
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Missing-inner-derivative','misconception',
'Challenge derivatives that correctly differentiate the outer function but omit the inner derivative. Ask which local rate is missing from the dependency chain.',
'draft',30
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Substitution strategy','teaching_strategy',
'For early chain-rule problems, introduce u-substitution explicitly, compute dy/du and du/dx separately, multiply, then substitute back.',
'draft',40
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Local-rate interpretation','teaching_strategy',
'Explain the chain rule through local linear change: a small change in x produces a change in u, which then produces a change in y. Rates multiply because the changes occur sequentially.',
'draft',50
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Multi-layer strategy','teaching_strategy',
'For three or more nested levels, draw a dependency chain and assign one derivative factor to each arrow before simplifying.',
'draft',60
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Combined-rule hierarchy','teaching_strategy',
'When product, quotient and chain structures coexist, identify the outermost algebraic operation first and work inward. Do not flatten the whole expression into an unstructured rule search.',
'draft',70
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Mastery criterion','teaching_strategy',
'Mastery requires recognition of compositions, correct single- and multi-layer chain differentiation, combination with product or quotient rules, and interpretation as propagated sensitivity.',
'draft',80
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Advanced extension','teaching_strategy',
'For advanced learners, connect the scalar chain rule with derivative composition as linear maps and preview the multivariable Jacobian chain rule without requiring matrix formalism yet.',
'draft',90
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=14),
'Retrieval sequence','teaching_strategy',
'Finish with unlabeled single-layer, multi-layer, product-plus-chain and quotient-plus-chain problems. Require the dependency architecture to be stated before differentiation.',
'draft',100
);

do $verify$
declare
  v_sections integer;
  v_ti integer;
begin
  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=14;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=14;

  if v_sections<>16 then
    raise exception 'MATH M03 L14 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M03 L14 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
