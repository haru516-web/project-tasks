-- 2026-12-10: 作業管理 (work-management) flag for tasks.
-- Independent boolean: tasks flagged in_work are listed in the 作業管理 view,
-- regardless of status (active/hold/working). Existing 対応中 tasks start flagged.
ALTER TABLE public.tasks ADD COLUMN IF NOT EXISTS in_work boolean NOT NULL DEFAULT false;
UPDATE public.tasks SET in_work = true WHERE status = 'working';
