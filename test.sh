#!/bin/bash
# Sanal telefonda: kur, aç, oyna, geri tuşu, internetsiz yeniden aç
set -x
adb install -r out/son-cikis-debug.apk
adb shell settings put secure immersive_mode_confirmations confirmed
adb logcat -c
P=com.soncikis.zombiyolu; A=$P/.MainActivity
olc(){ adb forward --remove-all; adb forward tcp:9222 localabstract:webview_devtools_remote_$(adb shell pidof $P | tr -d '\r'); timeout 90 node olc.js "$1" >> out/olcum.txt 2>&1; adb exec-out screencap -p > "out/$1.png"; }
adb shell am start -W -n $A; sleep 25; olc 1-giris
SZ=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); W=${SZ%x*}; H=${SZ#*x}
adb shell input tap $((W/2)) $((H*84/100)); sleep 20; olc 2-oyun
adb shell input swipe $((W/2)) $((H/2)) $((W*8/10)) $((H/2)) 1500; sleep 8; olc 3-hareket
adb shell input keyevent 4; sleep 10; olc 4-geri
adb shell svc wifi disable; adb shell svc data disable; adb shell am force-stop $P; sleep 3
adb shell am start -W -n $A; sleep 25; olc 5-internetsiz
adb logcat -d | grep -E "CONSOLE|AndroidRuntime|FATAL|ANR in" | tail -60 > out/log.txt
exit 0
