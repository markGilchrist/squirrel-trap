# Hammer, bar and trip for the vertical tunnel (vertical hinge)

Source: `vertical_hammer.scad`. Export with `./export_vh.sh` (files `stl/vh_*.stl`). Nothing here has been printed, and the trap has never struck anything.

## Layout (model frame: x across, y out from the board, z up the tunnel)
- Tunnel inside faces: x -150 to -62, y 6 to 94. Entrance open at the bottom (z -255). Closed top wall z 45 to 51. Gear layer above it from z 55.
- **Hinge shaft: 6 mm rod, vertical, at (-138, 16).** The old model had y = 12. The arm hub is 9 mm in radius, so at y = 12 it cut 3 mm into the board as it turned (the sweep found this). At y = 16 it clears the board by 1 mm. `squirrel_trap.scad` now builds with `Y_H = 16` when `VERT=true`, and the whole gear layer follows it (see `PAWL_RELEASE.md`).
- The sector gear sits on the shaft above the top wall, as before.

## Hammer
| Part | Detail |
|---|---|
| Arms | 2 identical flat arms, 12 mm wide, 6 mm thick, 52 mm from the shaft to the bar rod. Lower arm z -42 to -36, upper arm z 22 to 28. M3 grub screw onto the shaft (from the +x side). `vh_arm.stl` x 2 |
| Bar | Vertical, 70 mm long (z -42 to 28), 10 x 8 mm section, on a 4 mm steel rod through both arm tips. `vh_bar.stl` |
| Moving mass | about 14 g arms, 6 g bar, 7 g rod: roughly 27 g |
| Swing | cocked: arm 3.6 deg short of pointing straight out from the board (bar at x -141, y 68). Closed: 74.7 deg round (bar at x -88, y 30) |
| Gap when closed | about 18 mm between the bar and the board face. It is set by arm length and the closed angle. |
| Stop pins | 8 mm pins at (-96.6, 16.3), one hung from the top wall and one rising from the foot bracket, each on an M4 bolt. The arms land on them with 0.6 mm to spare. `vh_pin.stl` x 2 |
| Hinge foot | `vh_foot.stl`: a plate in the corner under the lower arm that carries the bottom of the shaft and the lower stop pin, with a lip screwed through the board |

## Why the bait sits above the bar
The bar and arms sweep the whole cross-section at z -42 to 28. The bait dish is at z 34 to 40, above the upper arm. A squirrel reaching up to the bait has its head in the dish and its neck and shoulders in the bar's zone just below. The bar can never touch the dish.

## Trip: bait lever
- A dish 26 mm across at (x -100, y 48, z 37) on a lever that pivots on a 4 mm pin along x at (y 14, z 40). Two ears hung from the top wall carry the pin (`vh_baitlever.stl`, `vh_baitears.stl`).
- A tug on the bait pulls the dish down. 6 mm of dish travel is a 10 degree turn.
- The cable is attached to the lever arm at y = 30 through a vertical 1.6 mm hole. It goes straight up through a 3 x 10 mm slot in the top wall (x -101.5 to -98.5, y 25 to 35), then runs flat under the upper plate to the cable post and on to the pawl. The cable path and the pawl are in `PAWL_RELEASE.md`.
- The pull on the arm at y = 30 (16 mm from the pivot) is 16 x 0.175 rad = 2.8 mm. The pawl needs under 1 mm.
- Trigger force comes from the pawl return band. A light band means a hair trigger. Set it by test with the sock of sand, not with an animal.
- A safety bolt through the upper plate sits in the way of the pawl tail. Keep it in while you handle the trap.

## Checks run (OpenSCAD volumes in mm3, hammer swept from -3.6 to 80 degrees)
| Hammer against | Result |
|---|---|
| Walls, board, roof, top wall | 0.0 at every angle from -3.6 to 80 |
| Hinge foot bracket | 0.0 at every angle |
| Bait lever and ears | 0.0 |
| Stop pins | 0.6 at 74.7 (facet noise), 11.3 at 75.5, 57 at 77: the pins stop it |

## Not checked or not built
- The strike energy. A rubber-band or spring drive for the hammer fall is not designed. The old TEST rig used a light rubber-band hammer.
- Whether a squirrel will pull on a bait dish hard enough. A treadle is not workable in an upright tunnel (the animal grips the walls, so there is no floor load), so this is a guess to test with bait, not a settled design.
- Dynamics: peak force on the stop pins and the shaft, and what the arm hub's printed grub-screw seat will take. Use a steel shaft with a flat for the grub screw.
- Bar-to-animal geometry. The 18 mm closing gap is a number, not a kill spec.
