#!/bin/bash
cd $(dirname $0)

source /opt/rpi64/sysroot/opt/qt5/bin/qt5-env.sh #to set the correct environment
QMAKE=/opt/rpi64/sysroot/opt/qt5/bin/qmake
PLATFORM=build
SPEC="linux-aarch64-gnu-g++  CONFIG+=RPI CONFIG+=release"
rm Makefile 2>dev/null
$QMAKE ../uftp.pro -r -spec $SPEC
make clean
if ! make ; then
  return 1
  exit 1
fi
echo "Ok !!!"
