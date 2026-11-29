#!/usr/bin/env bash
# Exports every printable part to ./stl and the frame plates to ./dxf (needs OpenSCAD 2021.01+).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl dxf
PARTS="gear_pc_Gc gear_p1_G1 gear_p2_G2 gear_p3_esc anchor gear_Gd_drum cam_kill cam_floor stop_disc pawl
wall_a wall_b rear_wall roof_rear roof_front floor_a floor_b treadle band_post bar_arm kill_bar crank yoke sear stop_block
plate_back plate_mid plate_front"
for p in $PARTS; do echo "stl/$p.stl"; openscad -q -D "part=\"$p\"" -o "stl/$p.stl" squirrel_trap.scad; done
for p in plate_back_2d plate_mid_2d plate_front_2d; do echo "dxf/$p.dxf"; openscad -q -D "part=\"$p\"" -o "dxf/$p.dxf" squirrel_trap.scad; done
