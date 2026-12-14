#!/bin/bash

set -euo pipefail

BUNDLE_ID="uz.travel.my.uzb"
DEVICE="${DEVICE:-booted}"
KIND="${1:-}"

menu_url="https://menuuzbekistan.uz/restaurant/plov-house?lang=uz&utm_source=myuz_nearby"
menu_link="https://myuzb.uz/webViewPage?title=MENU&actionUrl=https%3A%2F%2Fmenuuzbekistan.uz%2Frestaurant%2Fplov-house%3Flang%3Duz%26utm_source%3Dmyuz_nearby"

case "$KIND" in
  content)       data='"type":"nearby","action":"open_content","contentId":"'"${2:-123}"'","deeplink":"https://myuzb.uz/detail?contentId='"${2:-123}"'"' ;;
  menu)          data='"type":"nearby","action":"open_webview","url":"'"$menu_url"'","deeplink":"'"$menu_link"'"' ;;
  notifications) data='"deeplink":"https://myuzb.uz/notifications"' ;;
  notification)  data='"deeplink":"https://myuzb.uz/notifications?notificationId='"${2:-1}"'"' ;;
  prayer)        data='"deeplink":"https://myuzb.uz/prayer-times"' ;;
  city)          data='"deeplink":"https://myuzb.uz/city?cityId='"${2:-1}"'"' ;;
  region)        data='"deeplink":"https://myuzb.uz/region/'"${2:-1}"'"' ;;
  region-detail) data='"deeplink":"https://myuzb.uz/detail?regionId='"${2:-1}"'"' ;;
  category)      data='"deeplink":"https://myuzb.uz/content_by_category?categoryId='"${2:-1}"'&categoryName=Test"' ;;
  pay)           data='"deeplink":"https://myuzb.uz/pay/'"${2:-1}"'"' ;;
  external)      data='"deeplink":"https://example.com"' ;;
  legacy)        data='"type":"nearby","action":"open_content","contentId":"'"${2:-123}"'"' ;;
  legacy-menu)   data='"type":"nearby","action":"open_webview","url":"'"$menu_url"'"' ;;
  empty)         data='"type":"news"' ;;
  *)
    echo "Usage: tools/sim_push.sh <kind> [id]"
    echo "kinds: content menu notifications notification prayer city region region-detail category pay external legacy legacy-menu empty"
    echo "DEVICE=<udid> to target a simulator other than the booted one"
    exit 1
    ;;
esac

payload=$(cat <<JSON
{
  "aps": {
    "alert": { "title": "MyUz test: $KIND", "body": "Bosing: $KIND" },
    "sound": "default",
    "mutable-content": 1
  },
  "gcm.message_id": "sim-$(date +%s)-$RANDOM",
  "click_action": "FLUTTER_NOTIFICATION_CLICK",
  $data
}
JSON
)

echo "$payload" | xcrun simctl push "$DEVICE" "$BUNDLE_ID" -
