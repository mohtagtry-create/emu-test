android_version=$(adb shell getprop ro.build.version.release); echo version=$android_version
adb shell pm list packages | grep -i witcher || echo not-installed
adb logcat -c
adb shell monkey -p com.anime.witcher -c android.intent.category.LAUNCHER 1
sleep 45
snap s1
ui s1
adb shell dumpsys activity activities | grep -E "mResumedActivity" | head -2
adb logcat -d -b crash | tail -40