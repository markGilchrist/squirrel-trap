#!/usr/bin/env bash
# Exports the hub latch parts for the vertical tunnel (vertical_latch.scad). Files go to stl/ with a vl_ prefix.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for p in arm_lo floor2 lvr lpin floor_lever; do echo "stl/vl_$p.stl"; openscad -q -D "part=\"$p\"" -o "stl/vl_$p.stl" vertical_latch.scad; done
