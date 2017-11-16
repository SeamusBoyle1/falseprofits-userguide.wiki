# Building for Mac

## Build from the command line (bash)

The source code includes a script to build False Profits, this script only works with a Git cloned source directory not a archived (zip file) release.

## Building for a device
1. First get the source code (see [Get the source code](dev-source-get))
2. These steps assume you cloned in to the directory `~/working/falseprofits`
3. Make a directory for the build: `mkdir ~/working/build-falseprofits`
4. Change to build directory: `~/working/build-falseprofits`
5. Run the build script: `~/working/falseprofits/scripts/build-mac.sh <config-file>`, the build config file contents is described below (see *Create the build config file* below).
6. The script will output an DMG file you can install to your computer

### Create the build config file

Example config file for Mac:

```bash
QTDIR=~/Qt5.9.2/5.9.2/clang_64/
BOOST_ROOT=~/working-3rdparty/boost/boost_1_65_1
```