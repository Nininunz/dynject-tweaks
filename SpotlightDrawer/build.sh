#!/bin/sh
set -eu
dir=$(cd "$(dirname "$0")" && pwd)
sdkdir=${DYNJECT_SDK:-$dir/../sdk}
out="$dir/build"
mkdir -p "$out"
cc=$(xcrun -find clang)
sdk=$(xcrun --show-sdk-path)
"$cc" -Wall -Wextra -Werror -O2 -fobjc-arc -fvisibility=hidden \
  -isysroot "$sdk" -I "$sdkdir/include" \
  -mmacosx-version-min=14.0 -arch arm64 -arch arm64e -dynamiclib \
  -install_name @rpath/libSpotlightDrawer.dylib \
  -framework AppKit -framework Foundation -framework CoreGraphics \
  "$dir/SpotlightDrawer.m" "$sdkdir/DynjectHook.m" \
  -o "$out/libSpotlightDrawer.dylib"
codesign --force --sign - --timestamp=none "$out/libSpotlightDrawer.dylib"
test "$(nm -gU "$out/libSpotlightDrawer.dylib" | wc -l | tr -d ' ')" = 0
echo "$out/libSpotlightDrawer.dylib"
