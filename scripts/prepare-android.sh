#!/usr/bin/env bash
# Prépare le projet Android généré par Capacitor : vibreur, numéro de version, clé de signature fixe.
set -euo pipefail
BUILD_NUM="${1:-1}"
MANIFEST=android/app/src/main/AndroidManifest.xml
GRADLE=android/app/build.gradle

# 1) Permission vibreur (minuteur de repos)
if ! grep -q 'android.permission.VIBRATE' "$MANIFEST"; then
  sed -i 's#<uses-permission android:name="android.permission.INTERNET" />#<uses-permission android:name="android.permission.INTERNET" />\n    <uses-permission android:name="android.permission.VIBRATE" />#' "$MANIFEST"
fi
grep -q 'android.permission.VIBRATE' "$MANIFEST"

# 2) Numéro de version qui augmente à chaque build
sed -i -E "s/versionCode [0-9]+/versionCode ${BUILD_NUM}/; s/versionName \"[^\"]+\"/versionName \"1.0.${BUILD_NUM}\"/" "$GRADLE"
grep -q "versionCode ${BUILD_NUM}" "$GRADLE"

# 3) Toujours la même clé de signature => les mises à jour s'installent par-dessus sans perdre les données
if [ -n "${KEYSTORE_B64:-}" ]; then
  echo "$KEYSTORE_B64" | base64 -d > android/app/muscu.keystore
  cat >> "$GRADLE" <<'GRADLE'

android {
    signingConfigs {
        debug {
            storeFile file('muscu.keystore')
            storePassword 'android'
            keyAlias 'androiddebugkey'
            keyPassword 'android'
        }
    }
}
GRADLE
  echo "Clé de signature fixe utilisée."
else
  echo "::error::Secret DEBUG_KEYSTORE_BASE64 manquant. Ajoute-le (Settings > Secrets and variables > Actions) puis relance le build."
  exit 1
fi
