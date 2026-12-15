-- ClassWork 0.2.0 — Independent account schema
-- Run this in Supabase SQL Editor. No school, organization, city, class, or role tables.
-- Use only the public Publishable key in the browser. Never expose service_role/secret keys.

create table if not exists public.cw_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'کاربر',
  bio text not null default '',
  privacy text not null default 'private' check (privacy in ('private','public')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.cw_learning_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  course_id text not null,
  progress integer not null default 0 check (progress between 0 and 100),
  last_position text not null default '',
  updated_at timestamptz not null default now(),
  primary key (user_id, course_id)
);

create table if not exists public.cw_saved_courses (
  user_id uuid not null references auth.users(id) on delete cascade,
  course_id text not null,
  created_at timestamptz not null default now(),
  primary key (user_id, course_id)
);

alter table public.cw_profiles enable row level security;
alter table public.cw_learning_progress enable row level security;
alter table public.cw_saved_courses enable row level security;

drop policy if exists "cw_profiles_select_own" on public.cw_profiles;
create policy "cw_profiles_select_own" on public.cw_profiles
for select to authenticated using (id = auth.uid());

drop policy if exists "cw_profiles_insert_own" on public.cw_profiles;
create policy "cw_profiles_insert_own" on public.cw_profiles
for insert to authenticated with check (id = auth.uid());

drop policy if exists "cw_profiles_update_own" on public.cw_profiles;
create policy "cw_profiles_update_own" on public.cw_profiles
for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

drop policy if exists "cw_progress_own_all" on public.cw_learning_progress;
create policy "cw_progress_own_all" on public.cw_learning_progress
for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

drop policy if exists "cw_saved_own_all" on public.cw_saved_courses;
create policy "cw_saved_own_all" on public.cw_saved_courses
for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

grant select, insert, update on public.cw_profiles to authenticated;
grant select, insert, update, delete on public.cw_learning_progress to authenticated;
grant select, insert, delete on public.cw_saved_courses to authenticated;

-- Email auth setup:
-- Supabase Dashboard > Authentication > Providers > Email.
-- Enable email confirmation. To send a 6-digit code, set the confirmation email template to {{ .Token }}.
-- Configure trusted SMTP for reliable delivery. The app's local demo mode does not require Supabase.
-- Important: Supabase OTP attempt invalidation / global session revocation depend on server-side Auth behavior
-- and project configuration. Do not claim a client-side 30-second timer is server-side OTP invalidation.
-- Device-local profiles and avatar images remain in this browser's local storage in this prototype.
