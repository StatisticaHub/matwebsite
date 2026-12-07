begin;

do $pre$
declare a uuid; n integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and sort_order=60
   and marks=70
   and estimated_minutes=180
   and lifecycle_status='draft';

 if a is null then
   raise exception 'DS Assessment 06 Data Workflow Coding Project container not found';
 end if;

 select count(*) into n
 from public.academic_questions
 where slug like 'ds-ug-101-assessment-workflow-project-q%';

 if n<>0 then
   raise exception 'DS Assessment 06 question namespace is not empty';
 end if;

 select count(*) into n
 from public.academic_course_assessment_questions
 where assessment_id=a;

 if n<>0 then
   raise exception 'DS Assessment 06 already contains mapped questions';
 end if;
end;
$pre$;


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q01','Design the ingestion layer','Design the ingestion stage for a study CSV containing participant_id, group, age and score. Specify parsing rules and immediate structural checks.','extended_response',
 4,'create',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q01'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q01'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q01'),
 'Read participant_id as string, define expected types and missing-value rules, verify required columns, inspect dimensions and fail clearly when structural assumptions are violated.',
 'Canonical answer: Read participant_id as string, define expected types and missing-value rules, verify required columns, inspect dimensions and fail clearly when structural assumptions are violated. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q01'),
 'Data Workflow Coding Project',true,7,10);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q02','Schema validation','Write pseudocode or Python/R logic validating required columns, unique participant IDs, age in [0,120], and score in [0,100].','extended_response',
 4,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q02'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q02'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q02'),
 'Check required-column presence, duplicated participant IDs, age range and score range. Validation should fail with informative messages when any rule is violated.',
 'Canonical answer: Check required-column presence, duplicated participant IDs, age range and score range. Validation should fail with informative messages when any rule is violated. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q02'),
 'Data Workflow Coding Project',true,7,20);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q03','Transformation design','Create a derived boolean passed using score>=70 and a group-centred score. Explain the observational unit before and after transformation.','extended_response',
 4,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q03'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q03'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q03'),
 'passed is score>=70. Group-centred score subtracts the corresponding group mean. The observational unit remains one participant row.',
 'Canonical answer: passed is score>=70. Group-centred score subtracts the corresponding group mean. The observational unit remains one participant row. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q03'),
 'Data Workflow Coding Project',true,7,30);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q04','Grouped summary','Produce a summary containing group, n, mean score and pass proportion. Explain how missing scores should affect denominators.','extended_response',
 4,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q04'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q04'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q04'),
 'Group by group and define denominators explicitly. Missing scores should not silently be interpreted as zero or as failures.',
 'Canonical answer: Group by group and define denominators explicitly. Missing scores should not silently be interpreted as zero or as failures. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q04'),
 'Data Workflow Coding Project',true,7,40);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q05','Reusable workflow functions','Decompose the workflow into at least three reusable functions and define the responsibility of each.','extended_response',
 4,'create',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q05'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q05'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q05'),
 'For example: read_data handles import, validate_data checks assumptions, transform_data derives variables and summarise_data produces analytical summaries.',
 'Canonical answer: For example: read_data handles import, validate_data checks assumptions, transform_data derives variables and summarise_data produces analytical summaries. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q05'),
 'Data Workflow Coding Project',true,7,50);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q06','Workflow testing','Design tests for the validation and grouped-summary functions, including at least one malformed dataset.','extended_response',
 4,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q06'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q06'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q06'),
 'Test valid data, a missing required column, duplicate IDs, out-of-range values and a known grouped-output fixture.',
 'Canonical answer: Test valid data, a missing required column, duplicate IDs, out-of-range values and a known grouped-output fixture. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q06'),
 'Data Workflow Coding Project',true,7,60);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q07','Configuration design','Move the pass threshold and input/output paths into a configuration object. Explain why this improves reproducibility.','extended_response',
 4,'create',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q07'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q07'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q07'),
 'Centralised explicit configuration removes hidden hard-coded values and makes analytical runs inspectable, repeatable and easier to change safely.',
 'Canonical answer: Centralised explicit configuration removes hidden hard-coded values and makes analytical runs inspectable, repeatable and easier to change safely. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q07'),
 'Data Workflow Coding Project',true,7,70);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q08','Logging strategy','Specify useful INFO, WARNING and ERROR log events for the workflow without logging sensitive participant-level values.','extended_response',
 4,'create',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q08'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q08'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q08'),
 'INFO can record successful read, validation and write stages; WARNING can record recoverable anomalies; ERROR can record failed assumptions. Sensitive row-level data should not be logged.',
 'Canonical answer: INFO can record successful read, validation and write stages; WARNING can record recoverable anomalies; ERROR can record failed assumptions. Sensitive row-level data should not be logged. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q08'),
 'Data Workflow Coding Project',true,7,80);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q09','Environment and version control','Describe what dependency and Git artefacts should accompany the project before handoff.','extended_response',
 4,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q09'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q09'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q09'),
 'Include environment or lock specifications, README, source code, tests, configuration template, .gitignore and meaningful version-control history.',
 'Canonical answer: Include environment or lock specifications, README, source code, tests, configuration template, .gitignore and meaningful version-control history. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q09'),
 'Data Workflow Coding Project',true,7,90);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-workflow-project-q10','Provenance audit','For a reported group mean, describe how you would trace it back to the exact input data, code version and configuration used.','extended_response',
 4,'analyse',
 18,7,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original data workflow coding project item. Human review required before publication.',
 'Draft workflow-project item. Review programming correctness, workflow architecture, reproducibility expectations, marking and accessibility before approval.',
 'introductory_undergraduate','single_item','mixed',
 4,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q10'),
 'Identify the workflow stage, contract and reproducibility risk being assessed before proposing implementation details.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q10'),
 'Separate ingestion, validation, transformation, analysis and output responsibilities, then check how failures would be detected and traced.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q10'),
 'Record the input file or fingerprint, Git commit, dependency environment, configuration, execution metadata and generated output path or manifest.',
 'Canonical answer: Record the input file or fingerprint, Git commit, dependency environment, configuration, execution metadata and generated output path or manifest. Alternative workflow designs should receive full credit when they preserve validation, traceability and reproducibility requirements.',
 'Award up to 7 marks for sound workflow architecture, computational correctness, explicit assumptions, appropriate validation or testing, and reproducibility reasoning.',
 'Common errors include mixing raw and derived data, hidden configuration, weak validation, incorrect denominators, logging sensitive data, untracked environments or outputs that cannot be traced to inputs and code.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-workflow-project-q10'),
 'Data Workflow Coding Project',true,7,100);


do $verify$
declare a uuid; nq integer; nh integer; ns integer; nm numeric; nt integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=60;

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
 where q.slug like 'ds-ug-101-assessment-workflow-project-q%';

 select count(*) into ns
 from public.academic_question_solutions s
 join public.academic_questions q on q.id=s.question_id
 where q.slug like 'ds-ug-101-assessment-workflow-project-q%';

 if nq<>10 or nm<>70 or nt<>180 or nh<>20 or ns<>10 then
   raise exception 'DS Assessment 06 verification failed';
 end if;
end;
$verify$;

commit;
