# Clockwork squirrel trap: printable test rig (v7, rear hinge and gear re-arm)

Parametric OpenSCAD model of the self-resetting trap, set up as a **weak test rig**. Units are millimetres.
This is a first prototype. It has been checked for part-to-part collisions in the model at 8 points in the cycle (cocked, struck, mid-hold, floor tilted, through the lift, re-armed), **not built or run**.
Expect to iterate on the escapement timing, the ratchet pawl, the stop plunger and the end of the gear lift.

![assembly](img/assembly_iso.png)

```
./export_stls.sh                 # writes stl/ (printable parts) and dxf/ (frame plates, hanger strap)
python3 torque_calc.py 1 6       # drive weight for 1 N per side bands, and the full-strength case
openscad squirrel_trap.scad      # assembly preview; -D 'part="gear_sector"' for one part
```

## What changed in v7

- **Hinge at the rear, behind the bait.** The 6 mm hinge shaft is at x -138, 12 mm above the floor, 12 mm in front of the rear wall. The arms stand up when cocked (3.6 degrees past vertical) and fall **forward**, 78 degrees, onto the floor. The bar lands at about x -88, roughly on the animal's neck, and stops 22 mm above the floor. The bait sits on the rear wall in front of the hinge; the bait drawer is gone.
- **Re-arm by gears only.** The racks, link straps, lift plates, frame and kill cam are gone. The chain is: a **sector gear** (40T, 11 teeth over about 100 degrees) fixed to the hinge shaft, outside the +z wall, an **idler** (30T) and a **driver gear** (40T) on the cam shaft. The driver has 8 teeth over 72 degrees (the first and last are shortened so they enter and leave the mesh gently) and is toothless elsewhere. For the 60 s dwell its toothless rim faces the idler, so nothing is engaged and the arms fall freely. From 63.25 s to 85 s its teeth turn the idler, which turns the sector gear and winds the arms back up at constant speed (3.6 degrees per second, 78 degrees in all). The idler is there so the sector gear turns the right way.
- **Ratchet pawl.** A **ratchet ring** on the sector gear is caught by a pawl. The pawl clicks over the teeth during the lift and holds the arms up afterwards. The arms are held only by the pawl once the driver's last tooth has left the idler.
- **New trigger (fixes the old floor-tilt flaw).** The treadle presses a **rocker** that hangs under the floor. Its long arm pushes two loose 3 mm rods up: rod A lifts the pawl tail (the arms fall), rod B lifts the **stop plunger** out of the stop-disc notch (the clockwork starts). When the floor tilts at 60 s, the rocker moves away with the floor and both rods drop, so the pawl is back on the ratchet before the lift starts. The floor tilt no longer holds anything released.
- **Clockwork beside the tunnel.** It is on the +z side, outside the wall, with the cam shaft 110 mm above the floor and crossing above the roof. The floor cam and stop disc sit outside the -z wall. Plate A bolts to the +z wall, plate C to the -z wall, and plates B and D carry the rest of the train.
- **Floor** stops at the +z wall face so the sector gear can swing under it. The hanger clevis is at the -z edge.

## Vertical concept (not built)

A simplification under discussion: stand the tunnel on end on a post or tree so the animal climbs up to the bait and the dead animal simply falls out of the open bottom when the bar lifts. That removes the tilting floor, floor cam, hanger strap and rocker. The hammer, gears, pawl and clockwork stay the same. See `img/vertical_concept.png` and `vertical_concept.scad` (a rough 3D layout only: not printable, collisions not checked). The trip plate and its link to the pawl are not designed yet.

### Trip mechanism for the vertical concept (designed, not built)

![trip mechanism](img/trip_mechanism.png)

One 4 mm **trip shaft** lies along z at (x -90, y 7), just above the kill board. It passes through both walls and plates A and B (holes added when `VERT=true`).

- **Trip plate** (`trip_plate`): a 42 x 34 mm flap clamped to the shaft inside the tunnel, hanging toward the bait end. At rest it is tilted up 25 degrees (its free end about 21 mm off the board). A rubber band returns it. The animal steps on it, and it is pressed flat.
- **Arm A** (`trip_arm_a`), outside the +z wall at z 59 to 65: 30 mm long. It pushes up on the foot of `pawl_v`. The first 10 degrees of plate travel are dead motion, then the pawl turns 27 degrees by the time the plate is flat. The pawl tip needs about 20 degrees to clear the ratchet ring, which is reached with the plate about 5 degrees from flat.
- **Arm B** (`trip_arm_b`), at z 95 to 101 beside the stop disc: 33.6 mm long, slotted at the tip. It lifts the 3 mm push rod B (about 150 mm long) 14 mm. The rod passes through the plunger lug, with an M3 nut below the lug and another M3 nut above arm B. That lifts the plunger out of the stop-disc notch (it needs at least 10 mm).
- **`pawl_v`** is the pawl with a drop and a flat foot at the tail, so arm A can push it directly. No separate rod A is needed.
- The stop disc, plunger and guide move to z 95 to 101 on the cam shaft, between the gear train and plate D.

**Forces (estimate).** The pawl tip carries about 2.6 N at peak band torque, so releasing it takes about 0.8 N at the tip with a friction coefficient of 0.3, about 0.5 N at the foot. With the plate's lever ratio that is about 1.4 N at the paw position, comfortably below a squirrel's weight. Keep the return band light, around 0.3 N, so it does not raise the trip force much.

**Collision check.** The shaft, plate, both arms and rod B were tested against walls, roof, plates, hammer (cocked and struck), posts, gears, sector gear, idler, driver, pawl, safety pin and stop parts at four plate angles (0, 5, 15 and 25 degrees from flat): no overlap. The one designed contact is arm A on the foot, solved so the two just touch at each angle.

**Return bands and springs (vertical mount)** — gravity no longer returns anything, so three light elements do it:

| Element | What it does | Fixed to | Target force |
|---|---|---|---|
| Plate return band (thin rubber band or elastic) | Pulls arm A's tip down, which tilts the plate back up to 25 degrees | hole near the tip of `trip_arm_a`, down to an M3 pin through plate A at (-62, -12) | about 0.2 N at rest, 0.35 N with the plate pressed |
| Pawl torsion spring (4 mm ID, wire 0.6 mm, legs at 90 degrees) | Presses the pawl nose into the ratchet ring | coil on the M4 pawl pivot bolt below the pawl. The fixed leg goes into the 1.6 mm hole in plate A at (-100, 27); the moving leg rests on the pawl | tip force about 0.5 N, rising by about 0.3 N at full lift (rate about 0.15 N·mm per degree) |
| Plunger return band | Pulls the plunger down into the stop-disc notch | the ear on `plunger` (below the guide) down to an M3 pin through plate D at (-108, 120) | about 0.2 N at rest, 0.4 N when lifted 14 mm |

The bands and spring add roughly 0.5 N to the trip force. The earlier estimate of about 1.4 N at the paw position goes up to roughly 2 N, still well below a squirrel's weight, but the bands are the first thing to soften if the trap is hard to trip. The pins are M3 x 20 bolts with nuts and a short spacer, so the band sits at the right depth: z 59 to 65 for the plate band, z 95 to 101 for the plunger band. Plate A reaches down to y -30 in the vertical version (`VERT=true`) to carry its pin, and plate D carries the plunger pin.

**What this does not cover yet**
- If the carcass still rests on the plate for the first seconds of the lift, arm A holds the pawl off the ring for that time. The gears still drive the arms up, but check this on the bench.
- Sensitivity, plate stroke and band strengths need testing with a dummy.
- The parts are printable (`stl/pawl_v.stl`, `stl/trip_plate.stl`, `stl/trip_arm_a.stl`, `stl/trip_arm_b.stl`), but nothing has been printed or run.

## Safety: what this rig is and is not

- **The bar** swings down and stops about 22 mm above the floor (`TEST = true`), against two **arm-stop posts** (the `band_post` part at x -104, y 10) on the inside of each wall. The arms are on the shaft with grub screws only, so check them before each run. Keep fingers out of the tunnel.
- **Safety pin:** an M4 x 25 bolt goes in from the outside through plate B, just over the pawl tail (and its washer). It stops the tail lifting far enough to release the pawl, so nothing can fire. Fit the red `safety_tag` under the bolt head. **Fit the pin only when the arms are up (armed).** Pull it last, after you are clear. With the pin in, the treadle still moves the rocker and rod B, which frees the stop plunger and starts a harmless clockwork cycle: the arms are already up and the driver gear meets nothing.
- Test with a **plush toy or a sock of sand (about 300 g or more)** on the treadle. Never an animal.
- `TEST = false` is a placeholder for later: it does not work yet. Do not use it.

## Rebaiting without triggering the trap

Fit the safety pin (arms up). Reach in from the entrance, set the bait on the rear wall in front of the hinge, then pull the pin. Keep clear of the bar: it stands at x -138, directly above the bait.

## The cycle (100 s) and how each stage works

| Time | What happens | Part that does it |
|---|---|---|
| 0 s | Treadle dips about 4 mm. The rocker pushes rod A up, which lifts the **pawl**; the bands swing the arms down. Rod B lifts the **stop plunger** and the clockwork starts. | treadle, rocker, rods, pawl, plunger |
| 0 to 60 s | Arms stay down. The cam shaft turns slowly, paced by the escapement. The driver gear's toothless rim faces the idler. | gear train, anchor |
| 60 to 64 s | Floor cam lets the floor tilt (63.25 s is when the lift starts). The rocker is carried away from the rods, which drop, so the pawl rests on the ratchet. The carcass is left hanging from the bar. | cam_floor, hanger strap, floor_a |
| 63.25 to 85 s | The driver's 8 teeth turn the idler, which turns the sector gear and the hinge shaft. The arms are wound up at constant speed; the pawl clicks over the ring. The carcass falls onto the tilted floor and out. | gear_driver, gear_idler, gear_sector, pawl |
| 85 to 95 s | The last tooth leaves the idler. The pawl holds the arms up. The floor returns level (89 to 95 s). | pawl, cam_floor |
| 98 to 100 s | The plunger drops into the disc notch and the cam shaft parks. | stop_disc, plunger |

## Findings that matter before you print

1. **Test-rig drive:** with about 1 N per side from the rubber bands, the cam shaft needs about 0.08 N·m, which is roughly a **3 kg weight** on the 30 mm spool (2x margin). Run `python3 torque_calc.py 1`. The direct gear drive is much better than the old crank lift.
2. **Full strength still does not work with this gearing.** A 6 J strike spring means about 4.8 N·m of average spring torque on the hinge and about 115 N·m at the drum (`python3 torque_calc.py 1 6`). For a real spring: gear the drum up, lengthen `T_LIFT`, and use a metal train.
3. **The ends of the tooth engagement are the risk.** The collision sweep through the lift (63.25 to 85 s, every 1 to 4 s plus the ends) shows the driver and idler clear to within 1 mm³ of grazing, but only with the first and last driver teeth shortened and the arms wound 3.6 degrees past vertical. The sector gear must be allowed to turn that far: the arms lean back about 3.6 degrees, leaving the bar about 5 mm from the rear wall. If the lift stops early, the last driver tooth binds on the idler. The pawl tip rides in the ratchet ring teeth and shows about 37 mm³ of designed contact: file it if it drags.
4. **The escapement is a concept.** A bare anchor with no pendulum runs at a rate set by its inertia and the drive torque. Add M5 nuts to the anchor pocket to slow it, and time it before trusting "60 s".
5. **Gear meshes** were checked for tooth overlap at several cam angles; see `PARTS.md` for what is not checked.
6. **Rod and pawl travel:** with the 3.7 mm treadle dip, rod A rises about 13 mm and the pawl turns about 26 degrees; the pawl tip needs about 5 mm to clear the ring. Rod B rises about 15 mm; the plunger needs 7 mm to clear the notch. The loose rods hang from their nuts, so they never pull. Set each nut so there is no more than 1.5 mm of free play.
7. **Parts that rely on tolerances:** the treadle is printed in place with a 1.2 mm living hinge (use PETG). Arms and the sector gear are fixed on the shaft with grub screws into printed hubs, which will slip under load, so drill a cross pin through each hub and the shaft once you are happy with the angles.

## Assembly order

1. Tunnel: join `wall_a` (-z) and `wall_a_plus` (+z) with their `wall_b` fronts using the lap joint and M3 bolts. Fit `rear_wall` between them and screw it to each wall (3 x M3 x 16 per side). Fit the three roofs on top with M3 screws into the wall tops, plus 2 screws down into the rear wall's top edge. Bolt `mount_plate` to the rear wall (4x M4).
2. Floor: press the 4 mm hinge pin through the wall lugs and `floor_a` knuckles. Screw `floor_b` to `floor_a` through the lap (5 x M3 x 12, nuts in the hex traps under `floor_b`). Hang the `rocker` on its 4 mm axle between the two lugs under the floor.
3. Cage: screw plate A to the outside of the +z wall (6 x M3 x 10). Fit the five M6 rods and plates B and D (a nut each side of each plate). Screw plate C to the outside of the -z wall.
4. Cam shaft: 6 mm rod through plate C, the stop disc, the floor cam, and plates A, B and D, with `gear_driver` (z 55 to 61), `gear_pc_Gc`, each fixed with an M3 grub screw. The order from the -z end is: plate C, `stop_disc` (z -60 to -54), `cam_floor` (z -73 to -63). The hanger strap sits outside the floor cam (z -77 to -74), with the roller on a cantilevered M4 axle beside the cam.
5. Gears: p1/G1, p2/G2, p3/escape wheel and the anchor on 4 mm rods between plates B and D.
6. Drive: M8 bolt through plates B and D with `gear_Gd` free on it, `ratchet` fixed with a grub screw, `drive_pawl` on an M4 bolt, `cord_spool` outside plate D.
7. Hammer: 6 mm hinge shaft through both walls and plates A and B. A `hammer_arm` against each wall (hub bosses face the tunnel centre; print one of each mirrored), fixed with grub screws. 4 mm rod through the arm tips and `hammer_bar`. Screw two `band_post`s at x -50 and two arm stops at x -104 to the inside of the walls. Rubber bands from each arm's band hole to its post.
8. Re-arm gears: `gear_sector` on the hinge shaft between plates A and B (z 55 to 67), grub screw; `gear_idler` on a 4 mm axle at (-119, 61). Mesh them with the driver with the arms **cocked** (vertical) and the driver's first tooth about to meet the idler. Pawl on an M4 bolt through plates A and B at (-94, 39), resting on the ratchet ring.
9. Trigger: `plunger` in `plunger_guide`, screwed to plate C. Rod A (80 mm M3) through the 7 mm pawl tail hole with an M3 nut and a 9 mm washer on top (the pawl tilts about 25 degrees, so the hole is oversize). Rod B (180 mm M3) through the plunger lug with a nut on top, down through the floor slot. Both rest on the rocker. Then the safety pin: M4 x 25 through plate B at (-64, 52), with the `safety_tag`.
10. Floor hanger: one flat-bar strap from `dxf/hanger_2d.dxf` pinned to the outer face of the clevis block on the floor edge, with the floor roller on its M4 axle riding on top of the cam (z -73 to -63).
11. Rubber band on the drive pawl.
12. Weight: cord on the spool, 1 to 3 kg to start, up to about 5 kg.

See `PARTS.md` for the full list of parts to print, outsource and buy.

## Known weak points

- The escapement rate is untested.
- The pawl, the plunger and the exit of the gear lift are designed by reasoning, not tested. Expect to file or shim them.
- The hinge shaft, the cam shaft and the idler axle are 4 to 6 mm rods in printed or sheet bearings. Grease them.
- Plate A is held to the wall only along its lower part; the upper train hangs from it and plates B and D. Check it for flex.
- The arms stand at z 34 to 40, within 5 mm of each wall, at the rear of the tunnel. The bar is 68 mm wide and stands above the bait.
- Print `floor_a` and `rocker` upside down (flat side on the bed) so the lugs and the clevis point up. The tunnel is 300 x 90 x 94 mm inside, with the bar landing about 50 mm in front of the bait. Confirm that suits the species before you trust the kill position.
