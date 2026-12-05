-- Minimal stand-ins for what 20261228000000 reads. Scratch only, never against live.
\set ON_ERROR_STOP on
create table public.zad_users (id uuid primary key, country text);
create table public.zad_entitlements (user_id uuid primary key, tier text not null default 'free');
create function public.zad_entitlement_refresh(p_user uuid) returns public.zad_entitlements language sql as $$
  select * from public.zad_entitlements where user_id = p_user $$;
create function public.zad_market_timezone(p_country text) returns text language sql immutable as $$ select coalesce(p_country, 'UTC') $$;
create table public.zad_rate_gate (
  user_id uuid not null, bucket text not null, minute_start timestamptz not null default now(), minute_count int not null default 0,
  day date not null default (now() at time zone 'utc')::date, day_count int not null default 0, primary key (user_id, bucket));
do $$ begin
  if not exists (select 1 from pg_roles where rolname = 'anon') then create role anon; end if;
  if not exists (select 1 from pg_roles where rolname = 'authenticated') then create role authenticated; end if;
  if not exists (select 1 from pg_roles where rolname = 'service_role') then create role service_role; end if;
end $$;
