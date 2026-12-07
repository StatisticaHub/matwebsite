begin;

do $pre$
declare a uuid; n integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and sort_order=10
   and marks=40
   and estimated_minutes=45
   and lifecycle_status='draft';

 if a is null then
   raise exception 'DS diagnostic assessment container not found';
 end if;

 select count(*) into n
 from public.academic_questions
 where slug like 'ds-ug-101-assessment-diag-q%';

 if n<>0 then
   raise exception 'DS diagnostic namespace is not empty';
 end if;

 select count(*) into n
 from public.academic_course_assessment_questions
 where assessment_id=a;

 if n<>0 then
   raise exception 'DS diagnostic assessment already has mapped questions';
 end if;
end;
$pre$;


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q01','Variables and assignment','Given x=4; y=x+3; x=10, state final x and y and explain why y does not change.','short_answer',2,'apply',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 2,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q01'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q01'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q01'),
 'x=10 and y=7. y was evaluated before x was rebound.',
 'Canonical answer: x=10 and y=7. y was evaluated before x was rebound. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q01'),
 'Diagnostic',true,4,10);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q02','Python and R indexing','For values 10,20,30,40, give the expression retrieving 30 in Python and R.','short_answer',2,'apply',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 2,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q02'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q02'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q02'),
 'Python uses x[2]; R uses x[3]. Python is zero-based and R is normally one-based.',
 'Canonical answer: Python uses x[2]; R uses x[3]. Python is zero-based and R is normally one-based. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q02'),
 'Diagnostic',true,4,20);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q03','Boolean boundaries','Write a condition that is true when score is between 70 and 100 inclusive in Python and R.','short_answer',2,'apply',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 2,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q03'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q03'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q03'),
 'Python: score >= 70 and score <= 100. R scalar logic: score >= 70 && score <= 100.',
 'Canonical answer: Python: score >= 70 and score <= 100. R scalar logic: score >= 70 && score <= 100. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q03'),
 'Diagnostic',true,4,30);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q04','Loop tracing','Trace total=0 followed by adding 2,4,6 in a loop. Give intermediate and final totals.','short_answer',2,'apply',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 2,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q04'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q04'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q04'),
 'Totals are 2, 6 and 12; final total is 12.',
 'Canonical answer: Totals are 2, 6 and 12; final total is 12. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q04'),
 'Diagnostic',true,4,40);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q05','Return versus print','Explain the difference between printing a value and returning it from a function.','extended_response',2,'apply',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 2,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q05'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q05'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q05'),
 'Printing is a side effect. Returning provides a reusable value to the calling program.',
 'Canonical answer: Printing is a side effect. Returning provides a reusable value to the calling program. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q05'),
 'Diagnostic',true,4,50);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q06','Observational unit','A table has patient_id, visit_date and weight_kg with one row per clinic visit. What is the observational unit?','extended_response',3,'analyse',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q06'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q06'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q06'),
 'One clinic visit. A patient may occur in several rows.',
 'Canonical answer: One clinic visit. A patient may occur in several rows. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q06'),
 'Diagnostic',true,4,60);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q07','Missing versus zero','Explain why a missing value is not equivalent to zero and give one example.','short_answer',3,'analyse',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q07'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q07'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q07'),
 'Missing means unknown or unavailable; zero is an observed value. Missing blood pressure is not blood pressure zero.',
 'Canonical answer: Missing means unknown or unavailable; zero is an observed value. Missing blood pressure is not blood pressure zero. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q07'),
 'Diagnostic',true,4,70);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q08','Portable paths','Explain why /Users/alex/Desktop/project/data.csv is unsuitable for a shared project and give a better path.','short_answer',3,'analyse',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q08'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q08'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q08'),
 'It is machine-specific. A project-relative path such as data/raw/data.csv is portable.',
 'Canonical answer: It is machine-specific. A project-relative path such as data/raw/data.csv is portable. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q08'),
 'Diagnostic',true,4,80);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q09','Testing boundaries','Give ordinary, boundary and invalid tests for a probability that must lie in [0,1].','short_answer',3,'analyse',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q09'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q09'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q09'),
 'For example 0.4, 0 or 1, and -0.1 or 1.1.',
 'Canonical answer: For example 0.4, 0 or 1, and -0.1 or 1.1. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q09'),
 'Diagnostic',true,4,90);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-diag-q10','Notebook reproducibility','Give two reasons a notebook may fail after kernel restart and one reproducibility check.','extended_response',3,'analyse',
 4,4,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Human academic review required before publication.',
 'Draft diagnostic item. Review programming accuracy, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q10'),
 'Identify the exact computational behaviour, state, structure or boundary being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q10'),
 'Trace a minimal example explicitly and check indexing, state, types and boundary conditions.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q10'),
 'Hidden state, out-of-order execution, undeclared dependencies or paths. Restart and run all from fresh state.',
 'Canonical answer: Hidden state, out-of-order execution, undeclared dependencies or paths. Restart and run all from fresh state. Equivalent implementations receive full credit when computational semantics are preserved.',
 'Award up to 4 marks for correctness, reasoning, relevant boundary/state handling and clarity.',
 'Common errors include incorrect indexing, hidden-state assumptions, boundary errors or unexplained code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-diag-q10'),
 'Diagnostic',true,4,100);


do $verify$
declare a uuid; nq integer; nh integer; ns integer; nm numeric;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=10;

 select count(*),coalesce(sum(marks_override),0)
 into nq,nm
 from public.academic_course_assessment_questions
 where assessment_id=a;

 select count(*) into nh
 from public.academic_question_hints h
 join public.academic_questions q on q.id=h.question_id
 where q.slug like 'ds-ug-101-assessment-diag-q%';

 select count(*) into ns
 from public.academic_question_solutions s
 join public.academic_questions q on q.id=s.question_id
 where q.slug like 'ds-ug-101-assessment-diag-q%';

 if nq<>10 or nm<>40 or nh<>20 or ns<>10 then
   raise exception 'DS diagnostic verification failed';
 end if;
end;
$verify$;

commit;
