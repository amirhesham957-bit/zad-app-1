-- سقف الصور المجاني. After: free_photo_cap_scaffold.sql ; 20261228000000_free_photo_cap.sql.
\set ON_ERROR_STOP on
do $$
declare
  free uuid := gen_random_uuid();
  paid uuid := gen_random_uuid();
begin
  assert not has_function_privilege('authenticated', 'public.zad_free_photo_take(uuid,int,boolean)', 'execute'), 'customers can take';
  assert has_function_privilege('service_role', 'public.zad_free_photo_refund(uuid)', 'execute'), 'service cannot refund';
  insert into public.zad_users values (free, 'Africa/Cairo'), (paid, null);
  insert into public.zad_entitlements values (free, 'free'), (paid, 'pro');

  for i in 1 .. 3 loop
    assert (public.zad_free_photo_take(free, 3) ->> 'counted')::boolean, 'within the cap';
  end loop;
  assert not (public.zad_free_photo_take(free, 3) ->> 'ok')::boolean, 'the fourth is refused';
  assert not (public.zad_free_photo_take(free, 3, true) ->> 'ok')::boolean, 'peek says so too';
  assert (select day_count from public.zad_rate_gate where user_id = free) = 3, 'a refusal is not counted';

  perform public.zad_free_photo_refund(free);
  assert (public.zad_free_photo_take(free, 3, true) ->> 'ok')::boolean, 'refunded';
  assert (select day_count from public.zad_rate_gate where user_id = free) = 2, 'peek does not count';

  update public.zad_rate_gate set day = day - 1, day_count = 3 where user_id = free;
  assert (public.zad_free_photo_take(free, 3) ->> 'used')::int = 1, 'a new local day starts over';

  for i in 1 .. 5 loop
    assert (public.zad_free_photo_take(paid, 3) ->> 'ok')::boolean, 'paid is untouched';
  end loop;
  assert not exists (select 1 from public.zad_rate_gate where user_id = paid), 'paid is not counted';
end $$;
\echo free_photo_cap_test: all checks passed
