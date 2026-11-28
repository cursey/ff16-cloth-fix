#!/bin/sh
# run radare2 commands against ffxvi.exe: scripts/r2c.sh 'cmds'
R="$(dirname "$0")/../tools/radare2-6.2.6-w64/bin"
EXE="${FF16_EXE:-/e/SteamLibrary/steamapps/common/FINAL FANTASY XVI/ffxvi.exe}"
exec "$R/radare2.exe" -q -e scr.color=0 -e asm.bytes=false -e bin.relocs.apply=true -e search.in=io.maps.x -c "$1" "$EXE"
