# Building on Windows

## Building from the command line

1. First get the source code (see [Get the source code](dev-source-get))
2. These steps assume you cloned in to the directory `C:\working\falseprofits`
3. Change to source dir: `cd C:\working\falseprofits`
4. Execute the script below

## Script to build for Windows 64-bit

This script outputs a zip file that can be deployed another Windows computer.

The script assumes you have `7z` on your path (from 7zip) to create the zip file. You may need to customize the paths in the first section of variables to point to the directories you installed the dependencies into.

```batch
set BOOST_ROOT=C:\Libraries\boost_1_64_0
set QTDIR=C:\Qt\5.9.1\msvc2017_64
set VCVARS_BAT=C:\Program Files (x86)\Microsoft Visual Studio\2017\Community\VC\Auxiliary\Build\vcvars64.bat
set OPENSSL_ROOT=C:\OpenSSL-Win64

set /p VERSION=<VERSION
git describe > GIT_DESCRIBE
set /p GIT_DESCRIBE=<GIT_DESCRIBE
del GIT_DESCRIBE
set APP_DIR="%cd%\FalseProfitsMobile-%GIT_DESCRIBE%-x86_64"
set APP_TARGET=FalseProfitsMobile.exe
set APP_DISTDIR=src\FalseProfitsMobile\release
set APP_QMLDIR="src\FalseProfitsMobile"
set APP_BIN=FalseProfitsMobile.exe
set PATH=%QTDIR%\bin;%PATH%
call "%VCVARS_BAT%"
qmake -r
nmake
nmake check
md %APP_DIR%
xcopy %OPENSSL_ROOT%\bin\ssleay32.dll %APP_DIR%
xcopy %OPENSSL_ROOT%\bin\libeay32.dll %APP_DIR%
echo F | xcopy %APP_DISTDIR%\%APP_TARGET% %APP_DIR%\%APP_BIN%
windeployqt --qmldir=%APP_QMLDIR% %APP_DIR%\%APP_BIN%
7z a -tzip %APP_DIR%.zip %APP_DIR%
```