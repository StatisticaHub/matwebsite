begin;

do $pre$
declare a uuid; n integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and sort_order=50
   and marks=100
   and estimated_minutes=120
   and lifecycle_status='draft';

 if a is null then
   raise exception 'DS Assessment 05 Midterm container not found';
 end if;

 select count(*) into n
 from public.academic_questions
 where slug like 'ds-ug-101-assessment-midterm-q%';

 if n<>0 then
   raise exception 'DS Assessment 05 question namespace is not empty';
 end if;

 select count(*) into n
 from public.academic_course_assessment_questions
 where assessment_id=a;

 if n<>0 then
   raise exception 'DS Assessment 05 already contains mapped questions';
 end if;
end;
$pre$;


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q01','Data-structure translation','Compare a Python list, NumPy array, R list and R atomic vector. For each, state one important structural property and one appropriate data-science use.','extended_response',
 3,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q01'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q01'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q01'),
 'Python lists are ordered and can be heterogeneous; NumPy arrays are homogeneous and support vectorised numerical operations; R lists can contain heterogeneous objects; R atomic vectors are homogeneous and are fundamental for vectorised analysis.',
 'Canonical answer: Python lists are ordered and can be heterogeneous; NumPy arrays are homogeneous and support vectorised numerical operations; R lists can contain heterogeneous objects; R atomic vectors are homogeneous and are fundamental for vectorised analysis. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q01'),
 'Midterm Examination',true,10,10);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q02','Aliasing and copying','Explain what happens after a=[1,2,3], b=a, b[0]=99. State the final value of a and show one way to make an independent shallow copy.','extended_response',
 3,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q02'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q02'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q02'),
 'a becomes [99,2,3] because both names refer to the same list. Use a.copy() or list(a) to create a shallow copy.',
 'Canonical answer: a becomes [99,2,3] because both names refer to the same list. Use a.copy() or list(a) to create a shallow copy. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q02'),
 'Midterm Examination',true,10,20);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q03','Conditional ordering','A classification program checks score>=50 before checking score>=70 and returns immediately from each branch. Explain the resulting bug and correct the logic.','extended_response',
 3,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q03'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q03'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q03'),
 'Scores of 70 or above also satisfy score>=50, so they are incorrectly captured by the pass branch. Check score>=70 first, then score>=50.',
 'Canonical answer: Scores of 70 or above also satisfy score>=50, so they are incorrectly captured by the pass branch. Check score>=70 first, then score>=50. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q03'),
 'Midterm Examination',true,10,30);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q04','Loop versus vectorisation','Explain when vectorisation is preferable to an explicit loop and give one situation where an explicit loop may be clearer.','extended_response',
 3,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q04'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q04'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q04'),
 'Vectorisation is concise and often efficient for element-wise array operations. A loop can be clearer for sequential state updates, early stopping or complex control flow.',
 'Canonical answer: Vectorisation is concise and often efficient for element-wise array operations. A loop can be clearer for sequential state updates, early stopping or complex control flow. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q04'),
 'Midterm Examination',true,10,40);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q05','Function contracts','Design a function contract for standardising a numeric vector. State its input, output, assumptions and behaviour when the standard deviation is zero.','extended_response',
 3,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q05'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q05'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q05'),
 'The function accepts numeric values and returns a vector of equal length with values centred and scaled. Missingness rules should be explicit. Zero standard deviation should have defined handling, commonly an informative error.',
 'Canonical answer: The function accepts numeric values and returns a vector of equal length with values centred and scaled. Missingness rules should be explicit. Zero standard deviation should have defined handling, commonly an informative error. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q05'),
 'Midterm Examination',true,10,50);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q06','pandas selection semantics','Explain the difference between .loc and .iloc. Give an example where confusing labels with positions could return the wrong observations.','extended_response',
 4,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q06'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q06'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q06'),
 '.loc selects by labels and .iloc by integer position. With a nonconsecutive or custom index, integer labels need not equal physical row positions.',
 'Canonical answer: .loc selects by labels and .iloc by integer position. With a nonconsecutive or custom index, integer labels need not equal physical row positions. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q06'),
 'Midterm Examination',true,10,60);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q07','Missing-data reasoning','Explain why dropping every row that contains any missing value can change the target population of an analysis. Distinguish technical cleaning from analytical justification.','extended_response',
 4,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q07'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q07'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q07'),
 'Complete-case deletion can disproportionately remove particular participants or observations and alter the analysed population. Missing-data decisions require assumptions and substantive justification, not only technical convenience.',
 'Canonical answer: Complete-case deletion can disproportionately remove particular participants or observations and alter the analysed population. Missing-data decisions require assumptions and substantive justification, not only technical convenience. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q07'),
 'Midterm Examination',true,10,70);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q08','Delimited-file parsing','A participant ID column contains 0012, 0031 and 1040. Explain why automatic numeric parsing is undesirable and how the values should be preserved.','extended_response',
 4,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q08'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q08'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q08'),
 'Numeric parsing removes leading zeros and changes identifier representation. Read the field explicitly as a string or character column.',
 'Canonical answer: Numeric parsing removes leading zeros and changes identifier representation. Read the field explicitly as a string or character column. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q08'),
 'Midterm Examination',true,10,80);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q09','Testing and reproducibility','Explain the different roles of unit tests, environment specifications and version control in a reproducible analytical project. Why is none sufficient alone?','extended_response',
 4,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q09'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q09'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q09'),
 'Unit tests protect behaviour, environment specifications control software dependencies, and version control records source history. A reproducible project needs all relevant dimensions.',
 'Canonical answer: Unit tests protect behaviour, environment specifications control software dependencies, and version control records source history. A reproducible project needs all relevant dimensions. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q09'),
 'Midterm Examination',true,10,90);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-midterm-q10','Notebook hidden state','Describe one failure caused by out-of-order notebook execution and give a procedure for detecting it before publication.','extended_response',
 4,'analyse',
 12,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original midterm examination item. Human review required before publication.',
 'Draft midterm item. Review programming semantics, scope, mark allocation, difficulty and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q10'),
 'Identify the core semantic distinction being assessed before constructing the final answer.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q10'),
 'Use a concrete counterexample, execution trace or minimal dataset to verify your reasoning before generalising.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q10'),
 'A later cell may depend on an object created interactively in a cell that is now later in the notebook or has been removed. Restart the kernel and run all cells in intended order.',
 'Canonical answer: A later cell may depend on an object created interactively in a cell that is now later in the notebook or has been removed. Restart the kernel and run all cells in intended order. Equivalent technically correct explanations should receive full credit when the relevant computational semantics are made explicit.',
 'Award up to 10 marks for correctness, depth of reasoning, precise terminology, appropriate examples and recognition of important failure modes.',
 'Common errors include superficial syntax comparison, ignoring mutability or indexing semantics, treating technical convenience as analytical justification, and confusing reproducibility with source-code availability alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-midterm-q10'),
 'Midterm Examination',true,10,100);


do $verify$
declare a uuid; nq integer; nh integer; ns integer; nm numeric; nt integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=50;

 select count(*),coalesce(sum(marks_override),0)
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
 where q.slug like 'ds-ug-101-assessment-midterm-q%';

 select count(*) into ns
 from public.academic_question_solutions s
 join public.academic_questions q on q.id=s.question_id
 where q.slug like 'ds-ug-101-assessment-midterm-q%';

 if nq<>10 or nm<>100 or nt<>120 or nh<>20 or ns<>10 then
   raise exception 'DS Assessment 05 verification failed';
 end if;
end;
$verify$;

commit;
