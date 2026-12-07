-- ============================================================
-- MATH-UG-101 · Assessment 08
-- Tutor Mastery Oral Viva
--
-- Target: 8 questions · 40 marks · 45 minutes
-- Draft only
-- ============================================================

begin;

do $preflight$
declare
  v_assessment_id uuid;
  v_existing_mappings integer;
  v_existing_questions integer;
begin

  select ca.id
  into v_assessment_id
  from public.academic_course_assessments ca
  join public.academic_courses c
    on c.id=ca.course_id
  where c.code='MATH-UG-101'
    and c.lifecycle_status='draft'
    and ca.title='Tutor Mastery Oral Viva'
    and ca.assessment_type='oral_viva'
    and ca.marks=40
    and ca.estimated_minutes=45
    and ca.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'Tutor Mastery Oral Viva container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'Viva must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-viva-q%';

  if v_existing_questions<>0 then
    raise exception 'Viva namespace is not empty. Existing questions=%',
      v_existing_questions;
  end if;

end;
$preflight$;


insert into public.academic_questions
(
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,review_notes,
  academic_level,assessment_mode,response_mode,rigor_level,
  version_number,research_notes,authoring_standard
)
values

(
'math-ug-101-assessment-viva-q01',
'Explain limit versus function value',
$q01$
Explain, as if teaching a student, why a limit at a point may exist even when the function is undefined at that point.

Give one explicit mathematical example.
$q01$,
'extended_response',4,'evaluate',5,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical oral-viva item.',
'Draft viva item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-viva-q02',
'Teach epsilon-delta intuitively and formally',
$q02$
Give both:

1. an intuitive explanation of the $\varepsilon$-$\delta$ definition of a limit;
2. the formal mathematical definition.

Your explanation should be suitable for an undergraduate learner seeing the formal definition for the first time.
$q02$,
'extended_response',5,'evaluate',5,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical oral-viva item.',
'Draft viva item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-viva-q03',
'Differentiability versus continuity',
$q03$
Explain why differentiability at a point implies continuity there.

Then give a counterexample showing that continuity does not imply differentiability.
$q03$,
'extended_response',4,'evaluate',5,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical oral-viva item.',
'Draft viva item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-viva-q04',
'Defend theorem hypotheses',
$q04$
Choose either:

- the Mean Value Theorem, or
- the Extreme Value Theorem.

State the theorem accurately, explain why its major hypotheses matter, and give a counterexample demonstrating failure when one essential hypothesis is removed.
$q04$,
'extended_response',5,'evaluate',5,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical oral-viva item.',
'Draft viva item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-viva-q05',
'Explain integration as accumulation',
$q05$
Explain conceptually how definite integration represents accumulation.

Then explain how the Fundamental Theorem of Calculus connects accumulation with differentiation.
$q05$,
'extended_response',4,'evaluate',5,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical oral-viva item.',
'Draft viva item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-viva-q06',
'Choose a convergence test strategically',
$q06$
A student asks:

> Which convergence test should I try first?

Give a principled decision strategy rather than merely listing tests.

Your answer should address positive-term comparison, factorial/exponential structure, alternating signs, and at least one necessary condition for series convergence.
$q06$,
'extended_response',5,'evaluate',5,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical oral-viva item.',
'Draft viva item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-viva-q07',
'Taylor approximation and error',
$q07$
Explain why a Taylor polynomial approximates a sufficiently regular function locally.

How does the remainder term convert the statement from an informal approximation claim into a rigorous one?
$q07$,
'extended_response',5,'evaluate',7,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical oral-viva item.',
'Draft viva item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-viva-q08',
'Diagnose a learner misconception live',
$q08$
A student says:

> If $f''(a)=0$, then $a$ must be an inflection point, and if $f'(a)=0$, then $a$ must be a maximum or minimum.

Respond as a tutor.

Diagnose both misconceptions, provide explicit counterexamples, and state the correct reasoning procedure for classifying candidate points.
$q08$,
'extended_response',5,'evaluate',8,5,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical oral-viva item.',
'Draft viva item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
);


with hints(question_slug,hint_text,hint_level,sort_order) as
(
values
('math-ug-101-assessment-viva-q01',$h01a$Use a removable discontinuity.$h01a$,1,10),
('math-ug-101-assessment-viva-q01',$h01b$Separate nearby behaviour from the exact point.$h01b$,2,20),

('math-ug-101-assessment-viva-q02',$h02a$Epsilon controls output closeness.$h02a$,1,10),
('math-ug-101-assessment-viva-q02',$h02b$Delta controls input closeness.$h02b$,2,20),

('math-ug-101-assessment-viva-q03',$h03a$Rewrite $f(x)-f(a)$ using a difference quotient.$h03a$,1,10),
('math-ug-101-assessment-viva-q03',$h03b$Use $|x|$ at zero for the converse.$h03b$,2,20),

('math-ug-101-assessment-viva-q04',$h04a$State the theorem before discussing its hypotheses.$h04a$,1,10),
('math-ug-101-assessment-viva-q04',$h04b$Use $|x|$ for MVT or an open interval for EVT.$h04b$,2,20),

('math-ug-101-assessment-viva-q05',$h05a$Think of signed accumulated area.$h05a$,1,10),
('math-ug-101-assessment-viva-q05',$h05b$Explain why moving the endpoint reveals the current integrand height.$h05b$,2,20),

('math-ug-101-assessment-viva-q06',$h06a$Inspect the structural form of the terms first.$h06a$,1,10),
('math-ug-101-assessment-viva-q06',$h06b$Always remember that convergence requires $a_n\to0$.$h06b$,2,20),

('math-ug-101-assessment-viva-q07',$h07a$Taylor polynomials match derivatives at the expansion centre.$h07a$,1,10),
('math-ug-101-assessment-viva-q07',$h07b$The remainder term measures the error.$h07b$,2,20),

('math-ug-101-assessment-viva-q08',$h08a$Use $x^4$ for the inflection misconception.$h08a$,1,10),
('math-ug-101-assessment-viva-q08',$h08b$Use $x^3$ for the stationary-point misconception.$h08b$,2,20)
)
insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order
from hints h
join public.academic_questions q on q.slug=h.question_slug;


with solutions
(question_slug,final_answer,solution_text,marking_guidance,common_errors)
as
(
values

(
'math-ug-101-assessment-viva-q01',
$fa01$A limit concerns nearby behaviour and need not depend on the value at the point.$fa01$,
$sol01$
For example, define

$$
f(x)=\frac{x^2-1}{x-1},
\qquad x\ne1.
$$

For $x\ne1$,

$$
f(x)=x+1.
$$

Therefore

$$
\lim_{x\to1}f(x)=2,
$$

even though the original quotient is undefined at $x=1$.

The limit describes what the function values approach as the input approaches the point; it does not require the function to be defined at that point.
$sol01$,
$mark01$5 marks: conceptual distinction 2; valid example 2; teaching clarity 1.$mark01$,
$err01$Claiming that a limit automatically equals the function value.$err01$
),

(
'math-ug-101-assessment-viva-q02',
$fa02$For every output tolerance $\varepsilon>0$, there is an input tolerance $\delta>0$ that forces $f(x)$ within $\varepsilon$ of $L$ whenever $x$ is sufficiently close to $a$.$fa02$,
$sol02$
Formally,

$$
\forall\varepsilon>0\;
\exists\delta>0
\text{ such that }
0<|x-a|<\delta
\Rightarrow
|f(x)-L|<\varepsilon.
$$

Intuitively, $\varepsilon$ is the accuracy demanded around the target output $L$, while $\delta$ is the radius around the input $a$ that we choose to guarantee that accuracy.

The logical order matters: the requested output tolerance comes first, and the input tolerance is chosen in response to it.
$sol02$,
$mark02$5 marks: formal definition 2; intuitive interpretation 2; logical-order clarity 1.$mark02$,
$err02$Reversing the dependence of $\varepsilon$ and $\delta$.$err02$
),

(
'math-ug-101-assessment-viva-q03',
$fa03$Differentiability implies continuity, but continuity does not imply differentiability.$fa03$,
$sol03$
If $f'(a)$ exists, then

$$
f(x)-f(a)
=
\frac{f(x)-f(a)}{x-a}(x-a).
$$

As $x\to a$, the first factor tends to $f'(a)$ and the second tends to $0$.

Therefore

$$
f(x)-f(a)\to0,
$$

so

$$
f(x)\to f(a).
$$

Hence $f$ is continuous at $a$.

The converse is false. The function

$$
f(x)=|x|
$$

is continuous at $0$, but its left and right derivatives at $0$ are different, so it is not differentiable there.
$sol03$,
$mark03$5 marks: proof idea 3; counterexample 1; explanation 1.$mark03$,
$err03$Treating continuity and differentiability as equivalent properties.$err03$
),

(
'math-ug-101-assessment-viva-q04',
$fa04$Full credit requires an accurate theorem statement and a valid counterexample showing the role of an essential hypothesis.$fa04$,
$sol04$
One valid choice is the Mean Value Theorem.

If $f$ is continuous on $[a,b]$ and differentiable on $(a,b)$, then there exists

$$
c\in(a,b)
$$

such that

$$
f'(c)
=
\frac{f(b)-f(a)}{b-a}.
$$

Differentiability on the open interval is essential.

Consider

$$
f(x)=|x|
$$

on $[-1,1]$.

The secant slope is

$$
\frac{f(1)-f(-1)}{2}
=
0.
$$

But the derivative is $-1$ for $x<0$, $1$ for $x>0$, and does not exist at $0$.

So there is no $c$ for which $f'(c)=0$.

This does not contradict the MVT because the function fails the differentiability hypothesis.

An equally valid answer may analyse the Extreme Value Theorem and use a continuous function on an open interval, such as $f(x)=x$ on $(0,1)$.
$sol04$,
$mark04$5 marks: theorem statement 2; explanation of hypothesis 1; valid counterexample 2.$mark04$,
$err04$Giving a counterexample that actually satisfies every theorem hypothesis.$err04$
),

(
'math-ug-101-assessment-viva-q05',
$fa05$The definite integral measures accumulation, while FTC identifies the derivative of accumulated area with the integrand.$fa05$,
$sol05$
If

$$
F(x)
=
\int_a^x f(t)\,dt,
$$

then $F(x)$ represents accumulated signed area from $a$ to $x$.

Under suitable continuity assumptions, the Fundamental Theorem of Calculus states

$$
F'(x)=f(x).
$$

Conceptually, when the endpoint moves by a small amount, the new accumulated area is approximately the width of that movement times the current height $f(x)$.

Therefore the instantaneous rate of change of accumulated area is the integrand itself.
$sol05$,
$mark05$5 marks: accumulation interpretation 2; FTC statement 2; conceptual explanation 1.$mark05$,
$err05$Describing integration only as an antiderivative algorithm.$err05$
),

(
'math-ug-101-assessment-viva-q06',
$fa06$Select tests based on structure rather than memorised order, while always checking necessary conditions and test hypotheses.$fa06$,
$sol06$
A useful strategy begins by checking

$$
a_n\to0.
$$

If this fails, the series diverges immediately.

Then inspect structure:

- terms resembling a $p$-series or other known positive benchmark suggest comparison or limit comparison;
- factorials and exponentials often suggest the ratio test;
- powers raised to $n$ may suggest the root test;
- alternating signs suggest the alternating-series test, followed by an absolute-convergence check;
- positive decreasing terms arising naturally from a continuous function may suggest the integral test.

The correct test is therefore driven by the mathematical structure of the terms and by whether the hypotheses of the chosen test can be verified.
$sol06$,
$mark06$5 marks: structural strategy 3; appropriate examples 1; necessary-condition awareness 1.$mark06$,
$err06$Treating convergence tests as interchangeable recipes.$err06$
),

(
'math-ug-101-assessment-viva-q07',
$fa07$Taylor polynomials match local derivative information, while the remainder term rigorously quantifies the approximation error.$fa07$,
$sol07$
The degree-$n$ Taylor polynomial about $a$ is

$$
P_n(x)
=
\sum_{k=0}^{n}
\frac{f^{(k)}(a)}{k!}(x-a)^k.
$$

It is constructed so that its derivatives through order $n$ agree with those of $f$ at $a$.

Taylor's theorem gives

$$
f(x)=P_n(x)+R_n(x).
$$

Thus the approximation error is exactly

$$
R_n(x).
$$

A bound on the relevant higher derivative provides a bound on $|R_n(x)|$, converting a qualitative statement such as “the polynomial looks close” into a precise quantitative guarantee.
$sol07$,
$mark07$5 marks: derivative matching 2; remainder theorem 2; rigorous-error interpretation 1.$mark07$,
$err07$Assuming a Taylor polynomial is globally identical to the function.$err07$
),

(
'math-ug-101-assessment-viva-q08',
$fa08$Both claims are false. Zeros of derivatives generate candidates; classification requires sign or concavity analysis.$fa08$,
$sol08$
The first claim is false.

Let

$$
f(x)=x^4.
$$

Then

$$
f''(0)=0.
$$

However,

$$
f''(x)=12x^2\ge0
$$

on both sides of $0$, so concavity does not change. Therefore $0$ is not an inflection point.

The second claim is also false.

Let

$$
f(x)=x^3.
$$

Then

$$
f'(0)=0,
$$

but the function is increasing through $0$, so there is neither a local maximum nor a local minimum there.

The correct procedure is:

- solve $f'(x)=0$ or locate undefined derivative points to identify candidates for extrema, then check sign changes in $f'$ or use a valid derivative test;
- solve $f''(x)=0$ or locate points where $f''$ is undefined to identify candidates for inflection, then verify an actual change of concavity.
$sol08$,
$mark08$5 marks: first misconception 1; first counterexample 1; second misconception 1; second counterexample 1; correct classification procedure 1.$mark08$,
$err08$Treating derivative zeros as classifications rather than candidate locations.$err08$
)
)
insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,s.final_answer,s.solution_text,s.marking_guidance,s.common_errors
from solutions s
join public.academic_questions q on q.slug=s.question_slug;


with mapping(question_slug,section_label,required,marks_override,sort_order) as
(
values
('math-ug-101-assessment-viva-q01','A · Conceptual foundations',true,5::numeric,10),
('math-ug-101-assessment-viva-q02','A · Conceptual foundations',true,5::numeric,20),
('math-ug-101-assessment-viva-q03','B · Differentiation',true,5::numeric,30),
('math-ug-101-assessment-viva-q04','C · Theorem reasoning',true,5::numeric,40),
('math-ug-101-assessment-viva-q05','D · Integration',true,5::numeric,50),
('math-ug-101-assessment-viva-q06','E · Series',true,5::numeric,60),
('math-ug-101-assessment-viva-q07','F · Approximation',true,5::numeric,70),
('math-ug-101-assessment-viva-q08','G · Tutor mastery',true,5::numeric,80)
)
insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select ca.id,q.id,m.section_label,m.required,m.marks_override,m.sort_order
from mapping m
join public.academic_questions q on q.slug=m.question_slug
cross join lateral
(
  select a.id
  from public.academic_course_assessments a
  join public.academic_courses c on c.id=a.course_id
  where c.code='MATH-UG-101'
    and a.title='Tutor Mastery Oral Viva'
    and a.assessment_type='oral_viva'
    and a.lifecycle_status='draft'
  limit 1
) ca;


do $verify$
declare
  v_assessment_id uuid;
  v_questions integer;
  v_mappings integer;
  v_hints integer;
  v_solutions integer;
  v_marks numeric;
  v_minutes integer;
begin

  select ca.id
  into v_assessment_id
  from public.academic_course_assessments ca
  join public.academic_courses c on c.id=ca.course_id
  where c.code='MATH-UG-101'
    and ca.title='Tutor Mastery Oral Viva'
    and ca.assessment_type='oral_viva';

  select count(*) into v_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-viva-q%';

  select count(*),coalesce(sum(marks_override),0)
  into v_mappings,v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'math-ug-101-assessment-viva-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'math-ug-101-assessment-viva-q%';

  select coalesce(sum(estimated_minutes),0) into v_minutes
  from public.academic_questions
  where slug like 'math-ug-101-assessment-viva-q%';

  if v_questions<>8 then
    raise exception 'Viva: expected 8 questions, found %',v_questions;
  end if;
  if v_mappings<>8 then
    raise exception 'Viva: expected 8 mappings, found %',v_mappings;
  end if;
  if v_hints<>16 then
    raise exception 'Viva: expected 16 hints, found %',v_hints;
  end if;
  if v_solutions<>8 then
    raise exception 'Viva: expected 8 solutions, found %',v_solutions;
  end if;
  if v_marks<>40 then
    raise exception 'Viva: expected 40 mapped marks, found %',v_marks;
  end if;
  if v_minutes<>45 then
    raise exception 'Viva: expected 45 minutes, found %',v_minutes;
  end if;

end;
$verify$;

commit;
