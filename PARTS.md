# Complete parts list: clockwork squirrel trap test rig (v7)

Three groups: **print**, **cut or machine (outsource)**, **buy**. This list is for the v7 design: rear-hinged hammer, gear-only re-arm (sector gear, idler, driver gear with a toothless part), ratchet pawl and a floor rocker trigger. Quantities for screws and nuts are approximate; buy about 20% spare.
Files named below are in `stl/` and `dxf/` (regenerate with `./export_stls.sh`).

## 1. Print (38 pieces, 33 distinct STL files)

Material: PLA is fine for a bench test. Use **PETG** for `floor_a` (living hinge), `drive_pawl`, `pawl`, `rocker`, `plunger` and anything outdoors. Gears and cams: 4 perimeters, 30% infill, 0.2 mm layers, flat on the bed.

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
| cord_spool | 1 | Drive | Outside plate D |
| gear_driver | 1 | Re-arm | 40T with 8 teeth over 72 degrees only (first and last shortened). Grub screw to the cam shaft |
| gear_idler | 1 | Re-arm | Plain 30T, turns on a 4 mm axle |
| gear_sector | 1 | Re-arm | 40T with 11 teeth over about 100 degrees, plus the ratchet ring. Grub screw to the hinge shaft |
| pawl | 1 | Re-arm | PETG. Ratchet pawl; the tail has a vertical hole for loose rod A |
| rocker | 1 | Trigger | PETG. Print with the ears pointing up. Hangs under the floor on a 4 mm axle |
| plunger | 1 | Trigger | PETG. Stop plunger; the lug has a vertical hole for loose rod B |
| plunger_guide | 2 | Trigger | One STL file that prints as two separate blocks; screw both to plate C either side of the plunger |
| cam_floor | 1 | Cams | Grub screw |
| stop_disc | 1 | Cams | Grub screw. The notch sits at the top |
| hammer_arm | 2 | Hammer | Print one as drawn and one mirrored (hub boss toward the tunnel centre) |
| hammer_bar | 1 | Hammer | 8 x 8 x 76 mm; slides on a 4 mm rod |
| band_post | 4 | Hammer | Two hold the rubber bands (x -50), two are the arm stops (x -104). Print two as drawn and two mirrored |
| roller | 1 | Cams | Floor-cam follower |
| wall_a | 1 | Tunnel | The -z side wall, rear half (pilots for plate C) |
| wall_a_plus | 1 | Tunnel | The +z side wall, rear half (pilots for plate A) |
| wall_b | 2 | Tunnel | Front halves |
| rear_wall | 1 | Tunnel | |
| roof_rear | 1 | Tunnel | |
| roof_mid | 1 | Tunnel | |
| roof_front | 1 | Tunnel | |
| floor_a | 1 | Tunnel | PETG. Print upside down. Includes the treadle, living hinge, hanger clevis and rocker lugs |
| floor_b | 1 | Tunnel | |
| mount_plate | 1 | Mounting | 102 x 130 mm |
| safety_tag | 1 | Mounting | Print in red |

## 2. Cut or machine (outsource)

| Item | Qty | Spec | Source file |
|---|---|---|---|
| Frame plate A | 1 | 270 x 288 x 3 mm acrylic or ply, laser or CNC. Screws to the outside of the +z wall | `dxf/plate_A_2d.dxf` |
| Frame plate B | 1 | Same size. 16 mm out from plate A | `dxf/plate_B_2d.dxf` |
| Frame plate D | 1 | 270 x 250 x 3 mm. Outer plate of the gear train | `dxf/plate_D_2d.dxf` |
| Bracket plate C | 1 | 3 mm acrylic or ply. Screws to the outside of the -z wall | `dxf/plate_C_2d.dxf` |
| Floor hanger strap | 1 | 12 x 3 mm aluminium bar, 187 mm long, holes at 175 mm centres. Laser-cut or drill and file | `dxf/hanger_2d.dxf` |
| Steel rod cut to length | see section 3 | Your supplier can cut the rods; ask for square, deburred ends | |

The plates can be printed instead if you have a bed of 290 mm or more, but 3 mm sheet is stiffer.

## 3. Buy

### Rods and shafts

| Qty | Item | Length | Used for |
|---|---|---|---|
| 1 | 6 mm steel rod | 200 mm | Cam shaft (runs from the floor cam, through plate C, across above the roof, through plates A, B and D) |
| 1 | 6 mm steel rod | 125 mm | Hammer hinge shaft (through both walls, plates A and B) |
| 1 | 4 mm steel rod | 100 mm | Bar rod through the arm tips |
| 1 | 4 mm steel rod | 120 mm | Floor hinge pin |
| 1 | 4 mm steel rod | 100 mm | Rocker axle |
| 6 | 4 mm steel rod | 25 to 60 mm | p1/G1, p2/G2, p3/esc and anchor axles (60), idler axle (25), pawl pivot (25) |
| 5 | M6 threaded rod | 80 mm | Frame spacers through plates A, B and D |
| 1 | M3 threaded rod | 80 mm | Loose rod A (rocker to pawl tail) |
| 1 | M3 threaded rod | 180 mm | Loose rod B (rocker to plunger lug) |
| 1 | M8 hex bolt | 110 mm | Drive arbor (13 mm head for a drill socket) |

### Bolts, screws and nuts

| Qty | Item | Used for |
|---|---|---|
| 6 | M4 bolts with nuts (16 to 40 mm) | Floor roller axle, hanger pins, drive pawl pivot, spares |
| 1 | M4 x 25 bolt with nut | Safety pin (through plate B, over the pawl tail) |
| 4 | M4 x 25 bolts with nuts | Mount plate to rear wall |
| 8 | M3 grub screws, M3 x 6, plus 8 M3 nuts | cam_floor, stop_disc, gear_driver, gear_sector, gear_pc_Gc, ratchet, cord_spool, 2 arms |
| about 24 | M3 x 16 screws | Roof screws, wall laps, rear wall to side walls and roof |
| about 20 | M3 x 10 screws | Plate A to the +z wall (6), plate C to the -z wall (4) and to the plunger guide (4), band posts and arm stops (8) |
| 5 | M3 x 12 screws with nuts | Floor lap (nuts in hex traps under `floor_b`) |
| about 30 | M3 nuts and washers | Rod nuts (nut and 9 mm washer on top of the pawl tail, nut on top of the plunger lug), the above |
| 30 | M6 nuts and 30 M6 washers | Frame spacers (a nut each side of each plate) |
| 2 | M8 nuts and 4 M8 washers | Arbor |
| 6 | M5 nuts | Tuning masses for the anchor (start with 2) |

### Other

| Qty | Item | Used for |
|---|---|---|
| 8 | Rubber bands, about 50 mm | Hammer (1 per side, plus spares), drive pawl (1) |
| 1 | Weight, 1 to 5 kg (sandbag, kettlebell) | Test drive; about 3 kg at 1 N bands per side |
| 2 m | Paracord or similar | Weight cord |
| 1 | Post, plus 2 hose clamps or 4 screws | Mounting; the mount plate has screw holes |
| 1 | Plush toy or a sock of sand, 300 g or more | Treadle test dummy |
| | PTFE or light machine grease | Gears, axles, cam rollers |
| | Thread-locker, cyanoacrylate or epoxy | Backup for the rear wall and floor lap |
| | 3.4 mm, 4.4 mm and 6.4 mm drill bits or reamers | Cleaning up printed holes |
| | Cordless drill with a 13 mm socket | Winding, later |

## Extra parts for the vertical concept (not built)

| Item | Qty | Used for |
|---|---|---|
| `pawl_v`, `trip_plate`, `trip_arm_a`, `trip_arm_b` (STL) | 1 each | Trip mechanism; print `trip_arm_a` and `trip_arm_b` with PETG |
| 4 mm steel rod, 160 mm | 1 | Trip shaft |
| M3 threaded rod, 150 mm | 1 | Push rod B (with 2 M3 nuts) |
| Thin rubber bands or elastic | 2 | Trip-plate return band, plunger return band |
| Torsion spring, 4 mm ID, wire about 0.6 mm | 1 | Pawl spring |
| M3 x 20 bolts with nuts and 8 mm spacers | 2 | Band anchor pins in plates A and D |
| M3 grub screws (M3 x 6) and nuts | 4 | Trip plate and the two arms |

## Gaps in the design you should know about

- **Rebaiting has no drawer now.** With the safety pin in, reach in from the entrance and set the bait on the rear wall. A small bait shelf is not modelled yet.
- **The gear mesh at the end of the lift is untested.** The last driver tooth must leave the idler cleanly as the pawl takes the load. The CAD checks the meshes at fixed angles, not the exit under load.
- **Screw holes cover the walls, the rear wall and the floor lap.** Self-tapping M3 into printed pilots holds, but test it.
- **No set screws on the anchor, the escape wheel or the other free-spinning gears.** They turn freely on their rods; grease them.
- **Squirrel dummy and bait** are yours to supply.
- **Escapement timing needs tuning.** Plan to try different tuning masses and re-time the dwell.
