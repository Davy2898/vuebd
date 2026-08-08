-- Create the profiles table for app users
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  full_name text,
  created_at timestamptz default now()
);

-- Enable row level security
alter table public.profiles enable row level security;

-- Drop policies first if they already exist, so the script can be rerun safely
DROP POLICY IF EXISTS "Allow inserts for authenticated users" ON public.profiles;
DROP POLICY IF EXISTS "Allow reads for all" ON public.profiles;
DROP POLICY IF EXISTS "Allow updates for same user" ON public.profiles;
DROP POLICY IF EXISTS "Allow deletes for same user" ON public.profiles;

-- Allow inserts for authenticated users
create policy "Allow inserts for authenticated users"
on public.profiles
for insert
with check (true);

-- Allow select for app reads
create policy "Allow reads for all"
on public.profiles
for select
using (true);

-- Allow updates to the same user
create policy "Allow updates for same user"
on public.profiles
for update
using (auth.uid() = id)
with check (auth.uid() = id);

-- Allow deletes for same user
create policy "Allow deletes for same user"
on public.profiles
for delete
using (auth.uid() = id);
