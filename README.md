# Clockwork squirrel trap: printable test rig (v2)

Parametric OpenSCAD model of the self-resetting trap, set up as a **weak-spring test rig**. Units are millimetres.
This is a first prototype. It has been checked for part-to-part collisions in the model, **not built or run**.
Expect to iterate on the escapement timing, the sear and the stop lever.

![assembly](img/assembly_iso.png)

```
./export_stls.sh                 # writes stl/ (printable parts) and dxf/ (frame plates, hanger strap)
python3 torque_calc.py 1 6       # drive weight for a 1 N band test, and the full-strength 6 J case
openscad squirrel_trap.scad      # assembly preview; -D 'part="gear_p1_G1"' for one part
```

## Safety: what this rig is and is not

- **Strike:** rubber bands on a lever, about 2 N. The bar's closing angle is set by the cam's base circle, so it stops **25 mm above the floor** (`TEST = true`). Print the two `stop_block` parts as a second stop.
- It cannot crush anything thinner than 25 mm. Keep fingers out of the tunnel, and away from gears and cams while it runs. The re-cock and floor-tilt stages have pinch points.
- **Safety pin (always in when you are near the trap):** an M4 x 70 bolt goes in from the back plate through the sear bracket tab, under the end of the sear arm. It holds the sear on its catch and, because both trigger rods hang from the treadle, it also stops the treadle dipping far enough to release the stop lever. With the pin in you can press the treadle, rebait and service the trap and nothing fires. Fit the red `safety_tag` under the bolt head so you can see it. Pull the pin last, after you are clear. Set the nut on each rod so there is **no more than 1.5 mm** of free play above the arm, or the treadle can move far enough to matter.
- Test with a **plush toy or a sock of sand (about 300 g or more)** on the treadle. Never an animal.
- `TEST = false` makes a bar that closes fully. Do not use that until the rig works and you have a proper spring design (see the torque finding below).

## Rebaiting without triggering the trap

Do not reach into the tunnel. The bait sits on a **drawer** that slides out of the +z side wall.

1. Fit the safety pin (see above).
2. Pull the drawer out by its knob. The bait well comes out of the tunnel and sits in the open-top guide channel on the outside of the wall, about 70 mm out.
3. Rebait, push the drawer fully in, then remove the safety pin.

The drawer is a friction fit in its guide. The wall slot is 20 x 14 mm, too small for a squirrel to get through.

## The cycle (100 s) and how each stage works

| Time | What happens | Part that does it |
|---|---|---|
| 0 s | Treadle dips about 8 mm. Two rods pull the **sear** and the **stop lever** off their catches. | treadle, rods, sear, stop_lever |
| 0 to 60 s | Strike spring closes the bar. The cam shaft turns slowly, paced by the escapement. | gear train, anchor |
| 60 to 64 s | Floor cam lets the floor tilt. The carcass falls out, so the treadle springs back up. | cam_floor, hanger strap, floor_a |
| 64 to 84 s | Kill-bar cam pushes the yoke, the crank lifts the bar and re-cocks the spring. The sear drops back over the yoke's lug. | cam_kill, yoke_plate, crank |
| 88 to 94 s | Floor returns level. | cam_floor |
| 98 to 100 s | Stop lever drops into the disc notch and the cam shaft parks. | stop_disc, stop_lever |

**Cycle order matters.** The floor tilts *before* the bar lifts. If the carcass still sat on the treadle when the bar came up, the treadle would hold the sear open and the bar would snap shut again.
The web demo shows the older order, so it no longer matches this CAD.

## Findings that matter before you print

1. **Full strength does not work with this gearing.** With the drum turning 1 for every 6 turns of the cam shaft, a 6 J strike needs about 90 N·m at the drum. For a real spring: gear the drum up, lengthen `T_LIFT` to 40 s or more, use a metal train. That points to about 20 N·m and a roughly 13-turn power spring.
2. **The escapement is a concept.** A bare anchor with no pendulum runs at a rate set by its inertia and the drive torque. Add M5 nuts to the anchor pocket to slow it, and time it before trusting "60 s".
3. **Gear meshes** were checked for tooth overlap at several cam angles: none (earlier build; the gears are unchanged).
4. **Safety pin check:** in the model, with the pin fitted, the sear arm can rotate about 1.5 degrees before it hits the pin. That moves the tooth about 0.7 mm, against 5 mm of overlap on the yoke's lug, so the catch holds.
5. **Parts that rely on tolerances:** the treadle is printed in place with a 1.2 mm living hinge (use PETG). The sear and stop lever use lost-motion rods: the nut sits **above** the arm, so the arm can slide down the rod freely.

## Assembly order

1. Tunnel: join `wall_a` + `wall_b` (two sides) with the lap joint and M3 bolts. Fit `rear_wall` between them and screw it to each wall (3 x M3 x 16 per side, into the pilot holes in its end faces). Fit the roofs on top with M3 screws into the wall tops, plus 2 screws down into the rear wall's top edge (M3 x 16, world z 0 and 30). Bolt `mount_plate` to the rear wall (4x M4).
2. Floor: press the 4 mm hinge pin through the wall lugs and `floor_a` knuckles. Screw `floor_b` to `floor_a` through the lap (5 x M3 x 12, nuts in the hex traps under `floor_b`).
3. Cage: three frame plates on five M6 rods (back plate z -82, mid plate z 34, front plate z 88). Fit `foot_back` and `foot_front` to the outer plates, then screw them to the roof rear piece.
4. Shafts: 6 mm cam shaft through all three plates with `cam_floor` outside the back plate, `cam_kill`, `stop_disc` and `gear_pc_Gc`, each fixed with an M3 grub screw. 6 mm kill-bar shaft with the two `bar_arm`s, `crank` and `band_lever`.
5. Gears: p1/G1, p2/G2, p3/escape wheel and the anchor on 4 mm rods between the mid and front plates.
6. Drive: M8 bolt through the mid and front plates with `gear_Gd` free on it, `ratchet` fixed with a grub screw, `drive_pawl` on an M4 bolt, `cord_spool` outside the front plate.
7. Yoke: two `yoke_plate`s (one with the lug), `roller` on an M4 axle. The crank pin is an M4x28 bolt through the crank and both plate windows.
8. Triggers: `sear_bracket` on the roof (4x M3), `sear` on an M4 bolt, `stop_lever` on an M4 bolt through the mid plate. Two 3 mm rods from the treadle holes up through the roof holes, with a nut on top of each arm (no more than 1.5 mm of free play). Then the safety pin: M4 x 70 bolt through the back plate and bracket tab, with the `safety_tag`.
9. Floor hanger: flat-bar strap from `dxf/hanger_2d.dxf` between the lug on the floor wing and the floor roller, on the outer side of the back plate.
10. Rubber bands: from `band_lever` to `band_post` (screwed to the outside of the +z wall at x -120, y 70). One for the stop lever tail, one for the ratchet pawl.
11. Bait drawer: screw `bait_guide` to the outside of the +z wall (2x M3) and slide `bait_drawer` in through it.
12. Weight: cord on the spool, 1 to 3 kg to start (`python3 torque_calc.py 1`).

## Bill of materials (hardware you buy)

| Qty | Item | Used for |
|---|---|---|
| 1 | 6 mm steel rod, 160 mm | Cam shaft (z -100 to 60) |
| 1 | 6 mm steel rod, 190 mm | Kill-bar shaft |
| 1 | 4 mm rod, 150 mm | Floor hinge pin |
| 1 | 4 mm rod, 100 mm | Bar rod through the arm tips |
| 4 | 4 mm rod, 60 mm | p1/G1, p2/G2, p3/esc and anchor axles |
| 1 | M8 x 110 hex bolt, nuts, washers | Drive arbor (13 mm head for a drill socket) |
| 5 | M6 threaded rod, 190 mm, 20 nuts and washers | Frame spacers |
| 2 | 3 mm threaded rod, 160 mm and 200 mm, 8 M3 nuts | Treadle rods |
| 8 | M4 bolts and nuts (16 to 30 mm) | Crank pin, roller axles, sear and lever pivots, drive pawl |
| 1 | M4 x 70 bolt and nut | Safety pin |
| 6 | M3 grub screws, 6 M3 nuts | cam_kill, cam_floor, stop_disc, pc/Gc, ratchet, spool, band_lever |
| about 40 | M3 screws 12 to 20 mm, nuts | Lap joints, roofs, feet, brackets, post |
| 1 | Flat bar 12 x 3 x 315 mm (or laser-cut) | Floor hanger |
| 6 | Rubber bands | Strike (2), stop lever, drive pawl, spares |
| 1 | 1 to 3 kg weight and 2 m paracord | Test drive |

## Print list (PLA is fine indoors; PETG for the floor and anything that flexes)

Gears and cams: 4 perimeters, 30% infill, 0.2 mm layers, flat on the bed.

| Part | Qty | Notes |
|---|---|---|
| gear_pc_Gc, gear_p1_G1, gear_p2_G2, gear_p3_esc, anchor | 1 each | |
| gear_Gd, ratchet, drive_pawl, cord_spool | 1 each | |
| cam_kill, cam_floor, stop_disc | 1 each | Cam shapes are generated from the timeline parameters |
| stop_lever, sear, sear_bracket | 1 each | stop_lever and sear have a finger on the back: print on the flat side |
| wall_a | 1 | Plain side wall (the -z side) |
| wall_a_slot | 1 | The +z side wall, with the bait drawer slot |
| wall_b | 2 | Front half of each wall; lap joint |
| rear_wall, roof_rear, roof_front | 1 each | |
| floor_a (PETG), floor_b | 1 each | floor_a includes the in-place treadle and living hinge |
| bar_arm | 2 | |
| kill_bar, crank, band_lever | 1 each | |
| yoke_plate, yoke_plate_lug | 1 each | Lug is on the one that sits at z -10 to -5 |
| roller | 2 | |
| stop_block | 2 | Optional second stop |
| band_post | 1 | |
| foot_back, foot_front | 1 each | |
| mount_plate | 1 | 160 x 130 mm |
| bait_drawer, bait_guide | 1 each | Drawer is a friction fit; print it flat |
| safety_tag | 1 | Print in red |
| plate_back, plate_mid, plate_front | 1 each | **270 x 285 mm: too big for most beds.** Laser-cut or CNC 3 mm acrylic or ply from `dxf/`, or print on a large bed |

## Known weak points

- The escapement rate is untested.
- The sear catch and stop lever are designed by reasoning, not tested. Expect to file or shim the lug, the finger and the tooth.
- The rods run through the tunnel interior (the treadle holes to the roof). The squirrel dummy won't touch them, but a real animal might.
- The printed kill bar is not strong. Use an 8 mm rod through the arm tips for anything beyond testing.
- Cam lobes are steep. A longer `T_LIFT` will ease them.
- The tunnel is 300 x 90 x 94 mm inside with the bar 146 mm from the bait. Confirm it suits the species before you trust the kill position.
