-- «بطاقة الفرد»: الـroster مايرجّعش الاسم الافتراضي.
--   * zad_view_family_roster: 'رب الأسرة' و'فرد من العيلة' (اللي بيخزنهم zad_create_family/zad_join_family) مابقوش بيغلبوا اسم الحساب (zad_users.name).
--   * المستهلك: شيت العضو (family_tabs.dart). ماتلمسناش حاجة تانية في الدالتين.

create or replace function public.zad_view_family_roster()
returns jsonb language plpgsql stable security definer set search_path = public, pg_temp as $$
declare
  v_me uuid := auth.uid();
  r record;
  v_card jsonb;
  v_members jsonb := '[]'::jsonb;
begin
  if v_me is null then raise exception 'not_authenticated' using errcode = '42501'; end if;
  for r in
    select x.* from (
      select distinct on (f.user_id) f.id, f.user_id, f.role, f.created_at,
             coalesce(nullif(nullif(nullif(btrim(f.alias), ''), 'فرد من العيلة'), 'رب الأسرة'), nullif(btrim(u.name), '')) as name
        from public.family_members f
        left join public.zad_users u on u.id = f.user_id
       where f.user_id is not null
         and f.family_id in (select a.family_id from public.family_members a where a.user_id = v_me)
       order by f.user_id, f.created_at, f.id
    ) x
    order by (x.user_id = v_me) desc, x.created_at, x.id
  loop
    v_card := public.zad_member_card(r.user_id);
    continue when v_card is null;
    v_members := v_members || jsonb_build_array(jsonb_build_object(
      'id', r.id, 'user_id', r.user_id, 'is_me', r.user_id = v_me, 'name', r.name,
      -- مفتاح zad_view_family(p_member_id): فرد البيت (zad_household_members) عند المشاهد المربوط بالحساب ده، أو «أنا». null لو مفيش.
      'household_member_id', (select h.id from public.zad_household_members h
                               where h.user_id = v_me and h.archived_at is null
                                 and ((h.kind = 'self' and r.user_id = v_me) or h.linked_user_id = r.user_id)
                               order by (h.kind = 'self') desc, h.created_at limit 1),
      'kind', case when r.role = 'child' then 'child' else 'adult' end,
      'role', v_card -> 'role', 'avatar', v_card -> 'avatar', 'last_seen_at', v_card -> 'last_seen_at',
      'missed_doses', v_card -> 'missed_doses', 'open_tasks', v_card -> 'open_tasks'));
  end loop;
  return jsonb_build_object('ok', true, 'view', 'family_roster', 'members', v_members, 'available_actions', '[]'::jsonb);
end $$;
revoke all on function public.zad_view_family_roster() from public, anon;
grant execute on function public.zad_view_family_roster() to authenticated;
