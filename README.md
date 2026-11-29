# Clockwork squirrel trap: printable test rig

Parametric OpenSCAD model of the self-resetting trap from the web model, set up as a **weak-spring test rig**.
Units are millimetres. Nothing here is a finished or tested trap.

```
./export_stls.sh                 # writes stl/ (all parts) and dxf/ (frame plates)
python3 torque_calc.py 2 6       # drive torque for a 2 N band test and a 6 J full-strength spring
openscad squirrel_trap.scad      # assembly preview; -D 'part="gear_p1_G1"' etc. for single parts
```

## What the test rig does and does not do

- **Strike:** two rubber bands on a short lever pull the bar shut (`TEST = true`). With 2 N bands the bar has about 0.12 J.
- **Finger-safe stop:** `stop_block` x2 bolts inside the tunnel walls and stops the bar `STOP_GAP` = 25 mm above the floor. The bar can never close below that gap, so it cannot crush anything thicker than 25 mm, but keep fingers out of the tunnel anyway.
- **Everything else is real:** cam, yoke, sear, stop pawl, gear train, escapement, tilting floor, 100 s cycle.
- Test it with a **plush toy or a sock of sand on the treadle, never an animal**. Keep hands out of the tunnel and away from the gears while it runs, and wear eye protection when it snaps shut.

## Findings from the build that change the earlier plan

1. **Full strength does not work with this gearing.** With the drum turning 1 for 6 of the cam shaft, a 6 J strike needs
   about **90 N·m at the drum** (`torque_calc.py`). No printed train or drill-wound spring will do that.
   The test rig only needs 1 to 5 kg of hanging weight, which is why it is fine for now.
   For full strength: gear the drum *up* (drum faster than the cam shaft), lengthen `T_LIFT` to 40 s or more, and use a
   steel or machined train. Expect roughly 20 N·m at the drum, about a 13-turn power spring, and a 140 s cycle.
2. **The escapement is a concept.** A bare anchor with no pendulum or balance spring runs at a rate set by its own
   inertia and the drive torque. Expect to tune the dwell by adding M5 nuts to the anchor pocket. Measure it before trusting "60 s".
3. **The web model shows a 7 s lift; the CAD uses 20 s** to cut peak torque. Cam profiles come from the timeline
   parameters at the top of the .scad file, so changing them regenerates the cams.
4. The gear train was checked for tooth overlap at several cam angles: zero interference for all four meshes
   (a deliberately mis-phased control did overlap). Tooth backlash is `BL`; raise it if your printer over-extrudes.

## Test drive: weight instead of mainspring

Wind a cord (paracord) around the drum's outer groove area and hang a weight from it. The cord pays out about 37 mm per cycle.

| Band force | Weight on the 35 mm drum (incl. 2x margin) |
|---|---|
| 1 N | about 2.6 kg |
| 2 N | about 5.2 kg |

Start at 1 N. If the cam stalls mid-lift, add weight in 0.5 kg steps or lubricate before strengthening the bands.

## Bill of materials (hardware you buy)

| Qty | Item | Used for |
|---|---|---|
| 1 | 6 mm steel rod, about 200 mm | Cam shaft |
| 1 | 6 mm steel rod, about 180 mm | Kill-bar shaft |
| 6 | 4 mm rod or M4 bolts, 40 to 60 mm | Gear and anchor axles, hinge pin (300 mm) |
| 5 | M6 threaded rod, about 180 mm, with nuts | Plate spacers |
| 6 | M3 x 12 grub screws and M3 nuts | Cams, stop disc, compound gear on the cam shaft |
| 8 | M3 x 16 bolts and nuts | Wall lap joints |
| 2 | 624ZZ bearings on M4 bolts | Cam rollers (not yet modelled) |
| 2 | 2.5 mm rod or wire, 303 mm, with eyelets | Floor hangers (not yet modelled) |
| 2 | Rubber bands, about 60 mm | Test strike spring |
| 1 | 3 to 5 kg weight and 2 m paracord | Test drive |

## Parts and print notes

PLA is fine on the bench. PETG or ASA if it goes outside. Print gears and cams flat, 4 perimeters, 30% infill, 0.2 mm layers. Ream the 4 mm and 6 mm holes.

| Part (STL) | Qty | Notes |
|---|---|---|
| gear_pc_Gc, gear_p1_G1, gear_p2_G2, gear_p3_esc | 1 each | Compound gears: small gear and big gear on one sleeve |
| gear_Gd_drum | 1 | Hex arbor is printed upright and is weak: use for hand tests only, then swap in a steel hex stub |
| anchor | 1 | M5 nut pocket for tuning |
| cam_kill, cam_floor, stop_disc | 1 each | Pinned to the shaft with M3 grub screws |
| pawl | 1 | Needs a guide slot in the mid plate (not yet modelled) |
| wall_a, wall_b | 2 each | Half-thickness lap joint over x = -3 to 15 |
| rear_wall, roof_rear, roof_front | 1 each | |
| floor_a, floor_b, treadle | 1 each | Lap joint, hinge knuckles on floor_a |
| bar_arm | 2 | |
| kill_bar | 1 | Replace with 8 mm rod if you want it stiffer |
| crank, yoke, sear | 1 each | Crank includes the rubber-band lever |
| stop_block | 2 | Finger-safe stop (TEST) |
| band_post | 2 | Anchors for the rubber bands, on the outside of the walls |
| plate_back, plate_mid, plate_front | 1 each | 270 x 285 mm: too big for most printers. Laser-cut or CNC 3 mm acrylic or ply from `dxf/`, or print on a large bed |

## Not modelled yet (needed before it runs)

- Treadle-to-sear release link
- Roller and floor-hanger hardware
- Pawl guide slot
- Brackets joining the clockwork plates to the tunnel
- Post, bait hook, and a mount for the weight cord

Say the word and I'll add these next.
