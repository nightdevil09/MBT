-- Run in Supabase Dashboard > SQL Editor.
create table if not exists public.bp_readings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  measured_at timestamptz not null,
  systolic integer not null check (systolic between 50 and 300),
  diastolic integer not null check (diastolic between 30 and 200),
  pulse integer check (pulse is null or pulse between 25 and 250),
  notes text check (notes is null or char_length(notes) <= 500),
  created_at timestamptz not null default now(),
  constraint bp_sys_gt_dia check (systolic > diastolic)
);
create index if not exists bp_readings_user_measured_idx on public.bp_readings (user_id, measured_at desc);
alter table public.bp_readings enable row level security;
-- Table privileges are separate from RLS policies; authenticated users need these grants.
grant usage on schema public to authenticated;
grant select, insert, update, delete on table public.bp_readings to authenticated;
drop policy if exists "Users can view their own BP readings" on public.bp_readings;
create policy "Users can view their own BP readings" on public.bp_readings for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists "Users can insert their own BP readings" on public.bp_readings;
create policy "Users can insert their own BP readings" on public.bp_readings for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists "Users can update their own BP readings" on public.bp_readings;
create policy "Users can update their own BP readings" on public.bp_readings for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists "Users can delete their own BP readings" on public.bp_readings;
create policy "Users can delete their own BP readings" on public.bp_readings for delete to authenticated using ((select auth.uid()) = user_id);
