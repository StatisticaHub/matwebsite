begin;

do $pre$
declare a uuid; n integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
   and sort_order=80
   and marks=100
   and estimated_minutes=300
   and lifecycle_status='draft';

 if a is null then
   raise exception 'DS Assessment 08 Reproducible Programming Capstone container not found';
 end if;

 select count(*) into n
 from public.academic_questions
 where slug like 'ds-ug-101-assessment-capstone-q%';

 if n<>0 then
   raise exception 'DS Assessment 08 question namespace is not empty';
 end if;

 select count(*) into n
 from public.academic_course_assessment_questions
 where assessment_id=a;

 if n<>0 then
   raise exception 'DS Assessment 08 already contains mapped questions';
 end if;
end;
$pre$;


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q01','Capstone project architecture','Design a directory structure for a dual-language Python and R data-science project. Include raw data, derived data, source code, tests, reports, configuration and environment files. Explain the purpose of each major directory.','extended_response',
 5,'create',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q01'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q01'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q01'),
 'Use a stable project root with separated data/raw, data/derived, src/python, src/R, tests, reports, configuration and environment specifications. Raw data should remain immutable, derived outputs reproducible, source code modular and tests separate from analytical outputs.',
 'Canonical answer: Use a stable project root with separated data/raw, data/derived, src/python, src/R, tests, reports, configuration and environment specifications. Raw data should remain immutable, derived outputs reproducible, source code modular and tests separate from analytical outputs. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q01'),
 'Reproducible Programming Capstone',true,10,10);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q02','Shared analytical contract','Define a language-independent analytical contract for a dataset containing id, group, age and score. Include schema, missingness, valid ranges and identifier rules.','extended_response',
 5,'create',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q02'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q02'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q02'),
 'Specify required columns and types, require id to be nonmissing and unique, define permitted group values, define age and score ranges, and state explicit missing-value rules. The contract should be identical for Python and R implementations.',
 'Canonical answer: Specify required columns and types, require id to be nonmissing and unique, define permitted group values, define age and score ranges, and state explicit missing-value rules. The contract should be identical for Python and R implementations. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q02'),
 'Reproducible Programming Capstone',true,10,20);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q03','Python implementation plan','Design the Python workflow from raw import to report-ready grouped summaries. Identify the main functions and the tests that should accompany them.','extended_response',
 5,'create',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q03'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q03'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q03'),
 'Separate reading, validation, transformation, summarisation and output into explicit functions. Test schema validation, range checks, derived variables, grouping and known outputs using controlled fixtures.',
 'Canonical answer: Separate reading, validation, transformation, summarisation and output into explicit functions. Test schema validation, range checks, derived variables, grouping and known outputs using controlled fixtures. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q03'),
 'Reproducible Programming Capstone',true,10,30);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q04','R implementation plan','Design the equivalent R workflow. Explain where syntax and APIs may differ from Python while the analytical semantics must remain identical.','extended_response',
 5,'create',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q04'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q04'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q04'),
 'R may use different import, transformation and grouping APIs, but required columns, validation rules, derived variables, grouping logic, missingness handling and expected numerical outputs must match the shared analytical contract.',
 'Canonical answer: R may use different import, transformation and grouping APIs, but required columns, validation rules, derived variables, grouping logic, missingness handling and expected numerical outputs must match the shared analytical contract. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q04'),
 'Reproducible Programming Capstone',true,10,40);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q05','Cross-language equivalence','Specify at least six checks that should be performed to establish analytical equivalence between the Python and R implementations.','extended_response',
 5,'evaluate',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q05'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q05'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q05'),
 'Compare row counts, identifiers, column names and types, missing-value counts, derived variables, group membership, grouped summaries and numerical outputs within an explicitly defined tolerance.',
 'Canonical answer: Compare row counts, identifiers, column names and types, missing-value counts, derived variables, group membership, grouped summaries and numerical outputs within an explicitly defined tolerance. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q05'),
 'Reproducible Programming Capstone',true,10,50);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q06','Malformed-data fixtures','Design a fixture set containing one valid dataset and at least four deliberately malformed datasets. State the expected failure for each malformed fixture.','extended_response',
 5,'create',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q06'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q06'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q06'),
 'Use fixtures such as missing required column, duplicate identifier, invalid age, invalid score or incorrect type. Each malformed fixture should fail at the corresponding validation boundary with an informative error.',
 'Canonical answer: Use fixtures such as missing required column, duplicate identifier, invalid age, invalid score or incorrect type. Each malformed fixture should fail at the corresponding validation boundary with an informative error. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q06'),
 'Reproducible Programming Capstone',true,10,60);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q07','Deterministic execution','Describe how random seeds, sorting, configuration and environment versions should be controlled so that repeated runs can be compared reliably.','extended_response',
 5,'evaluate',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q07'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q07'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q07'),
 'Set and record random seeds when randomness is used, explicitly sort order-sensitive outputs, externalise configuration, and lock or record dependency and runtime versions.',
 'Canonical answer: Set and record random seeds when randomness is used, explicitly sort order-sensitive outputs, externalise configuration, and lock or record dependency and runtime versions. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q07'),
 'Reproducible Programming Capstone',true,10,70);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q08','Git and review strategy','Describe a sensible Git history and review process for the capstone rather than committing the complete project only once at the end.','extended_response',
 5,'evaluate',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q08'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q08'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q08'),
 'Use meaningful commits for architecture, import, validation, transformation, tests and reporting. Review diffs, keep secrets and unnecessary generated artefacts out of version control, and preserve traceable development history.',
 'Canonical answer: Use meaningful commits for architecture, import, validation, transformation, tests and reporting. Review diffs, keep secrets and unnecessary generated artefacts out of version control, and preserve traceable development history. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q08'),
 'Reproducible Programming Capstone',true,10,80);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q09','Run manifest and provenance','Design a run manifest containing enough information to trace a final analytical output back to its computational inputs.','extended_response',
 5,'create',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q09'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q09'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q09'),
 'Record input file names or checksums, Git commit, dependency/runtime versions, configuration, random seed where applicable, execution timestamp and generated output identifiers or paths.',
 'Canonical answer: Record input file names or checksums, Git commit, dependency/runtime versions, configuration, random seed where applicable, execution timestamp and generated output identifiers or paths. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q09'),
 'Reproducible Programming Capstone',true,10,90);


insert into public.academic_questions
(slug,title,prompt,question_type,difficulty,cognitive_level,
 estimated_minutes,marks,lifecycle_status,source_note,review_notes,
 academic_level,assessment_mode,response_mode,rigor_level,
 version_number,research_notes,authoring_standard)
values
('ds-ug-101-assessment-capstone-q10','Final reproducibility defence','Explain what evidence you would present to demonstrate that another analyst can reproduce, test and maintain the capstone independently.','extended_response',
 5,'evaluate',
 30,10,'draft',
 'MAT DS-UG-101 Assessment Architecture v1. Original reproducible programming capstone item. Human review required before publication.',
 'Draft capstone item. Review workflow architecture, dual-language equivalence, reproducibility requirements, marking and accessibility before approval.',
 'advanced_undergraduate','single_item','mixed',
 5,1,null,'MAT DS-UG-101 Assessment Standard v1');


insert into public.academic_question_hints
(question_id,hint_text,hint_level,sort_order)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q10'),
 'Start from the language-independent analytical contract and identify the evidence required to demonstrate reproducibility, correctness and traceability.',1,10),
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q10'),
 'Separate inputs, validation, transformations, tests, environment, configuration, version history and provenance. Then verify which elements must agree across Python and R.',2,20);


insert into public.academic_question_solutions
(question_id,final_answer,solution_text,marking_guidance,common_errors)
values
((select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q10'),
 'Provide documented setup and run instructions, locked or recorded dependencies, controlled inputs and configuration, passing tests, successful fresh-environment execution, equivalent Python and R results, provenance records and a clear modular project structure.',
 'Canonical answer: Provide documented setup and run instructions, locked or recorded dependencies, controlled inputs and configuration, passing tests, successful fresh-environment execution, equivalent Python and R results, provenance records and a clear modular project structure. Alternative architectures should receive full credit where they provide equivalent reproducibility, validation, traceability and cross-language guarantees.',
 'Award up to 10 marks for technically sound architecture, explicit computational contracts, reproducibility controls, testability, provenance, cross-language reasoning and maintainability.',
 'Common errors include treating code availability as reproducibility, failing to control environments or configuration, comparing only final numbers, modifying raw data, weak validation, committing secrets or failing to record provenance.');


insert into public.academic_course_assessment_questions
(assessment_id,question_id,section_label,required,marks_override,sort_order)
values
((select id from public.academic_course_assessments
  where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80),
 (select id from public.academic_questions where slug='ds-ug-101-assessment-capstone-q10'),
 'Reproducible Programming Capstone',true,10,100);


do $verify$
declare a uuid; nq integer; nh integer; ns integer; nm numeric; nt integer;
begin
 select id into a
 from public.academic_course_assessments
 where course_id='7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid and sort_order=80;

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
 where q.slug like 'ds-ug-101-assessment-capstone-q%';

 select count(*) into ns
 from public.academic_question_solutions s
 join public.academic_questions q on q.id=s.question_id
 where q.slug like 'ds-ug-101-assessment-capstone-q%';

 if nq<>10 or nm<>100 or nt<>300 or nh<>20 or ns<>10 then
   raise exception 'DS Assessment 08 verification failed';
 end if;
end;
$verify$;

commit;
