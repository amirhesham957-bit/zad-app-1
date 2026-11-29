#!/usr/bin/env bash
# يحفظ رابط OneLink من لوحة SHEIN كعرض لـEG وSA وALL (shein-link-converter، action: save).
# الاستعمال:
#   SUPABASE_URL=https://<ref>.supabase.co SUPABASE_SERVICE_ROLE_KEY=<key> \
#     scripts/shein_save_onelink.sh "https://onelink.shein.com/..." "عنوان العرض"
# الدالة بتفتح الرابط وتتأكد إن فيه koc_id = SHEIN_AFFILIATE_ID قبل الحفظ؛ لو لا بترفض (not_our_affiliate_id).
set -euo pipefail
: "${SUPABASE_URL:?}" "${SUPABASE_SERVICE_ROLE_KEY:?}"
url="${1:?onelink url}"; title="${2:-عرض SHEIN}"
body=$(jq -n --arg u "$url" --arg t "$title" \
  '{action:"save",offer:{title:$t,url:$u,target_countries:["EG","SA","ALL"]}}')
curl -sS -X POST "$SUPABASE_URL/functions/v1/shein-link-converter" \
  -H "Authorization: Bearer $SUPABASE_SERVICE_ROLE_KEY" -H "content-type: application/json" -d "$body"
echo
