-- Tunisia Ways provider application inbox
-- Run in Supabase Dashboard > SQL Editor after the initial schema.
create table if not exists public.partner_applications (
  id uuid primary key default gen_random_uuid(),
  business_name text not null check (char_length(trim(business_name)) between 2 and 160),
  contact_person text not null check (char_length(trim(contact_person)) between 2 and 120),
  contact text not null check (char_length(trim(contact)) between 3 and 180),
  city text not null check (char_length(trim(city)) between 2 and 120),
  service_category text not null check (char_length(trim(service_category)) between 2 and 80),
  service_details text,
  status text not null default 'pending' check (status in ('pending','reviewing','approved','rejected')),
  created_at timestamptz not null default now()
);

alter table public.partner_applications enable row level security;
drop policy if exists "Anyone can submit a provider application" on public.partner_applications;
create policy "Anyone can submit a provider application"
on public.partner_applications for insert
to anon, authenticated
with check (true);

revoke all on table public.partner_applications from anon, authenticated;
grant insert on table public.partner_applications to anon, authenticated;
