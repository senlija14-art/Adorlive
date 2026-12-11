
-- ADOR LIVE DATABASE
-- User profiles and automatic profile creation

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text unique not null,
  display_name text not null default 'Ador User',
  avatar_url text,
  bio text not null default '',
  country text not null default 'Bangladesh',
  level integer not null default 1 check (level >= 1),
  coins bigint not null default 0 check (coins >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

-- Authenticated users can view profiles.
drop policy if exists "Profiles are viewable by authenticated users"
on public.profiles;

create policy "Profiles are viewable by authenticated users"
on public.profiles
for select
to authenticated
using (true);

-- Users can update only their own profile.
drop policy if exists "Users can update their own profile"
on public.profiles;

create policy "Users can update their own profile"
on public.profiles
for update
to authenticated
using (auth.uid() = id)
with check (auth.uid() = id);

-- Create a profile automatically after signup.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  generated_username text;
  generated_name text;
begin
  generated_username :=
    'user_' || replace(new.id::text, '-', '');

  generated_name :=
    coalesce(
      nullif(new.raw_user_meta_data ->> 'display_name', ''),
      nullif(split_part(new.email, '@', 1), ''),
      'Ador User'
    );

  insert into public.profiles (
    id,
    username,
    display_name
  )
  values (
    new.id,
    generated_username,
    generated_name
  );

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;

create trigger on_auth_user_created
after insert on auth.users
for each row
execute function public.handle_new_user();
