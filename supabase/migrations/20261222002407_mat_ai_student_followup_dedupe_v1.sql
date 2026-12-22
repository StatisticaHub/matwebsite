-- ============================================================================
-- MAT AI Operations
-- Student Success prepared-follow-up database idempotency
--
-- Prevent two concurrent workers from creating more than one active
-- prepared follow-up for the same dedupe key.
--
-- Failed/cancelled historical tasks intentionally do not occupy the key,
-- allowing a later legitimate retry.
-- ============================================================================

create unique index if not exists
  mat_ai_student_followup_prepare_dedupe_uidx
on public.mat_ai_tasks (
  (context ->> 'dedupe_key')
)
where
  task_type = 'student_followup_prepare'
  and status in (
    'in_progress',
    'completed'
  )
  and nullif(
    context ->> 'dedupe_key',
    ''
  ) is not null;
