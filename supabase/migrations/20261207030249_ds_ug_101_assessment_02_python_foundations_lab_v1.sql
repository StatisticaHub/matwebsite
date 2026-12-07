begin;

do $pre$
declare a uuid; n integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and sort_order=20
   and marks=50
   and estimated_minutes=120
   and lifecycle_status='draft';

 if a is null then
   raise exception 'DS Assessment 02 Python Foundations Lab container not found';
 end if;

 select count(*) into n
 from public.academic_questions
 where slug like 'ds-ug-101-assessment-python-lab-q%';

 if n<>0 then
   raise exception 'DS Assessment 02 question namespace is not empty';
 end if;

 select count(*) into n
 from public.academic_course_assessment_questions
 where assessment_id=a;

 if n<>0 then
   raise exception 'DS Assessment 02 already contains mapped questions';
 end if;
end;
$pre$;


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-python-lab-q01','Python sequence semantics','Create values=[3,6,9,12], extract the middle two values using slicing, then change the first element of values to 100. Explain whether changing values afterwards changes the slice.','extended_response',
 2,'apply',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original Python foundations laboratory item. Human review required before publication.',
 'Draft Python lab item. Review runtime correctness, API assumptions, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q01'),
 'Identify the data structure, function contract or vectorised operation required before writing the implementation.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q01'),
 'Test the smallest representative example and inspect both the value and the type or structure of the result.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q01'),
 'Use values[1:3] to obtain [6,9]. Standard list slicing creates a new list, so later mutation of values does not automatically alter the slice.',
 'Canonical answer: Use values[1:3] to obtain [6,9]. Standard list slicing creates a new list, so later mutation of values does not automatically alter the slice. Equivalent correct Python implementations should receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct Python semantics, appropriate boundary handling and clear explanation.',
 'Common errors include incorrect slicing boundaries, accidental aliasing assumptions, unnecessary loops, incorrect branch ordering, missing validation or wrong grouping.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q01'),
 'Python Foundations Lab',true,6,10);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-python-lab-q02','Dictionary aggregation','Given groups=["A","B","A","C","B","A"], write Python code using a dictionary to count occurrences of each group without collections.Counter.','extended_response',
 2,'apply',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original Python foundations laboratory item. Human review required before publication.',
 'Draft Python lab item. Review runtime correctness, API assumptions, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q02'),
 'Identify the data structure, function contract or vectorised operation required before writing the implementation.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q02'),
 'Test the smallest representative example and inspect both the value and the type or structure of the result.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q02'),
 'Iterate through groups and assign counts[g]=counts.get(g,0)+1. Final counts are A=3, B=2, C=1.',
 'Canonical answer: Iterate through groups and assign counts[g]=counts.get(g,0)+1. Final counts are A=3, B=2, C=1. Equivalent correct Python implementations should receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct Python semantics, appropriate boundary handling and clear explanation.',
 'Common errors include incorrect slicing boundaries, accidental aliasing assumptions, unnecessary loops, incorrect branch ordering, missing validation or wrong grouping.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q02'),
 'Python Foundations Lab',true,6,20);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-python-lab-q03','NumPy vectorised centring','Create a NumPy array containing 2,4,6,8 and compute centred values by subtracting the mean without an explicit Python loop.','extended_response',
 2,'apply',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original Python foundations laboratory item. Human review required before publication.',
 'Draft Python lab item. Review runtime correctness, API assumptions, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q03'),
 'Identify the data structure, function contract or vectorised operation required before writing the implementation.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q03'),
 'Test the smallest representative example and inspect both the value and the type or structure of the result.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q03'),
 'Create np.array([2,4,6,8]) and compute x-x.mean(). The mean is 5 and centred values are [-3,-1,1,3].',
 'Canonical answer: Create np.array([2,4,6,8]) and compute x-x.mean(). The mean is 5 and centred values are [-3,-1,1,3]. Equivalent correct Python implementations should receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct Python semantics, appropriate boundary handling and clear explanation.',
 'Common errors include incorrect slicing boundaries, accidental aliasing assumptions, unnecessary loops, incorrect branch ordering, missing validation or wrong grouping.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q03'),
 'Python Foundations Lab',true,6,30);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-python-lab-q04','Boolean masks','Using NumPy, select values strictly greater than 5 from [1,7,3,10,5] and compute their mean.','extended_response',
 2,'apply',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original Python foundations laboratory item. Human review required before publication.',
 'Draft Python lab item. Review runtime correctness, API assumptions, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q04'),
 'Identify the data structure, function contract or vectorised operation required before writing the implementation.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q04'),
 'Test the smallest representative example and inspect both the value and the type or structure of the result.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q04'),
 'The mask x>5 selects 7 and 10. Their mean is 8.5.',
 'Canonical answer: The mask x>5 selects 7 and 10. Their mean is 8.5. Equivalent correct Python implementations should receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct Python semantics, appropriate boundary handling and clear explanation.',
 'Common errors include incorrect slicing boundaries, accidental aliasing assumptions, unnecessary loops, incorrect branch ordering, missing validation or wrong grouping.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q04'),
 'Python Foundations Lab',true,6,40);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-python-lab-q05','Conditional function','Write classify_score(score) returning fail for scores below 50, pass for 50 to 69 inclusive, and distinction for 70 or above.','extended_response',
 3,'analyse',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original Python foundations laboratory item. Human review required before publication.',
 'Draft Python lab item. Review runtime correctness, API assumptions, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q05'),
 'Identify the data structure, function contract or vectorised operation required before writing the implementation.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q05'),
 'Test the smallest representative example and inspect both the value and the type or structure of the result.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q05'),
 'Use if score<50, elif score<70, else. Correct boundary ordering is essential.',
 'Canonical answer: Use if score<50, elif score<70, else. Correct boundary ordering is essential. Equivalent correct Python implementations should receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct Python semantics, appropriate boundary handling and clear explanation.',
 'Common errors include incorrect slicing boundaries, accidental aliasing assumptions, unnecessary loops, incorrect branch ordering, missing validation or wrong grouping.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q05'),
 'Python Foundations Lab',true,6,50);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-python-lab-q06','Safe while loop','Starting with x=1, repeatedly double x using a while loop until x>=100. State the produced sequence and explain termination.','extended_response',
 3,'analyse',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original Python foundations laboratory item. Human review required before publication.',
 'Draft Python lab item. Review runtime correctness, API assumptions, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q06'),
 'Identify the data structure, function contract or vectorised operation required before writing the implementation.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q06'),
 'Test the smallest representative example and inspect both the value and the type or structure of the result.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q06'),
 'The updated values are 2,4,8,16,32,64,128. The loop terminates because the positive value doubles until the condition x<100 is false.',
 'Canonical answer: The updated values are 2,4,8,16,32,64,128. The loop terminates because the positive value doubles until the condition x<100 is false. Equivalent correct Python implementations should receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct Python semantics, appropriate boundary handling and clear explanation.',
 'Common errors include incorrect slicing boundaries, accidental aliasing assumptions, unnecessary loops, incorrect branch ordering, missing validation or wrong grouping.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q06'),
 'Python Foundations Lab',true,6,60);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-python-lab-q07','pandas DataFrame workflow','Create a DataFrame with group A,A,B,B and score 70,90,60,80. Add a passed column using threshold 70 and calculate mean score by group.','extended_response',
 3,'analyse',
 15,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original Python foundations laboratory item. Human review required before publication.',
 'Draft Python lab item. Review runtime correctness, API assumptions, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q07'),
 'Identify the data structure, function contract or vectorised operation required before writing the implementation.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q07'),
 'Test the smallest representative example and inspect both the value and the type or structure of the result.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q07'),
 'passed is True,True,False,True. Mean score is A=80 and B=70.',
 'Canonical answer: passed is True,True,False,True. Mean score is A=80 and B=70. Equivalent correct Python implementations should receive full credit when they preserve the required semantics.',
 'Award up to 7 marks for correct implementation, correct Python semantics, appropriate boundary handling and clear explanation.',
 'Common errors include incorrect slicing boundaries, accidental aliasing assumptions, unnecessary loops, incorrect branch ordering, missing validation or wrong grouping.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q07'),
 'Python Foundations Lab',true,7,70);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-python-lab-q08','Python validation function','Write a function accepting a list of ages, raising ValueError if it is empty or any age is outside 0 to 120, otherwise returning the mean.','extended_response',
 3,'analyse',
 15,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original Python foundations laboratory item. Human review required before publication.',
 'Draft Python lab item. Review runtime correctness, API assumptions, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q08'),
 'Identify the data structure, function contract or vectorised operation required before writing the implementation.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q08'),
 'Test the smallest representative example and inspect both the value and the type or structure of the result.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q08'),
 'Check empty input first, then reject any age below 0 or above 120. Return sum(ages)/len(ages) after successful validation.',
 'Canonical answer: Check empty input first, then reject any age below 0 or above 120. Return sum(ages)/len(ages) after successful validation. Equivalent correct Python implementations should receive full credit when they preserve the required semantics.',
 'Award up to 7 marks for correct implementation, correct Python semantics, appropriate boundary handling and clear explanation.',
 'Common errors include incorrect slicing boundaries, accidental aliasing assumptions, unnecessary loops, incorrect branch ordering, missing validation or wrong grouping.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-python-lab-q08'),
 'Python Foundations Lab',true,7,80);


do $verify$
declare a uuid; nq integer; nh integer; ns integer; nm numeric;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=20;

 select count(*),coalesce(sum(marks_override),0)
 into nq,nm
 from public.academic_course_assessment_questions
 where assessment_id=a;

 select count(*) into nh
 from public.academic_question_hints h
 join public.academic_questions q on q.id=h.question_id
 where q.slug like 'ds-ug-101-assessment-python-lab-q%';

 select count(*) into ns
 from public.academic_question_solutions s
 join public.academic_questions q on q.id=s.question_id
 where q.slug like 'ds-ug-101-assessment-python-lab-q%';

 if nq<>8 or nm<>50 or nh<>16 or ns<>8 then
   raise exception 'DS Assessment 02 verification failed';
 end if;
end;
$verify$;

commit;
