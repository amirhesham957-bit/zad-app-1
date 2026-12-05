-- سقف تحليل الصور للمجاني (قرار المالك ٢٠٢٦-١٢-٠٥): عدد في اليوم بتوقيت العميل، فوق رصيد المحاولات الموجود.
--   * العدد نفسه من السيرفر (FREE_PHOTOS_PER_DAY في zad-core-intelligence/meter.ts) وبيتبعت p_limit.
--   * ذرّي: صف zad_rate_gate (bucket photo_free) مقفول for update. المرفوض مابيتحسبش.
--   * المدفوع مابيتعدّش. قراءة فشلت أو رجعت فاضية بترجع (zad_free_photo_refund).

create or replace function public.zad_free_photo_day(p_user uuid)
returns date language sql stable security definer set search_path = public as $$
  select (now() at time zone coalesce(
    (select public.zad_market_timezone(u.country) from public.zad_users u where u.id = p_user), 'UTC'))::date;
$$;
revoke all on function public.zad_free_photo_day(uuid) from public, anon, authenticated;

-- p_peek: بيقول فاضل ولا لأ من غير ما يعدّ.
create or replace function public.zad_free_photo_take(p_user uuid, p_limit int, p_peek boolean default false)
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  e public.zad_entitlements;
  v_day date;
  v_row public.zad_rate_gate;
  v_used int;
begin
  e := public.zad_entitlement_refresh(p_user);
  if e.tier is distinct from 'free' then
    return jsonb_build_object('ok', true, 'counted', false);
  end if;
  v_day := public.zad_free_photo_day(p_user);
  insert into public.zad_rate_gate (user_id, bucket, day, day_count) values (p_user, 'photo_free', v_day, 0)
  on conflict (user_id, bucket) do nothing;
  select * into v_row from public.zad_rate_gate where user_id = p_user and bucket = 'photo_free' for update;
  v_used := case when v_row.day = v_day then v_row.day_count else 0 end;
  if v_used >= greatest(p_limit, 0) then
    return jsonb_build_object('ok', false, 'counted', false, 'used', v_used);
  end if;
  if p_peek then
    return jsonb_build_object('ok', true, 'counted', false, 'used', v_used);
  end if;
  update public.zad_rate_gate set day = v_day, day_count = v_used + 1 where user_id = p_user and bucket = 'photo_free';
  return jsonb_build_object('ok', true, 'counted', true, 'used', v_used + 1);
end $$;
revoke all on function public.zad_free_photo_take(uuid, int, boolean) from public, anon, authenticated;
grant execute on function public.zad_free_photo_take(uuid, int, boolean) to service_role;

create or replace function public.zad_free_photo_refund(p_user uuid)
returns void language sql security definer set search_path = public as $$
  update public.zad_rate_gate set day_count = greatest(day_count - 1, 0)
   where user_id = p_user and bucket = 'photo_free' and day = public.zad_free_photo_day(p_user);
$$;
revoke all on function public.zad_free_photo_refund(uuid) from public, anon, authenticated;
grant execute on function public.zad_free_photo_refund(uuid) to service_role;
