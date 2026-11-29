# Complete parts list: clockwork squirrel trap test rig

Three groups: **print**, **cut or machine (outsource)**, **buy**. This list is for the v4 spring-loaded hinged-hammer design. Quantities for screws and nuts are approximate; buy about 20% spare.
Files named below are in `stl/` and `dxf/` (regenerate with `./export_stls.sh`).

## 1. Print (44 pieces, 39 distinct STL files)

Material: PLA is fine for a bench test. Use **PETG** for `floor_a` (living hinge), `drive_pawl`, `sear`, `stop_lever`, the two lift plates, the two links and anything outdoors. Gears and cams: 4 perimeters, 30% infill, 0.2 mm layers, flat on the bed.

| File | Qty | Group | Notes |
|---|---|---|---|
| gear_pc_Gc | 1 | Gear train | 15T + 72T on one sleeve, grub screw to the cam shaft |
| gear_p1_G1 | 1 | Gear train | |
| gear_p2_G2 | 1 | Gear train | |
| gear_p3_esc | 1 | Gear train | 12T pinion + escape wheel |
| anchor | 1 | Gear train | Nut pocket for tuning masses |
| gear_Gd | 1 | Drive | 90T, free on the arbor |
| ratchet | 1 | Drive | Grub screw to the arbor |
| drive_pawl | 1 | Drive | PETG |
| cord_spool | 1 | Drive | Outside the front plate |
| cam_kill | 1 | Cams | Grub screw; roller rides on top |
| cam_floor | 1 | Cams | Grub screw |
| stop_disc | 1 | Cams | Grub screw |
| stop_lever | 1 | Triggers | PETG; print on its flat side |
| sear | 1 | Triggers | PETG |
| sear_bracket | 1 | Triggers | Has the safety-pin tab |
| hammer_arm | 2 | Hammer | Print one as drawn and one mirrored (hub boss toward the tunnel centre) |
| hammer_crank | 2 | Hammer | Print one as drawn and one mirrored |
| hammer_bar | 1 | Hammer | 8 x 8 x 76 mm; slides on a 4 mm rod |
| link | 2 | Hammer | Flat strap and foot with the crank-pin slot; the same part for both sides |
| band_post | 2 | Hammer | Print one as drawn and one mirrored |
| lift_plate_foot | 1 | Lift | PETG. The plate at z -10 to -5, with the foot |
| lift_plate | 1 | Lift | PETG. The plate at z 5 to 10 |
| lift_frame | 1 | Lift | |
| roller | 2 | Lift | One for the kill cam, one for the floor cam |
| wall_a | 1 | Tunnel | The -z side wall, rear half |
| wall_a_slot | 1 | Tunnel | The +z side wall, rear half, with the bait drawer slot |
| wall_b | 2 | Tunnel | Front halves |
| rear_wall | 1 | Tunnel | |
| roof_rear | 1 | Tunnel | |
| roof_mid | 1 | Tunnel | |
| roof_front | 1 | Tunnel | |
| floor_a | 1 | Tunnel | PETG. Includes the treadle and living hinge |
| floor_b | 1 | Tunnel | |
| foot_back | 1 | Mounting | |
| foot_front | 1 | Mounting | |
| mount_plate | 1 | Mounting | 160 x 130 mm |
| bait_drawer | 1 | Mounting | Print flat |
| bait_guide | 1 | Mounting | |
| safety_tag | 1 | Mounting | Print in red |

## 2. Cut or machine (outsource)

| Item | Qty | Spec | Source file |
|---|---|---|---|
| Frame plate, back | 1 | 270 x 285 x 3 mm acrylic or ply, laser or CNC | `dxf/plate_back_2d.dxf` |
| Frame plate, mid | 1 | Same | `dxf/plate_mid_2d.dxf` |
| Frame plate, front | 1 | Same | `dxf/plate_front_2d.dxf` |
| Floor hanger strap | 1 | 12 x 3 mm aluminium bar, 315 mm long, holes at 303 mm centres. Laser-cut or drill and file | `dxf/hanger_2d.dxf` |
| Steel rod cut to length | see section 3 | Your supplier can cut the rods; ask for square, deburred ends | |

The plates can be printed instead if you have a bed of 285 mm or more, but 3 mm sheet is stiffer.

## 3. Buy

### Rods and shafts

| Qty | Item | Length | Used for |
|---|---|---|---|
| 1 | 6 mm steel rod | 160 mm | Cam shaft |
| 1 | 6 mm steel rod | 112 mm | Hammer hinge shaft |
| 1 | 4 mm steel rod | 100 mm | Bar rod through the arm tips |
| 1 | 4 mm steel rod | 150 mm | Floor hinge pin |
| 4 | 4 mm steel rod | 60 mm | p1/G1, p2/G2, p3/esc and anchor axles |
| 5 | M6 threaded rod | 190 mm | Frame spacers |
| 1 | M3 threaded rod | 160 mm | Sear rod |
| 1 | M3 threaded rod | 200 mm | Stop-lever rod |
| 1 | M8 hex bolt | 110 mm | Drive arbor (13 mm head for a drill socket) |

### Bolts, screws and nuts

| Qty | Item | Used for |
|---|---|---|
| 9 | M4 bolts with nuts (16 to 40 mm) | Lift roller axle 28, floor roller axle 30, floor lug pin 20, sear pivot 30, stop-lever pivot 40, drive pawl pivot 16, crank pins 20 (2), spare |
| 1 | M4 x 70 bolt with nut | Safety pin |
| 4 | M4 x 25 bolts with nuts | Mount plate to rear wall |
| 10 | M3 grub screws, M3 x 6, plus 10 M3 nuts | cam_kill, cam_floor, stop_disc, gear_pc_Gc, ratchet, cord_spool, 2 arms, 2 cranks |
| 4 | M3 x 20 screws | Feet and roof (the four at the foot slabs) |
| about 28 | M3 x 16 screws | Remaining roof screws, wall laps, rear wall to side walls and roof, lift plates to frame (4), links to frame (4) |
| 17 | M3 x 12 screws with nuts | Feet to plates, sear bracket (12), floor lap (5, nuts in hex traps under `floor_b`) |
| 8 | M3 x 10 screws | Bait guide (2), band posts (4), spares |
| 4 | M3 bolts, 10 to 25 mm, with nuts | Drive pawl band post, stop-lever band post, spares |
| about 30 | M3 nuts and washers | Rod nuts (nut on top of each trigger arm, nuts at the treadle), the above |
| 30 | M6 nuts and 30 M6 washers | Frame spacers (a nut each side of each plate) |
| 2 | M8 nuts and 4 M8 washers | Arbor |
| 6 | M5 nuts | Tuning masses for the anchor (start with 2) |

### Other

| Qty | Item | Used for |
|---|---|---|
| 8 | Rubber bands, about 50 mm | Hammer (1 per side, plus spares), stop lever (1), drive pawl (1) |
| 1 | Weight, 1 to 5 kg (sandbag, kettlebell) | Test drive |
| 2 m | Paracord or similar | Weight cord |
| 1 | Post, plus 2 hose clamps or 4 screws | Mounting; the mount plate has strap slots and screw holes |
| 1 | Plush toy or a sock of sand, 300 g or more | Treadle test dummy |
| | PTFE or light machine grease | Gears, axles, cam rollers |
| | Thread-locker, cyanoacrylate or epoxy | Backup for the rear wall and floor lap |
| | 3.4 mm, 4.4 mm and 6.4 mm drill bits or reamers | Cleaning up printed holes |
| | Cordless drill with a 13 mm socket | Winding, later |

## Gaps in the design you should know about

- **Screw holes now cover the rear wall and the floor lap.** Side walls screw into the rear wall's end faces (6 screws, self-tapping into 2.6 mm pilot holes). Two screws come down from the roof into its top edge. The floor lap has 5 M3 screws with nuts in hex traps under `floor_b`. The mount plate bolts also clamp the rear wall. Self-tapping M3 into printed pilots holds the rear wall, but test it. If it loosens, use epoxy as well.
- **No set screws on the anchor, the escape wheel or the other free-spinning gears.** They turn freely on their rods; grease them.
- **Squirrel dummy and bait** are yours to supply.
- **Escapement timing needs tuning.** Plan to try different tuning masses and re-time the dwell.
