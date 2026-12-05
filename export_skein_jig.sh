#!/usr/bin/env bash
# Exports the skein test jig parts to jig/ (needs OpenSCAD 2021.01+).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p jig
for p in block_a block_b hook_collar crank ratchet_wheel hold_pawl count_pinion count_dial torque_arm scale_pad rest_post loop_jig; do
  echo "jig/$p.stl"; openscad -q -D "part=\"$p\"" -o "jig/$p.stl" skein_jig.scad
done
