-- 2026-12-10: 要確認 (needs-check) flag for tasks.
-- Independent boolean (can coexist with status active/hold/working);
-- shown as a red frame only, like 対応中's blue frame.
ALTER TABLE public.tasks ADD COLUMN IF NOT EXISTS needs_check boolean NOT NULL DEFAULT false;
