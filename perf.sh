#!/bin/sh
# Plays the autopilot uncapped with --perf and prints the average of each
# timing over the run. Usage: ./perf.sh [seconds] [more flags, e.g. --look 8]
cd "$(dirname "$0")"
G="${GODOT:-/c/Users/oloff/Downloads/Godot_v4.7.2-stable_win64.exe/Godot_v4.7.2-stable_win64_console.exe}"
seconds="${1:-30}"; shift
timeout 300 "$G" --path . --disable-vsync -- --demo --seconds "$seconds" --perf "$@" </dev/null 2>&1 | grep -a "^perf" | tail -n +3 \
  | awk '{ for (i = 2; i < NF; i++) if ($(i+1) ~ /^[0-9.]+$/) { s[$i] += $(i+1); if (!(($i) in seen)) { seen[$i] = 1; order[++n] = $i } } rows++ }
         END { printf "avg of %d:", rows; for (k = 1; k <= n; k++) printf "  %s %.2f", order[k], s[order[k]] / rows; print "" }'
