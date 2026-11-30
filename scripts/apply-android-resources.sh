#!/usr/bin/env bash
# Runs after "npx cap add android". Gives the app the Bayila icon and makes the
# Kenomicsalley screen the ONLY splash (the native launch screen is a plain navy
# colour that matches the in-game splash, so there is no second splash or icon flash).
set -euo pipefail
RES=android/app/src/main/res
echo "==> Launcher icons"
rm -rf "$RES"/mipmap-anydpi-v26 "$RES"/mipmap-anydpi
for d in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  mkdir -p "$RES/mipmap-$d"
  rm -f "$RES/mipmap-$d"/ic_launcher*.png
  cp "android-res/mipmap-$d/ic_launcher.png"       "$RES/mipmap-$d/ic_launcher.png"
  cp "android-res/mipmap-$d/ic_launcher_round.png" "$RES/mipmap-$d/ic_launcher_round.png"
done

echo "==> Native launch screen = plain navy (no Capacitor logo, no icon)"
find "$RES" -name 'splash*.png' -delete
mkdir -p "$RES/drawable" "$RES/values" "$RES/values-v31"
cat > "$RES/drawable/splash.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android" android:shape="rectangle">
    <solid android:color="#071426"/>
</shape>
XML
cat > "$RES/drawable/splash_icon_empty.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp" android:height="24dp"
    android:viewportWidth="24" android:viewportHeight="24">
    <path android:fillColor="#00000000" android:pathData="M0,0h1v1h-1z"/>
</vector>
XML
cat > "$RES/values/styles.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="AppTheme" parent="Theme.AppCompat.Light.DarkActionBar">
        <item name="colorPrimary">#071426</item>
        <item name="colorPrimaryDark">#030813</item>
        <item name="colorAccent">#16AEE8</item>
    </style>
    <style name="AppTheme.NoActionBar" parent="Theme.AppCompat.DayNight.NoActionBar">
        <item name="windowActionBar">false</item>
        <item name="windowNoTitle">true</item>
        <item name="android:background">@null</item>
        <item name="android:statusBarColor">#071426</item>
        <item name="android:navigationBarColor">#071426</item>
    </style>
    <style name="AppTheme.NoActionBarLaunch" parent="AppTheme.NoActionBar">
        <item name="android:background">@drawable/splash</item>
        <item name="android:windowBackground">@drawable/splash</item>
    </style>
</resources>
XML
cat > "$RES/values-v31/styles.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="AppTheme.NoActionBarLaunch" parent="AppTheme.NoActionBar">
        <item name="android:background">@drawable/splash</item>
        <item name="android:windowBackground">@drawable/splash</item>
        <item name="android:windowSplashScreenBackground">#071426</item>
        <item name="android:windowSplashScreenAnimatedIcon">@drawable/splash_icon_empty</item>
    </style>
</resources>
XML
echo "==> Done"
