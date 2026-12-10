-- 2026-12-10: per-memo checkbox state (checked = strikethrough in the UI).
ALTER TABLE public.memos ADD COLUMN IF NOT EXISTS checked boolean NOT NULL DEFAULT false;
ALTER TABLE public.task_memos ADD COLUMN IF NOT EXISTS checked boolean NOT NULL DEFAULT false;
