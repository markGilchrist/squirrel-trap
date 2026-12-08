#!/usr/bin/env bash
# Exports the lift-to-release trap (vertical_lift.scad): base, hammer, rocker and cap. Files go to stl/ with a vk_ prefix.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for p in base hammer rocker shaft collar; do echo "stl/vk_$p.stl"; openscad -q -D "part=\"k$p\"" -o "stl/vk_$p.stl" vertical_lift.scad; done
openscad -q -D 'part="kflat"' -o stl/vk_strap_flat.dxf vertical_lift.scad; echo stl/vk_strap_flat.dxf
