-- FR-KING AURA database schema
-- PostgreSQL / Supabase
-- Run this file once in the Supabase SQL editor.

create table if not exists public.app_config (
  id integer primary key default 1,
  data jsonb not null default '{}'::jsonb,
  constraint app_config_single_row check (id = 1)
);

create table if not exists public.licenses (
  id text primary key,
  license_key text not null unique,
  full_name text not null default '',
  phone text not null default '',
  email text not null default '',
  amount text not null default '',
  status text not null default 'pending',
  duration_label text not null default '1 Month',
  expires_at timestamptz,
  lifetime boolean not null default false,
  max_devices integer not null default 1,
  license_devices jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint licenses_valid_status
    check (status in ('pending', 'approved', 'blocked')),
  constraint licenses_positive_device_limit
    check (max_devices >= 1)
);

create table if not exists public.signals (
  id text primary key,
  pair text not null,
  market text,
  timer text,
  mode text,
  direction text not null,
  entry text,
  expiry text,
  accuracy text,
  strength text,
  created_at timestamptz not null default now()
);

create index if not exists licenses_status_idx on public.licenses (status);
create index if not exists licenses_expires_at_idx on public.licenses (expires_at);
create index if not exists licenses_created_at_idx on public.licenses (created_at desc);
create index if not exists signals_created_at_idx on public.signals (created_at desc);
create index if not exists signals_pair_idx on public.signals (pair);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists licenses_set_updated_at on public.licenses;
create trigger licenses_set_updated_at
before update on public.licenses
for each row execute function public.set_updated_at();

alter table public.app_config enable row level security;
alter table public.licenses enable row level security;
alter table public.signals enable row level security;

grant all on table public.app_config to service_role;
grant all on table public.licenses to service_role;
grant all on table public.signals to service_role;
grant usage, select on all sequences in schema public to service_role;

insert into public.app_config (id, data)
values (
  1,
  '{
    "apiKey": "",
    "recoveryEmail": "",
    "supabaseUrl": "",
    "supabaseAnonKey": "",
    "authMode": "local",
    "allowMasterApiKeyBypass": false,
    "whatsappUrl": "",
    "telegramUrl": "",
    "phone": "",
    "developer": ""
  }'::jsonb
)
on conflict (id) do nothing;
