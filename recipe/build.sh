#!/bin/bash

mkdir -p build && cd build

# Disable building tests entirely for PBP integration testing
cmake ${CMAKE_ARGS} -D CMAKE_INSTALL_PREFIX=${PREFIX} \
      -D CMAKE_LIBRARY_PATH:FILEPATH="${PREFIX}/lib" \
      -D CMAKE_INCLUDE_PATH:FILEPATH="${PREFIX}/include" \
      -D CMAKE_C_COMPILER=$CC \
      -D CMAKE_CXX_COMPILER=$CXX \
      -D BUILD_TESTING=OFF \
      ${SRC_DIR}

make -j${CPU_COUNT} ${VERBOSE_CM}
make install -j${CPU_COUNT}

# Tests disabled via BUILD_TESTING=OFF - no need to run ctest
