#!/usr/bin/env bash
# Exports the lift-to-release trap (vertical_lift.scad): base, hammer, rocker and cap. Files go to stl/ with a vk_ prefix.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for p in base hammer rocker cap; do echo "stl/vk_$p.stl"; openscad -q -D "part=\"k$p\"" -o "stl/vk_$p.stl" vertical_lift.scad; done
