The app requires an ARMv7 or x86 device with Android v4.1/”Jelly Bean” (API level 16) or any later version, this covers 98.6% of all Android devices as reported by Google (https://developer.android.com/about/dashboards/index.html, August 8, 2017). The app pre-build binaries are built using android-sdk-build-tools -26, android-ndk-r10e (gcc-4.9), OpenSSL 1.0.2l, and Qt 5.9.1 (official binaries).

## Build on Linux from the command line (bash)

The source code includes a script to build False Profits, this script only works with a Git cloned source directory not an archived (zip file) release.

1. First get the source code (see [Get the source code](Get-the-source-code))
2. These steps assume you cloned into the directory `~/working/falseprofits`
3. Make a directory for the build: `mkdir ~/working/build-falseprofits-android`
4. Change to build directory: `~/working/build-falseprofits-android`
5. Run the build script: `~/working/falseprofits/scripts/build-android.sh <config-file>`, the build config file contents are described below (see *Create the build config file* below).
6. The script will output an APK file you can install to your device or an emulator

### Create the build config file

Example config file for android-arm:

```bash
QTDIR="$HOME/Qt/5.9.1/android_armv7"
BOOST_ROOT="$HOME/working-3rdparty/boost/boost_1_61_0"
JAVA_HOME="$HOME/opt/jdk1.8.0_144"
ANDROID_NDK_ROOT="$HOME/.local/share/umake/android/android-ndk"
ANDROID_SDK_ROOT="$HOME/.local/share/umake/android/android-sdk"
KEY_FILE="<android_release.keystore>"
CERT_ALIAS="<certificate-alias>"
KEYSTORE_PASS="<key-store-password>"
USE_QT_SPEC="android_armv7"
```

Example config file for android-x86

```bash
QTDIR="$HOME/Qt/5.9.1/android_x86"
BOOST_ROOT="$HOME/working-3rdparty/boost/boost_1_61_0"
JAVA_HOME="$HOME/opt/jdk1.8.0_144"
ANDROID_NDK_ROOT="$HOME/.local/share/umake/android/android-ndk"
ANDROID_SDK_ROOT="$HOME/.local/share/umake/android/android-sdk"
KEY_FILE="<android_release.keystore>"
CERT_ALIAS="<certificate-alias>"
KEYSTORE_PASS="<key-store-password>"
USE_QT_SPEC="android_x86"
```