# Clockwork squirrel trap: printable test rig (v4, spring-loaded hinged hammer)

Parametric OpenSCAD model of the self-resetting trap, set up as a **weak test rig**. Units are millimetres.
This is a first prototype. It has been checked for part-to-part collisions in the model, **not built or run**.
Expect to iterate on the escapement timing, the sear and the stop lever.

> **Do not print the trigger parts from this version yet.** A flaw was found after v5 was published: the treadle is part of the tilting floor, so when the floor tilts at 60 to 64 s it drags the two treadle rods down about 12 to 19 mm. That holds the sear and the stop lever released through the whole re-arm, so the arms would not latch at the top and would fall again. The fix (a floor-mounted lever that pushes a loose rod up, so the trigger resets itself when the floor drops away) is not in these files. The gear train, plates, cams, floor, walls and roofs are not affected. This warning stays until the trigger is redesigned.
>
> Also note: `torque_calc.py` and the README describe the crank-and-link lift. A gear-and-rack lift was investigated and rejected: a rack stopped by the latch would be hit by the last tooth of the cam-shaft segment as it leaves.

![assembly](img/assembly_iso.png)

```
./export_stls.sh                 # writes stl/ (printable parts) and dxf/ (frame plates, hanger strap)
python3 torque_calc.py 1 6       # drive weight for 1 N per side bands, and the full-strength case
openscad squirrel_trap.scad      # assembly preview; -D 'part="gear_p1_G1"' for one part
```

## What changed in v4: spring-loaded hinged hammer at floor level

The v3 drop bar fell by gravity only, which cannot give a killing stroke (6 J would need about a 9 kg bar). The kill bar is now a **spring-loaded hinged hammer**, and the hinge is at floor level so the bar arrives square on the floor.

- Two arms and two cranks are fixed to a **6 mm shaft** that runs through the side walls at x -20, 12 mm above the floor. A 4 mm rod carries the bar across the tips of the arms.
- **Open (cocked):** the arms stand vertical along the walls and the bar is held about 68 mm above the floor, over the animal's path. **Closed:** the arms swing 73.5 degrees back (toward the bait) and the bar lands on the floor. At that point about 96% of the bar's motion is downward (the earlier swing arm managed 43%).
- **Test spring:** rubber bands from a hole in each arm to a post on the inside of each side wall. Replace them with a torsion spring on the shaft for real strength (see findings).
- **Lift:** the kill cam (roller on top) lifts the two lift plates and frame. Two flat **link straps** hang from the frame and lift the crank pins through a slot in each strap's foot. The pin rests on the lower edge of the slot, so the cam only ever pushes; the spring pulls the pin back down away from it at the strike.
- The sear still catches the foot on lift plate A from below and holds the frame up, which holds the crank pins, which holds the arms up.
- Gone from v3: the vertical drop bar, its wall slots, roof holes and rods.

## Safety: what this rig is and is not

- **The bar** swings down and stops 25 mm above the floor (`TEST = true`). The kill cam's base circle stops the frame and with it the crank pins, so the arms cannot go further. The arms and cranks are on the shaft with grub screws only, so check them before each run. Keep fingers out of the tunnel and away from the arms and cranks anyway.
- **Safety pin:** an M4 x 70 bolt goes in from the back plate through the sear bracket tab, under the end of the sear's right arm. It holds the sear on its catch and, because both trigger rods hang from the treadle, it also stops the treadle dipping far enough to release the stop lever. With the pin in you can press the treadle, rebait and service the trap and nothing fires. Fit the red `safety_tag` under the bolt head. **Fit the pin only when the arms are up (armed).** The foot has to push the sear aside when the arms are re-cocked, and the pin would jam that. Pull the pin last, after you are clear. Set each rod's nut for **no more than 1.5 mm** of free play above its arm.
- Test with a **plush toy or a sock of sand (about 300 g or more)** on the treadle. Never an animal.
- `TEST = false` is a placeholder for later: the arm closes to 4 mm above the floor and the crank offset has to shrink to keep the pin above the floor, which leaves almost no mechanical advantage at the top of the stroke. Do not use it. It needs the redesign in the findings.

## Rebaiting without triggering the trap

Do not reach into the tunnel. The bait sits on a **drawer** that slides out of the +z side wall.

1. Fit the safety pin (bar up).
2. Pull the drawer out by its knob. The bait well comes out of the tunnel and sits in the open-top guide channel on the outside of the wall, about 70 mm out.
3. Rebait, push the drawer fully in, then remove the safety pin.

The wall slot is 20 x 14 mm, too small for a squirrel to get through.

## The cycle (100 s) and how each stage works

| Time | What happens | Part that does it |
|---|---|---|
| 0 s | Treadle dips about 8 mm. Two rods pull the **sear** and the **stop lever** off their catches. The springs swing the arms down. | treadle, rods, sear, stop_lever, hammer_arm |
| 0 to 60 s | Arms stay down. The cam shaft turns slowly, paced by the escapement. | gear train, anchor |
| 60 to 64 s | Floor cam lets the floor tilt. The carcass is left hanging from the bar, and the treadle springs back up, which lets the sear hang back in place. | cam_floor, hanger strap, floor_a |
| 64 to 84 s | Kill cam lifts the roller, plates, frame and link straps, which raise the crank pins and swing the arms back up. The sear tooth is pushed aside by the foot, then drops back under it. The carcass falls onto the tilted floor and out. | cam_kill, lift_plate_foot, lift_frame, link, hammer_crank |
| 88 to 94 s | Floor returns level. | cam_floor |
| 98 to 100 s | Stop lever drops into the disc notch and the cam shaft parks. | stop_disc, stop_lever |

**Cycle order matters.** The floor tilts *before* the arms lift. If the carcass still sat on the treadle when the arms came up, the treadle would hold the sear open and they would swing down again.
The web demo still shows the older swing-arm bar, so it no longer matches this CAD.

## Findings that matter before you print

1. **Full strength still does not work with this gearing.** A 6 J strike spring means about 4.7 N·m of average spring torque on the hinge, and re-cocking it needs about 115 N·m at the drum (`python3 torque_calc.py 1 6`). For a real spring: gear the drum up, lengthen `T_LIFT`, and use a metal train. A torsion spring on the shaft would also need the crank layout reworked, because the crank pin cannot go below the floor.
2. **Test-rig drive:** with about 1 N per side from the rubber bands, the cam shaft needs about 0.12 N·m, which is roughly a **5 kg weight** on the 30 mm spool (2x margin). Run `python3 torque_calc.py 1`.
3. **The escapement is a concept.** A bare anchor with no pendulum runs at a rate set by its inertia and the drive torque. Add M5 nuts to the anchor pocket to slow it, and time it before trusting "60 s".
4. **The arms are weakest at the top of the stroke.** When the arms stand up, the crank is only 16.5 degrees off the lifting direction, so each newton of spring pull becomes several newtons on the sear. Expect the sear to carry about 5 N with 1 N bands. A sticky release will need a lighter spring or a stronger dummy.
5. **Gear meshes** were checked for tooth overlap at several cam angles: none.
6. **Safety pin check:** in the model, with the pin fitted, the sear can turn about 1.5 degrees before it hits the pin. That moves the tooth under 1 mm, against 4 mm of overlap with the foot, so the catch holds.
7. **Parts that rely on tolerances:** the treadle is printed in place with a 1.2 mm living hinge (use PETG). The sear and stop lever use lost-motion rods: the nut sits **above** the arm. The lift plates are 173 mm long and only 5 mm thick: print them in PETG and check they are straight. Arms, cranks and shaft: grub screws into printed hubs will slip under load, so drill a cross pin through each hub and the shaft once you are happy with the angles.

## Assembly order

1. Tunnel: join `wall_a` + `wall_b` (two sides) with the lap joint and M3 bolts. Fit `rear_wall` between them and screw it to each wall (3 x M3 x 16 per side into the pilot holes in its end faces). Fit the three roofs (`roof_rear`, `roof_mid`, `roof_front`) on top with M3 screws into the wall tops, plus 2 screws down into the rear wall's top edge (M3 x 16, world z 0 and 30). Bolt `mount_plate` to the rear wall (4x M4).
2. Floor: press the 4 mm hinge pin through the wall lugs and `floor_a` knuckles. Screw `floor_b` to `floor_a` through the lap (5 x M3 x 12, nuts in the hex traps under `floor_b`).
3. Cage: three frame plates on five M6 rods (back plate z -82, mid plate z 34, front plate z 88). Fit `foot_back` and `foot_front` to the outer plates, then screw them to the roof rear piece.
4. Cam shaft: 6 mm rod through all three plates with `cam_floor` outside the back plate, `cam_kill`, `stop_disc` and `gear_pc_Gc`, each fixed with an M3 grub screw.
5. Gears: p1/G1, p2/G2, p3/escape wheel and the anchor on 4 mm rods between the mid and front plates.
6. Drive: M8 bolt through the mid and front plates with `gear_Gd` free on it, `ratchet` fixed with a grub screw, `drive_pawl` on an M4 bolt, `cord_spool` outside the front plate.
7. Lift assembly: screw `lift_plate_foot` (z -10 to -5, foot pointing back) and `lift_plate` (z 5 to 10) to `lift_frame` (4x M3 x 16). Put the plates either side of `cam_kill` with the shaft through their slots. `roller` on an M4 x 28 axle through both plates, resting on the cam. Screw a `link` to each end face of the frame (2x M3 x 16 each), with the strap passing down through the roof hole.
8. Hammer: 6 mm hinge shaft through the wall holes at x -20 with a `hammer_arm` against each wall and a `hammer_crank` inside it (hub bosses face the tunnel centre; print one of each mirrored). Fix with grub screws. 4 mm rod through the arm tips and `hammer_bar`. An M4 x 20 bolt through each crank and its link's slot, with a nut. Rubber bands from each arm's band hole to a `band_post` screwed to the inside of the wall (x -112, y 9).
9. Triggers: `sear_bracket` on the roof (4x M3), `sear` on an M4 bolt, `stop_lever` on an M4 bolt through the mid plate. Two 3 mm rods from the treadle holes up through the roof holes, with a nut on top of each arm (no more than 1.5 mm of free play). Then the safety pin: M4 x 70 bolt through the back plate and bracket tab, with the `safety_tag`.
10. Floor hanger: flat-bar strap from `dxf/hanger_2d.dxf` between the lug on the floor wing and the floor roller, on the outer side of the back plate.
11. Rubber bands: one from the stop-lever tail to its post on the mid plate, one on the ratchet pawl.
12. Bait drawer: screw `bait_guide` to the outside of the +z wall (2x M3) and slide `bait_drawer` in through it.
13. Weight: cord on the spool, 1 to 3 kg to start, up to about 5 kg.

See `PARTS.md` for the full list of parts to print, outsource and buy.

## Known weak points

- The escapement rate is untested.
- The sear catch, the foot's chamfer and the stop lever are designed by reasoning, not tested. Expect to file or shim them.
- The treadle rods, the link straps, the cranks and the hammer arms are all inside the tunnel at z 24 to 45. The dummy won't touch them, but a real animal might.
- The lift plates and frame are long, thin printed parts, so they may flex.
- The tunnel is 300 x 90 x 94 mm inside, with the bar 70 mm from the front of the bait drawer. Confirm that suits the species before you trust the kill position.
