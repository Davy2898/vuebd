-- LiverCare database schema for Supabase
-- Run this entire file in: Supabase Dashboard > SQL Editor > New query.
-- This is safe to re-run in a development project.

create extension if not exists pgcrypto;

-- One application profile per Supabase Auth user.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  full_name text,
  created_at timestamptz not null default now()
);

-- Create the profile securely when Auth creates a user. This also works when
-- email confirmation is enabled and the browser has no authenticated session yet.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, email, full_name)
  values (new.id, new.email, coalesce(new.raw_user_meta_data ->> 'full_name', ''))
  on conflict (id) do update set
    email = excluded.email,
    full_name = excluded.full_name;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

create table if not exists public.patients (
  id uuid primary key default gen_random_uuid(),
  patient_number text not null unique,
  full_name text not null,
  gender text,
  date_of_birth date,
  age integer check (age is null or age between 0 and 150),
  nationality text,
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.appointments (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  scheduled_at timestamptz not null,
  test_type text,
  status text not null default 'កំពុងរង់ចាំ'
    check (status in ('កំពុងរង់ចាំ', 'កំពុងពិនិត្យ', 'បន្ទាន់', 'រួចរាល់')),
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now()
);

create table if not exists public.opd_visits (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  appointment_id uuid references public.appointments(id) on delete set null,
  history_notes text,
  blood_pressure text,
  pulse integer,
  respiratory_rate integer,
  temperature numeric(4,1),
  oxygen_saturation integer,
  height_cm numeric(5,1),
  weight_kg numeric(5,1),
  swollen boolean not null default false,
  physical_notes text[],
  investigation text,
  main_diagnosis text,
  main_icd_code text,
  other_diagnosis text,
  other_icd_code text,
  treatment text,
  follow_up_at timestamptz,
  physician_name text,
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists appointments_scheduled_at_idx on public.appointments (scheduled_at);
create index if not exists appointments_patient_id_idx on public.appointments (patient_id);
create index if not exists opd_visits_patient_id_idx on public.opd_visits (patient_id);

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end;
$$;

drop trigger if exists patients_set_updated_at on public.patients;
create trigger patients_set_updated_at before update on public.patients
for each row execute procedure public.set_updated_at();
drop trigger if exists opd_visits_set_updated_at on public.opd_visits;
create trigger opd_visits_set_updated_at before update on public.opd_visits
for each row execute procedure public.set_updated_at();

-- Medical records must only be available to signed-in staff.
alter table public.profiles enable row level security;
alter table public.patients enable row level security;
alter table public.appointments enable row level security;
alter table public.opd_visits enable row level security;

-- Remove legacy permissive policies from the previous starter schema.
drop policy if exists "Allow inserts for authenticated users" on public.profiles;
drop policy if exists "Allow reads for all" on public.profiles;
drop policy if exists "Allow updates for same user" on public.profiles;
drop policy if exists "Allow deletes for same user" on public.profiles;
drop policy if exists "Users can read their own profile" on public.profiles;
drop policy if exists "Users can update their own profile" on public.profiles;
create policy "Users can read their own profile" on public.profiles
  for select to authenticated using (auth.uid() = id);
create policy "Users can update their own profile" on public.profiles
  for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

drop policy if exists "Staff can manage patients" on public.patients;
drop policy if exists "Staff can manage appointments" on public.appointments;
drop policy if exists "Staff can manage OPD visits" on public.opd_visits;
create policy "Staff can manage patients" on public.patients
  for all to authenticated using (true) with check (true);
create policy "Staff can manage appointments" on public.appointments
  for all to authenticated using (true) with check (true);
create policy "Staff can manage OPD visits" on public.opd_visits
  for all to authenticated using (true) with check (true);
