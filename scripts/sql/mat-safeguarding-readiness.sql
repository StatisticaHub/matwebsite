-- Phase 27D.2A: additive, admin/server-only readiness register.
-- Run in the intended MAT project only, preferably in a staging database first.
-- Does not classify existing students, enable bookings, send emails or enable recordings.
BEGIN;
SET LOCAL lock_timeout = '5s';
DO $$
DECLARE entity text;
BEGIN
  FOREACH entity IN ARRAY ARRAY['students','tutors'] LOOP
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns
      WHERE table_schema='public' AND table_name=entity AND column_name='id' AND udt_name='uuid') THEN
      RAISE EXCEPTION 'Expected UUID id on public.%', entity;
    END IF;
  END LOOP;
END $$;
CREATE TABLE public.mat_student_safeguarding (
  student_id uuid PRIMARY KEY REFERENCES public.students(id) ON DELETE CASCADE,
  age_category text NOT NULL DEFAULT 'unknown' CHECK (age_category IN ('unknown','adult','under_18')),
  guardian_name text CHECK (length(guardian_name) BETWEEN 1 AND 200),
  guardian_email text CHECK (length(guardian_email) BETWEEN 1 AND 254),
  guardian_verified boolean NOT NULL DEFAULT false,
  agreement_documented boolean NOT NULL DEFAULT false,
  recording_permission_documented boolean NOT NULL DEFAULT false,
  reviewed_by uuid NOT NULL,
  reviewed_at timestamptz NOT NULL DEFAULT now(),
  CHECK (age_category='under_18' OR (guardian_name IS NULL AND guardian_email IS NULL AND NOT guardian_verified AND NOT agreement_documented AND NOT recording_permission_documented)),
  CHECK (NOT guardian_verified OR (guardian_name IS NOT NULL AND guardian_email IS NOT NULL)),
  CHECK (NOT agreement_documented OR guardian_verified),
  CHECK (NOT recording_permission_documented OR agreement_documented)
);
CREATE TABLE public.mat_tutor_safeguarding (
  tutor_id uuid PRIMARY KEY REFERENCES public.tutors(id) ON DELETE CASCADE,
  identity_checked boolean NOT NULL DEFAULT false,
  references_checked boolean NOT NULL DEFAULT false,
  suitability_checked boolean NOT NULL DEFAULT false,
  training_checked boolean NOT NULL DEFAULT false,
  agreement_documented boolean NOT NULL DEFAULT false,
  review_due date,
  checks_documented boolean NOT NULL DEFAULT false,
  reviewed_by uuid NOT NULL,
  reviewed_at timestamptz NOT NULL DEFAULT now(),
  CHECK (NOT checks_documented OR (identity_checked AND references_checked AND suitability_checked AND training_checked AND agreement_documented AND review_due IS NOT NULL AND review_due > (reviewed_at AT TIME ZONE 'UTC')::date))
);
ALTER TABLE public.mat_student_safeguarding ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.mat_tutor_safeguarding ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.mat_student_safeguarding, public.mat_tutor_safeguarding FROM PUBLIC, anon, authenticated, service_role;
GRANT SELECT, INSERT, UPDATE ON public.mat_student_safeguarding, public.mat_tutor_safeguarding TO service_role;
DO $$
DECLARE tbl text; role_name text; priv text;
BEGIN
  FOREACH tbl IN ARRAY ARRAY['public.mat_student_safeguarding','public.mat_tutor_safeguarding'] LOOP
    FOREACH role_name IN ARRAY ARRAY['anon','authenticated'] LOOP
      FOREACH priv IN ARRAY ARRAY['SELECT','INSERT','UPDATE','DELETE','TRUNCATE','REFERENCES','TRIGGER','MAINTAIN'] LOOP
        IF has_table_privilege(role_name,tbl,priv) THEN RAISE EXCEPTION 'Unexpected grant: % % %',role_name,tbl,priv; END IF;
      END LOOP;
    END LOOP;
    FOREACH priv IN ARRAY ARRAY['SELECT','INSERT','UPDATE'] LOOP
      IF NOT has_table_privilege('service_role',tbl,priv) THEN RAISE EXCEPTION 'Missing service grant: % %',tbl,priv; END IF;
    END LOOP;
  END LOOP;
END $$;
COMMIT;
-- Read-only verification: expect two rows, rls_enabled=true, no anon/authenticated CRUD,
-- and service_role SELECT/INSERT/UPDATE=true.
SELECT c.relname AS table_name, c.relrowsecurity AS rls_enabled,
  has_table_privilege('anon',c.oid,'SELECT,INSERT,UPDATE,DELETE,TRUNCATE,REFERENCES,TRIGGER,MAINTAIN') AS anon_any,
  has_table_privilege('authenticated',c.oid,'SELECT,INSERT,UPDATE,DELETE,TRUNCATE,REFERENCES,TRIGGER,MAINTAIN') AS authenticated_any,
  has_table_privilege('service_role',c.oid,'SELECT') AND has_table_privilege('service_role',c.oid,'INSERT') AND has_table_privilege('service_role',c.oid,'UPDATE') AS service_read_write
FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace
WHERE n.nspname='public' AND c.relname IN ('mat_student_safeguarding','mat_tutor_safeguarding') ORDER BY c.relname;
