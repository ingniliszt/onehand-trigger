#!/bin/sh
# Build OneHandTrigger.apk with aapt2/javac/d8/apksigner (no Gradle).
set -eu
cd "$(dirname "$0")"

ANDROID_HOME="${ANDROID_HOME:-$HOME/Android/Sdk}"
PLATFORM="$ANDROID_HOME/platforms/android-35/android.jar"
BUILD_TOOLS="$ANDROID_HOME/build-tools/35.0.0"
export PATH="$BUILD_TOOLS:$PATH"

mkdir -p build/classes build/dex

aapt2 compile --dir res -o build/res.zip
aapt2 link -I "$PLATFORM" --manifest AndroidManifest.xml \
    --min-sdk-version 31 --target-sdk-version 35 \
    --version-code 2 --version-name 1.0.1 \
    -o build/unsigned.apk build/res.zip

javac -classpath "$PLATFORM" -d build/classes \
    src/dev/muffin/onehand/MainActivity.java
d8 --lib "$PLATFORM" --output build/dex \
    build/classes/dev/muffin/onehand/MainActivity.class
(cd build/dex && zip -q ../unsigned.apk classes.dex)

zipalign -f 4 build/unsigned.apk build/aligned.apk

if [ ! -f debug.keystore ]; then
    keytool -genkeypair -keystore debug.keystore -alias androiddebugkey \
        -keyalg RSA -keysize 2048 -validity 10000 \
        -storepass android -keypass android \
        -dname "CN=Android Debug,O=Android,C=US"
fi

apksigner sign --ks debug.keystore --ks-pass pass:android \
    --key-pass pass:android --out OneHandTrigger.apk build/aligned.apk
apksigner verify OneHandTrigger.apk
echo "Built: OneHandTrigger.apk"
