-- 2026-12-13: add 緊急 (emergency) priority above 最重要 (red).
-- UI: pitch-black card + red frame.
ALTER TABLE public.tasks DROP CONSTRAINT IF EXISTS tasks_priority_check;
ALTER TABLE public.tasks ADD CONSTRAINT tasks_priority_check CHECK (priority IN ('emergency','red','yellow','green'));
