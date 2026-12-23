-- Additive release metadata only. Existing flags, URLs and records are not rewritten.
-- Deploy only after review; the updated application denies access until approval.
BEGIN;
SET LOCAL lock_timeout = '5s';
ALTER TABLE public.session_recordings
  ADD COLUMN release_student_id uuid,
  ADD COLUMN release_tutor_id uuid,
  ADD COLUMN release_reviewed_by uuid,
  ADD COLUMN release_reviewed_at timestamptz,
  ADD CONSTRAINT mat_recording_release_review_required CHECK (
    (release_student_id IS NULL AND release_tutor_id IS NULL) OR
    (release_reviewed_by IS NOT NULL AND release_reviewed_at IS NOT NULL)
  );
DO $$
BEGIN
  IF NOT (SELECT relrowsecurity FROM pg_class WHERE oid='public.session_recordings'::regclass)
    OR has_table_privilege('anon','public.session_recordings','SELECT,INSERT,UPDATE,DELETE,TRUNCATE,REFERENCES,TRIGGER,MAINTAIN')
    OR has_table_privilege('authenticated','public.session_recordings','SELECT,INSERT,UPDATE,DELETE,TRUNCATE,REFERENCES,TRIGGER,MAINTAIN')
    OR NOT has_table_privilege('service_role','public.session_recordings','SELECT')
    OR NOT has_table_privilege('service_role','public.session_recordings','UPDATE') THEN
    RAISE EXCEPTION 'Unexpected recording permissions; no changes committed';
  END IF;
END $$;
COMMIT;
SELECT count(*) AS total_recordings, count(release_student_id) AS approved_student_files,
  count(release_tutor_id) AS approved_tutor_files FROM public.session_recordings;
