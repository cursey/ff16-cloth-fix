#!/bin/sh
# run radare2 commands against ffxvi.exe with the saved full-analysis project
R="$(dirname "$0")/../tools/radare2-6.2.6-w64/bin"
exec "$R/radare2.exe" -q -e scr.color=0 -e asm.bytes=false -e search.in=io.maps.x -p ffxvi_full -c "$1"
