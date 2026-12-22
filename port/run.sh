#!/bin/sh
# run.sh [-32] [game arguments, default DEMO4]
# Builds the port on Linux, copies it into build-port/run-linux next to the game
# data from orig/, and runs it. SDL2 comes from the system; to use another copy,
# set SDL2_DIR to its lib/cmake/SDL2 folder. -32 makes a 32-bit x86 build.
set -e
cd "$(dirname "$0")/.."
build=build-port/linux
flags=
if [ "$1" = "-32" ]; then
   build=build-port/linux32
   flags=-m32
   shift
fi
[ -f "$build/CMakeCache.txt" ] ||
   cmake -S port -B "$build" ${flags:+-DCMAKE_C_FLAGS=$flags} ${SDL2_DIR:+-DSDL2_DIR="$SDL2_DIR"}
cmake --build "$build" --parallel
run=build-port/run-linux
# On a Windows drive under WSL every file access is slow and the map loader makes
# thousands of small reads (45 s instead of about one), so run from /tmp there.
[ "$(stat -f -c %T . 2>/dev/null)" = v9fs ] && run=/tmp/prey95-run
mkdir -p "$run"
cp -f orig/* "$run/"
cp -f "$build/prey95" "$run/"
[ $# -gt 0 ] || set -- DEMO4
cd "$run"
exec ./prey95 "$@"
