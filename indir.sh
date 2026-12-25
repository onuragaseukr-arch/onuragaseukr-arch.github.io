#!/bin/bash
adb install son-cikis.apk > out/kur.txt 2>&1
adb shell am start -W -n com.soncikis.zombiyolu/.MainActivity
sleep 25
adb shell input tap 540 2016
sleep 15
adb exec-out screencap -p > out/oyun.png
adb shell pidof com.soncikis.zombiyolu >> out/kur.txt
exit 0
