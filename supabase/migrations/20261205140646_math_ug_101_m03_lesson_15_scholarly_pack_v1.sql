-- ============================================================
-- MATH-UG-101
-- M03 · Differentiation: Definition, Rules & Theorems
-- Lesson 15 · Inverse, Implicit & Logarithmic Differentiation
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
    and l.lesson_number=15
    and l.slug='math-ug-101-l15'
    and l.title='Inverse, Implicit & Logarithmic Differentiation';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M03 L15 identity gate failed: found %',v_count;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=15;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=15;

  if v_sections<>0 or v_ti<>0 then
    raise exception 'MATH M03 L15 requires empty shell. sections=%, TI=%',v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=235,
    rigor_level=4,
    tutor_focus='Develop derivatives of inverse functions, implicit curves and logarithmically transformed expressions with explicit attention to local solvability, domain assumptions and the chain rule.',
    student_focus='Differentiate inverse functions, implicitly defined relationships and variable powers; compute tangent slopes on implicit curves; and apply logarithmic differentiation accurately.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'orientation','orientation','Differentiation beyond explicit functions',
$mathbody$
So far, functions have mostly been presented explicitly as

$$
y=f(x).
$$

But many important relationships are expressed differently.

We may know an inverse function, an equation involving both $x$ and $y$, or an expression where the variable appears in both the base and exponent.

Examples include

$$
y=f^{-1}(x),
$$

$$
x^2+y^2=25,
$$

and

$$
y=x^x.
$$

This lesson develops derivative methods for these structures.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already be able to:

- apply the chain rule;
- differentiate products and quotients;
- use logarithm laws;
- understand inverse functions;
- solve algebraic equations locally for variables.

Diagnostic prompts:

1. If $y^3$ depends on $x$, what is
   $$
   \frac{d}{dx}(y^3)?
   $$
2. State
   $$
   \ln(ab),\quad \ln(a/b),\quad \ln(a^r).
   $$
3. If
   $$
   y=f^{-1}(x),
   $$
   what identity relates $f(y)$ and $x$?
4. Why does differentiating $y^2$ require a chain-rule factor?
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'inverse-identity','theory','Inverse functions and the identity relation',
$mathbody$
If $f$ has an inverse, then

$$
f^{-1}(f(x))=x
$$

and

$$
f(f^{-1}(x))=x.
$$

Let

$$
y=f^{-1}(x).
$$

Then

$$
f(y)=x.
$$

This identity allows the derivative of an inverse to be derived using implicit differentiation and the chain rule.

![Inverse derivative](/academic/math-ug-101/m03/inverse-derivative.svg)
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'inverse-derivative-proof','proof','Derivative theorem for inverse functions',
$mathbody$
Let

$$
y=f^{-1}(x).
$$

Then

$$
f(y)=x.
$$

Differentiate both sides with respect to $x$:

$$
f'(y)\frac{dy}{dx}=1.
$$

Therefore

$$
\frac{dy}{dx}
=
\frac{1}{f'(y)}.
$$

Since

$$
y=f^{-1}(x),
$$

we obtain

$$
\boxed{
(f^{-1})'(x)
=
\frac{1}{f'(f^{-1}(x))}
}.
$$

This requires the relevant derivative in the denominator to be nonzero.
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'inverse-example','worked_example','Derivative of an inverse at a point',
$mathbody$
Suppose

$$
f(x)=x^3+x
$$

and we want the derivative of

$$
f^{-1}
$$

at the point corresponding to

$$
x=2.
$$

First,

$$
f(1)=2,
$$

so

$$
f^{-1}(2)=1.
$$

Now

$$
f'(x)=3x^2+1.
$$

Hence

$$
f'(1)=4.
$$

Therefore

$$
\boxed{
(f^{-1})'(2)=\frac14
}.
$$

The inverse slope is reciprocal to the original slope at the corresponding point.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'implicit-differentiation','theory','Implicit differentiation',
$mathbody$
An equation such as

$$
x^2+y^2=25
$$

defines a relationship between $x$ and $y$ without explicitly solving for $y$.

Treat $y$ as a function of $x$.

Differentiate both sides with respect to $x$:

$$
2x+2y\frac{dy}{dx}=0.
$$

The factor

$$
\frac{dy}{dx}
$$

appears because differentiating $y^2$ requires the chain rule.

Solving gives

$$
\boxed{
\frac{dy}{dx}
=
-\frac{x}{y}
}.
$$

![Implicit curve](/academic/math-ug-101/m03/implicit-curve.svg)
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'implicit-tangent','worked_example','Tangent slope on an implicit curve',
$mathbody$
Consider the circle

$$
x^2+y^2=25.
$$

At the point

$$
(3,4),
$$

the implicit derivative is

$$
\frac{dy}{dx}
=
-\frac{x}{y}.
$$

Therefore

$$
\left.\frac{dy}{dx}\right|_{(3,4)}
=
-\frac34.
$$

The tangent line through $(3,4)$ is therefore

$$
y-4
=
-\frac34(x-3).
$$

Implicit differentiation gives the tangent slope without first solving the circle globally as two separate functions.
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'implicit-products','worked_example','Implicit differentiation with mixed terms',
$mathbody$
Differentiate

$$
x^2+xy+y^2=7.
$$

Differentiate term by term:

$$
2x
+
\frac{d}{dx}(xy)
+
2y\frac{dy}{dx}
=
0.
$$

The product rule gives

$$
\frac{d}{dx}(xy)
=
y+x\frac{dy}{dx}.
$$

Therefore

$$
2x+y+x\frac{dy}{dx}
+
2y\frac{dy}{dx}
=
0.
$$

Collect derivative terms:

$$
(x+2y)\frac{dy}{dx}
=
-(2x+y).
$$

Hence

$$
\boxed{
\frac{dy}{dx}
=
-\frac{2x+y}{x+2y}
}.
$$
$mathbody$,80,'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'local-solvability','theory','Local solvability and derivative denominators',
$mathbody$
Implicit differentiation often produces a formula of the form

$$
\frac{dy}{dx}
=
-\frac{F_x}{F_y}.
$$

This expression is meaningful only where the denominator is nonzero.

For example, from

$$
x^2+y^2=25
$$

we obtained

$$
\frac{dy}{dx}
=
-\frac{x}{y}.
$$

At points where

$$
y=0,
$$

this formula is not finite.

Geometrically, the circle has vertical tangents there.

Thus denominator restrictions in implicit derivatives correspond to genuine geometric behaviour, not merely algebraic inconvenience.
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'log-differentiation-intro','theory','Why logarithmic differentiation works',
$mathbody$
Logarithms convert multiplicative structure into additive structure.

For positive quantities,

$$
\ln(ab)=\ln a+\ln b,
$$

$$
\ln\left(\frac ab\right)
=
\ln a-\ln b,
$$

and

$$
\ln(a^r)=r\ln a.
$$

Therefore products, quotients and variable powers can often be simplified before differentiation by taking logarithms.

![Logarithmic differentiation](/academic/math-ug-101/m03/log-differentiation.svg)

After taking logarithms, differentiate implicitly and solve for $y'$.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'x-power-x','worked_example','Differentiating x to the power x',
$mathbody$
Let

$$
y=x^x,
\qquad x>0.
$$

Take natural logarithms:

$$
\ln y=x\ln x.
$$

Differentiate implicitly:

$$
\frac{1}{y}\frac{dy}{dx}
=
\ln x+1.
$$

Multiply by $y$:

$$
\frac{dy}{dx}
=
y(\ln x+1).
$$

Since

$$
y=x^x,
$$

we obtain

$$
\boxed{
\frac{dy}{dx}
=
x^x(\ln x+1)
}.
$$

Neither the ordinary power rule nor the ordinary exponential rule alone is sufficient here because both the base and exponent vary.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'general-variable-power','derivation','General variable base and exponent',
$mathbody$
Suppose

$$
y=[f(x)]^{g(x)}
$$

with

$$
f(x)>0.
$$

Take logarithms:

$$
\ln y
=
g(x)\ln f(x).
$$

Differentiate:

$$
\frac{y'}{y}
=
g'(x)\ln f(x)
+
g(x)\frac{f'(x)}{f(x)}.
$$

Therefore

$$
\boxed{
y'
=
[f(x)]^{g(x)}
\left[
g'(x)\ln f(x)
+
g(x)\frac{f'(x)}{f(x)}
\right]
}.
$$

This formula combines product, chain and logarithmic differentiation.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'log-product-example','worked_example','Logarithmic differentiation of a product and quotient',
$mathbody$
Suppose

$$
y=
\frac{x^2(x+1)^3}{\sqrt{x-2}},
$$

on a domain where the logarithms are defined.

Take logarithms:

$$
\ln y
=
2\ln x
+
3\ln(x+1)
-
\frac12\ln(x-2).
$$

Differentiate:

$$
\frac{y'}{y}
=
\frac2x
+
\frac3{x+1}
-
\frac{1}{2(x-2)}.
$$

Therefore

$$
\boxed{
y'
=
\frac{x^2(x+1)^3}{\sqrt{x-2}}
\left[
\frac2x
+
\frac3{x+1}
-
\frac{1}{2(x-2)}
\right]
}.
$$

The logarithm transforms a complicated multiplicative derivative into a sum of simpler terms.
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'mixed-implicit-example','worked_example','Implicit differentiation with a composite term',
$mathbody$
Differentiate

$$
x^2+\sin y=3y.
$$

Differentiate both sides with respect to $x$:

$$
2x
+
\cos y\frac{dy}{dx}
=
3\frac{dy}{dx}.
$$

Move the derivative terms together:

$$
2x
=
\left(3-\cos y\right)
\frac{dy}{dx}.
$$

Hence

$$
\boxed{
\frac{dy}{dx}
=
\frac{2x}{3-\cos y}
}.
$$

This example combines implicit differentiation with the chain rule.

Every occurrence of $y$ must be treated as depending on $x$.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:** when differentiating $y^2$ with respect to $x$,

$$
\frac{d}{dx}(y^2)=2y.
$$

Because $y$ depends on $x$,

$$
\frac{d}{dx}(y^2)
=
2y\frac{dy}{dx}.
$$

**Incorrect:** the inverse-function derivative is

$$
\frac1{f'(x)}.
$$

The derivative must be evaluated at the corresponding inverse point:

$$
(f^{-1})'(x)
=
\frac1{f'(f^{-1}(x))}.
$$

**Incorrect:** logarithmic differentiation is only for logarithm functions.

It is especially useful for products, quotients and variable powers.

**Incorrect:** $x^x$ can be differentiated directly by the ordinary power rule.

Both base and exponent vary, so logarithmic differentiation is required.

**Incorrect:** every implicit derivative exists everywhere on the curve.

The resulting denominator may vanish, corresponding to failure of local solvability or a vertical tangent.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
This lesson extends differentiation beyond explicitly defined functions.

For inverse functions,

$$
\boxed{
(f^{-1})'(x)
=
\frac1{f'(f^{-1}(x))}
}.
$$

For implicit equations, differentiate every term with respect to $x$ and attach chain-rule factors to expressions involving $y$.

For logarithmic differentiation:

1. take logarithms;
2. simplify multiplicative structure;
3. differentiate implicitly;
4. solve for $y'$.

These methods depend heavily on the chain rule.

The next lesson develops derivative formulas for trigonometric, exponential and logarithmic functions more systematically and connects them back to the fundamental limits established in M02.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Opening diagnostic','diagnostic_question',
'Present one inverse-function question, one implicit equation and one variable-power expression. Ask which differentiation strategy fits each before any calculation begins.',
'draft',10
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Inverse correspondence strategy','teaching_strategy',
'Before applying the inverse derivative theorem, identify the corresponding original point using f(a)=b. Then evaluate the original derivative at a.',
'draft',20
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Inverse derivative misconception','misconception',
'Correct the common error of writing the inverse derivative as 1/f''(x). Require substitution of the inverse point into the derivative of the original function.',
'draft',30
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Implicit chain-rule discipline','teaching_strategy',
'Every time a term involving y is differentiated with respect to x, explicitly mark the chain-rule factor dy/dx until the learner can do this reliably.',
'draft',40
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Implicit tangent strategy','teaching_strategy',
'Separate the symbolic derivative from point evaluation: first obtain dy/dx in terms of x and y, then substitute the coordinates of the requested point.',
'draft',50
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Log differentiation strategy','teaching_strategy',
'Use logarithmic differentiation when products, quotients, many powers, or variable exponents make direct differentiation structurally awkward. Apply log laws before differentiating.',
'draft',60
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Domain discipline','teaching_strategy',
'Require explicit domain checks when logarithms or inverse functions are used. Explain that formula validity and original function domain must both be respected.',
'draft',70
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Mastery criterion','teaching_strategy',
'Mastery requires inverse derivative calculations at corresponding points, accurate implicit differentiation, tangent-slope extraction, logarithmic differentiation and recognition of denominator or domain restrictions.',
'draft',80
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Advanced extension','teaching_strategy',
'For advanced learners, preview the implicit function theorem conceptually: a nonzero partial derivative in the y-direction permits the relation to behave locally like y as a function of x.',
'draft',90
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=15),
'Retrieval sequence','teaching_strategy',
'Finish with an unlabeled set containing an inverse derivative, a circle tangent, a mixed implicit equation, x to the x, and a product suitable for logarithmic differentiation.',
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
    and l.lesson_number=15;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=15;

  if v_sections<>16 then
    raise exception 'MATH M03 L15 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M03 L15 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
