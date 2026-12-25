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
adb shell input tap $((W/2)) $((H*84/100)); sleep 7
adb shell input swipe $((W/2)) $((H/2)) $((W*7/10)) $((H/2)) 800; sleep 2
adb shell input keyevent 4; sleep 5; olc 2-geri-oyunda
adb shell input keyevent 4; sleep 5; olc 3-geri-ikinci
adb shell input keyevent 4; sleep 5
adb shell input keyevent 3; sleep 4; adb shell am start -W -n $A; sleep 6; olc 4-arkaplandan-donus
adb shell svc wifi disable; adb shell svc data disable
for n in 1 2 3; do adb shell am force-stop $P; sleep 3; adb shell am start -W -n $A; sleep 30; olc 5-internetsiz-$n; done
adb shell dumpsys activity exit-info $P > out/kapanma.txt
adb shell free -m > out/bellek.txt
adb logcat -d | grep -E "CONSOLE|AndroidRuntime|FATAL|ANR in|lowmemorykiller|soncikis.*(died|kill)|(Kill|Force stop).*(soncikis|webview)|Process .*(soncikis|webview).* died" | tail -80 > out/log.txt
exit 0
