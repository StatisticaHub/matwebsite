-- ============================================================
-- MATH-UG-101
-- M03 · Differentiation: Definition, Rules & Theorems
-- L13 · Derivative Rules from Structure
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
    and l.lesson_number=13
    and l.slug='math-ug-101-l13'
    and l.title='Derivative Rules from Structure';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M03 L13 identity gate failed: found %',v_count;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=13;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=13;

  if v_sections<>0 or v_ti<>0 then
    raise exception 'MATH M03 L13 requires empty shell. sections=%, TI=%',v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=230,
    rigor_level=4,
    tutor_focus='Derive principal differentiation rules from the limit definition and limit algebra before routine application. Emphasise structural recognition and correct composition of rules.',
    student_focus='Derive and apply constant, power, sum, difference, product and quotient rules and explain why the rules follow from differentiability and limit laws.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'orientation','orientation','Derivative rules are compressed limit arguments',
$mathbody$
The definition

$$
f'(x)=\lim_{h\to0}\frac{f(x+h)-f(x)}{h}
$$

can be used directly, but repeating the entire limit argument for every function is inefficient.

Derivative rules encode recurring consequences of that definition.

![Derivative rules map](/academic/math-ug-101/m03/derivative-rules-map.svg)

The objective is not merely to memorise formulas, but to understand their structural origin.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
Before proceeding, verify that the learner can construct a derivative from first principles, manipulate limits, expand binomials and simplify rational expressions.

Useful prompts include:

1. Differentiate $x^2$ from first principles.
2. Expand $(x+h)^3$.
3. Explain why differentiability implies continuity.
4. Identify the difference quotient inside a derivative definition.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'constant-rule','proof','The constant rule',
$mathbody$
For

$$
f(x)=c,
$$

we obtain

$$
f'(x)
=
\lim_{h\to0}\frac{c-c}{h}
=
0.
$$

Therefore

$$
\boxed{\frac{d}{dx}c=0}.
$$

Geometrically, a constant function has horizontal tangent lines.
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'constant-multiple','proof','The constant-multiple rule',
$mathbody$
Suppose $f$ is differentiable and $c$ is constant.

Then

$$
\frac{d}{dx}[cf(x)]
=
\lim_{h\to0}
\frac{cf(x+h)-cf(x)}{h}.
$$

Factor out $c$:

$$
=
c\lim_{h\to0}
\frac{f(x+h)-f(x)}{h}
=
cf'(x).
$$

Hence

$$
\boxed{(cf)'=cf'}.
$$
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'sum-difference','proof','Sum and difference rules',
$mathbody$
Let

$$
F(x)=f(x)+g(x).
$$

Then the difference quotient separates into

$$
\frac{f(x+h)-f(x)}{h}
+
\frac{g(x+h)-g(x)}{h}.
$$

Using the limit law for sums gives

$$
\boxed{(f+g)'=f'+g'}.
$$

Likewise,

$$
\boxed{(f-g)'=f'-g'}.
$$

Differentiation is therefore linear with respect to addition and scalar multiplication.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'power-rule','derivation','Deriving the power rule',
$mathbody$
For a positive integer $n$,

$$
f(x)=x^n.
$$

By the binomial theorem,

$$
(x+h)^n
=
x^n+nx^{n-1}h+\binom n2x^{n-2}h^2+\cdots+h^n.
$$

After subtracting $x^n$ and dividing by $h$,

$$
\frac{(x+h)^n-x^n}{h}
=
nx^{n-1}
+
\binom n2x^{n-2}h
+\cdots+h^{n-1}.
$$

Taking $h\to0$ gives

$$
\boxed{\frac{d}{dx}x^n=nx^{n-1}}.
$$
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'polynomial-example','worked_example','Polynomial differentiation',
$mathbody$
Differentiate

$$
f(x)=4x^5-3x^3+7x-9.
$$

Termwise differentiation gives

$$
f'(x)
=
20x^4-9x^2+7.
$$

The calculation combines the sum rule, constant-multiple rule, power rule and constant rule.

Polynomial differentiation is therefore an example of several structural results operating simultaneously.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'product-rule','proof','Deriving the product rule',
$mathbody$
Let

$$
F(x)=f(x)g(x).
$$

In the difference quotient, add and subtract

$$
f(x+h)g(x).
$$

This separates the change into two first-order pieces:

$$
f(x+h)\frac{g(x+h)-g(x)}{h}
+
g(x)\frac{f(x+h)-f(x)}{h}.
$$

Since differentiability implies continuity,

$$
f(x+h)\to f(x).
$$

Therefore

$$
\boxed{(fg)'=f'g+fg'}.
$$

![Product rule increments](/academic/math-ug-101/m03/product-rule-increments.svg)
$mathbody$,80,'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'product-rule-example','worked_example','Applying the product rule',
$mathbody$
Differentiate

$$
f(x)=x^2(x^3+4).
$$

Let

$$
u(x)=x^2,
\qquad
v(x)=x^3+4.
$$

Then

$$
u'(x)=2x,
\qquad
v'(x)=3x^2.
$$

Using

$$
(uv)'=u'v+uv',
$$

we obtain

$$
f'(x)
=
2x(x^3+4)+x^2(3x^2).
$$

Hence

$$
\boxed{
f'(x)=5x^4+8x
}.
$$

The example could also be expanded first, but preserving the product form makes the rule structure explicit.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'quotient-rule','proof','Deriving the quotient rule',
$mathbody$
Let

$$
F(x)=\frac{f(x)}{g(x)},
$$

with

$$
g(x)\ne0.
$$

Then

$$
F'(x)
=
\lim_{h\to0}
\frac{
\frac{f(x+h)}{g(x+h)}
-
\frac{f(x)}{g(x)}
}{h}.
$$

Using a common denominator gives

$$
\frac{
f(x+h)g(x)-f(x)g(x+h)
}{
h\,g(x+h)g(x)
}.
$$

Rearranging the numerator into terms involving

$$
f(x+h)-f(x)
$$

and

$$
g(x+h)-g(x)
$$

allows the derivative limits to appear.

Since differentiability implies continuity,

$$
g(x+h)\to g(x).
$$

Therefore

$$
\boxed{
\left(\frac fg\right)'
=
\frac{f'g-fg'}{g^2}
}.
$$

![Quotient rule structure](/academic/math-ug-101/m03/quotient-rule-structure.svg)
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'quotient-rule-example','worked_example','Applying the quotient rule',
$mathbody$
Differentiate

$$
f(x)=\frac{x^2+1}{x-3}.
$$

Let

$$
u=x^2+1,
\qquad
v=x-3.
$$

Then

$$
u'=2x,
\qquad
v'=1.
$$

The quotient rule gives

$$
f'(x)
=
\frac{u'v-uv'}{v^2}.
$$

Hence

$$
f'(x)
=
\frac{
2x(x-3)-(x^2+1)
}{
(x-3)^2
}.
$$

Simplifying,

$$
\boxed{
f'(x)
=
\frac{x^2-6x-1}{(x-3)^2}
}.
$$
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'structural-choice','application','Choose the structure before the rule',
$mathbody$
A derivative problem should first be classified structurally.

For example,

$$
4x^5-3x+2
$$

is primarily a sum.

$$
x^2(x^3+1)
$$

is a product.

$$
\frac{x^2+1}{x+4}
$$

is a quotient.

However,

$$
(x^2+1)^5
$$

contains a function inside another function.

The ordinary power rule alone is not sufficient because the base depends on $x$.

That structure motivates the chain rule developed in the next lesson.

Correct differentiation begins with recognising how the expression is built.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'simplification-strategy','application','Simplify before differentiating?',
$mathbody$
Algebraic simplification can sometimes make differentiation easier.

For example,

$$
f(x)=\frac{x^3}{x}
$$

simplifies, for $x\ne0$, to

$$
f(x)=x^2.
$$

Therefore on the original domain,

$$
f'(x)=2x.
$$

Likewise,

$$
x^2(x^3+4)
$$

may be expanded before differentiation.

But expansion is not always desirable.

When expressions involve complicated factors, preserving product or quotient structure is usually clearer.

The goal is to choose the representation that makes the derivative most transparent while respecting the original domain.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'mixed-example','worked_example','Mixed rule selection',
$mathbody$
Differentiate

$$
f(x)
=
\frac{x^3(x^2+1)}{x-2}.
$$

First identify the outer quotient:

$$
f(x)=\frac{u(x)}{v(x)}
$$

with

$$
u(x)=x^3(x^2+1)
$$

and

$$
v(x)=x-2.
$$

Differentiate the numerator using the product rule:

$$
u'(x)
=
3x^2(x^2+1)
+
x^3(2x).
$$

Thus

$$
u'(x)=5x^4+3x^2.
$$

Now apply the quotient rule:

$$
f'(x)
=
\frac{
(5x^4+3x^2)(x-2)-x^3(x^2+1)
}{
(x-2)^2
}.
$$

This illustrates hierarchical rule selection: identify the outer structure, then differentiate its components.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:**

$$
(fg)'=f'g'.
$$

The correct formula is

$$
(fg)'=f'g+fg'.
$$

**Incorrect:**

$$
\left(\frac fg\right)'
=
\frac{f'}{g'}.
$$

The correct quotient rule contains cross terms:

$$
\left(\frac fg\right)'
=
\frac{f'g-fg'}{g^2}.
$$

**Incorrect:**

$$
\frac{d}{dx}x^n=x^{n-1}.
$$

The coefficient $n$ is essential.

**Incorrect:** every multiplication sign requires the product rule.

A constant multiple such as

$$
5x^3
$$

uses the constant-multiple rule.

**Incorrect:** derivative rules are unrelated formulas.

They are consequences of the derivative definition and limit laws.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
The principal differentiation rules established in this lesson are

$$
(c)'=0,
$$

$$
(cf)'=cf',
$$

$$
(f\pm g)'=f'\pm g',
$$

$$
(x^n)'=nx^{n-1},
$$

$$
(fg)'=f'g+fg',
$$

and

$$
\left(\frac fg\right)'
=
\frac{f'g-fg'}{g^2}.
$$

These formulas allow efficient differentiation while preserving their connection to the limit definition.

The next major structure is composition.

Functions such as

$$
(x^2+1)^5
$$

and

$$
\sin(x^3)
$$

require the chain rule, which explains how rates propagate through nested functions.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Opening diagnostic','diagnostic_question',
'Present several expressions and ask the learner to classify each as a sum, constant multiple, product, quotient or composition before performing any differentiation.',
'draft',10
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Rules as theorems','teaching_strategy',
'Derive the sum, product and quotient rules from difference quotients before assigning routine exercises. Reinforce that the formulas are compressed limit arguments.',
'draft',20
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Power-rule discipline','teaching_strategy',
'When applying the power rule, require identification of the original coefficient, original exponent, new coefficient and reduced exponent separately.',
'draft',30
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Product-rule misconception','misconception',
'Challenge the false rule that the derivative of a product is the product of the derivatives. Use x times x: the false rule gives 1 while the correct derivative of x squared is 2x.',
'draft',40
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Product-rule structure','teaching_strategy',
'Use the product-increment visual to show two first-order contributions to change. Discuss why the second-order increment disappears in the limiting process.',
'draft',50
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Quotient-rule strategy','teaching_strategy',
'Have students label numerator and denominator functions before differentiating. Require the order f-prime g minus f g-prime and the square of the original denominator.',
'draft',60
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Simplification judgement','teaching_strategy',
'Mix examples where simplification is advantageous with examples where preserving product or quotient structure is clearer. Require justification for the chosen representation.',
'draft',70
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Mastery criterion','teaching_strategy',
'Mastery requires structural classification, accurate use of all principal rules, explanation of product and quotient rule structure, and correct domain handling.',
'draft',80
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Advanced extension','teaching_strategy',
'For advanced learners, frame differentiation as a linear operator satisfying D(af+bg)=aDf+bDg and contrast this with the non-linear behaviour of multiplication.',
'draft',90
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=13),
'Retrieval sequence','teaching_strategy',
'Finish with an unlabeled mixed set involving power, sum, product and quotient structures, including one problem where simplification before differentiation is preferable.',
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
    and l.lesson_number=13;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=13;

  if v_sections<>16 then
    raise exception 'MATH M03 L13 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M03 L13 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
