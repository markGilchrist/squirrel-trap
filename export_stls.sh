#!/usr/bin/env bash
# Exports the printable parts (needs OpenSCAD 2021.01+).
#   stl/ and dxf/         the post-mounted trap (the current design, built with VERT=true)
#   legacy/stl, legacy/dxf the horizontal floor-tilt version, kept for reference (built with VERT=false)
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl dxf legacy/stl legacy/dxf
MAIN="gear_pc_Gc gear_p1_G1 gear_p2_G2 gear_p3_esc anchor gear_Gd ratchet drive_pawl cord_spool
gear_sector ratchet_ring gear_idler gear_driver pawl_v pawl_spacer gear_jig pawl_jig cable_post band_pin pawl_stub
stop_disc plunger plunger_guide
trip_plate trip_arm_a trip_arm_b
hammer_arm hammer_bar band_post
wall_a wall_a_plus wall_b rear_wall roof_rear roof_mid roof_front
safety_tag
pin standoff"
MAIN_DXF="plate_A_2d plate_B_2d plate_D_2d base_plate_2d"
LEGACY="floor_a floor_b rocker cam_floor roller mount_plate pawl"
LEGACY_DXF="plate_A_2d plate_B_2d plate_C_2d plate_D_2d hanger_2d"
for p in $MAIN; do echo "stl/$p.stl"; openscad -q -D VERT=true -D "part=\"$p\"" -o "stl/$p.stl" squirrel_trap.scad; done
for p in $MAIN_DXF; do echo "dxf/$p.dxf"; openscad -q -D VERT=true -D "part=\"$p\"" -o "dxf/$p.dxf" squirrel_trap.scad; done
for p in $LEGACY; do echo "legacy/stl/$p.stl"; openscad -q -D VERT=false -D "part=\"$p\"" -o "legacy/stl/$p.stl" squirrel_trap.scad; done
for p in $LEGACY_DXF; do echo "legacy/dxf/$p.dxf"; openscad -q -D VERT=false -D "part=\"$p\"" -o "legacy/dxf/$p.dxf" squirrel_trap.scad; done
