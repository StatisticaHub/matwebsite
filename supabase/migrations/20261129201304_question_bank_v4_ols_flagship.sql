-- OPTIONAL ACCEPTANCE QUESTION. Do not apply before v4 foundation is live.
-- Advanced MSc, 30 marks, 50 minutes, draft only.

begin;

insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,authoring_standard
)
values (
  'mat-qbv4-ols-sampling-properties-001',
  'OLS sampling theory: finite-sample, robust and asymptotic arguments',
  $prompt$
Consider the linear model

$$
Y=X\beta+\varepsilon,
$$

where $Y\in\mathbb{R}^n$, $X\in\mathbb{R}^{n\times p}$ and $X$ has full column rank.

This is a **multi-part theoretical and computational examination problem**. Unless a part changes the assumptions, condition on the observed design matrix $X$.

State exactly which assumptions are used at each step and distinguish finite-sample from asymptotic conclusions.
$prompt$,
  'extended_response',5,'evaluate',50,30,'draft',
  'MAT Question Bank v4 flagship acceptance question; human academic review required.',
  'advanced_masters','multi_part_exam','structured_working',5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;

insert into public.academic_question_concepts(question_id,concept_id,is_primary,sort_order)
select qv4.id,m.concept_id,true,0
from public.academic_questions qv4
join public.academic_questions qv3
  on qv3.slug='mat-qbadv3-ols-sampling-properties-001'
join public.academic_question_concepts m
  on m.question_id=qv3.id and m.is_primary=true
where qv4.slug='mat-qbv4-ols-sampling-properties-001'
on conflict do nothing;

with q as (
  select id from public.academic_questions
  where slug='mat-qbv4-ols-sampling-properties-001'
)
insert into public.academic_question_parts(
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,sort_order,source_note
)
select q.id,p.* from q cross join (values
('a','Conditional unbiasedness and exact covariance',$a$
Assume

$$
E(\varepsilon\mid X)=0.
$$

Starting from

$$
\hat\beta=(X^\top X)^{-1}X^\top Y,
$$

derive $E(\hat\beta\mid X)$ and state whether homoskedasticity is required.

Then additionally assume

$$
\operatorname{Var}(\varepsilon\mid X)=\sigma^2I_n
$$

and derive $\operatorname{Var}(\hat\beta\mid X)$.
$a$,'proof','advanced_undergraduate',4,'analyse','structured_working',6::numeric,9,10,'v4 flagship'),

('b','Gauss–Markov efficiency',$b$
Let $\tilde\beta=CY$ be any linear unbiased estimator, so $CX=I_p$.

Show that

$$
C=(X^\top X)^{-1}X^\top+D,
\qquad DX=0,
$$

and, under spherical errors, prove

$$
\operatorname{Var}(\tilde\beta\mid X)-
\operatorname{Var}(\hat\beta\mid X)
=
\sigma^2DD^\top.
$$

Explain precisely what **BLUE** means and what it does not mean.
$b$,'proof','masters',5,'analyse','structured_working',7::numeric,12,20,'v4 flagship'),

('c','Heteroskedasticity and sandwich covariance',$c$
Replace homoskedasticity by

$$
\operatorname{Var}(\varepsilon\mid X)=\Omega.
$$

Derive the exact conditional covariance of $\hat\beta$. Explain why OLS can remain unbiased while the classical covariance formula fails. State the population target of a heteroskedasticity-consistent sandwich estimator and explain why robust standard errors do **not** repair endogeneity.
$c$,'extended_response','masters',5,'evaluate','structured_working',7::numeric,11,30,'v4 flagship'),

('d','Simulation verification',$d$
Design a reproducible simulation with fixed $X$ that checks parts (a) and (c). Include either **R or Python** code that:

- generates repeated samples under conditional mean zero;
- measures empirical bias of $\hat\beta$;
- compares empirical and theoretical covariance matrices;
- repeats the experiment under heteroskedastic errors;
- uses a fixed random seed;
- reports a diagnostic that could expose a coding or transpose error.

Explain the Monte Carlo convergence you expect.
$d$,'code','advanced_masters',5,'create','code',5::numeric,10,40,'v4 flagship'),

('e','Random-design asymptotics and endogeneity',$e$
Under a random-design framework, state defensible regularity conditions under which

$$
\sqrt n(\hat\beta-\beta)
$$

is asymptotically normal. Using

$$
Q=E(X_iX_i^\top),
$$

give the heteroskedastic limiting covariance matrix. Finally explain what generally happens if

$$
E(X_i\varepsilon_i)\neq0.
$$

Distinguish finite-sample unbiasedness, consistency, asymptotic normality and efficiency.
$e$,'extended_response','advanced_masters',5,'evaluate','structured_working',5::numeric,8,50,'v4 flagship')
) as p(part_key,title,prompt,question_type,academic_level,difficulty,cognitive_level,response_mode,marks,estimated_minutes,sort_order,source_note)
on conflict (question_id,part_key) do nothing;

with q as (
  select id from public.academic_questions where slug='mat-qbv4-ols-sampling-properties-001'
), parts as (
  select p.id,p.part_key from public.academic_question_parts p join q on p.question_id=q.id
), h(part_key,hint_level,sort_order,hint_text) as (values
('a',1,10,'First express $\hat\beta-\beta$ as a linear transformation of $\varepsilon$. Keep conditioning on $X$ explicit.'),
('a',2,20,'For the covariance, use $\operatorname{Var}(A\varepsilon\mid X)=A\operatorname{Var}(\varepsilon\mid X)A^\top$.'),
('b',1,10,'Use $CX=I_p$ and subtract the OLS coefficient matrix from $C$.'),
('b',2,20,'In the covariance expansion, inspect cross terms containing $DX$.'),
('c',1,10,'Treat the conditional mean assumption and the covariance assumption as separate pieces of the model.'),
('c',2,20,'Write the exact bread–meat–bread covariance before discussing a sample robust estimator.'),
('d',1,10,'Validate the homoskedastic simulation first; dimension errors are easier to diagnose there.'),
('d',2,20,'Compare empirical and theoretical covariance using both individual entries and a matrix norm.'),
('e',1,10,'Combine a law of large numbers for $n^{-1}X^\top X$ with a multivariate CLT for $n^{-1/2}\sum_iX_i\varepsilon_i$.'),
('e',2,20,'If $E(X_i\varepsilon_i)\neq0$, inspect the probability limit of the sample normal equations before discussing standard errors.')
)
insert into public.academic_question_part_hints(part_id,hint_text,hint_level,sort_order)
select p.id,h.hint_text,h.hint_level,h.sort_order
from h join parts p on p.part_key=h.part_key
on conflict (part_id,sort_order) do nothing;

with q as (
  select id from public.academic_questions where slug='mat-qbv4-ols-sampling-properties-001'
), parts as (
  select p.id,p.part_key from public.academic_question_parts p join q on p.question_id=q.id
), s(part_key,step_key,title,body,marks_supported,sort_order) as (values
('a','a1','Estimator decomposition',$s1$
Substitute $Y=X\beta+\varepsilon$:

$$
\hat\beta
=\beta+(X^\top X)^{-1}X^\top\varepsilon.
$$

Hence

$$
E(\hat\beta\mid X)
=\beta+(X^\top X)^{-1}X^\top E(\varepsilon\mid X)
=\beta.
$$

Homoskedasticity is not required for this conditional unbiasedness result.
$s1$,3::numeric,10),
('a','a2','Exact covariance',$s2$
With $A=(X^\top X)^{-1}X^\top$,

$$
\begin{aligned}
\operatorname{Var}(\hat\beta\mid X)
&=A(\sigma^2I_n)A^\top\\
&=\sigma^2(X^\top X)^{-1}X^\top X(X^\top X)^{-1}\\
&=\sigma^2(X^\top X)^{-1}.
\end{aligned}
$$
$s2$,3::numeric,20),
('b','b1','Gauss–Markov decomposition',$s3$
Define

$$
D=C-(X^\top X)^{-1}X^\top.
$$

Since $CX=I_p$,

$$
DX=I_p-I_p=0.
$$

Writing $C=A+D$ with $A=(X^\top X)^{-1}X^\top$ gives

$$
CC^\top=AA^\top+AD^\top+DA^\top+DD^\top.
$$

Because $DX=0$, both cross terms vanish. Therefore

$$
\operatorname{Var}(\tilde\beta\mid X)-\operatorname{Var}(\hat\beta\mid X)=\sigma^2DD^\top\succeq0.
$$

BLUE means minimum covariance in the positive-semidefinite ordering **within the class of linear unbiased estimators**. It does not mean minimum MSE among all estimators and does not require normality.
$s3$,7::numeric,10),
('c','c1','Robust covariance target',$s4$
Under $E(\varepsilon\mid X)=0$ OLS remains conditionally unbiased, but

$$
\operatorname{Var}(\hat\beta\mid X)
=
(X^\top X)^{-1}X^\top\Omega X(X^\top X)^{-1}.
$$

A heteroskedasticity-consistent estimator replaces the unknown middle covariance object by an empirical analogue. Robust covariance estimation changes the uncertainty estimate; it does not restore exogeneity. If $E(\varepsilon\mid X)\neq0$, OLS can be biased or inconsistent even with robust standard errors.
$s4$,7::numeric,10),
('d','d1','Python verification',$s5$
```python
import numpy as np
rng = np.random.default_rng(20261129)

n = 200
x = np.linspace(-2, 2, n)
X = np.column_stack([np.ones(n), x])
beta = np.array([1.0, 2.0])
XtX_inv = np.linalg.inv(X.T @ X)
B = 20000

def run(sig2):
    bhat = np.empty((B, 2))
    for b in range(B):
        eps = rng.normal(0.0, np.sqrt(sig2))
        y = X @ beta + eps
        bhat[b] = XtX_inv @ X.T @ y
    return bhat

sig2_homo = np.ones(n)
bh_homo = run(sig2_homo)
theory_homo = XtX_inv

sig2_het = 1.0 + 2.0*x**2
bh_het = run(sig2_het)
Omega = np.diag(sig2_het)
theory_het = XtX_inv @ X.T @ Omega @ X @ XtX_inv

print('bias homo', bh_homo.mean(0)-beta)
print('cov error homo', np.linalg.norm(np.cov(bh_homo,rowvar=False)-theory_homo))
print('bias het', bh_het.mean(0)-beta)
print('cov error het', np.linalg.norm(np.cov(bh_het,rowvar=False)-theory_het))
```

With increasing Monte Carlo repetitions, empirical bias should fluctuate closer to zero and empirical covariance should approach the analytic target. A matrix-norm discrepancy is useful for detecting transpose or scaling mistakes.
$s5$,5::numeric,10),
('e','e1','Asymptotic distribution',$s6$
Write

$$
\hat\beta-\beta
=
\left(\frac1n\sum_{i=1}^nX_iX_i^\top\right)^{-1}
\left(\frac1n\sum_{i=1}^nX_i\varepsilon_i\right).
$$

Under $E(X_i\varepsilon_i)=0$, finite second moments, positive-definite

$$
Q=E(X_iX_i^\top),
$$

and conditions supporting LLN and CLT,

$$
\sqrt n(\hat\beta-\beta)
\xrightarrow{d}
N\!\left(0,Q^{-1}SQ^{-1}\right),
$$

where

$$
S=E(\varepsilon_i^2X_iX_i^\top).
$$

If $E(X_i\varepsilon_i)\neq0$, the moment driving OLS converges to a non-zero quantity, so OLS generally need not converge to the structural $\beta$. Unbiasedness, consistency, asymptotic normality and efficiency are distinct properties and require distinct assumptions.
$s6$,5::numeric,10)
)
insert into public.academic_question_solution_steps(question_id,part_id,step_key,title,body,marks_supported,sort_order)
select q.id,p.id,s.step_key,s.title,s.body,s.marks_supported,s.sort_order
from s join parts p on p.part_key=s.part_key cross join q;

with q as (
  select id from public.academic_questions where slug='mat-qbv4-ols-sampling-properties-001'
), parts as (
  select p.id,p.part_key from public.academic_question_parts p join q on p.question_id=q.id
), r(part_key,criterion_key,criterion_type,criterion,marks,required,sort_order) as (values
('a','a1','derivation','Derives $\hat\beta-\beta=(X^\top X)^{-1}X^\top\varepsilon$.',2::numeric,true,10),
('a','a2','assumption','Uses conditional mean zero and explicitly states homoskedasticity is unnecessary for unbiasedness.',2::numeric,true,20),
('a','a3','derivation','Derives $\sigma^2(X^\top X)^{-1}$ correctly.',2::numeric,true,30),
('b','b1','derivation','Obtains $DX=0$ from the linear-unbiasedness restriction.',2::numeric,true,10),
('b','b2','derivation','Shows covariance cross terms vanish and obtains $\sigma^2DD^\top$.',3::numeric,true,20),
('b','b3','interpretation','Interprets BLUE with the correct estimator class and matrix ordering.',2::numeric,true,30),
('c','c1','derivation','Derives the heteroskedastic covariance matrix.',3::numeric,true,10),
('c','c2','assumption','Separates mean exogeneity from covariance assumptions.',1::numeric,true,20),
('c','c3','interpretation','Explains sandwich covariance and the endogeneity boundary.',3::numeric,true,30),
('d','d1','code','Provides reproducible repeated-sampling code with correct OLS computation.',2::numeric,true,10),
('d','d2','diagnostic','Compares empirical and analytic covariance and includes an explicit diagnostic.',2::numeric,true,20),
('d','d3','interpretation','Explains Monte Carlo convergence.',1::numeric,true,30),
('e','e1','assumption','States suitable LLN/CLT, moment and nonsingularity assumptions.',1::numeric,true,10),
('e','e2','derivation','Obtains $Q^{-1}SQ^{-1}$.',2::numeric,true,20),
('e','e3','research_judgement','Explains endogeneity and distinguishes unbiasedness, consistency, asymptotic normality and efficiency.',2::numeric,true,30)
)
insert into public.academic_question_rubric_criteria(question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order)
select q.id,p.id,r.criterion_key,r.criterion_type,r.criterion,r.marks,r.required,r.sort_order
from r join parts p on p.part_key=r.part_key cross join q;

commit;
