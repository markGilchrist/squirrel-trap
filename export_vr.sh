#!/usr/bin/env bash
# Exports the roof-hinge variant (vertical_steel_roof.scad) as reference STLs with a vr_ prefix, and flat patterns (DXF) of the sheet parts.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for p in base plate pin hammer shaft collar_lo collar_hi; do echo "stl/vr_$p.stl"; openscad -q -D "part=\"m$p\"" -o "stl/vr_$p.stl" vertical_steel_roof.scad; done
for p in plate base; do echo "stl/vr_${p}_flat.dxf"; openscad -q -D "part=\"mflat_$p\"" -o "stl/vr_${p}_flat.dxf" vertical_steel_roof.scad; done
