-- ============================================================
-- MATH-UG-101 · Assessment 05
-- Midterm Examination
--
-- Target: 8 questions · 100 marks · 120 minutes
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
    and ca.title='Midterm Examination'
    and ca.assessment_type='midterm'
    and ca.marks=100
    and ca.estimated_minutes=120
    and ca.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'Midterm container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'Midterm must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-midterm-q%';

  if v_existing_questions<>0 then
    raise exception 'Midterm namespace is not empty. Existing questions=%',
      v_existing_questions;
  end if;

end;
$preflight$;


-- ============================================================
-- QUESTIONS
-- ============================================================

insert into public.academic_questions
(
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,review_notes,
  academic_level,assessment_mode,response_mode,rigor_level,
  version_number,research_notes,authoring_standard
)
values

(
'math-ug-101-assessment-midterm-q01',
'Functions, inverses and composition',
$q01$
Let

$$
f(x)=\frac{2x-1}{x+3}.
$$

(a) State the domain of $f$.

(b) Determine the range of $f$.

(c) Find $f^{-1}$.

(d) Verify algebraically that

$$
f^{-1}(f(x))=x
$$

wherever the composition is defined.
$q01$,
'extended_response',3,'analyse',12,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical midterm item.',
'Draft midterm item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-midterm-q02',
'Limit laws and removable structure',
$q02$
Evaluate

$$
\lim_{x\to4}\frac{\sqrt{x}-2}{x-4}
$$

and

$$
\lim_{x\to0}\frac{\sin(5x)}{x}.
$$

Give a valid justification for each algebraic transformation or standard limit used.
$q02$,
'extended_response',3,'analyse',14,12,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical midterm item.',
'Draft midterm item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-midterm-q03',
'Continuity with parameters',
$q03$
Let

$$
f(x)=
\begin{cases}
ax+1, & x<2,\\
5, & x=2,\\
x^2+b, & x>2.
\end{cases}
$$

Find all pairs $(a,b)$ for which $f$ is continuous at $x=2$.

Your reasoning must use both one-sided limits and the actual value $f(2)$.
$q03$,
'extended_response',4,'analyse',14,12,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical midterm item.',
'Draft midterm item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-midterm-q04',
'Derivative rules and implicit differentiation',
$q04$
Differentiate

$$
y=x^2e^{x^2}.
$$

Then consider the curve

$$
x^2+y^2=4xy.
$$

(a) Find $\frac{dy}{dx}$ implicitly.

(b) Evaluate the derivative at

$$
(1,2-\sqrt3).
$$
$q04$,
'extended_response',4,'analyse',18,14,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical midterm item.',
'Draft midterm item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-midterm-q05',
'Mean Value Theorem',
$q05$
Let

$$
f(x)=\ln x
$$

on

$$
[1,e^2].
$$

Verify the hypotheses of the Mean Value Theorem and find every

$$
c\in(1,e^2)
$$

that satisfies its conclusion.
$q05$,
'extended_response',4,'evaluate',14,12,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical midterm item.',
'Draft midterm item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-midterm-q06',
'Optimisation under constraint',
$q06$
An open-top box with square base must have volume

$$
32\text{ m}^3.
$$

If the base side length is $x$ metres:

(a) express the height in terms of $x$;

(b) construct the surface-area function;

(c) find the dimensions that minimise material use;

(d) justify that your critical point gives a minimum.
$q06$,
'extended_response',4,'evaluate',18,14,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical midterm item.',
'Draft midterm item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-midterm-q07',
'Fundamental Theorem of Calculus',
$q07$
Let

$$
F(x)=\int_1^{x^2}\ln(1+t)\,dt.
$$

Find $F'(x)$ and evaluate $F'(1)$.

Explain explicitly how the Fundamental Theorem of Calculus and chain rule interact.
$q07$,
'extended_response',4,'analyse',16,14,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical midterm item.',
'Draft midterm item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-midterm-q08',
'Proof and counterexample synthesis',
$q08$
For each statement, determine whether it is true or false.

If false, give an explicit counterexample. If true, justify the statement.

1. Differentiability at $a$ implies continuity at $a$.

2. Continuity at $a$ implies differentiability at $a$.

3. Every continuous function on $(0,1)$ is bounded.

4. If $f'(x)=0$ for every $x$ in an interval, then $f$ is constant on that interval.
$q08$,
'extended_response',5,'evaluate',14,12,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical midterm item.',
'Draft midterm item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
);


-- ============================================================
-- HINTS
-- ============================================================

with hints(question_slug,hint_text,hint_level,sort_order) as
(
values
('math-ug-101-assessment-midterm-q01',$h01a$Solve $y=(2x-1)/(x+3)$ for $x$.$h01a$,1,10),
('math-ug-101-assessment-midterm-q01',$h01b$Track the excluded value $x=-3$ and the corresponding excluded output value.$h01b$,2,20),

('math-ug-101-assessment-midterm-q02',$h02a$Rationalise the first expression.$h02a$,1,10),
('math-ug-101-assessment-midterm-q02',$h02b$Rewrite the second as $5\sin(5x)/(5x)$.$h02b$,2,20),

('math-ug-101-assessment-midterm-q03',$h03a$Continuity requires both one-sided limits to equal $5$.$h03a$,1,10),
('math-ug-101-assessment-midterm-q03',$h03b$Solve $2a+1=5$ and $4+b=5$.$h03b$,2,20),

('math-ug-101-assessment-midterm-q04',$h04a$Use product and chain rules for the explicit derivative.$h04a$,1,10),
('math-ug-101-assessment-midterm-q04',$h04b$For the implicit curve, collect all terms involving $y'$.$h04b$,2,20),

('math-ug-101-assessment-midterm-q05',$h05a$Compute the secant slope first.$h05a$,1,10),
('math-ug-101-assessment-midterm-q05',$h05b$Set $1/c$ equal to the secant slope.$h05b$,2,20),

('math-ug-101-assessment-midterm-q06',$h06a$Use $x^2h=32$.$h06a$,1,10),
('math-ug-101-assessment-midterm-q06',$h06b$Surface area is the square base plus four rectangular sides.$h06b$,2,20),

('math-ug-101-assessment-midterm-q07',$h07a$FTC first differentiates with respect to the upper limit.$h07a$,1,10),
('math-ug-101-assessment-midterm-q07',$h07b$Then multiply by the derivative of $x^2$.$h07b$,2,20),

('math-ug-101-assessment-midterm-q08',$h08a$Use $|x|$ to test continuity versus differentiability.$h08a$,1,10),
('math-ug-101-assessment-midterm-q08',$h08b$Use the Mean Value Theorem for the zero-derivative statement.$h08b$,2,20)
)
insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order
from hints h
join public.academic_questions q
  on q.slug=h.question_slug;


-- ============================================================
-- SOLUTIONS
-- ============================================================

with solutions
(question_slug,final_answer,solution_text,marking_guidance,common_errors)
as
(
values

(
'math-ug-101-assessment-midterm-q01',
$fa01$Domain $\mathbb R\setminus\{-3\}$, range $\mathbb R\setminus\{2\}$, and
$$
f^{-1}(x)=\frac{1+3x}{2-x}.
$$
$fa01$,
$sol01$
The denominator gives

$$
x\ne-3.
$$

Let

$$
y=\frac{2x-1}{x+3}.
$$

Then

$$
yx+3y=2x-1,
$$

so

$$
x(y-2)=-(1+3y).
$$

Hence

$$
x=\frac{1+3y}{2-y}.
$$

Therefore

$$
f^{-1}(x)=\frac{1+3x}{2-x},
$$

whose domain excludes $2$. Hence the range of $f$ excludes $2$.

Direct substitution simplifies to

$$
f^{-1}(f(x))=x
$$

for every $x\ne-3$.
$sol01$,
$mark01$10 marks: domain 2; range 2; inverse derivation 3; inverse domain 1; composition verification 2.$mark01$,
$err01$Missing excluded values; algebraic sign errors; ignoring domains during composition.$err01$
),

(
'math-ug-101-assessment-midterm-q02',
$fa02$The limits are $1/4$ and $5$.$fa02$,
$sol02$
For the first,

$$
\frac{\sqrt{x}-2}{x-4}
=
\frac1{\sqrt{x}+2}
$$

for $x\ne4$, after rationalisation.

Thus the limit is

$$
\frac14.
$$

For the second,

$$
\frac{\sin(5x)}x
=
5\frac{\sin(5x)}{5x}.
$$

Using

$$
\lim_{u\to0}\frac{\sin u}{u}=1,
$$

the limit is

$$
5.
$$
$sol02$,
$mark02$12 marks: rationalisation 4; first limit 2; trigonometric rewrite 3; standard-limit justification 2; final result 1.$mark02$,
$err02$Treating $0/0$ as a value; missing the factor $5$.$err02$
),

(
'math-ug-101-assessment-midterm-q03',
$fa03$a=2,\ b=1.$fa03$,
$sol03$
Continuity at $2$ requires

$$
\lim_{x\to2^-}f(x)
=
f(2)
=
\lim_{x\to2^+}f(x).
$$

Thus

$$
2a+1=5
$$

and

$$
4+b=5.
$$

Therefore

$$
a=2,
\qquad
b=1.
$$
$sol03$,
$mark03$12 marks: left-hand limit 3; right-hand limit 3; continuity equation 2; solve $a$ 2; solve $b$ 2.$mark03$,
$err03$Equating only the two one-sided limits and forgetting $f(2)$.$err03$
),

(
'math-ug-101-assessment-midterm-q04',
$fa04$
For the explicit function,

$$
y'=2xe^{x^2}(1+x^2).
$$

For the implicit curve,

$$
y'=\frac{2y-x}{y-2x}.
$$
$fa04$,
$sol04$
For

$$
y=x^2e^{x^2},
$$

the product and chain rules give

$$
y'
=
2xe^{x^2}
+
x^2e^{x^2}(2x)
=
2xe^{x^2}(1+x^2).
$$

For

$$
x^2+y^2=4xy,
$$

differentiate:

$$
2x+2yy'=4y+4xy'.
$$

Hence

$$
y'(2y-4x)=4y-2x,
$$

so

$$
y'=\frac{2y-x}{y-2x}.
$$

Substitute

$$
x=1,\qquad y=2-\sqrt3
$$

to obtain the required numerical slope.
$sol04$,
$mark04$14 marks: explicit derivative 5; implicit differentiation 4; isolate $y'$ 3; point substitution 2.$mark04$,
$err04$Missing chain-rule factors; differentiating $y^2$ without $y'$.$err04$
),

(
'math-ug-101-assessment-midterm-q05',
$fa05$
$$
c=\frac{e^2-1}{2}.
$$
$fa05$,
$sol05$
The function $\ln x$ is continuous on

$$
[1,e^2]
$$

and differentiable on

$$
(1,e^2).
$$

The secant slope is

$$
\frac{2-0}{e^2-1}
=
\frac2{e^2-1}.
$$

Since

$$
f'(x)=\frac1x,
$$

the MVT conclusion requires

$$
\frac1c=\frac2{e^2-1}.
$$

Hence

$$
c=\frac{e^2-1}{2}.
$$
$sol05$,
$mark05$12 marks: continuity 2; differentiability 2; secant slope 3; derivative equation 3; valid $c$ 2.$mark05$,
$err05$Skipping hypotheses; using an endpoint as $c$.$err05$
),

(
'math-ug-101-assessment-midterm-q06',
$fa06$Base $4\text{ m}\times4\text{ m}$, height $2\text{ m}$.$fa06$,
$sol06$
The volume condition gives

$$
x^2h=32,
$$

so

$$
h=\frac{32}{x^2}.
$$

The open-top surface area is

$$
S(x)
=
x^2+4xh
=
x^2+\frac{128}{x}.
$$

Differentiate:

$$
S'(x)
=
2x-\frac{128}{x^2}.
$$

Setting $S'(x)=0$ gives

$$
2x^3=128,
$$

so

$$
x=4.
$$

Then

$$
h=\frac{32}{16}=2.
$$

Also,

$$
S''(x)
=
2+\frac{256}{x^3}>0
$$

for $x>0$, so the critical point is a minimum.
$sol06$,
$mark06$14 marks: height model 3; surface area 3; derivative 2; critical point 2; height 2; minimum proof 2.$mark06$,
$err06$Including a top face; omitting the physical condition $x>0$.$err06$
),

(
'math-ug-101-assessment-midterm-q07',
$fa07$
$$
F'(x)=2x\ln(1+x^2),
\qquad
F'(1)=2\ln2.
$$
$fa07$,
$sol07$
By the Fundamental Theorem of Calculus,

$$
\frac{d}{du}
\int_1^u \ln(1+t)\,dt
=
\ln(1+u).
$$

With

$$
u=x^2,
$$

the chain rule gives

$$
F'(x)
=
\ln(1+x^2)\cdot2x.
$$

Therefore

$$
F'(1)=2\ln2.
$$
$sol07$,
$mark07$14 marks: FTC structure 4; chain rule 4; derivative 4; evaluation 2.$mark07$,
$err07$Forgetting the derivative of the upper limit.$err07$
),

(
'math-ug-101-assessment-midterm-q08',
$fa08$1 true; 2 false; 3 false; 4 true.$fa08$,
$sol08$
1. True: differentiability implies continuity.

2. False: $f(x)=|x|$ is continuous at $0$ but not differentiable there.

3. False: $f(x)=1/x$ is continuous on $(0,1)$ but unbounded.

4. True: if $f'(x)=0$ throughout an interval, then for any $x_1<x_2$ the Mean Value Theorem gives

$$
f(x_2)-f(x_1)
=
f'(c)(x_2-x_1)
=
0.
$$

Hence

$$
f(x_2)=f(x_1),
$$

so $f$ is constant.
$sol08$,
$mark08$12 marks: 3 marks per statement including correct classification and proof/counterexample.$mark08$,
$err08$Confusing continuity with differentiability; applying EVT on an open interval.$err08$
)
)
insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
select q.id,s.final_answer,s.solution_text,s.marking_guidance,s.common_errors
from solutions s
join public.academic_questions q
  on q.slug=s.question_slug;


-- ============================================================
-- MAPPINGS
-- ============================================================

with mapping(question_slug,section_label,required,marks_override,sort_order) as
(
values
('math-ug-101-assessment-midterm-q01','A · Functions & limits',true,10::numeric,10),
('math-ug-101-assessment-midterm-q02','A · Functions & limits',true,12::numeric,20),
('math-ug-101-assessment-midterm-q03','A · Functions & limits',true,12::numeric,30),
('math-ug-101-assessment-midterm-q04','B · Differentiation',true,14::numeric,40),
('math-ug-101-assessment-midterm-q05','B · Differentiation',true,12::numeric,50),
('math-ug-101-assessment-midterm-q06','C · Applications',true,14::numeric,60),
('math-ug-101-assessment-midterm-q07','D · Integration',true,14::numeric,70),
('math-ug-101-assessment-midterm-q08','E · Reasoning',true,12::numeric,80)
)
insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
select ca.id,q.id,m.section_label,m.required,m.marks_override,m.sort_order
from mapping m
join public.academic_questions q
  on q.slug=m.question_slug
cross join lateral
(
  select a.id
  from public.academic_course_assessments a
  join public.academic_courses c on c.id=a.course_id
  where c.code='MATH-UG-101'
    and a.title='Midterm Examination'
    and a.assessment_type='midterm'
    and a.lifecycle_status='draft'
  limit 1
) ca;


-- ============================================================
-- VERIFICATION
-- ============================================================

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
    and ca.title='Midterm Examination'
    and ca.assessment_type='midterm';

  select count(*)
  into v_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-midterm-q%';

  select count(*),coalesce(sum(marks_override),0)
  into v_mappings,v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*)
  into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'math-ug-101-assessment-midterm-q%';

  select count(*)
  into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'math-ug-101-assessment-midterm-q%';

  select coalesce(sum(estimated_minutes),0)
  into v_minutes
  from public.academic_questions
  where slug like 'math-ug-101-assessment-midterm-q%';

  if v_questions<>8 then
    raise exception 'Midterm: expected 8 questions, found %',v_questions;
  end if;

  if v_mappings<>8 then
    raise exception 'Midterm: expected 8 mappings, found %',v_mappings;
  end if;

  if v_hints<>16 then
    raise exception 'Midterm: expected 16 hints, found %',v_hints;
  end if;

  if v_solutions<>8 then
    raise exception 'Midterm: expected 8 solutions, found %',v_solutions;
  end if;

  if v_marks<>100 then
    raise exception 'Midterm: expected 100 mapped marks, found %',v_marks;
  end if;

  if v_minutes<>120 then
    raise exception 'Midterm: expected 120 minutes, found %',v_minutes;
  end if;

end;
$verify$;

commit;
