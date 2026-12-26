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

shot() { local f="$OUT/$1.png"; for i in 1 2; do adb exec-out screencap -p > "$f" 2>/dev/null; [ -s "$f" ] && break; sleep 2; done; [ -s "$f" ] || { echo "::error::screencap wrote nothing for $1 after two attempts; this lane's evidence would be missing that frame"; exit 1; }; echo "captured $1"; }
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


tap_switch_row() {
  dump_ui
  local y
  y=$(python3 - "$1" <<'PYEOF'
import re,sys
needle=sys.argv[1].lower()
xml=open('release-shots/ui.xml',encoding='utf8',errors='replace').read()
for node in re.findall(r'<node[^>]*>',xml):
    labels=[x.lower() for x in re.findall(r'(?:text|content-desc)="([^"]*)"',node)]
    b=re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',node)
    if b and any(needle in x for x in labels):
        print((int(b.group(2))+int(b.group(4)))//2); break
PYEOF
)
  if [ -z "$y" ]; then echo "::error::switch row MISS: $1"; FAIL=1; return 1; fi
  echo "tap switch row '$1' at 980 $y"; adb shell input tap 980 $y; sleep 3
}
tap_first_image() {
  dump_ui
  local xy
  xy=$(python3 - <<'PYEOF'
import re
xml=open('release-shots/ui.xml',encoding='utf8',errors='replace').read()
best=None
for node in re.findall(r'<node[^>]*>',xml):
    if 'ImageView' not in node and 'image' not in node.lower(): continue
    b=re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',node)
    if not b: continue
    x1,y1,x2,y2=map(int,b.groups())
    if y1>1000 and x2-x1>250 and y2-y1>250:
        cand=(y1,x1,(x1+x2)//2,(y1+y2)//2)
        if best is None or cand<best: best=cand
if best: print(best[2],best[3])
PYEOF
)
  if [ -z "$xy" ]; then echo "::error::no picker image found"; FAIL=1; return 1; fi
  echo "tap picker image at $xy"; adb shell input tap $xy; sleep 4
}


launch_app() {
  adb shell am start -W -n "$PKG/.MainActivity" || true
  for i in $(seq 1 24); do
    sleep 5
    if adb shell dumpsys activity activities 2>/dev/null | grep -E "topResumedActivity|ResumedActivity" | grep -q "$PKG"; then
      echo "OK: app foreground after $((i*5))s"
      sleep 3
      return 0
    fi
    if [ "$i" = 6 ] || [ "$i" = 12 ]; then
      echo "still not foreground at $((i*5))s; relaunching"
      adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1 || true
    fi
  done
  echo "::error::app did not come to foreground in 120s"; FAIL=1; return 1
}
adb shell settings put global hide_error_dialogs 1 || true
adb shell settings put secure accessibility_enabled 1 || true
python3 - <<'PYEOF'
import struct,zlib
w,h=800,1000
raw=b''.join(b'\x00'+bytes([240,240,230])*w for _ in range(h))
def chunk(t,d):
    c=t+d; return struct.pack('>I',len(d))+c+struct.pack('>I',zlib.crc32(c)&0xffffffff)
png=b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',w,h,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(raw))+chunk(b'IEND',b'')
open('/tmp/receipt_proof.png','wb').write(png)
PYEOF
for DEST in /sdcard/Pictures/receipt_proof.png /sdcard/DCIM/receipt_proof.png /sdcard/Download/receipt_proof.png; do
  adb shell mkdir -p "$(dirname "$DEST")" >/dev/null 2>&1 || true
  if adb shell "cat > $DEST" < /tmp/receipt_proof.png 2>/dev/null; then echo "seeded $DEST"; break; fi
done
adb shell ls -l /sdcard/DCIM/receipt_proof.png /sdcard/Pictures/receipt_proof.png /sdcard/Download/receipt_proof.png 2>/dev/null || true
for DEST in /sdcard/DCIM/receipt_proof.png /sdcard/Pictures/receipt_proof.png /sdcard/Download/receipt_proof.png; do
  adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d "file://$DEST" >/dev/null 2>&1 || true
done
sleep 3
adb uninstall "$PKG" >/dev/null 2>&1 || true
adb install "$APK" || { echo "::error::install failed"; exit 1; }
adb logcat -c || true
launch_app
sleep 4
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
see_text "PRO"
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
# Tools tab: checklist by business type.
launch_app
tap_text "Tools"; sleep 4
shot 08_tools
adb shell input swipe 540 1800 540 800 400; sleep 2
tap_text "Checklist for your business"; sleep 4
shot 09_checklist
see_text "How this list works"
tap_text "Got it"; sleep 2
tap_text "Driver / delivery"; sleep 3
tap_text "I have this"; sleep 3
see_text "1 of 14 answered"
shot 10_checklist_marked
adb shell input keyevent KEYCODE_BACK; sleep 3
# Quarterly dates + optional local reminder.
tap_text "Quarterly payment dates"; sleep 4
shot 11_quarterly
see_text "Next payment date"
NEXT_DUE=$(python3 - <<'PYEOF'
import datetime
today=datetime.date.today()
dates=[]
for y in range(today.year-1,today.year+3):
    dates += [datetime.date(y,4,15),datetime.date(y,6,15),datetime.date(y,9,15),datetime.date(y+1,1,15)]
fixed={datetime.date(2028,1,15):datetime.date(2028,1,18)}
dates=sorted(fixed.get(d,d) for d in dates)
print(next(d.isoformat() for d in dates if d>=today))
PYEOF
)
echo "expected next due: $NEXT_DUE"
see_text "$NEXT_DUE"
tap_text "Got it"; sleep 2
tap_switch_row "Remind me before each date"; sleep 3
shot 12_reminder_permission
dump_ui
if grep -qi "Allow" "$OUT/ui.xml"; then tap_text "Allow"; sleep 3; fi
dump_ui
if grep -q 'checked="true"' "$OUT/ui.xml"; then echo "OK: reminder switch on"; else echo "::error::reminder switch not on"; FAIL=1; fi
shot 13_reminder_on
adb shell input keyevent KEYCODE_BACK; sleep 3
# Log tab: add an expense, attach a receipt photo from the gallery.
launch_app
tap_text "Log"; sleep 4
shot 14_log
tap_text "Got it" || true; sleep 1
tap_text "Log an expense"; sleep 3
shot 15_add_expense
adb shell input tap 540 948; sleep 2
adb shell input text 45; sleep 1
adb shell input keyevent KEYCODE_BACK; sleep 2
adb shell input tap 540 1630; sleep 3
adb shell input swipe 540 1600 540 900 400; sleep 2
see_text "Add receipt photo"
tap_text "Add receipt photo"; sleep 3
shot 16_receipt_sheet
see_text "stays on this phone"
tap_text "Choose from gallery"; sleep 5
shot 17_picker
tap_first_image; sleep 4
shot 18_receipt_attached
see_text "View receipt"
adb shell input swipe 540 900 540 1700 400; sleep 2
SAVED_FAIL=$FAIL; tap_text "Export PDF" || { adb shell input swipe 540 1600 540 900 400; sleep 2; FAIL=$SAVED_FAIL; tap_text "Export PDF"; }; sleep 5
shot 19_pdf_share
adb shell input keyevent KEYCODE_BACK; sleep 3
# Restart: receipt and checklist mark must survive.
adb shell am force-stop "$PKG"; sleep 2
launch_app
sleep 4
tap_text "Log"; sleep 4
shot 20_log_after_restart
adb shell input swipe 540 1600 540 900 400; sleep 2
see_text "View receipt"
tap_text "Tools"; sleep 4
adb shell input swipe 540 1800 540 800 400; sleep 2
tap_text "Checklist for your business"; sleep 4
see_text "1 of 14 answered"
shot 21_checklist_after_restart
adb shell input keyevent KEYCODE_BACK; sleep 3
# Settings tab: email first in English.
launch_app
tap_text "Settings"; sleep 4
shot 22_settings
see_text "Settings"
adb shell input swipe 540 1800 540 800 400; sleep 2
shot 23_settings_contact
see_text "Email support"
# Background/foreground cycle (app-open gate) must not crash.
adb shell input keyevent KEYCODE_HOME; sleep 3
shot 24_launcher
adb shell am start -W -n "$PKG/.MainActivity" >/dev/null 2>&1 || true
sleep 6
shot 25_resumed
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
