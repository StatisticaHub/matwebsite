-- ============================================================
-- MATH-UG-101 · Assessment 06
-- Problem Set 3: Integration, Series & Taylor Analysis
--
-- Target: 10 questions · 70 marks · 180 minutes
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
    and ca.title='Problem Set 3: Integration, Series & Taylor Analysis'
    and ca.assessment_type='problem_set'
    and ca.marks=70
    and ca.estimated_minutes=180
    and ca.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'PS3 container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'PS3 must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-ps3-q%';

  if v_existing_questions<>0 then
    raise exception 'PS3 namespace is not empty. Existing questions=%',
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
'math-ug-101-assessment-ps3-q01',
'Substitution and definite integration',
$q01$
Evaluate

$$
\int_0^1 2x e^{x^2}\,dx
$$

using substitution. Show explicitly how the limits transform.
$q01$,
'calculation',3,'apply',14,6,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q02',
'Integration by parts with verification',
$q02$
Evaluate

$$
\int x\ln x\,dx,
\qquad x>0.
$$

Differentiate your result to verify it.
$q02$,
'calculation',3,'apply',16,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q03',
'Partial fractions integration',
$q03$
Evaluate

$$
\int \frac{5x+1}{(x-1)(x+2)}\,dx.
$$
$q03$,
'calculation',3,'apply',16,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'intermediate_undergraduate','single_item','mixed',3,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q04',
'Improper integral convergence',
$q04$
Determine for which real values of $p$ the improper integral

$$
\int_1^\infty \frac{1}{x^p}\,dx
$$

converges.

Give its value whenever it converges.
$q04$,
'extended_response',4,'analyse',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q05',
'Sequence limit and monotonicity',
$q05$
Consider

$$
a_n=\frac{2n+1}{n+3}.
$$

(a) Find the limit of $a_n$.

(b) Determine whether the sequence is increasing or decreasing.

Give an algebraic justification.
$q05$,
'extended_response',4,'analyse',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q06',
'Comparison test for a positive series',
$q06$
Determine whether

$$
\sum_{n=1}^\infty
\frac{n}{n^3+1}
$$

converges.

Use a justified comparison argument.
$q06$,
'extended_response',4,'evaluate',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q07',
'Ratio test and factorial growth',
$q07$
Determine whether

$$
\sum_{n=1}^\infty
\frac{3^n}{n!}
$$

converges.

Use the ratio test and state the conclusion precisely.
$q07$,
'extended_response',4,'analyse',18,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q08',
'Power series radius and interval',
$q08$
Find the radius and interval of convergence of

$$
\sum_{n=1}^\infty
\frac{(x-2)^n}{n3^n}.
$$

Test both endpoints separately.
$q08$,
'extended_response',4,'analyse',20,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q09',
'Maclaurin approximation and remainder',
$q09$
Find the third-degree Maclaurin polynomial for $e^x$.

Use it to approximate

$$
e^{0.2}
$$

and give a valid Lagrange remainder bound.
$q09$,
'extended_response',5,'evaluate',20,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-ps3-q10',
'Taylor approximation versus Taylor-series equality',
$q10$
Explain why a Taylor polynomial can provide an excellent local approximation even when one has not proved that the infinite Taylor series converges to the function for all $x$.

Your answer must use the Taylor remainder in a mathematically meaningful way.
$q10$,
'extended_response',5,'evaluate',22,7,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical PS3 item.',
'Draft item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
);


with hints(question_slug,hint_text,hint_level,sort_order) as
(
values
('math-ug-101-assessment-ps3-q01',$h01a$Use $u=x^2$.$h01a$,1,10),
('math-ug-101-assessment-ps3-q01',$h01b$Transform the endpoints before evaluating.$h01b$,2,20),

('math-ug-101-assessment-ps3-q02',$h02a$Take $u=\ln x$ and $dv=x\,dx$.$h02a$,1,10),
('math-ug-101-assessment-ps3-q02',$h02b$Differentiate your antiderivative to verify it.$h02b$,2,20),

('math-ug-101-assessment-ps3-q03',$h03a$Write the fraction as $A/(x-1)+B/(x+2)$.$h03a$,1,10),
('math-ug-101-assessment-ps3-q03',$h03b$Solve for $A$ and $B$ before integrating.$h03b$,2,20),

('math-ug-101-assessment-ps3-q04',$h04a$Replace infinity by a finite upper endpoint $R$.$h04a$,1,10),
('math-ug-101-assessment-ps3-q04',$h04b$Handle $p=1$ separately.$h04b$,2,20),

('math-ug-101-assessment-ps3-q05',$h05a$Divide numerator and denominator by $n$ for the limit.$h05a$,1,10),
('math-ug-101-assessment-ps3-q05',$h05b$Compute $a_{n+1}-a_n$.$h05b$,2,20),

('math-ug-101-assessment-ps3-q06',$h06a$Compare with $1/n^2$.$h06a$,1,10),
('math-ug-101-assessment-ps3-q06',$h06b$Use $n^3+1\ge n^3$.$h06b$,2,20),

('math-ug-101-assessment-ps3-q07',$h07a$Compute $a_{n+1}/a_n$.$h07a$,1,10),
('math-ug-101-assessment-ps3-q07',$h07b$The ratio tends to zero.$h07b$,2,20),

('math-ug-101-assessment-ps3-q08',$h08a$The radius condition is $|x-2|<3$.$h08a$,1,10),
('math-ug-101-assessment-ps3-q08',$h08b$Test $x=5$ and $x=-1$ separately.$h08b$,2,20),

('math-ug-101-assessment-ps3-q09',$h09a$All derivatives of $e^x$ are $e^x$.$h09a$,1,10),
('math-ug-101-assessment-ps3-q09',$h09b$Use $e^\xi\le e^{0.2}$ on $[0,0.2]$.$h09b$,2,20),

('math-ug-101-assessment-ps3-q10',$h10a$Separate finite Taylor approximation from infinite-series convergence.$h10a$,1,10),
('math-ug-101-assessment-ps3-q10',$h10b$The remainder term is what makes approximation rigorous.$h10b$,2,20)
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
'math-ug-101-assessment-ps3-q01',
$fa01$e-1$fa01$,
$sol01$
Let

$$
u=x^2,
\qquad du=2x\,dx.
$$

When $x=0$, $u=0$; when $x=1$, $u=1$.

Thus

$$
\int_0^1 2xe^{x^2}\,dx
=
\int_0^1 e^u\,du
=
e-1.
$$
$sol01$,
$mark01$6 marks: substitution 2; transformed limits 2; evaluation 2.$mark01$,
$err01$Changing variable without changing limits.$err01$
),

(
'math-ug-101-assessment-ps3-q02',
$fa02$
$$
\frac{x^2}{2}\ln x-\frac{x^2}{4}+C.
$$
$fa02$,
$sol02$
Take

$$
u=\ln x,
\qquad
dv=x\,dx.
$$

Then

$$
du=\frac{dx}{x},
\qquad
v=\frac{x^2}{2}.
$$

Hence

$$
\int x\ln x\,dx
=
\frac{x^2}{2}\ln x
-
\frac12\int x\,dx
=
\frac{x^2}{2}\ln x-\frac{x^2}{4}+C.
$$

Differentiation recovers $x\ln x$.
$sol02$,
$mark02$7 marks: setup 2; integration-by-parts formula 2; result 2; verification 1.$mark02$,
$err02$Incorrect $du$ or $v$.$err02$
),

(
'math-ug-101-assessment-ps3-q03',
$fa03$
$$
2\ln|x-1|+3\ln|x+2|+C.
$$
$fa03$,
$sol03$
Write

$$
\frac{5x+1}{(x-1)(x+2)}
=
\frac{A}{x-1}
+
\frac{B}{x+2}.
$$

Then

$$
5x+1=A(x+2)+B(x-1).
$$

Solving gives

$$
A=2,
\qquad
B=3.
$$

Therefore

$$
\int\frac{5x+1}{(x-1)(x+2)}\,dx
=
2\ln|x-1|+3\ln|x+2|+C.
$$
$sol03$,
$mark03$7 marks: decomposition 2; coefficients 2; integration 2; absolute values 1.$mark03$,
$err03$Incorrect coefficient matching; missing absolute values.$err03$
),

(
'math-ug-101-assessment-ps3-q04',
$fa04$The integral converges iff $p>1$, with value $1/(p-1)$.$fa04$,
$sol04$
For $p\ne1$,

$$
\int_1^R x^{-p}\,dx
=
\frac{R^{1-p}-1}{1-p}.
$$

As $R\to\infty$, the limit is finite exactly when

$$
1-p<0,
$$

so

$$
p>1.
$$

In that case the value is

$$
\frac1{p-1}.
$$

For $p=1$,

$$
\int_1^R\frac{dx}{x}
=
\ln R,
$$

which diverges.
$sol04$,
$mark04$7 marks: improper limit setup 2; antiderivative 2; case analysis 2; value 1.$mark04$,
$err04$Treating infinity as an ordinary endpoint.$err04$
),

(
'math-ug-101-assessment-ps3-q05',
$fa05$The sequence tends to $2$ and is increasing.$fa05$,
$sol05$
We have

$$
a_n
=
\frac{2+1/n}{1+3/n}
\to2.
$$

Also,

$$
a_{n+1}-a_n
=
\frac{2n+3}{n+4}
-
\frac{2n+1}{n+3}
=
\frac5{(n+4)(n+3)}
>0.
$$

Therefore the sequence is increasing.
$sol05$,
$mark05$7 marks: limit 3; difference computation 3; conclusion 1.$mark05$,
$err05$Inferring monotonicity only from initial terms.$err05$
),

(
'math-ug-101-assessment-ps3-q06',
$fa06$The series converges.$fa06$,
$sol06$
For $n\ge1$,

$$
0<
\frac{n}{n^3+1}
\le
\frac{n}{n^3}
=
\frac1{n^2}.
$$

Since

$$
\sum_{n=1}^\infty\frac1{n^2}
$$

converges, the given series converges by comparison.
$sol06$,
$mark06$7 marks: positivity 1; valid inequality 3; benchmark 1; comparison conclusion 2.$mark06$,
$err06$Using the comparison inequality in the wrong direction.$err06$
),

(
'math-ug-101-assessment-ps3-q07',
$fa07$The series converges absolutely.$fa07$,
$sol07$
Let

$$
a_n=\frac{3^n}{n!}.
$$

Then

$$
\frac{a_{n+1}}{a_n}
=
\frac{3}{n+1}
\to0.
$$

Since the ratio-test limit is less than $1$, the series converges absolutely.
$sol07$,
$mark07$7 marks: ratio setup 3; simplification 2; conclusion 2.$mark07$,
$err07$Inverting the ratio or mishandling factorials.$err07$
),

(
'math-ug-101-assessment-ps3-q08',
$fa08$Radius $3$, interval $[-1,5)$.$fa08$,
$sol08$
The ratio/root condition gives

$$
|x-2|<3.
$$

Thus

$$
R=3
$$

and initially

$$
-1<x<5.
$$

At $x=5$ the series becomes

$$
\sum\frac1n,
$$

which diverges.

At $x=-1$ it becomes

$$
\sum\frac{(-1)^n}{n},
$$

which converges.

Therefore the interval is

$$
[-1,5).
$$
$sol08$,
$mark08$7 marks: radius 3; right endpoint 2; left endpoint 2.$mark08$,
$err08$Failing to test endpoints separately.$err08$
),

(
'math-ug-101-assessment-ps3-q09',
$fa09$
$$
P_3(x)=1+x+\frac{x^2}{2}+\frac{x^3}{6}.
$$

At $x=0.2$,

$$
P_3(0.2)=1.221333\ldots
$$
$fa09$,
$sol09$
The third-degree Maclaurin polynomial is

$$
P_3(x)
=
1+x+\frac{x^2}{2}+\frac{x^3}{6}.
$$

Therefore

$$
P_3(0.2)
=
1.221333\ldots
$$

For the Lagrange remainder,

$$
|R_3(0.2)|
\le
\frac{e^{0.2}(0.2)^4}{4!}.
$$
$sol09$,
$mark09$8 marks: polynomial 3; numerical value 2; remainder formula 2; bound 1.$mark09$,
$err09$Using the wrong factorial or derivative order.$err09$
),

(
'math-ug-101-assessment-ps3-q10',
$fa10$Finite Taylor approximation is controlled by the remainder; equality with the infinite Taylor series requires the remainder to tend to zero as order increases.$fa10$,
$sol10$
Taylor's theorem gives

$$
f(x)=P_n(x)+R_n(x)
$$

under suitable hypotheses.

For $x$ near the expansion centre $a$, the factor

$$
(x-a)^{n+1}
$$

in a remainder estimate can make

$$
R_n(x)
$$

small, so a finite polynomial may approximate $f$ extremely well locally.

However, the statement

$$
f(x)
=
\sum_{n=0}^\infty
\frac{f^{(n)}(a)}{n!}(x-a)^n
$$

requires more: one must show

$$
R_n(x)\to0
$$

as $n\to\infty$.

Therefore local finite-order approximation and global Taylor-series equality are logically distinct claims.
$sol10$,
$mark10$7 marks: local/global distinction 3; remainder role 2; convergence criterion 2.$mark10$,
$err10$Assuming smoothness automatically implies global Taylor-series equality.$err10$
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
('math-ug-101-assessment-ps3-q01','A · Integration techniques',true,6::numeric,10),
('math-ug-101-assessment-ps3-q02','A · Integration techniques',true,7::numeric,20),
('math-ug-101-assessment-ps3-q03','A · Integration techniques',true,7::numeric,30),
('math-ug-101-assessment-ps3-q04','B · Improper integrals',true,7::numeric,40),
('math-ug-101-assessment-ps3-q05','C · Sequences & series',true,7::numeric,50),
('math-ug-101-assessment-ps3-q06','C · Sequences & series',true,7::numeric,60),
('math-ug-101-assessment-ps3-q07','C · Sequences & series',true,7::numeric,70),
('math-ug-101-assessment-ps3-q08','D · Power series',true,7::numeric,80),
('math-ug-101-assessment-ps3-q09','E · Taylor analysis',true,8::numeric,90),
('math-ug-101-assessment-ps3-q10','E · Taylor analysis',true,7::numeric,100)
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
    and a.title='Problem Set 3: Integration, Series & Taylor Analysis'
    and a.assessment_type='problem_set'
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
    and ca.title='Problem Set 3: Integration, Series & Taylor Analysis'
    and ca.assessment_type='problem_set';

  select count(*) into v_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-ps3-q%';

  select count(*),coalesce(sum(marks_override),0)
  into v_mappings,v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'math-ug-101-assessment-ps3-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'math-ug-101-assessment-ps3-q%';

  select coalesce(sum(estimated_minutes),0) into v_minutes
  from public.academic_questions
  where slug like 'math-ug-101-assessment-ps3-q%';

  if v_questions<>10 then
    raise exception 'PS3: expected 10 questions, found %',v_questions;
  end if;

  if v_mappings<>10 then
    raise exception 'PS3: expected 10 mappings, found %',v_mappings;
  end if;

  if v_hints<>20 then
    raise exception 'PS3: expected 20 hints, found %',v_hints;
  end if;

  if v_solutions<>10 then
    raise exception 'PS3: expected 10 solutions, found %',v_solutions;
  end if;

  if v_marks<>70 then
    raise exception 'PS3: expected 70 mapped marks, found %',v_marks;
  end if;

  if v_minutes<>180 then
    raise exception 'PS3: expected 180 minutes, found %',v_minutes;
  end if;

end;
$verify$;

commit;
