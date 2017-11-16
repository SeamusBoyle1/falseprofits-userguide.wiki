# Build for iOS

## Build on Mac from the command line (bash)

The source code includes a script to build False Profits, this script only works with a Git cloned source directory not a archived (zip file) release.

## Building for a device
1. First get the source code (see [Get the source code](dev-source-get))
2. These steps assume you cloned in to the directory `~/working/falseprofits`
3. Make a directory for the build: `mkdir ~/working/build-falseprofits-ios`
4. Change to build directory: `~/working/build-falseprofits-ios`
5. Run the build script: `~/working/falseprofits/scripts/build-ios.sh <config-file> device`, the build config file contents is described below (see *Create the build config file* below).
6. The script will output an IPA file you can install to your device

## Building for the simulator
1. First get the source code (see [Get the source code](dev-source-get))
2. These steps assume you cloned in to the directory `~/working/falseprofits`
3. Make a directory for the build: `mkdir ~/working/build-falseprofits-ios-simulator`
4. Change to build directory: `~/working/build-falseprofits-ios-simulator`
5. Run the build script: `~/working/falseprofits/scripts/build-ios.sh <config-file> simulator`, the build config file contents is described below (see *Create the build config file* below).
6. The script will output an IPA file you can install to a simulator (see *Install to iPhone or iPad simulator* below)

### Create the build config file

Example config file for iOS:

```bash
QTDIR=~/Qt5.9.2/5.9.2/ios/
BOOST_ROOT=~/working-3rdparty/boost/boost_1_65_1

# Signing
# Refer to https://bugreports.qt.io/browse/QTBUG-38782
# To list available identities run:
# security find-identity -v -p codesigning
USE_QMAKE_XCODE_CODE_SIGN_IDENTITY="QMAKE_XCODE_CODE_SIGN_IDENTITY=iPhone Distribution: XXX PTY LTD (XXXXXXXXXX)"
# The Team ID
USE_QMAKE_DEVELOPMENT_TEAM="QMAKE_DEVELOPMENT_TEAM=XXXXXXXXXX"
# The UUID of the profile
USE_QMAKE_PROVISIONING_PROFILE="QMAKE_PROVISIONING_PROFILE=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
```

### Install to iPhone or iPad simulator

1. In the terminal change to the directory where the simulator IPA file was build: `~/working/build-falseprofits-ios-simulator`
2. Boot the simulator (type simulator in spotlight)
3. Extract the IPA file: `unzip FalseProfitsMobile-v*-iphonesimulator.ipa`
4. Payload directory you just extracted: `cd Payload`
5. run: `xcrun simctl install booted FalseProfitsMobile.app`