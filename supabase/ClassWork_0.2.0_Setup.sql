-- ClassWork 0.2.0 — Independent account schema
-- Fresh-project setup. For an already-migrated project, this script is idempotent.
-- Browser clients must use only the public Publishable key. Never expose secret/service_role keys.

create table if not exists public.cw_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'کاربر',
  bio text not null default '',
  privacy text not null default 'private' check (privacy in ('private','public')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.cw_profiles add column if not exists bio text not null default '';
alter table public.cw_profiles add column if not exists privacy text not null default 'private';
alter table public.cw_profiles add column if not exists updated_at timestamptz not null default now();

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

drop policy if exists "profile read self" on public.cw_profiles;
drop policy if exists "profile insert self" on public.cw_profiles;
drop policy if exists "profile update self" on public.cw_profiles;
create policy "profile read self" on public.cw_profiles
for select to authenticated using ((select auth.uid()) = id);
create policy "profile insert self" on public.cw_profiles
for insert to authenticated with check ((select auth.uid()) = id);
create policy "profile update self" on public.cw_profiles
for update to authenticated using ((select auth.uid()) = id)
with check ((select auth.uid()) = id);

drop policy if exists "progress read own" on public.cw_learning_progress;
drop policy if exists "progress insert own" on public.cw_learning_progress;
drop policy if exists "progress update own" on public.cw_learning_progress;
drop policy if exists "progress delete own" on public.cw_learning_progress;
create policy "progress read own" on public.cw_learning_progress
for select to authenticated using ((select auth.uid()) = user_id);
create policy "progress insert own" on public.cw_learning_progress
for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "progress update own" on public.cw_learning_progress
for update to authenticated using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);
create policy "progress delete own" on public.cw_learning_progress
for delete to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "saved read own" on public.cw_saved_courses;
drop policy if exists "saved insert own" on public.cw_saved_courses;
drop policy if exists "saved delete own" on public.cw_saved_courses;
create policy "saved read own" on public.cw_saved_courses
for select to authenticated using ((select auth.uid()) = user_id);
create policy "saved insert own" on public.cw_saved_courses
for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "saved delete own" on public.cw_saved_courses
for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.cw_profiles from public, anon, authenticated;
revoke all on public.cw_learning_progress from public, anon, authenticated;
revoke all on public.cw_saved_courses from public, anon, authenticated;
grant select, insert, update on public.cw_profiles to authenticated;
grant select, insert, update, delete on public.cw_learning_progress to authenticated;
grant select, insert, delete on public.cw_saved_courses to authenticated;

-- Keep the Auth trigger aligned with the independent profile table.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = ''
as $function$
begin
  insert into public.cw_profiles (id, display_name, bio, privacy)
  values (
    new.id,
    coalesce(nullif(new.raw_user_meta_data ->> 'display_name', ''),
             nullif(split_part(coalesce(new.email, ''), '@', 1), ''),
             'کاربر'),
    '', 'private'
  )
  on conflict (id) do nothing;
  return new;
end;
$function$;
revoke all on function public.handle_new_user() from public, anon, authenticated;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute function public.handle_new_user();

create or replace function public.cw_set_updated_at()
returns trigger language plpgsql set search_path = ''
as $function$
begin
  new.updated_at = now();
  return new;
end;
$function$;
drop trigger if exists cw_profiles_set_updated_at on public.cw_profiles;
create trigger cw_profiles_set_updated_at before update on public.cw_profiles
for each row execute function public.cw_set_updated_at();
revoke all on function public.cw_set_updated_at() from public, anon, authenticated;

-- Dashboard: Authentication → Sign In / Providers → enable Anonymous Sign-Ins.
-- Keep Email enabled. For six-digit email confirmation, configure the confirmation
-- template to use {{ .Token }} and configure trusted SMTP before public launch.
-- Anonymous users cannot recover their account after signing out or clearing browser data.
