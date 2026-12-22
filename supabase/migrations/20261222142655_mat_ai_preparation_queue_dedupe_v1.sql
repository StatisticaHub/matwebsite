-- ============================================================================
-- MAT AI PHASE 6D · DURABLE PREPARATION QUEUE DEDUPE
--
-- Reuses the existing MAT AI control plane:
--
--   mat_ai_tasks
--   mat_ai_task_assignments
--   mat_ai_approvals
--
-- No new execution authority is introduced.
--
-- A work_preparation_queue task is an internal preparation request only.
-- It is NOT a mat_ai_work_items.execution_task_id.
-- ============================================================================


-- Exactly one durable Phase 6D preparation task may exist for one queue key.
create unique index
  mat_ai_tasks_work_preparation_queue_key_uidx
on public.mat_ai_tasks (
  (context ->> 'queue_key')
)
where
  task_type = 'work_preparation_queue'
  and context ? 'queue_key';


-- Exactly one work.prepare approval record may exist per preparation task.
create unique index
  mat_ai_approvals_work_prepare_task_uidx
on public.mat_ai_approvals (
  task_id,
  action_key
)
where
  action_key = 'work.prepare';
