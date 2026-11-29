# Clockwork squirrel trap: printable test rig (v3, vertical drop bar)

Parametric OpenSCAD model of the self-resetting trap, set up as a **weak test rig**. Units are millimetres.
This is a first prototype. It has been checked for part-to-part collisions in the model, **not built or run**.
Expect to iterate on the escapement timing, the sear and the stop lever.

![assembly](img/assembly_iso.png)

```
./export_stls.sh                 # writes stl/ (printable parts) and dxf/ (frame plates, hanger strap)
python3 torque_calc.py 0.2 6     # drive weight for a 200 g drop bar, and the full-strength case
openscad squirrel_trap.scad      # assembly preview; -D 'part="gear_p1_G1"' for one part
```

## What changed in v3: the bar now drops straight down

The earlier bar swung down on an arm and, near the end of its stroke, moved sideways along the floor (only about 43% of its motion was downward in the test setup, 0% at full closure). The bar is now a straight bar that **slides vertically in slots in the two side walls**, so it hits the floor square-on.

- The kill cam sits on top of a roller. Two **lift plates** straddle the cam and carry the roller, with a slot so the cam shaft can pass through them. The plates stand on a **lift frame**, and two M4 rods hang from the frame down to the bar.
- **Gravity is the strike.** For the test rig the whole falling assembly (bar, frame, plates, rods, ballast nuts) should weigh about **200 g**. Weigh yours, then add M8 or M10 nuts on the rods to reach it.
- The sear catches a **foot** on lift plate A from below. The treadle rods and the safety pin are unchanged in principle.
- Gone from v2: the kill-bar shaft, bar arms, crank, Scotch yoke, rubber-band lever and its post, stop blocks.

## Safety: what this rig is and is not

- **The bar** falls 45 mm under gravity from a bar underside of 70 mm to **25 mm above the floor** (`TEST = true`). The kill cam's base circle holds it there, and the bottom of the wall slots is a second stop. It cannot crush anything thinner than 25 mm. Keep fingers out of the slots and the tunnel anyway.
- **Safety pin:** an M4 x 70 bolt goes in from the back plate through the sear bracket tab, under the end of the sear's right arm. It holds the sear on its catch and, because both trigger rods hang from the treadle, it also stops the treadle dipping far enough to release the stop lever. With the pin in you can press the treadle, rebait and service the trap and nothing fires. Fit the red `safety_tag` under the bolt head. **Fit the pin only when the bar is up (armed).** The foot has to push the sear aside when the bar is re-cocked, and the pin would jam that. Pull the pin last, after you are clear. Set each rod's nut for **no more than 1.5 mm** of free play above its arm.
- Test with a **plush toy or a sock of sand (about 300 g or more)** on the treadle. Never an animal.
- `TEST = false` makes a bar that drops to 2 mm above the floor and lifts 68 mm. Do not use it until the rig works. Note that gravity alone will not give a full-strength strike (see findings).

## Rebaiting without triggering the trap

Do not reach into the tunnel. The bait sits on a **drawer** that slides out of the +z side wall.

1. Fit the safety pin (bar up).
2. Pull the drawer out by its knob. The bait well comes out of the tunnel and sits in the open-top guide channel on the outside of the wall, about 70 mm out.
3. Rebait, push the drawer fully in, then remove the safety pin.

The wall slot is 20 x 14 mm, too small for a squirrel to get through.

## The cycle (100 s) and how each stage works

| Time | What happens | Part that does it |
|---|---|---|
| 0 s | Treadle dips about 8 mm. Two rods pull the **sear** and the **stop lever** off their catches. The bar drops. | treadle, rods, sear, stop_lever, drop_bar |
| 0 to 60 s | Bar stays down. The cam shaft turns slowly, paced by the escapement. | gear train, anchor |
| 60 to 64 s | Floor cam lets the floor tilt. The carcass is left hanging from the bar, and the treadle springs back up, which lets the sear hang back in place. | cam_floor, hanger strap, floor_a |
| 64 to 84 s | Kill cam lifts the roller, plates, frame, rods and bar. The sear tooth is pushed aside by the foot, then drops back under it. The carcass falls onto the tilted floor and out. | cam_kill, lift_plate_foot, lift_frame, drop_bar |
| 88 to 94 s | Floor returns level. | cam_floor |
| 98 to 100 s | Stop lever drops into the disc notch and the cam shaft parks. | stop_disc, stop_lever |

**Cycle order matters.** The floor tilts *before* the bar lifts. If the carcass still sat on the treadle when the bar came up, the treadle would hold the sear open and the bar would drop again.
The web demo still shows the older swing-arm bar, so it no longer matches this CAD.

## Findings that matter before you print

1. **A gravity drop is not a full-strength strike.** 6 J from gravity alone would need about a 9 kg bar falling 68 mm. A real version needs a spring pushing the bar down, and then the cam has to re-cock that spring. With the current gearing that means about 90 N·m at the drum (`torque_calc.py 0.2 6`). For a real spring: gear the drum up, lengthen `T_LIFT`, and use a metal train.
2. **Test-rig drive:** a 200 g bar needs about 0.11 N·m at the cam shaft, which is roughly a **4.5 kg weight** on the 30 mm spool (with a 2x margin). The lighter the bar assembly, the lighter the drive weight.
3. **The escapement is a concept.** A bare anchor with no pendulum runs at a rate set by its inertia and the drive torque. Add M5 nuts to the anchor pocket to slow it, and time it before trusting "60 s".
4. **Gear meshes** were checked for tooth overlap at several cam angles: none.
5. **Safety pin check:** in the model, with the pin fitted, the sear can turn about 1.5 degrees before it hits the pin. That moves the tooth under 1 mm, against 4 mm of overlap with the foot, so the catch holds.
6. **Parts that rely on tolerances:** the treadle is printed in place with a 1.2 mm living hinge (use PETG). The sear and stop lever use lost-motion rods: the nut sits **above** the arm, so the arm can slide down the rod freely. The lift plates are 173 mm long and only 5 mm thick: print them in PETG and check they are straight.

## Assembly order

1. Tunnel: join `wall_a` + `wall_b` (two sides) with the lap joint and M3 bolts. Fit `rear_wall` between them and screw it to each wall (3 x M3 x 16 per side into the pilot holes in its end faces). Fit the three roofs (`roof_rear`, `roof_mid`, `roof_front`) on top with M3 screws into the wall tops, plus 2 screws down into the rear wall's top edge (M3 x 16, world z 0 and 30). Bolt `mount_plate` to the rear wall (4x M4).
2. Floor: press the 4 mm hinge pin through the wall lugs and `floor_a` knuckles. Screw `floor_b` to `floor_a` through the lap (5 x M3 x 12, nuts in the hex traps under `floor_b`).
3. Cage: three frame plates on five M6 rods (back plate z -82, mid plate z 34, front plate z 88). Fit `foot_back` and `foot_front` to the outer plates, then screw them to the roof rear piece.
4. Cam shaft: 6 mm rod through all three plates with `cam_floor` outside the back plate, `cam_kill`, `stop_disc` and `gear_pc_Gc`, each fixed with an M3 grub screw.
5. Gears: p1/G1, p2/G2, p3/escape wheel and the anchor on 4 mm rods between the mid and front plates.
6. Drive: M8 bolt through the mid and front plates with `gear_Gd` free on it, `ratchet` fixed with a grub screw, `drive_pawl` on an M4 bolt, `cord_spool` outside the front plate.
7. Lift assembly: screw `lift_plate_foot` (z -10 to -5, foot pointing back) and `lift_plate` (z 5 to 10) to `lift_frame` (4x M3 x 16). Put the plates either side of `cam_kill` with the shaft through their slots. `roller` on an M4 x 28 axle through both plates, resting on the cam. Two M4 rods through the frame (nuts above and below) down through the roof holes to `drop_bar` (nuts above and below), with the bar ends in the wall slots. Add ballast nuts until the whole falling assembly weighs about 200 g.
8. Triggers: `sear_bracket` on the roof (4x M3), `sear` on an M4 bolt, `stop_lever` on an M4 bolt through the mid plate. Two 3 mm rods from the treadle holes up through the roof holes, with a nut on top of each arm (no more than 1.5 mm of free play). Then the safety pin: M4 x 70 bolt through the back plate and bracket tab, with the `safety_tag`.
9. Floor hanger: flat-bar strap from `dxf/hanger_2d.dxf` between the lug on the floor wing and the floor roller, on the outer side of the back plate.
10. Rubber bands: one from the stop-lever tail to its post on the mid plate, one on the ratchet pawl.
11. Bait drawer: screw `bait_guide` to the outside of the +z wall (2x M3) and slide `bait_drawer` in through it.
12. Weight: cord on the spool, 1 to 3 kg to start, up to about 4.5 kg.

See `PARTS.md` for the full list of parts to print, outsource and buy.

## Known weak points

- The escapement rate is untested.
- The sear catch, the foot's chamfer and the stop lever are designed by reasoning, not tested. Expect to file or shim them.
- The rods run through the tunnel interior (the treadle holes to the roof, and the two bar rods at z +/-28). The squirrel dummy won't touch them, but a real animal might.
- The bar slots are open to the outside and 10 mm wide.
- The lift plates and frame are long, thin printed parts, so they may flex.
- The tunnel is 300 x 90 x 94 mm inside, with the bar 70 mm from the front of the bait drawer. Confirm that suits the species before you trust the kill position.
