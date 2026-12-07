begin;

do $pre$
declare a uuid; n integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and sort_order=70
   and marks=100
   and estimated_minutes=180
   and lifecycle_status='draft';

 if a is null then
   raise exception 'DS Assessment 07 Final Examination container not found';
 end if;

 select count(*) into n
 from public.academic_questions
 where slug like 'ds-ug-101-assessment-final-q%';

 if n<>0 then
   raise exception 'DS Assessment 07 question namespace is not empty';
 end if;

 select count(*) into n
 from public.academic_course_assessment_questions
 where assessment_id=a;

 if n<>0 then
   raise exception 'DS Assessment 07 already contains mapped questions';
 end if;
end;
$pre$;


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q01','Assignment, mutability and aliasing','Explain how assignment, mutability and aliasing interact. Give one Python example where two names refer to the same mutable object and one example where rebinding a name does not mutate the original object.','extended_response',
 4,'analyse',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q01'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q01'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q01'),
 'Aliasing occurs when multiple names reference the same mutable object, so mutation through either name is visible through both. Rebinding changes a name-to-object association rather than mutating the original object.',
 'Canonical answer: Aliasing occurs when multiple names reference the same mutable object, so mutation through either name is visible through both. Rebinding changes a name-to-object association rather than mutating the original object. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q01'),
 'Final Examination',true,10,10);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q02','Cross-language indexing','Translate the Python slice x[1:4] into equivalent R indexing. Explain zero-based versus one-based indexing and the difference in endpoint behaviour.','extended_response',
 4,'analyse',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q02'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q02'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q02'),
 'Python x[1:4] selects the second, third and fourth elements because indexing starts at zero and the upper slice endpoint is excluded. Equivalent R indexing is x[2:4].',
 'Canonical answer: Python x[1:4] selects the second, third and fourth elements because indexing starts at zero and the upper slice endpoint is excluded. Equivalent R indexing is x[2:4]. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q02'),
 'Final Examination',true,10,20);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q03','Loops, vectorisation and functional programming','Compare explicit loops, vectorisation and higher-order functional approaches. State one strength and one limitation of each.','extended_response',
 4,'analyse',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q03'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q03'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q03'),
 'Loops are explicit and general but may be verbose. Vectorisation is concise and efficient for compatible array operations but is not suitable for every stateful algorithm. Functional approaches support composition but can become opaque if overused.',
 'Canonical answer: Loops are explicit and general but may be verbose. Vectorisation is concise and efficient for compatible array operations but is not suitable for every stateful algorithm. Functional approaches support composition but can become opaque if overused. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q03'),
 'Final Examination',true,10,30);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q04','Defensive numerical function','Design a function that computes a mean only for non-empty numeric input containing no infinite values. Specify validation and failure behaviour.','extended_response',
 4,'analyse',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q04'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q04'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q04'),
 'Validate numeric type or safe convertibility, require at least one observation, reject non-finite values according to the contract, then compute the mean. Invalid input should raise or stop with a meaningful error.',
 'Canonical answer: Validate numeric type or safe convertibility, require at least one observation, reject non-finite values according to the contract, then compute the mean. Invalid input should raise or stop with a meaningful error. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q04'),
 'Final Examination',true,10,40);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q05','Repeated-measures tabular reasoning','A dataset contains repeated participant visits. Explain why grouping only by treatment may be insufficient for some transformations. Give an example requiring participant-level grouping.','extended_response',
 4,'analyse',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q05'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q05'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q05'),
 'Rows are repeated observations within participants. Within-person centring, change-from-baseline or individual trajectory calculations require grouping by participant, potentially nested within treatment.',
 'Canonical answer: Rows are repeated observations within participants. Within-person centring, change-from-baseline or individual trajectory calculations require grouping by participant, potentially nested within treatment. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q05'),
 'Final Examination',true,10,50);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q06','CSV, JSON and serialisation','Compare CSV, JSON and language-specific object serialisation for analytical persistence. Discuss interoperability, structural fidelity and security.','extended_response',
 4,'evaluate',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q06'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q06'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q06'),
 'CSV is highly interoperable for rectangular data but has limited type fidelity. JSON supports nested interoperable structures. Native serialisation preserves richer language objects but is less portable and untrusted serialised objects may create security risks.',
 'Canonical answer: CSV is highly interoperable for rectangular data but has limited type fidelity. JSON supports nested interoperable structures. Native serialisation preserves richer language objects but is less portable and untrusted serialised objects may create security risks. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q06'),
 'Final Examination',true,10,60);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q07','Error-handling architecture','Where should parsing errors, schema violations and programming defects be handled in a multi-stage workflow? Explain why swallowing every exception at the top level is poor design.','extended_response',
 4,'evaluate',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q07'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q07'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q07'),
 'Handle recoverable errors where sufficient context exists. Parsing and schema problems should fail at well-defined boundaries. Programming defects should remain visible. Broad suppression destroys diagnostics and can allow invalid downstream results.',
 'Canonical answer: Handle recoverable errors where sufficient context exists. Parsing and schema problems should fail at well-defined boundaries. Programming defects should remain visible. Broad suppression destroys diagnostics and can allow invalid downstream results. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q07'),
 'Final Examination',true,10,70);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q08','Layered testing','Design a layered testing strategy containing unit tests, integration tests and end-to-end acceptance checks for a data-science workflow.','extended_response',
 4,'evaluate',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q08'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q08'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q08'),
 'Unit tests validate individual functions, integration tests verify that stages cooperate correctly, and end-to-end acceptance tests execute the complete workflow on controlled fixtures and validate final outputs.',
 'Canonical answer: Unit tests validate individual functions, integration tests verify that stages cooperate correctly, and end-to-end acceptance tests execute the complete workflow on controlled fixtures and validate final outputs. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q08'),
 'Final Examination',true,10,80);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q09','Notebook to maintainable project','An exploratory notebook has grown to 80 cells. Describe how to convert it into a maintainable project while retaining the notebook as a communication layer.','extended_response',
 4,'evaluate',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q09'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q09'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q09'),
 'Extract reusable logic into source modules, introduce tests and explicit configuration, separate data loading and validation, and retain the notebook primarily for narrative, orchestration and results. Verify with fresh-session execution.',
 'Canonical answer: Extract reusable logic into source modules, introduce tests and explicit configuration, separate data loading and validation, and retain the notebook primarily for narrative, orchestration and results. Verify with fresh-session execution. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q09'),
 'Final Examination',true,10,90);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-final-q10','Reproducibility critique','A colleague states: The code is on GitHub, therefore the analysis is reproducible. Critically evaluate the claim.','extended_response',
 4,'evaluate',
 18,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original comprehensive final examination item. Human review required before publication.',
 'Draft final-examination item. Review computational correctness, integration across course outcomes, difficulty, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q10'),
 'Identify the fundamental computational principle being tested and separate language-specific syntax from language-independent semantics.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q10'),
 'Use a minimal concrete example, failure case or workflow trace to verify the claim before presenting the general argument.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-final-q10'),
 'Version-controlled code is important but insufficient. Reproduction also depends on data access or provenance, dependencies, environment versions, configuration, randomness, execution instructions, outputs and other external computational assumptions.',
 'Canonical answer: Version-controlled code is important but insufficient. Reproduction also depends on data access or provenance, dependencies, environment versions, configuration, randomness, execution instructions, outputs and other external computational assumptions. Equivalent technically sound arguments should receive full credit when they establish the same computational and reproducibility principles.',
 'Award up to 10 marks for technical accuracy, integrated reasoning, explicit assumptions, appropriate examples or counterexamples, recognition of failure modes and clear communication.',
 'Common errors include treating syntax as semantics, ignoring observational structure, suppressing errors indiscriminately, confusing unit tests with end-to-end validation, and reducing reproducibility to version control alone.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-final-q10'),
 'Final Examination',true,10,100);


do $verify$
declare a uuid; nq integer; nh integer; ns integer; nm numeric; nt integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=70;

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
 where q.slug like 'ds-ug-101-assessment-final-q%';

 select count(*) into ns
 from public.academic_question_solutions s
 join public.academic_questions q on q.id=s.question_id
 where q.slug like 'ds-ug-101-assessment-final-q%';

 if nq<>10 or nm<>100 or nt<>180 or nh<>20 or ns<>10 then
   raise exception 'DS Assessment 07 verification failed';
 end if;
end;
$verify$;

commit;
