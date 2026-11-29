-- «بطاقة الفرد»: family.member_profile_set بيعدّي من zad_commit_my_intent. بعد سلسلة family_buttons:
-- events_ledger_scaffold، events_ledger، household_traits، member_facts، events_trace_id، family_buttons_scaffold،
-- 20261129050000، 20261129210000، وبعدين الملف ده.
\set ON_ERROR_STOP on

create function pg_temp.check(ok boolean, msg text) returns void language plpgsql as $$
begin if ok is not true then raise exception 'FAILED: %', msg; end if; end $$;

-- أب (admin)، أم (member)، بنت قاصر (child)، وعيلة تانية فيها غريب (admin).
insert into auth.users values ('aaaaaaaa-0000-0000-0000-00000000000a'), ('aaaaaaaa-0000-0000-0000-00000000000b'),
  ('aaaaaaaa-0000-0000-0000-00000000000c'), ('aaaaaaaa-0000-0000-0000-00000000000d');
insert into public.zad_users (id, name) values ('aaaaaaaa-0000-0000-0000-00000000000a', 'بابا'), ('aaaaaaaa-0000-0000-0000-00000000000b', 'ماما'),
  ('aaaaaaaa-0000-0000-0000-00000000000c', 'سارة'), ('aaaaaaaa-0000-0000-0000-00000000000d', 'غريب');
insert into public.family_groups (id) values ('f0000000-0000-0000-0000-00000000000f'), ('f0000000-0000-0000-0000-0000000000a0');
insert into public.family_members (id, family_id, user_id, role, alias) values
  ('a1000000-0000-0000-0000-000000000001', 'f0000000-0000-0000-0000-00000000000f', 'aaaaaaaa-0000-0000-0000-00000000000a', 'admin', 'رب الأسرة'),
  ('a1000000-0000-0000-0000-000000000002', 'f0000000-0000-0000-0000-00000000000f', 'aaaaaaaa-0000-0000-0000-00000000000b', 'member', 'فرد من العيلة'),
  ('a1000000-0000-0000-0000-000000000003', 'f0000000-0000-0000-0000-00000000000f', 'aaaaaaaa-0000-0000-0000-00000000000c', 'child', 'فرد من العيلة'),
  ('a1000000-0000-0000-0000-000000000004', 'f0000000-0000-0000-0000-0000000000a0', 'aaaaaaaa-0000-0000-0000-00000000000d', 'admin', 'غريب');

-- ── الأب (admin) بيسمّي البنت وبيختارلها أفاتار
select set_config('request.jwt.claims', '{"role":"authenticated","sub":"aaaaaaaa-0000-0000-0000-00000000000a"}', false);
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:1',
  '{"member_id":"a1000000-0000-0000-0000-000000000003","alias":"  سارة  ","avatar_emoji":"👧"}', null, 'trace-prof-1') ->> 'ok')::boolean, 'admin names the child');
select pg_temp.check((select alias = 'سارة' and avatar_emoji = '👧' from public.family_members where id = 'a1000000-0000-0000-0000-000000000003'), 'row written, name trimmed');
select pg_temp.check((select source = 'manual' and trace_id = 'trace-prof-1' from public.zad_events where client_event_id = 'prof:1'), 'ledger: manual + trace');
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:1',
  '{"member_id":"a1000000-0000-0000-0000-000000000003","alias":"x"}') ->> 'duplicate')::boolean, 'replay is duplicate');
select pg_temp.check((select alias from public.family_members where id = 'a1000000-0000-0000-0000-000000000003') = 'سارة', 'replay wrote nothing');

-- فقط alias: الأفاتار مايتلمسش. null = مسح.
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:2',
  '{"member_id":"a1000000-0000-0000-0000-000000000003","alias":null}') ->> 'ok')::boolean, 'alias cleared with null');
select pg_temp.check((select alias is null and avatar_emoji = '👧' from public.family_members where id = 'a1000000-0000-0000-0000-000000000003'), 'cleared alias, avatar untouched');

-- رفض
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:3',
  '{"member_id":"a1000000-0000-0000-0000-000000000004","alias":"x"}') ->> 'reason') = 'member_not_found', 'other family reads as missing');
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:4',
  '{"member_id":"a1000000-0000-0000-0000-000000000003"}') ->> 'reason') = 'bad_payload', 'nothing to set');
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:5',
  jsonb_build_object('member_id', 'a1000000-0000-0000-0000-000000000003', 'alias', repeat('ا', 41))) ->> 'reason') = 'name_invalid', 'name over 40');
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:6',
  jsonb_build_object('member_id', 'a1000000-0000-0000-0000-000000000003', 'avatar_emoji', repeat('😀', 17))) ->> 'reason') = 'avatar_invalid', 'avatar over 16 chars');
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:7',
  '{"member_id":"not-a-uuid","alias":"x"}') ->> 'reason') = 'member_not_found', 'bad id reads as missing');

-- ── الأم (member): نفسها آه، غيرها لأ
select set_config('request.jwt.claims', '{"role":"authenticated","sub":"aaaaaaaa-0000-0000-0000-00000000000b"}', false);
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:8',
  '{"member_id":"a1000000-0000-0000-0000-000000000002","alias":"ماما","avatar_emoji":"👩"}') ->> 'ok')::boolean, 'member edits herself');
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:9',
  '{"member_id":"a1000000-0000-0000-0000-000000000003","alias":"x"}') ->> 'reason') = 'not_allowed', 'member cannot rename someone else');
select pg_temp.check((select alias from public.family_members where id = 'a1000000-0000-0000-0000-000000000003') is null, 'refused edit wrote nothing');

-- ── البنت (child): نفسها بس
select set_config('request.jwt.claims', '{"role":"authenticated","sub":"aaaaaaaa-0000-0000-0000-00000000000c"}', false);
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:10',
  '{"member_id":"a1000000-0000-0000-0000-000000000003","alias":"سوسو"}') ->> 'ok')::boolean, 'child edits herself');
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:11',
  '{"member_id":"a1000000-0000-0000-0000-000000000002","alias":"x"}') ->> 'reason') = 'not_allowed', 'child cannot rename a parent');

-- ── الغريب (عيلة تانية) مايشوفش عيلتنا
select set_config('request.jwt.claims', '{"role":"authenticated","sub":"aaaaaaaa-0000-0000-0000-00000000000d"}', false);
select pg_temp.check((public.zad_commit_my_intent('family.member_profile_set', 'prof:12',
  '{"member_id":"a1000000-0000-0000-0000-000000000003","alias":"x"}') ->> 'reason') = 'member_not_found', 'stranger reads our member as missing');

select 'member_profile_door_test: all checks passed' as result;
