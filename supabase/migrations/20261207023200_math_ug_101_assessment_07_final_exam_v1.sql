-- ============================================================
-- MATH-UG-101 · Assessment 07
-- Final Examination
--
-- Target: 10 questions · 100 marks · 180 minutes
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
  join public.academic_courses c on c.id=ca.course_id
  where c.code='MATH-UG-101'
    and c.lifecycle_status='draft'
    and ca.title='Final Examination'
    and ca.assessment_type='final_exam'
    and ca.marks=100
    and ca.estimated_minutes=180
    and ca.lifecycle_status='draft';

  if v_assessment_id is null then
    raise exception 'Final Examination container not found in expected draft state.';
  end if;

  select count(*)
  into v_existing_mappings
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  if v_existing_mappings<>0 then
    raise exception 'Final Examination must be empty before install. Existing mappings=%',
      v_existing_mappings;
  end if;

  select count(*)
  into v_existing_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-final-q%';

  if v_existing_questions<>0 then
    raise exception 'Final Examination namespace is not empty. Existing questions=%',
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
'math-ug-101-assessment-final-q01',
'Rigorous limit and removable structure',
$q01$
Evaluate

$$
\lim_{x\to0}
\frac{\sqrt{1+2x}-1}{x}.
$$

Explain why your transformed expression is legitimate for the purpose of evaluating the limit.
$q01$,
'extended_response',4,'analyse',14,8,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q02',
'Epsilon-delta proof',
$q02$
Prove directly from the $\varepsilon$-$\delta$ definition that

$$
\lim_{x\to3}(2x+4)=10.
$$
$q02$,
'extended_response',5,'analyse',16,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q03',
'Stationary points and monotonicity',
$q03$
For

$$
f(x)=x^4-4x^2,
$$

find all stationary points, classify them, and determine all intervals on which $f$ is increasing and decreasing.
$q03$,
'extended_response',4,'evaluate',16,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q04',
'Absolute extrema on a closed interval',
$q04$
Find the absolute maximum and minimum of

$$
f(x)=x^3-3x
$$

on

$$
[-2,2].
$$

Justify why your candidate list is complete.
$q04$,
'extended_response',4,'evaluate',18,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q05',
'Fundamental Theorem with a composite upper limit',
$q05$
Let

$$
G(x)=\int_0^{\sin x}\sqrt{1+t^2}\,dt.
$$

Find $G'(x)$ and evaluate

$$
G'\left(\frac{\pi}{2}\right).
$$
$q05$,
'extended_response',4,'analyse',18,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q06',
'Improper integral at a singular endpoint',
$q06$
Determine whether

$$
\int_0^1 x^{-2/3}\,dx
$$

converges.

Your solution must treat the lower endpoint using the formal definition of an improper integral.
$q06$,
'extended_response',4,'evaluate',18,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',4,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q07',
'Integral test for logarithmic decay',
$q07$
Determine whether

$$
\sum_{n=2}^{\infty}\frac{1}{n\ln n}
$$

converges.

Use a justified convergence test and verify its hypotheses.
$q07$,
'extended_response',5,'evaluate',18,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q08',
'Power-series endpoint analysis',
$q08$
Find the interval of convergence of

$$
\sum_{n=1}^{\infty}
\frac{(x+1)^n}{n2^n}.
$$

Both endpoints must be analysed separately.
$q08$,
'extended_response',5,'analyse',18,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q09',
'Taylor polynomial and rigorous error control',
$q09$
Construct the fourth-degree Maclaurin polynomial for $\cos x$.

Use it to approximate

$$
\cos(0.3)
$$

and provide a valid Lagrange remainder bound.
$q09$,
'extended_response',5,'analyse',20,10,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
),

(
'math-ug-101-assessment-final-q10',
'Analysis synthesis: boundedness, convergence and compactness',
$q10$
Answer all parts.

1. Prove that every convergent sequence is bounded.

2. Give an explicit bounded sequence that does not converge and prove non-convergence.

3. State the Extreme Value Theorem precisely.

4. Give an explicit counterexample showing why the closed-interval hypothesis cannot simply be removed.
$q10$,
'extended_response',5,'evaluate',24,12,'draft',
'MAT MATH-UG-101 Assessment Architecture v1 · original canonical final-exam item.',
'Draft final-exam item requiring human academic review.',
'advanced_undergraduate','single_item','mixed',5,1,null,
'MAT MATH-UG-101 Assessment Standard v1'
);


with hints(question_slug,hint_text,hint_level,sort_order) as
(
values
('math-ug-101-assessment-final-q01',$h01a$Rationalise the numerator.$h01a$,1,10),
('math-ug-101-assessment-final-q01',$h01b$The equality only needs to hold for nearby $x\ne0$.$h01b$,2,20),

('math-ug-101-assessment-final-q02',$h02a$Simplify $|(2x+4)-10|$.$h02a$,1,10),
('math-ug-101-assessment-final-q02',$h02b$Choose $\delta=\varepsilon/2$.$h02b$,2,20),

('math-ug-101-assessment-final-q03',$h03a$Factor $f'(x)$.$h03a$,1,10),
('math-ug-101-assessment-final-q03',$h03b$Use a sign chart across all critical points.$h03b$,2,20),

('math-ug-101-assessment-final-q04',$h04a$Check both critical points and endpoints.$h04a$,1,10),
('math-ug-101-assessment-final-q04',$h04b$Compare all candidate function values.$h04b$,2,20),

('math-ug-101-assessment-final-q05',$h05a$Use FTC with upper limit $u=\sin x$.$h05a$,1,10),
('math-ug-101-assessment-final-q05',$h05b$Multiply by $u'(x)=\cos x$.$h05b$,2,20),

('math-ug-101-assessment-final-q06',$h06a$Replace the lower endpoint by $\varepsilon>0$.$h06a$,1,10),
('math-ug-101-assessment-final-q06',$h06b$Take the limit only after evaluating the finite integral.$h06b$,2,20),

('math-ug-101-assessment-final-q07',$h07a$Use the integral test.$h07a$,1,10),
('math-ug-101-assessment-final-q07',$h07b$Integrate $1/(x\ln x)$ via $u=\ln x$.$h07b$,2,20),

('math-ug-101-assessment-final-q08',$h08a$The radius condition is $|x+1|<2$.$h08a$,1,10),
('math-ug-101-assessment-final-q08',$h08b$Test $x=1$ and $x=-3$ separately.$h08b$,2,20),

('math-ug-101-assessment-final-q09',$h09a$Only even powers appear in the Maclaurin polynomial for cosine.$h09a$,1,10),
('math-ug-101-assessment-final-q09',$h09b$All sine and cosine derivatives are bounded by $1$ in absolute value.$h09b$,2,20),

('math-ug-101-assessment-final-q10',$h10a$Use $\varepsilon=1$ in the convergence definition.$h10a$,1,10),
('math-ug-101-assessment-final-q10',$h10b$Use $(-1)^n$ and $f(x)=x$ on $(0,1)$ for the counterexamples.$h10b$,2,20)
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
'math-ug-101-assessment-final-q01',
$fa01$The limit is $1$.$fa01$,
$sol01$
Multiply by the conjugate:

$$
\frac{\sqrt{1+2x}-1}{x}
\cdot
\frac{\sqrt{1+2x}+1}{\sqrt{1+2x}+1}
=
\frac{2}{\sqrt{1+2x}+1}
$$

for $x\ne0$.

Therefore

$$
\lim_{x\to0}
\frac{\sqrt{1+2x}-1}{x}
=
\frac{2}{2}
=
1.
$$

The cancellation is legitimate because a limit depends on values in a punctured neighbourhood of the point.
$sol01$,
$mark01$8 marks: rationalisation 3; simplification 2; limit 1; punctured-neighbourhood explanation 2.$mark01$,
$err01$Treating the original $0/0$ form as a value.$err01$
),

(
'math-ug-101-assessment-final-q02',
$fa02$Choose $\delta=\varepsilon/2$.$fa02$,
$sol02$
Let $\varepsilon>0$. Choose

$$
\delta=\frac{\varepsilon}{2}.
$$

If

$$
0<|x-3|<\delta,
$$

then

$$
|(2x+4)-10|
=
2|x-3|
<
2\delta
=
\varepsilon.
$$

Hence

$$
\lim_{x\to3}(2x+4)=10.
$$
$sol02$,
$mark02$10 marks: epsilon setup 2; delta choice 2; implication 4; conclusion 2.$mark02$,
$err02$Defining epsilon in terms of delta; omitting the implication.$err02$
),

(
'math-ug-101-assessment-final-q03',
$fa03$Stationary points occur at $x=0,\pm\sqrt2$; $0$ is a local maximum and $\pm\sqrt2$ are local minima.$fa03$,
$sol03$
Differentiate:

$$
f'(x)
=
4x^3-8x
=
4x(x^2-2).
$$

Thus stationary points occur at

$$
x=-\sqrt2,\ 0,\ \sqrt2.
$$

A sign chart shows:

- decreasing on $(-\infty,-\sqrt2)$;
- increasing on $(-\sqrt2,0)$;
- decreasing on $(0,\sqrt2)$;
- increasing on $(\sqrt2,\infty)$.

Therefore $\pm\sqrt2$ are local minima and $0$ is a local maximum.
$sol03$,
$mark03$10 marks: derivative 2; stationary points 2; sign analysis 3; classification 3.$mark03$,
$err03$Classifying from $f'=0$ alone.$err03$
),

(
'math-ug-101-assessment-final-q04',
$fa04$Absolute maximum $2$ at $x=-1$ and $x=2$; absolute minimum $-2$ at $x=-2$ and $x=1$.$fa04$,
$sol04$
Critical points satisfy

$$
f'(x)=3x^2-3=0,
$$

so

$$
x=\pm1.
$$

On a closed interval, absolute extrema can occur at critical points or endpoints.

Evaluate:

$$
f(-2)=-2,
\quad
f(-1)=2,
\quad
f(1)=-2,
\quad
f(2)=2.
$$

Thus the absolute maximum is $2$ at $x=-1$ and $x=2$, while the absolute minimum is $-2$ at $x=-2$ and $x=1$.
$sol04$,
$mark04$10 marks: critical points 3; completeness principle 2; evaluations 3; extrema 2.$mark04$,
$err04$Ignoring endpoints.$err04$
),

(
'math-ug-101-assessment-final-q05',
$fa05$
$$
G'(x)=\sqrt{1+\sin^2x}\cos x,
\qquad
G'(\pi/2)=0.
$$
$fa05$,
$sol05$
By FTC,

$$
\frac{d}{du}
\int_0^u\sqrt{1+t^2}\,dt
=
\sqrt{1+u^2}.
$$

With

$$
u=\sin x,
$$

the chain rule gives

$$
G'(x)
=
\sqrt{1+\sin^2x}\cos x.
$$

At

$$
x=\frac{\pi}{2},
$$

the cosine factor is zero, hence

$$
G'(\pi/2)=0.
$$
$sol05$,
$mark05$10 marks: FTC 4; chain rule 3; derivative formula 2; evaluation 1.$mark05$,
$err05$Forgetting the cosine factor.$err05$
),

(
'math-ug-101-assessment-final-q06',
$fa06$The integral converges to $3$.$fa06$,
$sol06$
By definition,

$$
\int_0^1x^{-2/3}\,dx
=
\lim_{\varepsilon\to0^+}
\int_\varepsilon^1x^{-2/3}\,dx.
$$

Since

$$
\int x^{-2/3}\,dx
=
3x^{1/3},
$$

we obtain

$$
\lim_{\varepsilon\to0^+}
3(1-\varepsilon^{1/3})
=
3.
$$

Therefore the improper integral converges and its value is $3$.
$sol06$,
$mark06$10 marks: limit definition 3; antiderivative 2; evaluation 3; convergence statement 2.$mark06$,
$err06$Substituting zero before forming the improper limit.$err06$
),

(
'math-ug-101-assessment-final-q07',
$fa07$The series diverges.$fa07$,
$sol07$
For $x\ge2$,

$$
f(x)=\frac1{x\ln x}
$$

is positive, continuous and decreasing.

The integral test gives

$$
\int_2^R\frac{dx}{x\ln x}
=
\ln(\ln R)-\ln(\ln2).
$$

As

$$
R\to\infty,
$$

this tends to infinity.

Therefore

$$
\sum_{n=2}^{\infty}\frac1{n\ln n}
$$

diverges.
$sol07$,
$mark07$10 marks: test hypotheses 3; integral setup/evaluation 3; divergence 2; series conclusion 2.$mark07$,
$err07$Using the integral test without checking positivity/decrease.$err07$
),

(
'math-ug-101-assessment-final-q08',
$fa08$The interval of convergence is $[-3,1)$.$fa08$,
$sol08$
The radius condition is

$$
|x+1|<2,
$$

giving

$$
-3<x<1.
$$

At

$$
x=1,
$$

the series becomes

$$
\sum\frac1n,
$$

which diverges.

At

$$
x=-3,
$$

the series becomes

$$
\sum\frac{(-1)^n}{n},
$$

which converges.

Thus the interval of convergence is

$$
[-3,1).
$$
$sol08$,
$mark08$10 marks: radius/preliminary interval 4; right endpoint 3; left endpoint 3.$mark08$,
$err08$Failing to test endpoints independently.$err08$
),

(
'math-ug-101-assessment-final-q09',
$fa09$
$$
P_4(x)=1-\frac{x^2}{2}+\frac{x^4}{24}.
$$
$fa09$,
$sol09$
The fourth-degree Maclaurin polynomial for $\cos x$ is

$$
P_4(x)
=
1-\frac{x^2}{2}+\frac{x^4}{24}.
$$

Therefore

$$
\cos(0.3)
\approx
1-\frac{0.3^2}{2}+\frac{0.3^4}{24}.
$$

For the Lagrange remainder,

$$
|R_4(0.3)|
\le
\frac{0.3^5}{5!},
$$

because the fifth derivative is a sine or cosine function and hence has absolute value at most $1$.
$sol09$,
$mark09$10 marks: polynomial 4; approximation 2; remainder expression 2; valid derivative bound 2.$mark09$,
$err09$Using the fourth derivative instead of the fifth derivative in the remainder.$err09$
),

(
'math-ug-101-assessment-final-q10',
$fa10$Every convergent sequence is bounded; $(-1)^n$ is bounded but divergent; EVT requires continuity on a closed bounded interval; $f(x)=x$ on $(0,1)$ shows closedness matters.$fa10$,
$sol10$
Suppose

$$
a_n\to L.
$$

Choose

$$
\varepsilon=1.
$$

Then for sufficiently large $n$,

$$
|a_n-L|<1.
$$

Hence

$$
|a_n|
\le
|a_n-L|+|L|
<
1+|L|.
$$

Only finitely many earlier terms remain, so their absolute values have a finite maximum. Combining these bounds proves the sequence is bounded.

The sequence

$$
a_n=(-1)^n
$$

is bounded, since $|a_n|=1$, but it does not converge because its even and odd subsequences have different limits.

The Extreme Value Theorem states that a continuous function on a closed bounded interval $[a,b]$ attains both an absolute maximum and an absolute minimum.

Closedness cannot simply be dropped: $f(x)=x$ on $(0,1)$ is continuous, but it attains neither its supremum $1$ nor its infimum $0$.
$sol10$,
$mark10$12 marks: boundedness proof 4; bounded divergent counterexample 2; EVT statement 3; closedness counterexample 3.$mark10$,
$err10$Using examples instead of proving boundedness; confusing bounded values with attained extrema.$err10$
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
('math-ug-101-assessment-final-q01','A · Limits & continuity',true,8::numeric,10),
('math-ug-101-assessment-final-q02','A · Limits & continuity',true,10::numeric,20),
('math-ug-101-assessment-final-q03','B · Differentiation',true,10::numeric,30),
('math-ug-101-assessment-final-q04','B · Differentiation',true,10::numeric,40),
('math-ug-101-assessment-final-q05','C · Integration',true,10::numeric,50),
('math-ug-101-assessment-final-q06','C · Integration',true,10::numeric,60),
('math-ug-101-assessment-final-q07','D · Series',true,10::numeric,70),
('math-ug-101-assessment-final-q08','D · Series',true,10::numeric,80),
('math-ug-101-assessment-final-q09','E · Taylor & analysis',true,10::numeric,90),
('math-ug-101-assessment-final-q10','E · Taylor & analysis',true,12::numeric,100)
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
    and a.title='Final Examination'
    and a.assessment_type='final_exam'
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
    and ca.title='Final Examination'
    and ca.assessment_type='final_exam';

  select count(*) into v_questions
  from public.academic_questions
  where slug like 'math-ug-101-assessment-final-q%';

  select count(*),coalesce(sum(marks_override),0)
  into v_mappings,v_marks
  from public.academic_course_assessment_questions
  where assessment_id=v_assessment_id;

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  where q.slug like 'math-ug-101-assessment-final-q%';

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  where q.slug like 'math-ug-101-assessment-final-q%';

  select coalesce(sum(estimated_minutes),0) into v_minutes
  from public.academic_questions
  where slug like 'math-ug-101-assessment-final-q%';

  if v_questions<>10 then
    raise exception 'Final: expected 10 questions, found %',v_questions;
  end if;
  if v_mappings<>10 then
    raise exception 'Final: expected 10 mappings, found %',v_mappings;
  end if;
  if v_hints<>20 then
    raise exception 'Final: expected 20 hints, found %',v_hints;
  end if;
  if v_solutions<>10 then
    raise exception 'Final: expected 10 solutions, found %',v_solutions;
  end if;
  if v_marks<>100 then
    raise exception 'Final: expected 100 mapped marks, found %',v_marks;
  end if;
  if v_minutes<>180 then
    raise exception 'Final: expected 180 minutes, found %',v_minutes;
  end if;
end;
$verify$;

commit;
