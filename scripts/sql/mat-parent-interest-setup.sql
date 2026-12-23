-- Separate pre-admission interest only. Does not enable child services or the form.
-- Review and test on staging first. Do not run against an unintended project.
BEGIN;
SET LOCAL lock_timeout = '5s';
CREATE TABLE public.mat_parent_interest (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  guardian_email text NOT NULL CHECK (length(guardian_email) BETWEEN 3 AND 254),
  country text NOT NULL CHECK (country IN ('United Kingdom','United States','Canada','Australia','India','UAE','Singapore','Ireland','New Zealand','Other')),
  subject text NOT NULL CHECK (subject IN ('Mathematics','Statistics','Data Science','Biostatistics','Bioinformatics','Biotechnology','Biology / life science foundations')),
  level text NOT NULL CHECK (level IN ('Secondary school','GCSE / IGCSE','A-level / IB','AP / high school','Other')),
  age_band text NOT NULL CHECK (age_band IN ('Under 13','13–15','16–17')),
  created_at timestamptz NOT NULL DEFAULT now(),
  review_due date NOT NULL DEFAULT ((now() AT TIME ZONE 'UTC')::date + 90)
);
ALTER TABLE public.mat_parent_interest ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.mat_parent_interest FROM PUBLIC, anon, authenticated, service_role;
GRANT SELECT, INSERT, DELETE ON TABLE public.mat_parent_interest TO service_role;
DO $$
DECLARE r text; p text;
BEGIN
  FOREACH r IN ARRAY ARRAY['anon','authenticated'] LOOP
    FOREACH p IN ARRAY ARRAY['SELECT','INSERT','UPDATE','DELETE','TRUNCATE','REFERENCES','TRIGGER','MAINTAIN'] LOOP
      IF has_table_privilege(r,'public.mat_parent_interest',p) THEN RAISE EXCEPTION 'Unexpected grant: % %',r,p; END IF;
    END LOOP;
  END LOOP;
  FOREACH p IN ARRAY ARRAY['SELECT','INSERT','DELETE'] LOOP
    IF NOT has_table_privilege('service_role','public.mat_parent_interest',p) THEN RAISE EXCEPTION 'Missing service privilege: %',p; END IF;
  END LOOP;
END $$;
COMMIT;
SELECT relname AS table_name, relrowsecurity AS rls_enabled,
  has_table_privilege('anon',oid,'SELECT,INSERT,UPDATE,DELETE,TRUNCATE,REFERENCES,TRIGGER,MAINTAIN') AS anon_any,
  has_table_privilege('authenticated',oid,'SELECT,INSERT,UPDATE,DELETE,TRUNCATE,REFERENCES,TRIGGER,MAINTAIN') AS authenticated_any,
  (has_table_privilege('service_role',oid,'SELECT') AND has_table_privilege('service_role',oid,'INSERT') AND has_table_privilege('service_role',oid,'DELETE')) AS service_read_insert_delete
FROM pg_class WHERE oid='public.mat_parent_interest'::regclass;
