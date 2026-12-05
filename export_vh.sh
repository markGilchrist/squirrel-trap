#!/usr/bin/env bash
# Exports the hammer, bar and trip parts for the vertical tunnel (OpenSCAD 2021.01+). Files go to stl/ with a vh_ prefix.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for p in arm bar pin foot baitlever baitears; do echo "stl/vh_$p.stl"; openscad -q -D "part=\"$p\"" -o "stl/vh_$p.stl" vertical_hammer.scad; done
# bar catch (vertical_catch.scad): bar v2 with the slider cavity, the spring-loaded slider (pad and nose), the striker pin
for p in bar2 slider tread arm_lo striker floor floorears pushrod rodguides; do echo "stl/vc_$p.stl"; openscad -q -D "part=\"$p\"" -o "stl/vc_$p.stl" vertical_catch.scad; done
