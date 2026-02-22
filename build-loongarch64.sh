#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")"

# sudo apt install cmake ninja-build zlib1g-dev libpng-dev libharfbuzz-dev

cmake -B build \
    -G Ninja \
    -DBUILD_SHARED_LIBS=true \
    -DFT_REQUIRE_ZLIB=TRUE \
    -DFT_REQUIRE_PNG=TRUE \
    -DFT_REQUIRE_HARFBUZZ=TRUE \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_FLAGS:STRING="-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0"
cmake --build build --parallel
strip ./build/libfreetype.so

# Copy result to output directory
LWJGL_OUTPUT_DIR="${LWJGL_OUTPUT_DIR:-/tmp/lwjgl3-build/output}"

mkdir -p "$LWJGL_OUTPUT_DIR"
cp ./build/libfreetype.so "$LWJGL_OUTPUT_DIR"/libfreetype.so
