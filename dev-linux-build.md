# Building for Linux

## Build from the command line (bash)

The source code includes a script to build False Profits, this script only works with a Git cloned source directory not an archived (zip file) release.

1. First get the source code (see [Get the source code](dev-source-get))
2. These steps assume you cloned into the directory `~/working/falseprofits`
3. Make a directory for the build: `mkdir ~/working/build-falseprofits`
4. Change to build directory: `~/working/build-falseprofits`
5. Run `qmake` specifying the directory where boost is located: `qmake -r "BOOST_ROOT=<boost-root-dir>"`
6. `make`
7. The app will be output to `<build-dir>/src/FalseProfitsMobile/FalseProfitsMobile`