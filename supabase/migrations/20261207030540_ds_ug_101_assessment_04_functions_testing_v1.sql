begin;

do $pre$
declare a uuid; n integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and sort_order=40
   and marks=60
   and estimated_minutes=150
   and lifecycle_status='draft';

 if a is null then
   raise exception 'DS Assessment 04 Functions and Testing container not found';
 end if;

 select count(*) into n
 from public.academic_questions
 where slug like 'ds-ug-101-assessment-functions-testing-q%';

 if n<>0 then
   raise exception 'DS Assessment 04 question namespace is not empty';
 end if;

 select count(*) into n
 from public.academic_course_assessment_questions
 where assessment_id=a;

 if n<>0 then
   raise exception 'DS Assessment 04 already contains mapped questions';
 end if;
end;
$pre$;


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-functions-testing-q01','Pure functions and side effects','Define a pure function and a side effect. Refactor a function that computes a mean and also writes the result into a global variable so that the computation becomes easier to test.','extended_response',
 3,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original functions and testing assignment item. Human review required before publication.',
 'Draft functions/testing item. Review programming correctness, testing logic, difficulty, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q01'),
 'Identify the function contract, state dependency, invariant or failure mode before proposing an implementation or test.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q01'),
 'Separate normal behaviour, boundary behaviour and failure behaviour. Ask what should be observable from outside the function.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q01'),
 'A pure function returns a result determined by its inputs and does not modify external state. Return the mean explicitly and perform any global storage outside the function.',
 'Canonical answer: A pure function returns a result determined by its inputs and does not modify external state. Return the mean explicitly and perform any global storage outside the function. Alternative designs receive full credit when they preserve the required function contract and testing semantics.',
 'Award up to 7 marks for correct reasoning, appropriate program design, explicit failure behaviour, effective testing strategy and clear explanation.',
 'Common errors include testing implementation details instead of behaviour, swallowing exceptions, confusing assertions with input validation, ignoring mutable state or duplicating validation logic.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q01'),
 'Functions & Testing Assignment',true,7,10);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-functions-testing-q02','Scope reasoning','Explain the output of x=100 followed by a function f() that defines local x=5 and returns x. Why does calling f() not change the global x?','extended_response',
 3,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original functions and testing assignment item. Human review required before publication.',
 'Draft functions/testing item. Review programming correctness, testing logic, difficulty, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q02'),
 'Identify the function contract, state dependency, invariant or failure mode before proposing an implementation or test.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q02'),
 'Separate normal behaviour, boundary behaviour and failure behaviour. Ask what should be observable from outside the function.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q02'),
 'The function returns local x=5. The global binding remains 100 because assignment inside the function creates a local binding unless explicitly declared otherwise.',
 'Canonical answer: The function returns local x=5. The global binding remains 100 because assignment inside the function creates a local binding unless explicitly declared otherwise. Alternative designs receive full credit when they preserve the required function contract and testing semantics.',
 'Award up to 7 marks for correct reasoning, appropriate program design, explicit failure behaviour, effective testing strategy and clear explanation.',
 'Common errors include testing implementation details instead of behaviour, swallowing exceptions, confusing assertions with input validation, ignoring mutable state or duplicating validation logic.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q02'),
 'Functions & Testing Assignment',true,7,20);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-functions-testing-q03','Mutable default arguments','Explain the problem with a Python function defined as add_item(x, items=[]). Show a safer implementation strategy.','extended_response',
 3,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original functions and testing assignment item. Human review required before publication.',
 'Draft functions/testing item. Review programming correctness, testing logic, difficulty, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q03'),
 'Identify the function contract, state dependency, invariant or failure mode before proposing an implementation or test.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q03'),
 'Separate normal behaviour, boundary behaviour and failure behaviour. Ask what should be observable from outside the function.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q03'),
 'The same list object is reused across calls. Use items=None and create a new list inside the function when items is None.',
 'Canonical answer: The same list object is reused across calls. Use items=None and create a new list inside the function when items is None. Alternative designs receive full credit when they preserve the required function contract and testing semantics.',
 'Award up to 7 marks for correct reasoning, appropriate program design, explicit failure behaviour, effective testing strategy and clear explanation.',
 'Common errors include testing implementation details instead of behaviour, swallowing exceptions, confusing assertions with input validation, ignoring mutable state or duplicating validation logic.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q03'),
 'Functions & Testing Assignment',true,7,30);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-functions-testing-q04','Exception specificity','Why is except Exception: pass usually poor error handling? Describe a better strategy for a function that converts user text to a float.','extended_response',
 3,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original functions and testing assignment item. Human review required before publication.',
 'Draft functions/testing item. Review programming correctness, testing logic, difficulty, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q04'),
 'Identify the function contract, state dependency, invariant or failure mode before proposing an implementation or test.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q04'),
 'Separate normal behaviour, boundary behaviour and failure behaviour. Ask what should be observable from outside the function.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q04'),
 'It hides unrelated defects and removes diagnostic information. Catch ValueError specifically and provide a meaningful failure message or re-raise appropriately.',
 'Canonical answer: It hides unrelated defects and removes diagnostic information. Catch ValueError specifically and provide a meaningful failure message or re-raise appropriately. Alternative designs receive full credit when they preserve the required function contract and testing semantics.',
 'Award up to 7 marks for correct reasoning, appropriate program design, explicit failure behaviour, effective testing strategy and clear explanation.',
 'Common errors include testing implementation details instead of behaviour, swallowing exceptions, confusing assertions with input validation, ignoring mutable state or duplicating validation logic.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q04'),
 'Functions & Testing Assignment',true,7,40);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-functions-testing-q05','Assertions versus validation','Explain when an assertion is appropriate and when explicit validation with a raised exception is more appropriate.','extended_response',
 4,'evaluate',
 19,8,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original functions and testing assignment item. Human review required before publication.',
 'Draft functions/testing item. Review programming correctness, testing logic, difficulty, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q05'),
 'Identify the function contract, state dependency, invariant or failure mode before proposing an implementation or test.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q05'),
 'Separate normal behaviour, boundary behaviour and failure behaviour. Ask what should be observable from outside the function.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q05'),
 'Assertions are suitable for internal invariants and developer assumptions. External or user input should be validated explicitly with stable error behaviour.',
 'Canonical answer: Assertions are suitable for internal invariants and developer assumptions. External or user input should be validated explicitly with stable error behaviour. Alternative designs receive full credit when they preserve the required function contract and testing semantics.',
 'Award up to 8 marks for correct reasoning, appropriate program design, explicit failure behaviour, effective testing strategy and clear explanation.',
 'Common errors include testing implementation details instead of behaviour, swallowing exceptions, confusing assertions with input validation, ignoring mutable state or duplicating validation logic.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q05'),
 'Functions & Testing Assignment',true,8,50);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-functions-testing-q06','Python unit-test design','A function safe_probability(p) returns p when p lies in [0,1] and raises ValueError otherwise. Design four tests covering normal, boundary and invalid behaviour.','extended_response',
 4,'evaluate',
 19,8,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original functions and testing assignment item. Human review required before publication.',
 'Draft functions/testing item. Review programming correctness, testing logic, difficulty, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q06'),
 'Identify the function contract, state dependency, invariant or failure mode before proposing an implementation or test.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q06'),
 'Separate normal behaviour, boundary behaviour and failure behaviour. Ask what should be observable from outside the function.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q06'),
 'Test an ordinary value such as 0.4, both boundaries 0 and 1, and invalid values such as -0.1 or 1.1 expecting ValueError.',
 'Canonical answer: Test an ordinary value such as 0.4, both boundaries 0 and 1, and invalid values such as -0.1 or 1.1 expecting ValueError. Alternative designs receive full credit when they preserve the required function contract and testing semantics.',
 'Award up to 8 marks for correct reasoning, appropriate program design, explicit failure behaviour, effective testing strategy and clear explanation.',
 'Common errors include testing implementation details instead of behaviour, swallowing exceptions, confusing assertions with input validation, ignoring mutable state or duplicating validation logic.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q06'),
 'Functions & Testing Assignment',true,8,60);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-functions-testing-q07','R property testing','An R function centres a numeric vector by subtracting its mean. Give two useful mathematical properties that can be tested instead of relying only on one hard-coded example.','extended_response',
 4,'evaluate',
 20,8,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original functions and testing assignment item. Human review required before publication.',
 'Draft functions/testing item. Review programming correctness, testing logic, difficulty, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q07'),
 'Identify the function contract, state dependency, invariant or failure mode before proposing an implementation or test.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q07'),
 'Separate normal behaviour, boundary behaviour and failure behaviour. Ask what should be observable from outside the function.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q07'),
 'Check that output length equals input length and that the mean of the centred result is approximately zero within numerical tolerance.',
 'Canonical answer: Check that output length equals input length and that the mean of the centred result is approximately zero within numerical tolerance. Alternative designs receive full credit when they preserve the required function contract and testing semantics.',
 'Award up to 8 marks for correct reasoning, appropriate program design, explicit failure behaviour, effective testing strategy and clear explanation.',
 'Common errors include testing implementation details instead of behaviour, swallowing exceptions, confusing assertions with input validation, ignoring mutable state or duplicating validation logic.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q07'),
 'Functions & Testing Assignment',true,8,70);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-functions-testing-q08','Refactoring duplicated validation','Two functions independently repeat the same score-range validation. Show how to refactor this logic and explain the maintenance benefit.','extended_response',
 4,'evaluate',
 20,8,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original functions and testing assignment item. Human review required before publication.',
 'Draft functions/testing item. Review programming correctness, testing logic, difficulty, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q08'),
 'Identify the function contract, state dependency, invariant or failure mode before proposing an implementation or test.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q08'),
 'Separate normal behaviour, boundary behaviour and failure behaviour. Ask what should be observable from outside the function.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q08'),
 'Extract a shared validate_scores function and call it from both functions. This creates one source of truth and reduces inconsistent future changes.',
 'Canonical answer: Extract a shared validate_scores function and call it from both functions. This creates one source of truth and reduces inconsistent future changes. Alternative designs receive full credit when they preserve the required function contract and testing semantics.',
 'Award up to 8 marks for correct reasoning, appropriate program design, explicit failure behaviour, effective testing strategy and clear explanation.',
 'Common errors include testing implementation details instead of behaviour, swallowing exceptions, confusing assertions with input validation, ignoring mutable state or duplicating validation logic.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-functions-testing-q08'),
 'Functions & Testing Assignment',true,8,80);


do $verify$
declare a uuid; nq integer; nh integer; ns integer; nm numeric; nt integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=40;

 select
   count(*),
   coalesce(sum(marks_override),0)
 into nq,nm
 from public.academic_course_assessment_questions
 where assessment_id=a;

 select coalesce(sum(q.estimated_minutes),0)
 into nt
 from public.academic_course_assessment_questions aq
 join public.academic_questions q on q.id=aq.question_id
 where aq.assessment_id=a;

 select count(*) into nh
 from public.academic_question_hints h
 join public.academic_questions q on q.id=h.question_id
 where q.slug like 'ds-ug-101-assessment-functions-testing-q%';

 select count(*) into ns
 from public.academic_question_solutions s
 join public.academic_questions q on q.id=s.question_id
 where q.slug like 'ds-ug-101-assessment-functions-testing-q%';

 if nq<>8 or nm<>60 or nt<>150 or nh<>16 or ns<>8 then
   raise exception 'DS Assessment 04 verification failed';
 end if;
end;
$verify$;

commit;
