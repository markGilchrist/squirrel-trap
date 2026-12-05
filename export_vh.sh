#!/usr/bin/env bash
# Exports the hammer, bar and trip parts for the vertical tunnel (OpenSCAD 2021.01+). Files go to stl/ with a vh_ prefix.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for p in arm bar pin foot baitlever baitears; do echo "stl/vh_$p.stl"; openscad -q -D "part=\"$p\"" -o "stl/vh_$p.stl" vertical_hammer.scad; done
