# Parts list: post-mounted squirrel trap test rig

Three groups: **print**, **cut or machine (outsource)**, **buy**. This is for the post-mounted design (see `README.md`). Quantities for screws and nuts are approximate; buy about 20% spare. Files are in `stl/` and `dxf/` (regenerate with `./export_stls.sh`). Parts for the earlier horizontal version are in `legacy/`.

Print and test in stages (see the README). The gear test (`GEAR_TEST.md`) comes first.

## 1. Print (37 pieces, 32 distinct STL files)

Material: PLA is fine for a bench test. Use **PETG** for `pawl_v`, `plunger`, `trip_plate`, `trip_arm_a`, `trip_arm_b`, `drive_pawl` and anything left outdoors. Gears: 4 perimeters, 30% infill, 0.2 mm layers, flat on the bed.

| File | Qty | Stage | Notes |
|---|---|---|---|
| gear_sector | 1 | 1 | 40T with 11 teeth over about 100 degrees, hub and three lugs. Grub screw to the hinge shaft |
| ratchet_ring | 1 | 1 | The ratchet teeth, as a separate piece. Pockets on its underside drop over the three lugs on `gear_sector`; print pocket side down and glue. Reprint this and `pawl_v` alone when tuning the pawl |
| gear_idler | 1 | 1 | Plain 30T on a 4 mm axle |
| gear_driver | 1 | 1 | 40T with 8 teeth over 72 degrees (first and last shortened). Grub screw to the cam shaft |
| pawl_v | 1 | 1 | PETG. Pawl with a drop and a foot at the tail for arm A |
| pawl_spacer | 1 | 1 | 6 mm tube under the pawl |
| gear_jig | 1 | 1 | Test plate that holds the gears at the real spacing. Not part of the finished trap |
| hammer_arm | 2 | 2 | Print one as drawn and one mirrored (hub boss toward the tunnel centre) |
| hammer_bar | 1 | 2 | 8 x 8 x 68 mm; slides on a 4 mm rod |
| band_post | 4 | 2 | Two hold the hammer bands (x -50), two are the arm stops (x -104). Print two as drawn and two mirrored |
| gear_pc_Gc | 1 | 3 | 15T + 72T on one sleeve, grub screw to the cam shaft |
| gear_p1_G1 | 1 | 3 | |
| gear_p2_G2 | 1 | 3 | |
| gear_p3_esc | 1 | 3 | 12T pinion + escape wheel |
| anchor | 1 | 3 | Nut pocket for tuning masses |
| gear_Gd | 1 | 3 | 90T, free on the arbor |
| ratchet | 1 | 3 | Grub screw to the arbor |
| drive_pawl | 1 | 3 | PETG |
| cord_spool | 1 | 3 | Outside plate D |
| stop_disc | 1 | 4 | Grub screw. The notch sits at the top |
| plunger | 1 | 4 | PETG. Lug for push rod B; ear for the return band |
| plunger_guide | 1 | 4 | One file that prints as two blocks; screw both to a plate or bracket either side of the plunger |
| trip_plate | 1 | 5 | PETG. Two grub screws onto the trip shaft |
| trip_arm_a | 1 | 5 | PETG. Pushes the pawl foot; band hole near the tip |
| trip_arm_b | 1 | 5 | PETG. Slotted tip for push rod B |
| wall_a | 1 | 6 | Side wall (-z side), rear half |
| wall_a_plus | 1 | 6 | Side wall (+z side), rear half, with pilots for plate A |
| wall_b | 2 | 6 | Front halves |
| rear_wall | 1 | 6 | |
| roof_rear | 1 | 6 | |
| roof_mid | 1 | 6 | |
| roof_front | 1 | 6 | |
| safety_tag | 1 | 5 | Print in red |

### Printed fittings for bench tests (in place of metal)

We are sense-checking, so printed parts are fine where the loads are light. The test bands pull about 1 N a side, so the hinge shaft sees small loads. These are drafts, not yet tested:

| Metal part | Printed replacement | Notes |
|---|---|---|
| 4 mm axles (gear, anchor, idler, pawl pivot) | `pin`, `-D PIN_D=4 -D PIN_L=40` | Print on its side in PETG, 100% infill. The head stops it sliding out; hold the other end with a printed clip or a dab of glue |
| M6 frame spacers | `standoff`, `-D STANDOFF_L=16` | Hex spacer with an M3 hole each end; length is the plate gap. Needs M3 screws, so the plate holes must be re-drilled |
| 6 mm hinge and cam shafts | `pin` with `PIN_D=6` | Weakest link: layers split along the shaft. Keep steel here until the arms and gears work |
| 4 mm trip shaft, 150 mm | Keep steel | A long thin print flexes |
| Frame plates A, B, D (270 mm) | Not yet | Larger than most print beds. Plan: print them in tiles, or keep cardboard, ply or laser-cut for now |

When the printed pins work, a later version can mould them into the plates or gear hubs as bosses, which removes the loose parts.

## 2. Cut or machine (outsource)

| Item | Qty | Spec | Source file |
|---|---|---|---|
| Frame plate A | 1 | About 270 x 315 x 3 mm acrylic or ply, laser or CNC. Screws to the outside of one wall | `dxf/plate_A_2d.dxf` |
| Frame plate B | 1 | 270 x 288 x 3 mm. 16 mm out from plate A | `dxf/plate_B_2d.dxf` |
| Frame plate D | 1 | 270 x 250 x 3 mm. Outer plate of the gear train | `dxf/plate_D_2d.dxf` |
| Kill board | 1 | 6 mm ply or acrylic sheet, about 300 x 96 mm. **Attachment to the walls not designed yet** | |
| Steel rod cut to length | see section 3 | Your supplier can cut the rods; ask for square, deburred ends | |

Use cardboard templates from the DXFs for a first fit.

## 3. Buy

### Rods and shafts

| Qty | Item | Length | Used for |
|---|---|---|---|
| 1 | 6 mm steel rod | 125 mm | Hinge shaft (through both walls and plates A and B) |
| 1 | 6 mm steel rod | 125 mm | Cam shaft (through plates A, B and D) |
| 1 | 4 mm steel rod | 160 mm | Trip shaft |
| 1 | 4 mm steel rod | 100 mm | Bar rod through the arm tips |
| 6 | 4 mm steel rod | 25 to 60 mm | p1/G1, p2/G2, p3/esc and anchor axles (60), idler axle (25), pawl pivot (25) |
| 5 | M6 threaded rod | 80 mm | Frame spacers through plates A, B and D |
| 1 | M3 threaded rod | 150 mm | Push rod B (with 2 M3 nuts) |
| 1 | M8 hex bolt | 110 mm | Drive arbor (13 mm head for a drill socket) |

### Bolts, screws and nuts

| Qty | Item | Used for |
|---|---|---|
| 4 | M4 bolts with nuts (16 to 40 mm) | Pawl pivot, drive pawl pivot, spares |
| 1 | M4 x 25 bolt with nut | Safety pin (through plate B, over the pawl tail) |
| 2 | M3 x 20 bolts with nuts and 8 mm spacers | Band anchor pins in plates A and D |
| 12 | M3 grub screws (M3 x 6), plus M3 nuts | gear_driver, gear_sector, gear_pc_Gc, ratchet, cord_spool, 2 arms, trip plate, 2 trip arms, stop_disc |
| about 24 | M3 x 16 screws | Roof screws, wall laps, rear wall to side walls and roof |
| about 20 | M3 x 10 screws | Plate A to the wall (6), plunger guide (4), band posts and arm stops (8), spares |
| about 30 | M3 nuts and washers | Push-rod nuts, the above |
| 30 | M6 nuts and 30 M6 washers | Frame spacers (a nut each side of each plate) |
| 2 | M8 nuts and 4 M8 washers | Arbor |
| 6 | M5 nuts | Tuning masses for the anchor (start with 2) |

### Other

| Qty | Item | Used for |
|---|---|---|
| 10 | Rubber bands, about 50 mm, thin ones for the return bands | Hammer (1 per side, plus spares), trip-plate and plunger return bands, drive pawl |
| 1 | Torsion spring, 4 mm ID, wire about 0.6 mm | Pawl spring |
| 1 | Weight, 1 to 5 kg (sandbag, kettlebell) | Test drive; about 3 kg at 1 N bands per side |
| 2 m | Paracord or similar | Weight cord |
| 1 | Post or tree trunk section, plus straps or screws | Mounting. **The bracket is not designed yet** |
| 1 | Plush toy or a sock of sand, 300 g or more | Trip-plate test dummy |
| | PTFE or light machine grease | Gears, axles |
| | Thread-locker, cyanoacrylate or epoxy | Backup for the rear wall and wall laps |
| | 3.4 mm, 4.4 mm and 6.4 mm drill bits or reamers | Cleaning up printed holes |
| | Cordless drill with a 13 mm socket | Winding, later |

## Legacy parts (earlier horizontal version, not needed for the post-mounted trap)

In `legacy/stl`: `floor_a`, `floor_b`, `rocker`, `cam_floor`, `roller`, `mount_plate`, `pawl`. In `legacy/dxf`: `plate_C_2d`, `hanger_2d` (and the horizontal versions of plates A, B and D). Do not print these for the post-mounted trap.

## Gaps in the design you should know about

- **Kill board and tree bracket are not designed.** The wall bottoms have no screw holes for the board yet.
- **No set screws on the anchor, the escape wheel or the other free-spinning gears.** They turn freely on their rods; grease them.
- **Escapement timing needs tuning.** Plan to try different tuning masses and re-time the dwell.
- **Squirrel dummy and bait** are yours to supply.
