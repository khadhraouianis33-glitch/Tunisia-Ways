-- Tunisia Ways initial booking inbox
-- Run this complete script in Supabase Dashboard > SQL Editor > New query.
create extension if not exists pgcrypto;

create table if not exists public.bookings (
  id uuid primary key default gen_random_uuid(),
  guest_name text not null check (char_length(trim(guest_name)) between 2 and 120),
  contact text not null check (char_length(trim(contact)) between 3 and 180),
  preferred_date date,
  traveller_count text not null,
  service text not null check (char_length(trim(service)) between 2 and 240),
  notes text,
  status text not null default 'pending' check (status in ('pending','confirmed','cancelled')),
  created_at timestamptz not null default now()
);

alter table public.bookings enable row level security;

-- Visitors may submit booking requests, but the public website cannot read
-- the bookings table or change booking statuses.
drop policy if exists "Anyone can submit a booking request" on public.bookings;
create policy "Anyone can submit a booking request"
on public.bookings for insert
to anon, authenticated
with check (true);

revoke all on table public.bookings from anon, authenticated;
grant insert on table public.bookings to anon, authenticated;
