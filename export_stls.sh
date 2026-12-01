#!/usr/bin/env bash
# Exports every printable part to ./stl and the frame plates to ./dxf (needs OpenSCAD 2021.01+).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl dxf
PARTS="gear_pc_Gc gear_p1_G1 gear_p2_G2 gear_p3_esc anchor gear_Gd ratchet drive_pawl cord_spool
gear_sector gear_idler gear_driver pawl pawl_spacer pawl_v trip_plate trip_arm_a trip_arm_b gear_jig rocker plunger plunger_guide
cam_floor stop_disc
hammer_arm hammer_bar band_post roller
wall_a wall_a_plus wall_b rear_wall roof_rear roof_mid roof_front floor_a floor_b
mount_plate safety_tag"
for p in $PARTS; do echo "stl/$p.stl"; openscad -q -D "part=\"$p\"" -o "stl/$p.stl" squirrel_trap.scad; done
for p in plate_A_2d plate_B_2d plate_D_2d plate_C_2d hanger_2d; do echo "dxf/$p.dxf"; openscad -q -D "part=\"$p\"" -o "dxf/$p.dxf" squirrel_trap.scad; done
