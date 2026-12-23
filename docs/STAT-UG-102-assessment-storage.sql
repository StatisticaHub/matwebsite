-- STAT-UG-102 ONLY. Run in the verified MAT project SQL editor after backup.
-- Creates storage, no changes to course publication, existing learner records or assessment questions.
BEGIN;
DO $guard$ BEGIN
 IF NOT EXISTS (SELECT 1 FROM public.academic_courses WHERE id='9496da24-3085-4e21-81d1-a56cf8b13116' AND code='STAT-UG-102') THEN RAISE EXCEPTION 'Wrong course or project'; END IF;
 IF to_regclass('public.mat_inference_assessment_attempts') IS NOT NULL THEN RAISE EXCEPTION 'Attempt table already exists; inspect before rerun'; END IF;
END; $guard$;
CREATE TABLE public.mat_inference_assessment_attempts (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
 enrollment_id uuid NOT NULL REFERENCES public.learner_course_enrollments(id) ON DELETE RESTRICT,
 assessment_id uuid NOT NULL REFERENCES public.academic_course_assessments(id) ON DELETE RESTRICT,
 status text NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','submitted','reviewed')),
 answers jsonb NOT NULL DEFAULT '{}'::jsonb CHECK(jsonb_typeof(answers)='object' AND octet_length(answers::text)<=800000),
 paper_snapshot jsonb NOT NULL CHECK(jsonb_typeof(paper_snapshot)='object' AND COALESCE(jsonb_typeof(paper_snapshot->'questions')='array',false)),
 total_marks numeric NOT NULL CHECK(total_marks>0 AND total_marks<=10000),
 awarded_marks numeric CHECK(awarded_marks>=0 AND awarded_marks<=total_marks),
 feedback text CHECK(char_length(feedback)<=24000),
 reviewed_by_user_id uuid,
 created_at timestamptz NOT NULL DEFAULT now(),
 updated_at timestamptz NOT NULL DEFAULT now(),
 submitted_at timestamptz,
 reviewed_at timestamptz,
 UNIQUE(enrollment_id,assessment_id),
 CHECK((status='draft' AND submitted_at IS NULL AND reviewed_at IS NULL AND awarded_marks IS NULL AND feedback IS NULL AND reviewed_by_user_id IS NULL) OR (status='submitted' AND submitted_at IS NOT NULL AND reviewed_at IS NULL AND awarded_marks IS NULL AND feedback IS NULL AND reviewed_by_user_id IS NULL) OR (status='reviewed' AND submitted_at IS NOT NULL AND reviewed_at IS NOT NULL AND awarded_marks IS NOT NULL AND feedback IS NOT NULL AND reviewed_by_user_id IS NOT NULL))
);
CREATE INDEX mat_inference_attempt_review_idx ON public.mat_inference_assessment_attempts(status,submitted_at DESC);
-- Verify both foreign keys belong to this course even on direct server writes.
CREATE FUNCTION public.mat_inference_attempt_guard() RETURNS trigger LANGUAGE plpgsql SET search_path=pg_catalog,public AS $fn$
BEGIN
 IF NOT EXISTS(SELECT 1 FROM public.learner_course_enrollments e WHERE e.id=NEW.enrollment_id AND e.course_id='9496da24-3085-4e21-81d1-a56cf8b13116') OR NOT EXISTS(SELECT 1 FROM public.academic_course_assessments a WHERE a.id=NEW.assessment_id AND a.course_id='9496da24-3085-4e21-81d1-a56cf8b13116') THEN RAISE EXCEPTION 'Invalid inference assessment or enrolment'; END IF;
 IF TG_OP='UPDATE' THEN
  IF OLD.enrollment_id<>NEW.enrollment_id OR OLD.assessment_id<>NEW.assessment_id OR OLD.paper_snapshot<>NEW.paper_snapshot OR OLD.total_marks<>NEW.total_marks THEN RAISE EXCEPTION 'Attempt identity and paper snapshot are immutable'; END IF;
  IF OLD.status='reviewed' OR (OLD.status='submitted' AND (NEW.status<>'reviewed' OR OLD.answers<>NEW.answers OR OLD.submitted_at<>NEW.submitted_at)) OR (OLD.status='draft' AND NEW.status NOT IN ('draft','submitted')) THEN RAISE EXCEPTION 'Invalid assessment transition'; END IF;
 ELSIF NEW.status NOT IN ('draft','submitted') THEN RAISE EXCEPTION 'Invalid new attempt status'; END IF;
 RETURN NEW;
END; $fn$;
CREATE TRIGGER mat_inference_attempt_guard_trigger BEFORE INSERT OR UPDATE ON public.mat_inference_assessment_attempts FOR EACH ROW EXECUTE FUNCTION public.mat_inference_attempt_guard();
ALTER TABLE public.mat_inference_assessment_attempts ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.mat_inference_assessment_attempts FROM PUBLIC, anon, authenticated, service_role;
GRANT SELECT, INSERT, UPDATE ON public.mat_inference_assessment_attempts TO service_role;
REVOKE ALL ON FUNCTION public.mat_inference_attempt_guard() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.mat_inference_attempt_guard() TO service_role;
COMMIT;
SELECT c.relrowsecurity AS rls_enabled, has_table_privilege('anon','public.mat_inference_assessment_attempts','SELECT') AS anon_can_read, has_table_privilege('authenticated','public.mat_inference_assessment_attempts','SELECT') AS authenticated_can_read, has_table_privilege('service_role','public.mat_inference_assessment_attempts','INSERT') AS service_can_insert FROM pg_class c WHERE c.oid='public.mat_inference_assessment_attempts'::regclass;

-- Read-only paper reconciliation. All eight must have nonempty approved question sets and matched totals before publication.
SELECT a.id, a.title, a.lifecycle_status, a.marks AS paper_marks,
 count(l.id) AS linked_questions,
 coalesce(sum(coalesce(l.marks_override,q.marks)),0) AS linked_marks,
 count(l.id) FILTER (WHERE q.id IS NULL OR q.lifecycle_status NOT IN ('approved','published')) AS unapproved_or_missing_questions,
 count(l.id) FILTER (WHERE q.id IS NOT NULL AND NOT EXISTS(SELECT 1 FROM public.academic_question_solutions s WHERE s.question_id=q.id)) AS missing_solution_records
FROM public.academic_course_assessments a
LEFT JOIN public.academic_course_assessment_questions l ON l.assessment_id=a.id
LEFT JOIN public.academic_questions q ON q.id=l.question_id
WHERE a.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'
GROUP BY a.id,a.title,a.lifecycle_status,a.marks,a.sort_order
ORDER BY a.sort_order;
