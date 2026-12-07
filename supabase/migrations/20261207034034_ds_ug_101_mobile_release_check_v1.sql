insert into public.academic_course_release_checks (
  course_id,
  check_key,
  check_label,
  status,
  note,
  reviewed_at
)
values (
  '7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid,
  'mobile_rendering',
  'Mobile rendering',
  'passed',
  'Mobile learner lesson rendering reviewed, including responsive academic content and the Python/R interactive code console.',
  now()
)
on conflict (course_id,check_key)
do update set
  status='passed',
  note=excluded.note,
  reviewed_at=excluded.reviewed_at,
  updated_at=now();
