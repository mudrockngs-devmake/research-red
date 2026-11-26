#!/usr/bin/env bash
# Boot test (real job, ~5 s): starts the built ROM in mGBA (mgba-ask, hidden, muted), checks the game
# reaches its own splash screen (CB2_RR) and then the Game Freak intro (CB2_Intro), and stops mGBA.
# Skips (passes) when there's no built pokefirered.gba/.elf or no mgba-ask. Away run 2026-11-25 step 24.
cd "$(dirname "$0")/.." || exit 1
[ -f pokefirered.gba ] && [ -f pokefirered.elf ] && command -v mgba-ask >/dev/null || { echo "skipped: no built ROM or no mgba-ask"; exit 0; }
trap 'timeout 15 mgba-ask stop >/dev/null 2>&1' EXIT
screen() { local v; v=$(timeout 10 mgba-ask read32 gMain+4) || return 1; timeout 10 mgba-ask where "${v##* }"; }
timeout 60 mgba-ask start pokefirered.gba >/dev/null || { echo "mGBA did not start"; exit 1; }
timeout 30 mgba-ask break VBlankIntr 600 | grep -q '^hit' || { echo "game loop never ran (VBlankIntr)"; exit 1; }
timeout 20 mgba-ask wait 400 >/dev/null
s=$(screen); [[ $s == CB2_RR* ]] || { echo "frame ~400: expected CB2_RR splash, got: $s"; exit 1; }
timeout 10 mgba-ask press START 5 >/dev/null; timeout 20 mgba-ask wait 200 >/dev/null
s=$(screen); [[ $s == CB2_Intro* || $s == CB2_*Title* ]] || { echo "after the splash: expected CB2_Intro, got: $s"; exit 1; }
echo "boots: splash, then intro"
