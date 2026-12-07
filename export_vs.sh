#!/usr/bin/env bash
# Exports the two-moulding trap (vertical_snap.scad): the base (floor, post, boss, trip tongue) and the hammer (arm, hub, bar). Files go to stl/ with a vs_ prefix.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for p in base hammer; do echo "stl/vs_$p.stl"; openscad -q -D "part=\"s$p\"" -o "stl/vs_$p.stl" vertical_snap.scad; done
