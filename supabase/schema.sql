-- Eventify database schema (run in Supabase SQL Editor)
create extension if not exists pgcrypto;
create table if not exists public.events (
 id uuid primary key default gen_random_uuid(),
 name text not null, description text, event_date date not null, event_time time,
 venue text, category text, ticket_price numeric(10,2) not null default 0,
 capacity integer not null default 100, status text not null default 'draft'
 check(status in ('draft','published','cancelled','completed')),
 created_at timestamptz not null default now()
);
create table if not exists public.registrations (
 id uuid primary key default gen_random_uuid(),
 event_id uuid not null references public.events(id) on delete cascade,
 attendee_name text not null, attendee_email text not null,
 ticket_code text unique not null default ('EVT-' || upper(substr(encode(gen_random_bytes(6),'hex'),1,10))),
 ticket_type text not null default 'General',
 amount_paid numeric(10,2) not null default 0,
 payment_status text not null default 'pending'
 check(payment_status in ('pending','paid','refunded','failed')),
 checked_in boolean not null default false,
 checked_in_at timestamptz,
 created_at timestamptz not null default now()
);
create index if not exists registrations_event_id_idx on public.registrations(event_id);
create index if not exists registrations_ticket_code_idx on public.registrations(ticket_code);
-- Production note: enable RLS and add organizer-scoped policies before using real attendee data.
alter table public.events enable row level security;
alter table public.registrations enable row level security;
