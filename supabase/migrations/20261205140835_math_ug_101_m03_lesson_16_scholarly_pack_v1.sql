-- ============================================================
-- MATH-UG-101
-- M03 · Differentiation: Definition, Rules & Theorems
-- Lesson 16 · Derivatives of Trigonometric, Exponential & Logarithmic Functions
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
    and l.lesson_number=16
    and l.slug='math-ug-101-l16'
    and l.title='Derivatives of Trigonometric, Exponential & Logarithmic Functions';

  if v_count<>1 then
    raise exception 'MATH-UG-101 M03 L16 identity gate failed: found %',v_count;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=16;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=16;

  if v_sections<>0 or v_ti<>0 then
    raise exception 'MATH M03 L16 requires empty shell. sections=%, TI=%',v_sections,v_ti;
  end if;
end;
$identity$;

update public.academic_lessons l
set estimated_minutes=230,
    rigor_level=4,
    tutor_focus='Derive and interpret derivatives of trigonometric, exponential and logarithmic functions using prior limit results, inverse-function reasoning and the chain rule rather than treating formulas as isolated facts.',
    student_focus='Differentiate major transcendental functions, justify core derivative formulas from limits or inverse relationships, and combine them accurately with the chain, product and quotient rules.',
    ai_teaching_note='Draft MAT calculus and analysis teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from public.academic_course_modules m,
     public.academic_courses c
where m.id=l.module_id
  and c.id=m.course_id
  and c.code='MATH-UG-101'
  and m.module_key='M03'
  and l.lesson_number=16;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'orientation','orientation','Transcendental derivatives come from structure',
$mathbody$
Polynomial derivative rules arise from algebraic powers.

Trigonometric, exponential and logarithmic functions require additional reasoning.

Their derivatives depend on:

- fundamental limits;
- angle measurement in radians;
- inverse-function relationships;
- the chain rule;
- structural properties of exponential growth.

The objective is to understand where the formulas come from before using them routinely.
$mathbody$,10,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'prerequisite','prerequisite_check','Prerequisite diagnostic',
$mathbody$
The learner should already know:

$$
\lim_{h\to0}\frac{\sin h}{h}=1,
$$

$$
\lim_{h\to0}\frac{1-\cos h}{h}=0,
$$

the product and quotient rules, the chain rule and the inverse-function derivative theorem.

Diagnostic prompts:

1. Why must the standard sine limit use radians?
2. State the angle addition identity for $\sin(x+h)$.
3. Differentiate a simple composite function.
4. Explain why $\ln x$ and $e^x$ are inverse functions.
$mathbody$,20,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'sine-derivative','proof','Deriving the derivative of sine',
$mathbody$
Start from the definition:

$$
\frac{d}{dx}\sin x
=
\lim_{h\to0}
\frac{\sin(x+h)-\sin x}{h}.
$$

Using

$$
\sin(x+h)
=
\sin x\cos h+\cos x\sin h,
$$

the difference quotient becomes

$$
\sin x
\frac{\cos h-1}{h}
+
\cos x
\frac{\sin h}{h}.
$$

Using the fundamental limits,

$$
\frac{\cos h-1}{h}\to0
$$

and

$$
\frac{\sin h}{h}\to1.
$$

Therefore

$$
\boxed{
\frac{d}{dx}\sin x=\cos x
}.
$$
$mathbody$,30,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'cosine-derivative','proof','Deriving the derivative of cosine',
$mathbody$
Using the difference quotient and the identity

$$
\cos(x+h)
=
\cos x\cos h-\sin x\sin h,
$$

we obtain

$$
\frac{\cos(x+h)-\cos x}{h}
=
\cos x\frac{\cos h-1}{h}
-
\sin x\frac{\sin h}{h}.
$$

Taking the limit gives

$$
0-\sin x.
$$

Hence

$$
\boxed{
\frac{d}{dx}\cos x=-\sin x
}.
$$

![Trigonometric derivative cycle](/academic/math-ug-101/m03/trig-derivative-cycle.svg)
$mathbody$,40,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'tangent-derivative','derivation','Derivative of tangent',
$mathbody$
Since

$$
\tan x=\frac{\sin x}{\cos x},
$$

use the quotient rule:

$$
\frac{d}{dx}\tan x
=
\frac{
(\cos x)(\cos x)-(\sin x)(-\sin x)
}{
\cos^2x
}.
$$

Thus

$$
=
\frac{\cos^2x+\sin^2x}{\cos^2x}.
$$

Since

$$
\sin^2x+\cos^2x=1,
$$

we obtain

$$
\boxed{
\frac{d}{dx}\tan x=\sec^2x
}.
$$

This formula is valid wherever $\tan x$ itself is defined.
$mathbody$,50,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'trig-chain','worked_example','Trigonometric derivatives with the chain rule',
$mathbody$
Differentiate

$$
y=\sin(3x^2+1).
$$

The outer derivative is cosine:

$$
\frac{d}{du}\sin u=\cos u.
$$

The inner function is

$$
u=3x^2+1,
$$

with

$$
\frac{du}{dx}=6x.
$$

Therefore

$$
\boxed{
\frac{dy}{dx}
=
6x\cos(3x^2+1)
}.
$$

The transcendental derivative formula and the chain rule operate together.
$mathbody$,60,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'exponential-e','theory','The natural exponential function',
$mathbody$
The number $e$ is distinguished by the property that the exponential function

$$
f(x)=e^x
$$

has derivative equal to itself:

$$
\boxed{
\frac{d}{dx}e^x=e^x
}.
$$

One way to motivate this is through the limit

$$
\lim_{h\to0}
\frac{e^h-1}{h}=1.
$$

Then

$$
\frac{e^{x+h}-e^x}{h}
=
e^x
\frac{e^h-1}{h},
$$

which tends to

$$
e^x.
$$

![Exponential derivative](/academic/math-ug-101/m03/exponential-derivative.svg)
$mathbody$,70,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'general-exponential','derivation','Derivative of a to the x',
$mathbody$
For

$$
f(x)=a^x,
\qquad a>0,
$$

write

$$
a^x=e^{x\ln a}.
$$

Using the chain rule,

$$
\frac{d}{dx}a^x
=
e^{x\ln a}\ln a.
$$

Since

$$
e^{x\ln a}=a^x,
$$

we obtain

$$
\boxed{
\frac{d}{dx}a^x
=
a^x\ln a
}.
$$

When

$$
a=e,
$$

the factor

$$
\ln e=1,
$$

which recovers the special derivative of $e^x$.
$mathbody$,80,'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'exponential-chain','worked_example','Exponential functions with the chain rule',
$mathbody$
Differentiate

$$
y=e^{x^3-2x}.
$$

The outer function is

$$
e^u,
$$

whose derivative is again

$$
e^u.
$$

The inner function is

$$
u=x^3-2x,
$$

with derivative

$$
u'=3x^2-2.
$$

Therefore

$$
\boxed{
\frac{dy}{dx}
=
(3x^2-2)e^{x^3-2x}
}.
$$

For a general differentiable function $g$,

$$
\frac{d}{dx}e^{g(x)}
=
g'(x)e^{g(x)}.
$$
$mathbody$,90,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'log-derivative','proof','Derivative of the natural logarithm',
$mathbody$
Since

$$
y=\ln x
$$

is equivalent to

$$
x=e^y,
$$

differentiate implicitly with respect to $x$:

$$
1
=
e^y\frac{dy}{dx}.
$$

Therefore

$$
\frac{dy}{dx}
=
\frac1{e^y}.
$$

But

$$
e^y=x,
$$

so

$$
\boxed{
\frac{d}{dx}\ln x
=
\frac1x
},
\qquad x>0.
$$

![Logarithm as inverse exponential](/academic/math-ug-101/m03/log-derivative-inverse.svg)

This formula follows directly from the inverse relationship between $\ln x$ and $e^x$.
$mathbody$,100,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'log-chain','worked_example','Logarithmic functions with the chain rule',
$mathbody$
Differentiate

$$
y=\ln(x^2+5x+7).
$$

Set

$$
u=x^2+5x+7.
$$

Then

$$
y=\ln u.
$$

Hence

$$
\frac{dy}{du}
=
\frac1u
$$

and

$$
\frac{du}{dx}
=
2x+5.
$$

Therefore

$$
\boxed{
\frac{dy}{dx}
=
\frac{2x+5}{x^2+5x+7}
}.
$$

In general,

$$
\frac{d}{dx}\ln(g(x))
=
\frac{g'(x)}{g(x)}
$$

where the logarithm is defined.
$mathbody$,110,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'other-trig-derivatives','derivation','Secant, cosecant and cotangent derivatives',
$mathbody$
Using identities together with product or quotient rules gives the remaining standard trigonometric derivatives.

Since

$$
\sec x=\frac1{\cos x},
$$

we obtain

$$
\boxed{
\frac{d}{dx}\sec x
=
\sec x\tan x
}.
$$

Similarly,

$$
\boxed{
\frac{d}{dx}\csc x
=
-\csc x\cot x
}
$$

and

$$
\boxed{
\frac{d}{dx}\cot x
=
-\csc^2x
}.
$$

These formulas are valid only on the domains where the corresponding trigonometric functions are defined.
$mathbody$,120,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'mixed-transcendental','worked_example','Combining product and transcendental derivatives',
$mathbody$
Differentiate

$$
y=x^2e^x\sin x.
$$

Treat the expression as a product of three factors.

One convenient approach is to differentiate

$$
x^2
$$

times

$$
e^x\sin x.
$$

Then

$$
y'
=
2x(e^x\sin x)
+
x^2\frac{d}{dx}(e^x\sin x).
$$

Using the product rule again,

$$
\frac{d}{dx}(e^x\sin x)
=
e^x\sin x
+
e^x\cos x.
$$

Therefore

$$
\boxed{
y'
=
2xe^x\sin x
+
x^2e^x(\sin x+\cos x)
}.
$$
$mathbody$,130,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'application-growth','application','Derivative as proportional growth',
$mathbody$
Suppose

$$
P(t)=P_0e^{kt}.
$$

Then

$$
P'(t)
=
kP_0e^{kt}.
$$

Thus

$$
\boxed{
P'(t)=kP(t)
}.
$$

The instantaneous rate of change is proportional to the current amount.

This differential relationship appears in models of:

- population growth;
- radioactive decay;
- continuously compounded interest;
- pharmacokinetic elimination;
- epidemic approximations.

The sign of $k$ determines growth or decay.
$mathbody$,140,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'misconceptions','misconception','Misconception clinic',
$mathbody$
**Incorrect:**

$$
\frac{d}{dx}\sin x=-\cos x.
$$

The correct derivative is

$$
\cos x.
$$

**Incorrect:** trigonometric derivative formulas work identically in degrees.

The standard formulas assume radian measure.

**Incorrect:**

$$
\frac{d}{dx}a^x=a^x.
$$

In general,

$$
\frac{d}{dx}a^x
=
a^x\ln a.
$$

Only when $a=e$ does the logarithmic factor equal $1$.

**Incorrect:**

$$
\frac{d}{dx}\ln(g(x))
=
\frac1{g(x)}.
$$

The chain rule contributes

$$
g'(x).
$$

**Incorrect:** transcendental derivative formulas should be memorised independently of prior calculus.

Their derivations depend on limits, inverse functions and derivative rules developed earlier.
$mathbody$,150,'draft'
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'synthesis','orientation','Synthesis & forward link',
$mathbody$
The principal transcendental derivatives are

$$
(\sin x)'=\cos x,
$$

$$
(\cos x)'=-\sin x,
$$

$$
(\tan x)'=\sec^2x,
$$

$$
(e^x)'=e^x,
$$

$$
(a^x)'=a^x\ln a,
$$

and

$$
(\ln x)'=\frac1x.
$$

Together with product, quotient and chain rules, these formulas provide a broad differentiation toolkit.

The final lesson of M03 shifts from derivative calculation to derivative theorems: Rolle's Theorem, the Mean Value Theorem, and the global consequences that follow from local derivative information.
$mathbody$,160,'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,title,intelligence_type,body,lifecycle_status,sort_order)
values
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Opening diagnostic','diagnostic_question',
'Ask students to recall the two fundamental trigonometric limits, explain why radians matter, and identify the inverse relationship between exponential and logarithmic functions.',
'draft',10
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Sine derivation strategy','teaching_strategy',
'Derive the sine derivative explicitly from the angle-addition identity and fundamental limits before giving the formula for routine use.',
'draft',20
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Radian misconception','misconception',
'Challenge the assumption that the standard sine derivative is independent of angle units. Explain that radians normalise the fundamental sine limit to one.',
'draft',30
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Trig cycle strategy','teaching_strategy',
'Use the derivative-cycle visual to reinforce repeated derivatives of sine and cosine and the alternating sign pattern.',
'draft',40
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Exponential structure','teaching_strategy',
'Emphasise that e is the unique natural base whose exponential derivative reproduces the same function without an additional constant factor.',
'draft',50
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Log inverse strategy','teaching_strategy',
'Derive the logarithm derivative using x=e^y so students connect the formula 1/x to inverse-function differentiation rather than memorisation.',
'draft',60
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Combined-rule hierarchy','teaching_strategy',
'Use problems mixing transcendental functions with chain, product and quotient rules. Require students to identify the outer algebraic structure before differentiating components.',
'draft',70
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Mastery criterion','teaching_strategy',
'Mastery requires derivation-level understanding of sine, cosine, exponential and logarithm derivatives, correct domain awareness, and accurate combination with prior derivative rules.',
'draft',80
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Advanced extension','teaching_strategy',
'For advanced learners, compare exponential functions as eigenfunctions of differentiation and discuss repeated derivatives and differential equations conceptually.',
'draft',90
),
(
(select l.id from public.academic_lessons l join public.academic_course_modules m on m.id=l.module_id join public.academic_courses c on c.id=m.course_id where c.code='MATH-UG-101' and l.lesson_number=16),
'Retrieval sequence','teaching_strategy',
'Finish with mixed sine, cosine, tangent, exponential and logarithmic differentiation problems containing nested and product structures without naming the required rules.',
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
    and l.lesson_number=16;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MATH-UG-101'
    and m.module_key='M03'
    and l.lesson_number=16;

  if v_sections<>16 then
    raise exception 'MATH M03 L16 expected 16 sections, found %',v_sections;
  end if;

  if v_ti<>10 then
    raise exception 'MATH M03 L16 expected 10 TI records, found %',v_ti;
  end if;
end;
$verify$;

commit;
