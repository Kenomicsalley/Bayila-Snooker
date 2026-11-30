# Bayila Snooker – Android APK (Capacitor + GitHub Actions)

A test APK is built for you by GitHub – nothing to install on your computer.

## 1. Put the project on GitHub
1. On github.com click **New repository** → name it e.g. `bayila-snooker` → **Create** (private is fine).
2. Click **uploading an existing file**, drag in **everything from this folder**
   (`www`, `android-res`, `scripts`, `package.json`, `capacitor.config.json`, `.gitignore`
   **and the hidden `.github` folder**) → **Commit changes**.
   - If the `.github` folder does not upload: **Add file → Create new file**, type the name
     `.github/workflows/build-apk.yml`, paste the content of that file, **Commit**.
   - The branch must be called `main` (GitHub's default).

## 2. Build the APK
1. Open the **Actions** tab → **Build Bayila Snooker APK** → **Run workflow**.
   (It also runs by itself every time you commit to `main`.)
2. Wait about 5–10 minutes until the run shows a green tick.
3. Open the run → **Artifacts** → download **Bayila-Snooker-APK** (a zip) → unzip →
   `Bayila-Snooker-test.apk`.

## 3. Install and test
Copy the APK to the phone or tablet, open it and allow *Install unknown apps* when asked.
It is a debug-signed test build (fine for testing, not for the Play Store).

## Updating the game later
Replace `www/index.html` with the new game file and commit – GitHub builds a fresh APK.

## What is already set up
- App name **Bayila Snooker**, id `com.kenomicsalley.bayila`.
- Launcher icon = the Bayila crown icon.
- **One splash only**: the Kenomicsalley logo screen inside the game. The Android launch
  screen is a plain navy colour with no logo or icon, so nothing shows twice.
- Works in portrait and landscape, on phones and tablets.
- Progress (coins, level, shop items, Career stars, achievements, settings) is saved on the device.
