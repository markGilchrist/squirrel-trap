# Post-mounted self-resetting squirrel trap: printable test rig

A clockwork-driven trap for grey squirrels, mounted on a post or tree. The animal climbs up a short tunnel to the bait. A trip plate releases a spring-driven hammer that kills it against a board. The hammer stays down for a minute, then clockwork and gears wind it back up, and the carcass falls out of the open bottom. The trap is then ready for the next animal. Units are millimetres.

**Why post-mounted.** Up a tree the LoRaWAN radio does better, and ground species (dogs, hedgehogs, ground birds) can't reach it. It also drops the tilting floor and door of the earlier horizontal design. Red squirrels and other climbers can still reach it, so the entrance size and the siting rules have to deal with them.

**Status: designed, not built.** The model has been checked for part-to-part collisions in the model. The gears, pawl and trip mechanism are designed by reasoning and need bench testing. Test only with a plush toy or a sock of sand (300 g or more), never an animal. A real trap would also need legal approval before use: see the notes at the end.

![vertical concept](img/vertical_concept.png)

```
./export_stls.sh                 # writes stl/ and dxf/ (post-mounted) and legacy/ (the earlier horizontal version)
python3 torque_calc.py 1 6       # drive weight for 1 N per side bands, and the full-strength case
openscad squirrel_trap.scad      # preview; -D VERT=true -D 'part="gear_sector"' for one part
```

The animation of the whole cycle (with a **Vertical mount (tree)** switch) is an artifact: https://claude.ai/artifact/NgVbGo3bSoqaoHoFCNkAxN

## How it works

| Stage | What happens | Parts |
|---|---|---|
| Cocked | The animal climbs the tunnel. The two hammer arms stand out from the kill board, held by a ratchet pawl on the sector gear. The stop plunger holds the clockwork still. | `hammer_arm`, `hammer_bar`, `gear_sector`, `pawl_v`, `stop_disc`, `plunger` |
| 0 s: strike | The animal steps on the trip plate. Arm A lifts the foot on the pawl, so the rubber bands pull the arms down onto the neck in about 0.1 s. Arm B lifts push rod B, which lifts the plunger out of the stop-disc notch, so the clockwork starts. | `trip_plate`, `trip_arm_a`, `trip_arm_b`, push rod B |
| 0 to 63 s: held shut | The arms stay down while the escapement paces the cam shaft. The driver gear's toothless rim faces the idler, so the arms are free. | gear train, `anchor` |
| 63.25 to 85 s: re-arm | The driver's 8 teeth turn the idler, which turns the sector gear on the hinge shaft and winds the arms up at 3.6 degrees per second. The carcass falls out when the bar lifts clear (about 70 s). The pawl clicks over the ring. | `gear_driver`, `gear_idler`, `gear_sector`, `pawl_v` |
| 85 to 100 s: armed | The last tooth leaves the idler and the pawl holds the arms. The plunger drops into the notch and the cam shaft parks. | `stop_disc`, `plunger` |

**The mechanism in detail**
- **Hammer:** two 52 mm arms on a 6 mm hinge shaft carry a 68 mm bar. They fall 78 degrees and stop with the bar about 22 mm from the board, against arm-stop posts.
- **Re-arm gears:** a sector gear (40T, 11 teeth) on the hinge shaft, an idler (30T) and a driver gear (40T) with 8 teeth over 72 degrees, the first and last shortened. A 6 mm-deep hooked **ratchet ring** on the sector gear and the pawl hold the arms.
- **Trip mechanism:** one 4 mm trip shaft lies along z at (x -90, y 7), above the board, through both walls and plates A and B. The plate (42 x 34 mm) tilts up 25 degrees at rest. Arm A (30 mm) pushes the pawl foot; arm B (33.6 mm) pushes the plunger rod 14 mm. See `img/trip_mechanism.png`.
- **Return elements (gravity no longer returns anything):** a plate return band (arm A tip to an M3 pin in plate A, about 0.2 to 0.35 N), a pawl torsion spring on the pivot bolt (tip force about 0.5 N), and a plunger return band (plunger ear to an M3 pin in plate D, about 0.2 to 0.4 N).
- **Trip force, estimate:** about 2 N at the paw position with the bands and spring included, well below a squirrel's weight. Soften the bands first if it is hard to trip.
- **Clockwork:** a hanging weight (or later a spring) drives a 90T gear through a train and an anchor escapement. It is a concept: expect to tune the anchor with M5 nuts until the dwell is 60 s.
- **Drive weight:** with 1 N per side from the hammer bands, the cam shaft needs about 0.08 N·m, roughly a 3 kg weight on the 30 mm spool. Run `python3 torque_calc.py 1`.

## Build and test in stages

Print a stage, make it work, then print the next. Stage 1 is the gear test (`GEAR_TEST.md`).

| Stage | Parts | What must work before moving on |
|---|---|---|
| 1. Gear lift | `gear_sector`, `ratchet_ring`, `gear_idler`, `gear_driver`, `pawl_v`, `pawl_spacer`, `gear_jig` | Smooth mesh; the driver's 8 teeth wind the sector gear; the toothless rim clears the idler; the pawl clicks and holds |
| 2. Hammer | 2 x `hammer_arm`, `hammer_bar`, 4 x `band_post`, plus the sector gear | On a bench, with bands, the arms fall onto a board and the gears wind them back up by hand |
| 3. Clockwork train | `gear_pc_Gc`, `gear_p1_G1`, `gear_p2_G2`, `gear_p3_esc`, `anchor`, `gear_Gd`, `ratchet`, `drive_pawl`, `cord_spool`, plates A, B and D (cardboard first) | A weight turns the train, the escapement paces it, and the cycle time can be set to 100 s |
| 4. Stop disc and plunger | `stop_disc`, `plunger`, `plunger_guide` | The plunger parks the cam shaft and releases it |
| 5. Trip | `trip_plate`, `trip_arm_a`, `trip_arm_b`, push rod B, bands and the pawl spring | The plate presses, arm A lifts the pawl foot, arm B lifts the plunger; the bands return everything |
| 6. Housing | `wall_a`, `wall_a_plus`, 2 x `wall_b`, `rear_wall`, 3 roofs, kill board | Last, once the mechanisms work. The kill board and tree bracket are not designed yet |

## Safety

- **The bar** stops about 22 mm above the board (`TEST = true`), against two arm-stop posts (the `band_post` part). The arms and the sector gear are on their shafts with grub screws only, so check them before each run. Keep fingers out of the tunnel.
- **Safety pin:** an M4 x 25 bolt goes through plate B just over the pawl tail. It blocks the pawl from lifting, so nothing can fire. Fit the red `safety_tag` under the bolt head. **Fit the pin only when the arms are up (armed).** Pull it last, after you are clear. With the pin in, the trip plate still moves arm B, which frees the stop plunger and starts a harmless clockwork cycle.
- **Rebaiting:** fit the pin, reach in from the open bottom, set the bait at the top, then pull the pin. Keep clear of the bar, which stands directly above the bait.
- `TEST = false` is a placeholder for a later full-strength build. It does not work yet. Do not use it.

## Not designed yet

- **Kill board and its attachment** to the walls (a 6 mm ply or acrylic sheet is the plan). The walls no longer carry the floor hinge lugs.
- **Tree or post bracket.** A base plate outline is in `dxf/base_plate_2d.dxf`; see `COMPACT.md`. The old `mount_plate` is in `legacy/`.
- **Weather cover and entrance** (red squirrel exclusion).
- **Sensors and LoRaWAN** unit: proposed in `SENSORS.md` (strike, re-arm, cycle count, battery, tilt); not built.
- **Lighter clockwork.** The 270 mm plates and the train are heavy for a trunk mount.
- **Full-strength spring.** A 6 J strike would need about 115 N·m at the drum (`python3 torque_calc.py 1 6`), which this gearing cannot supply.

## Open risks

- **The ends of the tooth engagement.** The collision sweep through the lift shows the driver and idler clear to within 1 mm³ of grazing, but only with the first and last driver teeth shortened and the arms wound 3.6 degrees past vertical. If the lift stops early, the last driver tooth binds.
- **Carcass on the plate.** If the carcass still rests on the plate in the first seconds of the lift, arm A holds the pawl off the ring for that time. The gears still drive the arms, but check it on the bench.
- **The escapement** is untested. **Grub screws** into printed hubs will slip under load: drill cross pins once the angles are right.
- **Plate A** is held to the wall only along its lower part. Check it for flex.
- **Squirrel and fit:** the tunnel is 300 x 90 x 94 mm inside, and the bar lands about 50 mm from the bait. Confirm that suits the species.

## Legal and approval notes (England)

See `APPROVED_TRAPS.md` for the list of spring traps approved for grey squirrels. Our trap is not on it.

- Spring traps generally have to be approved under the Spring Traps Approval Order (the Pests Act 1954). A new self-resetting trap would need its own approval, tested to the AIHTS standard. Retrofitting our mechanism onto an approved trap would make a new trap in the same way.
- The NZ AutoTraps AT220 is covered by NZ patents 731472 and 787583. The international application is listed as ceased, with no UK or European filings found. This is not legal advice: confirm with a patent attorney.
- Until approval, treat this as a bench rig.

## Repository layout

- `squirrel_trap.scad` is the parametric model. `VERT=true` builds the post-mounted trap, `VERT=false` the legacy horizontal one. `vertical_concept.scad` is a rough 3D layout, not printable.
- `stl/`, `dxf/` are the post-mounted parts, `legacy/` the earlier horizontal version and its own README.
- `PAWL_RELEASE.md` is the pawl, cable release and hinge shift for the upright tunnel.
- `HAMMER_TRIP.md` and `vertical_hammer.scad` are the hammer, bar and bait-lever trip for the upright tunnel with a vertical hinge.
- `COMPACT.md` is the layout study for a box the size of the tunnel and a tree base plate.
- `PAWL_V2.md` is why the first pawl stuck and how the vertical build's pawl differs; `img/vertical_rearm.png` shows the chain.
- `SENSORS.md` is the sensor and LoRaWAN spec, written against the RemoteTrappingServer.
- `PARTS.md` lists what to print, cut and buy. `GEAR_TEST.md` is the first-print test.
