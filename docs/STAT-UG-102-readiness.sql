-- Read-only snapshot of the existing Statistical Inference course.
-- Run in your production SQL editor for dmiiprafnvwjcrhazotr only after checking target.
-- No data changes; does not publish or enrol students.
WITH target AS (
 SELECT id, code, title, lifecycle_status FROM public.academic_courses
 WHERE id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid AND code='STAT-UG-102'
), mods AS (
 SELECT m.* FROM public.academic_course_modules m JOIN target c ON m.course_id=c.id
), lessons AS (
 SELECT l.* FROM public.academic_lessons l JOIN mods m ON l.module_id=m.id
), sections AS (
 SELECT s.* FROM public.academic_lesson_sections s JOIN lessons l ON s.lesson_id=l.id
)
SELECT '01_COURSE' AS check_name, COALESCE(jsonb_agg(to_jsonb(target)), '[]'::jsonb) AS result FROM target
UNION ALL SELECT '02_MODULES', jsonb_build_object('count',count(*),'expected',9) FROM mods
UNION ALL SELECT '03_LESSONS', jsonb_build_object('count',count(*),'expected',48,'distinct_numbers',count(DISTINCT lesson_number)) FROM lessons
UNION ALL SELECT '04_SECTIONS', jsonb_build_object('count',count(*),'historical_count',960,'empty_bodies',count(*) FILTER (WHERE body IS NULL OR btrim(body)='')) FROM sections
UNION ALL SELECT '05_SECTIONS_BY_TYPE',coalesce(jsonb_object_agg(section_type,n),'{}'::jsonb) FROM (SELECT section_type,count(*) n FROM sections GROUP BY section_type) s
UNION ALL SELECT '06_SECTIONS_BY_STATUS',coalesce(jsonb_object_agg(lifecycle_status,n),'{}'::jsonb) FROM (SELECT lifecycle_status,count(*) n FROM sections GROUP BY lifecycle_status) s
UNION ALL SELECT '07_MODULE_STATUS',coalesce(jsonb_object_agg(lifecycle_status,n),'{}'::jsonb) FROM (SELECT lifecycle_status,count(*) n FROM mods GROUP BY lifecycle_status) s
UNION ALL SELECT '08_LESSON_STATUS',coalesce(jsonb_object_agg(lifecycle_status,n),'{}'::jsonb) FROM (SELECT lifecycle_status,count(*) n FROM lessons GROUP BY lifecycle_status) s
UNION ALL SELECT '09_ASSESSMENTS',jsonb_build_object('count',count(*),'expected',8,'statuses',coalesce(jsonb_agg(DISTINCT a.lifecycle_status),'[]'::jsonb)) FROM public.academic_course_assessments a JOIN target c ON a.course_id=c.id
UNION ALL SELECT '10_TEACHING_INTELLIGENCE',jsonb_build_object('count',count(*)) FROM public.academic_teaching_intelligence t JOIN lessons l ON t.lesson_id=l.id
UNION ALL SELECT '11_LESSON_DETAIL',coalesce(jsonb_agg(jsonb_build_object('id',id,'number',lesson_number,'title',title,'status',lifecycle_status,'sections',n) ORDER BY lesson_number),'[]'::jsonb) FROM (SELECT l.id,l.lesson_number,l.title,l.lifecycle_status,count(s.id) n FROM lessons l LEFT JOIN sections s ON s.lesson_id=l.id GROUP BY l.id,l.lesson_number,l.title,l.lifecycle_status) a
UNION ALL SELECT '12_FORMAL_QUESTION_LINKS',jsonb_build_object('links',count(*),'distinct_questions',count(DISTINCT q.question_id),'questions_with_solution',count(DISTINCT q.question_id) FILTER (WHERE EXISTS (SELECT 1 FROM public.academic_question_solutions s WHERE s.question_id=q.question_id))) FROM public.academic_course_assessment_questions q JOIN public.academic_course_assessments a ON a.id=q.assessment_id JOIN target c ON c.id=a.course_id
UNION ALL SELECT '13_RELEASE_CHECKS',coalesce(jsonb_agg(jsonb_build_object('key',r.check_key,'status',r.status) ORDER BY r.check_key),'[]'::jsonb) FROM public.academic_course_release_checks r JOIN target c ON c.id=r.course_id;
