begin;

do $pre$
declare a uuid; n integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and sort_order=30
   and marks=50
   and estimated_minutes=120
   and lifecycle_status='draft';

 if a is null then
   raise exception 'DS Assessment 03 R Foundations Lab container not found';
 end if;

 select count(*) into n
 from public.academic_questions
 where slug like 'ds-ug-101-assessment-r-lab-q%';

 if n<>0 then
   raise exception 'DS Assessment 03 question namespace is not empty';
 end if;

 select count(*) into n
 from public.academic_course_assessment_questions
 where assessment_id=a;

 if n<>0 then
   raise exception 'DS Assessment 03 already contains mapped questions';
 end if;
end;
$pre$;


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-r-lab-q01','R vector coercion','Create x <- c(1,2,"3"). Use typeof(x) and explain why the result occurs. Then convert the values deliberately to numeric.','extended_response',
 2,'apply',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original R foundations laboratory item. Human review required before publication.',
 'Draft R lab item. Review runtime correctness, R semantics, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q01'),
 'Identify the R object type and the exact indexing, grouping or control-flow behaviour being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q01'),
 'Run or trace the smallest example and inspect both the resulting value and its structure or type.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q01'),
 'The vector is character because an atomic vector is homogeneous and numeric values are coerced to character. as.numeric(x) returns 1,2,3.',
 'Canonical answer: The vector is character because an atomic vector is homogeneous and numeric values are coerced to character. as.numeric(x) returns 1,2,3. Equivalent correct R implementations receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct R semantics, boundary handling and clear reasoning.',
 'Common errors include confusing list extraction with subsetting, coercion mistakes, incorrect indexing, missing validation, wrong grouping or failure to control random state.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q01'),
 'R Foundations Lab',true,6,10);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-r-lab-q02','Logical indexing','Given x <- c(3,8,2,11,5), write R code returning only values greater than 5 and compute their mean.','extended_response',
 2,'apply',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original R foundations laboratory item. Human review required before publication.',
 'Draft R lab item. Review runtime correctness, R semantics, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q02'),
 'Identify the R object type and the exact indexing, grouping or control-flow behaviour being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q02'),
 'Run or trace the smallest example and inspect both the resulting value and its structure or type.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q02'),
 'x[x > 5] returns 8 and 11. Their mean is 9.5.',
 'Canonical answer: x[x > 5] returns 8 and 11. Their mean is 9.5. Equivalent correct R implementations receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct R semantics, boundary handling and clear reasoning.',
 'Common errors include confusing list extraction with subsetting, coercion mistakes, incorrect indexing, missing validation, wrong grouping or failure to control random state.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q02'),
 'R Foundations Lab',true,6,20);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-r-lab-q03','List extraction','Create person <- list(id="A12", age=28, scores=c(70,82)). Show two ways to extract age as a scalar value and explain why person["age"] differs.','extended_response',
 2,'apply',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original R foundations laboratory item. Human review required before publication.',
 'Draft R lab item. Review runtime correctness, R semantics, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q03'),
 'Identify the R object type and the exact indexing, grouping or control-flow behaviour being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q03'),
 'Run or trace the smallest example and inspect both the resulting value and its structure or type.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q03'),
 'person$age and person[["age"]] return the contained value. person["age"] returns a one-element sub-list.',
 'Canonical answer: person$age and person[["age"]] return the contained value. person["age"] returns a one-element sub-list. Equivalent correct R implementations receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct R semantics, boundary handling and clear reasoning.',
 'Common errors include confusing list extraction with subsetting, coercion mistakes, incorrect indexing, missing validation, wrong grouping or failure to control random state.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q03'),
 'R Foundations Lab',true,6,30);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-r-lab-q04','Matrix summaries','Create a 2 by 3 matrix containing 1:6 by rows and compute the mean of each column.','extended_response',
 2,'apply',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original R foundations laboratory item. Human review required before publication.',
 'Draft R lab item. Review runtime correctness, R semantics, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q04'),
 'Identify the R object type and the exact indexing, grouping or control-flow behaviour being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q04'),
 'Run or trace the smallest example and inspect both the resulting value and its structure or type.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q04'),
 'matrix(1:6,nrow=2,byrow=TRUE) followed by colMeans(). The column means are 2.5,3.5,4.5.',
 'Canonical answer: matrix(1:6,nrow=2,byrow=TRUE) followed by colMeans(). The column means are 2.5,3.5,4.5. Equivalent correct R implementations receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct R semantics, boundary handling and clear reasoning.',
 'Common errors include confusing list extraction with subsetting, coercion mistakes, incorrect indexing, missing validation, wrong grouping or failure to control random state.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q04'),
 'R Foundations Lab',true,6,40);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-r-lab-q05','Conditional function','Write classify_score(score) in R returning fail below 50, pass for 50 to 69 inclusive, and distinction for 70 or above.','extended_response',
 3,'analyse',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original R foundations laboratory item. Human review required before publication.',
 'Draft R lab item. Review runtime correctness, R semantics, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q05'),
 'Identify the R object type and the exact indexing, grouping or control-flow behaviour being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q05'),
 'Run or trace the smallest example and inspect both the resulting value and its structure or type.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q05'),
 'Use if score < 50, else if score < 70, otherwise distinction.',
 'Canonical answer: Use if score < 50, else if score < 70, otherwise distinction. Equivalent correct R implementations receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct R semantics, boundary handling and clear reasoning.',
 'Common errors include confusing list extraction with subsetting, coercion mistakes, incorrect indexing, missing validation, wrong grouping or failure to control random state.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q05'),
 'R Foundations Lab',true,6,50);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-r-lab-q06','Data-frame validation','Write R code checking whether a data frame contains required columns id, group and score. Stop with an informative error when any are missing.','extended_response',
 3,'analyse',
 15,6,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original R foundations laboratory item. Human review required before publication.',
 'Draft R lab item. Review runtime correctness, R semantics, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q06'),
 'Identify the R object type and the exact indexing, grouping or control-flow behaviour being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q06'),
 'Run or trace the smallest example and inspect both the resulting value and its structure or type.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q06'),
 'Use missing <- setdiff(required,names(df)); if length(missing)>0 call stop() with the missing names.',
 'Canonical answer: Use missing <- setdiff(required,names(df)); if length(missing)>0 call stop() with the missing names. Equivalent correct R implementations receive full credit when they preserve the required semantics.',
 'Award up to 6 marks for correct implementation, correct R semantics, boundary handling and clear reasoning.',
 'Common errors include confusing list extraction with subsetting, coercion mistakes, incorrect indexing, missing validation, wrong grouping or failure to control random state.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q06'),
 'R Foundations Lab',true,6,60);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-r-lab-q07','Grouped transformation','For group A values 4,8 and group B values 10,14, compute each group mean and a centred value for every row.','extended_response',
 3,'analyse',
 15,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original R foundations laboratory item. Human review required before publication.',
 'Draft R lab item. Review runtime correctness, R semantics, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q07'),
 'Identify the R object type and the exact indexing, grouping or control-flow behaviour being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q07'),
 'Run or trace the smallest example and inspect both the resulting value and its structure or type.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q07'),
 'Group means are A=6 and B=12. Centred values are -2,2,-2,2. ave() or grouped data manipulation may be used.',
 'Canonical answer: Group means are A=6 and B=12. Centred values are -2,2,-2,2. ave() or grouped data manipulation may be used. Equivalent correct R implementations receive full credit when they preserve the required semantics.',
 'Award up to 7 marks for correct implementation, correct R semantics, boundary handling and clear reasoning.',
 'Common errors include confusing list extraction with subsetting, coercion mistakes, incorrect indexing, missing validation, wrong grouping or failure to control random state.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q07'),
 'R Foundations Lab',true,7,70);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-r-lab-q08','Reproducible randomness','Use set.seed(42) to generate five random normal values twice. Explain what should be true of the two vectors.','extended_response',
 3,'analyse',
 15,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original R foundations laboratory item. Human review required before publication.',
 'Draft R lab item. Review runtime correctness, R semantics, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 3,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q08'),
 'Identify the R object type and the exact indexing, grouping or control-flow behaviour being tested.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q08'),
 'Run or trace the smallest example and inspect both the resulting value and its structure or type.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q08'),
 'Resetting the same seed before the same pseudo-random operation produces the same sequence, so the vectors should match.',
 'Canonical answer: Resetting the same seed before the same pseudo-random operation produces the same sequence, so the vectors should match. Equivalent correct R implementations receive full credit when they preserve the required semantics.',
 'Award up to 7 marks for correct implementation, correct R semantics, boundary handling and clear reasoning.',
 'Common errors include confusing list extraction with subsetting, coercion mistakes, incorrect indexing, missing validation, wrong grouping or failure to control random state.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-r-lab-q08'),
 'R Foundations Lab',true,7,80);


do $verify$
declare a uuid; nq integer; nh integer; ns integer; nm numeric;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=30;

 select count(*),coalesce(sum(marks_override),0)
 into nq,nm
 from public.academic_course_assessment_questions
 where assessment_id=a;

 select count(*) into nh
 from public.academic_question_hints h
 join public.academic_questions q on q.id=h.question_id
 where q.slug like 'ds-ug-101-assessment-r-lab-q%';

 select count(*) into ns
 from public.academic_question_solutions s
 join public.academic_questions q on q.id=s.question_id
 where q.slug like 'ds-ug-101-assessment-r-lab-q%';

 if nq<>8 or nm<>50 or nh<>16 or ns<>8 then
   raise exception 'DS Assessment 03 verification failed';
 end if;
end;
$verify$;

commit;
