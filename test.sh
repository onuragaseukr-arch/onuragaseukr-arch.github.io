#!/bin/bash
# Sanal telefonda: kur, aç, oyna, geri tuşu, internetsiz yeniden aç
set -x
adb install -r out/son-cikis-debug.apk
adb shell settings put secure immersive_mode_confirmations confirmed
adb logcat -c
A=com.soncikis.zombiyolu/.MainActivity
adb shell am start -W -n $A; sleep 15; adb exec-out screencap -p > out/1-giris.png
SZ=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); W=${SZ%x*}; H=${SZ#*x}
adb shell input tap $((W/2)) $((H*82/100)); sleep 6; adb exec-out screencap -p > out/2-oyun.png
adb shell input swipe $((W/2)) $((H/2)) $((W*8/10)) $((H/2)) 400; sleep 2
adb shell input keyevent 4; sleep 2; adb exec-out screencap -p > out/3-geri.png
adb shell svc wifi disable; adb shell svc data disable; adb shell am force-stop com.soncikis.zombiyolu; sleep 2
adb shell am start -W -n $A; sleep 12; adb exec-out screencap -p > out/4-internetsiz.png
adb shell pidof com.soncikis.zombiyolu > out/calisiyor.txt
adb logcat -d | grep -E "chromium|AndroidRuntime|FATAL" | tail -60 > out/log.txt
exit 0
