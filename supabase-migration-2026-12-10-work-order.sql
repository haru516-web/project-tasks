-- 2026-12-10: manual ordering inside the 作業管理 (work management) view.
-- work_order is the position (1..N) among in_work tasks, set by drag reorder.
ALTER TABLE public.tasks ADD COLUMN IF NOT EXISTS work_order integer;
WITH ordered AS (
  SELECT id, ROW_NUMBER() OVER (
    ORDER BY CASE priority WHEN 'red' THEN 0 WHEN 'yellow' THEN 1 WHEN 'green' THEN 2 ELSE 3 END, sort_order, id
  ) AS rn
  FROM public.tasks WHERE in_work = true
)
UPDATE public.tasks t SET work_order = o.rn FROM ordered o WHERE t.id = o.id;
