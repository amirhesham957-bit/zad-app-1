-- «بطاقة الفرد»: الـroster مايرجّعش الاسم الافتراضي (20261129210100), on a scratch database:
--   scratch_scaffold, view_rpcs_scaffold, visibility_matrix_scaffold, family_roster_scaffold,
--   20261001130000, 20261127140000, 20261127150000, 20261128190000, 20261129110000, 20261129210100, then this file.
-- Raises on the first failed check; each passing one prints "ok:".
\set ON_ERROR_STOP on
do $$ begin
  if exists (select 1 from pg_namespace where nspname in ('storage', 'supabase_functions', 'realtime')) then
    raise exception 'scratch database only — this is a real Supabase database';
  end if;
end $$;

\set QUIET 1
create or replace function pg_temp.check(cond boolean, label text) returns void language plpgsql as $$
begin if not coalesce(cond, false) then raise exception 'FAIL: %', label; end if; raise notice 'ok: %', label; end $$;
create or replace function pg_temp.who(p uuid) returns void language plpgsql as $$
begin reset role; perform set_config('request.jwt.claims', json_build_object('sub', p, 'role', 'authenticated')::text, false); set role authenticated; end $$;
grant execute on function pg_temp.who(uuid) to authenticated;
grant execute on function pg_temp.check(boolean, text) to authenticated;
create or replace function pg_temp.entry(p_who uuid) returns jsonb language sql as $$
  select e from jsonb_array_elements(public.zad_view_family_roster() -> 'members') e where e ->> 'user_id' = p_who::text $$;
grant execute on function pg_temp.entry(uuid) to authenticated;
\set a '''00000000-0000-0000-0000-0000000000a1'''
\set b '''00000000-0000-0000-0000-0000000000b1'''
\set c '''00000000-0000-0000-0000-0000000000c1'''
\set fam '''00000000-0000-0000-0000-0000000000f1'''

-- a = admin whose stored alias is the server default; b = member with the other default; c = a typed alias.
insert into auth.users values (:a), (:b), (:c);
insert into public.family_groups (id) values (:fam);
insert into public.family_members (id, family_id, user_id, role, alias) values
  (gen_random_uuid(), :fam, :a, 'admin', 'رب الأسرة'),
  (gen_random_uuid(), :fam, :b, 'member', 'فرد من العيلة'),
  (gen_random_uuid(), :fam, :c, 'member', 'خالتو');
insert into public.zad_users (id, name) values (:a, 'أحمد'), (:b, 'بسمة'), (:c, 'جمال');
\set QUIET 0

select pg_temp.who(:a);
select pg_temp.check(pg_temp.entry(:a) ->> 'name' = 'أحمد', 'default alias «رب الأسرة» gives way to the account name');
select pg_temp.check(pg_temp.entry(:b) ->> 'name' = 'بسمة', 'default alias «فرد من العيلة» gives way to the account name');
select pg_temp.check(pg_temp.entry(:c) ->> 'name' = 'خالتو', 'a typed alias still wins');

-- a blank alias and a missing account name still read as null (the client then shows the role)
reset role;
update public.family_members set alias = '  ' where user_id = :c;
update public.zad_users set name = null where id = :c;
select pg_temp.who(:a);
select pg_temp.check(pg_temp.entry(:c) -> 'name' = 'null'::jsonb or pg_temp.entry(:c) ->> 'name' is null, 'blank alias and no account name → null');
