-- 2026-12-04 追加マイグレーション: 完了タスクの1週間自動削除 + プロジェクト別タスク番号
-- Supabase SQL Editor で実行済み (2026-12-04 23:36 JST)

-- 完了日時 (チェックした時刻を記録し、1週間後に削除するため)
alter table public.tasks add column if not exists completed_at timestamptz;
update public.tasks set completed_at = now() where completed = true and completed_at is null;

-- サーバー側の定期削除 (毎日3時に1週間過ぎた完了タスクを完全削除)
create extension if not exists pg_cron;
select cron.unschedule('delete-old-completed-tasks') where exists (select 1 from cron.job where jobname = 'delete-old-completed-tasks');
select cron.schedule('delete-old-completed-tasks', '0 3 * * *', $$delete from public.tasks where completed = true and completed_at is not null and completed_at < now() - interval '7 days'$$);

-- プロジェクト別タスク番号 (古い順に採番、削除されても番号は再利用しない)
alter table public.tasks add column if not exists number int;
alter table public.projects add column if not exists next_task_number int not null default 1;
with ordered as (select id, row_number() over (partition by project_id order by created_at, id) as rn from public.tasks)
update public.tasks t set number = o.rn from ordered o where o.id = t.id and t.number is null;
update public.projects p set next_task_number = coalesce((select max(number) from public.tasks where project_id = p.id), 0) + 1;
