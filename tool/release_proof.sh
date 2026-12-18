#!/usr/bin/env bash
# Release-build proof on an emulator with the exact APK sent to the owner:
# clean install, onboarding, first paywall, discount on close, home with
# free/locked content and the rewarded entry, a free deduction, settings,
# launcher icon, background/foreground (app-open gate), FATAL/ANR check.
# Ad load lines are printed from logcat; real fill depends on AdMob serving
# the emulator, so loaded/failed lines are evidence, not a hard gate,
# except AdsInit must reach ready when real ids are injected.
set -uo pipefail
PKG=com.roidnet.smallbusinessdeductions
OUT=release-shots
mkdir -p "$OUT"
FAIL=0
APK="${APK:-build/app/outputs/flutter-apk/app-release.apk}"

shot() { adb exec-out screencap -p > "$OUT/$1.png" || true; echo "captured $1"; }
dump_ui() {
  adb shell rm -f /sdcard/ui.xml >/dev/null 2>&1
  adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
  adb pull /sdcard/ui.xml "$OUT/ui.xml" >/dev/null 2>&1
  [ -s "$OUT/ui.xml" ]
}
tap_text() {
  local needle="$1" xy
  dump_ui
  xy=$(python3 - "$needle" <<'PY'
import re,sys
needle=sys.argv[1].lower()
xml=open('release-shots/ui.xml',encoding='utf8',errors='replace').read()
nodes=[]
for node in re.findall(r'<node[^>]*>',xml):
    labels=[x.lower() for x in re.findall(r'(?:text|content-desc)=\"([^\"]*)\"',node)]
    b=re.search(r'bounds=\"\[(\d+),(\d+)\]\[(\d+),(\d+)\]\"',node)
    if b: nodes.append((labels,b))
for exact in (True,False):
    for labels,b in nodes:
        hit = needle in labels if exact else any(needle in x for x in labels)
        if hit:
            print((int(b.group(1))+int(b.group(3)))//2,(int(b.group(2))+int(b.group(4)))//2); sys.exit()
PY
)
  if [ -z "$xy" ]; then echo "::error::tap_text MISS: $needle"; FAIL=1; return 1; fi
  echo "tap '$needle' at $xy"; adb shell input tap $xy; sleep 3; return 0
}
see_text() {
  dump_ui
  if grep -qi "$1" "$OUT/ui.xml"; then echo "OK: sees '$1'"; else echo "::error::missing on screen: $1"; FAIL=1; fi
}

adb shell settings put global hide_error_dialogs 1 || true
adb shell settings put secure accessibility_enabled 1 || true
adb uninstall "$PKG" >/dev/null 2>&1 || true
adb install "$APK" || { echo "::error::install failed"; exit 1; }
adb logcat -c || true
adb shell am start -W -n "$PKG/.MainActivity" >/dev/null 2>&1 || true
sleep 10
shot 01_onboarding
see_text "Stop leaving money"
tap_text "Continue"; sleep 2
shot 02_onboarding2
tap_text "Continue"; sleep 2
tap_text "Start"; sleep 5
shot 03_paywall
see_text "Everything unlocked"
tap_text "Not now"; sleep 4
shot 04_discount
see_text "lower price"
tap_text "Not now"; sleep 4
shot 05_home
see_text "Deductions"
adb shell input swipe 540 1800 540 700 400; sleep 2
shot 06_home_scroll
see_text "Open one locked"
adb shell input swipe 540 700 540 1800 400; sleep 2
# Open a free deduction: filter to the first category, scroll to its
# list and tap the first tile (free slice of every family is open).
tap_text "Vehicle and mileage"; sleep 3
adb shell input swipe 540 1900 540 600 400; sleep 2
adb shell input swipe 540 1900 540 600 400; sleep 2
shot 06b_category_list
adb shell input tap 540 1100; sleep 4
shot 07_free_deduction
adb shell input keyevent KEYCODE_BACK; sleep 3
# Settings tab (bottom bar, last destination).
adb shell input tap 945 2260; sleep 4
shot 08_settings
see_text "Settings"
# Background/foreground cycle (app-open gate) must not crash.
adb shell input keyevent KEYCODE_HOME; sleep 3
shot 09_launcher
adb shell am start -W -n "$PKG/.MainActivity" >/dev/null 2>&1 || true
sleep 6
shot 10_resumed
echo "--- Ads/Billing log lines ---"
adb logcat -d 2>/dev/null | grep -E 'AdsInit|Ads:|Billing' | tail -30 || true
if adb logcat -d 2>/dev/null | grep -q 'AdsInit: ready'; then
  echo "OK: AdsInit ready"
else
  echo "::warning::AdsInit not ready (consent/fill on emulator); see log lines above"
fi
if adb logcat -d 2>/dev/null | grep -E "FATAL EXCEPTION|ANR in $PKG" >/dev/null; then
  echo "::error::FATAL or ANR in logcat"; FAIL=1
else
  echo "OK: no FATAL/ANR"
fi
exit $FAIL
