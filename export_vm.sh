#!/usr/bin/env bash
# Exports the all-steel trap (vertical_steel.scad) as reference STLs with a vm_ prefix, and flat patterns (DXF) of the sheet parts.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for p in base plate pin hammer shaft collar_lo collar_hi; do echo "stl/vm_$p.stl"; openscad -q -D "part=\"m$p\"" -o "stl/vm_$p.stl" vertical_steel.scad; done
for p in plate base; do echo "stl/vm_${p}_flat.dxf"; openscad -q -D "part=\"mflat_$p\"" -o "stl/vm_${p}_flat.dxf" vertical_steel.scad; done
