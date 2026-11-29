#!/usr/bin/env bash
# Exports every printable part to ./stl and the frame plates to ./dxf (needs OpenSCAD 2021.01+).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl dxf
PARTS="gear_pc_Gc gear_p1_G1 gear_p2_G2 gear_p3_esc anchor gear_Gd ratchet drive_pawl cord_spool
cam_kill cam_floor stop_disc stop_lever sear sear_bracket
hammer_arm hammer_crank hammer_bar link band_post lift_plate_foot lift_plate lift_frame roller
wall_a wall_a_slot wall_b rear_wall roof_rear roof_mid roof_front floor_a floor_b
foot_back foot_front mount_plate bait_drawer bait_guide safety_tag
plate_back plate_mid plate_front"
for p in $PARTS; do echo "stl/$p.stl"; openscad -q -D "part=\"$p\"" -o "stl/$p.stl" squirrel_trap.scad; done
for p in plate_back_2d plate_mid_2d plate_front_2d hanger_2d; do echo "dxf/$p.dxf"; openscad -q -D "part=\"$p\"" -o "dxf/$p.dxf" squirrel_trap.scad; done
